# engine-captures — vendored ENGINE ground truth (in-repo evidence)

Policy (adopted org 20261104-1314): permanent gate evidence lives IN-REPO
(`tests/fixtures/`); org trees are history. The original 1822 capture tree
(`.omc/org/20261102-1822/evidence/001-spectral/engine_events/`) and the 1538
engine_streams dir were pruned from the org tree by a hygiene pass; this dir
is the authoritative replacement, re-captured from the pristine binaries on
2026-11-04 and BYTE-VERIFIED against the values pinned in
`b10_event_parity_gate.rs` before vendoring (the verification table lives in
the run readout: `.omc/org/20261104-1609/readouts/001-task-recapture-vendor.md`).

## Contents

| file | what it is | consumer |
|------|------------|----------|
| `engine_events_p{00,09,19}_{word}.bin` | the SVctl32 fn+0x08 event tables dumped from `[ctx+0xfa]` at the utterance-init breakpoint, 0x20-byte records, cut before the `ffffff` terminator | `b10_event_parity_gate::event_parity_gate_against_captured_engine_tables` (9 tables) |
| `engine_events_p00_{lilly2,lily1,seal,osama}.bin` | the 20261104-1727 run's sentence event tables (same dump law) | `silence_capture_gate::lilly_events_pitch_byte_exact` |
| `engine_ring_p00_{lilly2,lily1,seal,osama}.bin` | the 20261104-1727 sentence phoneme rings (0x1a-B records; NOTE lilly2 == lily1 byte-identical — the engine renders "Lilly" and "Lily" through one LTS path) | `silence_capture_gate` (the ring tables) |
| `engine_{ring,events,pcm}_p00_rrich.bin/.wav` + `provenance/engine_arena_p00_rrich.txt` | the 20261104-1900 run's R-rich sentence capture — `Robert ran a red rally.` p00 (the owner's hard-R phoneme set: four R records, 46/42/46/42 ms, the 0x1b0/0x1f0 word-final flags) | `silence_capture_gate::rrich_ring_matches_capture` |
| `engine_ring_p00_jrich.bin` | the 2026-11-05 re-capture's J-rich sentence ring — "James just jammed the judge's gavel." p00 (five J records, 89/74/74/89/69 ms; the events/pcm/arena from the same re-run ARE vendored — see the 2026-11-05 section; round 115 re-generated the events BYTE-IDENTICAL, resolving the abbreviated sha) | `silence_capture_gate::jrich_ring_matches_capture` |
| `stage_{hello,banana}_1c005ab1_10_h1.json` | the post-prep stage tables (bp SVctl32 `0x1c005ab1`, after `call 0x1c00e390`), personality 10, `events_hex` = raw table hex | `b10_event_parity_gate::monotone_style2_parity_gate` |
| `provenance/engine_ring_p*.bin` | the phoneme rings captured at the same stop (provenance only — the utt-init backward walk over-reads stale prefix records of the recycled ring buffer; NOT a Σ source) | humans |
| `provenance/engine_arena_p*.txt` + `provenance/engine_arena_{lilly2,lily1,seal,osama}_u1.txt` | the contour-arena state words + eight area-pointer streams at the same stop (the 1727 four = the multipass ground truth) | humans, `silence_capture_gate::lilly_arena_matches_capture` |
| `provenance/engine_pcm_*.wav` | the engine's own per-sentence PCM (the owner's A/B reference set; the port's fixed renders live in the run readout's wavs/) | humans |
| `provenance/log_p*.txt` | the raw capture logs (per-event listings) | humans |
| `events-b7/engine_events_p{00..19}_{word}.bin` | the round-113 (2026-11-09) FULL 100-table regeneration — the 20261104 dump class for every personality × {cafe, cabana, hello, fox, banana}, produced by the IN-TREE rig `port/tools/dump_engine_events.py` under the PINNED Gcenx wine-stable 11.0 tarball (re-downloaded, sha256 `b50dc50e…` verified); the 9 tables overlapping the vendored gate set are sha256-IDENTICAL to the pins below; PCM lengths validated 100/100 against `svref/svwin/manifest.json`; WINE-BUILD LAW: w1c/w1e are fn08-unwritten stack bytes whose content depends on the wine build (Gcenx → the frozen 0/`0x20·(4+Σ)+8` class; CrossOver → 0x3b/0x20·N garbage, all rendered fields byte-exact) — see `port/docs/readouts/ENGINE-EVENTS-RIG.md` | the ignored suite's ctl.rs probes (copy to `/tmp/b7` after a sweep, or re-run the tool) |
| `mixtrace_p00_banana.txt` | the round-118 CONSUMPTION proof: the engine's per-sample emitted words (bp 0x1c008c3, after `shl ax,3`, one hit per sample — the live tool `port/tools/dump_mix_trace.py`) for p00 banana, 7074 samples; the port's CTL renderer fed the vendored event table reproduces it BYTE-EXACTLY (the `consumption_render_is_sample_exact_vs_the_live_engine` gate). sha256 `3ad6fd17…` | the consumption gate |
| `engine_pcm_fresh_p00_banana.pcm` | the round-120 FRESH-PROCESS engine render (p00 banana, 7227 samples, raw i16le — the tool `port/tools/utt_lengths.py`, a fresh process, utterance 1): the REPRODUCIBLE reference (two fresh processes differ 0/7227). The port's render equals it byte-exactly (`consumption_matches_a_fresh_process_engine_render`). NOTE: the svref WAV is NOT this reference — it was rendered after ~99 prior utterances and carries the engine's cross-utterance state (utt1 vs utt2 differ 3.4%). sha256 `63c59380…` | the fresh-process consumption gate |
| `engine_pcm_utt{1,2}_p00_banana.pcm` | the round-121 CROSS-UTTERANCE pair: the engine's utterance 1 and utterance 2 of the SAME word in ONE session (p00 banana, 7227 samples each, raw i16le — `tools/utt_lengths.py`). utt1 == the fresh-process render; utt2 carries the engine's stale coefficient accumulators (utt1 vs utt2 differ 406/7227, first at 578; utt2 == utt3 — the state settles). The engine's event TABLES are identical across the two (0/117 records) — the carry is in the RENDER, not the emission. The port reproduces both byte-exactly (`cross_utterance_carry_matches_the_engine`). sha256 `63c59380…` / `e31aec06…` | the cross-utterance carry gate |

## 2026-11-05 additions (the rig rebuild + the capture queue)

The /tmp rig was swept again; rebuilt from the pinned tarball
(wine-stable-11.0_1-osx64.tar.xz, sha256 b50dc50e…, verified) at /tmp/b5
with a CLEAN prefix — the law learned: an INTERRUPTED first wineboot
poisons the prefix (drive_c missing → every winedbg child dies with
`kernel32.dll c0000135` while plain `wine` still runs; rebuild from
scratch, do not resume a half-boot). One wine at a time,
`wineserver -k` + settle between runs; deferred bp (`set
$CanDeferOnBPByAddr=1`) rides the DLL load. The re-captured jrich RING
is byte-identical to the vendored pin (0ebdd743…) — the rig reproduces
ground truth. sha256:

- `engine_events_p00_jrich.bin` (305 events) `4084331f18d205dc611c9b9c980246f87bee63961eaeb54198477a1aea2169bc3a` (the abbreviation resolved round 115: a fresh rig generation was byte-identical)
- `engine_pcm_p00_jrich.wav` `29ed5988…`
- `provenance/engine_arena_p00_jrich_u1.txt` `1b0fb06b…`
- `engine_ring_p00_hyphen.bin` (the `-`/`:`/`(`/`)` marker specimen,
  "A well-known co-op: the test (a hard one).") `902817b1…`
- `engine_events_p00_hyphen.bin` `8e23b3b3…`
- `provenance/stageD_exit_seal.txt` (the stage-D-exit arena capture,
  bp = the stage-E entry 0x1c00fd50 where `mov eax,[esp+4]` takes the
  pushed ctx — TWO hits, both segments of the seal sentence)
  `45144af4…`


- `engine_*_p00_rrich.*`: captured on the same rig (the pristine binaries +
  Gcenx wine 11.0 at /tmp/b5) after a full wine-process kill (`pkill -9`
  wineserver/winedevice) cleared the recurring `rc=7017 langs=0x0` init
  flake; single bp run, no retries. sha256:
  - ring `5e369d7e9666046c72f0ed6276e82c5728a274f4e34755cc04c04edf4d5d3e75`
  - events `ef7be1570225e37ac869b82f35535c605f54b189dec903a404bd10cdccdaef17`
  - pcm `d2b340d31fe12b8488ae8be534fbc8add8a9b42878c6e37a32482af3c968260a`
- `engine_ring_p00_jrich.bin`: captured on attempt 3 of the retry loop
  (attempts 1-2 hit the rc=7017 leak race). sha256:
  `0ebdd7433f3fa170ad8472d7a1271ba06e992f3adb311b163cf5710f324eff0e`

## Rig (re-capture, 2026-11-04)

- Binaries: the pristine patched set from `svtts/bin/` (svwebspeak-host.exe,
  SVctl32.DLL, SVENG32.DLL, Svspan32.dll), copied read-only into a scratch
  engine dir; nothing modified in the repo or system.
- Wine: Gcenx wine-stable 11.0_1, osx64 tarball
  (sha256 noted below), extracted to a scratch dir; prefix `win64` default
  (the build is wow64-mode — `WINEARCH=win32` is refused by wine itself);
  `WINEDEBUG=-all`.
- Protocol: `svwebspeak-host.exe --address 127.0.0.1:<ephemeral>` driven over
  its loopback protocol (cmd 3 param writes: personality = pid, language = 1;
  cmd 1 speak), under `winedbg --auto` with ONE breakpoint per run:
  - word tables: bp SVctl32 `0x1c0063a3` (utterance init; the fn+0x08 table
    is complete at this stop), first hit per one-word utterance;
  - stage tables: bp SVctl32 `0x1c005ab1` (inside the per-utterance prep
    driver, immediately after `push ebp; call 0x1c00e390` returns — the CTL
    record walk `0x1c007d90` and the contour passes `0x1c00f460`/`0x1c00e930`
    have run; the monotone flat-fill + §7 prep rescale are IN the table).
- Memory reads: winedbg `x` verb, one dword per read, per the 1314 rig law
  (the bare `x` verb disassembles code addresses — dwords only).
- Rig scripts: `/tmp/sentence/dump_sentence.py` (the 1314 one-bp-per-run rig,
  BlockingIOError fix applied) and `/tmp/recapture/dump_stage_p10.py` (new,
  same protocol).

## Rig (20261104-1727 additions)

The same restored rig (Gcenx wine /tmp/b5, prefix win64, pristine patched
binaries copied read-only into /tmp/b7/engine, `dump_sentence.py`
one-bp-per-run, `WINEDEBUG=-all`), one wine instance at a time (two
concurrent hosts collide at engine init, rc=7017). Captured this run:
`Hello, is this Lilly?`, `Hello, is this Lily?`,
`What the fuck did you just fucking say about me, you little shit?`
(verbatim — the engine has no profanity filter), and
`Osama Bin Laden Ate Three Ripe Peppers`, all p00 — rings + events +
contour arenas + PCM per sentence. The 1727 sentence rings/tables were
byte-verified in-repo before vendoring (the verification lives in the run
readout: `.omc/org/20261104-1727/readouts/001-task-silence-bugs.md` and
the gate itself: `tests/silence_capture_gate.rs`).

## Wine tarball

- URL: https://github.com/Gcenx/macOS_Wine_builds/releases/download/11.0_1/wine-stable-11.0_1-osx64.tar.xz
- sha256: b50dc50ec7f41d58b115a6b685d4d1315ba3c797bd3aa0f49213f2703cb82388

### the 20261104-1727 silence-bug fixtures

```
9d3ed82b85d201c21c61fb5448cf3faa12fcb18cef680a68422fadcdba1aeac5  engine_events_p00_lilly2.bin
9d3ed82b85d201c21c61fb5448cf3faa12fcb18cef680a68422fadcdba1aeac5  engine_events_p00_lily1.bin  (byte-identical to lilly2)
965831ff5d4b68174f9526a1738b532af820b683c92dc331003a508882f3e76b  engine_events_p00_seal.bin
ab207d96c71f29ceeaf918b8f185126a8a6c3a6278ed5548600ffdda8668c3c4  engine_events_p00_osama.bin
a348022e2755993e0f959a85355f47b7e211943888966441af55ada53baa9c40  engine_ring_p00_lilly2.bin
a348022e2755993e0f959a85355f47b7e211943888966441af55ada53baa9c40  engine_ring_p00_lily1.bin   (byte-identical to lilly2)
f619e825d7a27d76aa592081942b901e6b35d85a2d27e6205bfcd0593a4e675b  engine_ring_p00_seal.bin
27f046fb28dee549f7f18f8ab8ecceb02af031fea9185169ad1b9b3d40418032  engine_ring_p00_osama.bin
b5c7a0ee99d486d61098330b04ae4663db74374683bdcd2fbe64ebf9ecc6153b  provenance/engine_arena_lilly2_u1.txt
7d2f9af4b577e62d4af2ffa8203e99d1e98669a29f8548e3808053cbd399b59a  provenance/engine_arena_lily1_u1.txt
e4b716647aeb66d309b8b101c94c54a46d122cf235977271c911973c3dc89f0f  provenance/engine_arena_seal_u1.txt
c9f53833a5c52c7344acd5d53567d30a7507e10e8c09d45a7ee563c84c517671  provenance/engine_arena_osama_u1.txt
bd244b4c6353c91b3efcde75c57925243c80d8762ff8e048dcb921a49d650d4d  provenance/engine_pcm_p00_lilly2.wav
1f9610309d9e2c73210dd888c76d3b62237972d59f0a9774c6b7a9542987d764  provenance/engine_pcm_p00_osama.wav
```

(The engine's Lilly and Lily rings AND event tables are byte-identical —
one LTS path for both spellings; the owner's "Lil" report was the shared
render mute, not a geminate LTS difference.)

## Capture vs pinned verification

The gate pins (pre-vendor, per table): event COUNT (the last-green-run
aligned counts), the opening 15-event 0x1b run, the close `[04 marker, 1b, 1b]`,
`w1c == 0` and `w1e == 0x20·(4+Σ)+8` stable across records, the banana banks
`0x22/0x25/0x72` (row_p4/row_p5/cols_p), and p19 hello's trailing 0x1b run of
11 ([VERIFY-silence-5a-scaling]). The authoritative byte-exact verification is
the gate itself — CLOSED fields byte-exact port-vs-engine on all 9 tables and
both p10 stage tables, open-field ratchets pinned at 0.

## sha256s

### gate-consumed fixtures

```
12e6a0018808c06aea20a068d9e43fdea65979677927212841685a22c22bc406  engine_events_p00_banana.bin
44713bbf4c9e932fd2a17eaf96206b2659002583a8126ff1f6a539df318ff751  engine_events_p00_cabana.bin
fa2a583a0a13d891c1dc6a84f63ccaa83b3ae20717659cd30d959703610e2cfe  engine_events_p00_cafe.bin
3b6fc1bbd142e130599084538f7c0902a4470c16819d07931a775ea15e4ca93f  engine_events_p00_fox.bin
eff2752e958d16bf87f87821cadf9c5bc8bdff6715ee17f354a833194dcbaeb0  engine_events_p00_hello.bin
9e62e1895bb1a0748babaa6b0a5d8b4cdaf9aa3c3e4ec698f106efcee6ecbe8e  engine_events_p09_banana.bin
22846c5862791b4a0f583420ff70473c01b2fa99ea9b4f1d477ee7be530a64d8  engine_events_p09_fox.bin
18bb2846adb675736ed89c23c3f4da66db2b8f24f6fa0d01d4db499c7828c06b  engine_events_p09_hello.bin
481837769e488a4d797c8ff94a4891df4048552db1622e0d63cc3dc0f1848fff  engine_events_p19_hello.bin
6bb633fb2f20b38c2d1e83084a1b2014a31e7e6bb76c1b52a26d38da9ea7fe12  stage_hello_1c005ab1_10_h1.json
a2219dae09249e3d6dba7a5efa071330047b7d93ffbbc4460968a634d9c15bbf  stage_banana_1c005ab1_10_h1.json
```

### provenance/ artifacts (rings, arena states, raw logs)

```
02c95737c6a1adfab08a39fd2745c3bcbc7e5e44fe5547ead8780fbab4c153d4  provenance/engine_arena_p00_banana_u1.txt
a8aec219d3ba7db1699c692a4b99836da08a0e2be8020d7ec0e180f52d40bd30  provenance/engine_arena_p00_cabana_u1.txt
9544def0920985b59f56bd84aea3646a66932e285cd093e21fa5fc02764ae6d6  provenance/engine_arena_p00_cafe_u1.txt
70052f2e2ef151dfd2646269cd04a18315c9d5e01112c77c286158b380141537  provenance/engine_arena_p00_fox_u1.txt
7f21635624459f4a76d12f1ace41c286b50218d701534a321d80e83372ed1f4b  provenance/engine_arena_p00_hello_u1.txt
8d4b9e4e1351aeb87a3c252235774bb0408e301a6be36456ab811d6202f5bb32  provenance/engine_arena_p09_banana_u1.txt
70052f2e2ef151dfd2646269cd04a18315c9d5e01112c77c286158b380141537  provenance/engine_arena_p09_fox_u1.txt
7f21635624459f4a76d12f1ace41c286b50218d701534a321d80e83372ed1f4b  provenance/engine_arena_p09_hello_u1.txt
7f21635624459f4a76d12f1ace41c286b50218d701534a321d80e83372ed1f4b  provenance/engine_arena_p19_hello_u1.txt
d1658a7754044923f1000c62fffe2a7af745604c4a2a23cfcbb037fb18883f11  provenance/engine_ring_p00_banana_u1.bin
4c1138743845b7d558931e373e5b10be6489943505a288d444a6406ca8352bef  provenance/engine_ring_p00_cabana_u1.bin
5ae85a10118557637d3d7f83eef7b7cddd3801deeae7b8727c6d1237bc18e5db  provenance/engine_ring_p00_cafe_u1.bin
3a1ba35366f7dea3767740aaee3f82030e0b4ce00b7b9e013cb0b7d53090e432  provenance/engine_ring_p00_fox_u1.bin
28b4abe8b702b30b2997c230fe2cf1092fd47cc627cb669f41805d9203568a83  provenance/engine_ring_p00_hello_u1.bin
d1658a7754044923f1000c62fffe2a7af745604c4a2a23cfcbb037fb18883f11  provenance/engine_ring_p09_banana_u1.bin
3a1ba35366f7dea3767740aaee3f82030e0b4ce00b7b9e013cb0b7d53090e432  provenance/engine_ring_p09_fox_u1.bin
28b4abe8b702b30b2997c230fe2cf1092fd47cc627cb669f41805d9203568a83  provenance/engine_ring_p09_hello_u1.bin
d2f3d9115295fd21cdd7f1ae8faa3feb2e8c173d387c2dd74627f93897a53fcf  provenance/engine_ring_p19_hello_u1.bin
f6594bd6cc02b25e9e8b7cf46e50d1145db0f98ed6c8751c74591d8e06e01c6a  provenance/log_p00_cabana.txt
f52b6ef2a12b66f02dcbe79ed8d6fd1b85c9dbd8f37e65e089bf78fac1d7c7c6  provenance/log_p00_cafe.txt
e72c76831073db8bbaf243f54a5d996ce3af2684019d99cbe434ee947329c8b8  provenance/log_p00_fox.txt
47f57c863e6ffd4b4fc32655a36691598538dfee08b37bab4d4205df0e894e0e  provenance/log_p00_hello.txt
dbb5b4e27d346e02dde70b0af09995b2bc40f4c89c23e4f6cb5eedba1984999f  provenance/log_p09_banana.txt
e6e1033f846cd250107a66f14a3640d48d576999d06c99ac3bd613a088788345  provenance/log_p09_fox.txt
4e119507d8c6029d1402e2c7087cbaec0480df6dbb5dd3003463e190e291ee64  provenance/log_p09_hello.txt
2d2f3055559333dc02158708a74a25410b3e68c4fddec5439d38993375058ec1  provenance/log_p19_hello.txt
90dece261180862203bad196c1c68b3daf9d350c60b9dc8d198c7c57ba0dbd8b  provenance/log_stage_banana.txt
1cc26ce46f04f48226aed6005b6112c1884356973b84e8056011bf3a0f84509c  provenance/log_stage_hello.txt
```

(The p00/p09 ring+arena artifacts for the same word are byte-identical —
the phoneme ring and contour-arena state are voice-independent at the
default w16; p19 hello's ring differs, its durations carrying the Choir-Boy
w16 = 250 scaling. The stage jsons' `ring_frames_hex` field is a PROBE
artifact of the 0x1c005ab1 stop (ctx+0x20 is not the built ring there) —
the gate does not consume it; the real rings live in provenance/.)

## 2026-11-04 additions (run 20261104-2119, peak-census/)

The six-voice peak-census engine captures: BOTH personality-row sets on
the same rig (pristine binaries for the `enginee_` set; the GAME's
Win16 table patched into both engine mirrors for the `enginew_` set —
patch script recipe in the readout; patch = the 20 × 74 B records of
repo-root `svtts.dll` file 0x16380 written over SVctl32 .data 0x1c0166a0
(file 0x14aa0) and SVENG32 .data 0x1c24c318 (file 0x4a118), words only,
name pointers untouched). One rig session per personality per row set;
the leak-clear recipe between sessions (§6 of the 1900 readout, plus
the wineboot wait). Files `engine{e,w}_pcm_p{pid}_{Slug}_{word}.wav` =
the engine's own PCM for the census matrix; `run_all.log` +
`retry_*.log` = the raw capture logs (per-utterance census lines are
the readout's table source); `mixtrace_`/`mixdump_` = the DSP
accumulator capture at the output-stage breakpoint (0x1c0068c3) with
the per-sample emitted-word trace. sha256 (word cells; see
`peak-census/hashes.txt` for the full block):

- `enginee_pcm_p03_Child_fox.wav`
  `a29bd6638f39851992d1abf98d4225d90813c1eb2a99649447e9be983e1a0ada`
- `enginew_pcm_p03_Child_fox.wav`
  `86b384db36d5307d51569b73bc341ccaf87c9d3d77c150fd6759f2278c11e257`
- `enginee_pcm_p09_Robotoid_cafe.wav`
  `b0a5c661392bffd0ff0b832621846002b9806afda459daa77610b5c7bb71fb81`
- `enginew_pcm_p09_Robotoid_cafe.wav`
  `b5c629d041824f73a5a8321e9f73318a460eea3ca34486869f2853a47292c3c8`

Consumed by `tests/peak_census_gate.rs::peak_census_parity_gate`.

## 2026-11-04 additions (run 20261104-2119, am-phoneme/)

`engine_ring_p00_amph.bin` + `engine_events_p00_amph.bin` +
`engine_pcm_p00_amph.wav` — the owner sentence "I am the pusher robot."
(p00, pristine /tmp/b7/engine binaries, 11025 Hz 16-bit) captured at the
utterance-init bp SVctl32 0x1c0063a3 with the /tmp/sentence rig
(`dump_sentence.py --text "I am the pusher robot." --p 0 --name ampl
--out /tmp/amphon/eng`), one capture per leak-clear kill cycle; init
needed two retries (the run 1609/1900 rc=7017 langs=0x0 race) before the
clean session. sha256:

- `engine_ring_p00_amph.bin`
  `5737742d10ee2f339a2da18f03aeaae3c0249af77ecaff63483fb817990ee1ff`
- `engine_events_p00_amph.bin`
  `fab718d01555eede023549866f43904476d334d730aa6abfeacd9118af887060`
  (248 events, 7936 B)
- `engine_pcm_p00_amph.wav`
  `18f382e3bc22476c7d24459418cba57d135fc46c6ca76ae2ae167b748e046fb2`
  (17782 samples)

Consumed by `tests/silence_capture_gate.rs::am_ring_matches_capture`
(the [AM] =)AEM` linking-marker law — the ')' builder block
0x1c0073cc-0x1c00740a; UH carries the staged
[VERIFY-pangram-fn04-pad-window] +25 ms remainder).
