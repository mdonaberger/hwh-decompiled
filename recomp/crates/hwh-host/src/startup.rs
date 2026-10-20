//! hwh-host::startup — the UNMAIN16.DLL `_SCRIPTMAIN` handshake + message
//! dispatch seam (PROGRESS row 90).
//!
//! UNMAIN16 is "Unlock Hollywood"'s script-engine DLL (2 exports: WEP
//! teardown, `_SCRIPTMAIN`). Ground truth: `decomp/unmain16_raw.c` plus NE
//! relocations of `iso_extract/UNMAIN16.DLL` (seg 1008 file base 0x3e00,
//! seg 1010 = DGROUP file base 0x5400; Ghidra recovered only 4 seg-2
//! functions — the dispatchers below were decoded from raw bytes + relocs).
//!
//! Handshake law (both sides, asm-verified):
//!
//! * Host (`FUN_10b0_0529`, unlock_raw.c:25102-25111): zero a 0x7c-byte api
//!   block (`FUN_10b0_03bd`, unlock_raw.c:24927), pre-stamp `api+8 =
//!   0xFFFF_FF84` (the capability request), call `_SCRIPTMAIN(info, api)`.
//! * DLL (`_SCRIPTMAIN` @ 1008:0x0056, decomp unmain16_raw.c:2404-2428):
//!   store `info[0]`/`info[1]` into DGROUP:0xfa6/0xfaa; if
//!   `api+8 == 0xFFFF_FF84`, install the four far dispatchers at
//!   `api+0x14/0x70/0x74/0x78` (`FUN_1008_108e`, unmain16_raw.c:2432-2454;
//!   targets 1008:0x1060/0xcd3/0xd6d/0xdea via NE relocs at file
//!   0x3ea6-0x3ed9); ALWAYS stamp `api[0]=0x6a`, `api[1]=0x5c4` (1476 =
//!   369*4), `api[2]=0x7c`; `api+0x28 = far 1008:0x0041` (DS-init no-op
//!   thunk: `pop ds; pop bp; dec bp; retf`).
//! * Host validation (`FUN_10b0_0401`, unlock_raw.c:24987-25007), in order:
//!   `api[0]==0x6a` else "attempt to use script %s having…", `api[1]==0x5c4`,
//!   `api[2]==0x7c`, then `api+0x14 != 0` else "script %s has no play
//!   function". A DLL that never saw the request magic leaves +0x14 zero and
//!   fails exactly there — that IS the negotiation.
//!
//! Dispatcher routing (msg id at msg+0x20; field at msg+0x26):
//!
//! | slot  | entry      | 0x3b7/0x3ea/0x3ef | 0x3b8       | 0xc8..=0xcb                 |
//! |-------|------------|-------------------|-------------|-----------------------------|
//! | +0x14 | 1008:0x1060 | registers DLL callback 1008:0xe96 with host slot +0x3b8 (id 0xa), returns 1                       ||
//! | +0x70 | 1008:0x0cd3 | 1008:0x6cf         | 1008:0x884 (ret 1) | host +0x400, mode 0xa, data = bound table |
//! | +0x74 | 1008:0x0d6d | 1008:0x74c (4 args) | 1008:0x89c (4 args) | no arm (plain return)      |
//! | +0x78 | 1008:0x0dea | 1008:0x841 (stub)  | 1008:0x94a (stub) | records msg+0x26 into DGROUP:0x1b0 |
//!
//! Dispatcher +0x78 snapshots msg+0x26 into DGROUP:0xfae on every call
//! (1008:0xdfb-0xe02). The bound table at DGROUP:0x1ac/0x1ae is installed by
//! `FUN_1008_0c96(table, idx)`, which also clears DGROUP:0x1b0 and re-binds
//! via host slot +0x3e0 with id `0xc8+idx`.
//!
//! Host info-table slots exercised (called through `info[0]`, stored at
//! DGROUP:0xfa6): +0x3b8 callback registration, +0x3e0 bind, +0x3f8 string
//! fetch, +0x400 message dispatch (5-word far-pascal call: msg, word, mode,
//! far data), +0x580 query, +0x594 acquire(5)/release(value).
//!
//! Verdict on the unlock predicate: the handshake and the 0xc8-0xcb relay
//! carry NO registration state — this is version/capability negotiation plus
//! message plumbing. The registration gate lives host-side (MAIN16 51
//! keygen law, already ported+frozen in `hwh_logic::registration`); the
//! DLL's only self-gate is its CD-check message in DGROUP
//! ("Unlock Hollywood must be run from the directory containing Hollywood
//! High, not from the CD", 1010:0x025a, decomp unmain16_raw.c:1105).
//!
//! No floats, no dependencies.

// The hex-named mirrors below (API_SLOT_0x70/0x74/0x78, MSG_0x3EA/0x3EF)
// keep their binary offset/id spellings verbatim — renaming them would
// break the asm/reloc cite correspondence — hence the scoped lint exception.
#![allow(non_upper_case_globals)]

/// Engine id stamped at api[0] (asm: `mov dword es:[bx], 0x6a`; host checks
/// first, unlock_raw.c:24987).
pub const ENGINE_ID: u16 = 0x6a;
/// Engine size stamped at api[1] = 1476 = 369*4 (host check, unlock_raw.c:24988).
pub const ENGINE_SIZE: u32 = 0x5c4;
/// Api table size stamped at api[2]; also the host's 0x7c-byte block
/// (`FUN_10b0_03bd`) and the "attempt to use script %s having" check
/// (unlock_raw.c:24989).
pub const API_SIZE: u32 = 0x7c;
/// Capability-request magic the host pre-stamps at api+8
/// (`*(script+0x2a) = 0xffffff84`, unlock_raw.c:25108) and the DLL gates on
/// (asm: `cmp dword es:[bx+8], 0xFFFFFF84`).
pub const API_REQUEST_MAGIC: u32 = 0xFFFF_FF84;

/// Byte offset of the "play" dispatcher slot the host requires non-zero
/// (unlock_raw.c:24990; target 1008:0x1060).
pub const API_SLOT_PLAY: usize = 0x14;
/// Byte offset of the message dispatcher taking (msg, word).
pub const API_SLOT_0x70: usize = 0x70;
/// Byte offset of the message dispatcher taking (msg, word, w1, w2).
pub const API_SLOT_0x74: usize = 0x74;
/// Byte offset of the message dispatcher that snapshots msg+0x26.
pub const API_SLOT_0x78: usize = 0x78;

/// Engine code segment of UNMAIN16.DLL (NE segment 2).
pub const SEG_ENGINE: u16 = 0x1008;
/// Auto-data segment of UNMAIN16.DLL (NE segment 3, DGROUP).
pub const SEG_DGROUP: u16 = 0x1010;

/// Host slot +0x3b8: callback registration — the DLL passes (id 0xa, far
/// 1008:0xe96) (1008:0x1071-0x107d).
pub const HOST_CB_REGISTER: u16 = 0x3b8;
/// Host slot +0x3e0: bind — called as (id, -1, -1) by FUN_1008_0c96
/// (1008:0xcc0-0xcc4) and FUN_1008_0856 (1008:0x874-0x878).
pub const HOST_BIND: u16 = 0x3e0;
/// Host slot +0x3f8: string fetch — (msg, word, mode, ss:buf, cap)
/// (1008:0x8c6-0x8ca, 0x790-0x794).
pub const HOST_STR: u16 = 0x3f8;
/// Host slot +0x400: message dispatch — (msg, word, mode, far data)
/// (1008:0xd5e, 0x72b, 0x91b, 0x93a).
pub const HOST_DISPATCH: u16 = 0x400;
/// Host slot +0x594: acquire(5)/release(saved) pair around handler 0x6cf
/// (1008:0x6e7/0x73a).
pub const HOST_ACQUIRE: u16 = 0x594;
/// Host slot +0x580: query returning the 0x7fff-masked handle cached at
/// DGROUP:0x8e (1008:0x5b6).
pub const HOST_QUERY: u16 = 0x580;

/// Engine script-message ids (compared at msg+0x20).
pub const MSG_PLAY: u16 = 0x3b7;
pub const MSG_0x3EA: u16 = 0x3ea;
pub const MSG_0x3EF: u16 = 0x3ef;
pub const MSG_CB: u16 = 0x3b8;
/// Host-relayed id range (dispatchers compare `0xc8 <= id <= 0xcb`).
pub const MSG_RELAY_LO: u16 = 0xc8;
pub const MSG_RELAY_HI: u16 = 0xcb;

/// Relay modes on host slot +0x400: 0xa from dispatcher +0x70 and handler
/// 0x6cf; 0xb from handler 0x89c (1008:0x911/0x92e).
pub const RELAY_MODE_A: u16 = 0xa;
pub const RELAY_MODE_B: u16 = 0xb;

/// DGROUP offset of the static far data relayed by handler 0x89c's
/// `w1 == 0xa` arm (1008:0x92a-0x93f: `push ds; push 0x1a9`).
pub const DGROUP_RELAY_DATA: u16 = 0x1a9;

/// Internal handler/entry offsets in seg 1008 (routing targets, asm-decoded).
pub const FN_PLAY_HANDLER: u16 = 0x6cf; // formats + relays via +0x400 mode 0xa
pub const FN_CB_HANDLER_70: u16 = 0x884; // no-op, returns 1
pub const FN_PLAY_HANDLER_4: u16 = 0x74c; // +0x3f8 fetch + relay, 4 args
pub const FN_CB_HANDLER_74: u16 = 0x89c; // +0x3f8/c29/ad6/b61 + relay mode 0xb
pub const FN_PLAY_HANDLER_78: u16 = 0x841; // DS-thunk stub
pub const FN_CB_HANDLER_78: u16 = 0x94a; // DS-thunk stub
pub const FN_REGISTER: u16 = 0xc96; // installs the relay table (DGROUP:0x1ac)
pub const FN_HOST_CB: u16 = 0xe96; // the DLL callback handed to +0x3b8
pub const FN_BASE26: u16 = 0xc29; // base-26 string decode (first char = LSD)

/// 16-bit far pointer (segment:offset) as passed across the seam.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct FarPtr {
    pub seg: u16,
    pub off: u16,
}

impl FarPtr {
    pub const fn new(seg: u16, off: u16) -> FarPtr {
        FarPtr { seg, off }
    }
}

/// One call issued into the host info table through `info[0]`. Argument
/// shapes are the exact far-pascal pushes decoded at the cited addresses;
/// payloads that depend on undecoded internal formatters (1008:0x617/0xb61)
/// are represented by `data: FarPtr::default()` plus a `buf_cap` field
/// rather than invented content.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum HostCall {
    /// Slot +0x3b8: (id 0xa, far callback 1008:0xe96).
    RegisterCallback { id: u16, callback: FarPtr },
    /// Slot +0x3e0: (id, 0xffff, 0xffff).
    Bind { id: u16 },
    /// Slot +0x3f8: (msg, word, mode, ss:buf, cap).
    FetchString { msg: u16, word: u16, mode: u16, buf_cap: u16 },
    /// Slot +0x400: (msg, word, mode, far data).
    Dispatch { msg: u16, word: u16, mode: u16, data: FarPtr },
    /// Slot +0x594: (arg,) — 5 acquires, the saved ax releases.
    AcquireRelease { arg: u16 },
    /// Slot +0x580: () — returns dx:ax.
    Query,
}

/// Sink for host-table calls; the real host is UNLOCK.EXE's pump
/// (`FUN_10b0_0401`'s module). Returns the 32-bit host answer (dx:ax).
pub trait HostSink {
    fn call(&mut self, slot: u16, call: HostCall) -> u32;
}

/// The 0x7c-byte api block exchanged by `_SCRIPTMAIN` (host zeroes it via
/// `FUN_10b0_03bd`, unlock_raw.c:24927; 0x7c bytes = 31 dwords).
#[derive(Debug, Clone)]
pub struct ApiTable {
    words: [u32; (API_SIZE / 4) as usize],
}

impl ApiTable {
    /// The host's freshly-zeroed block with the request magic pre-stamped at
    /// api+8 (unlock_raw.c:25107-25108).
    pub fn host_requested() -> ApiTable {
        let mut t = ApiTable { words: [0; 31] };
        t.words[2] = API_REQUEST_MAGIC;
        t
    }

    pub fn zeroed() -> ApiTable {
        ApiTable { words: [0; 31] }
    }

    /// api+8: the capability request seen by the DLL's gate (overwritten by
    /// the api-size reply).
    pub fn request_magic(&self) -> u32 {
        self.words[2]
    }

    /// api+0: engine id (u16; the DLL stamps the dword with high word 0).
    pub fn engine_id(&self) -> u16 {
        self.words[0] as u16
    }

    /// api+4: engine size.
    pub fn engine_size(&self) -> u32 {
        self.words[1]
    }

    /// api+8: api size reply (overwrites the request magic).
    pub fn api_size(&self) -> u32 {
        self.words[2]
    }

    fn dispatcher(&self, byte_off: usize) -> FarPtr {
        let v = self.words[byte_off / 4];
        FarPtr::new((v >> 16) as u16, v as u16)
    }

    fn set_dispatcher(&mut self, byte_off: usize, target: FarPtr) {
        self.words[byte_off / 4] = ((target.seg as u32) << 16) | target.off as u32;
    }

    /// api+0x14/0x70/0x74/0x78 — the four installed dispatchers
    /// (`FUN_1008_108e`).
    pub fn dispatchers(&self) -> [FarPtr; 4] {
        [
            self.dispatcher(API_SLOT_PLAY),
            self.dispatcher(API_SLOT_0x70),
            self.dispatcher(API_SLOT_0x74),
            self.dispatcher(API_SLOT_0x78),
        ]
    }

    /// api+0x28: the DLL's no-op far thunk (1008:0x0041).
    pub fn thunk(&self) -> FarPtr {
        self.dispatcher(0x28)
    }
}

/// The DLL's DGROUP runtime slots touched by the seam (all zero-initialized;
/// DGROUP has no relocs at these offsets — they are filled at runtime).
#[derive(Debug, Clone, Default)]
pub struct EngineState {
    /// DGROUP:0xfa6 — `info[0]`, the host info-table far ptr.
    pub info: FarPtr,
    /// DGROUP:0xfaa — `info[1]`.
    pub info1: FarPtr,
    /// DGROUP:0xfae — msg+0x26 snapshot taken by every dispatcher +0x78 call.
    pub last_field26: u16,
    /// DGROUP:0x1ac/0x1ae — the relay table installed by `FUN_1008_0c96`.
    pub relay_table: FarPtr,
    /// DGROUP:0x1b0 — relay word: cleared by `FUN_1008_0c96`, set by the
    /// +0x78 relay arm; `FUN_1008_0c96` returns it.
    pub relay_word: u16,
}

impl EngineState {
    /// DGROUP store of `info[0]` done by `_SCRIPTMAIN`'s prologue (0xfaa
    /// receives the same pair in the binary).
    pub fn store_info(&mut self, info: FarPtr) {
        self.info = info;
        self.info1 = info;
    }
}

/// The DLL-side `_SCRIPTMAIN` reply (`1008:0x0056`; decomp
/// unmain16_raw.c:2404-2428). Stores the host info pointers into its DGROUP
/// slots, installs the dispatchers only when the request magic matches, and
/// ALWAYS stamps the id/size replies.
pub fn script_main(state: &mut EngineState, info: FarPtr, api: &mut ApiTable) {
    state.store_info(info);
    if api.request_magic() == API_REQUEST_MAGIC {
        // FUN_1008_108e (decomp unmain16_raw.c:2432-2454).
        api.set_dispatcher(API_SLOT_PLAY, FarPtr::new(SEG_ENGINE, 0x1060));
        api.set_dispatcher(API_SLOT_0x70, FarPtr::new(SEG_ENGINE, 0xcd3));
        api.set_dispatcher(API_SLOT_0x74, FarPtr::new(SEG_ENGINE, 0xd6d));
        api.set_dispatcher(API_SLOT_0x78, FarPtr::new(SEG_ENGINE, 0xdea));
    }
    api.words[0] = ENGINE_ID as u32;
    api.words[1] = ENGINE_SIZE;
    api.words[2] = API_SIZE; // reply overwrites the request slot
    api.set_dispatcher(0x28, FarPtr::new(SEG_ENGINE, 0x41)); // no-op thunk
}

/// Host-side validation (`FUN_10b0_0401`, unlock_raw.c:24987-25007), checks
/// in the binary's order. `Err` mirrors which trace string UNLOCK.EXE would
/// print.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum ScriptApiError {
    /// "attempt to use script %s having…" (id 0x6a mismatch).
    EngineId { got: u32 },
    /// Second "attempt to use script %s having…" arm (0x5c4 mismatch).
    EngineSize { got: u32 },
    /// Third arm (0x7c mismatch).
    ApiSize { got: u32 },
    /// "script %s has no play function" (api+0x14 still zero — the DLL never
    /// saw the request magic, or is not a play-capable engine).
    NoPlayFunction,
}

pub fn check_script_api(api: &ApiTable) -> Result<(), ScriptApiError> {
    if api.words[0] != ENGINE_ID as u32 {
        return Err(ScriptApiError::EngineId { got: api.words[0] });
    }
    if api.words[1] != ENGINE_SIZE {
        return Err(ScriptApiError::EngineSize { got: api.words[1] });
    }
    if api.words[2] != API_SIZE {
        return Err(ScriptApiError::ApiSize { got: api.words[2] });
    }
    if api.dispatcher(API_SLOT_PLAY) == FarPtr::default() {
        return Err(ScriptApiError::NoPlayFunction);
    }
    Ok(())
}

/// Which arm a dispatcher takes for a message id — the asm routing table.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Route {
    /// Engine handler seg-1008 offset (far call, args per dispatcher).
    Handler(u16),
    /// Host relay through slot +0x400 (only dispatchers +0x70/+0x78 have it).
    Relay,
    /// No match: fall-through return.
    None,
}

pub fn route_0x70(msg_id: u16) -> Route {
    match msg_id {
        MSG_PLAY | MSG_0x3EA | MSG_0x3EF => Route::Handler(FN_PLAY_HANDLER),
        MSG_CB => Route::Handler(FN_CB_HANDLER_70),
        MSG_RELAY_LO..=MSG_RELAY_HI => Route::Relay,
        _ => Route::None,
    }
}

pub fn route_0x74(msg_id: u16) -> Route {
    match msg_id {
        MSG_PLAY | MSG_0x3EA | MSG_0x3EF => Route::Handler(FN_PLAY_HANDLER_4),
        MSG_CB => Route::Handler(FN_CB_HANDLER_74),
        _ => Route::None, // no 0xc8..=0xcb arm: 1008:0xde4 plain retf
    }
}

pub fn route_0x78(msg_id: u16) -> Route {
    match msg_id {
        MSG_PLAY | MSG_0x3EA | MSG_0x3EF => Route::Handler(FN_PLAY_HANDLER_78),
        MSG_CB => Route::Handler(FN_CB_HANDLER_78),
        MSG_RELAY_LO..=MSG_RELAY_HI => Route::Relay, // records only: 1008:0xe73-0xe7a
        _ => Route::None,
    }
}

/// Dispatcher api+0x14 (1008:0x1060): hands the DLL's pump callback
/// (1008:0xe96) to host slot +0x3b8 with id 0xa; always returns 1.
pub fn dispatch_play(sink: &mut dyn HostSink) -> u16 {
    sink.call(
        HOST_CB_REGISTER,
        HostCall::RegisterCallback { id: RELAY_MODE_A, callback: FarPtr::new(SEG_ENGINE, FN_HOST_CB) },
    );
    1
}

/// Dispatcher api+0x70 (1008:0x0cd3): route (msg id, word). Returns the ax
/// law — 1 for every path (handlers 0x6cf/0x884 end in `mov ax,1`; the
/// relay and fall-through arms stamp `mov ax,1` at 1008:0xd66).
pub fn dispatch_0x70(state: &EngineState, sink: &mut dyn HostSink, msg_id: u16, word: u16) -> u16 {
    match route_0x70(msg_id) {
        Route::Relay => {
            // 1008:0xd4a-0xd63: (msg, word, 0xa, bound table) — 10 bytes.
            sink.call(
                HOST_DISPATCH,
                HostCall::Dispatch { msg: msg_id, word, mode: RELAY_MODE_A, data: state.relay_table },
            );
        }
        Route::Handler(FN_CB_HANDLER_70) => {
            // 1008:0x884: no-op, ax = 1. No host traffic.
        }
        Route::Handler(FN_PLAY_HANDLER) => {
            // 1008:0x6cf: acquire(5) → format → relay mode 0xa → release.
            // The formatted buffer content is engine-internal (1008:0x617/
            // 0xb61); the call shape and mode are as decoded.
            let h = sink.call(HOST_ACQUIRE, HostCall::AcquireRelease { arg: 5 }) as u16;
            sink.call(
                HOST_DISPATCH,
                HostCall::Dispatch { msg: msg_id, word, mode: RELAY_MODE_A, data: FarPtr::default() },
            );
            sink.call(HOST_ACQUIRE, HostCall::AcquireRelease { arg: h });
        }
        _ => {}
    }
    1
}

/// Dispatcher api+0x74 (1008:0x0d6d): 4-arg route (msg id, word, w1, w2 —
/// w1/w2 land in si/di at 1008:0xd80-0xd83). Every arm returns via plain
/// `retf` without setting ax (`None`); handler 0x89c's host calls are fully
/// decoded and modeled; handler 0x74c's body tail (past 1008:0x7b8) is not,
/// so that arm records no host traffic here.
pub fn dispatch_0x74(
    _state: &EngineState,
    sink: &mut dyn HostSink,
    msg_id: u16,
    word: u16,
    w1: u16,
    _w2: u16,
) -> Option<u16> {
    if route_0x74(msg_id) == Route::Handler(FN_CB_HANDLER_74) {
        // 1008:0x89c, w1 == 1: fetch a name string, then relay mode 0xb
        // through the c29/ad6/b61 string chain (buffer content internal).
        if w1 == 1 {
            sink.call(
                HOST_STR,
                HostCall::FetchString { msg: msg_id, word, mode: RELAY_MODE_A, buf_cap: 0x32 },
            );
            sink.call(
                HOST_DISPATCH,
                HostCall::Dispatch { msg: msg_id, word, mode: RELAY_MODE_B, data: FarPtr::default() },
            );
        }
        // w1 == 0xa: relay mode 0xb with the static DGROUP:0x1a9 data ptr
        // (1008:0x92a-0x93f).
        if w1 == 0xa {
            sink.call(
                HOST_DISPATCH,
                HostCall::Dispatch {
                    msg: msg_id,
                    word,
                    mode: RELAY_MODE_B,
                    data: FarPtr::new(SEG_DGROUP, DGROUP_RELAY_DATA),
                },
            );
        }
    }
    None
}

/// Dispatcher api+0x78 (1008:0x0dea): snapshots `field26` (msg+0x26) into
/// DGROUP:0xfae on EVERY call, then routes. The 0xc8..=0xcb arm records
/// `field26` into DGROUP:0x1b0 instead of calling out (1008:0xe73-0xe7a).
///
/// Ax law: the unmatched fall-through and the relay arm leave
/// `ax = field26` at the `retf` (set at 1008:0xdfe-0xe02 before the
/// compares; `Some`); handlers 0x841/0x94a end in the Borland DS-thunk call
/// whose returned ax is not claimed here (`None`).
pub fn dispatch_0x78(state: &mut EngineState, msg_id: u16, field26: u16) -> Option<u16> {
    state.last_field26 = field26;
    match route_0x78(msg_id) {
        Route::Relay => {
            state.relay_word = field26;
            Some(field26)
        }
        Route::None => Some(field26),
        Route::Handler(_) => None,
    }
}

/// `FUN_1008_0c96(table, idx)` (1008:0x0c96): install the relay table at
/// DGROUP:0x1ac/0x1ae, clear DGROUP:0x1b0, re-bind via host slot +0x3e0 with
/// id `0xc8+idx`, return the (now zeroed) relay word.
pub fn register_relay_table(
    state: &mut EngineState,
    sink: &mut dyn HostSink,
    table: FarPtr,
    idx: u16,
) -> u16 {
    state.relay_table = table;
    state.relay_word = 0;
    sink.call(HOST_BIND, HostCall::Bind { id: MSG_RELAY_LO.wrapping_add(idx) });
    state.relay_word
}

#[cfg(test)]
mod tests {
    use super::*;

    #[derive(Default)]
    struct Recorder {
        calls: Vec<(u16, HostCall)>,
    }

    impl HostSink for Recorder {
        fn call(&mut self, slot: u16, call: HostCall) -> u32 {
            self.calls.push((slot, call));
            0x1234 // dx:ax
        }
    }

    const INFO: FarPtr = FarPtr::new(0x2000, 0x0100);

    #[test]
    fn reply_stamps_with_request_magic() {
        let mut st = EngineState::default();
        let mut api = ApiTable::host_requested();
        assert_eq!(api.request_magic(), API_REQUEST_MAGIC);
        script_main(&mut st, INFO, &mut api);
        assert_eq!(st.info, INFO);
        assert_eq!(st.info1, INFO);
        assert_eq!(api.engine_id(), ENGINE_ID);
        assert_eq!(api.engine_size(), ENGINE_SIZE);
        assert_eq!(api.api_size(), API_SIZE);
        // FUN_1008_108e targets (NE relocs at file 0x3ea6-0x3ed9).
        assert_eq!(
            api.dispatchers(),
            [
                FarPtr::new(0x1008, 0x1060),
                FarPtr::new(0x1008, 0x0cd3),
                FarPtr::new(0x1008, 0x0d6d),
                FarPtr::new(0x1008, 0x0dea),
            ]
        );
        assert_eq!(api.thunk(), FarPtr::new(0x1008, 0x41));
    }

    #[test]
    fn reply_without_request_magic_still_stamps_but_no_dispatchers() {
        let mut st = EngineState::default();
        let mut api = ApiTable::zeroed();
        script_main(&mut st, FarPtr::default(), &mut api);
        assert_eq!(api.engine_id(), ENGINE_ID);
        assert_eq!(api.engine_size(), ENGINE_SIZE);
        assert_eq!(api.api_size(), API_SIZE);
        assert_eq!(api.dispatchers(), [FarPtr::default(); 4]);
        assert_eq!(check_script_api(&api), Err(ScriptApiError::NoPlayFunction));
    }
    #[test]
    fn host_rejects_in_binary_order() {
        // Each case: a fully negotiated reply, then corrupt one field.
        let mut st = EngineState::default();
        let mut api = ApiTable::host_requested();
        script_main(&mut st, INFO, &mut api);
        api.words[0] = 0x69;
        assert_eq!(check_script_api(&api), Err(ScriptApiError::EngineId { got: 0x69 }));

        let mut st = EngineState::default();
        let mut api = ApiTable::host_requested();
        script_main(&mut st, INFO, &mut api);
        api.words[1] = 0x5c5;
        assert_eq!(check_script_api(&api), Err(ScriptApiError::EngineSize { got: 0x5c5 }));

        let mut st = EngineState::default();
        let mut api = ApiTable::host_requested();
        script_main(&mut st, INFO, &mut api);
        api.words[2] = 0x7d;
        assert_eq!(check_script_api(&api), Err(ScriptApiError::ApiSize { got: 0x7d }));
    }


    #[test]
    fn play_dispatcher_registers_dll_callback() {
        let mut rec = Recorder::default();
        assert_eq!(dispatch_play(&mut rec), 1);
        assert_eq!(
            rec.calls,
            vec![(
                HOST_CB_REGISTER,
                HostCall::RegisterCallback { id: 0xa, callback: FarPtr::new(0x1008, 0xe96) }
            )]
        );
    }

    #[test]
    fn dispatcher_0x70_routes_every_id() {
        let st = EngineState::default();
        let mut rec = Recorder::default();
        // 0x3b7/0x3ea/0x3ef → handler 0x6cf: acquire, relay mode 0xa, release.
        for id in [MSG_PLAY, MSG_0x3EA, MSG_0x3EF] {
            rec.calls.clear();
            assert_eq!(dispatch_0x70(&st, &mut rec, id, 7), 1);
            assert_eq!(
                rec.calls,
                vec![
                    (HOST_ACQUIRE, HostCall::AcquireRelease { arg: 5 }),
                    (
                        HOST_DISPATCH,
                        HostCall::Dispatch { msg: id, word: 7, mode: 0xa, data: FarPtr::default() }
                    ),
                    (HOST_ACQUIRE, HostCall::AcquireRelease { arg: 0x1234 }),
                ]
            );
        }
        // 0x3b8 → no-op 0x884, ax 1, no host traffic.
        rec.calls.clear();
        assert_eq!(dispatch_0x70(&st, &mut rec, MSG_CB, 7), 1);
        assert!(rec.calls.is_empty());
        // Unknown → fall-through stamp, no traffic.
        assert_eq!(dispatch_0x70(&st, &mut rec, 0x1234, 0), 1);
        assert!(rec.calls.is_empty());
    }

    #[test]
    fn dispatcher_0x70_relay_carries_bound_table() {
        let mut st = EngineState::default();
        let mut rec = Recorder::default();
        assert_eq!(register_relay_table(&mut st, &mut rec, FarPtr::new(0x3000, 0x40), 2), 0);
        assert_eq!(st.relay_table, FarPtr::new(0x3000, 0x40));
        assert_eq!(rec.calls, vec![(HOST_BIND, HostCall::Bind { id: 0xc8 + 2 })]);
        rec.calls.clear();
        for id in MSG_RELAY_LO..=MSG_RELAY_HI {
            rec.calls.clear();
            assert_eq!(dispatch_0x70(&st, &mut rec, id, 0x77), 1);
            assert_eq!(
                rec.calls,
                vec![(
                    HOST_DISPATCH,
                    HostCall::Dispatch {
                        msg: id,
                        word: 0x77,
                        mode: 0xa,
                        data: FarPtr::new(0x3000, 0x40)
                    }
                )]
            );
        }
    }

    #[test]
    fn dispatcher_0x74_models_decoded_89c_arms_only() {
        let st = EngineState::default();
        let mut rec = Recorder::default();
        // w1 == 1 arm: fetch + mode-0xb relay (stack-buffer data unclaimed).
        assert_eq!(dispatch_0x74(&st, &mut rec, MSG_CB, 1, 1, 2), None);
        assert_eq!(
            rec.calls,
            vec![
                (HOST_STR, HostCall::FetchString { msg: MSG_CB, word: 1, mode: 0xa, buf_cap: 0x32 }),
                (
                    HOST_DISPATCH,
                    HostCall::Dispatch { msg: MSG_CB, word: 1, mode: 0xb, data: FarPtr::default() }
                ),
            ]
        );
        // w1 == 0xa arm: single mode-0xb relay with the static DGROUP ptr.
        rec.calls.clear();
        assert_eq!(dispatch_0x74(&st, &mut rec, MSG_CB, 2, 0xa, 2), None);
        assert_eq!(
            rec.calls,
            vec![(
                HOST_DISPATCH,
                HostCall::Dispatch {
                    msg: MSG_CB,
                    word: 2,
                    mode: 0xb,
                    data: FarPtr::new(0x1010, 0x1a9)
                }
            )]
        );
        // Other w1: no traffic. 0x74c arms: body tail undecoded, no traffic.
        rec.calls.clear();
        assert_eq!(dispatch_0x74(&st, &mut rec, MSG_CB, 3, 7, 8), None);
        assert_eq!(dispatch_0x74(&st, &mut rec, MSG_PLAY, 1, 1, 2), None);
        assert_eq!(dispatch_0x74(&st, &mut rec, 0xc8, 1, 1, 2), None);
        assert!(rec.calls.is_empty());
    }

    #[test]
    fn dispatcher_0x78_snapshots_and_records() {
        let mut st = EngineState::default();
        // Handler arm: snapshot only; ax is the DS-thunk's (None).
        assert_eq!(dispatch_0x78(&mut st, MSG_PLAY, 0xbeef), None);
        assert_eq!(st.last_field26, 0xbeef);
        // Unmatched: ax = field26.
        assert_eq!(dispatch_0x78(&mut st, 0x99, 3), Some(3));
        assert_eq!(st.last_field26, 3);
        // Relay arm records into DGROUP:0x1b0 and returns field26.
        assert_eq!(dispatch_0x78(&mut st, 0xc9, 0x55), Some(0x55));
        assert_eq!(st.relay_word, 0x55);
        assert_eq!(st.last_field26, 0x55);
    }

    #[test]
    fn routing_tables_match_binary() {
        for id in [MSG_PLAY, MSG_0x3EA, MSG_0x3EF] {
            assert_eq!(route_0x70(id), Route::Handler(FN_PLAY_HANDLER));
            assert_eq!(route_0x74(id), Route::Handler(FN_PLAY_HANDLER_4));
            assert_eq!(route_0x78(id), Route::Handler(FN_PLAY_HANDLER_78));
        }
        assert_eq!(route_0x70(MSG_CB), Route::Handler(FN_CB_HANDLER_70));
        assert_eq!(route_0x74(MSG_CB), Route::Handler(FN_CB_HANDLER_74));
        assert_eq!(route_0x78(MSG_CB), Route::Handler(FN_CB_HANDLER_78));
        for id in MSG_RELAY_LO..=MSG_RELAY_HI {
            assert_eq!(route_0x70(id), Route::Relay);
            assert_eq!(route_0x74(id), Route::None);
            assert_eq!(route_0x78(id), Route::Relay);
        }
        assert_eq!(route_0x70(0x400), Route::None);
    }

    #[test]
    fn api_block_is_exactly_0x7c_bytes() {
        assert_eq!(std::mem::size_of::<ApiTable>(), API_SIZE as usize);
    }
}
