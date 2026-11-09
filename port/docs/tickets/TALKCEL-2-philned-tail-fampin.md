# TALKCEL-2
- **Summary**: the philned body-4 tail fam-pin table — the delivery-stream pattern prices the post-LUT tail class (6935..7145 at ~+1.9) the TALKCEL round documented.
- **Reported by**: Generalist Engineer (TALKCEL round 104)
- **Assignee**: executor
- **Priority**: Normal

## Background
The talkcel lane landed (TALKCEL round 104: jjfood −1.34, philned −1.23, the
fox band −4.18, the mixed tail resolved, four byte-stable falsifiers). The
recomp's own fix for its op-clock divergence is TIME-KEYED GOLDEN DATA — the
delivery fam-band tables ("decoupled from the port's op-fire timing exactly
the way band-B did"). Phil's post-LUT tail (the caption windows end at 6675)
is exactly that class: the port's live `mouth_fam` (flips 3→1 at 6495), its
op-12 latch promotions and its absent speak window diverge from the recomp's
golden clocks, so the record-fam arm (silent leg, armed from 5145) draws
fam-1 mirrored art where golden holds the fam-4 phone span (census 44U
@6350, golden 4401; pixel-verified at 7010: port 4402-class vs golden 4401).

## Scope
- Source the rows from the w52-span/w46 censuses (recomp
  `target/w52-span/FINDINGS.md` §0b/§3 + the w46-foxphil finale census;
  `git show 3d326120:recomp/target/...`): Phil's golden `(fam, frame)` art
  timeline for body 4, ticks ≥6345 through capture end, including the
  terminal-row release law (byte-safety proof per w50-bandb SPEC §2).
- Land as a second `DeliveryFamStream` in `PHILNED_DELIVERY`
  (`port/crates/hwh-logic/src/talkcel.rs`) — zero engine moves; both
  consumers (body art tier + mouth-strip fam override) pick it up as-is.
- The pin's span 6345..6435 rides mouth_fam=4 in BOTH engines (the port
  flips at 6435 — verify tick-exact); rows the port already matches ride
  byte-today restater rows per the band-B/W55 pattern.
- Re-run the round-104 chain (renders gd-*-philned only + the four
  falsifiers' byte-diffs) and write head9 tables.
- Optional (same class, separate verdict): jjfood's 1101..1131 W55-lead
  worsers (≤+0.56) — only if the census data expresses them.

## Acceptance criteria
- [ ] philned 6935..7145 rows move toward the pin's 4.06 or the class is
      honestly gated-closed with a verdict comment
- [ ] philned net improves or holds vs head8 (5.5606); jjfood untouched
- [ ] the four falsifiers byte-stable (0 differing frames)
- [ ] Gates green: `cargo test --workspace --release` (1032+/0/29),
      `cargo clippy --workspace --all-targets --release` (0),
      `hwh-play demo.hhi --first-shot-check` (PASS)

## Inputs
- `port/docs/readouts/TALKCEL.md` (the round-104 readout — the worsers
  section names the class and the pixel evidence)
- `golden/baselines/philned.perframe.head8.{txt,json}`
- `port/crates/hwh-logic/src/talkcel.rs` (`PHILNED_DELIVERY` + the
  terminal-row law in the JJFOOD body-8 stream's cite)
- recomp at 3d326120: `recomp/target/w52-span/FINDINGS.md`,
  `recomp/crates/hwh-host/src/talkcel/delivery_data.rs`

## Output contract
- Readout: `port/docs/readouts/TALKCEL-2.md`
- Next ticket: `port/docs/tickets/TALKCEL-3-next.md` (or "none — the lane
  is fully priced" verdict inside the readout)
