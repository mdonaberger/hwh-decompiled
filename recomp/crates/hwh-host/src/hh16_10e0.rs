//! hwh-host::hh16_10e0 — HH16.EXE/UNLOCK.EXE seg 10e0 + 10e8, the
//! `engine\soundsw.c` wave-sound subsystem (the `qwave*` family: callback
//! queue, channel kill-mask, mac-sound stream records, the rotating prep
//! buffers + mixer, waveOut device lifecycle, and the seg-10e8 spot-list
//! loader), ported 1:1 from `decomp/hh16_raw.c` and `decomp/unlock_raw.c`.
//!
//! HH16 and UNLOCK carry byte-identical code for both segments (sha
//! differs only in DGROUP-immediate operands; instruction streams align
//! 1:1 — 4511 + 962 capstone lines each, zero structural mismatches), so
//! every body is ported once citing both decomp files. DGROUP offsets
//! differ per binary; the HH16 value is primary and the UNLOCK twin is
//! listed per constant below.
//!
//! # Segment mapping (this lane's asm ground truth)
//!
//! Ghidra label law `cite = 0x1000 + 8*(row-1)` maps `10e0` to NE entry
//! **31** (HH16 file 0x4f600, len 0x2dec) and `10e8` to entry **32**
//! (file 0x52a00, len 0x993); UNLOCK `10e0` = entry **33** (file
//! 0x4da00) and `10e8` = entry **34** (file 0x50e00). Verified against
//! the decomp segment annotations (`FUN_10e0_0000` "Offset: 0004f600"),
//! the `10e0:14ff` "Times" file-offset cite (0x50aff = 0x4f600+0x14ff),
//! and the entry-31 prologue bytes (`FUN_10e0_002a`'s `mov word
//! [bx+0x7834],0` clear loop). The `tools/dis_ne.py` HH16 base pin (=1)
//! predates this law and maps 10e0 to a memcmp-family body — not used
//! here. NE fixup blocks sit at file `seg_base+slen`, `WORD count` then
//! count×8 records read `<HHHH` = (flags, src_off, tgt_row, tgt_off)
//! with target cite = `0x1000+8*(tgt_row-1)`; verified on record 18
//! (src 0x0d → 1000:0x41cb) and every annotated callee below. Both
//! binaries' fixup streams are byte-identical (182 + 85 records).
//!
//! # Functions ported (decomp `hh16_raw.c` | `unlock_raw.c`, asm
//! capstone 16-bit over the NE segment; asm ranges are inclusive)
//!
//! | Function | hh16 decomp | unlock decomp | asm |
//! |---|---|---|---|
//! | `FUN_10e0_0000` (trace stub) | :28306-28329 | :28110-28133 | 29:0x0000-0x0014 |
//! | `FUN_10e0_002a` (kill-mask clear) | :28331-28348 | :28135-28152 | 29:0x002a-0x0052 |
//! | `FUN_10e0_0053` (free snd by id) | :28350-28368 | :28154-28172 | 29:0x0053-0x0091 |
//! | `FUN_10e0_0107` (mask sweep) | :28370-28406 | :28174-28210 | 29:0x0107-0x0188 |
//! | `FUN_10e0_02bd` (hdr unprepare bookkeeping) | :28408-28433 | :28212-28237 | 29:0x02bd-0x030f |
//! | `FUN_10e0_039d` (find 'snd ' record) | :28435-28449 | :28239-28253 | 29:0x039d-0x03d2 |
//! | `FUN_10e0_03d3` (prot-guarded fetch) | :28451-28465 | :28255-28270 | 29:0x03d3-0x0415 |
//! | `FUN_10e0_0468` (fetch loaded-only) | :28468-28488 | :28272-28292 | 29:0x0468-0x04c5 |
//! | `FUN_10e0_04c6` (alloc snd rec 0x54) | :28490-28566 | :28294-28370 | 29:0x04c6-0x0575 |
//! | `FUN_10e0_05d6` (reset channel tables) | :28568-28610 | :28372-28414 | 29:0x05d6-0x077d |
//! | `FUN_10e0_077e` (register callback) | :28612-28638 | :28416-28442 | 29:0x077e-0x0813 |
//! | `FUN_10e0_0814` (waveOut shutdown) | :28640-28669 | :28444-28474 | 29:0x0814-0x08ad |
//! | `FUN_10e0_08ae` (wave init) | :28671-28704 | :28476-28509 | 29:0x08ae-0x0937 |
//! | `FUN_10e0_0938` (buffers teardown) | :28706-28734 | :28511-28539 | 29:0x0938-0x09bd |
//! | `FUN_10e0_09be` (pump/fill driver) | :28736-28774 | :28541-28579 | 29:0x09be-0x0a5d |
//! | `FUN_10e0_0a76` (message pump) | :28776-28859 | :28581-28664 | 29:0x0a76-0x0b42 |
//! | `FUN_10e0_0b43` (finished-hdr sweep) | :28861-28890 | :28666-28695 | 29:0x0b43-0x0bb4 |
//! | `FUN_10e0_0bb5` (double sweep) | :28892-28906 | :28697-28711 | 29:0x0bb5-0x0bd1 |
//! | `FUN_10e0_0bd2` (callback dispatch tick) | :28908-28952 | :28713-28757 | 29:0x0bd2-0x0cc0 |
//! | `FUN_10e0_0cc1` (throttled pump) | :28954-28986 | :28759-28791 | 29:0x0cc1-0x0d2e |
//! | `FUN_10e0_0d68` (mark channel done) | :28988-29008 | :28793-28813 | 29:0x0d68-0x0db0 |
//! | `FUN_10e0_0db1` (stop channel family) | :29010-29030 | :28815-28836 | 29:0x0db1-0x0e16 |
//! | `FUN_10e0_0e8c` (MMOpen trace) | :29033-29046 | :28838-28851 | 29:0x0e8c-0x0ec2 |
//! | `FUN_10e0_0ec3` (finished-channel retire) | :29048-29091 | :28853-28897 | 29:0x0ec3-0x0f9a |
//! | `FUN_10e0_0f9b` (MMDone: mark chain) | :29094-29143 | :28899-28949 | 29:0x0f9b-0x1156 |
//! | `FUN_10e0_1157` (MMClose trace) | :29146-29159 | :28951-28964 | 29:0x1157-0x1191 |
//! | `FUN_10e0_11db` (free channel scan) | :29161-29183 | :28966-28988 | 29:0x11db-0x1214 |
//! | `FUN_10e0_123d` (mix add + clamp) | :29185-29213 | :28990-29018 | 29:0x123d-0x12f1 |
//! | `FUN_10e0_12f2` (open snd record) | :29215-29284 | :29020-29090 | 29:0x12f2-0x14fe |
//! | `FUN_10e0_14ff` (load snd by id pair) | :29287-29455 | :29092-29260 | 29:0x14ff-0x16c3 |
//! | `FUN_10e0_16c4` (reload + open) | :29457-29481 | :29262-29288 | 29:0x16c4-0x172b |
//! | `FUN_10e0_172c` (find by data ptr) | :29485-29519 | :29290-29324 | 29:0x172c-0x178f |
//! | `FUN_10e0_1790` (find by id dword) | :29521-29555 | :29326-29360 | 29:0x1790-0x17f3 |
//! | `FUN_10e0_17f4` (find by sound id) | :29557-29591 | :29362-29396 | 29:0x17f4-0x1858 |
//! | `FUN_10e0_1859` (free loaded snd) | :29593-29650 | :29398-29455 | 29:0x1859-0x19a9 |
//! | `FUN_10e0_19aa` (sweep idle channels) | :29652-29689 | :29457-29494 | 29:0x19aa-0x1a69 |
//! | `FUN_10e0_1a6a` (alloc 6 rot bufs) | :29691-29714 | :29496-29519 | 29:0x1a6a-0x1aae |
//! | `FUN_10e0_1aaf` (select rotation row) | :29716-29745 | :29521-29550 | 29:0x1aaf-0x1b2f |
//! | `FUN_10e0_1b30` (rotate + arm row) | :29747-29770 | :29552-29575 | 29:0x1b30-0x1bb3 |
//! | `FUN_10e0_1bb4` (fill first rot buf) | :29772-29789 | :29577-29594 | 29:0x1bb4-0x1bf8 |
//! | `FUN_10e0_1bf9` (stream read pointer) | :29791-29835 | :29596-29640 | 29:0x1bf9-0x1ce7 |
//! | `FUN_10e0_1ce8` (decode stream chunk) | :29837-30019 | :29642-29824 | 29:0x1ce8-0x2107 |
//! | `FUN_10e0_2108` (mix rotation row) | :30021-30109 | :29826-29914 | 29:0x2108-0x22dc |
//! | `FUN_10e0_22dd` (tail-call 2108) | :30111-30124 | :29916-29929 | 29:0x22dd-0x22f5 |
//! | `FUN_10e0_22f6` (next wave buffer) | :30126-30171 | :29931-29976 | 29:0x22f6-0x237e |
//! | `FUN_10e0_237f` (waveOut device open) | :30173-30308 | :29978-30113 | 29:0x237f-0x24d3 |
//! | `FUN_10e0_24d4` (queue + write hdr) | :30310-30357 | :30115-30162 | 29:0x24d4-0x262b |
//! | `FUN_10e0_2692` (drain channel marks) | :30359-30391 | :30164-30196 | 29:0x2692-0x2709 |
//! | `FUN_10e0_2781` (wave byte position) | :30393-30411 | :30198-30216 | 29:0x2781-0x27ca |
//! | `FUN_10e0_27cb` (samples to msecs) | :30413-30426 | :30218-30231 | 29:0x27cb-0x27fa |
//! | `FUN_10e0_27fc` (synced play clock) | :30428-30458 | :30233-30263 | 29:0x27fc-0x288f |
//! | `FUN_10e0_2b6d` (find channel by vol) | :30460-30490 | :30265-30295 | 29:0x2b6d-0x2bde |
//! | `FUN_10e0_2bdf` (stop + free snd) | :30492-30526 | :30297-30331 | 29:0x2bdf-0x2c75 |
//! | `FUN_10e0_2c76` (queue mac sound) | :30528-30667 | :30333-30472 | 29:0x2c76-0x2deb |
//! | `FUN_10e8_0000` (alloc spots array) | :30669-30698 | :30474-30503 | 30:0x0000-0x0052 |
//! | `FUN_10e8_0053` (load spot list) | :30700-30885 | :30505-30690 | 30:0x0053-0x0714 |
//! | `FUN_10e8_0715` (dispose spot list) | :30887-30923 | :30692-30728 | 30:0x0715-0x07d2 |
//!
//! # ASM-vs-decomp corrections (verified byte-level; ASM wins)
//!
//! * `FUN_1000_41cb` is the Borland stack-check prologue call (reloc
//!   target 1000:0x41cb), not a trace call; its garbled string args are
//!   dropped everywhere (maint.rs/seg10e0.rs law).
//! * `FUN_10e0_05d6` calls the Ghidra-unemitted trace stub at 0x15 with
//!   (op word, buf far, fmt `DGROUP:0x208b`, flag dword 2) in both the
//!   `param_1 == 0` and per-channel arms, *before* clearing the slot —
//!   the decomp dropped the call entirely.
//! * `FUN_10e0_077e`'s slot trace (0x15, fmt `0x20fd`) and the
//!   `MAXCALLBACKS` fatal push a second far arg (`DGROUP:0x213f`) and a
//!   word (0x1e) the decomp flattened.
//! * `FUN_10e0_0814` walks byte `[0x7724+si] == 'P'` (0x50, not the
//!   decomp's unconditional loop) and the block at 0x829 pushing fmt
//!   `0x2150` is unreachable (no branch targets it) — skipped as
//!   compiler residue.
//! * `FUN_10e0_0bd2`: `[0x2040]` is a timeGetTime stamp re-stored every
//!   pass (`mov [0x2040],[bp-0xa]`, asm 0x0c26), not the decomp's
//!   `0x11e00c0c` immediate garble; the decomp also lost the
//!   `inCallBack` fatal's extra (fmt, 0x1e) words (asm 0x0c9f).
//! * `FUN_10e0_0f9b`'s `[0x2022] == 0` path ends at the `qwaveMMDone`
//!   mismatch return; the block at 0x10ab (re-register per-channel
//!   callbacks + unprepare) is unreachable (0x1006 `je 0x10a8` jumps
//!   straight to the common return) — skipped as residue.
//! * `FUN_10e0_12f2`'s type-1 record reads the data offset at rec+0x14,
//!   rate at rec+0x1c (`sar 16`), byte size at rec+0x44 and the extra
//!   dword at rec+0x2a (asm 0x135d-0x13b6); the decomp's `puVar3+10`
//!   render (+0x28) conflated Ghidra's three copies of `*(snd)`. The
//!   type-2 arm uses base copy [bp-6]: +0x0a dword (+0x24), +0x16
//!   (`sar 16`, no ÷1000×1000), +0x12 dword (asm 0x1420-0x145a). The
//!   result record's bit-3 flag is `(si > 1)` (asm 0x1484-0x149e).
//! * `FUN_10e0_14ff` fetches through `FUN_10e0_0468(di, si)` — the
//!   callee's `[bp+8]` (si, the second arg) is the id passed to
//!   `FUN_10e0_039d` (asm 0x15fd vs 0x047a).
//! * `FUN_10e0_1859` releases +0xc when flag 0x20 is SET and +0x8 when
//!   CLEAR (asm 0x1892 `je 0x1927`); both arms re-check the kill mask
//!   via 172c/1790 before `FUN_10c0_1450`, and the trace at 0x1877 is
//!   unreachable.
//! * `FUN_10e0_19aa`'s tail trace calls `FUN_10e0_0000(fmt 0x2553)`
//!   AFTER the loop (decomp placed it inside the empty-arm); the
//!   block at 0x1a32 is unreachable.
//! * `FUN_10e0_1b30` marks the row byte 0x70 and stores the byte-size
//!   dword arg at `[0x7588]`; the trace at 0x1b84 is unreachable.
//! * `FUN_10e0_1ce8` allocates nothing: it computes `rate_bits =
//!   (rec+0x2e > 0x2ee0 ? 2 : 1)`, `bpf = (rec+0x30)/8`, and the
//!   8-bit-mono upscale is `(byte - 0x80) << 7` (asm `add ax,0xff80;
//!   shl ax,7`, 0x1e7d) with the odd-tap interpolator over
//!   `[bp-0x30] = 1,3,5… < words-2`. The dead memset at 0x205c and
//!   trace at 0x20cc are unreachable. The `[bp+0xc]` dword argument is
//!   the byte count (decomp lost it behind `[esp+10]`).
//! * `FUN_10e0_2108` mixes every channel through `FUN_10e0_123d` with
//!   length `ret/2` after the first-row `FUN_1018_015c` copy, tracks
//!   the max ret in `[bp-0x12]` and passes it as `FUN_10e0_1b30`'s
//!   dword argument (decomp called 1b30 with no args).
//! * `FUN_10e0_22f6` pops the 10-byte queue slot `0x7584→0x757a` with a
//!   `rep movsw` of 5 words (asm 0x234d-0x2353).
//! * `FUN_10e0_237f` opens with `waveOutOpen(&[0x2024], -1, fmt=rec,
//!   0, 0, 1)` via the 1020:0x0194 thunk; the `[bp+0xc]` flag makes it
//!   a probe (alloc, open, free, return 1). The format record is the
//!   0x10-byte block itself (`+4` rate dword, `+0xc` = bytes/8 word,
//!   `+0xe` = bytes word, `+8` = bytes/8 × rate dword).
//! * `FUN_10e0_27fc` stores `[0x8846] = [bp-0xe] - now` (asm 0x2865);
//!   the decomp's `lVar3 + -0x11e02842` is an address garble. The
//!   return is `now + [0x8846] + 0x12c` (asm 0x287b-0x2886).
//! * `FUN_10e0_2bdf` passes `-1` as `FUN_10e0_2c76`'s first word and
//!   its byte arg gates the `FUN_10e0_0db1` stop (asm 0x2c10-0x2c4e).
//! * `FUN_10e0_2c76`'s error path formats through `wsprintf` (1028:01a4)
//!   into `ss:[bp-0x5a]` and registers a callback from the data pointer
//!   (asm 0x2d8f-0x2dc4); the trace at 0x2dcb is unreachable.
//! * `FUN_10e8_0053`: the `FUN_10a0_1745` call takes one word
//!   (`[0xf74]`) — the decomp's `0x70` third byte is garble; `n` is the
//!   signed first byte of the sps data (`cwde`).
//!
//! # Ghidra-unemitted band (wave-34 — ported from raw disassembly; no
//! decomp emitter exists for these bodies, the capstone listing IS the
//! spec)
//!
//! All 32 portable census bodies (18 in 29/10e0, 14 in 30/10e8) are
//! ported below, named `FUN_<seg>_<off>` per the hh16_1098.rs asm-only
//! law. Listings via `dis_ne.py iso_extract/HH16.EXE <cite>:<off> <len>
//! --base 3` (HH16 row = cite/8+2; UNLOCK twins re-listed with `--base
//! 5` and diffed — the streams align, only DGROUP immediates differ, so
//! one port cites both). Every `lcall 0,0xffff` was resolved from the
//! NE fixup blocks (10e0: file 0x524ec, 182 records; 10e8: file
//! 0x53393, 85 records) and is cited at its call site.
//!
//! 29 (10e0): `FUN_10e0_0092` 0x0092-0x0106 (kill-mask mark/clear +
//! free-when-clear via 17f4/0053), `FUN_10e0_0189` 0x0189-0x02bc
//! (callback page claimer over the 0xfac-byte `[0x2018]` chain:
//! 0x28-byte slots, +0x20 owning page, +0x24 claim flag; fresh pages
//! link old+4↔new+0), `FUN_10e0_0311` 0x0311-0x039c (page flush:
//! 02bd per claimed slot, free via 1120:0833), `FUN_10e0_0416`
//! 0x0416-0x0467 (fetch, `FUN_10a0_1a1e` size probe, ≤ 0x20000 signed
//! re-find through 039d), `FUN_10e0_0576` 0x0576-0x0598
//! (`FUN_10c0_1450` trampoline), `FUN_10e0_0599` 0x0599-0x05d5
//! (fetch + release-if-resident), `FUN_10e0_0a5e` 0x0a5e-0x0a75
//! (`[0x2026]` getter), `FUN_10e0_0d2f` 0x0d2f-0x0d67 (channel-
//! occupied query honoring `[0x2022]`), `FUN_10e0_0e17` 0x0e17-0x0e8b
//! (abort: 1130:0079, `img_playing`=1, 05d6(0), mix far pair = 0,
//! 0db1(0), six 0x4000 header-buffer zeros, pump, 0814),
//! `FUN_10e0_1192` 0x1192-0x1214 ("Wave error #%u/%d" via 1028:01a4 +
//! 1028:0001 PASCAL box "Blt Engine Sound"), `FUN_10e0_1215`
//! 0x1215-0x123c (free-channel query, silent → 0, else 11db),
//! `FUN_10e0_262c` 0x262c-0x2691 (channel volume setter with the solo
//! guard over `[0x75a6]`: positive volumes store only while some
//! OTHER channel is idle), `FUN_10e0_270a` 0x270a-0x276b (volume-match
//! playing query through 2692), `FUN_10e0_276c` 0x276c-0x2780 (STUB:
//! prologue+retf, one-line fn), `FUN_10e0_2890` 0x2890-0x28f4
//! (shutdown + enter silent mode: 0e17 then zeroes 0x8834/36/3a/3e —
//! 0x8842/46 untouched — and the 0x2038/0x201c counters; returns 0),
//! `FUN_10e0_28f5` 0x28f5-0x296f (quiet shutdown: waveOutReset,
//! 0311 flush, waveOutClose, clear device scalars, pump, silent
//! cleared, disarmed), `FUN_10e0_2970` 0x2970-0x2ae4 (queue raw PCM
//! block: silent-only, 237f open at 0x56ee, 0x189 claim, header
//! {+0 data+0x10, +4 len, +0xc original data, +0x10/+0x14 zero},
//! clock stamps 0x883a/0x883e, prepare + claimed++ + write; failed
//! write → 02bd + 0814 + `[0x7590]`=0 + line 0x3f5; success →
//! `[0x2038]`++ + pump), `FUN_10e0_2ae5` 0x2ae5-0x2b6c (stop channels
//! by volume id: non-positive sweeps 1..4 for equal `[0x75a6]` words,
//! 1..4 direct; 05d6 + 0db1 per hit).
//! 30 (10e8): `FUN_10e8_01d3` 0x01d3-0x02eb (GetSpotList: update
//! `[0xf74]`, 'sps#' find with the GetSpotList.2/.3/.4 fatal ladder,
//! signed count byte, 0000 alloc, entries re-point at the CURRENT
//! `[0x631a]` records via 061e — reload/attach, no copies; container
//! released, global untouched), `FUN_10e8_02ec` 0x02ec-0x03c3
//! (FindSpot: five attempts, each decrementing the id word FIRST —
//! ids id-1..id-5 — through 1128:05bb against the entry's +2 sub),
//! `FUN_10e8_03c4` 0x03c4-0x04b5 (same, skipping entries with a clear
//! +0xe word), `FUN_10e8_04b6` 0x04b6-0x061d (nearest spot: 02ec
//! short-circuit, else per-entry 8-byte pair copy via 1000:480f
//! (fixup 0x053c), toward-zero midpoints (mx over words 3/1, my over
//! 2/0), deltas × the 2.0f at DGROUP 0x2a8d through the 1000:0f43 x87
//! binop, sum, 1000:10ce sqrt, 1000:11dd chop-to-long (dx:ax), signed
//! `<` vs the 0x267 bound; returns the best record's id word),
//! `FUN_10e8_061e` 0x061e-0x06aa (find entry by `*P == id` with the
//! GetSpot.1/.2 fatals), `FUN_10e8_06ab` 0x06ab-0x06d2 (raw index),
//! `FUN_10e8_06d3` 0x06d3-0x0714 (ShallowDisposeSpotList: 1120:0833 +
//! double 1120:0284 memerr fatal), `FUN_10e8_07d3` 0x07d3-0x0801
//! (state byte at +0x14), `FUN_10e8_0802` 0x0802-0x0864 (detach: +0xa
//! word, optional 10f0:6111→10f0:6056 chain), `FUN_10e8_0865`/`0886`
//! 0x0865-0x08a6 (detach wrappers, free flag 0/1),
//! `FUN_10e8_08a7` 0x08a7-0x0903 (dispose all: 01d3 reload, 0886 per
//! entry id, 06d3), `FUN_10e8_0904` 0x0904-0x0941 (nearest-spot query
//! packing its two word args into 04b6's point dword),
//! `FUN_10e8_0942` 0x0942-0x0992 (copy the pair to the caller's
//! buffer via 1000:480f, fixup 0x0988).
//!
//! Unreachable code (no branch targets; verified per site): 29:0x0829,
//! 0x116a, 0x1877, 0x1a32, 0x1b84, 0x205c, 0x20cc, 0x2261, 0x25a2,
//! 0x25ff, 0x28a3, 0x2908, 0x291f, 0x2984, 0x2afd, 0x2dcb — dead trace
//! blocks, no modeled state. The dead trace blocks INSIDE ported
//! bodies (29:0x28a3 `InitMoviSnd…`, 29:0x2908 `CloseMoviSnd…`,
//! 29:0x291f `qwaveOutClose:`, 29:0x2984 `PlayMoviSndBufferWin…`,
//! 29:0x2afd `SilenceChan…`) are documented per body and not modeled;
//! their fmts live at DGROUP 0x27d3/0x27f8/0x281e/0x282d/0x2893.
//!
//! # Memory model
//!
//! DGROUP-resident scalars and arrays (kill mask `0x7834`, callback
//! slots `0x7744`, channel tables `0x7592`-`0x75ee`, wave headers
//! `0x7664`, flags `0x7724`, clock block `0x8834`) live in [`Dg`]; far
//! heap objects (snd records, spot records, scratch/rotation buffers,
//! the `[0x2018]` callback page chain) live behind [`SndApi`]'s far
//! memory methods (win16shell_hh16.rs BTreeMap precedent). Far-pointer
//! arithmetic is 16-bit offset wrap with the segment kept
//! ([`Far::disp`]). Where the binary would fault (NULL record after a
//! failed alloc) the port stops at the same point — the sweep loops
//! simply see NIL.
//!
//! **Status: unwired infrastructure** — zero render delta; nothing
//! outside this module's tests consumes it.

#![allow(non_snake_case)]
// FUN_* names are kept verbatim from the decomp for cross-reference.

use crate::maint::Far;

/// HH16 DGROUP selector base — the decomp's `_1150_` label row
/// (`s_MAXCALLBACKS_Exceeded__1150_2128` at file 0x70400+0x2128).
/// UNLOCK's DGROUP para differs (strings at file 0x6ed00) but the code
/// never hard-codes the selector: every DGROUP far value is built
/// `DS:off`.
pub const DGROUP: u16 = 0x1150;

/// `Far` in the DS segment (asm `push ds; push imm16`).
pub const fn dgroup(off: u16) -> Far {
    Far { off, seg: DGROUP }
}

// ── DGROUP offsets (HH16 primary; UNLOCK twin in the comment) ──

/// `[0x0f74]` — word fed to `FUN_10a0_1745` by `FUN_10e8_0053` (UNLOCK
/// 0x0862).
pub const DG_F74: u16 = 0x0f74;
/// `[0x2016]` — the registered "qwave Next Message" id (UNLOCK 0x1902).
pub const DG_WM_NEXT: u16 = 0x2016;
/// `[0x2018/0x1a]` — the callback page chain head (UNLOCK 0x1904/06).
pub const DG_PENDING: u16 = 0x2018;
/// `[0x201c]` — claimed-callback counter (`dec` in 02bd) (UNLOCK
/// 0x1908).
pub const DG_CB_CLAIMED: u16 = 0x201c;
/// `[0x2020]` — mac-sound active flag (UNLOCK 0x190c).
pub const DG_IMG_PLAYING: u16 = 0x2020;
/// `[0x2022]` — silent/movie mode gate (UNLOCK 0x190e).
pub const DG_SILENT: u16 = 0x2022;
/// `[0x2024]` — waveOut device handle (UNLOCK 0x1910).
pub const DG_H_WAVE: u16 = 0x2024;
/// `[0x2026]` — last wave error source line (UNLOCK 0x1912).
pub const DG_ERR_LINE: u16 = 0x2026;
/// `[0x2028]` — playing flag written before waveOutWrite (UNLOCK
/// 0x1914).
pub const DG_PLAYING: u16 = 0x2028;
/// `[0x202a]` — bytes per wave block (UNLOCK 0x1916).
pub const DG_BLOCK_BYTES: u16 = 0x202a;
/// `[0x202b]` — base of the five per-channel '+'/'-' progress bytes
/// (`[0x202b + 1..4]` written; UNLOCK 0x1917).
pub const DG_CHAN_FLAGS: u16 = 0x202b;
/// `[0x2032/0x34]` — current rotation far buffer (UNLOCK 0x191e/20).
pub const DG_CUR_BUF: u16 = 0x2032;
/// `[0x2036]` — rotation index (UNLOCK 0x1922).
pub const DG_CUR_ROW: u16 = 0x2036;
/// `[0x2038]` — queued snd-block counter (UNLOCK 0x1924).
pub const DG_SND_BLOCKS: u16 = 0x2038;
/// `[0x203a]` — in-flight header count (UNLOCK 0x1926).
pub const DG_DONE_COUNT: u16 = 0x203a;
/// `[0x203c/0x3e]` — the 0x4000 streaming scratch buffer (UNLOCK
/// 0x1928/2a).
pub const DG_SCRATCH: u16 = 0x203c;
/// `[0x2040]` — timeGetTime stamp (UNLOCK 0x192c).
pub const DG_LAST_TICK: u16 = 0x2040;
/// `[0x2044]` — re-entrancy byte (UNLOCK 0x1930).
pub const DG_IN_CALLBACK: u16 = 0x2044;
/// `[0x2046]` — dispatch-reentry flag around `FUN_1038_0035` (UNLOCK
/// 0x1932).
pub const DG_REENTRY: u16 = 0x2046;
/// `[0x2048]` — channel of the last decoded chunk (UNLOCK 0x1934).
pub const DG_CUR_CHAN: u16 = 0x2048;
/// `[0x204a]` — refill-defrost counter (UNLOCK 0x1936).
pub const DG_DEFROST: u16 = 0x204a;
/// `[0x631a/0x631c]` — the loaded spot list (seg 10e8) (UNLOCK
/// 0x5a02/04).
pub const DG_SPOT_LIST: u16 = 0x631a;
/// `[0x631e]` — spot-list state word cleared by `FUN_10e8_0715`
/// (UNLOCK 0x5a06).
pub const DG_SPOT_STATE: u16 = 0x631e;
/// `[0x7582]` — active rotation row (UNLOCK 0x6c6a).
pub const DG_ROWS: u16 = 0x7582;
/// `[0x7584/0x86]` — the accumulating mix buffer (UNLOCK 0x6c6c/6e).
pub const DG_MIX_BUF: u16 = 0x7584;
/// `[0x7588]` — mix bytes dword (UNLOCK 0x6c70).
pub const DG_MIX_BYTES: u16 = 0x7588;
/// `[0x758c]` — rotation row copy (UNLOCK 0x6c74).
pub const DG_ROW_COPY: u16 = 0x758c;
/// `[0x758e]` — device-opened flag (UNLOCK 0x6c76).
pub const DG_WAVE_OPEN: u16 = 0x758e;
/// `[0x7590]` — cleared by the unemitted write-failure path (UNLOCK
/// 0x6c78).
pub const DG_PAD_7590: u16 = 0x7590;
/// `[0x7592 + c*4 / 0x7594 + c*4]` — per-channel stream record list
/// heads (off, seg), c = 1..4 (UNLOCK 0x6c7a/6c7c).
pub const DG_CHAN_HEAD: u16 = 0x7592;
/// `[0x75a6 + c*2]` — per-channel volume word, c = 1..4 (UNLOCK
/// 0x6c8e).
pub const DG_CHAN_VOL: u16 = 0x75a6;
/// `[0x75b0 + row*0xa + c*2]` — per-(row, channel) op words, 6 rows ×
/// 5 words, contiguous through `0x75ec` (UNLOCK 0x6c98).
pub const DG_ROT_OPS: u16 = 0x75b0;
/// `[0x75ec + row*0x14 + c*4]` — per-(row, channel) buffer far pairs,
/// contiguous through `0x7664` (UNLOCK 0x6cd4).
pub const DG_ROT_BUFS: u16 = 0x75ec;
/// `[0x7664 + h*0x20]` — the six WAVEOUTHDRs, 0x20 bytes each (UNLOCK
/// 0x6d4c).
pub const DG_HDRS: u16 = 0x7664;
/// `[0x7674 + h*0x20]` — header flags dword (`& 1` = done) (UNLOCK
/// 0x6d5c).
pub const DG_HDR_FLAGS: u16 = 0x7674;
/// `[0x7724 + h]` — header state bytes: 0x44 'D' = done/free, 0x50 'P'
/// = prepared/queued, 0x70 'p' = rotating (UNLOCK 0x6e0c).
pub const DG_HDR_STATE: u16 = 0x7724;
/// `[0x772c + h*4 / 0x772e + h*4]` — per-header buffer far pairs
/// (UNLOCK 0x6e14/16).
pub const DG_HDR_BUFS: u16 = 0x772c;
/// `[0x7744 + q*8]` — callback slots: {buf far, chan word, op word},
/// 0x1e entries (UNLOCK 0x6e2c).
pub const DG_CB_SLOTS: u16 = 0x7744;
/// `[0x7834]` — 0x800-word kill mask; bit `(id & 0xf)` of word
/// `id >> 4` frees the sound (UNLOCK 0x6f1c).
pub const DG_KILL_MASK: u16 = 0x7834;
/// `[0x8836]` — movie-snd start stamp dword (UNLOCK 0x7f1e).
pub const DG_M_START: u16 = 0x8836;
/// `[0x883a]` — wave position dword (getpos sample pair) (UNLOCK
/// 0x7f22).
pub const DG_M_POS: u16 = 0x883a;
/// `[0x883e]` — sync system-time dword (UNLOCK 0x7f26).
pub const DG_M_SYS: u16 = 0x883e;
/// `[0x8842]` — last target dword (UNLOCK 0x7f2a).
pub const DG_M_TARGET: u16 = 0x8842;
/// `[0x8846]` — clock adjustment dword (UNLOCK 0x7f2e).
pub const DG_M_ADJUST: u16 = 0x8846;
/// `[0x8834]` — movie-snd armed word (2970/2890/28f5 sites, unemitted
/// callers) (UNLOCK 0x7f1c).
pub const DG_M_ARMED: u16 = 0x8834;

// ── format / message strings (DGROUP; UNLOCK twin offsets) ──

/// ` callback deleted: op = %d, chan = %d` (UNLOCK 0x1077) — 05d6 arm.
pub const S_CB_DELETED_208B: u16 = 0x208b;
/// same text (UNLOCK 0x1077) — 077e slot trace / re-registration arm.
pub const S_CB_DELETED_20D7: u16 = 0x20d7;
/// same text again (UNLOCK 0x1077) — 05d6's single-channel arm (asm
/// 0x06c0 pushes 0x20b1 where the all-channels arm pushes 0x208b).
pub const S_CB_DELETED_20B1: u16 = 0x20b1;
/// `qwaveAddCallback q[%d]: op = %d, chan = %d` (UNLOCK 0x10e9).
pub const S_CB_ADD_20FD: u16 = 0x20fd;
/// `MAXCALLBACKS Exceeded!` (UNLOCK 0x1114).
pub const S_MAXCALLBACKS: u16 = 0x2128;
/// `qwaveAddCallback` — fatal detail arg (UNLOCK 0x10e9).
pub const S_QWAVEADDCALLBACK: u16 = 0x213f;
/// `qwave Next Message` — RegisterWindowMessage name (UNLOCK 0x1194).
pub const S_QWAVE_NEXT_MSG: u16 = 0x21a8;
/// `qwaveNext p = %d` (UNLOCK 0x11b8).
pub const S_QWAVENEXT: u16 = 0x21cc;
/// `qwCLOSE: count = %d, gWaveOpen = %d, playing = %d, flags = %s`
/// (UNLOCK 0x11c9).
pub const S_QWCLOSE: u16 = 0x21dd;
/// `qwavePlaying %d ` (UNLOCK 0x1207).
pub const S_QWAVEPLAYING: u16 = 0x221b;
/// `inCallBack` (UNLOCK 0x126c).
pub const S_INCALLBACK: u16 = 0x2280;
/// `CheckSndStatus` — fatal detail arg (UNLOCK 0x1218).
pub const S_CHECKSNDSTATUS: u16 = 0x228b;
/// `qwaveStop p = %d chan = %ld` (UNLOCK 0x12a0).
pub const S_QWAVESTOP: u16 = 0x22b4;
/// `qwaveMMOpen` (UNLOCK 0x12cb).
pub const S_QWAVEMMOPEN: u16 = 0x22ef;
/// `qwaveMMDone` (UNLOCK 0x137e).
pub const S_QWAVEMMDONE: u16 = 0x2392;
/// `qwDONE SKIPPED!!: h = %x, hdr = %lx, count = %d  %s` (UNLOCK
/// 0x138a).
pub const S_QWDONE_SKIPPED: u16 = 0x239e;
/// `!IsBadWritePtr(thisSndBuff,sizeof(SndBuffRec))` (UNLOCK 0x13be).
pub const S_ISBADWRITE: u16 = 0x23d2;
/// `engine\soundsw.c` (UNLOCK 0x13ed).
pub const S_SOUNDSW_C: u16 = 0x2401;
/// `zz sps = %d, stereo = %d, size = %ld` (UNLOCK 0x14c9).
pub const S_ZZ_SPS: u16 = 0x24dd;
/// `getMacSND(%d,%d)` (UNLOCK 0x14ee).
pub const S_GETMACSND: u16 = 0x2502;
/// `freeWaveBlocks: ` (UNLOCK 0x1514).
pub const S_FREEWAVEBLOCKS: u16 = 0x2553;
/// `RotPrepBufs: %ld bytes` (UNLOCK 0x1550).
pub const S_ROTPREPBUFS: u16 = 0x2564;
/// `GetNextSNDBlock` (UNLOCK 0x15a2).
pub const S_GETNEXTSNDBLOCK: u16 = 0x25b6;
/// `Unable to allocate gNextSNDBlockBuffer` (UNLOCK 0x15b2).
pub const S_NO_SNDBLOCK: u16 = 0x25c6;
/// `GetNextWaveBuf: %ld bytes` (UNLOCK 0x16a7).
pub const S_GETNEXTWAVEBUF: u16 = 0x26bb;
/// `! IsBadHugeReadPtr (dataBuf2, dataLen)` (UNLOCK 0x1628).
pub const S_ISBADHUGEREAD: u16 = 0x263c;
/// `qwaveMMClose %d` (UNLOCK 0x1496).
pub const S_QWAVEMMCLOSE: u16 = 0x24aa;
/// `qwaveAddMacSND(%lx,%lx)` (UNLOCK 0x1895).
pub const S_QWAVEADDMACSND: u16 = 0x28a9;
/// `Unable to load sound %d,%d\r\n` (UNLOCK 0x190e).
pub const S_UNABLE_TO_LOAD: u16 = 0x2922;
/// `qwaveAddMacSND` (UNLOCK 0x1895).
pub const S_QWAVEADDMACSND_2: u16 = 0x293f;
/// `No spot list` (UNLOCK 0x195a).
pub const S_NO_SPOT_LIST: u16 = 0x296e;
/// `LoadSpotList.1` (UNLOCK 0x1967).
pub const S_LOADSPOTLIST_1: u16 = 0x297b;
/// `Couldn't find spot resource` (UNLOCK 0x1976).
pub const S_NO_SPOT_RES: u16 = 0x298a;
/// `LoadSpotList.2` (UNLOCK 0x1992).
pub const S_LOADSPOTLIST_2: u16 = 0x29a6;
/// `Memory error!` (UNLOCK 0x040a).
pub const S_MEMORY_ERROR: u16 = 0x2af8;
/// `DisposeSpotList.1` (UNLOCK 0x1ad2).
pub const S_DISPOSESPOTLIST_1: u16 = 0x2b06;
/// `DisposeSpotList.2` (UNLOCK 0x1b12).
pub const S_DISPOSESPOTLIST_2: u16 = 0x2b26;

// ── wave-34 unemitted-band strings (asm-read from DGROUP file 0x70400+off) ──

/// `Wave error #%u/%d` — FUN_10e0_1192's wsprintf fmt (UNLOCK twin
/// unverified; this band is asm-only).
pub const S_WAVE_ERROR_24BA: u16 = 0x24ba;
/// `Blt Engine Sound` — FUN_10e0_1192's MessageBox caption (PASCAL arg
/// 2 of the 1028:0001 call).
pub const S_BLT_ENGINE_SOUND_24CC: u16 = 0x24cc;
/// `Couldn't load spot list` — FUN_10e8_01d3 fatal fmt (r == 0).
pub const S_CANT_LOAD_SPOT_LIST: u16 = 0x29b5;
/// `GetSpotList.2` — its detail arg.
pub const S_GETSPOTLIST_2: u16 = 0x29cd;
/// `Couldn't get new spot list` — FUN_10e8_01d3 fatal fmt (alloc 0).
pub const S_CANT_GET_NEW_SPOT_LIST: u16 = 0x29db;
/// `GetSpotList.3` — its detail arg.
pub const S_GETSPOTLIST_3: u16 = 0x29f6;
/// `Couldn't find preloaded spot` — FUN_10e8_01d3 fatal fmt (061e 0).
pub const S_CANT_FIND_PRELOADED: u16 = 0x2a04;
/// `GetSpotList.4` — its detail arg.
pub const S_GETSPOTLIST_4: u16 = 0x2a21;
/// `No list of spots!` — FUN_10e8_02ec fatal fmt (copy 1).
pub const S_NO_LIST_OF_SPOTS_A: u16 = 0x2a2f;
/// `FindSpot.1` — its detail arg.
pub const S_FINDSPOT_1: u16 = 0x2a41;
/// `No list of spots!` — FUN_10e8_03c4 fatal fmt (copy 2).
pub const S_NO_LIST_OF_SPOTS_B: u16 = 0x2a4c;
/// `FindSpot.1` — its detail arg (copy 2).
pub const S_FINDSPOT_1B: u16 = 0x2a5e;
/// `No list of spots!` — FUN_10e8_04b6 fatal fmt (copy 3).
pub const S_NO_LIST_OF_SPOTS_C: u16 = 0x2a69;
/// `FindNearestSpot.1` — its detail arg.
pub const S_FINDNEARESTSPOT_1: u16 = 0x2a7b;
/// float32 `2.0` (bytes `00 00 00 40`) at DGROUP 0x2a8d — the pair
/// distance scale FUN_10e8_04b6 feeds the x87 binop twice.
pub const SPOT_PAIR_SCALE_2A8D: f32 = 2.0;
/// `No list of spots!` — FUN_10e8_061e fatal fmt (copy 4).
pub const S_NO_LIST_OF_SPOTS_D: u16 = 0x2a91;
/// `GetSpot.1` — its detail arg.
pub const S_GETSPOT_1: u16 = 0x2aa3;
/// `No spot with requested id` — FUN_10e8_061e fatal fmt (sweep miss).
pub const S_NO_SPOT_WITH_ID: u16 = 0x2aad;
/// `GetSpot.2` — its detail arg.
pub const S_GETSPOT_2: u16 = 0x2ac7;
/// `Memory error!` — FUN_10e8_06d3's fmt (a second copy; the landed
/// 0715 fatal uses 0x2af8).
pub const S_MEMORY_ERROR_2AD1: u16 = 0x2ad1;
/// `ShallowDisposeSpotList.1` — its detail arg.
pub const S_SHALLOWDISPOSESPOTLIST_1: u16 = 0x2adf;

// ── resource tags (1018:14d8 dword keys) ──

/// `'snd '` — `FUN_1018_14d8` tag for sound records (asm 0x03b2
/// `6668736e6420`).
pub const TAG_SND: u32 = 0x2064_6e73;
/// `'sps#'` — spot-list resource tag (10e8 asm 0x007e).
pub const TAG_SPS: u32 = 0x2374_7073;
/// `'spot'` — spot resource tag (10e8 asm 0x0143).
pub const TAG_SPOT: u32 = 0x746f_7073;

// ── header state bytes ──

/// hdr byte 0x50 'P' — prepared/queued.
pub const HDR_QUEUED: u8 = 0x50;
/// hdr byte 0x44 'D' — done/free.
pub const HDR_DONE: u8 = 0x44;
/// hdr byte 0x70 'p' — rotating row armed.
pub const HDR_ROTATING: u8 = 0x70;

/// rate word threshold in the snd record: `> 0x2ee0` selects the
/// 22k-vs-11k doubling in [`FUN_10e0_1ce8`] (asm 0x1d86).
pub const RATE_SPLIT: u16 = 0x2ee0;
/// playback rate dword pushed by 08ae/24d4/2970 (11 kHz family).
pub const PLAY_RATE: u32 = 0x56ee;
/// snd-record data size over which the record is marked resident
/// (`| 0x20`, asm 0x15c7).
pub const RESIDENT_LIMIT: u32 = 0x20000;
/// waveOut device id passed to the open thunks (0xffff).
pub const WAVE_MAPPER: u16 = -1i16 as u16;

/// A callback queue slot (`[0x7744 + q*8]`, 8 bytes).
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct CbSlot {
    /// +0/+2 — the buffered sound data far pointer.
    pub buf: Far,
    /// +4 — channel word.
    pub chan: u16,
    /// +6 — op word.
    pub op: u16,
}

impl CbSlot {
    pub const fn vacant(self) -> bool {
        self.buf.off == 0 && self.buf.seg == 0
    }
}

/// Header record field offsets within one 0x20 WAVEOUTHDR.
pub mod hdr {
    /// +0 — data far pointer (off word).
    pub const DATA_OFF: u16 = 0x0;
    /// +4 — length dword.
    pub const LEN: u16 = 0x4;
    /// +8 — scratch/aux dword (zeroed on queue).
    pub const AUX: u16 = 0x8;
    /// +0xc — channel word (movsx of the row index).
    pub const CHAN: u16 = 0xc;
    /// +0x10 — dword zeroed on queue.
    pub const ZERO10: u16 = 0x10;
    /// +0x14 — running byte cursor.
    pub const CURSOR: u16 = 0x14;
    /// +0x18 — dword copied from the record (+0x18) by the loader.
    pub const TOTAL: u16 = 0x18;
    /// +0x20 — claimed callback far pointer (written by 0x189's page
    /// claimer; read by 02bd).
    pub const CALLBACK: u16 = 0x20;
    /// +0x24 — claim flag word (set by 0x189, cleared by 02bd).
    pub const CLAIMED: u16 = 0x24;
    /// +0x36 — op word stamped from the record on completion.
    pub const OP: u16 = 0x36;
    /// +0x38 — flag byte: bit 4 = drained mark, bit 5 = resident.
    pub const FLAGS: u16 = 0x38;
}

/// Stream record (`SndRec`) field offsets touched by the ported bodies
/// (the +N values are as the binary addresses them through `es:[bx+N]`).
pub mod rec {
    /// +0 — type word: 1 = digital snd, 2 = alternate, other = error.
    pub const TYPE: u16 = 0x0;
    /// +2 — high word of the record's own far pointer (copied to
    /// result+0x12).
    pub const SELF_HI: u16 = 0x2;
    /// +4 — type-2 word (read into the dead local by 12f2's type-2 arm).
    pub const W4: u16 = 0x4;
    /// +8 — the resident data far pointer (type-1 flag-0xff arm) / the
    /// alternate arm's dword.
    pub const DATA8: u16 = 0x8;
    /// +0xa — type-1 data-offset dword base (flag≠0xff) / type-2 base.
    pub const DATA_A: u16 = 0xa;
    /// +0x12 — type-2 bytes-total dword.
    pub const T2_BYTES: u16 = 0x12;
    /// +0x14 — type-1 data-offset dword (header base +0x54/0x2a).
    pub const DATA14: u16 = 0x14;
    /// +0x16 — type-2 rate dword (`sar 16`).
    pub const T2_RATE: u16 = 0x16;
    /// +0x18 — type-1 flag≠0xff bytes-total dword.
    pub const T1B_BYTES: u16 = 0x18;
    /// +0x1c — type-1 rate dword (`sar 16`, ÷1000×1000).
    pub const T1_RATE: u16 = 0x1c;
    /// +0x28 — type-1 format flag byte (0xff selects the resident arm).
    pub const FMT_FLAG: u16 = 0x28;
    /// +0x2a — type-1 extra dword (multiplier for the byte count).
    pub const T1_EXTRA: u16 = 0x2a;
    /// +0x2e — rate word stored into the result.
    pub const RATE: u16 = 0x2e;
    /// +0x30 — bytes-per-frame word (`/ 8` → bpf).
    pub const BPF: u16 = 0x30;
    /// +0x32 — sound id word (the kill-mask key).
    pub const SND_ID: u16 = 0x32;
    /// +0x34 — secondary id word.
    pub const SND_ID2: u16 = 0x34;
    /// +0x36 — op word (stamped into the header on completion).
    pub const OP: u16 = 0x36;
    /// +0x38 — flag byte (bit 4 = drained, bit 5 = resident).
    pub const FLAGS: u16 = 0x38;
    /// +0x44 — type-1 byte-size word (÷8 × extra).
    pub const T1_SIZE: u16 = 0x44;
}

/// Result record field offsets written by [`FUN_10e0_12f2`].
pub mod open {
    /// +0x08 — the snd far pointer.
    pub const SND: u16 = 0x8;
    /// +0x0c — loaded-only lookup result far pointer.
    pub const LOOKUP: u16 = 0xc;
    /// +0x10 — data offset low word (snd+0 word + data_off low).
    pub const DATA_LO: u16 = 0x10;
    /// +0x12 — snd+2 word.
    pub const DATA_HI: u16 = 0x12;
    /// +0x14 — cursor dword.
    pub const CURSOR: u16 = 0x14;
    /// +0x18 — data offset dword.
    pub const DATA: u16 = 0x18;
    /// +0x1c — spare (0x24 source pair) — written by [`FUN_10e0_14ff`].
    pub const SIZE24: u16 = 0x24;
    /// +0x26 — size high word (written by [`FUN_10e0_14ff`]).
    pub const SIZE26: u16 = 0x26;
    /// +0x2e — rate word.
    pub const RATE: u16 = 0x2e;
    /// +0x30 — bytes-per-frame word.
    pub const BPF: u16 = 0x30;
    /// +0x32 — sound id word.
    pub const SND_ID: u16 = 0x32;
    /// +0x34 — secondary id word.
    pub const SND_ID2: u16 = 0x34;
    /// +0x36 — op word.
    pub const OP: u16 = 0x36;
    /// +0x38 — flag byte (bit 3 = `(si > 1)` stereo mark, bit 4/5 by
    /// the callers).
    pub const FLAGS: u16 = 0x38;
}

/// Spot-list array record (10e8; 0x15-byte allocs).
pub mod spot {
    /// +0 — the spot id word (`*P == id` is 061e's match key).
    pub const ID: u16 = 0x0;
    /// +2 — the spot resource far pointer (10e8_0053's 'spot' pin).
    pub const RES: u16 = 0x2;
    /// +0xa — the attached sub-resource word 0802 detaches (fed to
    /// 10f0:6111 when the free flag is set).
    pub const ATTACHED: u16 = 0xa;
    /// +0xe — the active gate word 03c4 requires nonzero.
    pub const ACTIVE: u16 = 0xe;
    /// +0x14 — the state byte 07d3 reads.
    pub const STATE: u16 = 0x14;
}

/// DGROUP-resident state of the wave-sound subsystem. Field order
/// follows the DGROUP offsets; every const above documents its address.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Dg {
    /// `[0x0f74]` — word fed to `FUN_10a0_1745`.
    pub f74: u16,
    /// `[0x2016]` — registered "qwave Next Message" id.
    pub wm_next: u16,
    /// `[0x2018/0x1a]` — callback page chain head.
    pub pending: Far,
    /// `[0x201c]` — claimed-callback counter.
    pub cb_claimed: u16,
    /// `[0x2020]` — mac-sound active flag.
    pub img_playing: u16,
    /// `[0x2022]` — silent/movie mode gate.
    pub silent: u16,
    /// `[0x2024]` — waveOut device handle.
    pub h_wave: u16,
    /// `[0x2026]` — last wave error source line.
    pub err_line: u16,
    /// `[0x2028]` — playing flag.
    pub playing: u16,
    /// `[0x202a]` — bytes per wave block.
    pub block_bytes: u16,
    /// `[0x202b]` — per-channel '+'/'-' progress bytes (indexed 1..4;
    /// index 0 unused).
    pub chan_flags: [u8; 5],
    /// `[0x2032/0x34]` — current rotation far buffer.
    pub cur_buf: Far,
    /// `[0x2036]` — rotation index.
    pub cur_row: u16,
    /// `[0x2038]` — queued snd-block counter.
    pub snd_blocks: u16,
    /// `[0x203a]` — in-flight header count.
    pub done_count: i16,
    /// `[0x203c/0x3e]` — the 0x4000 streaming scratch buffer.
    pub scratch: Far,
    /// `[0x2040]` — timeGetTime stamp.
    pub last_tick: u32,
    /// `[0x2044]` — re-entrancy byte.
    pub in_callback: u8,
    /// `[0x2046]` — dispatch-reentry flag.
    pub reentry: u16,
    /// `[0x2048]` — channel of the last decoded chunk.
    pub cur_chan: u16,
    /// `[0x204a]` — refill-defrost counter.
    pub defrost: u16,
    /// `[0x631a/0x631c]` — the loaded spot list.
    pub spot_list: Far,
    /// `[0x631e]` — spot-list state word.
    pub spot_state: u16,
    /// `[0x7582]` — active rotation row.
    pub rows: u16,
    /// `[0x7584/0x86]` — the accumulating mix buffer.
    pub mix_buf: Far,
    /// `[0x7588]` — mix bytes dword.
    pub mix_bytes: u32,
    /// `[0x757a..0x7584]` — the popped wave-queue slot: {buf far, bytes
    /// dword} (written by 22f6's 5-word `rep movsw`, read by 24d4;
    /// UNLOCK 0x6c62).
    pub wave_queue: [u16; 5],
    /// `[0x758c]` — rotation row copy.
    pub row_copy: u16,
    /// `[0x758e]` — device-opened flag.
    pub wave_open: u16,
    /// `[0x7590]` — cleared on write failure (unemitted path).
    pub pad_7590: u16,
    /// `[0x7592 + c*4 / 0x7594 + c*4]` — per-channel record list heads
    /// (index 0 unused; c = 1..4).
    pub chan_head: [Far; 5],
    /// `[0x75a6 + c*2]` — per-channel volume words (c = 1..4; index 0
    /// unused by live code).
    pub chan_vol: [u16; 5],
    /// `[0x75b0..0x75ec]` — per-(row, channel) op words, 6 rows × 5.
    pub rot_ops: [u16; 0x3c],
    /// `[0x75ec..0x7664]` — per-(row, channel) buffer far pairs, 6 rows
    /// × 5 pairs.
    pub rot_bufs: [u16; 0x3c],
    // NOTE: the six 0x20-byte WAVEOUTHDRs at `[0x7664..0x7724]` are
    // addressed both DS-direct (0b43's `[0x7674+h*0x20]` flags dword)
    // and through far pointers built as `ds:0x7664+h*0x20` (24d4), so
    // they live in the [`SndApi`] far memory under `dgroup(off)` keys —
    // one source of truth. Only the state bytes `[0x7724]` and buffer
    // pairs `[0x772c]` are DS-direct-only and stay here.
    /// `[0x7724 + h]` — header state bytes.
    pub hdr_state: [u8; 6],
    /// `[0x772c + h*4 / 0x772e + h*4]` — per-header buffer far pairs.
    pub hdr_bufs: [Far; 6],
    /// `[0x7744 + q*8]` — the 0x1e callback slots.
    pub cb_slots: [CbSlot; 0x1e],
    /// `[0x7834..0x8f34]` — the kill-mask words.
    pub kill_mask: [u16; 0x800],
    /// `[0x8834]` — movie-snd armed word.
    pub m_armed: u16,
    /// `[0x8836]` — movie-snd start stamp.
    pub m_start: u32,
    /// `[0x883a]` — wave position dword.
    pub m_pos: u32,
    /// `[0x883e]` — sync system-time dword.
    pub m_sys: u32,
    /// `[0x8842]` — last target dword.
    pub m_target: u32,
    /// `[0x8846]` — clock adjustment dword.
    pub m_adjust: u32,
}

impl Default for Dg {
    fn default() -> Self {
        Dg {
            f74: 0,
            wm_next: 0,
            pending: Far::default(),
            cb_claimed: 0,
            img_playing: 0,
            silent: 0,
            h_wave: 0,
            err_line: 0,
            playing: 0,
            block_bytes: 0,
            chan_flags: [0; 5],
            cur_buf: Far::default(),
            cur_row: 0,
            snd_blocks: 0,
            done_count: 0,
            scratch: Far::default(),
            last_tick: 0,
            in_callback: 0,
            reentry: 0,
            cur_chan: 0,
            defrost: 0,
            spot_list: Far::default(),
            spot_state: 0,
            rows: 0,
            mix_buf: Far::default(),
            mix_bytes: 0,
            row_copy: 0,
            wave_open: 0,
            pad_7590: 0,
            chan_head: [Far::default(); 5],
            chan_vol: [0; 5],
            rot_ops: [0; 0x3c],
            rot_bufs: [0; 0x3c],
            wave_queue: [0; 5],
            hdr_state: [0; 6],
            hdr_bufs: [Far::default(); 6],
            cb_slots: [CbSlot::default(); 0x1e],
            kill_mask: [0; 0x800],
            m_armed: 0,
            m_start: 0,
            m_pos: 0,
            m_sys: 0,
            m_target: 0,
            m_adjust: 0,
        }
    }
}

impl Dg {
    /// `[0x7592 + c*4]` head pair.
    pub fn chan_head(&self, c: u16) -> Far {
        self.chan_head[c as usize]
    }
    pub fn set_chan_head(&mut self, c: u16, v: Far) {
        self.chan_head[c as usize] = v;
    }
    /// `[0x75a6 + c*2]`.
    pub fn chan_vol(&self, c: u16) -> u16 {
        self.chan_vol[c as usize]
    }
    /// `[0x75b0 + row*0xa + c*2]`.
    pub fn rot_op(&self, row: u16, c: u16) -> u16 {
        self.rot_ops[(row as usize) * 5 + c as usize]
    }
    pub fn set_rot_op(&mut self, row: u16, c: u16, v: u16) {
        self.rot_ops[(row as usize) * 5 + c as usize] = v;
    }
    /// `[0x75ec + row*0x14 + c*4]` far pair.
    pub fn rot_buf(&self, row: u16, c: u16) -> Far {
        let i = (row as usize) * 5 + c as usize;
        Far {
            off: self.rot_bufs[i * 2],
            seg: self.rot_bufs[i * 2 + 1],
        }
    }
    pub fn set_rot_buf(&mut self, row: u16, c: u16, v: Far) {
        let i = (row as usize) * 5 + c as usize;
        self.rot_bufs[i * 2] = v.off;
        self.rot_bufs[i * 2 + 1] = v.seg;
    }
    /// byte at `[0x7724 + h]`.
    pub fn hdr_state(&self, h: u16) -> u8 {
        self.hdr_state[h as usize]
    }
    pub fn set_hdr_state(&mut self, h: u16, v: u8) {
        self.hdr_state[h as usize] = v;
    }
    /// `[0x772c + h*4]` far pair.
    pub fn hdr_buf(&self, h: u16) -> Far {
        self.hdr_bufs[h as usize]
    }
    pub fn set_hdr_buf(&mut self, h: u16, v: Far) {
        self.hdr_bufs[h as usize] = v;
    }
    /// The kill-mask word for sound id `id`.
    pub fn kill_word(&self, id: u16) -> u16 {
        self.kill_mask[(id >> 4) as usize]
    }
    pub fn set_kill_bit(&mut self, id: u16) {
        self.kill_mask[(id >> 4) as usize] |= 1 << (id & 0xf);
    }
    pub fn clear_kill_bit(&mut self, id: u16) {
        self.kill_mask[(id >> 4) as usize] &= !(1 << (id & 0xf));
    }
    pub fn kill_bit(&self, id: u16) -> bool {
        self.kill_mask[(id >> 4) as usize] & (1 << (id & 0xf)) != 0
    }
}

/// Far heap + engine services used by the ported bodies. Far-pointer
/// arithmetic in the binary wraps the 16-bit offset ([`Far::disp`]);
/// the far memory accessors here take full `Far` keys. One method per
/// exact pushed-argument shape of each callee (asm cites per method).
pub trait SndApi {
    // ── far memory ──
    fn ld8(&mut self, p: Far) -> u8;
    fn ld16(&mut self, p: Far) -> u16;
    fn ld32(&mut self, p: Far) -> u32;
    fn st8(&mut self, p: Far, v: u8);
    fn st16(&mut self, p: Far, v: u16);
    fn st32(&mut self, p: Far, v: u32);

    // ── far heap (1000/10a8/1120) ──
    /// `FUN_1000_4598(size: word) -> dx:ax` (237f, asm 0x2395).
    fn alloc_4598(&mut self, size: u16) -> Option<Far>;
    /// `FUN_1000_45f7(ptr: far)` — free (237f, asm 0x242d et al).
    fn free_45f7(&mut self, p: Far);
    /// `FUN_10a8_03dd(size: dword) -> dx:ax` (04c6, asm 0x04e4).
    fn alloc_a8_03dd(&mut self, size: u32) -> Option<Far>;
    /// `FUN_10a8_054e(size: dword) -> dx:ax` (1bf9, asm 0x1c22).
    fn alloc_a8_054e(&mut self, size: u32) -> Option<Far>;
    /// `FUN_10a8_060b(size: dword) -> dx:ax` (14ff asm 0x1526; 10e8_0000
    /// asm 0x0026; 10e8_0053 asm 0x00ea; 2108 asm 0x212d).
    fn alloc_a8_060b(&mut self, size: u32) -> Option<Far>;
    /// `FUN_10a8_0689(size: dword) -> dx:ax` (1a6a asm 0x1a89; 2108 asm
    /// 0x212d.. — the scratch alloc at 0x2133).
    fn alloc_a8_0689(&mut self, size: u32) -> Option<Far>;
    /// `FUN_1120_0833(ptr: far)` — far free (asm 0x096f et al).
    fn free_1120_0833(&mut self, p: Far);
    /// `FUN_1120_0ddd(ptr: far)` — far free, aux chain arm (asm
    /// 0x075a/0x191d/10e8 0x075a).
    fn free_1120_0ddd(&mut self, p: Far);
    /// `FUN_1120_0284() -> ax` — memory-error query (10e8_0715 asm
    /// 0x0770).
    fn memerr_1120_0284(&mut self) -> u16;

    // ── CRT / engine helpers ──
    /// `FUN_1000_1410(dst: far, val: word, len: word)` — far memset
    /// (0e71, 1bd6, 2255; asm cites per site).
    fn memset_1000_1410(&mut self, dst: Far, val: u16, len: u16);
    /// `FUN_1018_14d8(tag: dword, id: word) -> dx:ax` — resource find
    /// (03b8; 10e8 0x0084/0x0149).
    fn find_res_1018_14d8(&mut self, tag: u32, id: u16) -> Option<Far>;
    /// `FUN_1018_014f(size: word, ptr: far) -> ax` — IsBadWritePtr-like
    /// probe (0f9b, asm 0x101e/0x103e).
    fn isbadwrite_1018_014f(&mut self, size: u16, p: Far) -> u16;
    /// `FUN_1018_015a(len: dword, ptr: far) -> ax` — IsBadHugeReadPtr
    /// probe (2108, asm 0x21c5/0x21e7).
    fn isbadhugeread_1018_015a(&mut self, len: u32, p: Far) -> u16;
    /// `FUN_1018_015c(src: far, dst: far, len: dword)` — huge far copy
    /// (1ce8 asm 0x2055; 2108 asm 0x2225).
    fn copy_1018_015c(&mut self, src: Far, dst: Far, len: u32);
    /// `FUN_1038_0035(cb: far, chan: word)` — invoke the registered
    /// callback (0bd2, asm 0x0c87).
    fn invoke_1038_0035(&mut self, cb: Far, chan: u16);
    /// `FUN_1050_19ba(fmt: far, arg: far, w: word)` — fatal reporter
    /// (077e asm 0x0806; 0bd2 asm 0x0ca9; 1bf9 asm 0x1c49; 10e8_0053 asm
    /// 0x00a7/0x016c; 10e8_0715 asm 0x0787/0x07bd).
    fn fatal_1050_19ba(&mut self, fmt: Far, arg: Far, w: u16);
    /// `FUN_1050_1ada(ok: word, size: word, p: far, f1: far, f2: far,
    /// line: word)` — assertion reporter, word-size shape (0f9b, asm
    /// 0x104f; f1 = the expression text, f2 = the source file).
    fn assert_1050_1ada_w(&mut self, ok: u16, size: u16, p: Far, f1: Far, f2: Far, line: u16);
    /// `FUN_1050_1ada(ok: word, len: dword, p: far, f1: far, f2: far,
    /// line: word)` — dword-size shape (2108, asm 0x21f8).
    fn assert_1050_1ada_d(&mut self, ok: u16, len: u32, p: Far, f1: Far, f2: Far, line: u16);

    // ── trace stubs (FUN_10e0_0000 / unemitted 0x15: bodies are
    //    prologue+retf; the pushed words are the observable) ──
    /// `FUN_10e0_0000(fmt: far)` (0f9b asm 0x0fb4; 0e8c asm 0x0eb6;
    /// 19aa asm 0x1a5c).
    fn trace_0000_1(&mut self, fmt: Far);
    /// `FUN_10e0_0000(fmt: far, w: word)` (09be asm 0x09d7; 0a76 asm
    /// 0x0ad0; 1157 asm 0x1185).
    fn trace_0000_2(&mut self, fmt: Far, w: u16);
    /// `FUN_10e0_0000(fmt: far, w, w)` (14ff asm 0x151a).
    fn trace_0000_2b(&mut self, fmt: Far, a: u16, b: u16);
    /// `FUN_10e0_0000(fmt: far, dword)` (1b30 asm 0x1b6e; 22f6 asm
    /// 0x2371).
    fn trace_0000_3(&mut self, fmt: Far, w: u32);
    /// `FUN_10e0_0000(fmt: far, dword, w, w)` (12f2 asm 0x14e3).
    fn trace_0000_4(&mut self, fmt: Far, a: u32, b: u16, c: u16);
    /// `FUN_10e0_0000(fmt: far, dword, dword)` (2c76 asm 0x2c94).
    fn trace_0000_5(&mut self, fmt: Far, a: u32, b: u32);
    /// stub 0x15, shape (w, far, fmt: far, flag: dword) — 05d6 asm
    /// 0x063d/0x06c7.
    fn trace_0015_a(&mut self, a: u16, buf: Far, fmt: Far, flag: u32);
    /// stub 0x15, shape (w, w, w, fmt: far, flag: dword) — 077e asm
    /// 0x07bd.
    fn trace_0015_b(&mut self, a: u16, b: u16, c: u16, fmt: Far, flag: u32);
    /// stub 0x15, shape (far, w, w, w, fmt: far, flag: dword) — 09be
    /// asm 0x0a4b.
    fn trace_0015_c(&mut self, p: Far, a: u16, b: u16, c: u16, fmt: Far, flag: u32);
    /// stub 0x15, shape (dword, w, fmt: far, flag: dword) — 0db1 asm
    /// 0x0dd4.
    fn trace_0015_d(&mut self, chan: u32, a: u16, fmt: Far, flag: u32);

    // ── Windows multimedia thunks (seg 1020/1028) ──
    /// waveOutOpen via 1020:0x0194, 8-word shape: (flags dword 1, inst
    /// dword 0, cb dword 0, fmt far, dev word -1, &h far) — 237f asm
    /// 0x0409-0x0423. Returns ax.
    #[allow(clippy::too_many_arguments)]
    fn waveout_open_a(&mut self, hout: Far, dev: u16, fmt: Far, flags: u32) -> u16;
    /// waveOutOpen via 1020:0x0194, 6-word shape after 10a0:1241
    /// (dev dword, 0 dword, 0x10000 dword) — 237f asm 0x2474-0x2488.
    fn waveout_open_b(&mut self, dev: u32, cb: u32, flags: u32) -> u16;
    /// waveOutClose via 1020:0x0195 (0814 asm 0x0889; 28f5 unemitted).
    fn waveout_close(&mut self, h: u16);
    /// waveOutPrepareHeader via 1020:0x0196 (h, hdr far, 0x20) — 24d4
    /// asm 0x2573; 2970 unemitted.
    fn waveout_prepare(&mut self, h: u16, hdr: Far, size: u16);
    /// waveOutUnprepareHeader via 1020:0x0197 (h, hdr far, 0x20) —
    /// 0814 asm 0x0867; 0ec3 asm 0x0f40; 0f9b asm 0x0fc4/0x10fc.
    fn waveout_unprepare(&mut self, h: u16, hdr: Far, size: u16);
    /// waveOutWrite via 1020:0x0198 (h, hdr far, 0x20) -> ax — 24d4 asm
    /// 0x2586; 2970 unemitted.
    fn waveout_write(&mut self, h: u16, hdr: Far, size: u16) -> u16;
    /// waveOutReset via 1020:0x019b (h) — 0814 asm 0x0842.
    fn waveout_reset(&mut self, h: u16);
    /// waveOutGetPosition via 1020:0x019c (h, far, 8) — 2781 asm
    /// 0x27ac.
    fn waveout_getpos(&mut self, h: u16, t: Far, size: u16);
    /// timeGetTime via 1020:0x025f -> dx:ax (0bd2 asm 0x0bf6; 0cc1 asm
    /// 0x0cdf; 27fc asm 0x281f).
    fn time_get_time(&mut self) -> u32;
    /// PeekMessage via 1028:0x006d (msg far, hwnd, lo, hi, remove) ->
    /// ax (0a76 asm 0x0ab4/0x0afb/0x0b1c).
    fn peek_message(&mut self, msg: Far, hwnd: u16, lo: u16, hi: u16, remove: u16) -> u16;
    /// PostMessage via 1028:0x006e (hwnd dword 0, w 0, msg, wp) — 2c76
    /// asm 0x2d7c-0x2d86.
    fn post_message(&mut self, hwnd: u32, w: u16, msg: u16, wp: u16);
    /// TranslateMessage via 1028:0x0071 (msg far) (0a76 asm 0x0a96).
    fn translate_message(&mut self, msg: Far);
    /// DispatchMessage via 1028:0x0072 (msg far) (0a76 asm 0x0aa0).
    fn dispatch_message(&mut self, msg: Far);
    /// RegisterWindowMessage via 1028:0x0076 (name far) -> ax (08ae asm
    /// 0x08c4).
    fn register_window_message(&mut self, name: Far) -> u16;
    /// wsprintf via 1028:0x01a4 (dst far, fmt far, w, w) — 2c76 asm
    /// 0x2d97.
    fn wsprintf(&mut self, dst: Far, fmt: Far, a: u16, b: u16);

    // ── engine services (seg 10a0/10a8/10c0) ──
    /// 10a0:0x1241, 5-word shape (fmt far, dev word -1, hout far) -> ax
    /// (237f asm 0x0c63? — 0x246f).
    fn wave_probe_a(&mut self, hdr: Far, dev: u16, hout: Far) -> u16;
    /// 10a0:0x1241, 0-word shape -> ax (2c76 asm 0x2d77).
    fn wave_probe_b(&mut self) -> u16;
    /// `FUN_10a0_15b0() -> ax` — current source line (10e8_0053 asm
    /// 0x0099/0x015e/0x0184).
    fn engine_line_10a0_15b0(&mut self) -> u16;
    /// `FUN_10a0_1745(w: word)` (10e8_0053 asm 0x0067).
    fn update_10a0_1745(&mut self, w: u16);
    /// `FUN_10a0_1a1e(snd: far) -> dx:ax` — data size (14ff asm
    /// 0x15a9).
    fn snd_size_10a0_1a1e(&mut self, snd: Far) -> u32;
    /// `FUN_10a0_1c3d(stream: far, dword: pos, scratch: far, len:
    /// dword)` — stream read (1bf9 asm 0x1c80; 04c6 asm 0x0512 4-arg
    /// shape is the callee's own; here the 1bf9 8-word shape).
    fn stream_read_10a0_1c3d(&mut self, stream: Far, pos: u32, scratch: Far, len: u32);
    /// `FUN_10c0_142d(res: far)` — pin/read (10e8_0053 asm 0x017c).
    fn pin_10c0_142d(&mut self, res: Far);
    /// `FUN_10c0_1450(res: far)` — release (0053 asm 0x0083; 0576; 14ff
    /// asm 0x1627/0x1668; 1859 asm 0x18ff/0x198c).
    fn release_10c0_1450(&mut self, res: Far);
    /// `FUN_10c0_1473(on: word)` — set prot (03d3 asm 0x03e5/0x0401).
    fn set_prot_10c0_1473(&mut self, on: u16);
    /// `FUN_10a8_06fa(res: far)` — lock (10e8_0053 asm 0x00b8).
    fn lock_10a8_06fa(&mut self, res: Far);
    /// `FUN_10a8_0fff(w: word)` (10e8_0053 asm 0x018a).
    fn sub_10a8_0fff(&mut self, w: u16);
    /// `FUN_10c8_0000(p: far, v: dword)` — stream half-rate hook
    /// (1bf9 asm 0x1ca9).
    fn sub_10c8_0000(&mut self, p: Far, v: u32);
    /// `FUN_10c8_022d(rec: far, flag: word, w: word)` — snd-rec type
    /// fixup (04c6 asm 0x0536).
    fn fixup_10c8_022d(&mut self, rec: Far, flag: u16, w: u16);
    /// `FUN_10a0_1c3d` shape B: (a: word, b: word, pos: dword 0, p:
    /// far, size: dword 0x54) (04c6 asm 0x0512).
    fn stream_read_10a0_1c3d_b(&mut self, a: u16, b: u16, pos: u32, p: Far, size: u32);

    // ── unemitted-band callees (wave-34; resolved from the NE fixup
    //    blocks at 10e0 file 0x524ec / 10e8 file 0x53393) ──
    /// `1028:0001` — MessageBox, PASCAL (callee cleans): pushed left to
    /// right (hwnd, text far, caption far, type) (10e0:1192 asm
    /// 0x11c1-0x11cf; no `add sp` follows the lcall).
    fn message_box_1028_0001(&mut self, hwnd: u16, text: Far, caption: Far, ty: u16);
    /// `1128:05bb(id: dword, spot: far) -> al` — the spot matcher the
    /// 10e8 FindSpot sweeps drive (02ec asm 0x033f/0x0386; 03c4 asm
    /// 0x0424/0x0478 — the dword id is pushed last).
    fn spot_match_1128_05bb(&mut self, id: u32, p: Far) -> u8;
    /// `1130:0079()` — the abort pre-call; return ignored (10e0:0e17
    /// asm 0x0e29, fixup 0x0e2a).
    fn sub_1130_0079(&mut self);
    /// `10f0:6111(sub: word) -> dx:ax` — detach step 1 (10e8:0802 asm
    /// 0x0843, fixup 0x0844).
    fn detach_10f0_6111(&mut self, sub: u16) -> Far;
    /// `10f0:6056(p: far)` — detach step 2, fed 6111's result (10e8:0802
    /// asm 0x084d, fixup 0x084e).
    fn dispose_10f0_6056(&mut self, p: Far);
    /// `FUN_1000_480f(dst: far, src: far, CX words→bytes)` — the far
    /// word copy (landed twin `hh16_1000::FUN_1000_480f`); both live
    /// sites copy 8 bytes (04b6 asm 0x053c, 0942 asm 0x0987).
    fn copy_1000_480f(&mut self, dst: Far, src: Far, cx: u16);
    /// `1000:0f43(a: double, b: double) -> st0` — the Borland x87
    /// binary-op driver (the +1 prologue twin of the landed 0f44
    /// loader front-end). Both live sites push (fild delta, 2.0f) —
    /// the magnitude-preserving multiply the min-distance compare
    /// requires (04b6 asm 0x0587/0x05b7).
    fn x87_binop_1000_0f43(&mut self, a: f64, b: f64) -> f64;
    /// `1000:10ce(v: double) -> st0` — `fld [bp+6]; fsqrt` (04b6 asm
    /// 0x05d1; the +1 twin of the landed 10cf loader band).
    fn fsqrt_1000_10ce(&mut self, v: f64) -> f64;
    /// `1000:11dd(v: double) -> dx:ax` — x87 round-to-long. The asm
    /// ORs 0xc into the control word's high byte (`or byte [bp-1],0xc`,
    /// 1000:11f0) = RC bits 10-11 = 11 = chop, so the value truncates
    /// toward zero; the landed `hh16_1000::FUN_1000_11dd` u16 twin
    /// models the decomp's ROUND — here the 32-bit dx:ax the 04b6
    /// consumer packs via `shl eax,16 / shrd eax,edx,16` (04b6 asm
    /// 0x05d6-0x05e0).
    fn ftol_1000_11dd(&mut self, v: f64) -> u32;

    // ── host-owned stack scratch (binary: ss:[bp-x] locals) ──
    /// The message buffer the pump hands to PeekMessage/Translate/
    /// Dispatch (binary: 0a76's ss:[bp-0x14]).
    fn pump_msg(&mut self) -> Far;
    /// The string buffer wsprintf formats into (binary: 2c76's
    /// ss:[bp-0x5a]).
    fn scratch_str(&mut self) -> Far;
    /// The 8-byte MMTIME buffer waveOutGetPosition fills (binary:
    /// 2781's ss:[bp-0xa]).
    fn pos_buf(&mut self) -> Far;
    /// The 8-byte point-pair buffer the spot sweeps copy into (binary:
    /// 04b6's ss:[bp-0x1e], re-read as four words; 0942 copies into the
    /// caller's buffer instead).
    fn pt_pair_buf(&mut self) -> Far;
}

/// The 8-bit-mono upscale law shared by [`FUN_10e0_1ce8`]'s two arms:
/// `(byte - 0x80) << 7` (asm `mov ah,0; add ax,0xff80; shl ax,7`,
/// 0x1e7d-0x1e80 / 0x1ffe-0x2003).
#[inline]
pub fn upscale8(b: u8) -> u16 {
    (((b as u16) & 0xff).wrapping_sub(0x80)) << 7
}

/// 16-bit offset add with the segment kept (the binary's `add ax,dx`
/// on far offsets).
#[inline]
fn far_add(p: Far, d: u16) -> Far {
    p.disp(d)
}

/// Pack a `Far` as the little-endian dword the binary moves around
/// (`off | seg << 16`).
#[inline]
pub fn far_pack(p: Far) -> u32 {
    p.off as u32 | ((p.seg as u32) << 16)
}

/// Unpack [`far_pack`].
#[inline]
pub fn far_unpack(v: u32) -> Far {
    Far {
        off: v as u16,
        seg: (v >> 16) as u16,
    }
}

/// The NIL far pointer (packed 0).
pub const NIL: Far = Far { off: 0, seg: 0 };

// ── FUN_10e0_002a @ 10e0:002a (hh16_raw.c:28331-28348 | unlock_raw.c
//    :28135-28152 | asm 29:0x002a-0x0052) ──
/// Zero the 0x800 kill-mask words at `[0x7834]` (asm 0x003b-0x004d).
pub fn FUN_10e0_002a(st: &mut Dg) {
    for w in st.kill_mask.iter_mut() {
        *w = 0;
    }
}

// ── FUN_10e0_0000 @ 10e0:0000 (:28306-28329 | :28110-28133 |
//    29:0x0000-0x0014) ──
// The `qwave*` trace sink: its body is the stack-check prologue plus
// `retf` (asm 0x0000-0x0014 — the `FUN_1000_41cb` lcall and nothing
// else), so the pushed fmt/arg words are the only observable. Ported at
// the CALL SITES as `SndApi::trace_0000_1`…`trace_0000_5` (one method
// per exact pushed-arg shape; live shapes at asm 0x09d7/0x0ad0/0x0eb6/
// 0x0fb4/0x1185/0x151a/0x1b6e/0x1a5c/0x2371/0x14e3/0x2c94). The same
// law covers the unemitted 0x15 stub (29:0x0015-0x0029), whose live
// callers are 05d6/077e/09be/0db1 (`trace_0015_a`…`trace_0015_d`).

// ── FUN_10e0_0053 @ 10e0:0053 (:28350-28368 | :28154-28172 |
//    29:0x0053-0x0091) ──
/// Fetch snd `id` and release it if found (asm 0x005d-0x008b).
pub fn FUN_10e0_0053<A: SndApi>(st: &mut Dg, api: &mut A, id: u16) {
    let r = FUN_10e0_03d3(st, api, id);
    if far_pack(r) != 0 {
        api.release_10c0_1450(r);
    }
}

// ── FUN_10e0_039d @ 10e0:039d (:28435-28449 | :28239-28253 |
//    29:0x039d-0x03d2) ──
/// `FUN_1018_14d8('snd ', id)` — find a sound record (asm 0x03af-0x03bd).
pub fn FUN_10e0_039d<A: SndApi>(api: &mut A, id: u16) -> Far {
    api.find_res_1018_14d8(TAG_SND, id).unwrap_or(NIL)
}

// ── FUN_10e0_03d3 @ 10e0:03d3 (:28451-28465 | :28255-28270 |
//    29:0x03d3-0x0415) ──
/// Fetch with the resource cache un/latched around it (asm
/// 0x03e5-0x0406: `FUN_10c0_1473(0); …039d; FUN_10c0_1473(1)`).
pub fn FUN_10e0_03d3<A: SndApi>(st: &mut Dg, api: &mut A, id: u16) -> Far {
    api.set_prot_10c0_1473(0);
    let r = FUN_10e0_039d(api, id);
    api.set_prot_10c0_1473(1);
    let _ = st;
    r
}

// ── FUN_10e0_0468 @ 10e0:0468 (:28468-28488 | :28272-28292 |
//    29:0x0468-0x04c5) ──
/// Fetch snd `b` and hand it back only when its type word is 1 or 2
/// (loaded) — asm 0x047a-0x04bf; the `a` word is dead.
pub fn FUN_10e0_0468<A: SndApi>(api: &mut A, a: u16, b: u16) -> Far {
    let _ = a;
    let snd = FUN_10e0_039d(api, b);
    if far_pack(snd) == 0 {
        return snd;
    }
    let r = far_unpack(api.ld32(snd));
    let t = api.ld16(r);
    if t == 1 || t == 2 {
        snd
    } else {
        NIL
    }
}

// ── FUN_10e0_04c6 @ 10e0:04c6 (:28490-28566 | :28294-28370 |
//    29:0x04c6-0x0575) ──
/// Allocate a 0x54-byte result record, ask the loader for `a`/`b`,
/// fixup its type, and keep it only when types 1/2 (asm 0x04d8-0x056f).
pub fn FUN_10e0_04c6<A: SndApi>(api: &mut A, a: u16, b: u16) -> Far {
    let rec = api.alloc_a8_03dd(0x54).unwrap_or(NIL);
    if far_pack(rec) == 0 {
        return NIL;
    }
    let inner = api.ld32(rec);
    api.stream_read_10a0_1c3d_b(a, b, 0, far_unpack(inner), 0x54);
    if far_pack(rec) != 0 {
        let r = far_unpack(api.ld32(rec));
        api.fixup_10c8_022d(rec, 1, 0);
        let t = api.ld16(r);
        if t == 1 || t == 2 {
            return rec;
        }
        api.free_1120_0833(rec);
        return NIL;
    }
    rec
}

// ── FUN_10e0_05d6 @ 10e0:05d6 (:28568-28610 | :28372-28414 |
//    29:0x05d6-0x077d) ──
/// Reset the rotation tables: `chan == 0` sweeps all rows × channels
/// 1..4, else the single channel across all rows; then the callback
/// slots matching `chan` (asm 0x05e9-0x0776; the decomp dropped the
/// 0x15 traces at 0x063d/0x06c7/0x0745).
pub fn FUN_10e0_05d6<A: SndApi>(st: &mut Dg, api: &mut A, chan: u16) {
    if chan == 0 {
        for row in 0..6u16 {
            for c in 1..=4u16 {
                let buf = st.rot_buf(row, c);
                if far_pack(buf) != 0 {
                    let op = st.rot_op(row, c);
                    api.trace_0015_a(op, buf, dgroup(S_CB_DELETED_208B), 2);
                }
                st.set_rot_op(row, c, 0);
                st.set_rot_buf(row, c, NIL);
            }
        }
    } else {
        for row in 0..6u16 {
            let buf = st.rot_buf(row, chan);
            if far_pack(buf) != 0 {
                let op = st.rot_op(row, chan);
                // The single-channel arm uses the 0x20b1 copy of the
                // text (asm 0x06c0); the all-channels arm uses 0x208b.
                api.trace_0015_a(op, buf, dgroup(S_CB_DELETED_20B1), 2);
            }
            st.set_rot_op(row, chan, 0);
            st.set_rot_buf(row, chan, NIL);
        }
    }
    for q in 0..0x1eusize {
        if chan == 0 || st.cb_slots[q].chan == chan {
            let slot = st.cb_slots[q];
            if !slot.vacant() {
                api.trace_0015_b(slot.op, slot.buf.seg, slot.buf.off, dgroup(S_CB_DELETED_20D7), 2);
            }
            st.cb_slots[q] = CbSlot::default();
        }
    }
}

// ── FUN_10e0_077e @ 10e0:077e (:28612-28638 | :28416-28442 |
//    29:0x077e-0x0813) ──
/// Register (buf, chan, op) in the first vacant `[0x7744]` slot; the
/// table-full path fatals (asm 0x0791-0x080d).
pub fn FUN_10e0_077e<A: SndApi>(st: &mut Dg, api: &mut A, op: u16, buf: Far, chan: u16) {
    if far_pack(buf) != 0 {
        for q in 0..0x1eusize {
            if st.cb_slots[q].vacant() {
                api.trace_0015_b(op, chan, q as u16, dgroup(S_CB_ADD_20FD), 2);
                st.cb_slots[q] = CbSlot {
                    buf,
                    chan,
                    op,
                };
                return;
            }
        }
        api.fatal_1050_19ba(dgroup(S_MAXCALLBACKS), dgroup(S_QWAVEADDCALLBACK), 0x1e);
    }
}

// ── FUN_10e0_0814 @ 10e0:0814 (:28640-28669 | :28444-28474 |
//    29:0x0814-0x08ad) ──
/// waveOut shutdown: reset, unprepare every 'P' header, close, and
/// clear the device scalars (asm 0x083b-0x08a5; the 0x829 trace is
/// unreachable).
pub fn FUN_10e0_0814<A: SndApi>(st: &mut Dg, api: &mut A) {
    if st.h_wave != 0 {
        api.waveout_reset(st.h_wave);
        for h in 0..6u16 {
            if st.hdr_state(h) == HDR_QUEUED {
                api.waveout_unprepare(st.h_wave, dgroup(DG_HDRS + h * 0x20), 0x20);
                st.set_hdr_state(h, HDR_DONE);
            }
        }
        api.waveout_close(st.h_wave);
    }
    st.done_count = 0;
    st.h_wave = 0;
    st.wave_open = 0;
    st.playing = 0;
}

// ── FUN_10e0_08ae @ 10e0:08ae (:28671-28704 | :28476-28509 |
//    29:0x08ae-0x0937) ──
/// Wave init: clear masks, register the message, zero the channel
/// tables and headers, reset the rotation, probe-open the device
/// (asm 0x08bf-0x0937).
pub fn FUN_10e0_08ae<A: SndApi>(st: &mut Dg, api: &mut A) -> u16 {
    FUN_10e0_002a(st);
    let wm = api.register_window_message(dgroup(S_QWAVE_NEXT_MSG));
    st.wm_next = wm;
    for c in 0..=4usize {
        st.chan_head[c] = NIL;
        st.chan_vol[c] = 0;
    }
    for h in 0..6u16 {
        st.set_hdr_state(h, HDR_DONE);
    }
    st.done_count = 0;
    FUN_10e0_05d6(st, api, 0);
    let ok = FUN_10e0_237f(st, api, PLAY_RATE, 0x10, 1);
    if ok == 0 {
        return 0;
    }
    st.wm_next
}

// ── FUN_10e0_0938 @ 10e0:0938 (:28706-28734 | :28511-28539 |
//    29:0x0938-0x09bd) ──
/// Teardown: reset tables, shutdown the device, free the scratch and
/// per-header buffers (asm 0x094a-0x09b9).
pub fn FUN_10e0_0938<A: SndApi>(st: &mut Dg, api: &mut A) {
    FUN_10e0_05d6(st, api, 0);
    st.done_count = 0;
    FUN_10e0_0814(st, api);
    if far_pack(st.scratch) != 0 {
        api.free_1120_0833(st.scratch);
    }
    st.scratch = NIL;
    if far_pack(st.cur_buf) != 0 {
        for h in 0..6u16 {
            let b = st.hdr_buf(h);
            api.free_1120_0833(b);
            st.set_hdr_buf(h, NIL);
        }
    }
}

// ── FUN_10e0_09be @ 10e0:09be (:28736-28774 | :28541-28579 |
//    29:0x09be-0x0a5d) ──
/// Fill driver: keep `22f6`+`24d4`+`22dd` cycling until four headers
/// are in flight; idle+empty closes the device (asm 0x09cf-0x0a5a).
pub fn FUN_10e0_09be<A: SndApi>(st: &mut Dg, api: &mut A) {
    api.trace_0000_2(dgroup(S_QWAVENEXT), st.playing);
    if st.done_count < 4 {
        if FUN_10e0_22f6(st, api) == 0 {
            if st.done_count == 0 {
                api.trace_0015_c(
                    dgroup(DG_HDR_STATE),
                    st.playing,
                    st.wave_open,
                    st.done_count as u16,
                    dgroup(S_QWCLOSE),
                    4,
                );
                FUN_10e0_0814(st, api);
            }
        } else {
            if FUN_10e0_24d4(st, api) == 0 {
                return;
            }
            FUN_10e0_22dd(st, api);
            while st.done_count < 4 && FUN_10e0_22f6(st, api) != 0 {
                if FUN_10e0_24d4(st, api) == 0 {
                    return;
                }
                FUN_10e0_22dd(st, api);
            }
        }
    }
    FUN_10e0_19aa(st, api);
}

// ── FUN_10e0_0a76 @ 10e0:0a76 (:28776-28859 | :28581-28664 |
//    29:0x0a76-0x0b42) ──
/// Message pump: drain the 0x3bb..0x3bd range, then (unsilent) the
/// registered `qwave Next Message`; returns the mode word (asm
/// 0x0a88-0x0b42).
pub fn FUN_10e0_0a76<A: SndApi>(st: &mut Dg, api: &mut A) -> u16 {
    if st.silent == 0 {
        api.trace_0000_2(dgroup(S_QWAVEPLAYING), st.playing);
        let msg = api.pump_msg();
        loop {
            if api.peek_message(msg, 0, 0x3bb, 0x3bd, 1) == 0 {
                break;
            }
            api.translate_message(msg);
            api.dispatch_message(msg);
        }
        if st.wm_next != 0 {
            if api.peek_message(msg, 0, st.wm_next, st.wm_next, 1) != 0 {
                api.translate_message(msg);
                api.dispatch_message(msg);
            }
        }
        st.playing
    } else {
        let msg = api.pump_msg();
        loop {
            if api.peek_message(msg, 0, 0x3bb, 0x3bd, 1) == 0 {
                break;
            }
            api.translate_message(msg);
            api.dispatch_message(msg);
        }
        st.silent
    }
}

// ── FUN_10e0_0b43 @ 10e0:0b43 (:28861-28890 | :28666-28695 |
//    29:0x0b43-0x0bb4) ──
/// Retire finished headers: rows above `[0x7582]`, then 0..=`[0x7582]`
/// (asm 0x0b55-0x0bb0; flags dword = `[0x7674 + h*0x20]`, far memory).
pub fn FUN_10e0_0b43<A: SndApi>(st: &mut Dg, api: &mut A) {
    let rows = st.rows;
    let mut h = rows + 1;
    while h < 6 {
        let queued = st.hdr_state(h) == HDR_QUEUED;
        let done = api.ld32(dgroup(DG_HDR_FLAGS + h * 0x20)) & 1 != 0;
        if queued && done {
            FUN_10e0_0ec3(st, api, h);
        }
        h += 1;
    }
    let mut h = 0u16;
    while h <= rows {
        let queued = st.hdr_state(h) == HDR_QUEUED;
        let done = api.ld32(dgroup(DG_HDR_FLAGS + h * 0x20)) & 1 != 0;
        if queued && done {
            FUN_10e0_0ec3(st, api, h);
        }
        h += 1;
    }
}

// ── FUN_10e0_0bb5 @ 10e0:0bb5 (:28892-28906 | :28697-28711 |
//    29:0x0bb5-0x0bd1) ──
/// Double finished-header sweep (asm 0x0bc6-0x0bcb).
pub fn FUN_10e0_0bb5<A: SndApi>(st: &mut Dg, api: &mut A) {
    FUN_10e0_0b43(st, api);
    FUN_10e0_0b43(st, api);
}

// ── FUN_10e0_0bd2 @ 10e0:0bd2 (:28908-28952 | :28713-28757 |
//    29:0x0bd2-0x0cc0) ──
/// Callback dispatch tick: pump once per entry, then fire every queued
/// callback through `FUN_1038_0035` (asm 0x0be6-0x0cbf; the stamp store
/// at 0x0c26 and the `inCallBack` fatal at 0x0ca9 are decomp-dropped).
pub fn FUN_10e0_0bd2<A: SndApi>(st: &mut Dg, api: &mut A) {
    if st.in_callback == 0 {
        st.in_callback = 1;
        let now = api.time_get_time();
        FUN_10e0_0a76(st, api);
        if st.silent == 0 {
            let _delta = now.wrapping_sub(st.last_tick);
            st.last_tick = now;
            FUN_10e0_0bb5(st, api);
            if st.reentry == 0 {
                for q in 0..0x1eusize {
                    let buf = st.cb_slots[q].buf;
                    if far_pack(buf) != 0 {
                        let chan = st.cb_slots[q].chan;
                        st.cb_slots[q].buf = NIL;
                        st.cb_slots[q].chan = 0;
                        st.reentry = 1;
                        api.invoke_1038_0035(buf, chan);
                        st.reentry = 0;
                    }
                }
            } else {
                api.fatal_1050_19ba(dgroup(S_INCALLBACK), dgroup(S_CHECKSNDSTATUS), 0x1e);
            }
        }
        st.in_callback = 0;
    }
}

// ── FUN_10e0_0cc1 @ 10e0:0cc1 (:28954-28986 | :28759-28791 |
//    29:0x0cc1-0x0d2e) ──
/// Throttled pump: run [`FUN_10e0_0a76`] when >100 ticks (signed)
/// elapsed or the delta went negative (asm 0x0cd3-0x0d23).
pub fn FUN_10e0_0cc1<A: SndApi>(st: &mut Dg, api: &mut A) {
    if st.in_callback == 0 {
        st.in_callback = 1;
        let now = api.time_get_time();
        let delta = now.wrapping_sub(st.last_tick) as i32;
        if delta > 100 || delta < 0 {
            FUN_10e0_0a76(st, api);
            if st.silent == 0 {
                FUN_10e0_0bb5(st, api);
            }
            st.last_tick = now;
        }
        st.in_callback = 0;
    }
}

// ── FUN_10e0_0d68 @ 10e0:0d68 (:28988-29008 | :28793-28813 |
//    29:0x0d68-0x0db0) ──
/// Mark every record on channel `c`'s list drained (`+0x38 |= 0x10`)
/// (asm 0x0d7a-0x0da8).
pub fn FUN_10e0_0d68<A: SndApi>(st: &mut Dg, api: &mut A, c: u16) {
    let mut p = st.chan_head(c);
    while far_pack(p) != 0 {
        let f = api.ld8(far_add(p, hdr::FLAGS));
        api.st8(far_add(p, hdr::FLAGS), f | 0x10);
        p = far_unpack(api.ld32(p));
    }
}

// ── FUN_10e0_0db1 @ 10e0:0db1 (:29010-29030 | :28815-28836 |
//    29:0x0db1-0x0e16) ──
/// Stop one channel (or all four) and sweep (asm 0x0dda-0x0e10; the
/// decomp dropped the 0x15 trace at 0x0dd4).
pub fn FUN_10e0_0db1<A: SndApi>(st: &mut Dg, api: &mut A, chan: u32) {
    if chan != 0 {
        api.trace_0015_d(chan, st.playing, dgroup(S_QWAVESTOP), 0x10);
        FUN_10e0_0d68(st, api, chan as u16);
    } else {
        for c in 1..=4u16 {
            FUN_10e0_0d68(st, api, c);
        }
    }
    FUN_10e0_19aa(st, api);
}

// ── FUN_10e0_0e8c @ 10e0:0e8c (:29033-29046 | :28838-28851 |
//    29:0x0e8c-0x0ec2) ──
/// MMOpen trace stub; always 1 (asm 0x0eb1-0x0ebc).
pub fn FUN_10e0_0e8c<A: SndApi>(api: &mut A) -> u16 {
    api.trace_0000_1(dgroup(S_QWAVEMMOPEN));
    1
}

// ── FUN_10e0_0ec3 @ 10e0:0ec3 (:29048-29091 | :28853-28897 |
//    29:0x0ec3-0x0f9a) ──
/// Retire header `h`: re-register its per-row buffers as callbacks,
/// unprepare, mark 'D', and keep the pump fed (asm 0x0ed7-0x0f99).
pub fn FUN_10e0_0ec3<A: SndApi>(st: &mut Dg, api: &mut A, h: u16) -> u16 {
    let hdr = dgroup(DG_HDRS + h * 0x20);
    for c in 1..=4u16 {
        let buf = st.rot_buf(h, c);
        if far_pack(buf) != 0 {
            let op = st.rot_op(h, c);
            FUN_10e0_077e(st, api, c, buf, op);
        }
    }
    if st.h_wave != 0 {
        api.waveout_unprepare(st.h_wave, hdr, 0x20);
    }
    st.set_hdr_state(h, HDR_DONE);
    st.done_count -= 1;
    if st.done_count == 0 {
        st.playing = 0;
    }
    FUN_10e0_09be(st, api);
    1
}

// ── FUN_10e0_0f9b @ 10e0:0f9b (:29094-29143 | :28899-28949 |
//    29:0x0f9b-0x1156) ──
/// MMDone: walk the snd-buffer chain marking records done, then
/// unprepare the header (asm 0x0fae-0x10a2; the 0x10ab block is
/// unreachable and the 0x0fcb trace dead).
pub fn FUN_10e0_0f9b<A: SndApi>(st: &mut Dg, api: &mut A, wdev: u16, hdr: Far) -> u16 {
    api.trace_0000_1(dgroup(S_QWAVEMMDONE));
    if wdev != 0 && wdev != st.h_wave {
        return 1;
    }
    if st.silent != 0 {
        let mut rec = far_unpack(api.ld32(far_add(hdr, 0xc)));
        let bad = api.isbadwrite_1018_014f(0x11, rec);
        let ok: u16 = if bad == 0 {
            1
        } else {
            let bad2 = api.isbadwrite_1018_014f(0x11, rec);
            let ok2 = (bad2 == 0) as u16;
            api.assert_1050_1ada_w(ok2, 0x11, rec, dgroup(S_ISBADWRITE), dgroup(S_SOUNDSW_C), 0x57a);
            ok2
        };
        if ok != 0 {
            api.st16(rec, 1);
            st.snd_blocks -= 1;
            loop {
                let next = far_unpack(api.ld32(far_add(rec, 0xc)));
                if far_pack(next) == 0 {
                    break;
                }
                rec = next;
                if api.ld16(rec) == 0 {
                    st.snd_blocks -= 1;
                }
                api.st16(rec, 1);
            }
            FUN_10e0_02bd(st, api, hdr);
        }
    }
    1
}

// ── FUN_10e0_0107 @ 10e0:0107 (:28370-28406 | :28174-28210 |
//    29:0x0107-0x0188) ──
/// Mask sweep: for every set bit of the kill mask, free the sound
/// unless it is still loaded, then clear the word (asm 0x011b-0x017e).
pub fn FUN_10e0_0107<A: SndApi>(st: &mut Dg, api: &mut A) {
    for i in 0..0x800usize {
        let word = st.kill_mask[i];
        if word == 0 {
            continue;
        }
        let mut bit: u16 = 0;
        let mut mask: u16 = 1;
        while mask != 0 {
            if word & mask != 0 {
                let id = ((i as u16) << 4) | bit;
                if FUN_10e0_17f4(st, api, id) == 0 {
                    FUN_10e0_0053(st, api, id);
                }
            }
            bit += 1;
            mask <<= 1;
        }
        st.kill_mask[i] = 0;
    }
}

// ── FUN_10e0_02bd @ 10e0:02bd (:28408-28433 | :28212-28237 |
//    29:0x02bd-0x030f) ──
/// Header retire bookkeeping: unprepare through the device, bump the
/// claimed counter, free the header's callback page slot (asm
/// 0x02cf-0x0309).
pub fn FUN_10e0_02bd<A: SndApi>(st: &mut Dg, api: &mut A, hdr: Far) {
    let cb = far_unpack(api.ld32(far_add(hdr, hdr::CALLBACK)));
    api.waveout_unprepare(st.h_wave, hdr, 0x20);
    st.cb_claimed = st.cb_claimed.wrapping_sub(1);
    let n = api.ld16(cb);
    api.st16(far_add(cb, 8), n.wrapping_add(1));
    api.st16(far_add(hdr, hdr::CLAIMED), 0);
}

// ── FUN_10e0_1157 @ 10e0:1157 (:29146-29159 | :28951-28964 |
//    29:0x1157-0x1191) ──
/// MMClose trace stub; always 1 (asm 0x117c-0x118b; the 0x116a trace
/// is unreachable).
pub fn FUN_10e0_1157<A: SndApi>(st: &mut Dg, api: &mut A) -> u16 {
    api.trace_0000_2(dgroup(S_QWAVEMMCLOSE), st.playing);
    1
}

// ── FUN_10e0_11db @ 10e0:11db (:29161-29183 | :28966-28988 |
//    29:0x11db-0x1214) ──
/// First channel 1..4 with an empty record list, else 0 (asm
/// 0x11ec-0x120f).
pub fn FUN_10e0_11db(st: &Dg) -> u16 {
    for c in 1..=4u16 {
        if far_pack(st.chan_head(c)) == 0 {
            return c;
        }
    }
    0
}

// ── FUN_10e0_123d @ 10e0:123d (:29185-29213 | :28990-29018 |
//    29:0x123d-0x12f1) ──
/// Signed mix: `dst[i] += src[i]` with clamping to i16 (asm
/// 0x1250-0x12e6).
pub fn FUN_10e0_123d<A: SndApi>(api: &mut A, dst: Far, src: Far, count: u32) {
    let mut i: u32 = 0;
    while (i as i64) < count as i64 {
        let a = api.ld16(far_add(dst, (i * 2) as u16)) as i16 as i32;
        let b = api.ld16(far_add(src, (i * 2) as u16)) as i16 as i32;
        let mut s = a.wrapping_add(b);
        if s > 0x7fff {
            s = 0x7fff;
        } else if s < -0x8000 {
            s = -0x8000;
        }
        api.st16(far_add(dst, (i * 2) as u16), s as u16);
        i += 1;
    }
}

// ── FUN_10e0_12f2 @ 10e0:12f2 (:29215-29284 | :29020-29090 |
//    29:0x12f2-0x14fe) ──
/// Open a loaded snd into `res`: resolve the data offset/rate/byte
/// count per the three record shapes (asm 0x1304-0x14f4; the decomp's
/// +0x28 data-offset render is a Ghidra conflation — see the header).
pub fn FUN_10e0_12f2<A: SndApi>(st: &mut Dg, api: &mut A, snd: Far, res: Far) -> u16 {
    let _ = st;
    // The type/format fields live in the BODY the snd's first dword
    // points at (asm 0x1306-0x132a: three copies of `*(snd)` feed the
    // `les bx,[bp-x]` derefs); `snd` itself only supplies its own far
    // words (+0/+2) for the result's +0x10/+0x12.
    let body = far_unpack(api.ld32(snd));
    let t = api.ld16(body);
    let (data_off, rate, bytes, size_w, si): (u32, u16, u32, u16, u16);
    if t == 1 {
        si = 1;
        if api.ld8(far_add(body, rec::FMT_FLAG)) == 0xff {
            data_off = (api.ld32(far_add(body, rec::DATA14)) as u32).wrapping_add(0x54);
            let r = ((api.ld32(far_add(body, rec::T1_RATE)) >> 16) & 0xffff) as u32;
            rate = ((r / 1000) * 1000) as u16;
            let sz = api.ld16(far_add(body, rec::T1_SIZE)) as i16 as i32;
            bytes = ((sz / 8) as i32).wrapping_mul(api.ld32(far_add(body, rec::T1_EXTRA)) as i32) as u32;
            size_w = api.ld16(far_add(body, rec::T1_SIZE));
        } else {
            data_off = (api.ld32(far_add(body, rec::DATA14)) as u32).wrapping_add(0x2a);
            let r = ((api.ld32(far_add(body, rec::T1_RATE)) >> 16) & 0xffff) as u32;
            rate = ((r / 1000) * 1000) as u16;
            bytes = api.ld32(far_add(body, rec::T1B_BYTES));
            size_w = 8;
        }
    } else if t == 2 {
        si = 1;
        data_off = (api.ld32(far_add(body, rec::DATA_A)) as u32).wrapping_add(0x24);
        rate = (api.ld32(far_add(body, rec::T2_RATE)) >> 16) as u16;
        bytes = api.ld32(far_add(body, rec::T2_BYTES));
        size_w = 8;
    } else {
        return 0;
    }
    api.st32(far_add(res, open::DATA), data_off);
    api.st32(far_add(res, open::SND), far_pack(snd));
    let f = api.ld8(far_add(res, open::FLAGS));
    let bit = (si > 1) as u8;
    api.st8(far_add(res, open::FLAGS), (f & 0xf7) | (bit << 3));
    api.st16(far_add(res, open::RATE), rate);
    api.st16(far_add(res, open::BPF), size_w);
    api.st32(far_add(res, 0x20), bytes);
    let self_hi = api.ld16(far_add(snd, rec::SELF_HI));
    api.st16(far_add(res, open::DATA_HI), self_hi);
    let lo = api.ld16(snd);
    api.st16(far_add(res, open::DATA_LO), lo.wrapping_add(data_off as u16));
    api.st32(far_add(res, open::CURSOR), 0);
    api.trace_0000_4(dgroup(S_ZZ_SPS), bytes, si, rate);
    1
}

// ── FUN_10e0_14ff @ 10e0:14ff (:29287-29455 | :29092-29260 |
//    29:0x14ff-0x16c3) ──
/// Load snd `(a, b)`: allocate the 0x39 record, resolve, gate on the
/// resident size, and open it (asm 0x1513-0x16c3).
pub fn FUN_10e0_14ff<A: SndApi>(st: &mut Dg, api: &mut A, a: u16, b: u16) -> Far {
    api.trace_0000_2b(dgroup(S_GETMACSND), b, a);
    let rec = api.alloc_a8_060b(0x39).unwrap_or(NIL);
    if far_pack(rec) == 0 {
        st.err_line = 0x44c;
        return NIL;
    }
    api.st16(far_add(rec, open::SND_ID2), b);
    api.st16(far_add(rec, open::SND_ID), a);
    let snd = FUN_10e0_03d3(st, api, b);
    api.st32(far_add(rec, open::LOOKUP), far_pack(snd));
    if far_pack(snd) == 0 {
        api.free_1120_0833(rec);
        st.err_line = 0x44d;
        return NIL;
    }
    let size = api.snd_size_10a0_1a1e(snd);
    api.st32(far_add(rec, 0x24), size);
    if (size as i32) > RESIDENT_LIMIT as i32 {
        let f = api.ld8(far_add(rec, open::FLAGS));
        api.st8(far_add(rec, open::FLAGS), f | 0x20);
        api.st32(far_add(rec, 8), 0);
        return rec;
    }
    if (size as i32) > 0 {
        let found = FUN_10e0_0468(api, a, b);
        if far_pack(found) == 0 {
            if api.ld32(far_add(rec, open::LOOKUP)) != 0 {
                api.release_10c0_1450(snd);
            }
            api.free_1120_0833(rec);
            st.err_line = 0x44d;
            return NIL;
        }
        let ok = FUN_10e0_12f2(st, api, found, rec);
        if ok == 0 {
            return NIL;
        }
        return rec;
    }
    api.release_10c0_1450(snd);
    api.free_1120_0833(rec);
    st.err_line = 0x44d;
    NIL
}

// ── FUN_10e0_16c4 @ 10e0:16c4 (:29457-29481 | :29262-29288 |
//    29:0x16c4-0x172b) ──
/// Reload a record's snd through 04c6 and reopen it into the same
/// record (asm 0x16d6-0x1727).
pub fn FUN_10e0_16c4<A: SndApi>(st: &mut Dg, api: &mut A, rec: Far) -> u16 {
    let lo = api.ld16(far_add(rec, open::LOOKUP));
    let hi = api.ld16(far_add(rec, open::LOOKUP + 2));
    let snd2 = FUN_10e0_04c6(api, lo, hi);
    if far_pack(snd2) == 0 {
        api.free_1120_0833(rec);
        st.err_line = 0x44d;
        return 0;
    }
    FUN_10e0_12f2(st, api, snd2, rec)
}

// ── FUN_10e0_172c @ 10e0:172c (:29485-29519 | :29290-29324 |
//    29:0x172c-0x178f) ──
/// Is any loaded record's data dword (+8) == `key`? (asm 0x173e-0x178f)
pub fn FUN_10e0_172c<A: SndApi>(st: &mut Dg, api: &mut A, key: u32) -> u16 {
    for c in 1..=4u16 {
        let mut p = st.chan_head(c);
        while far_pack(p) != 0 {
            if api.ld32(far_add(p, 8)) == key {
                return 1;
            }
            p = far_unpack(api.ld32(p));
        }
    }
    0
}

// ── FUN_10e0_1790 @ 10e0:1790 (:29521-29555 | :29326-29360 |
//    29:0x1790-0x17f3) ──
/// Same sweep over the +0xc dword (asm 0x17a2-0x17f3).
pub fn FUN_10e0_1790<A: SndApi>(st: &mut Dg, api: &mut A, key: u32) -> u16 {
    for c in 1..=4u16 {
        let mut p = st.chan_head(c);
        while far_pack(p) != 0 {
            if api.ld32(far_add(p, 0xc)) == key {
                return 1;
            }
            p = far_unpack(api.ld32(p));
        }
    }
    0
}

// ── FUN_10e0_17f4 @ 10e0:17f4 (:29557-29591 | :29362-29396 |
//    29:0x17f4-0x1858) ──
/// Same sweep over the sound-id word (+0x32) (asm 0x180a-0x1851).
pub fn FUN_10e0_17f4<A: SndApi>(st: &mut Dg, api: &mut A, id: u16) -> u16 {
    for c in 1..=4u16 {
        let mut p = st.chan_head(c);
        while far_pack(p) != 0 {
            if api.ld16(far_add(p, rec::SND_ID)) == id {
                return 1;
            }
            p = far_unpack(api.ld32(p));
        }
    }
    0
}

// ── FUN_10e0_1859 @ 10e0:1859 (:29593-29650 | :29398-29455 |
//    29:0x1859-0x19a9) ──
/// Free a loaded record: release the held resource (guarded by the
/// kill mask and the still-loaded sweeps), free the aux chain, free
/// the record (asm 0x186c-0x19a1; the 0x1877 trace is unreachable).
pub fn FUN_10e0_1859<A: SndApi>(st: &mut Dg, api: &mut A, rec: Far) {
    if far_pack(rec) == 0 {
        return;
    }
    if api.ld8(far_add(rec, open::FLAGS)) & 0x20 != 0 {
        let p = api.ld32(far_add(rec, open::LOOKUP));
        api.st32(far_add(rec, open::LOOKUP), 0);
        if p != 0 {
            let id = api.ld16(far_add(rec, open::SND_ID)) as i16;
            let mut release = true;
            if id >= 0 && st.kill_bit(id as u16) {
                release = false;
            }
            if release && FUN_10e0_1790(st, api, p) == 0 {
                api.release_10c0_1450(far_unpack(p));
            }
        }
        let aux = api.ld32(far_add(rec, 8));
        if aux != 0 {
            api.free_1120_0ddd(far_unpack(aux));
        }
    } else {
        let p = api.ld32(far_add(rec, 8));
        api.st32(far_add(rec, 8), 0);
        if p != 0 {
            let id = api.ld16(far_add(rec, open::SND_ID)) as i16;
            let mut release = true;
            if id >= 0 && st.kill_bit(id as u16) {
                release = false;
            }
            if release && FUN_10e0_172c(st, api, p) == 0 {
                api.release_10c0_1450(far_unpack(p));
            }
        }
    }
    api.free_1120_0833(rec);
}

// ── FUN_10e0_19aa @ 10e0:19aa (:29652-29689 | :29457-29494 |
//    29:0x19aa-0x1a69) ──
/// Sweep each channel list, freeing drained records from the front
/// (asm 0x19bd-0x1a5f; the 0x1a32 trace is unreachable).
pub fn FUN_10e0_19aa<A: SndApi>(st: &mut Dg, api: &mut A) {
    for c in 1..=4u16 {
        let mut p = st.chan_head(c);
        while far_pack(p) != 0 && api.ld8(far_add(p, open::FLAGS)) & 0x10 != 0 {
            let next = far_unpack(api.ld32(p));
            st.set_chan_head(c, next);
            FUN_10e0_1859(st, api, p);
            p = st.chan_head(c);
        }
    }
    api.trace_0000_1(dgroup(S_FREEWAVEBLOCKS));
}

// ── FUN_10e0_1a6a @ 10e0:1a6a (:29691-29714 | :29496-29519 |
//    29:0x1a6a-0x1aae) ──
/// Allocate the six 0x4000 rotation buffers when none is current (asm
/// 0x1a7c-0x1aa8).
pub fn FUN_10e0_1a6a<A: SndApi>(st: &mut Dg, api: &mut A) {
    if far_pack(st.cur_buf) == 0 {
        for h in 0..6u16 {
            let b = api.alloc_a8_0689(0x4000).unwrap_or(NIL);
            st.set_hdr_buf(h, b);
        }
    }
}

// ── FUN_10e0_1aaf @ 10e0:1aaf (:29716-29745 | :29521-29550 |
//    29:0x1aaf-0x1b2f) ──
/// Select the rotation row: adopt its header buffer as current, clear
/// the row's ops/buffers (asm 0x1ac1-0x1b29).
pub fn FUN_10e0_1aaf<A: SndApi>(st: &mut Dg, api: &mut A) {
    FUN_10e0_1a6a(st, api);
    st.row_copy = st.cur_row;
    st.cur_buf = st.hdr_buf(st.row_copy);
    st.mix_buf = NIL;
    st.mix_bytes = 0;
    for c in 1..=4u16 {
        st.set_rot_op(st.row_copy, c, 0);
        st.set_rot_buf(st.row_copy, c, NIL);
    }
}

// ── FUN_10e0_1b30 @ 10e0:1b30 (:29747-29770 | :29552-29575 |
//    29:0x1b30-0x1bb3) ──
/// Rotate to the next row and arm it with `bytes`; needs a live mix
/// buffer (asm 0x1b41-0x1baf; the 0x1b84 trace is unreachable).
pub fn FUN_10e0_1b30<A: SndApi>(st: &mut Dg, api: &mut A, bytes: u32) -> u16 {
    if far_pack(st.mix_buf) == 0 {
        return 0;
    }
    st.cur_row += 1;
    if st.cur_row >= 6 {
        st.cur_row = 0;
    }
    api.trace_0000_3(dgroup(S_ROTPREPBUFS), st.mix_bytes);
    st.set_hdr_state(st.row_copy, HDR_ROTATING);
    st.mix_bytes = bytes;
    1
}

// ── FUN_10e0_1bb4 @ 10e0:1bb4 (:29772-29789 | :29577-29594 |
//    29:0x1bb4-0x1bf8) ──
/// Prime the first rotation buffer with 0x800 zero bytes (asm
/// 0x1bc5-0x1bf2).
pub fn FUN_10e0_1bb4<A: SndApi>(st: &mut Dg, api: &mut A) {
    FUN_10e0_1aaf(st, api);
    api.memset_1000_1410(st.cur_buf, 0, 0x800);
    st.mix_buf = st.cur_buf;
    FUN_10e0_1b30(st, api, 0x800);
}

// ── FUN_10e0_1bf9 @ 10e0:1bf9 (:29791-29835 | :29596-29640 |
//    29:0x1bf9-0x1ce7) ──
/// Read pointer for a record: streaming records copy through the
/// 0x4000 scratch at `pos`; resident records return base + cursor
/// (asm 0x1c0b-0x1cde).
pub fn FUN_10e0_1bf9<A: SndApi>(st: &mut Dg, api: &mut A, rec: Far, pos: u32) -> Far {
    if api.ld8(far_add(rec, open::FLAGS)) & 0x20 != 0 {
        if far_pack(st.scratch) == 0 {
            st.scratch = api.alloc_a8_054e(0x4000).unwrap_or(NIL);
            if far_pack(st.scratch) == 0 {
                api.fatal_1050_19ba(dgroup(S_GETNEXTSNDBLOCK), dgroup(S_NO_SNDBLOCK), 0);
            }
        }
        let stream = far_unpack(api.ld32(far_add(rec, open::LOOKUP)));
        let off = api.ld32(far_add(rec, open::CURSOR));
        let total = api.ld32(far_add(rec, 0x18));
        api.stream_read_10a0_1c3d(
            stream,
            off.wrapping_add(total),
            st.scratch,
            pos,
        );
        if (api.ld16(far_add(rec, open::BPF)) as i32) > 8 {
            api.sub_10c8_0000(st.scratch, pos / 2);
        }
        st.scratch
    } else {
        let base = api.ld32(far_add(rec, open::DATA_LO)) as u32;
        let cur = api.ld32(far_add(rec, open::CURSOR));
        far_unpack(base.wrapping_add(cur))
    }
}

// ── FUN_10e0_1ce8 @ 10e0:1ce8 (:29837-30019 | :29642-29824 |
//    29:0x1ce8-0x2107) ──
/// Decode one chunk of the channel's stream record into `buf`:
/// mark finished predecessors drained, read `count` bytes through
/// [`FUN_10e0_1bf9`], upscale 8-bit data by `(b-0x80)<<7`, smooth odd
/// taps in the 11k arms, advance the cursor and stamp the row on
/// completion. Returns the output word count (asm 0x1cfc-0x2107; the
/// dead memset at 0x205c and trace at 0x20cc are unreachable).
pub fn FUN_10e0_1ce8<A: SndApi>(
    st: &mut Dg,
    api: &mut A,
    chan: u16,
    buf: Far,
    count: u32,
    out: Far,
) -> u32 {
    if far_pack(out) != 0 {
        api.st32(out, 0);
    }
    let mut p = st.chan_head(chan);
    while far_pack(p) != 0
        && (api.ld32(far_add(p, open::CURSOR)) as i32) >= (api.ld32(far_add(p, 0x20)) as i32)
        && api.ld32(far_add(p, 8)) != 0
    {
        let f = api.ld8(far_add(p, open::FLAGS));
        api.st8(far_add(p, open::FLAGS), f | 0x10);
        p = far_unpack(api.ld32(p));
    }
    if far_pack(p) != 0 && api.ld32(far_add(p, 8)) == 0 {
        FUN_10e0_16c4(st, api, p);
    }
    if far_pack(p) == 0 {
        return 0;
    }
    let rate_bits: i32 = if (api.ld16(far_add(p, rec::RATE)) as i16 as i32) > RATE_SPLIT as i16 as i32
    {
        2
    } else {
        1
    };
    let bpf: i32 = (api.ld16(far_add(p, rec::BPF)) as i16 as i32) / 8;
    let total = (count as i32)
        .wrapping_mul(bpf)
        .wrapping_mul(rate_bits)
        / (2 * 2);
    let mut avail = (api.ld32(far_add(p, 0x20)) as i32).wrapping_sub(api.ld32(far_add(p, open::CURSOR)) as i32);
    if avail > total {
        avail = total;
    }
    let avail = avail as u32;
    let src = FUN_10e0_1bf9(st, api, p, avail);
    let frames = (avail as i32) / bpf;
    let words = ((frames as i64 * 2) / rate_bits as i64) as i32;
    let out_words = words * 2;
    if rate_bits == 1 {
        // `[bp-0x30]` is a WORD index stepped by 2; every access doubles
        // it (`add ax,ax`, asm 0x1e84/0x1ed9/0x1f10/0x1f33/0x1f64) —
        // samples land at even word indices, the smoother fills the odd
        // ones.
        if bpf == 1 {
            let mut di: i32 = 0;
            let mut wpos: u16 = 0;
            while di < frames {
                let b = api.ld8(far_add(src, di as u16));
                api.st16(far_add(buf, wpos * 2), upscale8(b));
                di += 1;
                wpos = wpos.wrapping_add(2);
            }
        } else {
            let mut di: i32 = 0;
            let mut wpos: u16 = 0;
            while di < frames {
                let v = api.ld16(far_add(src, (di * 2) as u16));
                api.st16(far_add(buf, wpos * 2), v);
                di += 1;
                wpos = wpos.wrapping_add(2);
            }
        }
        // The odd-tap smoother (asm 0x1f06-0x1fd8).
        let mut wpos: i32 = 1;
        while (wpos as i64) < words as i64 - 2 {
            let prev =
                api.ld16(far_add(buf, ((wpos as u16).wrapping_sub(1)) * 2)) as i16 as i32;
            let next =
                api.ld16(far_add(buf, ((wpos as u16).wrapping_add(1)) * 2)) as i16 as i32;
            api.st16(far_add(buf, (wpos * 2) as u16), ((prev + next) / 2) as i16 as u16);
            wpos += 2;
        }
        let v = api.ld16(far_add(buf, ((wpos as u16).wrapping_sub(1)) * 2));
        api.st16(far_add(buf, (wpos * 2) as u16), v);
    } else if bpf == 1 {
        let mut di: i32 = 0;
        while di < frames {
            let b = api.ld8(far_add(src, di as u16));
            api.st16(far_add(buf, (di * 2) as u16), upscale8(b));
            di += 1;
        }
    } else if far_pack(out) != 0 {
        api.st32(out, far_pack(src));
    } else {
        api.copy_1018_015c(src, buf, avail);
    }
    let cur = api.ld32(far_add(p, open::CURSOR));
    api.st32(far_add(p, open::CURSOR), cur.wrapping_add(avail));
    if api.ld32(far_add(p, open::CURSOR)) >= api.ld32(far_add(p, 0x20)) {
        st.set_rot_op(st.row_copy, chan, api.ld16(far_add(p, rec::OP)));
        let b = Far {
            off: api.ld16(far_add(p, 4)),
            seg: api.ld16(far_add(p, 6)),
        };
        st.set_rot_buf(st.row_copy, chan, b);
    }
    out_words as u32
}

// ── FUN_10e0_2108 @ 10e0:2108 (:30021-30109 | :29826-29914 |
//    29:0x2108-0x22dc) ──
/// Fill one rotation row: decode each channel into the 0x4000 scratch,
/// copy (first row) or mix the result over the accumulating buffer,
/// track the max byte count and rotate (asm 0x211c-0x22dc).
pub fn FUN_10e0_2108<A: SndApi>(st: &mut Dg, api: &mut A) -> u16 {
    let mut max_bytes: u32 = 0;
    let mut first: u16 = 1;
    FUN_10e0_1aaf(st, api);
    let scratch = api.alloc_a8_0689(0x4000).unwrap_or(NIL);
    let mut out = NIL;
    for di in 0..4u16 {
        let si = di + 1;
        let ret = FUN_10e0_1ce8(st, api, si, scratch, 0x4000, out);
        st.mix_bytes = ret;
        if far_pack(out) == 0 {
            out = scratch;
        }
        if ret == 0 {
            st.chan_flags[si as usize] = 0x2d;
        } else {
            st.cur_chan = di;
            st.chan_flags[si as usize] = 0x2b;
            if ret > max_bytes {
                max_bytes = ret;
            }
            st.mix_buf = st.cur_buf;
            let src = out;
            let bad = api.isbadhugeread_1018_015a(ret, src);
            let ok: u16 = if bad == 0 {
                1
            } else {
                let bad2 = api.isbadhugeread_1018_015a(ret, src);
                let ok2 = (bad2 == 0) as u16;
                api.assert_1050_1ada_d(ok2, ret, src, dgroup(S_ISBADHUGEREAD), dgroup(S_SOUNDSW_C), 0x8d2);
                ok2
            };
            if ok != 0 {
                if first != 0 {
                    first = 0;
                    api.copy_1018_015c(src, st.mix_buf, ret);
                    if (ret as i32) < 0x4000 {
                        let tail = st.mix_buf.disp(ret as u16);
                        api.memset_1000_1410(tail, 0, (0x4000u16).wrapping_sub(ret as u16));
                    }
                } else {
                    FUN_10e0_123d(api, st.mix_buf, src, ret / 2);
                }
            }
            // NOTE: the asm does not reset `out` between channels —
            // once defaulted to the scratch it stays aliased to it, so
            // later rate-2 chunks write `*out = src` into the scratch
            // (asm 0x2185 is the only store to [bp-0x1a]).
        }
    }
    if far_pack(scratch) != 0 {
        api.free_1120_0833(scratch);
    }
    FUN_10e0_1b30(st, api, max_bytes)
}

// ── FUN_10e0_22dd @ 10e0:22dd (:30111-30124 | :29916-29929 |
//    29:0x22dd-0x22f5) ──
/// Tail-call thunk to [`FUN_10e0_2108`] (asm 0x22ee-0x22ef).
pub fn FUN_10e0_22dd<A: SndApi>(st: &mut Dg, api: &mut A) {
    FUN_10e0_2108(st, api);
}

// ── FUN_10e0_22f6 @ 10e0:22f6 (:30126-30171 | :29931-29976 |
//    29:0x22f6-0x237e) ──
/// Next wave buffer: fill once if idle (defrost-counter capped), pop
/// the 10-byte `[0x7584]→[0x757a]` slot, report the byte count (asm
/// 0x2309-0x2377; the pop is a `rep movsw` of 5 words).
pub fn FUN_10e0_22f6<A: SndApi>(st: &mut Dg, api: &mut A) -> u16 {
    if far_pack(st.mix_buf) == 0 {
        FUN_10e0_22dd(st, api);
    }
    if far_pack(st.mix_buf) == 0 {
        if st.defrost < 6 {
            FUN_10e0_1bb4(st, api);
        }
        st.defrost = st.defrost.wrapping_add(1);
    } else {
        st.defrost = 0;
    }
    if far_pack(st.mix_buf) == 0 {
        return 0;
    }
    let words = st.mix_buf_pair_words();
    st.wave_queue = words;
    st.mix_buf = NIL;
    st.mix_bytes = 0;
    let bytes = u32::from_le_bytes([
        st.wave_queue[2] as u8,
        (st.wave_queue[2] >> 8) as u8,
        st.wave_queue[3] as u8,
        (st.wave_queue[3] >> 8) as u8,
    ]);
    api.trace_0000_3(dgroup(S_GETNEXTWAVEBUF), bytes);
    1
}

impl Dg {
    /// The `[0x7584..0x758e]` five words `rep movsw` copies to
    /// `[0x757a]` (buf far + bytes dword + row copy).
    fn mix_buf_pair_words(&self) -> [u16; 5] {
        let b = self.mix_bytes.to_le_bytes();
        [
            self.mix_buf.off,
            self.mix_buf.seg,
            u16::from_le_bytes([b[0], b[1]]),
            u16::from_le_bytes([b[2], b[3]]),
            self.row_copy,
        ]
    }
}

// ── FUN_10e0_237f @ 10e0:237f (:30173-30308 | :29978-30113 |
//    29:0x237f-0x24d3) ──
/// Open the waveOut device: build the 0x10 format record (rate, bytes,
/// bytes/8), probe-open, then the real open through the 10a0/1020
/// thunks (asm 0x2391-0x24ca). `probe != 0` frees the format and
/// reports success without arming.
pub fn FUN_10e0_237f<A: SndApi>(st: &mut Dg, api: &mut A, rate: u32, bytes: u16, probe: u16) -> u16 {
    let rec = api.alloc_4598(0x10).unwrap_or(NIL);
    if far_pack(rec) == 0 {
        st.err_line = 0x3ec;
        return 0;
    }
    api.st16(rec, 1);
    api.st16(far_add(rec, 2), 1);
    api.st32(far_add(rec, 4), rate);
    api.st16(far_add(rec, 0xc), bytes / 8);
    api.st16(far_add(rec, 0xe), bytes);
    let frames = api.ld16(far_add(rec, 0xc)) as u32;
    api.st32(far_add(rec, 8), frames * rate);
    if api.waveout_open_a(dgroup(DG_H_WAVE), WAVE_MAPPER, rec, 1) != 0 {
        api.free_45f7(rec);
        st.err_line = 0x3ef;
        return 0;
    }
    if probe != 0 {
        api.free_45f7(rec);
        return 1;
    }
    let dev = api.wave_probe_a(rec, WAVE_MAPPER, dgroup(DG_H_WAVE));
    if api.waveout_open_b(dev as u32, 0, 0x10000) != 0 {
        api.free_45f7(rec);
        FUN_10e0_0814(st, api);
        st.err_line = 0x3f1;
        return 0;
    }
    api.free_45f7(rec);
    st.wave_open = 1;
    st.done_count = 0;
    1
}

// ── FUN_10e0_24d4 @ 10e0:24d4 (:30310-30357 | :30115-30162 |
//    29:0x24d4-0x262b) ──
/// Queue the popped buffer: ensure the device, stamp the row's header,
/// prepare + write it (asm 0x24e6-0x2623; the 0x25a2/0x25ff traces are
/// unreachable).
pub fn FUN_10e0_24d4<A: SndApi>(st: &mut Dg, api: &mut A) -> u16 {
    if st.wave_open == 0 && FUN_10e0_237f(st, api, PLAY_RATE, st.block_bytes, 0) == 0 {
        return 0;
    }
    let hdr = dgroup(DG_HDRS + st.rows * 0x20);
    if far_pack(hdr) == 0 {
        FUN_10e0_0814(st, api);
        st.err_line = 0x3f5;
        return 0;
    }
    let qbuf = Far {
        off: st.wave_queue[0],
        seg: st.wave_queue[1],
    };
    let qlen = u32::from_le_bytes([
        st.wave_queue[2] as u8,
        (st.wave_queue[2] >> 8) as u8,
        st.wave_queue[3] as u8,
        (st.wave_queue[3] >> 8) as u8,
    ]);
    api.st32(hdr, far_pack(qbuf));
    api.st32(far_add(hdr, 4), qlen);
    api.st32(far_add(hdr, 0x10), 0);
    api.st32(far_add(hdr, open::CURSOR), 0);
    api.st32(far_add(hdr, hdr::CHAN), st.rows as i16 as i32 as u32);
    st.playing = 1;
    api.waveout_prepare(st.h_wave, hdr, 0x20);
    if api.waveout_write(st.h_wave, hdr, 0x20) == 0 {
        st.done_count += 1;
        st.set_hdr_state(st.rows, HDR_QUEUED);
        return 1;
    }
    api.free_1120_0833(hdr);
    FUN_10e0_0814(st, api);
    st.err_line = 0x3f5;
    0
}

// ── FUN_10e0_2692 @ 10e0:2692 (:30359-30391 | :30164-30196 |
//    29:0x2692-0x2709) ──
/// Drain channel `c`'s finished prefix and report whether any record
/// remains (asm 0x26a4-0x2703).
pub fn FUN_10e0_2692<A: SndApi>(st: &mut Dg, api: &mut A, c: u16) -> u16 {
    let mut p = st.chan_head(c);
    while far_pack(p) != 0
        && (api.ld32(far_add(p, open::CURSOR)) as i32) >= (api.ld32(far_add(p, 0x20)) as i32)
        && api.ld32(far_add(p, 8)) != 0
    {
        let f = api.ld8(far_add(p, open::FLAGS));
        api.st8(far_add(p, open::FLAGS), f | 0x10);
        p = far_unpack(api.ld32(p));
    }
    (far_pack(p) != 0) as u16
}

// ── FUN_10e0_2781 @ 10e0:2781 (:30393-30411 | :30198-30216 |
//    29:0x2781-0x27ca) ──
/// waveOut byte position for `dev` (0 → 0); the thunk fills the
/// 8-byte MMTIME at the host buffer and the dword at +2 is halved
/// (asm 0x2794-0x27c3).
pub fn FUN_10e0_2781<A: SndApi>(api: &mut A, dev: u16) -> u32 {
    if dev == 0 {
        return 0;
    }
    let t = api.pos_buf();
    api.waveout_getpos(dev, t, 8);
    api.ld32(far_add(t, 2)) >> 1
}

// ── FUN_10e0_27cb @ 10e0:27cb (:30413-30426 | :30218-30231 |
//    29:0x27cb-0x27fa) ──
/// `[0x883a]` samples → msecs at the 0x56ee rate (asm 0x27dc-0x27f3);
/// the dword argument is dead.
pub fn FUN_10e0_27cb<A: SndApi>(st: &mut Dg, _api: &mut A, _arg: u32) -> u32 {
    (st.m_pos as u64 * 1000 / PLAY_RATE as u64) as u32
}

// ── FUN_10e0_27fc @ 10e0:27fc (:30428-30458 | :30233-30263 |
//    29:0x27fc-0x288f) ──
/// Movie-sound play clock: anchor the start stamp, re-derive the
/// adjustment whenever the projected target moves, and return
/// `now + adjust + 300` (asm 0x280e-0x2886; the decomp's
/// `lVar3 + -0x11e02842` is an address garble of `sub eax,[bp-0xa]`).
pub fn FUN_10e0_27fc<A: SndApi>(st: &mut Dg, api: &mut A) -> u32 {
    let _ = FUN_10e0_2781(api, st.h_wave);
    let now = api.time_get_time();
    if st.m_start == 0 {
        st.m_start = now;
    }
    let target = FUN_10e0_27cb(st, api, 0).wrapping_add(st.m_start);
    if st.m_target != target {
        st.m_adjust = target.wrapping_sub(now);
    }
    st.m_target = target;
    now.wrapping_add(st.m_adjust).wrapping_add(0x12c)
}

// ── FUN_10e0_2b6d @ 10e0:2b6d (:30460-30490 | :30265-30295 |
//    29:0x2b6d-0x2bde) ──
/// Find the channel whose volume word is `vol`: the first silent match
/// wins outright, else the last match (asm 0x2b80-0x2bd7).
pub fn FUN_10e0_2b6d<A: SndApi>(st: &mut Dg, api: &mut A, vol: u16) -> u32 {
    let mut found: u32 = 0;
    for d in 1..=4u16 {
        if st.chan_vol(d) == vol {
            if FUN_10e0_2692(st, api, d) == 0 {
                return d as u32;
            }
            found = d as u32;
        }
    }
    found
}

// ── FUN_10e0_2bdf @ 10e0:2bdf (:30492-30526 | :30297-30331 |
//    29:0x2bdf-0x2c75) ──
/// Stop-and-free: resolve the channel (explicit or by volume), stop it
/// unless flagged, then queue the release through [`FUN_10e0_2c76`]
/// with the -1 opener (asm 0x2bfd-0x2c6b).
pub fn FUN_10e0_2bdf<A: SndApi>(
    st: &mut Dg,
    api: &mut A,
    a: u16,
    b: u16,
    c: u16,
    id: u16,
    vol: u16,
    flag: u8,
) {
    if st.silent != 0 {
        return;
    }
    let stop: bool;
    let chan: u32;
    if vol > 0 {
        stop = flag == 0;
        chan = (vol as i16) as i32 as u32;
    } else {
        stop = false;
        chan = FUN_10e0_2b6d(st, api, vol);
    }
    if chan != 0 {
        if !stop {
            FUN_10e0_0db1(st, api, chan);
        }
        FUN_10e0_2c76(st, api, WAVE_MAPPER, a, id, chan, Far { off: b, seg: c });
    }
}

// ── FUN_10e0_2c76 @ 10e0:2c76 (:30528-30667 | :30333-30472 |
//    29:0x2c76-0x2deb) ──
/// Queue a mac sound: resolve a free channel, load the snd, link the
/// record onto the channel list and post the next-message ping (asm
/// 0x2c88-0x2de9; the 0x2dcb trace is unreachable).
pub fn FUN_10e0_2c76<A: SndApi>(
    st: &mut Dg,
    api: &mut A,
    w1: u16,
    snd_id: u16,
    op: u16,
    chan: u32,
    data: Far,
) -> u32 {
    api.trace_0000_5(
        dgroup(S_QWAVEADDMACSND),
        (op as i16) as i32 as u32,
        (snd_id as i16) as i32 as u32,
    );
    st.img_playing = 0;
    if st.silent != 0 {
        return 0;
    }
    let mut chan = chan;
    if chan == 0 {
        chan = FUN_10e0_11db(st) as u32;
    }
    if chan == 0 {
        return 0;
    }
    let rec = FUN_10e0_14ff(st, api, w1, snd_id);
    if far_pack(rec) == 0 {
        let buf = api.scratch_str();
        api.wsprintf(buf, dgroup(S_UNABLE_TO_LOAD), snd_id, w1);
        api.fatal_1050_19ba(dgroup(S_QWAVEADDMACSND_2), buf, snd_id);
        FUN_10e0_077e(st, api, chan as u16, data, op);
        return chan;
    }
    api.st32(rec, 0);
    let f = api.ld8(far_add(rec, open::FLAGS));
    api.st8(far_add(rec, open::FLAGS), f & 0xef);
    api.st16(far_add(rec, rec::OP), op);
    api.st32(far_add(rec, 4), far_pack(data));
    if far_pack(st.chan_head(chan as u16)) == 0 {
        st.set_chan_head(chan as u16, rec);
    } else {
        let mut cur = st.chan_head(chan as u16);
        while api.ld32(cur) != 0 {
            cur = far_unpack(api.ld32(cur));
        }
        api.st32(cur, far_pack(rec));
    }
    let ax = api.wave_probe_b();
    api.post_message(0, 0, st.wm_next, ax);
    chan
}

// ── FUN_10e8_0000 @ 10e8:0000 (:30669-30698 | :30474-30503 |
//    30:0x0000-0x0052) ──
/// Allocate a `4n+6`-byte spot-array record and stamp the count (asm
/// 30:0x0013-0x0045).
pub fn FUN_10e8_0000<A: SndApi>(api: &mut A, n: u16) -> Far {
    let r = api
        .alloc_a8_060b((n as u32) * 4 + 6)
        .unwrap_or(NIL);
    if far_pack(r) != 0 {
        api.st16(r, n);
    }
    r
}

// ── FUN_10e8_0053 @ 10e8:0053 (:30700-30885 | :30505-30690 |
//    30:0x0053-0x0714) ──
/// Load the scene's spot list: find the 'sps#' resource, allocate the
/// spot records, resolve each 'spot' id from the packed id walk (asm
/// 30:0x0067-0x01c4).
pub fn FUN_10e8_0053<A: SndApi>(st: &mut Dg, api: &mut A, id: u16) -> Far {
    api.update_10a0_1745(st.f74);
    let sps = api.find_res_1018_14d8(TAG_SPS, id).unwrap_or(NIL);
    if far_pack(sps) == 0 {
        let ax = api.engine_line_10a0_15b0();
        api.fatal_1050_19ba(dgroup(S_NO_SPOT_LIST), dgroup(S_LOADSPOTLIST_1), ax);
        return NIL;
    }
    api.lock_10a8_06fa(sps);
    let data = far_unpack(api.ld32(sps));
    let n = api.ld8(data) as i8 as i16 as u16;
    let arr = FUN_10e8_0000(api, n);
    if far_pack(arr) != 0 {
        for i in 0..n {
            let r = api.alloc_a8_060b(0x15).unwrap_or(NIL);
            api.st32(far_add(arr, ((i as u32) * 4 + 2) as u16), far_pack(r));
        }
        let mut walk = far_add(data, 2);
        for i in 0..n {
            let r = far_unpack(api.ld32(far_add(arr, ((i as u32) * 4 + 2) as u16)));
            let idw = api.ld16(walk);
            let spot = api.find_res_1018_14d8(TAG_SPOT, idw).unwrap_or(NIL);
            if far_pack(spot) == 0 {
                let ax = api.engine_line_10a0_15b0();
                api.fatal_1050_19ba(dgroup(S_NO_SPOT_RES), dgroup(S_LOADSPOTLIST_2), ax);
            } else {
                api.pin_10c0_142d(spot);
                let ax = api.engine_line_10a0_15b0();
                api.sub_10a8_0fff(ax);
                api.st32(far_add(r, spot::RES), far_pack(spot));
                api.st16(r, idw);
            }
            walk = far_add(walk, 2);
        }
    }
    api.release_10c0_1450(sps);
    arr
}

// ── FUN_10e8_0715 @ 10e8:0715 (:30887-30923 | :30692-30728 |
//    30:0x0715-0x07d2) ──
/// Dispose the spot list: free each spot's resource chain and the
/// record, then the list itself, fataling on allocator errors and
/// clearing `[0x631e]` (asm 30:0x0728-0x07c5).
pub fn FUN_10e8_0715<A: SndApi>(st: &mut Dg, api: &mut A, list: Far) {
    let n = api.ld16(list);
    let mut i: u16 = 0;
    while i < n {
        let r = Far {
            off: api.ld16(far_add(list, ((i as u32) * 4 + 2) as u16)),
            seg: api.ld16(far_add(list, ((i as u32) * 4 + 4) as u16)),
        };
        let aux = api.ld32(far_add(r, 2));
        if aux != 0 {
            api.free_1120_0ddd(far_unpack(aux));
        }
        api.free_1120_0833(r);
        if api.memerr_1120_0284() != 0 {
            let ax = api.memerr_1120_0284();
            api.fatal_1050_19ba(dgroup(S_MEMORY_ERROR), dgroup(S_DISPOSESPOTLIST_1), ax);
        }
        i += 1;
    }
    api.free_1120_0833(list);
    if api.memerr_1120_0284() != 0 {
        let ax = api.memerr_1120_0284();
        api.fatal_1050_19ba(dgroup(S_MEMORY_ERROR), dgroup(S_DISPOSESPOTLIST_2), ax);
    }
    st.spot_state = 0;
}

// ════════════════════════════════════════════════════════════════════
// ── Ghidra-unemitted band, wave-34 (asm-only ports; no decomp text
//    exists for these bodies — the capstone listing IS the spec) ──
// ════════════════════════════════════════════════════════════════════

// ── FUN_10e0_0092 @ 10e0:0092 (asm 29:0x0092-0x0106) ──
/// Kill-mask mark/clear hook: `free == 0` sets bit `(id & 0xf)` of
/// word `id >> 4`; `free != 0` clears a set bit and frees the sound
/// unless the loaded-sweep [`FUN_10e0_17f4`] still finds it (asm
/// 0x00aa-0x0101: `or [0x7834+bx],si` / `and …,not si`, then
/// 17f4 → `or al,al; jne` → 0053). Negative ids return untouched
/// (asm 0x00a8 `jl`).
pub fn FUN_10e0_0092<A: SndApi>(st: &mut Dg, api: &mut A, id: u16, free: u8) {
    if (id as i16) < 0 {
        return;
    }
    let bit = 1u16 << (id & 0xf);
    let word = &mut st.kill_mask[(id >> 4) as usize];
    if free == 0 {
        *word |= bit;
        return;
    }
    if *word & bit == 0 {
        return;
    }
    *word &= !bit;
    if FUN_10e0_17f4(st, api, id) == 0 {
        FUN_10e0_0053(st, api, id);
    }
}

// ── FUN_10e0_0189 @ 10e0:0189 (asm 29:0x0189-0x02bc) ──
/// Callback page claimer: lazily allocates the 0xfac-byte page chain
/// at `[0x2018]` (page = {+0 prev far, +4 next far, +8 free-count word,
/// +0xa marker word 0x967, +0xc 0x64 slots × 0x28}) and returns the
/// first slot whose claim flag (+0x24) is clear, stamping +0x24 = 1,
/// +0x20 = the owning page far and zeroing the caller's 0x20 bytes.
/// When every page is full a fresh page is linked (old.next4 = new,
/// new.prev = old) and the claim retries (asm 0x02ac `call 0x189`).
/// The pushed size word is dead (never read, asm frame 8).
pub fn FUN_10e0_0189<A: SndApi>(st: &mut Dg, api: &mut A, _size: u16) -> Far {
    if far_pack(st.pending) == 0 {
        let page = api.alloc_a8_0689(0xfac).unwrap_or(NIL);
        st.pending = page;
        api.st16(far_add(page, 8), 0x64);
        api.st16(far_add(page, 0xa), 0x967);
    }
    let mut page = st.pending;
    while far_pack(page) != 0 {
        if (api.ld16(far_add(page, 8)) as i16) > 0 {
            for si in 0..0x64u16 {
                let slot = far_add(page, 0xc + si * 0x28);
                if api.ld16(far_add(slot, 0x24)) != 0 {
                    continue;
                }
                api.st16(far_add(slot, 0x24), 1);
                api.st32(far_add(slot, 0x20), far_pack(page));
                let free = api.ld16(far_add(page, 8));
                api.st16(far_add(page, 8), free.wrapping_sub(1));
                api.memset_1000_1410(slot, 0, 0x20);
                return slot;
            }
        }
        page = far_unpack(api.ld32(page));
    }
    let old = st.pending;
    let new = api.alloc_a8_0689(0xfac).unwrap_or(NIL);
    st.pending = new;
    api.st16(far_add(new, 8), 0x64);
    api.st16(far_add(new, 0xa), 0x967);
    api.st32(far_add(old, 4), far_pack(new));
    api.st32(new, far_pack(old));
    FUN_10e0_0189(st, api, 0x20)
}

// ── FUN_10e0_0311 @ 10e0:0311 (asm 29:0x0311-0x039c) ──
/// Page flush: walk the `[0x2018]` chain (newest first via the +0
/// prev links), unprepare every claimed slot through [`FUN_10e0_02bd`],
/// clear the page's marker word, free the page (`FUN_1120_0833`, fixup
/// 0x037e) and advance until the chain is gone.
pub fn FUN_10e0_0311<A: SndApi>(st: &mut Dg, api: &mut A) {
    while far_pack(st.pending) != 0 {
        let next = far_unpack(api.ld32(st.pending));
        for si in 0..0x64u16 {
            let slot = far_add(st.pending, 0xc + si * 0x28);
            if api.ld16(far_add(slot, 0x24)) != 0 {
                FUN_10e0_02bd(st, api, slot);
            }
        }
        api.st16(far_add(st.pending, 0xa), 0);
        api.free_1120_0833(st.pending);
        st.pending = next;
    }
}

// ── FUN_10e0_0416 @ 10e0:0416 (asm 29:0x0416-0x0467) ──
/// Fetch snd `id` under the prot latch, probe its data size through
/// `FUN_10a0_1a1e` (fixup 0x0441) and re-find the record through
/// [`FUN_10e0_039d`] when the size is ≤ 0x20000 signed (asm 0x044e
/// `cmp …,0x20000 / jg`). The re-find result is discarded — the pin
/// side effect is the point.
pub fn FUN_10e0_0416<A: SndApi>(st: &mut Dg, api: &mut A, id: u16) {
    let r = FUN_10e0_03d3(st, api, id);
    let size = api.snd_size_10a0_1a1e(r);
    if (size as i32) <= RESIDENT_LIMIT as i32 {
        let _ = FUN_10e0_039d(api, id);
    }
}

// ── FUN_10e0_0576 @ 10e0:0576 (asm 29:0x0576-0x0598) ──
/// Thin trampoline to `FUN_10c0_1450` (fixup 0x058e) with the far
/// argument re-pushed; the body touches no DGROUP state.
pub fn FUN_10e0_0576<A: SndApi>(api: &mut A, res: Far) {
    api.release_10c0_1450(res);
}

// ── FUN_10e0_0599 @ 10e0:0599 (asm 29:0x0599-0x05d5) ──
/// Fetch snd `id` and release it through the [`FUN_10e0_0576`]
/// trampoline when still resident (asm 0x05bb `je` guard).
pub fn FUN_10e0_0599<A: SndApi>(st: &mut Dg, api: &mut A, id: u16) {
    let r = FUN_10e0_03d3(st, api, id);
    if far_pack(r) != 0 {
        FUN_10e0_0576(api, r);
    }
}

// ── FUN_10e0_0a5e @ 10e0:0a5e (asm 29:0x0a5e-0x0a75) ──
/// `return [0x2026]` — the last wave-error source line.
pub fn FUN_10e0_0a5e(st: &Dg) -> u16 {
    st.err_line
}

// ── FUN_10e0_0d2f @ 10e0:0d2f (asm 29:0x0d2f-0x0d67) ──
/// Channel-occupied query: silent mode (`[0x2022]`) short-circuits to
/// 1; otherwise the channel's record-list head pair `[0x7592+c*4 /
/// 0x7594+c*4]` is ORed and the result normalized to 0/1 (asm
/// 0x0d4d-0x0d64). Head indices outside the modeled 0x7592..0x75a6
/// window (raw `c << 2` wrap) read as the NIL they are unmodeled as.
pub fn FUN_10e0_0d2f(st: &Dg, c: u16) -> u16 {
    if st.silent != 0 {
        return 1;
    }
    if c > 4 {
        return 0;
    }
    u16::from(far_pack(st.chan_head[c as usize]) != 0)
}

// ── FUN_10e0_0e17 @ 10e0:0e17 (asm 29:0x0e17-0x0e8b) ──
/// Abort: call `1130:0079` (fixup 0x0e2a), mark mac-sound active,
/// reset the channel/rotation tables ([`FUN_10e0_05d6`] over all),
/// clear the mix-buffer far pair (`[0x7584]` dword — the byte count at
/// 0x7588 is untouched), stop every channel ([`FUN_10e0_0db1`] 0), zero
/// the six rotation buffers through the per-header pairs `[0x772c]`
/// when a current buffer exists, pump, and shut the device down
/// ([`FUN_10e0_0814`]). The dead 0x28a3-class trace block range has no
/// counterpart here; nothing branches into 0x0e17's padding.
pub fn FUN_10e0_0e17<A: SndApi>(st: &mut Dg, api: &mut A) {
    api.sub_1130_0079();
    st.img_playing = 1;
    FUN_10e0_05d6(st, api, 0);
    st.mix_buf = NIL;
    FUN_10e0_0db1(st, api, 0);
    if far_pack(st.cur_buf) != 0 {
        for si in 0..6u16 {
            api.memset_1000_1410(st.hdr_buf(si), 0, 0x4000);
        }
    }
    let _ = FUN_10e0_0a76(st, api);
    FUN_10e0_0814(st, api);
}

// ── FUN_10e0_1192 @ 10e0:1192 (asm 29:0x1192-0x1214) ──
/// Wave-error reporter: format `"Wave error #%u/%d"` through wsprintf
/// (1028:01a4, fixup 0x11ba) into the stack buffer and MessageBox it
/// (1028:0001, fixup 0x11cf — PASCAL: pushed (0 hwnd, ss:buf text,
/// ds:0x24cc caption, 0 type), callee cleans, hence no `add sp`).
/// A zero first word reports nothing (asm 0x11a8 `je`); the body
/// touches no DGROUP state.
pub fn FUN_10e0_1192<A: SndApi>(api: &mut A, line: u16, err: u16) {
    if line == 0 {
        return;
    }
    let buf = api.scratch_str();
    api.wsprintf(buf, dgroup(S_WAVE_ERROR_24BA), line, err);
    api.message_box_1028_0001(0, buf, dgroup(S_BLT_ENGINE_SOUND_24CC), 0);
}

// ── FUN_10e0_1215 @ 10e0:1215 (asm 29:0x1215-0x123c) ──
/// Free-channel query: silent mode reports 0, otherwise tail-calls
/// [`FUN_10e0_11db`] (asm 0x1226 `je` / 0x1235 `call`).
pub fn FUN_10e0_1215(st: &Dg) -> u16 {
    if st.silent != 0 {
        return 0;
    }
    FUN_10e0_11db(st)
}

// ── FUN_10e0_262c @ 10e0:262c (asm 29:0x262c-0x2691) ──
/// Channel volume setter with the solo guard: channels outside 1..4
/// return untouched; a non-positive volume always stores into
/// `[0x75a6 + c*2]`; a positive volume stores only while some OTHER
/// channel is idle (volume ≤ 0) — when all four are live the store is
/// skipped (asm 0x265c-0x2683's guard loop falls through to 0x268d).
pub fn FUN_10e0_262c(st: &mut Dg, chan: u16, vol: u16) {
    if chan < 1 || chan > 4 {
        return;
    }
    if (vol as i16) <= 0 {
        st.chan_vol[chan as usize] = vol;
        return;
    }
    for other in 1..=4u16 {
        if other == chan || (st.chan_vol[other as usize] as i16) > 0 {
            continue;
        }
        st.chan_vol[chan as usize] = vol;
        return;
    }
}

// ── FUN_10e0_270a @ 10e0:270a (asm 29:0x270a-0x276b) ──
/// Volume-match playing query: a positive word sweeps channels 1..4
/// for an equal `[0x75a6]` entry and ORs each match's drain report
/// ([`FUN_10e0_2692`] `or al,al`) into the answer byte; a non-positive
/// word queries channel `word` directly (only 0 lands inside the
/// modeled head window — the raw `di << 2` wrap of negative words
/// targets unmodeled DGROUP and answers 0).
pub fn FUN_10e0_270a<A: SndApi>(st: &mut Dg, api: &mut A, vol: u16) -> u8 {
    let mut found: u8 = 0;
    if (vol as i16) > 0 {
        for c in 1..=4u16 {
            if st.chan_vol[c as usize] == vol && FUN_10e0_2692(st, api, c) & 0xff != 0 {
                found = 1;
            }
        }
    } else if vol == 0 {
        found = (FUN_10e0_2692(st, api, 0) & 0xff) as u8;
    }
    found
}

// ── FUN_10e0_276c @ 10e0:276c (asm 29:0x276c-0x2780) ──
// stub per asm: the body is the stack-check prologue plus `retf`
// (0x277d-0x2780) — no observable.
pub fn FUN_10e0_276c() {}

// ── FUN_10e0_2890 @ 10e0:2890 (asm 29:0x2890-0x28f4) ──
/// Shutdown + enter silent mode: run the abort ([`FUN_10e0_0e17`]),
/// latch `[0x2022]`, clear the queued-block and claimed-callback
/// counters, and zero the movie clock block (`[0x8834]` armed word +
/// the 0x8836/0x883a/0x883e dwords — 0x8842/0x8846 are untouched).
/// Returns 0 (asm 0x28ef `xor ax,ax`). The 0x28a3 trace block (fmt
/// `InitMoviSnd: gMovieSoundPlaying = %d`, flag 0x1000) is
/// unreachable — `jmp 0x28b8` skips it — and is not modeled.
pub fn FUN_10e0_2890<A: SndApi>(st: &mut Dg, api: &mut A) -> u16 {
    FUN_10e0_0e17(st, api);
    st.silent = 1;
    st.snd_blocks = 0;
    st.cb_claimed = 0;
    st.m_start = 0;
    st.m_pos = 0;
    st.m_sys = 0;
    st.m_armed = 0;
    0
}

// ── FUN_10e0_28f5 @ 10e0:28f5 (asm 29:0x28f5-0x296f) ──
/// Quiet shutdown: when a device is open, waveOutReset (fixup 0x2939
/// → 1020:019b), flush the callback pages ([`FUN_10e0_0311`]) and
/// waveOutClose (fixup 0x2946 → 1020:0195); then clear the device,
/// open and playing scalars, pump, release silent mode and disarm the
/// movie clock. The 0x2908/0x291f trace blocks (fmts
/// `CloseMoviSnd: …` / `qwaveOutClose:`, unreachable `jmp`s) are not
/// modeled.
pub fn FUN_10e0_28f5<A: SndApi>(st: &mut Dg, api: &mut A) {
    if st.h_wave != 0 {
        api.waveout_reset(st.h_wave);
        FUN_10e0_0311(st, api);
        api.waveout_close(st.h_wave);
    }
    st.h_wave = 0;
    st.wave_open = 0;
    st.playing = 0;
    let _ = FUN_10e0_0a76(st, api);
    st.silent = 0;
    st.m_armed = 0;
}

// ── FUN_10e0_2970 @ 10e0:2970 (asm 29:0x2970-0x2ae4) ──
/// Queue a raw PCM block (the movie-sound path): requires silent
/// mode, opens the device at the 0x56ee rate when closed (probe 0),
/// claims a 0x20 callback slot ([`FUN_10e0_0189`]), fills its header
/// {+0 data+0x10 far, +4 len dword, +0xc original data dword, +0x10/
/// +0x14 zero}, arms the movie clock, stamps `[0x883a]` from
/// [`FUN_10e0_2781`] and `[0x883e]` from timeGetTime, then prepare +
/// claimed++ + write. A failed write unprepares ([`FUN_10e0_02bd`]),
/// shuts down, clears `[0x7590]` and reports line 0x3f5; success
/// bumps `[0x2038]` and pumps. The 0x2984 trace block (fmt
/// `PlayMoviSndBufferWin flag = %d, len = %ld`, flag 0x2000) is
/// unreachable (`jmp 0x299d`).
pub fn FUN_10e0_2970<A: SndApi>(
    st: &mut Dg,
    api: &mut A,
    data: u32,
    len: u32,
    fmt_bytes: u16,
) {
    if st.silent == 0 {
        return;
    }
    if st.wave_open == 0 && FUN_10e0_237f(st, api, PLAY_RATE, fmt_bytes, 0) == 0 {
        return;
    }
    let slot = FUN_10e0_0189(st, api, 0x20);
    if far_pack(slot) == 0 {
        FUN_10e0_0814(st, api);
        st.err_line = 0x3f5;
        return;
    }
    let dp = far_unpack(data);
    let ptr = Far {
        off: dp.off.wrapping_add(0x10),
        seg: dp.seg,
    };
    api.st32(slot, far_pack(ptr));
    api.st32(far_add(slot, 4), len);
    api.st32(far_add(slot, 0x10), 0);
    api.st32(far_add(slot, 0x14), 0);
    api.st32(far_add(slot, 0xc), data);
    st.m_armed = 1;
    st.m_pos = FUN_10e0_2781(api, st.h_wave);
    st.m_sys = api.time_get_time();
    api.waveout_prepare(st.h_wave, slot, 0x20);
    st.cb_claimed = st.cb_claimed.wrapping_add(1);
    if api.waveout_write(st.h_wave, slot, 0x20) != 0 {
        FUN_10e0_02bd(st, api, slot);
        FUN_10e0_0814(st, api);
        st.pad_7590 = 0;
        st.err_line = 0x3f5;
        return;
    }
    st.snd_blocks = st.snd_blocks.wrapping_add(1);
    let _ = FUN_10e0_0a76(st, api);
}

// ── FUN_10e0_2ae5 @ 10e0:2ae5 (asm 29:0x2ae5-0x2b6c) ──
/// Stop channels by volume id: a non-positive word sweeps channels
/// 1..4 (dword loop) stopping every channel whose `[0x75a6]` word
/// equals it ([`FUN_10e0_05d6`] + [`FUN_10e0_0db1`]); a word in
/// 1..4 stops that channel directly (`movsx` to the dword arg). The
/// 0x2afd trace block (fmt `SilenceChan chan = %d`, flag 0x20) is
/// unreachable (`jmp 0x2b0c`).
pub fn FUN_10e0_2ae5<A: SndApi>(st: &mut Dg, api: &mut A, vol: u16) {
    if (vol as i16) <= 0 {
        let mut c: u32 = 1;
        while c <= 4 {
            if st.chan_vol[c as usize] == vol {
                FUN_10e0_05d6(st, api, c as u16);
                FUN_10e0_0db1(st, api, c);
            }
            c += 1;
        }
    } else if vol <= 4 {
        FUN_10e0_05d6(st, api, vol);
        FUN_10e0_0db1(st, api, vol as u32);
    }
}

// ── FUN_10e8_01d3 @ 10e8:01d3 (asm 30:0x01d3-0x02eb) ──
/// GetSpotList (reload/attach): update `[0xf74]`, find the 'sps#'
/// resource (fatal `Couldn't load spot list`/`GetSpotList.2` when
/// missing — and fall through with the NIL container), read the signed
/// count byte at `*(*r)`, allocate the `4n+6` array ([`FUN_10e8_0000`],
/// fatal `Couldn't get new spot list`/`GetSpotList.3` when it fails),
/// then re-point each entry at the id-matched record of the CURRENT
/// `[0x631a]` list through [`FUN_10e8_061e`] (fatal
/// `Couldn't find preloaded spot`/`GetSpotList.4` per miss, loop
/// continues). The id array starts at `(*r)+2`; entries advance 4
/// bytes, ids 2. The container is released (`FUN_10c0_1450`, fixup
/// 0x02d6) and the new list returned — the global is left untouched.
pub fn FUN_10e8_01d3<A: SndApi>(st: &mut Dg, api: &mut A, id: u16) -> Far {
    api.update_10a0_1745(st.f74);
    let r = api.find_res_1018_14d8(TAG_SPS, id).unwrap_or(NIL);
    if far_pack(r) == 0 {
        let ax = api.engine_line_10a0_15b0();
        api.fatal_1050_19ba(
            dgroup(S_CANT_LOAD_SPOT_LIST),
            dgroup(S_GETSPOTLIST_2),
            ax,
        );
    }
    let data = far_unpack(api.ld32(r));
    let n = api.ld8(data) as i8 as i16;
    let list = FUN_10e8_0000(api, n as u16);
    if far_pack(list) == 0 {
        api.fatal_1050_19ba(
            dgroup(S_CANT_GET_NEW_SPOT_LIST),
            dgroup(S_GETSPOTLIST_3),
            0,
        );
    } else {
        let mut idp = Far {
            off: data.off.wrapping_add(2),
            seg: api.ld16(far_add(r, 2)),
        };
        let mut ep = far_add(list, 2);
        let mut si: i16 = 0;
        while si < n {
            let idw = api.ld16(idp);
            let p = FUN_10e8_061e(api, idw, st.spot_list);
            api.st32(ep, far_pack(p));
            if far_pack(p) == 0 {
                api.fatal_1050_19ba(
                    dgroup(S_CANT_FIND_PRELOADED),
                    dgroup(S_GETSPOTLIST_4),
                    idw,
                );
            }
            idp = far_add(idp, 2);
            ep = far_add(ep, 4);
            si += 1;
        }
    }
    api.release_10c0_1450(r);
    list
}

// ── FUN_10e8_02ec @ 10e8:02ec (asm 30:0x02ec-0x03c3) ──
/// FindSpot: fatal `No list of spots!`/`FindSpot.1` when `list` is
/// NIL (and fall through — the count read then answers 0), then up to
/// five sweep attempts over the 4-byte entry slots. Each attempt
/// decrements the id word FIRST (asm 0x035d — the searched ids are
/// id-1..id-5) and asks `1128:05bb` (fixups 0x033f/0x0386) to match
/// the id dword against the entry's `+2` sub-resource; the first hit
/// returns the entry's stored far pointer. Exhausted → NIL.
pub fn FUN_10e8_02ec<A: SndApi>(api: &mut A, list: Far, id: u32) -> Far {
    if far_pack(list) == 0 {
        api.fatal_1050_19ba(dgroup(S_NO_LIST_OF_SPOTS_A), dgroup(S_FINDSPOT_1), 0);
    }
    let mut id = id;
    for _attempt in 0..5u32 {
        id = (id & 0xffff_0000) | (id as u16).wrapping_sub(1) as u32;
        let count = api.ld16(list) as i16;
        let mut si: i16 = 0;
        let mut ep = far_add(list, 2);
        while si < count {
            let p = far_unpack(api.ld32(ep));
            let sub = far_unpack(api.ld32(far_add(p, spot::RES)));
            if api.spot_match_1128_05bb(id, sub) != 0 {
                return p;
            }
            si += 1;
            ep = far_add(ep, 4);
        }
    }
    NIL
}

// ── FUN_10e8_03c4 @ 10e8:03c4 (asm 30:0x03c4-0x04b5) ──
/// FindSpot, active-only: identical five-attempt decrementing sweep,
/// but entries whose record's `+0xe` word is clear are skipped before
/// the matcher runs (asm 0x040a `cmp …,0 / je`). Fatals use the
/// second `No list of spots!`/`FindSpot.1` string pair.
pub fn FUN_10e8_03c4<A: SndApi>(api: &mut A, list: Far, id: u32) -> Far {
    if far_pack(list) == 0 {
        api.fatal_1050_19ba(dgroup(S_NO_LIST_OF_SPOTS_B), dgroup(S_FINDSPOT_1B), 0);
    }
    let mut id = id;
    for _attempt in 0..5u32 {
        id = (id & 0xffff_0000) | (id as u16).wrapping_sub(1) as u32;
        let count = api.ld16(list) as i16;
        let mut si: i16 = 0;
        let mut ep = far_add(list, 2);
        while si < count {
            let p = far_unpack(api.ld32(ep));
            if api.ld16(far_add(p, spot::ACTIVE)) != 0 {
                let sub = far_unpack(api.ld32(far_add(p, spot::RES)));
                if api.spot_match_1128_05bb(id, sub) != 0 {
                    return p;
                }
            }
            si += 1;
            ep = far_add(ep, 4);
        }
    }
    NIL
}

// ── FUN_10e8_04b6 @ 10e8:04b6 (asm 30:0x04b6-0x061d) ──
/// Nearest spot: fatal `No list of spots!`/`FindNearestSpot.1` on a
/// NIL list; resolve `FUN_10e8_02ec(list, pt)` first and return its
/// record's id word on a hit. Otherwise sweep the entries: copy each
/// record's 8-byte point pair (`FUN_1000_480f`, fixup 0x053c — source
/// `(*P->res)+2`) into the stack pair, take the toward-zero midpoints
/// (mx over words 3/1, my over words 2/0 — asm 0x0540-0x055f's
/// `cdq/sub/sar` halves), scale both deltas by the 2.0f at DGROUP
/// 0x2a8d through the x87 binop (fixups 0x0587/0x05b7), sum, sqrt
/// (fixup 0x05cf) and truncate to a long (fixup 0x05d7, packed dx:ax).
/// The dword compare keeps strictly smaller distances (`jge` skips);
/// pt.hi feeds mx, pt.lo feeds my. Returns the best record's id word
/// (0x267 initial bound ⇒ 0 when nothing beats it).
pub fn FUN_10e8_04b6<A: SndApi>(api: &mut A, list: Far, pt: u32) -> u16 {
    if far_pack(list) == 0 {
        api.fatal_1050_19ba(
            dgroup(S_NO_LIST_OF_SPOTS_C),
            dgroup(S_FINDNEARESTSPOT_1),
            0,
        );
    }
    let mut best = FUN_10e8_02ec(api, list, pt);
    if far_pack(best) != 0 {
        return api.ld16(best);
    }
    let mut min_d: i32 = 0x267;
    let count = api.ld16(list) as i16;
    let mut si: i16 = 0;
    let mut ep = far_add(list, 2);
    let scale = SPOT_PAIR_SCALE_2A8D as f64;
    while si < count {
        let p = far_unpack(api.ld32(ep));
        let q = far_unpack(api.ld32(far_add(p, spot::RES)));
        let src = Far {
            off: api.ld16(q).wrapping_add(2),
            seg: api.ld16(far_add(q, 2)),
        };
        let pair = api.pt_pair_buf();
        api.copy_1000_480f(pair, src, 8);
        let w0 = api.ld16(far_add(pair, 0)) as i16;
        let w1 = api.ld16(far_add(pair, 2)) as i16;
        let w2 = api.ld16(far_add(pair, 4)) as i16;
        let w3 = api.ld16(far_add(pair, 6)) as i16;
        let mid_x = avg_toward_zero(w1, w3);
        let mid_y = avg_toward_zero(w0, w2);
        let dx = (pt >> 16) as u16 as i16;
        let dy = pt as u16 as i16;
        let px = api.x87_binop_1000_0f43((dx.wrapping_sub(mid_x)) as i32 as f64, scale);
        let py = api.x87_binop_1000_0f43((dy.wrapping_sub(mid_y)) as i32 as f64, scale);
        let root = api.fsqrt_1000_10ce(px + py);
        let d = api.ftol_1000_11dd(root) as i32;
        if d < min_d {
            min_d = d;
            best = p;
        }
        si += 1;
        ep = far_add(ep, 4);
    }
    api.ld16(best)
}

/// `sub ax,dx after cdq; sar ax,1` — (b-a)/2 toward zero, plus a.
#[inline]
fn avg_toward_zero(a: i16, b: i16) -> i16 {
    let d = b.wrapping_sub(a);
    let adj = if d >= 0 { d } else { d.wrapping_add(1) };
    a.wrapping_add(adj >> 1)
}

// ── FUN_10e8_061e @ 10e8:061e (asm 30:0x061e-0x06aa) ──
/// Find the entry whose record's id word equals `id`: fatal
/// `No list of spots!`/`GetSpot.1` (arg = the low list word) on NIL,
/// fatal `No spot with requested id`/`GetSpot.2` after a full sweep;
/// returns the entry's stored far pointer.
pub fn FUN_10e8_061e<A: SndApi>(api: &mut A, id: u16, list: Far) -> Far {
    if far_pack(list) == 0 {
        api.fatal_1050_19ba(dgroup(S_NO_LIST_OF_SPOTS_D), dgroup(S_GETSPOT_1), list.off);
    }
    let count = api.ld16(list) as i16;
    let mut si: i16 = 0;
    let mut ep = far_add(list, 2);
    while si < count {
        let p = far_unpack(api.ld32(ep));
        if api.ld16(p) == id {
            return p;
        }
        si += 1;
        ep = far_add(ep, 4);
    }
    api.fatal_1050_19ba(dgroup(S_NO_SPOT_WITH_ID), dgroup(S_GETSPOT_2), id);
    NIL
}

// ── FUN_10e8_06ab @ 10e8:06ab (asm 30:0x06ab-0x06d2) ──
/// Entry at `idx`: the far stored at `list + idx*4 + 2` (raw 16-bit
/// `shl ax,2` + `add bx` wraps), no bounds check.
pub fn FUN_10e8_06ab<A: SndApi>(api: &mut A, idx: u16, list: Far) -> Far {
    let at = Far {
        off: list
            .off
            .wrapping_add((idx << 2) as u16)
            .wrapping_add(2),
        seg: list.seg,
    };
    far_unpack(api.ld32(at))
}

// ── FUN_10e8_06d3 @ 10e8:06d3 (asm 30:0x06d3-0x0714) ──
/// ShallowDisposeSpotList: free the list (`FUN_1120_0833`, fixup
/// 0x06eb) and, when the allocator error query (`FUN_1120_0284`,
/// fixups 0x06f3/0x06fc — called twice, the second supplies the
/// reported word) says so, fatal `Memory error!`/
/// `ShallowDisposeSpotList.1`.
pub fn FUN_10e8_06d3<A: SndApi>(api: &mut A, list: Far) {
    api.free_1120_0833(list);
    if api.memerr_1120_0284() != 0 {
        let ax = api.memerr_1120_0284();
        api.fatal_1050_19ba(
            dgroup(S_MEMORY_ERROR_2AD1),
            dgroup(S_SHALLOWDISPOSESPOTLIST_1),
            ax,
        );
    }
}

// ── FUN_10e8_07d3 @ 10e8:07d3 (asm 30:0x07d3-0x0801) ──
/// Spot state byte: resolve the id against the CURRENT `[0x631a]`
/// list ([`FUN_10e8_061e`]) and return the record's `+0x14` byte.
pub fn FUN_10e8_07d3<A: SndApi>(st: &mut Dg, api: &mut A, id: u16) -> u8 {
    let p = FUN_10e8_061e(api, id, st.spot_list);
    api.ld8(far_add(p, spot::STATE))
}

// ── FUN_10e8_0802 @ 10e8:0802 (asm 30:0x0802-0x0864) ──
/// Detach a spot's sub-resource: when the record's `+0xa` word is set
/// (resolved via [`FUN_10e8_061e`] over `[0x631a]`), `free != 0` runs
/// the `10f0:6111(word) → 10f0:6056(far)` release chain (fixups
/// 0x0844/0x084e) before the word clears; `free == 0` only clears.
pub fn FUN_10e8_0802<A: SndApi>(st: &mut Dg, api: &mut A, id: u16, free: u8) {
    let p = FUN_10e8_061e(api, id, st.spot_list);
    let sub = api.ld16(far_add(p, spot::ATTACHED));
    if sub != 0 {
        if free != 0 {
            let r = api.detach_10f0_6111(sub);
            api.dispose_10f0_6056(r);
        }
        api.st16(far_add(p, spot::ATTACHED), 0);
    }
}

// ── FUN_10e8_0865 @ 10e8:0865 (asm 30:0x0865-0x0885) ──
/// Detach wrapper keeping the sub-resource (free flag 0).
pub fn FUN_10e8_0865<A: SndApi>(st: &mut Dg, api: &mut A, id: u16) {
    FUN_10e8_0802(st, api, id, 0);
}

// ── FUN_10e8_0886 @ 10e8:0886 (asm 30:0x0886-0x08a6) ──
/// Detach wrapper freeing the sub-resource (free flag 1).
pub fn FUN_10e8_0886<A: SndApi>(st: &mut Dg, api: &mut A, id: u16) {
    FUN_10e8_0802(st, api, id, 1);
}

// ── FUN_10e8_08a7 @ 10e8:08a7 (asm 30:0x08a7-0x0903) ──
/// Dispose all spots: reload the scene's list ([`FUN_10e8_01d3`]),
/// free every entry's sub-resource by its id word
/// ([`FUN_10e8_0886`]), then shallow-dispose the list itself
/// ([`FUN_10e8_06d3`]).
pub fn FUN_10e8_08a7<A: SndApi>(st: &mut Dg, api: &mut A, id: u16) {
    let list = FUN_10e8_01d3(st, api, id);
    let count = api.ld16(list) as i16;
    let mut si: i16 = 0;
    while si < count {
        let p = FUN_10e8_06ab(api, si as u16, list);
        let idw = api.ld16(p);
        FUN_10e8_0886(st, api, idw);
        si += 1;
    }
    FUN_10e8_06d3(api, list);
}

// ── FUN_10e8_0904 @ 10e8:0904 (asm 30:0x0904-0x0941) ──
/// Nearest-spot query against the CURRENT `[0x631a]` list: the two
/// word args are parked into a dword (lo = second word, hi = first)
/// and handed to [`FUN_10e8_04b6`; hi feeds the pair's mx delta, lo
/// the my delta.
pub fn FUN_10e8_0904<A: SndApi>(st: &mut Dg, api: &mut A, a: u16, b: u16) -> u16 {
    let pt = ((a as u32) << 16) | b as u32;
    FUN_10e8_04b6(api, st.spot_list, pt)
}

// ── FUN_10e8_0942 @ 10e8:0942 (asm 30:0x0942-0x0992) ──
/// Copy a spot's 8-byte pair into the caller's buffer: resolve the id
/// over `[0x631a]` ([`FUN_10e8_061e`]) and `FUN_1000_480f(dst,
/// (*P->res)+2, 8)` (fixup 0x0988).
pub fn FUN_10e8_0942<A: SndApi>(st: &mut Dg, api: &mut A, id: u16, dst: Far) {
    let p = FUN_10e8_061e(api, id, st.spot_list);
    let q = far_unpack(api.ld32(far_add(p, spot::RES)));
    let src = Far {
        off: api.ld16(q).wrapping_add(2),
        seg: api.ld16(far_add(q, 2)),
    };
    api.copy_1000_480f(dst, src, 8);
}

// ── tests ──
// Hand-computed fixtures over a recording [`SndApi`] with BTreeMap far
// memory (win16shell_hh16.rs precedent): every assert pins an exact
// call sequence, argument shape, or computed value derived from the
// asm cites above.

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::BTreeMap;

    #[derive(Default, Clone)]
    struct Rec {
        far: BTreeMap<(u16, u16), u8>,
        calls: Vec<String>,
        log: Vec<String>,
        /// 1128:05bb stub controls: hit id and its return byte.
        match_id: u32,
        match_ret: u8,
        /// Stub returns: 1a1e data size (0 ⇒ the 0x100 default the
        /// landed fixtures rely on), waveOutWrite result, 1120:0284
        /// allocator-error query.
        snd_size: u32,
        write_ret: u16,
        memerr: u16,
    }

    impl Rec {
        fn note(&mut self, what: &str, args: String) {
            self.calls.push(what.to_string());
            self.log.push(format!("{what} {args}"));
        }
        fn w(&mut self, p: Far) -> u16 {
            self.ld16(p)
        }
        fn seed16(&mut self, p: Far, v: u16) {
            self.st16(p, v);
        }
        fn seed32(&mut self, p: Far, v: u32) {
            self.st32(p, v);
        }
    }

    fn show(p: Far) -> String {
        format!("Far {{ off: {:#06x}, seg: {:#06x} }}", p.off, p.seg)
    }

    fn f(off: u32) -> Far {
        Far {
            off: off as u16,
            seg: (off >> 16) as u16,
        }
    }

    impl SndApi for Rec {
        fn ld8(&mut self, p: Far) -> u8 {
            *self.far.get(&(p.seg, p.off)).unwrap_or(&0)
        }
        fn ld16(&mut self, p: Far) -> u16 {
            u16::from_le_bytes([self.ld8(p), self.ld8(far_add(p, 1))])
        }
        fn ld32(&mut self, p: Far) -> u32 {
            self.ld16(p) as u32 | ((self.ld16(far_add(p, 2)) as u32) << 16)
        }
        fn st8(&mut self, p: Far, v: u8) {
            self.far.insert((p.seg, p.off), v);
        }
        fn st16(&mut self, p: Far, v: u16) {
            self.st8(p, v as u8);
            self.st8(far_add(p, 1), (v >> 8) as u8);
        }
        fn st32(&mut self, p: Far, v: u32) {
            self.st16(p, v as u16);
            self.st16(far_add(p, 2), (v >> 16) as u16);
        }

        fn alloc_4598(&mut self, size: u16) -> Option<Far> {
            self.note("alloc_4598", format!("{size:#x}"));
            Some(f(0x10_0000 | (size as u32)))
        }
        fn free_45f7(&mut self, p: Far) {
            self.note("free_45f7", show(p));
        }
        fn alloc_a8_03dd(&mut self, size: u32) -> Option<Far> {
            self.note("alloc_a8_03dd", format!("{size:#x}"));
            Some(f(0x20_0000 | size))
        }
        fn alloc_a8_054e(&mut self, size: u32) -> Option<Far> {
            self.note("alloc_a8_054e", format!("{size:#x}"));
            Some(f(0x21_0000))
        }
        fn alloc_a8_060b(&mut self, size: u32) -> Option<Far> {
            self.note("alloc_a8_060b", format!("{size:#x}"));
            let n = self.calls.iter().filter(|c| **c == "alloc_a8_060b").count();
            Some(f(0x30_0000 + (n as u32) * 0x100 + size))
        }
        fn alloc_a8_0689(&mut self, size: u32) -> Option<Far> {
            self.note("alloc_a8_0689", format!("{size:#x}"));
            let n = self.calls.iter().filter(|c| **c == "alloc_a8_0689").count();
            Some(f(0x40_0000 + (n as u32) * 0x4000))
        }
        fn free_1120_0833(&mut self, p: Far) {
            self.note("free_1120_0833", show(p));
        }
        fn free_1120_0ddd(&mut self, p: Far) {
            self.note("free_1120_0ddd", show(p));
        }
        fn memerr_1120_0284(&mut self) -> u16 {
            self.note("memerr_probe", String::new());
            self.memerr
        }

        fn memset_1000_1410(&mut self, dst: Far, val: u16, len: u16) {
            self.note("memset_1000_1410", format!("{dst:?} {val} {len:#x}"));
        }
        fn find_res_1018_14d8(&mut self, tag: u32, id: u16) -> Option<Far> {
            self.note("find_res_1018_14d8", format!("{tag:#x} {id}"));
            match (tag, id) {
                (TAG_SND, 7) | (TAG_SND, 0x23) => Some(f(0x50_0000)),
                (TAG_SPS, 9) => Some(f(0x51_0000)),
                (TAG_SPOT, 0x11) => Some(f(0x52_0000)),
                _ => None,
            }
        }
        fn isbadwrite_1018_014f(&mut self, size: u16, p: Far) -> u16 {
            self.note("isbadwrite_1018_014f", format!("{size} {}", show(p)));
            0
        }
        fn isbadhugeread_1018_015a(&mut self, len: u32, p: Far) -> u16 {
            self.note("isbadhugeread_1018_015a", format!("{len} {}", show(p)));
            0
        }
        fn copy_1018_015c(&mut self, src: Far, dst: Far, len: u32) {
            self.note("copy_1018_015c", format!("{} {} {len}", show(src), show(dst)));
        }
        fn invoke_1038_0035(&mut self, cb: Far, chan: u16) {
            self.note("invoke_1038_0035", format!("{} {chan}", show(cb)));
        }
        fn fatal_1050_19ba(&mut self, fmt: Far, arg: Far, w: u16) {
            self.note("fatal_1050_19ba", format!("{:#x} {:#x} {}", fmt.off, arg.off, w));
        }
        fn assert_1050_1ada_w(&mut self, ok: u16, size: u16, p: Far, f1: Far, f2: Far, line: u16) {
            self.note("assert_1ada_w", format!("{ok} {size} {} {:#x} {:#x} {line}", show(p), f1.off, f2.off));
        }
        fn assert_1050_1ada_d(&mut self, ok: u16, len: u32, p: Far, f1: Far, f2: Far, line: u16) {
            self.note("assert_1ada_d", format!("{ok} {len} {} {:#x} {:#x} {line}", show(p), f1.off, f2.off));
        }

        fn trace_0000_1(&mut self, fmt: Far) {
            self.note("trace_0000_1", format!("{:#x}", fmt.off));
        }
        fn trace_0000_2(&mut self, fmt: Far, w: u16) {
            self.note("trace_0000_2", format!("{:#x} {w}", fmt.off));
        }
        fn trace_0000_2b(&mut self, fmt: Far, a: u16, b: u16) {
            self.note("trace_0000_2b", format!("{:#x} {a} {b}", fmt.off));
        }
        fn trace_0000_3(&mut self, fmt: Far, w: u32) {
            self.note("trace_0000_3", format!("{:#x} {w}", fmt.off));
        }
        fn trace_0000_4(&mut self, fmt: Far, a: u32, b: u16, c: u16) {
            self.note("trace_0000_4", format!("{:#x} {a} {b} {c}", fmt.off));
        }
        fn trace_0000_5(&mut self, fmt: Far, a: u32, b: u32) {
            self.note("trace_0000_5", format!("{:#x} {a} {b}", fmt.off));
        }
        fn trace_0015_a(&mut self, a: u16, buf: Far, fmt: Far, flag: u32) {
            self.note("trace_0015_a", format!("{a} {} {:#x} {flag}", show(buf), fmt.off));
        }
        fn trace_0015_b(&mut self, a: u16, b: u16, c: u16, fmt: Far, flag: u32) {
            self.note("trace_0015_b", format!("{a} {b} {c} {:#x} {flag}", fmt.off));
        }
        fn trace_0015_c(&mut self, p: Far, a: u16, b: u16, c: u16, fmt: Far, flag: u32) {
            self.note("trace_0015_c", format!("{:#x} {a} {b} {c} {:#x} {flag}", p.off, fmt.off));
        }
        fn trace_0015_d(&mut self, chan: u32, a: u16, fmt: Far, flag: u32) {
            self.note("trace_0015_d", format!("{chan} {a} {:#x} {flag}", fmt.off));
        }

        fn waveout_open_a(&mut self, hout: Far, dev: u16, fmt: Far, flags: u32) -> u16 {
            self.note("waveout_open_a", format!("{} {dev} {} {flags}", show(hout), show(fmt)));
            0
        }
        fn waveout_open_b(&mut self, dev: u32, cb: u32, flags: u32) -> u16 {
            self.note("waveout_open_b", format!("{dev} {cb} {flags:#x}"));
            0
        }
        fn waveout_close(&mut self, h: u16) {
            self.note("waveout_close", format!("{h}"));
        }
        fn waveout_prepare(&mut self, h: u16, hdr: Far, size: u16) {
            self.note("waveout_prepare", format!("{h} {} {size:#x}", show(hdr)));
        }
        fn waveout_unprepare(&mut self, h: u16, hdr: Far, size: u16) {
            self.note("waveout_unprepare", format!("{h} {} {size:#x}", show(hdr)));
        }
        fn waveout_write(&mut self, h: u16, hdr: Far, size: u16) -> u16 {
            self.note("waveout_write", format!("{h} {} {size:#x}", show(hdr)));
            self.write_ret
        }
        fn waveout_reset(&mut self, h: u16) {
            self.note("waveout_reset", format!("{h}"));
        }
        fn waveout_getpos(&mut self, h: u16, t: Far, size: u16) {
            self.note("waveout_getpos", format!("{h} {} {size}", show(t)));
            self.st32(far_add(t, 2), 0x1000);
        }
        fn time_get_time(&mut self) -> u32 {
            self.note("time_get_time", String::new());
            5000
        }
        fn peek_message(&mut self, msg: Far, hwnd: u16, lo: u16, hi: u16, remove: u16) -> u16 {
            self.note("peek_message", format!("{} {hwnd} {lo:#x} {hi:#x} {remove}", show(msg)));
            0
        }
        fn post_message(&mut self, hwnd: u32, w: u16, msg: u16, wp: u16) {
            self.note("post_message", format!("{hwnd} {w} {msg:#x} {wp}"));
        }
        fn translate_message(&mut self, msg: Far) {
            self.note("translate_message", show(msg));
        }
        fn dispatch_message(&mut self, msg: Far) {
            self.note("dispatch_message", show(msg));
        }
        fn register_window_message(&mut self, name: Far) -> u16 {
            self.note("register_window_message", format!("{:#x}", name.off));
            0x2a55
        }
        fn wsprintf(&mut self, dst: Far, fmt: Far, a: u16, b: u16) {
            self.note("wsprintf", format!("{} {:#x} {a} {b}", show(dst), fmt.off));
        }

        fn wave_probe_a(&mut self, hdr: Far, dev: u16, hout: Far) -> u16 {
            self.note("wave_probe_a", format!("{} {dev} {}", show(hdr), show(hout)));
            3
        }
        fn wave_probe_b(&mut self) -> u16 {
            self.note("wave_probe_b", String::new());
            0x77
        }
        fn engine_line_10a0_15b0(&mut self) -> u16 {
            0x42
        }
        fn update_10a0_1745(&mut self, w: u16) {
            self.note("update_10a0_1745", format!("{w}"));
        }
        fn snd_size_10a0_1a1e(&mut self, snd: Far) -> u32 {
            self.note("snd_size_10a0_1a1e", format!("{snd:?}"));
            if self.snd_size == 0 {
                0x100
            } else {
                self.snd_size
            }
        }
        fn stream_read_10a0_1c3d(&mut self, stream: Far, pos: u32, scratch: Far, len: u32) {
            self.note("stream_read_1c3d", format!("{} {pos} {} {len}", show(stream), show(scratch)));
        }
        fn stream_read_10a0_1c3d_b(&mut self, a: u16, b: u16, pos: u32, p: Far, size: u32) {
            self.note("stream_read_1c3d_b", format!("{a} {b} {pos} {} {size:#x}", show(p)));
        }
        fn pin_10c0_142d(&mut self, res: Far) {
            self.note("pin_10c0_142d", show(res));
        }
        fn release_10c0_1450(&mut self, res: Far) {
            self.note("release_10c0_1450", show(res));
        }
        fn set_prot_10c0_1473(&mut self, on: u16) {
            self.note("set_prot_10c0_1473", format!("{on}"));
        }
        fn lock_10a8_06fa(&mut self, res: Far) {
            self.note("lock_10a8_06fa", show(res));
        }
        fn sub_10a8_0fff(&mut self, w: u16) {
            self.note("sub_10a8_0fff", format!("{w}"));
        }
        fn sub_10c8_0000(&mut self, p: Far, v: u32) {
            self.note("sub_10c8_0000", format!("{} {v}", show(p)));
        }
        fn fixup_10c8_022d(&mut self, rec: Far, flag: u16, w: u16) {
            self.note("fixup_10c8_022d", format!("{} {flag} {w}", show(rec)));
        }

        fn message_box_1028_0001(&mut self, hwnd: u16, text: Far, caption: Far, ty: u16) {
            self.note(
                "message_box_1028_0001",
                format!("{hwnd} {} {} {ty}", show(text), show(caption)),
            );
        }
        fn spot_match_1128_05bb(&mut self, id: u32, p: Far) -> u8 {
            self.note("spot_match_1128_05bb", format!("{id:#x} {}", show(p)));
            if id == self.match_id {
                self.match_ret
            } else {
                0
            }
        }
        fn sub_1130_0079(&mut self) {
            self.note("sub_1130_0079", String::new());
        }
        fn detach_10f0_6111(&mut self, sub: u16) -> Far {
            self.note("detach_10f0_6111", format!("{sub:#x}"));
            f(0x6b_0000 | sub as u32)
        }
        fn dispose_10f0_6056(&mut self, p: Far) {
            self.note("dispose_10f0_6056", show(p));
        }
        fn copy_1000_480f(&mut self, dst: Far, src: Far, cx: u16) {
            self.note("copy_1000_480f", format!("{} {} {cx}", show(dst), show(src)));
            // Real copy semantics so pair reads see the source bytes.
            for i in 0..cx {
                let v = self.ld8(far_add(src, i));
                self.st8(far_add(dst, i), v);
            }
        }
        fn x87_binop_1000_0f43(&mut self, a: f64, b: f64) -> f64 {
            self.note("x87_binop_1000_0f43", format!("{a} {b}"));
            a * b
        }
        fn fsqrt_1000_10ce(&mut self, v: f64) -> f64 {
            self.note("fsqrt_1000_10ce", format!("{v}"));
            v.sqrt()
        }
        fn ftol_1000_11dd(&mut self, v: f64) -> u32 {
            self.note("ftol_1000_11dd", format!("{v}"));
            // RC=11 (chop) per `or byte [bp-1],0xc`; NaN → the x87
            // integer indefinite 0x80000000.
            if v.is_nan() {
                0x8000_0000
            } else {
                v.trunc() as i32 as u32
            }
        }

        fn pump_msg(&mut self) -> Far {
            f(0x99_0000)
        }
        fn scratch_str(&mut self) -> Far {
            f(0x99_1000)
        }
        fn pos_buf(&mut self) -> Far {
            f(0x99_2000)
        }
        fn pt_pair_buf(&mut self) -> Far {
            f(0x99_3000)
        }
    }


    #[test]
    fn kill_mask_clear_002a() {
        let mut st = Dg::default();
        st.kill_mask[0x11] = 0xa5a5;
        st.kill_mask[0x7ff] = 1;
        FUN_10e0_002a(&mut st);
        assert!(st.kill_mask.iter().all(|&w| w == 0));
    }

    #[test]
    fn fetch_and_release_0053_uses_prot_guard() {
        let mut st = Dg::default();
        let mut api = Rec::default();
        FUN_10e0_0053(&mut st, &mut api, 7);
        // 03d3 wraps 039d in FUN_10c0_1473(0)/…(1); the found record is
        // released once (asm 0x03e5-0x0406, 0x007d-0x0088).
        assert_eq!(
            api.calls,
            vec![
                "set_prot_10c0_1473",
                "find_res_1018_14d8",
                "set_prot_10c0_1473",
                "release_10c0_1450",
            ]
        );
        assert_eq!(api.log[1], "find_res_1018_14d8 0x20646e73 7");
        assert_eq!(api.log[3], "release_10c0_1450 Far { off: 0x0000, seg: 0x0050 }");
        // The prot latches are 0 then 1 (asm 0x03e5 `6a00`, 0x03ff `6a01`).
        assert_eq!(api.log[0], "set_prot_10c0_1473 0");
        assert_eq!(api.log[2], "set_prot_10c0_1473 1");
    }

    #[test]
    fn fetch_loaded_only_0468_gates_on_body_type() {
        let mut api = Rec::default();
        // snd 7's body types: slot A word 1 (loaded) → returned; the
        // dead `a` arg is dropped (asm 0x047a pushes only [bp+8]).
        let body = f(0x60_0000);
        api.seed32(f(0x50_0000), far_pack(body));
        api.seed16(body, 1);
        assert_eq!(FUN_10e0_0468(&mut api, 0xdead, 7), f(0x50_0000));
        api.seed16(body, 3);
        assert_eq!(FUN_10e0_0468(&mut api, 0xdead, 7), NIL);
        api.seed32(f(0x50_0000), 0);
        assert_eq!(FUN_10e0_0468(&mut api, 0xdead, 7), NIL);
    }

    #[test]
    fn register_callback_077e_fills_slots_in_order() {
        let mut st = Dg::default();
        let mut api = Rec::default();
        let b1 = f(0x70_0000);
        let b2 = f(0x70_1000);
        FUN_10e0_077e(&mut st, &mut api, 0x33, b1, 2);
        FUN_10e0_077e(&mut st, &mut api, 0x44, b2, 3);
        assert_eq!(st.cb_slots[0], CbSlot { buf: b1, chan: 2, op: 0x33 });
        assert_eq!(st.cb_slots[1], CbSlot { buf: b2, chan: 3, op: 0x44 });
        assert!(st.cb_slots[2].vacant());
        // One "qwaveAddCallback q[%d]" trace per registration with the
        // slot index as %d (asm 0x07b0-0x07c0).
        assert_eq!(
            api.log,
            vec![
                "trace_0015_b 51 2 0 0x20fd 2",
                "trace_0015_b 68 3 1 0x20fd 2",
            ]
        );
    }

    #[test]
    fn table_full_077e_fatals_without_store() {
        let mut st = Dg::default();
        let mut api = Rec::default();
        for q in 0..0x1e {
            st.cb_slots[q] = CbSlot {
                buf: f(0x80_0000 + q as u32),
                chan: 1,
                op: q as u16,
            };
        }
        FUN_10e0_077e(&mut st, &mut api, 0x99, f(0x81_0000), 4);
        // The overflow fatal: fmt MAXCALLBACKS(0x2128), arg
        // qwaveAddCallback(0x213f), w = 0x1e (asm 0x07fd-0x080b).
        assert_eq!(api.log.last().unwrap(), "fatal_1050_19ba 0x2128 0x213f 30");
        assert!(st.cb_slots[0].op == 0 && st.cb_slots[0].chan == 1); // untouched
    }

    #[test]
    fn mix_clamp_123d_saturates_i16() {
        let mut api = Rec::default();
        let dst = f(0x90_0000);
        let src = f(0x90_1000);
        for (i, v) in [1000i32, 30000, -30000, 5, -1].iter().enumerate() {
            api.seed16(far_add(dst, (i * 2) as u16), *v as u16);
        }
        for (i, v) in [1000i32, 30000, -30000, -10, 1].iter().enumerate() {
            api.seed16(far_add(src, (i * 2) as u16), *v as u16);
        }
        FUN_10e0_123d(&mut api, dst, src, 5);
        let out: Vec<i32> = (0..5)
            .map(|i| api.w(far_add(dst, (i * 2) as u16)) as i16 as i32)
            .collect();
        assert_eq!(out, vec![2000, 32767, -32768, -5, 0]);
    }

    #[test]
    fn open_snd_12f2_type1_resident_layout() {
        let mut st = Dg::default();
        let mut api = Rec::default();
        let snd = f(0xa0_0000);
        let body = f(0xa0_1000);
        api.seed32(snd, far_pack(body));
        api.seed16(body, 1); // type 1
        api.far.insert((body.seg, body.off + rec::FMT_FLAG), 0xff);
        api.seed32(far_add(body, rec::DATA14), 0x3000); // data ptr
        api.seed32(far_add(body, rec::T1_RATE), 22000 << 16); // sar16 = 22000
        api.seed16(far_add(body, rec::T1_SIZE), 0x4000); // size word
        api.seed32(far_add(body, rec::T1_EXTRA), 2); // multiplier
        let res = f(0xa0_2000);
        assert_eq!(FUN_10e0_12f2(&mut st, &mut api, snd, res), 1);
        assert_eq!(api.ld32(far_add(res, open::DATA)), 0x3054); // +0x54
        assert_eq!(api.ld32(far_add(res, open::SND)), far_pack(snd));
        assert_eq!(api.ld16(far_add(res, open::RATE)), 22000); // ÷1000×1000
        assert_eq!(api.ld32(far_add(res, 0x20)), 0x1000); // (0x4000/8)*2
        assert_eq!(api.ld16(far_add(res, open::BPF)), 0x4000);
        assert_eq!(api.ld16(far_add(res, open::DATA_HI)), snd.seg);
        // snd+0 word = the body pointer low (0x1000); the asm adds data_off's
        // low word to it (0x14c6-0x14d6).
        assert_eq!(api.ld16(far_add(res, open::DATA_LO)), 0x1000u16.wrapping_add(0x3054));
        assert_eq!(api.ld32(far_add(res, open::CURSOR)), 0);
        assert_eq!(api.ld8(far_add(res, open::FLAGS)) & 0x08, 0); // si=1 → bit3 clear
        // trace: "zz sps = %d, stereo = %d, size = %ld"
        assert_eq!(api.log.last().unwrap(), "trace_0000_4 0x24dd 4096 1 22000");
    }

    #[test]
    fn open_snd_12f2_rejects_unknown_type() {
        let mut st = Dg::default();
        let mut api = Rec::default();
        let snd = f(0xa1_0000);
        let body = f(0xa1_1000);
        api.seed32(snd, far_pack(body));
        api.seed16(body, 9);
        assert_eq!(FUN_10e0_12f2(&mut st, &mut api, snd, f(0xa1_2000)), 0);
    }

    #[test]
    fn wave_shutdown_0814_unprepares_queued_only() {
        let mut st = Dg::default();
        let mut api = Rec::default();
        st.h_wave = 0x1234;
        st.set_hdr_state(1, HDR_QUEUED);
        st.set_hdr_state(4, HDR_QUEUED);
        st.done_count = 2;
        st.playing = 1;
        st.wave_open = 1;
        FUN_10e0_0814(&mut st, &mut api);
        assert_eq!(
            api.calls,
            vec!["waveout_reset", "waveout_unprepare", "waveout_unprepare", "waveout_close"]
        );
        // Only the 'P' headers (1 and 4) at ds:0x7664 + h*0x20.
        assert_eq!(api.log[1], "waveout_unprepare 4660 Far { off: 0x7684, seg: 0x1150 } 0x20");
        assert_eq!(api.log[2], "waveout_unprepare 4660 Far { off: 0x76e4, seg: 0x1150 } 0x20");
        assert_eq!(st.hdr_state(1), HDR_DONE);
        assert_eq!(st.hdr_state(4), HDR_DONE);
        assert_eq!(st.hdr_state(0), 0); // untouched non-queued row
        assert_eq!((st.done_count, st.h_wave, st.playing, st.wave_open), (0, 0, 0, 0));
    }

    #[test]
    fn wave_init_08ae_registers_message_and_probes_device() {
        let mut st = Dg::default();
        st.kill_mask[3] = 7;
        let mut api = Rec::default();
        let wm = FUN_10e0_08ae(&mut st, &mut api);
        assert_eq!(wm, 0x2a55);
        assert_eq!(st.wm_next, 0x2a55);
        assert!(st.kill_mask.iter().all(|&w| w == 0)); // 002a ran first
        assert_eq!(st.hdr_state(2), HDR_DONE);
        // 05d6(0) then 237f(0x56ee, 0x10, 1) — the probe open (asm
        // 0x0913-0x0922: `push 1; push 0x10; push 0x56ee`).
                let i = api
            .calls
            .iter()
            .position(|c| c == "register_window_message")
            .unwrap();
        assert_eq!(api.calls[i + 1], "alloc_4598"); // 237f's 0x10 format rec
        assert!(api
            .log
            .iter()
            .any(|l| l.starts_with("waveout_open_a Far { off: 0x2024, seg: 0x1150 } 65535")));
    }

    #[test]
    fn mm_done_0f9b_rejects_foreign_device_with_trace_only() {
        let mut st = Dg::default();
        st.h_wave = 0x11;
        let mut api = Rec::default();
        assert_eq!(FUN_10e0_0f9b(&mut st, &mut api, 0x99, f(0x70_0000)), 1);
        assert_eq!(api.calls, vec!["trace_0000_1"]);
        assert_eq!(api.log[0], "trace_0000_1 0x2392"); // "qwaveMMDone"
    }

    #[test]
    fn mm_done_0f9b_marks_chain_and_unprepares() {
        let mut st = Dg::default();
        st.h_wave = 0x11;
        st.silent = 1; // the [0x2022] arm
        st.snd_blocks = 5;
        let mut api = Rec::default();
        let hdr = f(0xb0_0000);
        let r1 = f(0xb0_1000);
        let r2 = f(0xb0_2000);
        api.seed32(far_add(hdr, 0xc), far_pack(r1));
        api.seed16(r1, 0); // undone
        api.seed32(far_add(r1, 0xc), far_pack(r2));
        api.seed16(r2, 0);
        api.seed32(far_add(r2, 0xc), 0);
        assert_eq!(FUN_10e0_0f9b(&mut st, &mut api, 0x11, hdr), 1);
        // Both records stamped 1; the counter decs once per *first* zero
        // (asm 0x1063, 0x107e) → 5 - 2 = 3; header unprepared last.
        assert_eq!(api.ld16(r1), 1);
        assert_eq!(api.ld16(r2), 1);
        assert_eq!(st.snd_blocks, 3);
        assert!(api.calls.iter().any(|c| c == "waveout_unprepare"));
        assert_eq!(api.log.last().unwrap(), "waveout_unprepare 17 Far { off: 0x0000, seg: 0x00b0 } 0x20");
    }

    #[test]
    fn dispatch_tick_0bd2_fires_and_clears_buf_chan_keeps_op() {
        let mut st = Dg::default();
        let mut api = Rec::default();
        st.cb_slots[0] = CbSlot {
            buf: f(0xc0_0000),
            chan: 3,
            op: 9,
        };
        st.cb_slots[5] = CbSlot {
            buf: f(0xc0_1000),
            chan: 1,
            op: 0x77,
        };
        FUN_10e0_0bd2(&mut st, &mut api);
        // 0a76's pump trace (fmt 0x221b "qwavePlaying") precedes the
        // dispatch (asm 0x0c09 before the slot walk).
        assert!(api.log.iter().any(|l| l == "trace_0000_2 0x221b 0"));
        assert!(api
            .log
            .iter()
            .any(|l| l == "invoke_1038_0035 Far { off: 0x0000, seg: 0x00c0 } 3"));
        assert_eq!(st.cb_slots[0].buf, NIL);
        assert_eq!(st.cb_slots[0].chan, 0);
        assert_eq!(st.cb_slots[0].op, 9); // op word survives (asm 0x0c3c-0x0c72)
        assert_eq!(st.in_callback, 0);
        assert_eq!(st.reentry, 0);
        assert_eq!(st.last_tick, 5000);
    }

    #[test]
    fn next_wave_buf_22f6_primes_and_pops_queue() {
        let mut st = Dg::default();
        let mut api = Rec::default();
        assert_eq!(FUN_10e0_22f6(&mut st, &mut api), 1);
        // Six 0x4000 rotation buffers + one scratch allocated (asm
        // 1a6a/2108/22f6 chain).
        assert_eq!(api.calls.iter().filter(|c| **c == "alloc_a8_0689").count(), 7);
        assert_eq!(st.hdr_state(0), HDR_ROTATING); // 1b30 armed the row
        assert_eq!(st.cur_row, 1);
        assert_eq!(st.mix_buf, NIL); // popped
        // The queue slot holds {cur_buf far, 0x800, row 0} (rep movsw).
        assert_eq!(st.wave_queue[2], 0x800);
        assert_eq!(st.wave_queue[3], 0);
        assert_eq!(st.wave_queue[4], 0); // row_copy
        assert_eq!(st.chan_flags[1], 0x2d); // idle channels marked '-'
        assert_eq!(st.chan_flags[4], 0x2d);
        assert_eq!(st.defrost, 1);
        assert!(api.log.iter().any(|l| l == "trace_0000_3 0x26bb 2048"));
    }

    #[test]
    fn decode_chunk_1ce8_upscales_and_smooths_8bit_mono() {
        let mut st = Dg::default();
        let mut api = Rec::default();
        let p = f(0xd0_0000);
        st.set_chan_head(2, p);
        api.seed32(far_add(p, 8), 0xfeed); // +8 nonzero stops the walk
        api.seed32(far_add(p, open::CURSOR), 0); // +0x14
        api.seed32(far_add(p, 0x20), 4); // +0x20 total
        api.seed16(far_add(p, rec::RATE), 0x2ac1); // ≤ 0x2ee0 → rate_bits 1
        api.seed16(far_add(p, rec::BPF), 8); // bpf = 1
        api.seed16(far_add(p, rec::OP), 0x5a5a);
        api.seed32(far_add(p, open::DATA_LO), 0x6000); // resident base
        // 1bf9 non-resident returns base+cursor unpacked: off 0x6000,
        // seg 0 (asm 0x1cd0-0x1cd9 32-bit add of +0x10 and +0x14).
        let src = Far { off: 0x6000, seg: 0 };
        for (i, b) in [0x80u8, 0x90, 0x70, 0xff].iter().enumerate() {
            api.st8(far_add(src, i as u16), *b);
        }
        st.row_copy = 3;
        st.set_rot_buf(3, 2, f(0x8888)); // so the completion stamp is visible
        let buf = f(0xe0_0000);
        let n = FUN_10e0_1ce8(&mut st, &mut api, 2, buf, 16, NIL);
        // words = frames*2/rate = 8; out_words = words*2 = 16.
        assert_eq!(n, 16);
        let mut word = |i: u16| api.ld16(far_add(buf, i)) as i16 as i32;
        // The asm upscale is a 16-bit `mov ah,0; add ax,0xff80; shl
        // ax,7` (0x1e7b-0x1e80): 0x80→0x0000, 0x90→0x0800, 0x70→0xF800
        // (the add wraps 0x1_00F0→0xFFF0), 0xff→0x3F80. Samples occupy
        // even word slots (asm doubles `[bp-0x30]`); word(i) reads byte
        // offset i: samples s0..s3 at bytes 0/4/8/12, smooth slots at
        // 2/6/10, tail copy at 14.
        assert_eq!(word(0), 0); // s0
        assert_eq!(word(2), 1024); // slot1 = (s0+s1)/2
        assert_eq!(word(4), 0x0800); // s1
        assert_eq!(word(6), 0); // slot3 = (s1+s2)/2 = (2048-2048)/2
        assert_eq!(word(8), -2048); // s2 = 0xF800
        assert_eq!(word(10), 7104); // slot5 = (s2+s3)/2 = (-2048+16256)/2
        assert_eq!(word(12), 0x3f80); // s3
        assert_eq!(word(14), 0x3f80); // tail: out[w]=out[w-1]
        // Cursor advanced and the row stamped from +0x36/+4/+6 (asm
        // 0x2071-0x20c8).
        assert_eq!(api.ld32(far_add(p, open::CURSOR)), 4);
        assert_eq!(st.rot_op(3, 2), 0x5a5a);
    }

    #[test]
    fn stop_channel_0db1_traces_and_sweeps() {
        let mut st = Dg::default();
        let mut api = Rec::default();
        let p = f(0xf0_0000);
        st.set_chan_head(3, p);
        api.st8(far_add(p, open::FLAGS), 0x10); // drained
        api.seed32(p, 0); // end of list
        FUN_10e0_0db1(&mut st, &mut api, 3);
        assert_eq!(api.log[0], "trace_0015_d 3 0 0x22b4 16");
        assert!(api.calls.iter().any(|c| c == "free_1120_0833")); // 1859 freed the record
        assert_eq!(st.chan_head(3), NIL);
    }

    #[test]
    fn queue_mac_snd_2c76_links_and_posts() {
        let mut st = Dg::default();
        let mut api = Rec::default();
        let snd = f(0x50_0000);
        let body = f(0x60_0000);
        api.seed32(snd, far_pack(body));
        api.seed16(body, 1);
        api.far.insert((body.seg, body.off + rec::FMT_FLAG), 0xff);
        api.seed32(far_add(body, rec::DATA14), 0x3000);
        api.seed32(far_add(body, rec::T1_RATE), 22000 << 16);
        api.seed16(far_add(body, rec::T1_SIZE), 0x40);
        api.seed32(far_add(body, rec::T1_EXTRA), 1);
        let chan = FUN_10e0_2c76(&mut st, &mut api, WAVE_MAPPER, 7, 0x33, 0, f(0xf7_0000));
        assert_eq!(chan, 1); // 11db picked channel 1
        let rec = st.chan_head(1);
        assert_ne!(rec, NIL);
        assert_eq!(api.ld16(far_add(rec, rec::OP)), 0x33);
        assert_eq!(api.ld32(far_add(rec, 4)), far_pack(f(0xf7_0000)));
        assert_eq!(api.ld32(rec), 0);
        // wave_probe_b + PostMessage(0, 0, wm_next, ax) (asm 0x2d77-0x2d86).
        assert!(api.calls.iter().any(|c| c == "wave_probe_b"));
        assert!(api.log.iter().any(|l| l == "post_message 0 0 0x0 119"));
    }

    #[test]
    fn queue_mac_snd_2c76_error_path_fatals_and_registers() {
        let mut st = Dg::default();
        st.silent = 1; // → early 0 after the trace
        let mut api = Rec::default();
        assert_eq!(FUN_10e0_2c76(&mut st, &mut api, 1, 2, 3, 4, NIL), 0);
        assert_eq!(api.log[0], "trace_0000_5 0x28a9 3 2");
    }

    #[test]
    fn dispose_spot_list_10e8_0715_frees_chain() {
        let mut st = Dg::default();
        let mut api = Rec::default();
        let list = f(0x51_2000);
        api.seed16(list, 2);
        let s0 = f(0x51_3000);
        let s1 = f(0x51_4000);
        api.seed16(far_add(list, 2), s0.off);
        api.seed16(far_add(list, 4), s0.seg);
        api.seed16(far_add(list, 6), s1.off);
        api.seed16(far_add(list, 8), s1.seg);
        api.seed32(far_add(s0, 2), far_pack(f(0x51_5000)));
        FUN_10e8_0715(&mut st, &mut api, list);
        assert_eq!(st.spot_state, 0);
        // 0ddd for spot0's aux, 0833 for both spots, 0833 for the list.
        let frees: Vec<String> = api
            .log
            .iter()
            .filter(|l| l.starts_with("free_1120_0833"))
            .cloned()
            .collect();
        assert_eq!(frees.len(), 3);
        assert!(api.log.iter().any(|l| l == "free_1120_0ddd Far { off: 0x5000, seg: 0x0051 }"));
    }

    #[test]
    fn load_spot_list_10e8_0053_builds_records() {
        let mut st = Dg::default();
        st.f74 = 0xbeef;
        let mut api = Rec::default();
        let data = f(0x52_1000);
        api.seed32(f(0x51_0000), far_pack(data)); // sps → data
        api.st8(data, 2); // n = 2
        api.seed16(far_add(data, 2), 0x11); // spot id 1
        api.seed16(far_add(data, 4), 0x22); // spot id 2 (no resource)
        let arr = FUN_10e8_0053(&mut st, &mut api, 9);
        assert_ne!(arr, NIL);
        assert_eq!(api.ld16(arr), 2);
        // update_10a0_1745 received [0xf74] (asm 0x0067).
        assert_eq!(api.log[0], "update_10a0_1745 48879");
        // The two 0x15-byte spot records are linked at arr+2/+6.
        let r0 = far_unpack(api.ld32(far_add(arr, 2)));
        let r1 = far_unpack(api.ld32(far_add(arr, 6)));
        assert_eq!(api.ld16(r0), 0x11);
        assert_eq!(api.ld32(far_add(r0, 2)), far_pack(f(0x52_0000)));
        assert_eq!(api.ld16(r1), 0); // store skipped on the fatal path (asm 0x0174)
        // The missing second spot fataled with LoadSpotList.2 (asm 0x016c).
        assert!(api.log.iter().any(|l| l == "fatal_1050_19ba 0x298a 0x29a6 66"));
        // sps released once at the end (asm 0x01b6-0x01c1).
        assert_eq!(api.calls.iter().filter(|c| **c == "release_10c0_1450").count(), 1);
    }

    #[test]
    fn unlock_pair_offsets_documented() {
        // The UNLOCK twins for the scalars the tests touch (from the
        // operand diff of the two binaries' aligned instruction
        // streams).
        assert_eq!(DG_H_WAVE, 0x2024);
        assert_eq!(DG_KILL_MASK, 0x7834);
        assert_eq!(DG_CB_SLOTS, 0x7744);
        assert_eq!(DG_ROT_OPS, 0x75b0);
        assert_eq!(DG_ROT_BUFS, 0x75ec);
        assert_eq!(DG_HDRS, 0x7664);
        assert_eq!(DG_HDR_STATE, 0x7724);
        assert_eq!(DG_M_ADJUST, 0x8846);
        assert_eq!(upscale8(0x80), 0);
        assert_eq!(upscale8(0x7f), 0xff80); // 16-bit wrap
        assert_eq!(upscale8(0xff), 0x3f80);
    }
#[test]
fn mask_sweep_0107_frees_only_unloaded_and_clears() {
    let mut st = Dg::default();
    let mut api = Rec::default();
    // id 0x11 (word 1, bit 1): registered as loaded (17f4 → 1) → kept;
    // id 0x23 (word 2, bit 3): not loaded → freed through 0053/03d3.
    let rec = f(0x50_0000);
    let body = f(0x60_0000);
    api.seed32(rec, far_pack(body));
    api.seed16(body, 1);
    st.chan_head[1] = rec; // 17f4 sweeps channel lists
    api.st16(far_add(rec, rec::SND_ID), 0x11);
    st.kill_mask[1] = 1 << 1; // id 0x11
    st.kill_mask[2] = 1 << 3; // id 0x23
    FUN_10e0_0107(&mut st, &mut api);
    assert!(st.kill_mask[1] == 0 && st.kill_mask[2] == 0);
    // The loaded sound survived (no release), the missing one was
    // fetched and released (asm 0x014b-0x0161 → 17f4/0053).
    assert!(api.log.iter().any(|l| l.starts_with("release_10c0_1450 Far { off: 0x0000, seg: 0x0050 }")));
    assert!(api
        .calls
        .iter()
        .filter(|c| c.as_str() == "find_res_1018_14d8")
        .count()
        == 1); // only id 0x23 went through 039d
}

// ════════ wave-34 unemitted-band fixtures ════════

#[test]
fn kill_mask_mark_free_0092_set_clear_and_sweep() {
    let mut st = Dg::default();
    let mut api = Rec::default();
    // free=0 sets bit (id&0xf) of word id>>4 (asm 0x00aa-0x00c9).
    FUN_10e0_0092(&mut st, &mut api, 0x23, 0);
    assert_eq!(st.kill_mask[2], 1 << 3);
    // Negative id ignored (asm 0x00a8 signed `jl` — 0x8007 is negative
    // as i16, and the guard keeps every reachable word index ≤ 0x7ff).
    FUN_10e0_0092(&mut st, &mut api, 0x8007, 0);
    FUN_10e0_0092(&mut st, &mut api, 0x24, 1);
    assert_eq!(st.kill_mask[2], 1 << 3); // untouched by both no-ops
    assert!(api.calls.is_empty());
    // free=1 on a set bit: 17f4's loaded probe touches only memory
    // (no calls), then 0053 fetches and releases (asm 0x00e9-0x00ff).
    FUN_10e0_0092(&mut st, &mut api, 0x23, 1);
    assert_eq!(st.kill_mask[2], 0);
    assert_eq!(
        api.calls,
        vec![
            "set_prot_10c0_1473",
            "find_res_1018_14d8",
            "set_prot_10c0_1473",
            "release_10c0_1450",
        ]
    );
}

#[test]
fn page_claimer_0189_allocates_links_and_exhausts() {
    let mut st = Dg::default();
    let mut api = Rec::default();
    let page = FUN_10e0_0189(&mut st, &mut api, 0x20);
    // First claim allocates the 0xfac page (alloc_a8_0689, fixup
    // 0x01ab; Rec's counter yields 0x40_4000), stamps +8/+0xa, and
    // returns slot 0 = page+0xc.
    assert_eq!(api.log[0], "alloc_a8_0689 0xfac");
    assert_eq!(page, far_add(f(0x40_4000), 0xc));
    assert_eq!(api.ld16(f(0x40_4008)), 0x63); // free count after 1 claim
    assert_eq!(api.ld16(f(0x40_400a)), 0x967); // marker
    assert_eq!(api.ld16(far_add(page, 0x24)), 1);
    assert_eq!(api.ld32(far_add(page, 0x20)), far_pack(f(0x40_4000)));
    // The 0x20 caller bytes were memset (fixup 0x0234) after the
    // flag stamp; +0x20/+0x24 survive outside the clear range.
    assert!(api.calls.iter().any(|c| c == "memset_1000_1410"));
    // Second claim takes the next 0x28 slot.
    let p2 = FUN_10e0_0189(&mut st, &mut api, 0x20);
    assert_eq!(p2, far_add(f(0x40_4000), 0xc + 0x28));
    assert_eq!(api.ld16(f(0x40_4008)), 0x62);
    // Exhaust the page → a second page links in and the claim
    // restarts there (asm 0x0294-0x02b2's +4/+0 links).
    for _ in 0..0x62 {
        FUN_10e0_0189(&mut st, &mut api, 0x20);
    }
    assert_eq!(api.ld16(f(0x40_4008)), 0);
    let page_b = FUN_10e0_0189(&mut st, &mut api, 0x20);
    assert_eq!(api.log.iter().filter(|l| l.contains("alloc_a8_0689")).count(), 2);
    assert_eq!(far_unpack(api.ld32(f(0x40_4004))), f(0x40_8000)); // old.next = new
    assert_eq!(far_unpack(api.ld32(f(0x40_8000))), f(0x40_4000)); // new.prev = old
    assert_eq!(page_b, far_add(f(0x40_8000), 0xc));
    assert_eq!(st.pending, f(0x40_8000));
}

#[test]
fn page_flush_0311_unprepares_claimed_then_frees_chain() {
    let mut st = Dg::default();
    let mut api = Rec::default();
    let _s0 = FUN_10e0_0189(&mut st, &mut api, 0x20);
    let _s1 = FUN_10e0_0189(&mut st, &mut api, 0x20);
    FUN_10e0_0311(&mut st, &mut api);
    // Both claimed slots went through 02bd → waveout_unprepare each.
    assert_eq!(api.calls.iter().filter(|c| **c == "waveout_unprepare").count(), 2);
    // Page marker cleared, page freed, chain empty (asm 0x036f-0x0389).
    assert_eq!(api.calls.iter().filter(|c| **c == "free_1120_0833").count(), 1);
    assert_eq!(far_pack(st.pending), 0);
}

#[test]
fn size_gated_refind_0416() {
    let mut st = Dg::default();
    let mut api = Rec::default();
    // 0x100 ≤ 0x20000 → the discarded 039d re-find fires (asm 0x0456).
    FUN_10e0_0416(&mut st, &mut api, 7);
    assert_eq!(api.calls, vec![
        "set_prot_10c0_1473", "find_res_1018_14d8", "set_prot_10c0_1473",
        "snd_size_10a0_1a1e", "find_res_1018_14d8",
    ]);
    // Over the limit → no re-find (asm 0x044e jg).
    let mut api2 = Rec::default();
    api2.snd_size = 0x20001;
    FUN_10e0_0416(&mut st, &mut api2, 7);
    assert_eq!(api2.calls.iter().filter(|c| **c == "find_res_1018_14d8").count(), 1);
}

#[test]
fn trampolines_0576_0599() {
    let mut st = Dg::default();
    let mut api = Rec::default();
    // 0576 re-pushes and calls FUN_10c0_1450 directly (fixup 0x058e).
    FUN_10e0_0576(&mut api, f(0x50_0000));
    assert_eq!(api.log[0], "release_10c0_1450 Far { off: 0x0000, seg: 0x0050 }");
    // 0599 fetches, then trampoline-releases only when found.
    api.calls.clear();
    FUN_10e0_0599(&mut st, &mut api, 7);
    assert_eq!(api.calls, vec![
        "set_prot_10c0_1473", "find_res_1018_14d8", "set_prot_10c0_1473",
        "release_10c0_1450",
    ]);
}

#[test]
fn occupied_query_0d2f_and_free_channel_1215_silent_gates() {
    let mut st = Dg::default();
    st.set_chan_head(2, f(0x70_0000));
    assert_eq!(FUN_10e0_0d2f(&st, 2), 1);
    assert_eq!(FUN_10e0_0d2f(&st, 3), 0);
    st.silent = 1;
    assert_eq!(FUN_10e0_0d2f(&st, 3), 1); // short-circuit (asm 0x0d40)
    // 1215 mirrors the gate onto 11db.
    assert_eq!(FUN_10e0_1215(&st), 0);
    st.silent = 0;
    assert_eq!(FUN_10e0_1215(&st), 1); // 11db: chan 1's list is empty
    // err_line getter (asm 0x0a6f).
    st.err_line = 0x3f5;
    assert_eq!(FUN_10e0_0a5e(&st), 0x3f5);
}

#[test]
fn abort_0e17_clears_tables_buffers_and_stops_device() {
    let mut st = Dg::default();
    let mut api = Rec::default();
    st.cur_buf = f(0x40_0000);
    st.mix_buf = f(0x71_0000);
    st.img_playing = 0;
    st.h_wave = 0x1234; // open device → 0814's reset/close fire
    FUN_10e0_0e17(&mut st, &mut api);
    assert_eq!(api.calls[0], "sub_1130_0079"); // fixup 0x0e2a → 1130:0079
    assert_eq!(st.img_playing, 1);
    assert_eq!(far_pack(st.mix_buf), 0); // dword [0x7584] cleared
    // Six 0x4000 buffer zeros through the [0x772c] pairs (asm 0x0e5f).
    let zeros = api
        .log
        .iter()
        .filter(|l| l.starts_with("memset_1000_1410") && l.ends_with("0x4000"))
        .count();
    assert_eq!(zeros, 6);
    // Pump then waveOut shutdown (asm 0x0e80/0x0e84).
    let pump = api.calls.iter().position(|c| c == "peek_message").unwrap();
    let close = api.calls.iter().position(|c| c == "waveout_close").unwrap();
    assert!(pump < close);
}

#[test]
fn wave_error_1192_formats_and_boxes() {
    let mut api = Rec::default();
    FUN_10e0_1192(&mut api, 0, 0x1234);
    assert!(api.calls.is_empty()); // zero line word reports nothing
    FUN_10e0_1192(&mut api, 0x3f5, -2i16 as u16);
    assert_eq!(api.log, vec![
        "wsprintf Far { off: 0x1000, seg: 0x0099 } 0x24ba 1013 65534",
        "message_box_1028_0001 0 Far { off: 0x1000, seg: 0x0099 } Far { off: 0x24cc, seg: 0x1150 } 0",
    ]);
}

#[test]
fn volume_setter_262c_solo_guard() {
    let mut st = Dg::default();
    FUN_10e0_262c(&mut st, 0, 100);
    FUN_10e0_262c(&mut st, 5, 100);
    assert!(st.chan_vol.iter().all(|&v| v == 0)); // out of range: no store
    FUN_10e0_262c(&mut st, 2, 0); // non-positive always stores
    assert_eq!(st.chan_vol[2], 0);
    FUN_10e0_262c(&mut st, 3, 0x30);
    assert_eq!(st.chan_vol[3], 0x30); // others idle → allowed
    st.chan_vol[1] = 5;
    st.chan_vol[2] = 6;
    st.chan_vol[4] = 7;
    FUN_10e0_262c(&mut st, 3, 0x99);
    assert_eq!(st.chan_vol[3], 0x30); // all others live → skipped
    st.chan_vol[4] = 0;
    FUN_10e0_262c(&mut st, 3, 0x99);
    assert_eq!(st.chan_vol[3], 0x99); // an idle channel exists again
}

#[test]
fn volume_query_270a_matches_and_drains() {
    let mut st = Dg::default();
    let mut api = Rec::default();
    st.chan_vol[1] = 0x30;
    st.chan_head[1] = f(0x70_0000); // records remain → 2692 answers 1
    assert_eq!(FUN_10e0_270a(&mut st, &mut api, 0x30), 1);
    assert_eq!(FUN_10e0_270a(&mut st, &mut api, 0x31), 0);
    assert_eq!(FUN_10e0_270a(&mut st, &mut api, 0), 0); // word 0 → head 0
    assert_eq!(FUN_10e0_270a(&mut st, &mut api, -2i16 as u16), 0); // wrap window
}

#[test]
fn stub_276c_is_empty() {
    FUN_10e0_276c();
}

#[test]
fn shutdown_2890_latches_silent_and_zeroes_clock() {
    let mut st = Dg::default();
    let mut api = Rec::default();
    st.m_target = 0x555;
    st.m_adjust = 0x666;
    st.snd_blocks = 9;
    st.cb_claimed = 4;
    let ax = FUN_10e0_2890(&mut st, &mut api);
    assert_eq!(ax, 0);
    assert_eq!(st.silent, 1);
    assert_eq!((st.snd_blocks, st.cb_claimed), (0, 0));
    assert_eq!((st.m_start, st.m_pos, st.m_sys, st.m_armed), (0, 0, 0, 0));
    // 0x8842/0x8846 untouched (asm writes only 0x8834/36/3a/3e).
    assert_eq!((st.m_target, st.m_adjust), (0x555, 0x666));
    // The abort ran first (1130:0079 at asm 0x0e29 via 0e17).
    assert_eq!(api.calls[0], "sub_1130_0079");
}

#[test]
fn quiet_shutdown_28f5_resets_flushes_closes() {
    let mut st = Dg::default();
    let mut api = Rec::default();
    st.h_wave = 0x1234;
    st.wave_open = 1;
    st.playing = 1;
    st.silent = 1;
    st.m_armed = 1;
    FUN_10e0_28f5(&mut st, &mut api);
    assert_eq!(
        api.calls,
        vec!["waveout_reset", "waveout_close", "peek_message"]
    ); // reset → 0311 flush (no pages) → close → pump
    assert_eq!((st.h_wave, st.wave_open, st.playing, st.silent, st.m_armed), (0, 0, 0, 0, 0));
    // No device → no multimedia calls, still pumps (loud mode adds the
    // 0a76 qwavePlaying trace) and clears.
    let mut st2 = Dg::default();
    let mut api2 = Rec::default();
    FUN_10e0_28f5(&mut st2, &mut api2);
    assert_eq!(api2.calls, vec!["trace_0000_2", "peek_message"]);
    assert_eq!(st2.silent, 0);
}

#[test]
fn queue_pcm_2970_happy_path_and_write_failure() {
    // Case A: device closed → 237f opens it at the 0x56ee rate (asm
    // 0x29be); h_wave stays 0 in the host stub so the position stamps 0.
    let mut st = Dg::default();
    let mut api = Rec::default();
    st.silent = 1;
    FUN_10e0_2970(&mut st, &mut api, 0x86_0000, 0x8000, 0x10);
    assert_eq!(st.wave_open, 1); // 237f armed it
    let slot = far_add(f(0x40_4000), 0xc); // Rec's counter: page 0 at 0x40_4000
    assert_eq!(api.ld32(slot), far_pack(Far { off: 0x0010, seg: 0x0086 }));
    assert_eq!(api.ld32(far_add(slot, 4)), 0x8000);
    assert_eq!(api.ld32(far_add(slot, 0xc)), 0x86_0000); // ORIGINAL data ptr
    assert_eq!(api.ld32(far_add(slot, 0x10)), 0);
    assert_eq!(st.m_armed, 1);
    assert_eq!(st.m_pos, 0); // 2781(0) → 0
    assert_eq!(st.m_sys, 5000);
    assert_eq!(st.cb_claimed, 1);
    assert!(api.calls.iter().any(|c| c == "waveout_prepare"));
    assert!(api.calls.iter().any(|c| c == "waveout_write"));
    assert_eq!(st.snd_blocks, 1);
    assert_eq!(st.err_line, 0);
    // Case B: device already open → no 237f, stamps flow through
    // 2781/timeGetTime (asm 0x2a55-0x2a70).
    let mut st_b = Dg::default();
    let mut api_b = Rec::default();
    st_b.silent = 1;
    st_b.wave_open = 1;
    st_b.h_wave = 0x1234;
    FUN_10e0_2970(&mut st_b, &mut api_b, 0x86_0000, 0x8000, 0x10);
    assert!(!api_b.calls.iter().any(|c| c == "alloc_4598")); // no 237f probe
    assert_eq!(st_b.m_pos, 0x800); // Rec getpos seeds 0x1000, halved
    assert_eq!(st_b.m_sys, 5000);
    // Silent mode off → immediate return (asm 0x299d).
    let mut st2 = Dg::default();
    let mut api2 = Rec::default();
    FUN_10e0_2970(&mut st2, &mut api2, 0x86_0000, 0x8000, 0x10);
    assert!(api2.calls.is_empty());
    // Write failure: 02bd + shutdown + [0x7590] clear + line 0x3f5
    // (asm 0x2a9e-0x2abb). h_wave set so 0814's reset/close fire.
    let mut st3 = Dg::default();
    let mut api3 = Rec {
        write_ret: 0x11,
        ..Rec::default()
    };
    st3.silent = 1;
    st3.h_wave = 0x1234;
    FUN_10e0_2970(&mut st3, &mut api3, 0x86_0000, 0x8000, 0x10);
    assert_eq!(st3.pad_7590, 0);
    assert_eq!(st3.err_line, 0x3f5);
    assert_eq!(st3.snd_blocks, 0);
    assert_eq!(st3.cb_claimed, 0); // 02bd unclaimed the slot
    assert!(api3.calls.iter().any(|c| c == "waveout_reset")); // 0814 ran
    assert!(api3.calls.iter().any(|c| c == "waveout_close"));
}

#[test]
fn stop_by_volume_2ae5_sweeps_and_direct() {
    let mut st = Dg::default();
    let mut api = Rec::default();
    st.chan_vol[2] = 0xfff0; // negative word → the sweep path
    st.chan_vol[4] = 0xfff0;
    FUN_10e0_2ae5(&mut st, &mut api, 0xfff0);
    // Only channels 2 and 4 were stopped (05d6 word + 0db1 dword per
    // match, asm 0x2b1a-0x2b37). Empty rotation/slot tables make 05d6
    // silent; 0db1 traces the stop then 19aa's tail trace fires.
    assert_eq!(
        api.log,
        vec![
            "trace_0015_d 2 0 0x22b4 16",
            "trace_0000_1 0x2553",
            "trace_0015_d 4 0 0x22b4 16",
            "trace_0000_1 0x2553",
        ]
    );
    api.log.clear();
    FUN_10e0_2ae5(&mut st, &mut api, 3); // direct path (movsx dword)
    assert_eq!(api.log[0], "trace_0015_d 3 0 0x22b4 16");
    api.log.clear();
    FUN_10e0_2ae5(&mut st, &mut api, 5); // outside 1..4: nothing
    assert!(api.log.is_empty());
}

#[test]
fn get_spot_list_01d3_reloads_from_current() {
    let mut st = Dg::default();
    let mut api = Rec::default();
    st.f74 = 0xbeef;
    // Old list with two preloaded spots (id 0x11 twice-resolvable and
    // 0x12) via FUN_10e8_0000 + direct entry stores.
    let old = FUN_10e8_0000(&mut api, 2);
    let pa = f(0x70_0000);
    let pb = f(0x70_1000);
    api.seed16(pa, 0x11);
    api.seed16(pb, 0x12);
    api.st32(far_add(old, 2), far_pack(pa));
    api.st32(far_add(old, 6), far_pack(pb));
    st.spot_list = old;
    // sps container: [r] → data {count byte, id words}, [r+2] → seg.
    let data = f(0x52_1000);
    api.seed32(f(0x51_0000), far_pack(data));
    api.st8(data, 2);
    api.seed16(far_add(data, 2), 0x11);
    api.seed16(far_add(data, 4), 0x99); // not preloaded → fatal + NIL entry
    api.seed16(f(0x51_0002), data.seg);
    let setup = api.log.len();
    let list = FUN_10e8_01d3(&mut st, &mut api, 9);
    assert_eq!(api.log[setup], "update_10a0_1745 48879");
    assert_eq!(api.ld16(list), 2);
    let e0 = far_unpack(api.ld32(far_add(list, 2)));
    let e1 = far_unpack(api.ld32(far_add(list, 6)));
    assert_eq!(e0, pa); // shared record (reload/attach, no copy)
    assert_eq!(e1, NIL);
    assert!(api.log.iter().any(|l| l == "fatal_1050_19ba 0x2a04 0x2a21 153"));
    // Container released, global untouched (asm 0x02d5 release).
    assert_eq!(api.calls.iter().filter(|c| **c == "release_10c0_1450").count(), 1);
    assert_eq!(st.spot_list, old);
}

#[test]
fn find_spot_02ec_decrements_id_each_attempt() {
    let mut api = Rec::default();
    let list = FUN_10e8_0000(&mut api, 1);
    let p = f(0x70_0000);
    let sub = f(0x72_0000);
    api.seed16(p, 0x11);
    api.seed32(far_add(p, spot::RES), far_pack(sub));
    api.st32(far_add(list, 2), far_pack(p));
    api.match_id = 0x30;
    api.match_ret = 1;
    // First sweep already uses id-1 (asm 0x035d dec before the walk).
    assert_eq!(FUN_10e8_02ec(&mut api, list, 0x31), p);
    assert!(api
        .log
        .iter()
        .any(|l| l == "spot_match_1128_05bb 0x30 Far { off: 0x0000, seg: 0x0072 }"));
    // Nothing matches → ids id-1..id-5, then NIL (asm 0x03b2 di<5).
    api.log.clear();
    api.match_id = 0xffff_ffff;
    assert_eq!(FUN_10e8_02ec(&mut api, list, 0x31), NIL);
    let seen: Vec<u32> = api
        .log
        .iter()
        .filter(|l| l.starts_with("spot_match_1128_05bb"))
        .filter_map(|l| l.split(' ').nth(1))
        .filter_map(|s| u32::from_str_radix(s.trim_start_matches("0x"), 16).ok())
        .collect();
    assert_eq!(seen, vec![0x30, 0x2f, 0x2e, 0x2d, 0x2c]);
    // NIL list → the fatal fires and the sweep no-ops.
    api.log.clear();
    assert_eq!(FUN_10e8_02ec(&mut api, NIL, 5), NIL);
    assert_eq!(api.log[0], "fatal_1050_19ba 0x2a2f 0x2a41 0");
}

#[test]
fn find_spot_03c4_skips_inactive_entries() {
    let mut api = Rec::default();
    let list = FUN_10e8_0000(&mut api, 1);
    let p = f(0x70_0000);
    api.seed16(p, 7);
    api.seed32(far_add(p, spot::RES), far_pack(f(0x72_0000)));
    api.st32(far_add(list, 2), far_pack(p));
    api.match_id = 6;
    api.match_ret = 1;
    api.seed16(far_add(p, spot::ACTIVE), 0);
    assert_eq!(FUN_10e8_03c4(&mut api, list, 7), NIL); // skipped pre-match
    assert!(api.log.iter().all(|l| !l.starts_with("spot_match")));
    api.seed16(far_add(p, spot::ACTIVE), 1);
    assert_eq!(FUN_10e8_03c4(&mut api, list, 7), p); // id-1 hit
}

#[test]
fn nearest_spot_04b6_distance_law() {
    let mut st = Dg::default();
    let mut api = Rec::default();
    // Two entries: pa near the query point, pb far.
    let list = FUN_10e8_0000(&mut api, 2);
    let pa = f(0x70_0000);
    let pb = f(0x70_1000);
    api.seed16(pa, 0x21);
    api.seed16(pb, 0x22);
    // Pair layout: {w0, w1, w2, w3}; mx = avg(w1,w3), my = avg(w0,w2).
    // The copy source is the far {off: [q]+2, seg: [q+2]} — pa's pair
    // lands at 72:0x12, pb's at 72:0x1022 (never overlapping the q
    // words themselves).
    for (rec, qbase, x1, x2, y1, y2) in [
        (pa, 0u32, 0i16, 0i16, -20i16, 20i16),
        (pb, 0x1000, 0, 0, -120, 120),
    ] {
        let q = f(0x72_0000 + qbase);
        api.seed32(far_add(rec, spot::RES), far_pack(q));
        api.seed16(q, 0x10); // [q] → src off = 0x12
        api.seed16(far_add(q, 2), 0x72); // [q+2] → src seg
        let src = Far {
            off: 0x12 + qbase as u16,
            seg: 0x72,
        };
        for (i, v) in [x1, y1, x2, y2].iter().enumerate() {
            api.seed16(far_add(src, (i as u16) * 2), *v as u16);
        }
        api.st32(
            far_add(list, 2 + if rec == pa { 0 } else { 4 }),
            far_pack(rec),
        );
    }
    st.spot_list = list;
    // Query (6,10): pa d = trunc(sqrt(6²·2 + 10²·2)) = trunc(9.38…) = 9;
    // pb d is larger — the `jge` keeps pa (asm 0x05e8).
    assert_eq!(FUN_10e8_0904(&mut st, &mut api, 6, 10), 0x21);
    let binops = api
        .log
        .iter()
        .filter(|l| l.starts_with("x87_binop_1000_0f43"))
        .count();
    assert_eq!(binops, 4); // 2 per swept entry
    assert!(api.log.iter().any(|l| l.starts_with("fsqrt_1000_10ce")));
    assert!(api.log.iter().any(|l| l.starts_with("ftol_1000_11dd")));
    // 02ec's exact hit short-circuits to [best] with no x87 (asm 0x04fe).
    let mut api2 = Rec::default();
    let list2 = FUN_10e8_0000(&mut api2, 1);
    let p2 = f(0x70_2000);
    api2.seed16(p2, 0x33);
    api2.seed32(far_add(p2, spot::RES), far_pack(f(0x72_2000)));
    api2.st32(far_add(list2, 2), far_pack(p2));
    // pt = 9<<16|9; 02ec's first sweep probes pt-1 (asm 0x035d) —
    // match the FULL dword the stub compares.
    api2.match_id = (9 << 16) | 8;
    api2.match_ret = 1;
    let mut st2 = Dg::default();
    st2.spot_list = list2;
    assert_eq!(FUN_10e8_0904(&mut st2, &mut api2, 9, 9), 0x33);
    assert!(!api2.log.iter().any(|l| l.starts_with("x87_binop")));
}

#[test]
fn spot_accessors_061e_06ab_07d3_0942() {
    let mut st = Dg::default();
    let mut api = Rec::default();
    let list = FUN_10e8_0000(&mut api, 2);
    let pa = f(0x70_0000);
    let pb = f(0x70_1000);
    api.seed16(pa, 0x41);
    api.seed16(pb, 0x42);
    api.st32(far_add(list, 2), far_pack(pa));
    api.st32(far_add(list, 6), far_pack(pb));
    st.spot_list = list;
    // 061e hit / miss-fatal (asm 0x068d-0x0696).
    assert_eq!(FUN_10e8_061e(&mut api, 0x42, list), pb);
    assert_eq!(FUN_10e8_061e(&mut api, 0x43, list), NIL);
    assert!(api.log.iter().any(|l| l == "fatal_1050_19ba 0x2aad 0x2ac7 67"));
    // 06ab: raw index (asm 0x06bc-0x06cf).
    assert_eq!(FUN_10e8_06ab(&mut api, 1, list), pb);
    // 07d3: state byte at +0x14 over the global list.
    api.st8(far_add(pb, spot::STATE), 0x5a);
    assert_eq!(FUN_10e8_07d3(&mut st, &mut api, 0x42), 0x5a);
    // 0942: copies 8 bytes from the far {[q]+2, [q+2]} into dst.
    let q = f(0x72_0000);
    api.seed32(far_add(pb, spot::RES), far_pack(q));
    api.seed16(q, 0x10); // [q] → src off = 0x12
    api.seed16(far_add(q, 2), 0x72); // [q+2] → src seg
    let src = Far { off: 0x12, seg: 0x72 };
    for i in 0..4u16 {
        api.seed16(far_add(src, i * 2), 0x100 + i);
    }
    let dst = f(0x73_0000);
    FUN_10e8_0942(&mut st, &mut api, 0x42, dst);
    assert_eq!(api.log.last().unwrap(), "copy_1000_480f Far { off: 0x0000, seg: 0x0073 } Far { off: 0x0012, seg: 0x0072 } 8");
    assert_eq!(api.ld16(dst), 0x100);
    assert_eq!(api.ld16(far_add(dst, 6)), 0x103);
}

#[test]
fn detach_wrappers_0802_0865_0886() {
    let mut st = Dg::default();
    let mut api = Rec::default();
    let list = FUN_10e8_0000(&mut api, 1);
    let p = f(0x70_0000);
    api.seed16(p, 0x50);
    api.st32(far_add(list, 2), far_pack(p));
    st.spot_list = list;
    // Nothing attached → no-op either flag (asm 0x082f je).
    FUN_10e8_0886(&mut st, &mut api, 0x50);
    assert!(api.calls.iter().all(|c| c != "detach_10f0_6111"));
    // Attached, free=0 (0865): the word clears without the chain.
    api.seed16(far_add(p, spot::ATTACHED), 0x77);
    FUN_10e8_0865(&mut st, &mut api, 0x50);
    assert!(api.calls.iter().all(|c| c != "detach_10f0_6111"));
    assert_eq!(api.ld16(far_add(p, spot::ATTACHED)), 0);
    // Attached, free=1 (0886): 6111 → 6056 then clear (fixups 0x0844/0x084e).
    api.seed16(far_add(p, spot::ATTACHED), 0x88);
    FUN_10e8_0886(&mut st, &mut api, 0x50);
    assert_eq!(
        api.log.last().unwrap(),
        "dispose_10f0_6056 Far { off: 0x0088, seg: 0x006b }"
    );
    assert_eq!(api.ld16(far_add(p, spot::ATTACHED)), 0);
}

#[test]
fn dispose_all_spots_08a7() {
    let mut st = Dg::default();
    let mut api = Rec::default();
    // Old list holds two spots; the reload re-points both.
    let old = FUN_10e8_0000(&mut api, 2);
    let pa = f(0x70_0000);
    let pb = f(0x70_1000);
    api.seed16(pa, 0x61);
    api.seed16(pb, 0x62);
    api.st32(far_add(old, 2), far_pack(pa));
    api.st32(far_add(old, 6), far_pack(pb));
    st.spot_list = old;
    let data = f(0x52_1000);
    api.seed32(f(0x51_0000), far_pack(data));
    api.st8(data, 2);
    api.seed16(far_add(data, 2), 0x61);
    api.seed16(far_add(data, 4), 0x62);
    api.seed16(f(0x51_0002), data.seg);
    FUN_10e8_08a7(&mut st, &mut api, 9);
    // Both ids detached with the FREE flag (0886), then the reloaded
    // list itself shallow-disposed (asm 0x08f6 call 06d3).
    assert_eq!(api.calls.iter().filter(|c| **c == "detach_10f0_6111").count(), 0); // nothing attached
    assert_eq!(api.calls.iter().filter(|c| **c == "free_1120_0833").count(), 1);
}

#[test]
fn shallow_dispose_06d3_memerr_fatal() {
    let mut api = Rec::default();
    FUN_10e8_06d3(&mut api, f(0x74_0000));
    assert_eq!(api.calls, vec!["free_1120_0833", "memerr_probe"]);
    // memerr → the second query feeds the reported word (asm 0x06fb).
    let mut api2 = Rec::default();
    api2.memerr = 3;
    FUN_10e8_06d3(&mut api2, f(0x74_0000));
    assert_eq!(api2.log.last().unwrap(), "fatal_1050_19ba 0x2ad1 0x2adf 3");
}


}
