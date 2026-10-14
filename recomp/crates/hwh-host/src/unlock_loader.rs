//! hwh-host::unlock_loader — the UNLOCK.EXE script-DLL loader surface
//! (ledger rows 86-87: FUN_10b0_0321 "LoadLibraryUsingPath" +
//! FUN_10b0_0373 GetProcAddress("_SCRIPTMAIN"), plus their callee
//! FUN_1080_0b10, the search-path driver the wrapper exists to call).
//!
//! Ground truth: `decomp/unlock_raw.c` (FUN_10b0_0321 24882-24899,
//! FUN_10b0_0373 24903-24920, FUN_1080_0b10 15985-16041,
//! FUN_1080_08c4 15800-15848, FUN_1080_097f 15850+, FUN_1080_0815
//! 15756-15776, FUN_1080_0856 15778-15798) re-verified against raw
//! `unlock.exe` bytes (== `iso_extract/UNLOCK.EXE`, md5 05ad1eb9…;
//! decomp seg 10b0 = NE segment-table entry 27 @ file 0x42e00, seg 1080
//! = entry 21 @ file 0x33c00, DGROUP strings base file 0x6e400; entry
//! numbers per UNLOCK.EXE's pinned dis_ne.py view — table rel ne+0x20,
//! base 5 — not the file's own ne+0x40 table pointer). The
//! Ghidra `unaff_SI/unaff_SS` reads in both wrappers are lost register
//! provenance; the asm reading is authoritative and cited below.
//!
//! Call graph (all far `lcall 0:0xffff` sites NE-fixup-resolved by the
//! decomp names):
//!
//! ```text
//! FUN_10b0_05e4 (unlock_raw.c:25112)          caller: stores handle at record+0x20
//!   └─ FUN_10b0_0321(name_far)                asm 10b0:0321-0372
//!       └─ FUN_1080_0b10(path, spec=1, &err)  asm 1080:0b10-0c10
//!           ├─ FUN_1080_097f                  asm 1080:097f-09b8 (tail into 08c4, token=NULL)
//!           │   └─ FUN_1080_08c4              asm 1080:08c4-0974
//!           │       ├─ FUN_1000_156c          strcpy(dst, src) (unlock_raw.c:1632-1651)
//!           │       ├─ FUN_1080_0856          clamp+append token (unlock_raw.c:15789-15794)
//!           │       │   ├─ FUN_1000_15dc      strlen (unlock_raw.c:1711)
//!           │       │   └─ FUN_1000_14b6      strcat(dst, src) (unlock_raw.c:1494)
//!           │       ├─ FUN_1080_0815          extension word → ".dll"/".rf"/"" (asm 1080:0815-0855)
//!           │       └─ FUN_1118_00d6          seg-1118 rope render + OpenFile probe
//!           │             (unlock_raw.c:38743-38764; 0 = openable, 0xffd5 = not)
//!           ├─ FUN_1118_009e                  rope copy rendered candidate → load buffer
//!           │                                 (unlock_raw.c:38691-38727; (src, dst) order)
//!           ├─ FUN_10e0_0cc1                  throttled pump (unlock_raw.c:28759-28783)
//!           ├─ SetErrorMode(0x8000) / restore (asm 1080:0b6e-0xb76, 0xba3-0xba6)
//!           └─ LoadLibrary(staged path)       (asm 1080:0b7f-0xb84)
//! FUN_10b0_04d9 (unlock_raw.c:25062-25079)    caller: calls the returned far pointer
//!   └─ FUN_10b0_0373(h_module)                asm 10b0:0373-03bc
//!       └─ KERNEL.GetProcAddress(h_module, "_SCRIPTMAIN")
//! ```
//!
//! Decoded law, one bullet per behavior, every claim asm-cited:
//!
//! * **0321** (`asm 10b0:0321-0372`): takes a far path/name pointer
//!   (`[bp+6]` off, `[bp+8]` seg), drives FUN_1080_0b10 with the
//!   **hard-coded spec word 1** (`push 1`, 10b0:0339) and the address of
//!   a 4-byte local error cell at ss:[bp-6] (10b0:0334-0338). When the
//!   error dword is non-zero (10b0:034b `cmp dword [bp-6],0`) it calls
//!   FUN_1050_19ba with the exact 4-arg trace shape fmt + far path +
//!   error word (push order 10b0:0352-035e; fmt = DGROUP 0x12c8
//!   `"LoadScript: LoadLibraryUsingPath failed:"`, byte-verified at file
//!   0x6f6c8) and returns 0 (`xor si,si`, 10b0:0367); otherwise it
//!   returns the driver's ax (`mov ax,si`, 10b0:0369). The asm leaves
//!   ss:[bp-6] as stack garbage until the driver's first store
//!   (1080:0b8b); the Rust cell starts at 0 — the only divergence is the
//!   no-LoadLibrary path, where the original reads stale stack.
//! * **0373** (`asm 10b0:0373-03bc`): takes the module handle **as its
//!   word param** (`push word [bp+6]`, 10b0:0385 — the decomp's literal
//!   `0x1000` first GETPROCADDRESS arg is Ghidra's DS-base artifact).
//!   KERNEL.GetProcAddress returns dx:ax; a 32-bit zero (10b0:0397
//!   `cmp dword [bp-6],0`) triggers the trace with fmt = DGROUP 0x12fd
//!   `"GetProcAddress failed"` + arg = DGROUP 0x1313
//!   `"GetScriptMainProc"` + constant 0 (push order 10b0:039e-03a7,
//!   strings byte-verified at file 0x6f6fd/0x6f713) and returns 0;
//!   otherwise the far pointer (dx:ax) is returned and FUN_10b0_04d9
//!   calls through it (unlock_raw.c:25072-25077).
//! * **Driver loop** (`asm 1080:0b10-0c10`): outer loop over the DGROUP
//!   spec-count word DS:[0xc64] via FUN_1080_097f (bound check in
//!   FUN_1080_08c4, `cmp si,[0xc64]` 1080:08e0, decomp `(idx >= 0) &&
//!   (idx < *(int *)0xc64)`); inner loop over the drive-token far-pointer
//!   table at DS:0xc66, 4-byte stride, NULL-terminated (`mov ax,[bx+0xc68]`
//!   / `mov dx,[bx+0xc66]` 1080:0bb8-0xbc8; `cmp dword [bp-8],0`
//!   1080:0bcb). File-image state: count word = 0, entry[0] =
//!   0x0000:0xFFFF (relocated at load), entry[1] = NULL — the table and
//!   count are runtime-initialized DGROUP data, so the port takes them
//!   from the host ([`UnlockLoaderHost::path_spec_count`],
//!   [`UnlockLoaderHost::drive_token`]).
//! * **Candidate construction** (FUN_1080_08c4, asm 1080:08c4-0974):
//!   strcpy the path text into a local (FUN_1000_156c, 1080:08e8-08f3),
//!   if the table token is non-NULL clamp the copy to `8 - token.len()`
//!   bytes and append the token (FUN_1080_0856: `if (8 < len+toklen)
//!   *(buf + (8 - toklen)) = 0; strcat(buf, token)` — asm 1080:08fb-0911,
//!   the classic 8.3 stem budget), then append the extension selected by
//!   the spec word (FUN_1080_0815: `1 → ".dll"` DS:0xc72, `2 → ".rf"`
//!   DS:0xc6e, `0`/other → `""` DS:0xc77; asm 1080:0826-0855) with
//!   strcat (1080:0914-092a). FUN_1118_00d6 then renders the candidate
//!   through the seg-1118 rope and probe-OpenFiles it, returning 0 or
//!   0xffd5 (unlock_raw.c:38743-38764); that probe word lands in the
//!   driver's [bp-0xa] and is **never read** (asm 1080:0b57-0xb5a — no
//!   consumer between the calls). So:
//!   `candidate = truncate(path, 8 - token.len()) + token + ext(spec)`,
//!   and with the NULL token (the 097f shape) no clamp/append happens.
//! * **Probe, error-mode, load** (`asm 1080:0b5a-0xba6`): FUN_1118_009e
//!   copies the rendered candidate into the load buffer ss:[bp-0x212]
//!   ((src, dst) order — the target is what LoadLibrary then opens);
//!   `prev = SetErrorMode(0x8000)` (1080:0b6e-0xb76); `ax =
//!   LoadLibrary(path)` (1080:0b7f-0xb84); `SetErrorMode(prev)`
//!   (1080:0ba3-0xba6). Result split: `di <= 0x20` → `*out = (u32)di`
//!   (a DOS-style error code, `movzx` + store 1080:0b8b-0xb96), else
//!   `*out = 0` (a module handle, 1080:0b98-0xb9e). Only the value **2**
//!   (ERROR_FILE_NOT_FOUND) retries the next token (`cmp dword
//!   es:[bx],2; je 0xbb7` 1080:0bae-0xbb7); any other result exits both
//!   loops (`jmp 0xc01`).
//! * **FUN_10e0_0cc1 pump** is called at exactly two sites: the head of
//!   every inner token iteration (1080:0b31) and immediately before the
//!   return (1080:0c01). Its own body (unlock_raw.c:28759-28783): a
//!   re-entrancy byte at DS:0x1930 guards a TIMEGETTIME delta against the
//!   stamp at DS:0x192c; past 100 ms (or negative) it calls FUN_10e0_0a76
//!   with 0x12080d10, and FUN_10e0_0bb5 with 0x12080d1b when the int at
//!   DS:0x190e is 0. The port models it as the no-arg, ignored-return
//!   host call [`UnlockLoaderHost::pump`].
//! * **Teardown** counterpart for context (not ported here):
//!   FUN_10b0_067f (unlock_raw.c:25144-25158) pairs the handle with
//!   FREELIBRARY.
//!
//! Zero render delta by construction: nothing here touches a framebuffer,
//! layer, or playback path; the module is unwired loader infrastructure
//! exactly like the engine's non-playback paths. Win16 calls
//! (LoadLibrary / GetProcAddress / SetErrorMode), the seg-1118 rope
//! render + OpenFile probe, the pump, the trace sink, and the
//! runtime-initialized DGROUP table data all flow through
//! [`UnlockLoaderHost`] with the exact call shapes above; the decoded
//! string math ([`build_candidate`], [`extension`]) and the loop/failure
//! shapes are plain Rust, 1:1.

use crate::startup::FarPtr;

/// FUN_1050_19ba trace shapes, argument-exact per the push orders.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum TraceCall {
    /// `FUN_1050_19ba("LoadScript: LoadLibraryUsingPath failed:", path,
    /// err)` — asm 10b0:0352-035f (fmt DGROUP:0x12c8, far path
    /// [bp+8]:[bp+6], word [bp-6]).
    LoadScriptFailed { path: String, error: u16 },
    /// `FUN_1050_19ba("GetProcAddress failed", "GetScriptMainProc", 0)`
    /// — asm 10b0:039e-03a8 (fmt DGROUP:0x12fd, arg DGROUP:0x1313,
    /// constant 0).
    GetProcAddressFailed,
}

/// DGROUP 0x12c8 (file 0x6f6c8): `"LoadScript: LoadLibraryUsingPath
/// failed:"`.
pub const LOADSCRIPT_MSG: &str = "LoadScript: LoadLibraryUsingPath failed:";
/// DGROUP 0x12f1 (file 0x6f6f1): the export name GetProcAddress resolves
/// (asm 10b0:0388-038c `push ds; push 0x12f1`).
pub const SCRIPTMAIN: &str = "_SCRIPTMAIN";
/// DGROUP 0x12fd (file 0x6f6fd).
pub const GETPROCADDR_FAILED_MSG: &str = "GetProcAddress failed";
/// DGROUP 0x1313 (file 0x6f713): the trace's first vararg.
pub const GETSCRIPTMAINPROC_MSG: &str = "GetScriptMainProc";
/// FUN_1080_0815 spec 1 → DS:0xc72 (asm 1080:0842-0844). This is the spec
/// FUN_10b0_0321 hard-codes (`push 1`, 10b0:0339).
pub const EXT_DLL: &str = ".dll";
/// FUN_1080_0815 spec 2 → DS:0xc6e (asm 1080:0839-083b).
pub const EXT_RF: &str = ".rf";
/// FUN_1080_0815 spec 0/other → DS:0xc77, the empty string (asm
/// 1080:084b-084f).
pub const EXT_NONE: &str = "";
/// SetErrorMode argument at asm 1080:0b6e.
pub const SET_ERROR_MODE_ARG: u16 = 0x8000;
/// The only LoadLibrary error that retries the next drive token (asm
/// 1080:0bae-0xbb3): `*out == 2`.
pub const ERROR_FILE_NOT_FOUND: u32 = 2;
/// Handle/error split bound: `di <= 0x20` stores di as the error, `> 0x20`
/// stores 0 and keeps di as the module handle (asm 1080:0b86-0xb9e,
/// `cmp di,0x20; ja`).
pub const MODULE_HANDLE_ERROR_MAX: u16 = 0x20;
/// FUN_1118_00d6's OpenFile-probe miss return (unlock_raw.c:38761-38762).
pub const PROBE_MISS: u16 = 0xffd5;

/// FUN_1080_0815 (asm 1080:0815-0855, decomp unlock_raw.c:15756-15776):
/// spec word → static extension far string. 1 → ".dll", 2 → ".rf",
/// everything else → "".
pub fn extension(spec: u16) -> &'static str {
    match spec {
        1 => EXT_DLL,
        2 => EXT_RF,
        _ => EXT_NONE,
    }
}

/// FUN_1080_08c4's decoded byte math (asm 1080:08c4-0974; decomp
/// unlock_raw.c:15800-15848): `candidate = truncate(path, 8 -
/// token.len()) + token + extension(spec)`. The clamp+append pair is
/// FUN_1080_0856 (asm 1080:08fb-0911: `if (8 < len + toklen) *(buf + (8 -
/// toklen)) = 0; FUN_1000_14b6(buf, token)`), the extension append is the
/// strcat at asm 1080:0914-092a. `token == None` is the FUN_1080_097f
/// shape (the dword token arg is 0:0, asm 1080:099c `push 0` twice), which
/// skips the clamp/append entirely.
pub fn build_candidate(path: &str, token: Option<&str>, spec: u16) -> String {
    let mut buf = String::from(path);
    if let Some(token) = token {
        if path.len() + token.len() > 8 {
            buf.truncate(8 - token.len());
        }
        buf.push_str(token);
    }
    buf.push_str(extension(spec));
    buf
}

/// Host seam for the UNLOCK.EXE loader: the Win16 KERNEL/USER calls, the
/// seg-1118 rope render + OpenFile probe (FUN_1118_00d6), the seg-10e0
/// pump (FUN_10e0_0cc1), the FUN_1050_19ba trace sink, and the
/// runtime-initialized DGROUP data (spec count DS:[0xc64], drive-token
/// table DS:0xc66 — file image: count 0, one 0x0000:0xFFFF placeholder,
/// NULL).
pub trait UnlockLoaderHost {
    /// DGROUP count word DS:[0xc64] gating FUN_1080_097f's bound check
    /// (`cmp si,[0xc64]` asm 1080:08e0-08e4). File image: 0.
    fn path_spec_count(&self) -> u16;
    /// DGROUP drive-token far pointer DS:[0xc66 + 4*idx] (asm
    /// 1080:0bb8-0bc8). `None` = the NULL terminator dword.
    fn drive_token(&self, idx: u16) -> Option<String>;
    /// FUN_1118_00d6 rope render + OpenFile probe of the rendered
    /// candidate (call site asm 1080:095d; body unlock_raw.c:38743-38764):
    /// 0 when the file opens, [`PROBE_MISS`] otherwise. The driver stores
    /// the word at [bp-0xa] and never reads it (asm 1080:0b57-0xb5a).
    fn render_probe(&mut self, candidate: &str, idx: u16) -> u16;
    /// FUN_10e0_0cc1 throttled pump (asm 1080:0b31 inner-loop head,
    /// 0xc01 pre-return; body unlock_raw.c:28759-28783). No args, return
    /// ignored.
    fn pump(&mut self);
    /// KERNEL.SetErrorMode (asm 1080:0b6e save with
    /// [`SET_ERROR_MODE_ARG`], 0xba3 restore).
    fn set_error_mode(&mut self, mode: u16) -> u16;
    /// KERNEL.LoadLibrary on the staged candidate (asm 1080:0b7f-0xb84;
    /// the staged bytes are the FUN_1118_009e copy of the rendered
    /// candidate, asm 1080:0b5a-0xb6b). Returns ax: a module handle
    /// (> [`MODULE_HANDLE_ERROR_MAX`]) or an error code.
    fn load_library(&mut self, path: &str) -> u16;
    /// KERNEL.GetProcAddress (asm 10b0:0385-038c): (h_module,
    /// lpProcName) → dx:ax far pointer, 0 on miss.
    fn get_proc_address(&mut self, h_module: u16, name: &str) -> FarPtr;
    /// FUN_1050_19ba trace sink (the decomp renders it as an empty
    /// varargs stub, unlock_raw.c:9676-9687); exact shapes in
    /// [`TraceCall`].
    fn trace(&mut self, call: TraceCall);
}

/// FUN_1080_0b10 (asm 1080:0b10-0c10, decomp unlock_raw.c:15985-16041):
/// the search-path LoadLibrary driver. `out` is the caller's 4-byte error
/// cell (0321's ss:[bp-6]); it is written on every LoadLibrary attempt
/// with the error-or-zero split (`di <= 0x20 → di, else 0`) and only read
/// back by the wrapper. Returns di: the last LoadLibrary ax (the asm
/// returns DI's entry value when no LoadLibrary ran — unspecified in the
/// original; modeled as 0).
pub fn fun_1080_0b10(host: &mut dyn UnlockLoaderHost, path: &str, spec: u16, out: &mut u32) -> u16 {
    let mut idx: u16 = 0; // [bp-4], asm 1080:0b24
    let mut di: u16 = 0;
    'outer: loop {
        // FUN_1080_097f (asm 1080:0be2-0xbfd → 097f-09b8): bound check
        // against DS:[0xc64] plus the NULL-token render/probe; its bool
        // gates the outer loop.
        if idx >= host.path_spec_count() {
            break 'outer;
        }
        let candidate = build_candidate(path, None, spec);
        let _probe = host.render_probe(&candidate, idx); // word → [bp-0xa], unread
        let mut si: u16 = 0; // asm 1080:0b2c
        loop {
            host.pump(); // asm 1080:0b31
            let token = match host.drive_token(si) {
                Some(token) => token,
                None => break, // NULL dword, asm 1080:0bcb-0xbdb → next idx
            };
            let candidate = build_candidate(path, Some(&token), spec); // asm 1080:0b54
            // 08c4's probe-index arg is the OUTER spec word: push word
            // [bp-4], asm 1080:0b47 (si only walks the DS:0xc66 tokens).
            let _probe = host.render_probe(&candidate, idx); // word → [bp-0xa], unread
            // FUN_1118_009e copy (asm 1080:0b5a-0xb6b): the rendered
            // candidate is what LoadLibrary opens; observable in
            // `load_library`'s `path`.
            let prev = host.set_error_mode(SET_ERROR_MODE_ARG); // asm 1080:0b6e-0xb76
            di = host.load_library(&candidate); // asm 1080:0b7f-0xb84
            host.set_error_mode(prev); // asm 1080:0ba3-0xba6
            *out = if di <= MODULE_HANDLE_ERROR_MAX {
                u32::from(di) // movzx + store, asm 1080:0b8b-0xb96
            } else {
                0 // asm 1080:0b98-0xb9e
            };
            if *out != ERROR_FILE_NOT_FOUND {
                break 'outer; // asm 1080:0bae-0xbb5
            }
            si += 1; // asm 1080:0bb7
        }
        idx += 1; // asm 1080:0bdf
    }
    host.pump(); // asm 1080:0c01
    di // asm 1080:0c06 `mov ax, di`
}

/// FUN_10b0_0321 (asm 10b0:0321-0372, decomp unlock_raw.c:24882-24899) —
/// the "LoadScript: LoadLibraryUsingPath" wrapper: drive
/// [`fun_1080_0b10`] with the hard-coded spec 1 (".dll"), gate on the
/// error dword, trace + return 0 on failure, else return the module
/// handle.
pub fn fun_10b0_0321(host: &mut dyn UnlockLoaderHost, path: &str) -> u16 {
    // asm 10b0:0334-0338: the local dword at ss:[bp-6]. The original
    // leaves it stack-garbage until the driver's first store; modeled
    // from 0 (see module docs).
    let mut err: u32 = 0;
    let ax = fun_1080_0b10(host, path, 1, &mut err); // push 1, asm 10b0:0339
    if err != 0 {
        // asm 10b0:034b-0x0364: cmp dword [bp-6],0 / je; then the trace
        // (fmt, far path, error word) and xor si,si.
        host.trace(TraceCall::LoadScriptFailed {
            path: path.to_string(),
            error: err as u16, // the asm pushes only the low word [bp-6]
        });
        return 0;
    }
    ax // asm 10b0:0369 mov ax, si
}

/// FUN_10b0_0373 (asm 10b0:0373-03bc, decomp unlock_raw.c:24903-24920) —
/// resolve `_SCRIPTMAIN` in the loaded module. `h_module` is the word
/// param at [bp+6] (the handle FUN_10b0_0321 returned; stored at
/// record+0x20 by FUN_10b0_05e4, unlock_raw.c:25139-25141). Returns the
/// dx:ax far pointer to the export, or the null far pointer after the
/// trace.
pub fn fun_10b0_0373(host: &mut dyn UnlockLoaderHost, h_module: u16) -> FarPtr {
    let far = host.get_proc_address(h_module, SCRIPTMAIN); // asm 10b0:0385-038c
    if far == FarPtr::default() {
        // asm 10b0:0397-03ad: cmp dword [bp-6],0 / jne; then the trace
        // (fmt, "GetScriptMainProc", 0) and the zero store.
        host.trace(TraceCall::GetProcAddressFailed);
        return FarPtr::default();
    }
    far // dx:ax restore, asm 10b0:03b0-03b3
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Hand-held host: records every seam call in order and replays a
    /// script of LoadLibrary results (hand-computed fixtures from the asm
    /// shapes above).
    #[derive(Default)]
    struct Mock {
        spec_count: u16,
        tokens: Vec<Option<&'static str>>,
        load_results: Vec<u16>,
        lib: u16,
        proc: FarPtr,
        events: Vec<Event>,
        prev_mode: u16,
    }

    #[derive(Debug, PartialEq, Eq)]
    enum Event {
        Probe(String, u16),
        Pump,
        SetErrorMode(u16),
        Load(String),
        GetProc(u16, String),
        Trace(TraceCall),
    }

    impl Mock {
        fn pump_runs(&self) -> usize {
            self.events
                .iter()
                .filter(|e| matches!(e, Event::Pump))
                .count()
        }
        fn loads(&self) -> Vec<String> {
            self.events
                .iter()
                .filter_map(|e| match e {
                    Event::Load(p) => Some(p.clone()),
                    _ => None,
                })
                .collect()
        }
    }

    impl UnlockLoaderHost for Mock {
        fn path_spec_count(&self) -> u16 {
            self.spec_count
        }
        fn drive_token(&self, idx: u16) -> Option<String> {
            self.tokens
                .get(idx as usize)
                .and_then(|t| t.as_deref())
                .map(String::from)
        }
        fn render_probe(&mut self, candidate: &str, idx: u16) -> u16 {
            self.events.push(Event::Probe(candidate.to_string(), idx));
            PROBE_MISS // the miss word — the driver must ignore it
        }
        fn pump(&mut self) {
            self.events.push(Event::Pump);
        }
        fn set_error_mode(&mut self, mode: u16) -> u16 {
            self.events.push(Event::SetErrorMode(mode));
            std::mem::replace(&mut self.prev_mode, mode)
        }
        fn load_library(&mut self, path: &str) -> u16 {
            self.events.push(Event::Load(path.to_string()));
            if self.load_results.is_empty() {
                0
            } else {
                self.load_results.remove(0)
            }
        }
        fn get_proc_address(&mut self, h_module: u16, name: &str) -> FarPtr {
            self.events.push(Event::GetProc(h_module, name.to_string()));
            self.proc
        }
        fn trace(&mut self, call: TraceCall) {
            self.events.push(Event::Trace(call));
        }
    }

    const PATH: &str = "UNMAIN16";
    const HANDLE: u16 = 0x02A1;
    const ENTRY: FarPtr = FarPtr::new(0x10F0, 0x0056);

    #[test]
    fn extension_table() {
        // asm 1080:0826-0855: 0→0xc77 "", 1→0xc72 ".dll", 2→0xc6e ".rf",
        // other → 0xc77 "".
        assert_eq!(extension(0), "");
        assert_eq!(extension(1), ".dll");
        assert_eq!(extension(2), ".rf");
        assert_eq!(extension(3), "");
        assert_eq!(extension(0xFFFF), "");
    }

    #[test]
    fn candidate_null_token_is_path_plus_ext() {
        // 097f shape: dir dword = 0:0 (asm 1080:099c), no clamp/append.
        assert_eq!(build_candidate(PATH, None, 1), "UNMAIN16.dll");
        assert_eq!(build_candidate(PATH, None, 2), "UNMAIN16.rf");
        assert_eq!(build_candidate(PATH, None, 0), PATH);
    }

    #[test]
    fn candidate_token_clamp_is_83_stem_budget() {
        // FUN_1080_0856: 8 < len+toklen → truncate(path, 8 - toklen),
        // then strcat token, then strcat ext (asm 1080:08fb-092a).
        // "UNMAIN16" (8) + "AA" (2) > 8 → "UNMAIN" + "AA" + ".dll".
        assert_eq!(build_candidate(PATH, Some("AA"), 1), "UNMAINAA.dll");
        // "ABC" (3) + ".\\" (2) ≤ 8 → no clamp.
        assert_eq!(build_candidate("ABC", Some(".\\"), 1), "ABC.\\.dll");
        // Exactly 8 total: no clamp.
        assert_eq!(build_candidate("UNMAIN", Some("16"), 1), "UNMAIN16.dll");
    }

    #[test]
    fn driver_retries_only_on_error_two() {
        // count=1, tokens ["AA","BB",NULL]; LoadLibrary: 2 then 0x2A.
        // Hand-trace of asm 1080:0b10-0c10:
        // idx 0: 097f probe "UNMAIN16.dll" → true; si 0: pump, token
        //   "AA" → candidate "UNMAINAA.dll" (clamp 8→6), pump? no — pump
        //   precedes token read; LoadLibrary → 2 → *out=2 → retry;
        // si 1: pump, token "BB" → "UNMAINBB.dll", LoadLibrary → 0x2A →
        //   *out=0 → break 'outer; pump; return 0x2A.
        let mut host = Mock {
            spec_count: 1,
            tokens: vec![Some("AA"), Some("BB"), None],
            load_results: vec![2, HANDLE],
            ..Mock::default()
        };
        let mut err: u32 = 0xEE; // driver overwrites it on every load
        let ax = fun_1080_0b10(&mut host, PATH, 1, &mut err);
        assert_eq!(ax, HANDLE);
        assert_eq!(err, 0); // handle > 0x20 stores 0 (asm 1080:0b98)
        assert_eq!(
            host.loads(),
            vec!["UNMAINAA.dll".to_string(), "UNMAINBB.dll".to_string()]
        );
        assert_eq!(host.pump_runs(), 3); // two inner heads + pre-return
        // SetErrorMode save(0x8000)/restore(prev=0) per attempt.
        assert_eq!(
            host.events
                .iter()
                .filter(|e| matches!(e, Event::SetErrorMode(m) if *m == SET_ERROR_MODE_ARG))
                .count(),
            2
        );
        // Probe words land but are ignored: the 097f pass ("UNMAIN16.dll")
        // plus one 08c4 render per token attempt.
        assert_eq!(
            host.events
                .iter()
                .filter(|e| matches!(e, Event::Probe(_, _)))
                .count(),
            3
        );
    }

    #[test]
    fn driver_null_token_advances_component() {
        // token "AA" misses with 2, then the table ends: idx advances,
        // count=1 stops the outer loop, di = last LoadLibrary ax.
        let mut host = Mock {
            spec_count: 1,
            tokens: vec![Some("AA"), None],
            load_results: vec![2],
            ..Mock::default()
        };
        let mut err: u32 = 0;
        let ax = fun_1080_0b10(&mut host, PATH, 1, &mut err);
        assert_eq!(ax, 2);
        assert_eq!(err, 2); // error ≤ 0x20 stored raw (asm 1080:0b8b)
        assert_eq!(host.loads(), vec!["UNMAINAA.dll".to_string()]);
        // The null-discovery pass pumps at its head before the NULL
        // check (asm 1080:0b31 precedes 0xbcb): two inner heads +
        // pre-return.
        assert_eq!(host.pump_runs(), 3);
    }

    #[test]
    fn driver_zero_count_is_inert() {
        // File-image DGROUP: count word 0 → 097f false on idx 0; no
        // probes, no loads; only the pre-return pump runs (asm 1080:0c01)
        // and ax is the modeled entry-DI 0.
        let mut host = Mock::default();
        let mut err: u32 = 0;
        let ax = fun_1080_0b10(&mut host, PATH, 1, &mut err);
        assert_eq!(ax, 0);
        assert_eq!(err, 0);
        assert!(host.loads().is_empty());
        assert_eq!(host.pump_runs(), 1);
    }

    #[test]
    fn wrapper_0321_success_returns_handle_silent() {
        let mut host = Mock {
            spec_count: 1,
            tokens: vec![Some("AA"), None],
            load_results: vec![HANDLE],
            ..Mock::default()
        };
        let h = fun_10b0_0321(&mut host, PATH);
        assert_eq!(h, HANDLE);
        assert!(!host.events.iter().any(|e| matches!(e, Event::Trace(_))));
        // The hard-coded spec 1 (asm 10b0:0339): every candidate ".dll".
        assert!(host
            .loads()
            .iter()
            .all(|p| p.ends_with(EXT_DLL)));
    }

    #[test]
    fn wrapper_0321_error_traces_and_returns_zero() {
        let mut host = Mock {
            spec_count: 1,
            tokens: vec![Some("AA"), None],
            load_results: vec![5], // ERROR_PATH_NOT_FOUND, ≠ 2 → no retry
            ..Mock::default()
        };
        let h = fun_10b0_0321(&mut host, PATH);
        assert_eq!(h, 0);
        assert_eq!(
            host.events.last(),
            Some(&Event::Trace(TraceCall::LoadScriptFailed {
                path: PATH.to_string(),
                error: 5,
            }))
        );
    }

    #[test]
    fn wrapper_0321_file_not_found_exhausts_to_trace() {
        // Every token misses with 2, table + count exhaust: err = 2, the
        // wrapper still traces (asm 10b0:034b gates on the dword only).
        let mut host = Mock {
            spec_count: 1,
            tokens: vec![Some("AA"), None],
            load_results: vec![2],
            ..Mock::default()
        };
        let h = fun_10b0_0321(&mut host, PATH);
        assert_eq!(h, 0);
        assert_eq!(
            host.events.last(),
            Some(&Event::Trace(TraceCall::LoadScriptFailed {
                path: PATH.to_string(),
                error: u16::try_from(ERROR_FILE_NOT_FOUND).unwrap(),
            }))
        );
    }

    #[test]
    fn wrapper_0373_hit_returns_far_pointer_silent() {
        let mut host = Mock {
            proc: ENTRY,
            ..Mock::default()
        };
        let far = fun_10b0_0373(&mut host, HANDLE);
        assert_eq!(far, ENTRY);
        assert_eq!(
            host.events,
            vec![Event::GetProc(HANDLE, SCRIPTMAIN.to_string())]
        );
    }

    #[test]
    fn wrapper_0373_miss_traces_and_returns_null() {
        let mut host = Mock {
            proc: FarPtr::default(),
            ..Mock::default()
        };
        let far = fun_10b0_0373(&mut host, HANDLE);
        assert_eq!(far, FarPtr::default());
        assert_eq!(
            host.events,
            vec![
                Event::GetProc(HANDLE, SCRIPTMAIN.to_string()),
                Event::Trace(TraceCall::GetProcAddressFailed),
            ]
        );
    }
}
