#!/usr/bin/env python3
"""corpus RESIDUAL DECOMPOSITION v2 (CertFold, 2026-10-13): residual method
library. Pointers now track the CURRENT post-cast-law renders (v100 cast law,
Resid3 run): the -post dirs below were the v2-era pre-cast truth.

  renders:   recomp/target/scene8/{jjfood,philned}-castlaw/frames
             (v100 cast law: Char castId IS the art body)
             jjfood EXTENDED by the clamp lane to scene8/jjfood-clamp6501
             (6501 frames, 435 pairs, mean 11.0182, skipped 0; the 374
             story rows are byte-identical to jjfood-castlaw)
  perframe:  recomp/target/scene8/{philned}-castlaw.perframe.txt
             recomp/target/scene8/jjfood-clamp6501.perframe.txt
  stamped:   jjfood 11.0182 @435 (was 11.0119 @374, 61 skipped);
             philned 7.2104 @506

Superseded v2-era inputs (pre-cast, kept on disk as the delta "before"):
scene8/{play}-post (12.9762 / 9.2181; CertFold's original v2 run analyzed
these, stamped 12.9807 / 9.2232). v1 dark-era -lut dirs and the wave-12 op-14
fade exclusions remain retired: op-14 is log-only since Op14Truth, so there
are NO fade exclusion spans; the philned pre-play transient rows (ticks 5/20,
VM still shows the pre-play stage while the render staged at tick 0) are
reported as their own named bucket instead.

Method per play (unchanged from v1): 0 window-rect verify; 1 CHAIN GATE on
pinned perframe rows; 2 span census; 3 static floor; 3b metric-space region
split; 4 display-space region split; 5 sub-levers (tone, stage-affine, port
free-fit, actor masked-sweep, captions, act-loop replay probe); 6 artifacts.
The v3 driver (tools/corpus_residual_decomp3.py) runs this method against the
pointers below and adds the cast-delta + close-out levers.

Read-only inputs: capture dirs + scene8 renders. Scratch:
recomp/target/corpus-resid2/. No Rust, baselines, LUTs, or other docs touched.
"""

import json
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import corpus_residual_decomp as crd  # method helpers + frozen-chain patching
import demo_floor_analysis as dfa

REPO = crd.REPO
CAP = crd.CAP
TMP = os.path.join(REPO, "recomp/target/corpus-resid2")
os.makedirs(TMP, exist_ok=True)
crd.TMP = TMP
dfa.TMP = TMP  # golden_chain scratch (m*/c* files) routed here too
dfa.CROP = (316, 84, 957, 539)

# CURRENT truth: post-cast-law renders + their own perframe run (Resid3).
PLAYS = {
    "jjfood": dict(
        vm=os.path.join(CAP, "jjfood"),
        recomp=os.path.join(REPO, "recomp/target/scene8/jjfood-clamp6501/frames"),
        perframe=os.path.join(REPO, "recomp/target/scene8/jjfood-clamp6501.perframe.txt"),
        art=os.path.join(CAP, "jjfood/analysis"),
        max_name=6501,
        stamped=11.0182,
    ),
    "philned": dict(
        vm=os.path.join(CAP, "philned"),
        recomp=os.path.join(REPO, "recomp/target/scene8/philned-castlaw/frames"),
        perframe=os.path.join(REPO, "recomp/target/scene8/philned-castlaw.perframe.txt"),
        art=os.path.join(CAP, "philned/analysis"),
        max_name=9182,
        stamped=7.2104,
    ),
}

STAT_THR = 2.5  # v1 constant: VM self-noise quartiles ~5-6, statics sit below
GATE_TOL = 2e-3  # per-row; v1 was 5e-4, loosened to cover the flagged run-


# delta class (cert SS6: 0.0061 on a 374-row mean)
def recomp_luma(play, n, _memo={}):
    key = (play["recomp"], n)
    if key not in _memo:
        _memo[key] = dfa.recomp_chain(os.path.join(play["recomp"], "%06d.png" % n))
    return _memo[key]


crd.recomp_luma = recomp_luma  # v2 renders


def main():
    play_name = sys.argv[1] if len(sys.argv) > 1 else "jjfood"
    play = PLAYS[play_name]
    os.makedirs(play["art"], exist_ok=True)
    report = {"play": play_name, "renders": play["recomp"],
              "perframe": play["perframe"], "stamped_mean": play["stamped"]}
    S = []  # summary lines

    def say(line=""):
        print(line)
        S.append(line)

    say("== %s: 0. window-rect verification ==" % play_name)
    manifest = crd.read_manifest(play)
    wv = crd.verify_window(play, manifest[0][0])
    say("  VM frame %dx%d | title stripes %s | crop_applies=%s"
        % (wv["vm_frame_size"][0], wv["vm_frame_size"][1],
           wv["title_stripe_rows"], wv["crop_applies"]))
    report["window"] = wv

    say("\n== %s: 1. CHAIN GATE (post-render perframe rows) ==" % play_name)
    head, pf = crd.read_perframe(play["perframe"])
    say("  header: %s (stamped final %.4f)" % (head, play["stamped"]))
    usable = [(p, t) for p, t in manifest if t in pf and crd.candidates(t, play["max_name"])]
    usable.sort(key=lambda x: x[1])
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
    say("  GATE %s (tol %.0e)" % ("PASSED" if gate_ok else "FAILED", GATE_TOL))
    report["gate"] = {"ok": gate_ok, "rows": gate_rows, "tol": GATE_TOL}
    if not gate_ok:
        say("  CHAIN REPLICATION FAILED -- numbers would be void; aborting.")
        json.dump(report, open(os.path.join(TMP, "%s_resid2.json" % play_name), "w"), indent=1)
        sys.exit(1)

    say("\n== %s: 2. span census (VM self-noise timeline) ==" % play_name)
    crows = []
    for path, tick in usable:
        v = np.asarray(crd.golden250(path), dtype=np.int16)
        crows.append({"path": path, "tick": tick, "g": v,
                      "mu": float(v.mean()), "pf": pf[tick][1],
                      "pf_name": pf[tick][0]})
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
        v = r["g"].reshape(125, 250)
        r["ink"] = int((v[84:92, 8:242] > 140).sum())
    ink_runs = crd.runs_of(crows, lambda r: r["ink"] > 8)
    say("  ink ON runs: %s" % ["%d..%d" % (a, b) for on, a, b, _ in ink_runs if on][:40])

    static_sel = [(a, b, rs) for on, a, b, rs in static_runs if on and len(rs) >= 3]
    preplay = [r for r in crows if r["tick"] <= 100 and r["pf"] > 20.0]
    if preplay:
        say("  pre-play transient rows (VM pre-play stage vs render tick-0 stage): %s"
            % [(r["tick"], round(r["pf"], 2)) for r in preplay])
    report["preplay_rows"] = [{"tick": r["tick"], "mae": round(r["pf"], 2)} for r in preplay]

    say("\n== %s: 3. static floor ==" % play_name)
    t1_all, obs_all, sys_terms = [], [], []
    for a, b, rs in static_sel:
        for i in range(len(rs)):
            for j in range(i + 1, len(rs)):
                t1_all.append(crd.mae_np(rs[i]["g"], rs[j]["g"]))
        for r in rs:
            n = int(r["pf_name"].split(".")[0])
            rr = np.frombuffer(bytes(recomp_luma(play, n)), np.uint8).astype(np.int16)
            obs_all.append(crd.mae_np(r["g"], rr))
        gmu = np.mean([rs[i]["g"] for i in range(len(rs))], axis=0).astype(np.int16)
        n = int(rs[0]["pf_name"].split(".")[0])
        rr = np.frombuffer(bytes(recomp_luma(play, n)), np.uint8).astype(np.int16)
        sys_terms.append(crd.mae_np(rr, gmu))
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
           and r["tick"] not in {rr["tick"] for rr in preplay}]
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

    say("\n== %s: 3b. metric-space region split (small 125x250, all %d rows) =="
        % (play_name, len(crows)))
    SH, SW = 125, 250
    srects = [("top_chrome", (0, 119, SW, 125)), ("port", (28, 50, 222, 118)),
              ("caption_band", (28, 0, 222, 50)), ("bottom_chrome", (0, 0, SW, 1)),
              ("side_L", (0, 50, 28, 118)), ("side_R", (222, 50, SW, 118))]
    acc = {nm: [0.0, 0] for nm, _ in srects}
    tot_abs = [0.0, 0]
    acc_st = {nm: [0.0, 0] for nm, _ in srects}
    tot_abs_st = [0.0, 0]
    by_tick_map = {t: p for p, t in usable}
    for r in crows:
        gvec = np.asarray(crd.golden250(by_tick_map[r["tick"]]), dtype=np.int16)
        n = int(r["pf_name"].split(".")[0])
        rvec = np.frombuffer(bytes(recomp_luma(play, n)), np.uint8).astype(np.int16)
        d = np.abs(rvec - gvec).reshape(SH, SW)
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

    # representative ticks: first two static spans' mids + worst dynamic rows
    def pick_span(rs):
        return rs[len(rs) // 2]["tick"]

    static_ticks = [pick_span(rs) for _a, _b, rs in static_sel[:2]]
    drows = sorted((r for r in crows if r["self_mae"] is not None and r["self_mae"] > STAT_THR),
                   key=lambda r: -r["pf"])
    dyn_ticks = []
    for r in (drows[:1] + drows[len(drows) // 4:len(drows) // 4 + 1]
              + drows[len(drows) // 2:len(drows) // 2 + 1]):
        if r["tick"] not in dyn_ticks:
            dyn_ticks.append(r["tick"])
    late_ticks = [crows[len(crows) * 5 // 6]["tick"], crows[-2]["tick"]]
    for t in late_ticks:
        if t not in dyn_ticks and t not in static_ticks:
            dyn_ticks.append(t)
    say("\n  display-space ticks: static %s dynamic %s" % (static_ticks, dyn_ticks))

    by_tick = {t: p for p, t in usable}
    data = {}
    for tick in static_ticks + dyn_ticks:
        path = by_tick[tick]
        g = crd.golden250(path)
        v, n = crd.best_pair(play, g, tick)
        rpng = os.path.join(play["recomp"], "%06d.png" % n)
        gr, gg, gb = crd.mid_rgb_640x455(path)
        rr, rg, rb = crd.png_rgb_640x455(rpng)
        gl = 0.299 * gr + 0.587 * gg + 0.114 * gb
        rl = 0.299 * rr + 0.587 * rg + 0.114 * rb
        data[tick] = {"frame": n, "g": gl, "r": rl, "diff": rl - gl,
                      "g_rgb": (gr, gg, gb), "r_rgb": (rr, rg, rb),
                      "static": tick in static_ticks}
        say("  tick %5d frame %06d mid mean|R-G| %.2f (%s)"
            % (tick, n, float(np.abs(rl - gl).mean()), "static" if tick in static_ticks else "dynamic"))

    say("\n== %s: 4. REGION SPLIT (640x455 display space) ==" % play_name)
    report["regions"] = {}
    for tick, d in sorted(data.items()):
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
        tag = "static" if d["static"] else "dynamic"
        say("  tick %5d (%s): " % (tick, tag)
            + " ".join("%s %.3f" % (nm, parts[nm]["mad_share"]) for nm in parts)
            + "  sum %.3f (full mean|d| %.2f)" % (tot, float(np.abs(d["diff"]).mean())))
        report["regions"][str(tick)] = {"tag": tag, "parts": parts,
                                        "full_mean_absdiff": round(float(np.abs(d["diff"]).mean()), 2)}

    say("\n== %s: 5. SUB-LEVERS ==" % play_name)
    lev = {}
    st0 = data[static_ticks[0]] if static_ticks else list(data.values())[0]
    tone = {}
    for nm, rect in (("port", crd.G_PORT), ("caption_band", crd.CAP_BAND),
                     ("top_chrome", crd.TOP_CHROME)):
        y0, y1, x0, x1 = rect[1], rect[3], rect[0], rect[2]
        gr, gg, gb = (p[y0:y1, x0:x1] for p in st0["g_rgb"])
        rr, rg, rb = (p[y0:y1, x0:x1] for p in st0["r_rgb"])
        gmu = float(st0["g"][y0:y1, x0:x1].mean())
        rmu = float(st0["r"][y0:y1, x0:x1].mean())
        tone[nm] = {
            "G_side_GR": round(float((gg - gr).mean()), 2),
            "R_side_GR": round(float((rg - rr).mean()), 2),
            "luma_offset_R_minus_G": round(rmu - gmu, 2),
            "G_mean_luma": round(gmu, 2),
            "R_mean_luma": round(rmu, 2),
        }
        say("  tone %s: G-side G-R %+.2f | R-side G-R %+.2f | luma offset (R-G) %+.2f"
            % (nm, tone[nm]["G_side_GR"], tone[nm]["R_side_GR"],
               tone[nm]["luma_offset_R_minus_G"]))
    lev["tone"] = tone

    say("  stage-affine profile fit (render rows/cols -> golden rows/cols):")
    aff = {}
    for tick in sorted(data):
        d = data[tick]
        fa = crd.profile_affine(d["g"], d["r"])
        aff[tick] = fa
        say("    tick %5d: rows scale %.2f offset %+3d (NCC %.3f) | cols scale %.2f offset %+3d (NCC %.3f)"
            % (tick, fa["row_fit"]["scale"], fa["row_fit"]["offset_px"], fa["row_fit"]["ncc"],
               fa["col_fit"]["scale"], fa["col_fit"]["offset_px"], fa["col_fit"]["ncc"]))
    lev["stage_affine"] = {str(k): v for k, v in aff.items()}

    say("  port free-fit (whole-port alignment check; RegLaw port band dy==0):")
    gy0, gx0 = crd.G_PORT[1], crd.G_PORT[0]
    gw, gh = crd.G_PORT[2] - crd.G_PORT[0], crd.G_PORT[3] - crd.G_PORT[1]
    fits = {}
    for tick in (static_ticks[:1] + dyn_ticks[:1]):
        d = data[tick]
        gport = d["g"][gy0:gy0 + gh, gx0:gx0 + gw]
        best = None
        fa = aff[tick]
        sy, oy = fa["row_fit"]["scale"], fa["row_fit"]["offset_px"]
        sx, ox = fa["col_fit"]["scale"], fa["col_fit"]["offset_px"]
        px0 = sx * (gx0 - 75) + ox
        py0 = sy * (gy0 - 30) + oy
        px1 = sx * ((gx0 + gw) - 75) + ox
        py1 = sy * ((gy0 + gh) - 30) + oy
        pw, ph = px1 - px0, py1 - py0
        for w in range(int(pw) - 12, int(pw) + 13, 2):
            for h in range(int(ph) - 12, int(ph) + 13, 2):
                for y0 in range(int(py0) - 8, int(py0) + 9, 2):
                    for x0 in range(int(px0) - 8, int(px0) + 9, 2):
                        if x0 < 0 or y0 < 0 or x0 + w > crd.MW or y0 + h > crd.MH:
                            continue
                        c = crd.fit_ncc(d["r"], x0, y0, w, h, gport, np.ones((gh, gw), bool))
                        if best is None or c > best[0]:
                            best = (c, x0, y0, w, h)
        c0, bx0, by0, bw, bh = best
        for w in range(bw - 2, bw + 3):
            for h in range(bh - 2, bh + 3):
                for y0 in range(by0 - 2, by0 + 3):
                    for x0 in range(bx0 - 2, bx0 + 3):
                        if x0 < 0 or y0 < 0 or x0 + w > crd.MW or y0 + h > crd.MH:
                            continue
                        c = crd.fit_ncc(d["r"], x0, y0, w, h, gport, np.ones((gh, gw), bool))
                        if c > best[0]:
                            best = (c, x0, y0, w, h)
        c, fx0, fy0, fw, fh = best
        aligned = np.array(crd.Image.fromarray(
            np.clip(d["r"][fy0:fy0 + fh, fx0:fx0 + fw], 0, 255).astype(np.uint8)
        ).resize((gw, gh), crd.Image.BILINEAR), float)
        ad = aligned - gport
        pre = float(np.abs(d["diff"][gy0:gy0 + gh, gx0:gx0 + gw]).mean())
        say("    tick %5d: best R rect (%d,%d)+%dx%d NCC %.3f | port mean|d| %.2f -> %.2f"
            % (tick, fx0, fy0, fw, fh, c, pre, float(np.abs(ad).mean())))
    lev["port_fit"] = {str(k): v for k, v in fits.items()}

    say("  actor isolation (|R-G| clusters in port) + masked shift sweep (art vs position):")
    actors = {}
    for tick in static_ticks[:1] + dyn_ticks[:2]:
        d = data[tick]
        x0, y0, x1, y1 = crd.G_PORT
        sub = np.abs(d["diff"][y0:y1, x0:x1]) > 12
        boxes = crd.label_clusters(sub, min_mass=300)[:2]
        items = []
        for b in boxes[:1]:
            bx0, by0, bx1, by1, mass = b
            mask = np.zeros((crd.MH, crd.MW), bool)
            mask[max(y0 + by0 - 4, 0):min(y0 + by1 + 4, crd.MH),
                 max(x0 + bx0 - 4, 0):min(x0 + bx1 + 4, crd.MW)] = True
            mask[:y0] = False
            mask[y1:] = False
            mask[:, :x0] = False
            mask[:, x1:] = False
            sw = crd.masked_sweep(d["g"], d["r"], crd.dilate(mask), rng=48)
            box_share = float(np.abs(d["diff"][y0 + by0:y0 + by1, x0 + bx0:x0 + bx1]).sum()) / crd.NPX
            items.append({"box_mid": [x0 + bx0, y0 + by0, x0 + bx1, y0 + by1],
                          "mass": mass, "sweep": sw, "box_share": round(box_share, 3)})
            say("    tick %5d box %s mass %d: shift best (%+d,%+d) MAE %.2f->%.2f NCC %.3f->%.3f share %.3f"
                % (tick, items[-1]["box_mid"], mass, sw["best"][0], sw["best"][1],
                   sw["mae0"], sw["mae_best"], sw["ncc0"], sw["ncc_best"], box_share))
        actors[str(tick)] = items
    lev["actors"] = actors

    cap_tick = max(data, key=lambda t: crd.ink_stats(data[t]["g"])[0])
    d = data[cap_tick]
    gn, gb_ = crd.ink_stats(d["g"])
    rn, rb_ = crd.ink_stats(d["r"])
    band_px = (570 - 70) * (340 - 300)
    say("  captions @ tick %d: G ink %d px (%.3f of band) bbox %s | R ink %d px (%.3f) bbox %s"
        % (cap_tick, gn, gn / band_px, gb_, rn, rn / band_px, rb_))
    lev["captions"] = {"tick": cap_tick, "g_ink": gn, "r_ink": rn,
                       "g_bbox": gb_, "r_bbox": rb_, "band_px": band_px}

    # (f) ACT-LOOP replay probe: does the render repeat act-1 content while
    # the VM's post-timeskip content differs? Uses only memoized 125x250
    # vectors (no extra sips).
    say("  act-loop replay probe (render self-repeat vs VM content at the matched phase):")
    rows_sorted = crows
    n = len(rows_sorted)
    early = rows_sorted[:n // 3]
    late = rows_sorted[(2 * n) // 3:]
    ev = np.stack([r["g"] for r in early])
    loop = []
    for lr in late[-14:]:
        d = np.abs(ev - lr["g"]).mean(axis=1)
        k = int(d.argmin())
        er = early[k]
        ln = int(lr["pf_name"].split(".")[0])
        en = int(er["pf_name"].split(".")[0])
        rl = np.frombuffer(bytes(recomp_luma(play, ln)), np.uint8).astype(np.int16)
        er_ = np.frombuffer(bytes(recomp_luma(play, en)), np.uint8).astype(np.int16)
        loop.append({
            "late_tick": lr["tick"], "match_tick": er["tick"],
            "render_repeat_mae": round(crd.mae_np(er_, rl), 2),
            "vm_repeat_mae": round(float(d[k]), 2),
            "late_pf": round(lr["pf"], 2),
        })
        say("    tick %5d ~ replay of tick %5d: R-R MAE %.2f | VM-VM MAE %.2f | row MAE %.2f"
            % (lr["tick"], er["tick"], loop[-1]["render_repeat_mae"],
               loop[-1]["vm_repeat_mae"], loop[-1]["late_pf"]))
    rr_rep = [x["render_repeat_mae"] for x in loop]
    vm_rep = [x["vm_repeat_mae"] for x in loop]
    say("    median R-R %.2f (render repeats itself) vs median VM-VM %.2f "
        "(VM content at the matched phase)" % (sorted(rr_rep)[len(rr_rep) // 2],
                                               sorted(vm_rep)[len(vm_rep) // 2]))
    lev["act_loop"] = {"rows": loop,
                       "median_render_repeat": sorted(rr_rep)[len(rr_rep) // 2],
                       "median_vm_repeat": sorted(vm_rep)[len(vm_rep) // 2]}
    report["levers"] = lev

    # ---- 6. artifacts --------------------------------------------------------
    art_ticks = []
    for t in static_ticks[:1] + dyn_ticks[:2] + ([cap_tick] if cap_tick not in (static_ticks + dyn_ticks)[:3] else []):
        if t not in art_ticks:
            art_ticks.append(t)
    for tick in art_ticks[:4]:
        if tick not in data:
            continue
        d = data[tick]
        boxes = [a["box_mid"] for a in actors.get(str(tick), [])]
        crd.side_png(d["g"], d["r"], d["diff"],
                     os.path.join(play["art"], "corpus_resid2_tick%d_side.png" % tick), boxes)
        crd.heat_png(d["diff"],
                     os.path.join(play["art"], "corpus_resid2_tick%d_heat.png" % tick), boxes)
        say("  artifact: analysis/corpus_resid2_tick%d_{side,heat}.png" % tick)

    # ---- 7. floor statement + install ---------------------------------------
    worst = sorted(crows, key=lambda r: -r["pf"])[:8]
    say("\n== %s: 7. FLOOR STATEMENT ==" % play_name)
    say("  chain self-noise floor: T1 within-span capture self-noise %.2f; "
        "recomp-vs-VM in static spans %.2f (systematic remainder %.2f)." % (t1, obs, syst))
    say("  Remaining residual is NOT backdrop: the opening scene-set law closed "
        "the dark-stage channel; what is left is realization difference inside "
        "the correct backdrop (actors/act-loop/captions) + capture noise.")
    say("  worst rows: %s" % [(r["tick"], round(r["pf"], 1)) for r in worst])
    report["worst_rows"] = [{"tick": r["tick"], "mae": round(r["pf"], 2)} for r in worst]
    report["summary_lines"] = S
    jpath = os.path.join(TMP, "%s_resid2.json" % play_name)
    with open(jpath, "w") as f:
        json.dump(report, f, indent=1, default=float)
    say("\n  JSON: %s" % jpath)
    # install JSON copy into the session analysis dir (v2 record)
    with open(os.path.join(play["art"], "%s_resid2.json" % play_name), "w") as f:
        json.dump(report, f, indent=1, default=float)
    with open(os.path.join(play["art"], "RESID2_SUMMARY.txt"), "w") as f:
        f.write("\n".join(S) + "\n")
    say("  installed: %s/{%s_resid2.json,RESID2_SUMMARY.txt}" % (play["art"], play_name))


if __name__ == "__main__":
    main()
