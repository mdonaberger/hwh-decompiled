//! HH16.EXE segment 1130 — the SVTTS/SVTRAN speech loader state machine.
//!
//! Real model of the binary's TTS glue (decomp/hh16_raw.c:42311-42873):
//!
//! | binary          | role                                              |
//! |-----------------|---------------------------------------------------|
//! | `FUN_1130_020e` | init (WndProc WM_CREATE): config, LoadLibrary x2, timer probe, 17x export resolve, SVOpenSpeech |
//! | `FUN_1130_00aa` | export resolve ladder: `_"name"` / `_"base"` / `name` across SVTTS then SVTRAN |
//! | `FUN_1130_0079` | abort latch: one SVAbort per speech session       |
//! | `FUN_1130_0449` | shutdown: close speech, drop modules/timer, zero state |
//! | `FUN_1130_0832` | WndProc: `SVSyncMessages` dispatch (wparam 999..1008) + WM_CREATE/DESTROY/CLOSE/0x1c |
//! | `FUN_1130_0814` | voice param getter: literal u16 table index @0x3c5c |
//!
//! Globals live in DGROUP (seg 1150) at 0x3c44..0x3c78 and 0x8db8..0x8e02; every
//! field below names its offset.
//!
//! OS calls that cannot be modeled without a real engine hang off [`SvtHost`]
//! (LoadLibrary / GetProcAddress / RegisterWindowMessage / timer alloc); the
//! remaining host effects (GetPrivateProfileInt, SetErrorMode, MessageBoxes,
//! FreeLibrary, timer free, SV* export invocation, PostMessage/UpdateWindow)
//! are documented at their step and stay outside the state model. [`NullHost`]
//! reproduces the DLL-absent machine: modules 0, no exports, `init` false.
//!
//! UNWIRED: nothing in the playback path imports this crate; the previous
//! fabricated trait/mock interface appears nowhere in the binary and was
//! removed. Dependency-free, std only, no floats.

/// The 17 SV* exports in FUN_1130_020e resolution order (not slot order):
/// slot = DGROUP far-pointer address, name = the stdcall-decorated string
/// passed to `FUN_1130_00aa`. Slot order is deliberately non-monotonic —
/// 0x8dd4/0x8dd8/0x8ddc are resolved before 0x8dcc/0x8dd0
/// (decomp 42560..42678).
pub const SV_EXPORTS: [(u16, &str); 17] = [
    (0x8dc0, "SVOpenSpeech@20"),
    (0x8dc4, "SVCloseSpeech@4"),
    (0x8dc8, "SVAbort@4"),
    (0x8dd4, "SVTextToPhon@24"),
    (0x8dd8, "SVNarrate@20"),
    (0x8ddc, "SVGetErrorText@12"),
    (0x8dcc, "SVPause@4"),
    (0x8dd0, "SVResume@4"),
    (0x8de0, "SVSetRate@8"),
    (0x8de4, "SVSetPitch@8"),
    (0x8de8, "SVSetF0Perturb@8"),
    (0x8dec, "SVSetF0Range@8"),
    (0x8df0, "SVSetAVBias@8"),
    (0x8df4, "SVSetVowelFactor@8"),
    (0x8df8, "SVSetPersonality@8"),
    (0x8dfc, "SVSetVoicingMode@8"),
    (0x8e00, "SVSetF0Style@8"),
];

/// Voice parameter table at DGROUP bytes 0x3c5c..0x3c71 (11 × u16); the
/// last entry spans 0x3c70..0x3c71. Bytes 0x3c72 onward are the WndProc
/// drop counters ([`SvtState::drop_a`]/[`SvtState::drop_b`]/[`SvtState::lost_time`]),
/// not table padding. `FUN_1130_0814` reads `word [i*2 + 0x3c5c]` with no
/// bounds check.
pub const VOICE_PARAM_TABLE: [u16; 11] = [0, 8, 11, 15, 13, 33, 38, 18, 27, 23, 21];

/// `GetPrivateProfileInt` section in `FUN_1130_020e` (decomp 42502).
pub const CFG_SECTION: &str = "softvoice";
/// `GetPrivateProfileInt` key (decomp 42504).
pub const CFG_KEY: &str = "maxdelay";
/// Default when `engine.ini` lacks the key (decomp 42505: literal 100).
pub const CFG_DEFAULT: u32 = 100;
/// Profile file path (decomp 42507; relative to the Windows working dir).
pub const CFG_FILE: &str = ".\\engine.ini";

/// Host seam for the four OS calls the loader state machine consumes.
///
/// Mirrors the Win16 APIs FUN_1130_020e/FUN_1130_00aa call so tests can drive
/// every path and a future real engine can plug in.
pub trait SvtHost {
    /// `LoadLibrary` (decomp 42524/42531). NE module handle; 0 = absent.
    fn load_library(&self, name: &str) -> u32;
    /// `GetProcAddress` (FUN_1130_00aa). `None` = export not found.
    fn get_proc(&self, module: u32, name: &str) -> Option<u32>;
    /// `RegisterWindowMessage("SVSyncMessages")` (decomp 42498); 0 = none.
    fn register_window_message(&self, name: &str) -> u16;
    /// `FUN_10a8_04ae(0x2000)` timer allocation (decomp 42546); 0 = failed.
    fn alloc_timer(&self) -> u32;
}

/// DLL-absent host: every call fails exactly like the machine without
/// SVTTS.dll/SVTRAN.dll (modules 0, no exports, `init` -> false).
pub struct NullHost;

impl SvtHost for NullHost {
    fn load_library(&self, _name: &str) -> u32 {
        0
    }
    fn get_proc(&self, _module: u32, _name: &str) -> Option<u32> {
        None
    }
    fn register_window_message(&self, _name: &str) -> u16 {
        0
    }
    fn alloc_timer(&self) -> u32 {
        0
    }
}

/// The loader's global state; each field is one DGROUP global.
pub struct SvtState {
    /// 0x3c44 — set once the timer probe succeeds; FUN_1130_020e early-outs
    /// when nonzero and both it and FUN_1130_0832's WM_CREATE branch key off it.
    pub init_done: bool,
    /// 0x3c46 — set alongside `init_done`; "SVTTS timer captured" flag.
    pub loaded: bool,
    /// 0x3c48 — abort latch: FUN_1130_0079 fires SVAbort once per session
    /// (`sync_enabled == 0` gate). NOT reset by shutdown (binary 0449 never
    /// touches it); cleared by the narrate pump before SVNarrate.
    pub sync_enabled: bool,
    /// 0x3c4a — phonemes-pending flag: cleared by init/shutdown/sync-999,
    /// set by the narrate pump when text is queued.
    pub pending: bool,
    /// 0x3c4c — `RegisterWindowMessage("SVSyncMessages")` id.
    pub msg_id: u16,
    /// 0x3c4e — hosting window handle, stored by init, passed to SVOpenSpeech.
    pub hwnd: u16,
    /// 0x3c50 (segment part at 0x3c52) — far pointer to the timer allocated by
    /// FUN_10a8_04ae(0x2000); the 32-bit pair is compared against 0.
    pub timer: u32,
    /// 0x8db8 — `*(u32 far *)timer` captured at init (the timer callback the
    /// allocator parked there; gates the narrate pump). The seam returns one
    /// opaque u32, so the model records the same value — a nonzero marker
    /// that the capture happened.
    pub timer_copy: u32,
    /// 0x3c54 — SVOpenSpeech out-handle. 0 in the model (the SV* invocation
    /// is outside the seam), which makes abort/shutdown skip the export calls
    /// — the same shape as a session that never opened.
    pub speech_handle: u16,
    /// 0x3c56 (u32) — `GetPrivateProfileInt("softvoice", "maxdelay", 100,
    /// ".\engine.ini")`. The profile read is an OS call outside the seam;
    /// the model carries the default (the only value reachable where
    /// engine.ini is absent).
    pub maxdelay: u32,
    /// 0x3c5a — one-shot guard for the "Speech initialization failed."
    /// MessageBox in FUN_1130_00aa (decomp 42433-42440: shown once, then
    /// incremented) and the failure counter itself: [`SvtState::init`]'s
    /// resolve loop bumps it for every export [`SvtState::resolve`] fails
    /// on. The MessageBox is UI outside the pure resolver, so the model
    /// tracks the counter without raising it.
    pub fail_count: u16,
    /// 0x3c72 — "droped phonemes" counter a (sync wparam 999 clears; shows in
    /// the drop stat line 'droped phonemes: %d of %d, lost time %ld (%ld)').
    pub drop_a: u16,
    /// 0x3c74 — drop counter b.
    pub drop_b: u16,
    /// 0x3c78 (u32) — lost-time accumulator of the drop stat line.
    pub lost_time: u32,
    /// 0x8dbc — `LoadLibrary("SVTTS.dll")` NE handle. `> 0x20` gates the whole
    /// resolution path (handles <= 0x20 are Windows reserved/absent).
    pub module_tts: u32,
    /// 0x8dbe — `LoadLibrary("SVTRAN.dll")` NE handle.
    pub module_tran: u32,
    /// 0x8dc0..0x8e02 — the 17 far pointers (seg:off, one dword each), filled
    /// by FUN_1130_00aa in [`SV_EXPORTS`] order; shutdown dwords them all to 0.
    pub exports: [Option<u32>; 17],
}

impl SvtState {
    /// Fresh machine: everything false/0 except `maxdelay` = [`CFG_DEFAULT`]
    /// (100), the only statically nonzero global.
    pub fn new() -> Self {
        SvtState {
            init_done: false,
            loaded: false,
            sync_enabled: false,
            pending: false,
            msg_id: 0,
            hwnd: 0,
            timer: 0,
            timer_copy: 0,
            speech_handle: 0,
            maxdelay: CFG_DEFAULT,
            fail_count: 0,
            drop_a: 0,
            drop_b: 0,
            lost_time: 0,
            module_tts: 0,
            module_tran: 0,
            exports: [None; 17],
        }
    }

    /// FUN_1130_020e (WndProc WM_CREATE caller), exact step order:
    ///
    /// 1. early-out when [`SvtState::init_done`] (returns it),
    /// 2. store `hwnd` @0x3c4e,
    /// 3. `RegisterWindowMessage("SVSyncMessages")` -> msg_id @0x3c4c,
    /// 4. pending @0x3c4a = 0,
    /// 5. `GetPrivateProfileInt([CFG_SECTION], [CFG_KEY], [CFG_DEFAULT],
    ///    [CFG_FILE])` -> maxdelay @0x3c56 (OS call outside the seam; the
    ///    default is what lands when the key is absent),
    /// 6. `SetErrorMode(0x8000)` save/restore around both LoadLibrary calls
    ///    (pure OS-mode juggling, no state) — `LoadLibrary("SVTTS.dll")` and
    ///    `LoadLibrary("SVTRAN.dll")`,
    /// 7. if tts module `<= 0x20`: skip straight to step 12 (DLL-absent path),
    /// 8. `FUN_10a8_04ae(0x2000)` -> timer @0x3c50; if 0: the original
    ///    `FreeLibrary`s SVTTS (only) and returns 0 — modeled as `false`
    ///    (unload is outside the seam),
    /// 9. timer_copy @0x8db8 = `*(u32 far *)timer`,
    /// 10. loaded @0x3c46 = 1, init_done @0x3c44 = 1,
    /// 11. resolve all 17 exports in [`SV_EXPORTS`] order into `exports[]`,
    ///     bumping `fail_count` @0x3c5a per miss,
    /// 12. if init_done: `SVOpenSpeech(&speech_handle, hwnd, 0xffff, 0, 0)`;
    ///     a nonzero return raises the "Speech: svOpen" MessageBox — both the
    ///     export call and the MessageBox are outside the seam, so
    ///     `speech_handle` stays 0.
    ///
    /// Returns `init_done`.
    pub fn init(&mut self, hwnd: u16, host: &impl SvtHost) -> bool {
        if self.init_done {
            return self.init_done;
        }
        self.hwnd = hwnd;
        self.msg_id = host.register_window_message("SVSyncMessages");
        self.pending = false;
        self.maxdelay = CFG_DEFAULT;
        self.module_tts = host.load_library("SVTTS.dll");
        self.module_tran = host.load_library("SVTRAN.dll");
        if self.module_tts > 0x20 {
            self.timer = host.alloc_timer();
            if self.timer == 0 {
                // original: FreeLibrary(SVTTS) here (decomp 42550-42554);
                // unload is outside the seam, state only.
                return false;
            }
            self.timer_copy = self.timer;
            self.loaded = true;
            self.init_done = true;
            for (idx, (_, name)) in SV_EXPORTS.iter().enumerate() {
                let resolved = self.resolve(host, name);
                if resolved.is_none() {
                    // FUN_1130_00aa total miss: after the one-time "Speech
                    // initialization failed." MessageBox, the binary does
                    // `*(int*)0x3c5a = *(int*)0x3c5a + 1` (decomp 42440).
                    // The box is outside the seam; the counter write is
                    // state, so record the miss here.
                    self.fail_count += 1;
                }
                self.exports[idx] = resolved;
            }
        }
        if self.init_done {
            // SVOpenSpeech(&0x3c54, hwnd, 0xffff, 0, 0); nonzero -> "Speech:
            // svOpen" MessageBox (FUN_1130_0000). Export invocation and UI are
            // outside the seam; speech_handle stays 0.
        }
        self.init_done
    }

    /// FUN_1130_00aa export resolve ladder. Six GetProcAddress attempts in
    /// three name-forms, always SVTTS (0x8dbc) before SVTRAN (0x8dbe):
    ///
    /// 1. `"_" + name` on SVTTS
    /// 2. `"_" + name` on SVTRAN
    /// 3. if `name` contains `'@'` (decomp 42402-42407): truncate the shared
    ///    probe buffer at the `'@'` **in place** (asm 0x0137-0x013a zeroes the
    ///    byte), then `"_" + base` on SVTTS
    /// 4. `"_" + base` on SVTRAN
    /// 5. bare form (the same buffer content after the leading `'_'` — i.e.
    ///    the truncated base when step 3 ran) on SVTTS
    /// 6. bare form on SVTRAN
    ///
    /// (The binary makes exactly these six GetProcAddress callsites — asm
    /// 0x00dc/0x0100/0x014e/0x0172/0x019d/0x01c1; the in-place truncation is
    /// why the bare attempts also see the base once an `'@'` was stripped.)
    ///
    /// On total failure the original raises "Speech initialization failed."
    /// once (guarded by `fail_count` @0x3c5a, decomp 42433-42440); that
    /// MessageBox is UI outside this pure resolver.
    pub fn resolve(&self, host: &impl SvtHost, name: &str) -> Option<u32> {
        let mut probe = format!("_{}", name);
        let mut addr = host
            .get_proc(self.module_tts, &probe)
            .or_else(|| host.get_proc(self.module_tran, &probe));
        if let Some(at) = probe.find('@') {
            probe.truncate(at);
            if addr.is_none() {
                addr = host
                    .get_proc(self.module_tts, &probe)
                    .or_else(|| host.get_proc(self.module_tran, &probe));
            }
        }
        if addr.is_none() {
            let bare = &probe[1..];
            addr = host
                .get_proc(self.module_tts, bare)
                .or_else(|| host.get_proc(self.module_tran, bare));
        }
        addr
    }

    /// FUN_1130_0079 abort latch: when a session is open
    /// (`speech_handle != 0`) and not yet latched (`sync_enabled == 0`),
    /// set the latch and call `SVAbort(0x1000, speech_handle)` — the export
    /// call is outside the seam, the latch is the state effect.
    pub fn abort(&mut self) {
        if self.speech_handle != 0 && !self.sync_enabled {
            self.sync_enabled = true;
        }
    }

    /// FUN_1130_0449 shutdown, zeroing exactly the binary's set:
    ///
    /// - if `speech_handle != 0`: `SVAbort` + `SVCloseSpeech` (outside the
    ///   seam), then `speech_handle = 0`, `pending = 0`,
    /// - `FreeLibrary` SVTRAN then SVTTS when `> 0x20` (outside the seam),
    /// - modules @0x8dbc/0x8dbe = 0 and all 17 export dwords @0x8dc0..0x8e02 = 0,
    /// - `pending = 0` (again, unconditional at asm 0x0540), `loaded = 0`,
    ///   `init_done = 0`,
    /// - if `timer != 0`: `FUN_1120_0ddd(timer)` free (outside the seam), then
    ///   `timer = 0`, `timer_copy = 0`.
    ///
    /// `sync_enabled`, `msg_id`, `hwnd`, `maxdelay`, `fail_count` and the drop
    /// counters are deliberately untouched — the binary never clears them here.
    pub fn shutdown(&mut self, _host: &impl SvtHost) {
        if self.speech_handle != 0 {
            // SVAbort(handle); SVCloseSpeech(handle) — export calls outside
            // the seam.
            self.speech_handle = 0;
            self.pending = false;
        }
        self.module_tts = 0;
        self.module_tran = 0;
        for slot in self.exports.iter_mut() {
            *slot = None;
        }
        self.pending = false;
        self.loaded = false;
        self.init_done = false;
        if self.timer != 0 {
            // FUN_1120_0ddd(timer) — timer free outside the seam.
            self.timer = 0;
            self.timer_copy = 0;
        }
    }

    /// FUN_1130_0832 WndProc filter. `Ok` value is the original's return byte:
    /// `false` (0) when the message belongs to the `SVSyncMessages` family —
    /// consumed here, do not DefWindowProc it — `true` (nonzero) otherwise.
    ///
    /// - `msg == msg_id` (0x3c4c), by `wparam`:
    ///   - 999 (0x3e7): [`SvtState::abort`], engine idle callback
    ///     FUN_1080_04e9 (outside the seam), `pending = 0`, drop_a/drop_b/
    ///     lost_time = 0,
    ///   - 1001 (0x3e9): re-posts the message with wparam 999
    ///     (`PostMessage(hwnd, msg_id, 999, lparam)`, outside the seam),
    ///   - 1007 (0x3ef): FUN_1080_0545(`*(u16 far*)(lparam + 8)`) — outside
    ///     the seam,
    ///   - 1008 (0x3f0): `voice_param(*(u16 far*)(lparam + 8))` then
    ///     FUN_1080_0487 + `UpdateWindow(hwnd)` — outside the seam,
    ///   - others (1000, 1002-1006): nothing.
    /// - otherwise:
    ///   - 1 (WM_CREATE): [`SvtState::init`] — the binary passes its own hwnd
    ///     argument; this signature has none, so the stored hwnd is reused,
    ///   - 2 / 0x10 (WM_DESTROY / WM_CLOSE): [`SvtState::abort`] +
    ///     [`SvtState::shutdown`],
    ///   - 0x1c with `wparam == 0` (session end): [`SvtState::abort`],
    ///   - rest: nothing.
    pub fn wndproc_sync(&mut self, msg: u16, wparam: u16, _lparam: u32, host: &impl SvtHost) -> bool {
        if msg == self.msg_id {
            match wparam {
                999 => {
                    self.abort();
                    self.pending = false;
                    self.drop_a = 0;
                    self.drop_b = 0;
                    self.lost_time = 0;
                }
                1001 | 1007 | 1008 => {
                    // PostMessage / FUN_1080_0545 / voice update + invalidate:
                    // host UI effects outside the state seam.
                }
                _ => {}
            }
            false
        } else {
            match msg {
                1 => {
                    self.init(self.hwnd, host);
                }
                2 | 0x10 => {
                    self.abort();
                    self.shutdown(host);
                }
                0x1c if wparam == 0 => self.abort(),
                _ => {}
            }
            true
        }
    }

    /// FUN_1130_0814 voice param getter: `ax = word[i*2 + 0x3c5c]` — a literal
    /// table index with no bounds check (the binary would read past the table;
    /// here the index panics).
    pub fn voice_param(&self, index: usize) -> u16 {
        VOICE_PARAM_TABLE[index]
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::cell::RefCell;

    const TTS: u32 = 0x11_11;
    const TRAN: u32 = 0x22_22;

    /// Records every (module, name) pair handed to `get_proc`; never resolves.
    struct RecordingHost {
        calls: RefCell<Vec<(u32, String)>>,
    }

    impl RecordingHost {
        fn new() -> Self {
            RecordingHost {
                calls: RefCell::new(Vec::new()),
            }
        }
    }

    impl SvtHost for RecordingHost {
        fn load_library(&self, _name: &str) -> u32 {
            0
        }
        fn get_proc(&self, module: u32, name: &str) -> Option<u32> {
            self.calls.borrow_mut().push((module, name.to_string()));
            None
        }
        fn register_window_message(&self, _name: &str) -> u16 {
            0
        }
        fn alloc_timer(&self) -> u32 {
            0
        }
    }

    /// Scripted host: named modules, fixed message id, fixed timer, first-
    /// attempt ("_" + decorated name on the TTS module) export hits.
    struct FakeHost {
        tts: u32,
        tran: u32,
        msg: u16,
        timer: u32,
        proc_calls: RefCell<Vec<(u32, String)>>,
        timer_calls: RefCell<u32>,
    }

    impl FakeHost {
        fn live() -> Self {
            FakeHost {
                tts: TTS,
                tran: TRAN,
                msg: 0x7a19,
                timer: 0x30_00,
                proc_calls: RefCell::new(Vec::new()),
                timer_calls: RefCell::new(0),
            }
        }
    }

    impl SvtHost for FakeHost {
        fn load_library(&self, name: &str) -> u32 {
            match name {
                "SVTTS.dll" => self.tts,
                "SVTRAN.dll" => self.tran,
                _ => 0,
            }
        }
        fn get_proc(&self, module: u32, name: &str) -> Option<u32> {
            self.proc_calls
                .borrow_mut()
                .push((module, name.to_string()));
            if module == self.tts && name.starts_with('_') {
                Some(0x0001_0000 + name.len() as u32)
            } else {
                None
            }
        }
        fn register_window_message(&self, _name: &str) -> u16 {
            self.msg
        }
        fn alloc_timer(&self) -> u32 {
            *self.timer_calls.borrow_mut() += 1;
            self.timer
        }
    }

    /// (a) 17 entries, resolution order puts 0x8dd4 before 0x8dcc, every name
    /// carries its stdcall @N decorator.
    #[test]
    fn sv_exports_resolution_order_and_decorated_names() {
        assert_eq!(SV_EXPORTS.len(), 17);
        let pos = |slot: u16| {
            SV_EXPORTS
                .iter()
                .position(|(s, _)| *s == slot)
                .unwrap_or_else(|| panic!("slot {slot:#06x} missing"))
        };
        let text_to_phon = pos(0x8dd4);
        let pause = pos(0x8dcc);
        assert!(
            text_to_phon < pause,
            "slot 0x8dd4 must be resolved before 0x8dcc"
        );
        for (slot, name) in SV_EXPORTS {
            assert!((0x8dc0..=0x8e00).contains(&slot), "bad slot {slot:#06x}");
            let at = name.rfind('@').unwrap_or_else(|| panic!("{name}: no @N"));
            let args: u32 = name[at + 1..]
                .parse()
                .unwrap_or_else(|_| panic!("{name}: bad @N decorator"));
            assert!(args % 4 == 0 && args > 0, "{name}: stdcall byte count");
        }
        assert_eq!(SV_EXPORTS[0], (0x8dc0, "SVOpenSpeech@20"));
        assert_eq!(SV_EXPORTS[16], (0x8e00, "SVSetF0Style@8"));
        assert_eq!(SV_EXPORTS[6], (0x8dcc, "SVPause@4"));
        assert_eq!(SV_EXPORTS[7], (0x8dd0, "SVResume@4"));
    }

    /// (b) the 11 u16s at DGROUP 0x3c5c.
    #[test]
    fn voice_param_table_matches_dgroup() {
        assert_eq!(
            VOICE_PARAM_TABLE,
            [0, 8, 11, 15, 13, 33, 38, 18, 27, 23, 21]
        );
    }

    /// (c) the engine.ini probe constants.
    #[test]
    fn config_constants_match_engine_ini_probe() {
        assert_eq!(CFG_SECTION, "softvoice");
        assert_eq!(CFG_KEY, "maxdelay");
        assert_eq!(CFG_DEFAULT, 100);
        assert_eq!(CFG_FILE, ".\\engine.ini");
    }

    /// (d) FUN_1130_00aa attempt order for a decorated name, with the in-place
    /// @-truncation: "_name" on TTS/TRAN, then "_base" on TTS/TRAN, then the
    /// bare form — which reads the same truncated buffer, so it is the base
    /// too (asm 0x0137-0x013a zeroes the '@' inside the probe buffer that
    /// attempts 5-6 re-read at 0x0199/0x01bd).
    #[test]
    fn resolve_ladder_order_with_at_truncation() {
        let host = RecordingHost::new();
        let state = SvtState {
            module_tts: TTS,
            module_tran: TRAN,
            ..SvtState::new()
        };
        let resolved = state.resolve(&host, "SVTextToPhon@24");
        assert_eq!(resolved, None);
        assert_eq!(
            *host.calls.borrow(),
            vec![
                (TTS, "_SVTextToPhon@24".to_string()),
                (TRAN, "_SVTextToPhon@24".to_string()),
                (TTS, "_SVTextToPhon".to_string()),
                (TRAN, "_SVTextToPhon".to_string()),
                (TTS, "SVTextToPhon".to_string()),
                (TRAN, "SVTextToPhon".to_string()),
            ]
        );
    }

    /// (d) without an '@' the truncation block is skipped entirely: only the
    /// underscored and bare forms run (4 attempts).
    #[test]
    fn resolve_ladder_without_at_skips_base_forms() {
        let host = RecordingHost::new();
        let state = SvtState {
            module_tts: TTS,
            module_tran: TRAN,
            ..SvtState::new()
        };
        assert_eq!(state.resolve(&host, "NoDecor"), None);
        assert_eq!(
            *host.calls.borrow(),
            vec![
                (TTS, "_NoDecor".to_string()),
                (TRAN, "_NoDecor".to_string()),
                (TTS, "NoDecor".to_string()),
                (TRAN, "NoDecor".to_string()),
            ]
        );
    }

    /// (e) success path: valid modules + resolvable procs -> init_done,
    /// loaded, all 17 exports filled in SV_EXPORTS order (first ladder
    /// attempt hits), timer captured, hwnd + msg id stored.
    #[test]
    fn init_success_fills_exports() {
        let host = FakeHost::live();
        let mut state = SvtState::new();
        let ok = state.init(0x0a11, &host);
        assert!(ok);
        assert!(state.init_done);
        assert!(state.loaded);
        assert_eq!(state.hwnd, 0x0a11);
        assert_eq!(state.msg_id, host.msg);
        assert_eq!(state.maxdelay, CFG_DEFAULT);
        assert_eq!(state.module_tts, TTS);
        assert_eq!(state.module_tran, TRAN);
        assert_eq!(state.timer, host.timer);
        assert_eq!(state.timer_copy, state.timer);
        assert_eq!(
            state.exports.len(),
            17,
            "exports must be filled for every slot"
        );
        for (idx, export) in state.exports.iter().enumerate() {
            assert!(export.is_some(), "export {idx} unresolved");
        }
        let calls = host.proc_calls.borrow();
        assert_eq!(calls.len(), 17, "one ladder hit per export");
        for ((module, name), (_, expect)) in calls.iter().zip(SV_EXPORTS.iter()) {
            assert_eq!(*module, TTS);
            assert_eq!(name, &format!("_{}", expect));
        }
    }

    /// (f) tts module at the 0x20 boundary gates everything: no timer, no
    /// GetProcAddress, no exports, init_done stays false. SVTRAN being loaded
    /// proves the TTS handle is the gate.
    #[test]
    fn init_skips_resolution_when_tts_module_at_or_below_20h() {
        let host = FakeHost {
            tts: 0x20,
            tran: TRAN,
            ..FakeHost::live()
        };
        let mut state = SvtState::new();
        assert!(!state.init(1, &host));
        assert!(!state.init_done);
        assert!(!state.loaded);
        assert!(host.proc_calls.borrow().is_empty());
        assert_eq!(*host.timer_calls.borrow(), 0);
        assert!(state.exports.iter().all(|e| e.is_none()));
    }

    /// (g) timer allocation failure: init returns false before any resolution;
    /// init_done stays false (the original frees SVTTS here).
    #[test]
    fn init_fails_when_timer_allocation_returns_zero() {
        let host = FakeHost {
            timer: 0,
            ..FakeHost::live()
        };
        let mut state = SvtState::new();
        assert!(!state.init(1, &host));
        assert!(!state.init_done);
        assert!(!state.loaded);
        assert_eq!(*host.timer_calls.borrow(), 1);
        assert!(host.proc_calls.borrow().is_empty());
        assert!(state.exports.iter().all(|e| e.is_none()));
    }

    /// (h) shutdown zeroes exactly the binary's set (FUN_1130_0449) and
    /// deliberately not the rest.
    #[test]
    fn shutdown_zeroes_exactly_the_binary_zero_set() {
        let host = FakeHost::live();
        let mut state = SvtState::new();
        assert!(state.init(0x0a11, &host));
        // A live session plus leftovers the binary's shutdown never touches.
        state.speech_handle = 0xbeef;
        state.sync_enabled = true;
        state.fail_count = 1;
        state.drop_a = 3;
        state.drop_b = 5;
        state.lost_time = 9;
        state.shutdown(&host);
        // Zeroed by FUN_1130_0449:
        assert_eq!(state.speech_handle, 0);
        assert!(!state.pending);
        assert_eq!(state.module_tts, 0);
        assert_eq!(state.module_tran, 0);
        assert!(state.exports.iter().all(|e| e.is_none()));
        assert!(!state.loaded);
        assert!(!state.init_done);
        assert_eq!(state.timer, 0);
        assert_eq!(state.timer_copy, 0);
        // Left alone by FUN_1130_0449 (asm touches none of these):
        assert!(state.sync_enabled, "0x3c48 not cleared by shutdown");
        assert_eq!(state.msg_id, host.msg);
        assert_eq!(state.hwnd, 0x0a11);
        assert_eq!(state.maxdelay, CFG_DEFAULT);
        assert_eq!(state.fail_count, 1);
        assert_eq!(state.drop_a, 3);
        assert_eq!(state.drop_b, 5);
        assert_eq!(state.lost_time, 9);
    }

    /// (i) voice_param indexes the table literally, 0..10.
    #[test]
    fn voice_param_indexes_table_directly() {
        let state = SvtState::new();
        for (idx, expect) in VOICE_PARAM_TABLE.iter().enumerate() {
            assert_eq!(state.voice_param(idx), *expect);
        }
        assert_eq!(state.voice_param(0), 0);
        assert_eq!(state.voice_param(10), 21);
    }
}
