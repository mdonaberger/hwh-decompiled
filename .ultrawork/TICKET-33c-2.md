# TICKET-33c-2 — Wire the instrument-derived art rule into player.rs (Rust)

- **Role:** worker (implementation)
- **Depends on:** TICKET-33c-1 (/tmp/s38_art_timeline.json verdicts)
- **Blocks:** validator → code-reviewer → director (→ 33c-3 re-freeze if ≤36.17)

## MUST DO

1. Read /tmp/s38_art_timeline.json verdicts (a)–(d) from TICKET-33c-1.
2. In `recomp/crates/hwh-host/src/player.rs` replace the probe knobs
   (HWH_ACT_FR, HWH_ACT_SHOTPOSE) with the derived rule:
   - pose family from actor state (shot record + op-1; already stored);
   - frame selection (mirror 5x vs 0x) per verdict (b) — if the rule is
     speech/para-gated, gate on the same state the player already tracks
     (verify the exact field: Caption/speak state in player.rs — read it,
     do not invent APIs);
   - overlay compositing per verdict (d) if confirmed (composite = draw
     base then overlay at the same top-left, alpha-masked like blit_masked).
   - If verdict (a) flips V to (62,24), update the None-branch constant and
     its comment; otherwise leave placement untouched.
3. Every rule change carries a comment citing the instrument JSON + the RE
   artifact (FUN_10f0_1ca9 loader, id grammar {roster}{pose}{frame},
   frames 51-99 pre-mirrored).
4. Update the render-loop comment block (slice 33a notes) to the final model.

## MUST NOT

- Touch golden/baselines meta, goldendiff, baseline.sh, placement constants
  (unless verdict (a) says V=(62,24)), the parsers, or anything outside
  player.rs without explicit justification in the report.
- Keep any probe env knobs in the landed code path.
- Bash heredocs; agents never commit (Mitch sweeps).

## Acceptance

```bash
cd recomp && cargo test --release     # expect 79/0 (adding tests for the rule is welcome)
# then the frozen render + goldendiff from .ultrawork/PLAN.md
```
Target mean MAE ≤ 36.17. If the instrument shows the rule cannot reach it
yet, land the best honest state and report the exact gap + reason — never
fake a number. Paste observed command output as Evidence.
