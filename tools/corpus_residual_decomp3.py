#!/usr/bin/env python3
"""corpus RESIDUAL DECOMPOSITION v3 (Resid3, 2026-10-13): post-cast-law
re-decomposition. Third run of the ResidDecomp METHOD (v1 -> v2 -> v3), now
against the CURRENT on-disk renders after the v100 cast law landed (Char
castId column IS the art body; philned renders Artie/Sid/Larry customs,
jjfood its customs). The clamp-extension sibling (ClampExt) had NOT landed at
run time, so the pointers are the current castlaw dirs; if a fuller jjfood
render appears, only the PLAYS pointers + stamped values need re-pointing.

  renders:   philned: scene8/philned-castlaw/frames (v100 cast law);
             jjfood: scene8/jjfood-clamp6501/frames (cast law + the clamp
             lane's idle-tail extension to the full capture span; the 374
             story rows are byte-identical to the castlaw render)
  perframe:  scene8/{philned}-castlaw.perframe.txt (7.2104 @506);
             scene8/jjfood-clamp6501.perframe.txt (11.0182 @435, skipped 0;
             was 11.0119 @374 with 61 skipped pre-extension)

Pre-cast "before" perframe (kept on disk):
  jjfood  scene8/jjfood-post.perframe.txt   12.9762 @374
  philned scene8/philned-post.perframe.txt   9.2181 @506
  (philned's direct pre-cast state was the actlaw run at 9.0991 -- V100Cast
   A/B 9.0991 -> 7.2104 -- but philned-actlaw.perframe.txt was not kept; the
   delta below vs -post is therefore a conservative lower bound.)

Sections per play:
  0. window-rect verification
  1. CHAIN GATE: pinned perframe rows vs the castlaw frozen values; delta
     0.0000 required on every pinned row (this establishes the replica)
  2. span census (VM self-MAE timeline, static runs, ink runs, preplay rows)
  3. static floor (T1 capture self-noise / observed static / systematic)
  3b. metric-space region split (125x250 small grid, ALL rows + static rows)
  4. CAST-LAW DELTA: per-tick before(humans) -> after(customs) joining the
     two perframe files, split by span class (static = cast positions on
     stage, dynamic, preplay)
  5. REGION SPLIT at 640x455 display space (representative ticks, v2 method)
  6. LEVERS measured for close-out:
     a. actor cel realization at law positions: |R-G| clusters in the port,
        per-box NCC + MAE + RGB palette offsets (our cel vs VM cel), masked
        shift sweep (art vs position); twin check when >=2 boxes (the
        philned Phil x2 twins: VM green croc vs tan crested croc -- does OUR
        second box carry the second palette?)
     b. port tone per backdrop: per static span R/G/B offsets render-VM in
        the port + closable MAE if the per-span luma offset were applied
     c. captions: per ink-ON run, G/R ink px + bboxes + offsets
     d. act-1 tail approximation cost: replay match (VM-VM) + counterfactual
        exact-replay MAE |R(t')-G(t)| -> replay drift + content gap + cost
     e. jjfood skipped span (61 pairs beyond the clamp): VM content
        characterization + counterfactual MAE + extended-mean impact (the
        extend-the-clamp decision is the clamp lane's; this is its input)
  7. per-lever ranking in perframe-mean units + floor statement + landing
     order recommendation for the next wave
  8. artifacts: side/heat PNGs + {play}_resid3.json + RESID3_SUMMARY.txt
     installed into the session analysis dirs (v3 names; v1/v2 untouched)

Read-only inputs: capture dirs + scene8 renders/perframes. Scratch:
recomp/target/corpus-resid3/<play>/ (parallel-safe per play). No Rust,
baselines, LUTs, or other docs touched.
"""

import json
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import corpus_residual_decomp as crd  # method helpers (chain/regions/levers)
import corpus_residual_decomp2 as crd2  # repointed pointers + STAT_THR
import demo_floor_analysis as dfa

REPO = crd.REPO
CAP = crd.CAP
S8 = os.path.join(REPO, "recomp/target/scene8")
TMP = os.path.join(REPO, "recomp/target/corpus-resid3")
os.makedirs(TMP, exist_ok=True)

PLAYS = {
    "jjfood": dict(
        vm=os.path.join(CAP, "jjfood"),
        recomp=os.path.join(S8, "jjfood-clamp6501/frames"),
        perframe=os.path.join(S8, "jjfood-clamp6501.perframe.txt"),
        art=os.path.join(CAP, "jjfood/analysis"),
        max_name=6501,
        stamped=11.0182,
        pre=os.path.join(S8, "jjfood-post.perframe.txt"),
        pre_stamped=12.9762,
        pre_note="v2-record render (V100Scene post; jjfood's actlaw run was "
                 "byte-identical, so -post IS the pre-cast state); 374 "
                 "story rows are byte-identical in the 435-pair extended "
                 "render (ClampExt)",
        ext_from=5596,
    ),
    "philned": dict(
        vm=os.path.join(CAP, "philned"),
        recomp=os.path.join(S8, "philned-castlaw/frames"),
        perframe=os.path.join(S8, "philned-castlaw.perframe.txt"),
        art=os.path.join(CAP, "philned/analysis"),
        max_name=9182,
        stamped=7.2104,
        pre=os.path.join(S8, "philned-post.perframe.txt"),
        pre_stamped=9.2181,
        pre_note="v2-record render; the direct pre-cast state was the actlaw "
                 "run (9.0991, V100Cast A/B 9.0991->7.2104) but its perframe "
                 "was not kept, so this delta is a conservative lower bound",
    ),
}

PLAY_NAME = sys.argv[1] if len(sys.argv) > 1 else "jjfood"
crd.TMP = os.path.join(TMP, PLAY_NAME)  # per-play scratch (parallel-safe)
os.makedirs(crd.TMP, exist_ok=True)
dfa.TMP = crd.TMP
dfa.CROP = (316, 84, 957, 539)

STAT_THR = crd2.STAT_THR
GATE_TOL = 5e-4  # v3 replica bar: printed delta must read 0.0000
SH, SW = 125, 250
SAREA = SH * SW
PORT_SMALL = (28, 50, 222, 118)   # small-space port (v2 srects)
CAP_SMALL = (28, 0, 222, 50)      # small-space caption band (v2 srects)
LUMA_W = (0.299, 0.587, 0.114)


def main():
    play = PLAYS[PLAY_NAME]
    os.makedirs(play["art"], exist_ok=True)
    report = {"play": PLAY_NAME, "renders": play["recomp"],
              "perframe": play["perframe"], "stamped_mean": play["stamped"],
              "pre_perframe": play["pre"], "pre_stamped_mean": play["pre_stamped"],
              "pre_note": play["pre_note"]}
    S = []

    def say(line=""):
        print(line)
        S.append(line)

    # ---- 0. window verification ---------------------------------------------
    say("== %s: 0. window-rect verification ==" % PLAY_NAME)
    manifest = crd.read_manifest(play)
    wv = crd.verify_window(play, manifest[0][0])
    say("  VM frame %dx%d | title stripes %s | crop_applies=%s"
        % (wv["vm_frame_size"][0], wv["vm_frame_size"][1],
           wv["title_stripe_rows"], wv["crop_applies"]))
    report["window"] = wv

    # ---- 1. CHAIN GATE --------------------------------------------------------
    say("\n== %s: 1. CHAIN GATE (castlaw perframe rows) ==" % PLAY_NAME)
    head, pf = crd.read_perframe(play["perframe"])
    say("  header: %s (stamped final %.4f)" % (head, play["stamped"]))
    usable = [(p, t) for p, t in manifest if t in pf and crd.candidates(t, play["max_name"])]
    usable.sort(key=lambda x: x[1])
    skipped = [(p, t) for p, t in manifest if t not in pf]
    say("  manifest rows %d | paired %d | skipped %d%s"
        % (len(manifest), len(usable), len(skipped),
           (" (ticks %d..%d, frames %s..%s)" %
            (min(t for _p, t in skipped), max(t for _p, t in skipped),
             os.path.basename(skipped[0][0]), os.path.basename(skipped[-1][0])))
           if skipped else ""))
    picks = [usable[i] for i in sorted({0, 1, len(usable) // 4, len(usable) // 2,
                                        (3 * len(usable)) // 4, len(usable) - 1})]
    gate_ok = True
    gate_rows = []
    for path, tick in picks:
        g = crd.golden250(path)
        ref_name, ref = pf[tick]
        v, n = crd.best_pair(play, g, tick)
        delta = abs(v - ref)
        ok = delta < GATE_TOL
        gate_ok = gate_ok and ok
        gate_rows.append({"tick": tick, "mine": round(v, 4), "frame": n,
                          "frozen": ref, "frozen_frame": ref_name,
                          "delta": round(delta, 6), "ok": ok})
        say("  tick %5d: mine %.4f @ %06d | perframe %.4f @ %s | delta %.4f %s"
            % (tick, v, n, ref, ref_name, delta, "OK" if ok else "MISMATCH"))
    say("  GATE %s (replica bar %.0e, printed delta must be 0.0000)"
        % ("PASSED" if gate_ok else "FAILED", GATE_TOL))
    report["gate"] = {"ok": gate_ok, "rows": gate_rows, "tol": GATE_TOL,
                      "skipped": {"n": len(skipped),
                                  "ticks": [t for _p, t in skipped]}}
    if not gate_ok:
        say("  CHAIN REPLICATION FAILED -- numbers would be void; aborting.")
        _install(play, report, S, say)
        sys.exit(1)

    # ---- 2. span census --------------------------------------------------------
    say("\n== %s: 2. span census (VM self-noise timeline) ==" % PLAY_NAME)
    crows = []
    for path, tick in usable:
        v = np.asarray(crd.golden250(path), dtype=np.int16).reshape(SH, SW)
        crows.append({"path": path, "tick": tick, "g": v,
                      "mu": float(v.mean()), "pf": pf[tick][1],
                      "pf_name": pf[tick][0], "rvec": None})
    crows.sort(key=lambda r: r["tick"])
    for i, r in enumerate(crows):
        r["self_mae"] = crd.mae_np(r["g"], crows[i - 1]["g"]) if (
            i and r["tick"] - crows[i - 1]["tick"] <= 30) else None
    vals = sorted(r["self_mae"] for r in crows if r["self_mae"] is not None)
    say("  VM self-MAE: n=%d quartiles %.3f/%.3f/%.3f"
        % (len(vals), vals[len(vals) // 4], vals[len(vals) // 2], vals[3 * len(vals) // 4]))
    static_runs = [r for r in crd.runs_of(crows, lambda r: r["self_mae"] is not None
                                          and r["self_mae"] <= STAT_THR)
                   if r[0] and (r[2] - r[1]) >= 30]
    say("  static runs (>=3 rows, self-MAE<=%.1f):" % STAT_THR)
    for on, a, b, rs in static_runs:
        say("    ticks %5d..%5d  n=%2d  mean mu=%.1f  perframe MAE mean %.2f"
            % (a, b, len(rs), sum(r["mu"] for r in rs) / len(rs),
               sum(r["pf"] for r in rs) / len(rs)))
    report["static_runs"] = [{"a": a, "b": b, "n": len(rs),
                              "pf_mean": round(sum(r["pf"] for r in rs) / len(rs), 2)}
                             for on, a, b, rs in static_runs]
    for r in crows:
        v = r["g"].reshape(SH, SW)
        r["ink"] = int((v[84:92, 8:242] > 140).sum())
    ink_runs = crd.runs_of(crows, lambda r: r["ink"] > 8)
    say("  ink ON runs: %s" % ["%d..%d" % (a, b) for on, a, b, _ in ink_runs if on][:40])
    static_sel = [(a, b, rs) for on, a, b, rs in static_runs if on and len(rs) >= 3]
    preplay = [r for r in crows if r["tick"] <= 100 and r["pf"] > 20.0]
    if preplay:
        say("  pre-play transient rows (VM pre-play stage vs render tick-0 stage): %s"
            % [(r["tick"], round(r["pf"], 2)) for r in preplay])
    report["preplay_rows"] = [{"tick": r["tick"], "mae": round(r["pf"], 2)} for r in preplay]
    preplay_ticks = {r["tick"] for r in preplay}

    # ---- 3. static floor ---------------------------------------------------------
    say("\n== %s: 3. static floor ==" % PLAY_NAME)
    t1_all, obs_all, sys_terms = [], [], []
    for a, b, rs in static_sel:
        for i in range(len(rs)):
            for j in range(i + 1, len(rs)):
                t1_all.append(crd.mae_np(rs[i]["g"], rs[j]["g"]))
        for r in rs:
            n = int(r["pf_name"].split(".")[0])
            r["rvec"] = np.frombuffer(bytes(crd2.recomp_luma(play, n)), np.uint8).astype(np.int16).reshape(SH, SW)
            obs_all.append(crd.mae_np(r["g"], r["rvec"]))
        gmu = np.mean([rr["g"] for rr in rs], axis=0).astype(np.int16)
        n = int(rs[0]["pf_name"].split(".")[0])
        rr = np.frombuffer(bytes(crd2.recomp_luma(play, n)), np.uint8).astype(np.int16).reshape(SH, SW)
        sys_terms.append(crd.mae_np(rr, gmu))
    # fill rvec for the remaining rows (needed by delta/levers on all rows)
    for r in crows:
        if r["rvec"] is None:
            n = int(r["pf_name"].split(".")[0])
            r["rvec"] = np.frombuffer(bytes(crd2.recomp_luma(play, n)), np.uint8).astype(np.int16).reshape(SH, SW)
    t1 = sum(t1_all) / len(t1_all) if t1_all else float("nan")
    obs = sum(obs_all) / len(obs_all) if obs_all else float("nan")
    syst = sum(sys_terms) / len(sys_terms) if sys_terms else float("nan")
    say("  T1 capture self-noise (within-span): %.4f (%d pairs)" % (t1, len(t1_all)))
    say("  observed static MAE (post pairing):    %.4f (%d rows)" % (obs, len(obs_all)))
    say("  systematic remainder MAE(R, span-mean G): %.4f" % syst)
    static_rows = set()
    for on, a, b, rs in static_runs:
        if on:
            static_rows.update(r["tick"] for r in rs)
    dyn = [r["pf"] for r in crows if r["self_mae"] is not None and r["self_mae"] > STAT_THR
           and r["tick"] not in preplay_ticks]
    allv = [r["pf"] for r in crows]
    say("  dynamic-span rows: n=%d mean %.4f" % (len(dyn), sum(dyn) / len(dyn) if dyn else float("nan")))
    if preplay:
        say("  pre-play rows:     n=%d mean %.4f"
            % (len(preplay), sum(r["pf"] for r in preplay) / len(preplay)))
    say("  all rows:          n=%d mean %.4f (perframe header %.4f)"
        % (len(allv), sum(allv) / len(allv), float(head["mean"])))
    report["floor"] = {"t1": round(t1, 4), "observed_static": round(obs, 4),
                       "systematic": round(syst, 4),
                       "dynamic_mean": round(sum(dyn) / len(dyn), 4) if dyn else None,
                       "preplay_mean": round(sum(r["pf"] for r in preplay) / len(preplay), 4) if preplay else None,
                       "all_mean": round(sum(allv) / len(allv), 4), "all_n": len(allv)}

    # ---- 3b. metric-space region split (all rows) ---------------------------------
    say("\n== %s: 3b. metric-space region split (small %dx%d, all %d rows) =="
        % (PLAY_NAME, SH, SW, len(crows)))
    srects = [("top_chrome", (0, 119, SW, SH)), ("port", PORT_SMALL),
              ("caption_band", CAP_SMALL), ("bottom_chrome", (0, 0, SW, 1)),
              ("side_L", (0, 50, 28, 118)), ("side_R", (222, 50, SW, 118))]
    acc = {nm: [0.0, 0] for nm, _ in srects}
    tot_abs = [0.0, 0]
    acc_st = {nm: [0.0, 0] for nm, _ in srects}
    tot_abs_st = [0.0, 0]
    for r in crows:
        d = np.abs(r["rvec"] - r["g"]).reshape(SH, SW)
        r["absd_sum"] = float(d.sum())
        is_static = r["tick"] in static_rows
        for nm, (x0, y0, x1, y1) in srects:
            s = float(d[y0:y1, x0:x1].sum())
            acc[nm][0] += s
            acc[nm][1] += d[y0:y1, x0:x1].size
            if is_static:
                acc_st[nm][0] += s
                acc_st[nm][1] += d[y0:y1, x0:x1].size
        tot_abs[0] += float(d.sum())
        tot_abs[1] += d.size
        if is_static:
            tot_abs_st[0] += float(d.sum())
            tot_abs_st[1] += d.size
    say("  region         |  mean|d|  share of full MAE   (static rows only)")
    ssplit = {}
    for nm, _ in srects:
        mean_r = acc[nm][0] / acc[nm][1]
        share = acc[nm][0] / tot_abs[0] * 100.0 if tot_abs[0] else float("nan")
        mean_st = acc_st[nm][0] / acc_st[nm][1] if acc_st[nm][1] else float("nan")
        share_st = acc_st[nm][0] / tot_abs_st[0] * 100.0 if tot_abs_st[0] else float("nan")
        say("  %-14s |  %7.3f  %6.1f%%          %7.3f %6.1f%%"
            % (nm, mean_r, share, mean_st, share_st))
        ssplit[nm] = {"mean_absdiff": round(mean_r, 3), "share_pct": round(share, 1),
                      "static_mean": round(mean_st, 3), "static_share_pct": round(share_st, 1)}
    full_mae = tot_abs[0] / tot_abs[1]
    say("  (full small-vector MAE over all rows: %.4f; perframe header %.4f)"
        % (full_mae, float(head["mean"])))
    ssplit["full_mae_recomputed"] = round(float(full_mae), 4)
    report["small_split"] = ssplit

    # ---- 4. CAST-LAW DELTA ----------------------------------------------------------
    say("\n== %s: 4. CAST-LAW DELTA (before %s vs after castlaw) =="
        % (PLAY_NAME, os.path.basename(play["pre"])))
    pre_head, pre_pf = crd.read_perframe(play["pre"])
    say("  before: %s (mean %.4f) | after: %s (mean %.4f)"
        % (os.path.basename(play["pre"]), float(pre_head["mean"]),
           os.path.basename(play["perframe"]), float(head["mean"])))
    say("  note: %s" % play["pre_note"])
    deltas = []
    for r in crows:
        t = r["tick"]
        if t in pre_pf:
            deltas.append((t, pre_pf[t][1], r["pf"], r["pf"] - pre_pf[t][1]))
    cdelta = {}
    say("  class                    |  n    before  after   delta  (perframe-mean units)")
    for cn, rows_sel in (
            ("static_cast_positions", [r for r in crows if r["tick"] in static_rows]),
            ("dynamic", [r for r in crows if r["tick"] not in static_rows
                         and r["tick"] not in preplay_ticks
                         and r["self_mae"] is not None and r["self_mae"] > STAT_THR]),
            ("preplay", [r for r in crows if r["tick"] in preplay_ticks]),
            ("all_paired", crows)):
        rows_sel = [r for r in rows_sel if r["tick"] in pre_pf]
        if not rows_sel:
            continue
        pre_f = [pre_pf[r["tick"]][1] for r in rows_sel]
        post_f = [r["pf"] for r in rows_sel]
        mb, ma = sum(pre_f) / len(pre_f), sum(post_f) / len(post_f)
        say("  %-24s | %3d  %7.3f %7.3f  %+6.3f" % (cn, len(rows_sel), mb, ma, ma - mb))
        cdelta[cn] = {"n": len(rows_sel), "before": round(mb, 4), "after": round(ma, 4),
                      "delta": round(ma - mb, 4)}
    imp = [x for x in deltas if x[3] < 0]
    wor = [x for x in deltas if x[3] > 0]
    say("  rows improved %d / worsened %d / unchanged %d (of %d joined)"
        % (len(imp), len(wor), len(deltas) - len(imp) - len(wor), len(deltas)))
    top = sorted(deltas, key=lambda x: x[3])[:5] + sorted(deltas, key=lambda x: -x[3])[:3]
    say("  biggest moves: %s"
        % [(t, round(b, 2), round(a, 2), round(d, 2)) for t, b, a, d in top])
    closed_pct = 100.0 * (float(pre_head["mean"]) - float(head["mean"])) / float(pre_head["mean"])
    say("  cast law closed %.1f%% of the play mean (%.4f -> %.4f)"
        % (closed_pct, float(pre_head["mean"]), float(head["mean"])))
    report["cast_delta"] = {"classes": cdelta, "improved": len(imp), "worsened": len(wor),
                            "closed_pct": round(closed_pct, 1),
                            "biggest_moves": [(t, round(b, 2), round(a, 2), round(d, 2))
                                              for t, b, a, d in top]}

    # ---- representative ticks + display mids --------------------------------------
    by_tick = {t: p for p, t in usable}

    def pick_span(rs):
        return rs[len(rs) // 2]["tick"]

    span_mids = [pick_span(rs) for _a, _b, rs in static_sel]
    drows = sorted((r for r in crows if r["self_mae"] is not None and r["self_mae"] > STAT_THR),
                   key=lambda r: -r["pf"])
    dyn_ticks = []
    for r in (drows[:1] + drows[len(drows) // 2:len(drows) // 2 + 1]):
        if r["tick"] not in dyn_ticks:
            dyn_ticks.append(r["tick"])
    cap_rich = max(crows, key=lambda r: r["ink"])
    detail_ticks = list(span_mids) + dyn_ticks
    if cap_rich["ink"] > 8 and cap_rich["tick"] not in detail_ticks:
        detail_ticks.append(cap_rich["tick"])
    detail_ticks = sorted(set(detail_ticks))

    _mids = {}

    def tick_mids(tick):
        if tick not in _mids:
            path = by_tick[tick]
            v, n = crd.best_pair(play, crd.golden250(path), tick)
            rpng = os.path.join(play["recomp"], "%06d.png" % n)
            gr, gg, gb = crd.mid_rgb_640x455(path)
            rr, rg, rb = crd.png_rgb_640x455(rpng)
            gl = LUMA_W[0] * gr + LUMA_W[1] * gg + LUMA_W[2] * gb
            rl = LUMA_W[0] * rr + LUMA_W[1] * rg + LUMA_W[2] * rb
            _mids[tick] = {"frame": n, "g": gl, "r": rl, "diff": rl - gl,
                           "g_rgb": (gr, gg, gb), "r_rgb": (rr, rg, rb)}
        return _mids[tick]

    say("\n  display mids loaded for %d ticks (span mids + worst dynamic + cap-rich)"
        % len(detail_ticks))

    # ---- 5. REGION SPLIT (640x455 display space) ------------------------------------
    say("\n== %s: 5. REGION SPLIT (640x455 display space) ==" % PLAY_NAME)
    regions = {}
    rep_ticks = span_mids[:2] + dyn_ticks
    if cap_rich["tick"] not in rep_ticks:
        rep_ticks.append(cap_rich["tick"])
    for tick in rep_ticks:
        d = tick_mids(tick)
        regs = [("top_chrome", crd.TOP_CHROME), ("port", crd.G_PORT),
                ("caption_band", crd.CAP_BAND), ("bottom_chrome", crd.BOTTOM_CHROME)]
        tot = 0.0
        parts = {}
        for nm, rect in regs:
            st = crd.region_stats(d["diff"], rect)
            tot += st["mad_share"]
            parts[nm] = st
        side = 0.0
        for (ry0, ry1, cx0, cx1) in crd.SIDE_CHROME:
            dd = d["diff"][ry0:ry1, cx0:cx1]
            side += float(np.abs(dd).sum()) / crd.NPX
        parts["side_chrome"] = {"mad_share": round(side, 3)}
        tot += side
        tag = "static" if tick in static_rows else "dynamic"
        say("  tick %5d (%s): " % (tick, tag)
            + " ".join("%s %.3f" % (nm, parts[nm]["mad_share"]) for nm in parts)
            + "  sum %.3f (full mean|d| %.2f)" % (tot, float(np.abs(d["diff"]).mean())))
        regions[str(tick)] = {"tag": tag, "parts": parts,
                              "full_mean_absdiff": round(float(np.abs(d["diff"]).mean()), 2)}
    report["regions"] = regions
    # (a) port tone per backdrop
    say("  (a) port tone PER BACKDROP (static span mids; R/G/B mid offsets + L1-optimal per-span offset):")
    tone_spans = []
    tone_closable_px = 0.0
    px0, py0, px1, py1 = PORT_SMALL
    for (a, b, rs) in static_sel:
        tick = pick_span(rs)
        d = tick_mids(tick)
        y0, y1, x0, x1 = crd.G_PORT[1], crd.G_PORT[3], crd.G_PORT[0], crd.G_PORT[2]
        offs = [float(d["r_rgb"][c][y0:y1, x0:x1].mean() - d["g_rgb"][c][y0:y1, x0:x1].mean())
                for c in range(3)]
        lo = LUMA_W[0] * offs[0] + LUMA_W[1] * offs[1] + LUMA_W[2] * offs[2]
        # L1-optimal constant offset for this span (minimizes sum|d| in the
        # small-space port; the mean-offset luma is reported as diagnostic)
        stack = np.stack([r["rvec"][py0:py1, px0:px1] for r in rs]).astype(np.int32)
        gstack = np.stack([r["g"][py0:py1, px0:px1] for r in rs]).astype(np.int32)
        base = float(np.abs(stack - gstack).sum())
        best_off, best_gain = 0, 0.0
        for off in range(-40, 41):
            gain = base - float(np.abs(np.clip(stack + off, 0, 255) - gstack).sum())
            if gain > best_gain:
                best_gain, best_off = gain, off
        tone_closable_px += best_gain
        row = {"span": [a, b], "mid_tick": tick, "dR": round(offs[0], 2),
               "dG": round(offs[1], 2), "dB": round(offs[2], 2),
               "mean_luma_off": round(lo, 2), "l1_opt_offset": best_off,
               "closable_px_sum": round(best_gain, 1), "n_rows": len(rs)}
        tone_spans.append(row)
        say("    span %5d..%5d (mu %5.1f): dR %+6.2f dG %+6.2f dB %+6.2f | mean-luma %+6.2f | L1-opt off %+3d | closable %.4f MAE-px/row"
            % (a, b, rs[0]["mu"], offs[0], offs[1], offs[2], lo, best_off,
               best_gain / len(rs) / SAREA))
    tone_all = tone_closable_px / (SAREA * len(crows))
    say("    tone closable TOTAL (per-backdrop luma offset, all rows): %.4f MAE units" % tone_all)
    report["lever_tone"] = {"spans": tone_spans, "closable_mae": round(tone_all, 4)}

    # (b) actor cel realization at law positions
    say("  (b) actor cel realization at law positions (per-box our-cel vs VM-cel):")
    actor_rows = []
    twin_report = []
    for tick in detail_ticks:
        d = tick_mids(tick)
        x0, y0, x1, y1 = crd.G_PORT
        sub = np.abs(d["diff"][y0:y1, x0:x1]) > 12
        boxes = crd.label_clusters(sub, min_mass=300)[:3]
        items = []
        for (bx0, by0, bx1, by1, mass) in boxes:
            gx0, gy0 = x0 + bx0, y0 + by0
            gx1, gy1 = x0 + bx1, y0 + by1
            m = np.zeros((crd.MH, crd.MW), bool)
            m[max(gy0 - 4, 0):min(gy1 + 4, crd.MH), max(gx0 - 4, 0):min(gx1 + 4, crd.MW)] = True
            m[:y0] = False
            m[y1:] = False
            m[:, :x0] = False
            m[:, x1:] = False
            gm = d["g"][m]
            rm = d["r"][m]
            n = crd.ncc(gm, rm)
            mae = float(np.abs(gm - rm).mean())
            pal = [float(d["r_rgb"][c][gy0:gy1, gx0:gx1].mean()
                         - d["g_rgb"][c][gy0:gy1, gx0:gx1].mean()) for c in range(3)]
            sw = crd.masked_sweep(d["g"], d["r"], crd.dilate(m), rng=48)
            box_share = float(np.abs(d["diff"][gy0:gy1, gx0:gx1]).sum()) / crd.NPX
            items.append({"box": [gx0, gy0, gx1, gy1], "mass": mass, "ncc": round(n, 3),
                          "mae": round(mae, 2), "palette_dRGB": [round(p, 1) for p in pal],
                          "sweep": sw, "box_share": round(box_share, 3)})
            say("    tick %5d box %s mass %6d: NCC %.3f MAE %6.2f | dRGB %+5.1f/%+5.1f/%+5.1f"
                " | sweep (%+d,%+d) MAE %.2f->%.2f NCC %.3f->%.3f | share %.3f"
                % (tick, [gx0, gy0, gx1, gy1], mass, n, mae,
                   pal[0], pal[1], pal[2],
                   sw["best"][0], sw["best"][1], sw["mae0"], sw["mae_best"],
                   sw["ncc0"], sw["ncc_best"], box_share))
        if items:
            actor_rows.append({"tick": tick, "boxes": items})
        big = [it for it in items if it["mass"] >= 3000]
        if len(big) >= 2:
            b1, b2 = big[0], big[1]
            g1 = [c[b1["box"][1]:b1["box"][3], b1["box"][0]:b1["box"][2]].mean() for c in d["g_rgb"]]
            g2 = [c[b2["box"][1]:b2["box"][3], b2["box"][0]:b2["box"][2]].mean() for c in d["g_rgb"]]
            r1 = [c[b1["box"][1]:b1["box"][3], b1["box"][0]:b1["box"][2]].mean() for c in d["r_rgb"]]
            r2 = [c[b2["box"][1]:b2["box"][3], b2["box"][0]:b2["box"][2]].mean() for c in d["r_rgb"]]
            vm_d = [g2[i] - g1[i] for i in range(3)]
            r_d = [r2[i] - r1[i] for i in range(3)]
            vm_differs = max(abs(v) for v in vm_d) > 8.0
            r_differs = max(abs(v) for v in r_d) > 8.0
            verdict = ("TWINS MATCH" if vm_differs == r_differs else
                       "TWINS WRONG: VM palettes %s, our palettes %s"
                       % ("differ" if vm_differs else "same",
                          "differ" if r_differs else "same"))
            twin_report.append({"tick": tick, "vm_palette_delta": [round(v, 1) for v in vm_d],
                                "our_palette_delta": [round(v, 1) for v in r_d],
                                "verdict": verdict})
            say("    tick %5d TWINS: VM box-dRGB %+5.1f/%+5.1f/%+5.1f vs ours %+5.1f/%+5.1f/%+5.1f -> %s"
                % (tick, vm_d[0], vm_d[1], vm_d[2], r_d[0], r_d[1], r_d[2], verdict))
    actor_now = (sum(it["box_share"] for a in actor_rows for it in a["boxes"])
                 / max(len(detail_ticks), 1))
    say("    actor boxes: mean contribution %.3f MAE units per detail tick (display-space share)"
        % actor_now)
    report["lever_actors"] = {"ticks": actor_rows, "twins": twin_report,
                              "mean_box_share": round(actor_now, 3)}

    # (c) captions
    say("  (c) captions (per ink-ON run, band 70,300-570,340):")
    cap_rows = []
    for on, a, b, rs in ink_runs:
        if not on:
            continue
        tick = pick_span(rs)
        if tick in preplay_ticks:
            tick = rs[-1]["tick"]
        d = tick_mids(tick)
        gn, gb_ = crd.ink_stats(d["g"])
        rn, rb_ = crd.ink_stats(d["r"])
        dx = (rb_[0] - gb_[0], rb_[1] - gb_[1]) if (gb_ and rb_) else (None, None)
        say("    run %5d..%5d @ tick %5d: G ink %4d px bbox %s | R ink %4d px bbox %s | d(x0,y0) %s ratio %.2f"
            % (a, b, tick, gn, gb_, rn, rb_, dx, (rn / gn if gn else float("nan"))))
        cap_rows.append({"run": [a, b], "tick": tick, "g_ink": gn, "r_ink": rn,
                         "g_bbox": gb_, "r_bbox": rb_, "d_xy": dx,
                         "ratio": round(rn / gn, 2) if gn else None})
    py0c, py1c, px0c, px1c = CAP_SMALL[1], CAP_SMALL[3], CAP_SMALL[0], CAP_SMALL[2]
    best_gain, best_off = 0.0, 0
    for off in range(-20, 21, 2):
        gain = 0.0
        for r in crows:
            rv = r["rvec"][py0c:py1c, px0c:px1c].astype(np.float64)
            gv = r["g"][py0c:py1c, px0c:px1c]
            old = float(np.abs(rv - gv).sum())
            new = float(np.abs(np.clip(rv + off, 0, 255) - gv).sum())
            gain += old - new
        if gain > best_gain:
            best_gain, best_off = gain, off
    cap_tone = best_gain / (SAREA * len(crows))
    say("    caption-band constant-offset closable: %.4f MAE units (best offset %+d)"
        % (cap_tone, best_off))
    report["lever_captions"] = {"runs": cap_rows, "tone_closable": round(cap_tone, 4),
                                "best_offset": best_off}

    # (d) act-1 tail approximation
    say("  (d) act-1 tail approximation cost (last static run = replay span):")
    tail_cost = None
    if static_sel:
        ta, tb, trs = static_sel[-1]
        early = [r for r in crows if r["tick"] < ta - 60]
        ev = np.stack([r["g"] for r in early]) if early else None
        rows_out = []
        if ev is not None:
            for lr in trs:
                dv = np.abs(ev - lr["g"]).mean(axis=(1, 2))
                k = int(dv.argmin())
                er = early[k]
                cf = crd.mae_np(er["rvec"], lr["g"])   # exact replay |R(t')-G(t)|
                rows_out.append({"tick": lr["tick"], "match_tick": er["tick"],
                                 "vm_repeat": round(float(dv[k]), 2),
                                 "counterfactual": round(cf, 2),
                                 "actual": round(lr["pf"], 2),
                                 "excess": round(lr["pf"] - cf, 2)})
            n_all = len(crows)
            mean_actual = sum(lr["pf"] for lr in trs) / len(trs)
            mean_cf = sum(x["counterfactual"] for x in rows_out) / len(rows_out)
            mean_vm = sum(x["vm_repeat"] for x in rows_out) / len(rows_out)
            mean_excess = sum(x["excess"] for x in rows_out) / len(rows_out)
            contrib = sum(x["excess"] for x in rows_out) / n_all
            content_gap = mean_cf - t1
            say("    tail span %d..%d n=%d: actual %.2f | exact-replay counterfactual %.2f"
                " | VM-VM match %.2f" % (ta, tb, len(trs), mean_actual, mean_cf, mean_vm))
            say("    replay drift (actual-cf) %.2f | content gap (cf-T1) %.2f | contribution to play mean %.4f"
                % (mean_excess, content_gap, contrib))
            tail_cost = {"span": [ta, tb], "n": len(trs), "actual": round(mean_actual, 2),
                         "counterfactual": round(mean_cf, 2), "vm_repeat": round(mean_vm, 2),
                         "drift": round(mean_excess, 2), "content_gap": round(content_gap, 2),
                         "contribution": round(contrib, 4), "rows": rows_out[:6]}
    report["lever_act_tail"] = tail_cost

    # (e) skipped span
    say("  (e) skipped span (pairs beyond the render clamp; VM content only):")
    skipped_rep = None
    if skipped:
        skipped.sort(key=lambda x: x[1])
        last_cov = crows[-1]
        last_vec = last_cov["g"]
        rows_out = []
        prev = None
        for path, t in skipped:
            g = np.asarray(crd.golden250(path), dtype=np.int16).reshape(SH, SW)
            ink = int((g[84:92, 8:242] > 140).sum())
            cf = crd.mae_np(last_cov["rvec"], g)
            rows_out.append({"tick": t, "frame": os.path.basename(path),
                             "mu": round(float(g.mean()), 1),
                             "self_prev": round(crd.mae_np(prev, g), 2) if prev is not None else None,
                             "vs_last_covered": round(crd.mae_np(last_vec, g), 2),
                             "ink": ink, "cf_if_static_render": round(cf, 2)})
            prev = g
        scen = [x for x in rows_out if x["self_prev"] is not None and x["self_prev"] > 5.0]
        mean_cf = sum(x["cf_if_static_render"] for x in rows_out) / len(rows_out)
        new_mean = (sum(allv) + sum(x["cf_if_static_render"] for x in rows_out)) / (len(crows) + len(rows_out))
        say("    skipped %d rows, ticks %d..%d (%s..%s): port mu %.1f..%.1f | ink %d..%d"
            % (len(rows_out), rows_out[0]["tick"], rows_out[-1]["tick"],
               rows_out[0]["frame"], rows_out[-1]["frame"],
               min(x["mu"] for x in rows_out), max(x["mu"] for x in rows_out),
               min(x["ink"] for x in rows_out), max(x["ink"] for x in rows_out)))
        say("    VM self-MAE inside span: max %.2f (%d scene-change-class rows >5)"
            % (max(x["self_prev"] for x in rows_out if x["self_prev"] is not None), len(scen)))
        say("    counterfactual if the render just held its last frame: mean %.2f "
            "(vs current static tail %.2f) -> extended %d-row mean would be %.4f"
            % (mean_cf, obs, len(crows) + len(rows_out), new_mean))
        say("    verdict: %s" % (
            "span is a static continuation (clamp extension adds coverage at ~tail MAE, no new content)"
            if not scen and max(x["vs_last_covered"] for x in rows_out) < 6 else
            "span CONTAINS CONTENT CHANGE (scene moves/ink/actors differ) -- the current mean is blind to it"))
        first, mid_, last = rows_out[0], rows_out[len(rows_out) // 2], rows_out[-1]
        say("    sample rows: %s .. %s .. %s" % (
            (first["tick"], first["vs_last_covered"], first["ink"]),
            (mid_["tick"], mid_["vs_last_covered"], mid_["ink"]),
            (last["tick"], last["vs_last_covered"], last["ink"])))
        skipped_rep = {"n": len(rows_out), "rows_head": rows_out[:4], "rows_tail": rows_out[-4:],
                       "scene_change_rows": len(scen),
                       "cf_mean": round(mean_cf, 2),
                       "extended_mean_if_static": round(new_mean, 4),
                       "verdict": ("static continuation" if not scen else
                                   "content change inside span")}
    else:
        say("    (none -- all manifest rows are paired)")
    report["lever_skipped"] = skipped_rep
    # (f) extension span (previously skipped ticks now rendered by the clamp lane)
    say("  (f) extension span (ticks >= %s: previously skipped, now REAL render rows):"
        % play.get("ext_from"))
    report["lever_extension"] = None
    if play.get("ext_from"):
        ef = play["ext_from"]
        ext = [r for r in crows if r["tick"] >= ef]
        body = [r for r in crows if r["tick"] < ef]
        if ext:
            mean_ext = sum(r["pf"] for r in ext) / len(ext)
            mean_body = sum(r["pf"] for r in body) / len(body)
            motion = [r for r in ext if r["self_mae"] is not None and r["self_mae"] > 5.0]
            last_motion = max((r["tick"] for r in ext
                               if r["self_mae"] is not None and r["self_mae"] > 2.5),
                              default=None)
            pre_m = [r for r in ext if last_motion is not None and r["tick"] <= last_motion]
            post_m = [r for r in ext if last_motion is not None and r["tick"] > last_motion]
            say("    %d rows, ticks %d..%d: mean %.4f (story body %.4f) | ink max %d | mu %.1f..%.1f"
                % (len(ext), ext[0]["tick"], ext[-1]["tick"], mean_ext, mean_body,
                   max(r["ink"] for r in ext),
                   min(r["mu"] for r in ext), max(r["mu"] for r in ext)))
            say("    VM motion inside span: %d rows self-MAE>5; last motion ~tick %s"
                % (len(motion), last_motion))
            if pre_m:
                say("    motion window (n=%d): mean %.4f" % (len(pre_m), sum(r["pf"] for r in pre_m) / len(pre_m)))
            if post_m:
                say("    pure-static hold (n=%d): mean %.4f spread %.4f..%.4f"
                    % (len(post_m), sum(r["pf"] for r in post_m) / len(post_m),
                       min(r["pf"] for r in post_m), max(r["pf"] for r in post_m)))
            contrib = (mean_ext - mean_body) * len(ext) / len(crows)
            say("    extension effect on the play mean: %d-pair mean %.4f = body %.4f %+0.4f from the tail"
                % (len(crows), float(head["mean"]), mean_body, contrib))
            report["lever_extension"] = {
                "n": len(ext), "ticks": [ext[0]["tick"], ext[-1]["tick"]],
                "mean": round(mean_ext, 4), "body_mean": round(mean_body, 4),
                "motion_rows": len(motion), "last_motion_tick": last_motion,
                "motion_window_mean": round(sum(r["pf"] for r in pre_m) / len(pre_m), 4) if pre_m else None,
                "static_hold_mean": round(sum(r["pf"] for r in post_m) / len(post_m), 4) if post_m else None,
                "static_hold_spread": [round(min(r["pf"] for r in post_m), 4),
                                       round(max(r["pf"] for r in post_m), 4)] if post_m else None,
                "mean_effect": round(contrib, 4)}
        else:
            say("    (no rows at or beyond %d)" % ef)
    else:
        say("    (no extension span for this play)")


    # ---- 7. ranking + floor statement ---------------------------------------------------------
    say("\n== %s: 7. LEVER RANKING (perframe-mean units unless noted) ==" % PLAY_NAME)
    port_share = ssplit["port"]["share_pct"] / 100.0
    cap_share = ssplit["caption_band"]["share_pct"] / 100.0
    chrome_share = 1.0 - port_share - cap_share - ssplit["side_L"]["share_pct"] / 100.0 \
        - ssplit["side_R"]["share_pct"] / 100.0
    rank = [
        ("actor cel realization (art+palette in boxes)", actor_now,
         "upper bound = box share; sweep art-vs-position verdict per box above"),
        ("port backdrop tone (per-span offset)", tone_all,
         "measured closable by applying each span's measured offset"),
        ("act-1 tail approximation", (tail_cost or {}).get("contribution", 0.0),
         "excess over exact replay; content gap needs the real act data"),
        ("captions (ink/position)", cap_share * full_mae,
         "band share; tone part closable %.4f, ink part needs the font/ink law" % cap_tone),
        ("chrome (title/frame/sides)", chrome_share * full_mae,
         "structured chrome diff, stable across plays; needs the window-frame law"),
    ]
    rank.sort(key=lambda x: -x[1])
    say("  rank  lever                                            contribution")
    for i, (nm, v, note) in enumerate(rank, 1):
        say("   %d    %-48s %6.3f   %s" % (i, nm, v, note))
    say("\n  RECOMMENDED LANDING ORDER (largest closable first): %s"
        % " > ".join(nm for nm, v, _ in rank if v > 0.01))
    worst = sorted(crows, key=lambda r: -r["pf"])[:8]
    say("\n== %s: FLOOR STATEMENT ==" % PLAY_NAME)
    say("  chain self-noise floor: T1 within-span capture self-noise %.2f; "
        "recomp-vs-VM in static spans %.2f (systematic remainder %.2f)." % (t1, obs, syst))
    stc = cdelta.get("static_cast_positions", {})
    say("  Cast positions (static spans): before %.2f -> after %.2f; the humans->customs "
        "swap closed %.1f%% of the play mean. What remains is ranked above; the floor is "
        "capture noise (T1) plus whatever the ranked levers cannot close."
        % (stc.get("before", float("nan")), stc.get("after", float("nan")), closed_pct))
    say("  worst rows: %s" % [(r["tick"], round(r["pf"], 1)) for r in worst])
    report["ranking"] = [{"lever": nm, "contribution": round(v, 4), "note": note}
                         for nm, v, note in rank]
    report["worst_rows"] = [{"tick": r["tick"], "mae": round(r["pf"], 2)} for r in worst]

    # ---- 8. artifacts + install -----------------------------------------------------------------
    art_ticks = []
    for t in span_mids[:1] + dyn_ticks[:2]:
        if t not in art_ticks:
            art_ticks.append(t)
    if cap_rich["tick"] not in art_ticks:
        art_ticks.append(cap_rich["tick"])
    actor_by_tick = {a["tick"]: [it["box"] for it in a["boxes"]] for a in actor_rows}
    for tick in art_ticks[:4]:
        d = tick_mids(tick)
        crd.side_png(d["g"], d["r"], d["diff"],
                     os.path.join(play["art"], "corpus_resid3_tick%d_side.png" % tick),
                     actor_by_tick.get(tick, ()))
        crd.heat_png(d["diff"],
                     os.path.join(play["art"], "corpus_resid3_tick%d_heat.png" % tick),
                     actor_by_tick.get(tick, ()))
        say("  artifact: analysis/corpus_resid3_tick%d_{side,heat}.png" % tick)
    _install(play, report, S, say)


def _install(play, report, S, say):
    report["summary_lines"] = S
    jpath = os.path.join(TMP, "%s_resid3.json" % report.get("play", PLAY_NAME))
    with open(jpath, "w") as f:
        json.dump(report, f, indent=1, default=float)
    say("\n  JSON: %s" % jpath)
    with open(os.path.join(play["art"], "%s_resid3.json" % PLAY_NAME), "w") as f:
        json.dump(report, f, indent=1, default=float)
    with open(os.path.join(play["art"], "RESID3_SUMMARY.txt"), "w") as f:
        f.write("\n".join(S) + "\n")
    say("  installed: %s/{%s_resid3.json,RESID3_SUMMARY.txt}" % (play["art"], PLAY_NAME))


if __name__ == "__main__":
    main()
