# H-07 — Inventory, classify, and retire research environment switches

**Depends on:** H-01

## Why

Behavior-changing environment flags currently select forced messages, synthetic input, composite guesses, capture seams, and animation mutation. Without a single inventory, a diagnostic run can be mistaken for a valid port run.

## Background the implementer needs

Known flags include `RECOMP_TICK_FIX`, `RECOMP_BAND_COMPOSITE`, `RECOMP_KICK_PUMP`, `RECOMP_SEND_CREATE` in `run.sh`; `RECOMP_ANIM_SKIP` at `recomp/app/main_arm64.c:102`; `RECOMP_DC4_COMPOSITE` at `recomp/app/main_arm64.c:145`; `RECOMP_SKIP_LOGO` at `recomp/hal/kernel16_mac.c:967` and `recomp/shims/kernel16.c:36`; and `RECOMP_SYNTH_CLICK`, `RECOMP_KICK_PUMP`, `RECOMP_UNMAIN_GO`, and `RECOMP_SEND_CREATE` in `recomp/hal/user16_mac.c`. Capture/diagnostic flags include `RECOMP_TOOLBAR`, `RECOMP_FB_CENSUS`, `RECOMP_DUMP_IDX`, `RECOMP_CAPTURE`, `RECOMP_CAPTURE_T0_MS`, `RECOMP_CAPTURE_FROM_BOOT`, `RECOMP_CMDLINE`, `RECOMP_SPLASH`, and `HWH_HEADLESS`. Audio diagnostics include `RECOMP_AUDIO`, `RECOMP_LOG_WAVE`, `RECOMP_LOG_SCREEN`, and `RECOMP_LOG_GATE` (`PLAN.md:10900-11082`).

## Do

Create a table with each variable's definition sites, read sites, default, type parsing, affected subsystem, research origin, runtime effect, and retirement ticket. Classify flags as supported product configuration, read-only diagnostics, deterministic measurement controls, or behavior-changing research deviations. Make behavior-changing defaults explicit and ensure certification rejects them. Do not delete a switch before its replacement ticket lands; removal is performed by the owning runtime, graphics, speech, or feature ticket. Preserve useful logging after forced behavior is removed.

## Done when

Every `RECOMP_*`, `HWH_*`, and related behavior selector in the active build is inventoried exactly once; default and certified environments are unambiguous; each forced path links to its root-cause replacement; and no undocumented switch can alter gameplay, rendering, timing, or speech.

## Verify

Statically compare the table with all active source and script reads. Later, run a default-environment audit and a certification-launch rejection check after `M-08` exists. Do not treat a flag's absence from `run.sh` as proof that its compiled default is neutral.

## Risks / unknowns

Some flags combine diagnostics with mutation. Split those concerns in the owning ticket rather than preserving a hidden composite mode. The inventory is not permission to keep deviations indefinitely.
