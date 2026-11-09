#!/usr/bin/env python3
"""AUDIO-PARITY measurement (round 109) — the bioclass audio decomposition tool.

Measures the port's synthesized bioclass mixdown against the golden session's
measured speech-timing evidence (durations.json caption windows) and verifies
the schedule→mixdown alignment by per-utterance envelope cross-correlation.

THE GOLDEN-AUDIO FACT (verified here every run, never assumed): the golden
session's audio.wav is an ALL-ZERO extract — the original's speech bytes do
not exist anywhere in the repo (the screen-recording .mov is gone; the VM
boots after 2026-10-07 had dead guest audio). The acoustic floor is therefore
documented from the reimplementation-side inventory; TIMING is the only axis
the golden evidence still pins.

Usage:
  python3 tools/audio_parity_measure.py \
    --session golden/macos9/sessions/original-bioclass \
    --log /tmp/audioparity/mixdown-run-r109.log \
    --cache /tmp/audioparity/tts-cache2 \
    --mixdown /tmp/audioparity/port-bioclass-mixdown-r109.wav \
    --out /tmp/audioparity/audio-parity-tables
"""

import argparse
import json
import os
import re
import wave

import numpy as np


def read_wav(path):
    with wave.open(path) as w:
        n, fr = w.getnframes(), w.getframerate()
        assert w.getsampwidth() == 2 and w.getnchannels() == 1, path
        d = np.frombuffer(w.readframes(n), dtype=np.int16).astype(np.float64) / 32768.0
    return d, fr


def rms(x):
    return float(np.sqrt(np.mean(x * x))) if len(x) else 0.0


def spectral_centroid(x, fr):
    if not len(x):
        return 0.0
    sp = np.abs(np.fft.rfft(x * np.hanning(len(x))))
    f = np.fft.rfftfreq(len(x), 1.0 / fr)
    m = sp.sum()
    return float((sp * f).sum() / m) if m > 0 else 0.0


def band_energy_maeprofile(x, fr, bands=((80, 300), (300, 800), (800, 1800), (1800, 3500), (3500, 5500))):
    """Per-band energy (dB) profile — the dependency-free timbre fingerprint."""
    sp = np.abs(np.fft.rfft(x * np.hanning(len(x)))) ** 2
    f = np.fft.rfftfreq(len(x), 1.0 / fr)
    out = []
    for lo, hi in bands:
        sel = (f >= lo) & (f < hi)
        e = float(sp[sel].sum())
        out.append(10.0 * np.log10(max(e, 1e-12)))
    return out


def envelope(x, rate, out_hz=200):
    """Coarse RMS envelope at out_hz — the common-timebase correlation grid."""
    win = max(1, int(rate / out_hz))
    n = len(x) // win
    if n == 0:
        return np.zeros(1)
    e = np.sqrt(np.array([(x[i * win:(i + 1) * win] ** 2).mean() for i in range(n)]))
    return e


def silence_spans(x, fr, floor_rel_db=-40.0):
    """Voiced spans for the sentence-structure census: median-smoothed 30 ms
    RMS, threshold 40 dB under the clip's own peak, sub-0.14 s gaps merged
    (the engine's per-sentence pauses are the survivors)."""
    win = int(fr * 0.03)
    n = len(x) // win
    e = np.array([rms(x[i * win:(i + 1) * win]) for i in range(n)])
    k = 3
    e = np.convolve(e, np.ones(k) / k, mode="same")
    db = 20.0 * np.log10(np.maximum(e, 1e-9))
    voiced = db > (20.0 * np.log10(max(float(np.abs(x).max()), 1e-9)) + floor_rel_db)
    idx = np.where(voiced)[0]
    spans = []
    if len(idx):
        s = idx[0]
        prev = idx[0]
        for i in idx[1:]:
            if i - prev > 4:  # >0.12 s gap at 30 ms windows
                spans.append((s * win, (prev + 1) * win))
                s = i
            prev = i
        spans.append((s * win, (prev + 1) * win))
    return spans, db


def envelope_corr(a, b):
    """Normalized cross-correlation coefficient of two equal-length envelopes."""
    if len(a) != len(b) or not len(a):
        return 0.0
    a, b = a - a.mean(), b - b.mean()
    d = np.sqrt((a * a).sum() * (b * b).sum())
    return float((a * b).sum() / d) if d > 0 else 0.0


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--session", required=True)
    ap.add_argument("--cache", required=True, help="the tts cache dir (manifest + WAVs)")
    ap.add_argument("--mixdown", required=True)
    ap.add_argument("--schedule", help="the --schedule TSV (voice cue ticks); default: the mixdown path with mixdown→schedule and .wav→.tsv")
    ap.add_argument("--out", required=True)
    ap.add_argument("--max-para", type=int, default=4, help="golden-covered paras (1-based)")
    args = ap.parse_args()
    sched = args.schedule or (
        os.path.basename(args.mixdown).replace("mixdown", "schedule").replace(".wav", ".tsv"))
    sched = sched if os.path.exists(sched) else os.path.join(os.path.dirname(args.mixdown), os.path.basename(sched))
    os.makedirs(args.out, exist_ok=True)

    # ---------------- golden side ----------------
    dj = json.load(open(os.path.join(args.session, "durations.json")))
    pb = dj["playback_start_s"]
    segs = dj["segments"]
    golden = []
    for s in segs:
        start = (s["start"] - pb) * 30.0  # golden ticks (the PARITY-1 law)
        end = None if s.get("end") is None else (s["end"] - pb) * 30.0
        golden.append({"text": s["text"], "start_s": s["start"], "end_s": s.get("end"),
                       "tick0": start, "tick1": end})

    gwav_path = os.path.join(args.session, "audio.wav")
    g, gfr = read_wav(gwav_path)
    golden_audio = {"path": gwav_path, "rate": gfr, "seconds": len(g) / gfr,
                    "peak": float(np.abs(g).max()), "rms": rms(g),
                    "verdict": "ALL-ZERO (silent extract — no original speech bytes)" if np.abs(g).max() == 0 else "HAS AUDIO"}

    # ---------------- port side ----------------
    manifest = {}
    for line in open(os.path.join(args.cache, "manifest.tsv")):
        t, v, f = line.rstrip("\n").split("\t")
        manifest[f] = {"text": t, "vt": int(v)}

    paras = []
    voice_rows = []
    for line in open(sched):
        if line.startswith("#"):
            cols = line.lstrip("#\t").rstrip("\n").split("\t")
            if len(cols) == 7 and cols[4] == "voice":
                voice_rows.append((int(cols[0]), int(cols[1]), int(cols[2]), cols[3],
                                   int(cols[5]), int(cols[6])))
    assert len(voice_rows) == len(manifest), f"schedule voice rows {len(voice_rows)} != manifest {len(manifest)}"
    files = sorted(f for f in os.listdir(args.cache) if re.fullmatch(r"para\d+\.wav", f))
    for i, f in enumerate(files):
        tick, end_tick, cid, stem, ticks, samples = voice_rows[i]
        d, fr = read_wav(os.path.join(args.cache, f))
        # trim the trailing pump pad (8192 B = 4096 samples, final sentence
        # only — does not scale with rate) for the voiced-body facts
        pad = 4096
        voiced_body = d[:len(d) - pad] if len(d) > pad else d
        paras.append({
            "n": i + 1, "file": f, "vt": manifest[f]["vt"],
            "arrival_tick": tick, "open_tick": tick,
            "ticks": ticks,
            "dur_s": len(d) / fr, "voiced_s": len(voiced_body) / fr,
            "rms": rms(d), "centroid_hz": spectral_centroid(voiced_body, fr),
            "bands_db": band_energy_maeprofile(voiced_body, fr),
            "samples": d, "fr": fr,
        })

    # ---------------- Table A: golden windows vs port paras ----------------
    # bioclass: paras 1..4 carry the golden's 15 segments (8/2/3/2).
    counts = [7, 2, 3, 3]  # bioclass: intro 7 segs / Gary 2 / Susan 3 / Stella 3 (last open)
    tableA = []
    si = 0
    for p in paras[:args.max_para]:
        gsegs = golden[si:si + counts[p["n"] - 1]]
        si += counts[p["n"] - 1]
        g0 = gsegs[0]["tick0"]
        g1 = next((s["tick1"] for s in reversed(gsegs) if s["tick1"] is not None), None)
        gdur = (g1 - g0) / 30.0 if g1 is not None else None
        tableA.append({
            "para": p["n"], "vt": p["vt"], "voice_open_tick": p["open_tick"],
            "golden_start_tick": round(g0, 1),
            "golden_end_tick": round(g1, 1) if g1 is not None else None,
            "golden_dur_s": round(gdur, 2) if gdur is not None else None,
            "port_dur_s": round(p["dur_s"], 2),
            "port_voiced_s": round(p["voiced_s"], 2),
            "ratio_port_over_golden": round(p["dur_s"] / gdur, 3) if gdur else None,
            "drift_ticks_at_open": round(p["open_tick"] - g0, 1),
        })

    # ---------------- Table B: para001 sentence structure ----------------
    p1 = paras[0]
    spans, _ = silence_spans(p1["samples"], p1["fr"])
    sent = []
    for k, (a, b) in enumerate(spans):
        sent.append({"idx": k + 1, "start_s": round(a / p1["fr"], 2),
                     "end_s": round(b / p1["fr"], 2), "dur_s": round((b - a) / p1["fr"], 2)})
    gaps = [round((sent[k + 1]["start_s"] - sent[k]["end_s"]), 2) for k in range(len(sent) - 1)]
    tableB = {"synth_sentences": len(sent), "spans": sent, "intra_para_pauses_s": gaps,
              "golden_segs_1_2": [{"start_s": golden[0]["start_s"], "end_s": golden[0]["end_s"]},
                                   {"start_s": golden[1]["start_s"], "end_s": golden[1]["end_s"]}],
              "golden_inter_seg_gap_s": round(golden[1]["start_s"] - golden[0]["end_s"], 2)}

    # ---------------- onset envelope cross-correlation (mixdown) ----------------
    mx, mfr = read_wav(args.mixdown)
    env_hz = 200
    mix_env = envelope(mx, mfr, env_hz)
    mix_env_n = (mix_env - mix_env.mean()) / (np.sqrt((mix_env ** 2).sum()) + 1e-12)
    onsets = []
    scan = int(0.15 * env_hz)  # ±150 ms
    for p in paras:
        cue, cfr = read_wav(os.path.join(args.cache, p["file"]))
        cue_env = envelope(cue, cfr, env_hz)
        t0 = int(p["open_tick"] / 30.0 * env_hz)
        dur = int((p["dur_s"] + 0.3) * env_hz)
        lo, hi = max(0, t0 - scan), min(len(mix_env), t0 + dur + scan)
        if hi - lo < dur // 2:
            onsets.append({"para": p["n"], "tick": p["open_tick"], "corr": None, "note": "past mixdown end"})
            continue
        e_cue = (cue_env - cue_env.mean()) / (np.sqrt((cue_env ** 2).sum()) + 1e-12)
        best, bestlag = -2.0, t0
        for lag in range(lo, min(hi - len(e_cue), hi - 1)):
            w = mix_env_n[lag:lag + len(e_cue)]
            c = float((w * e_cue).sum())
            if c > best:
                best, bestlag = c, lag
        onsets.append({"para": p["n"], "tick": p["open_tick"], "corr": round(best, 3),
                       "drift_ms": round((bestlag - t0) / env_hz * 1000.0, 1)})

    # ---------------- Table C: the personality + VOX rate law per para ----------------
    # Display-only decode mirror (cited): the row = hwh_tts::voice::vox_personality
    # (test-pinned to MAIN.RF's sv_PERS_* constants, hwh-editor/tests/voice_vox.rs);
    # w1 = VOX_RATE_PERCENT (the same file, bridge-gated); engine = 15000/w1
    # (hwh_tts::voice::vox_rate_engine_units). Names = PRESETS_WIN16.
    ROWS = {"Female": (1, 110), "Male": (0, 125), "Large Male": (2, 150),
            "Child": (3, 100), "Giant Male": (4, 150), "Mellow Female": (5, 100),
            "Mellow Male": (6, 100), "Crisp Male": (7, 100), "The Fly": (8, 180),
            "Robotoid": (9, 100), "Martian": (10, 100), "Colossus": (11, 100),
            "Fast Fred": (12, 65), "Old Woman": (13, 160), "Munchkin": (14, 100),
            "Troll": (15, 100), "Nerd": (16, 100), "Milktoast": (17, 160),
            "Tipsy": (18, 100), "Choir Boy": (19, 100)}
    VT_W1 = [110,110,100,100,125,100,100,150,125,65,160,150,200,100,160,100,100,100,100,100,100,150,160,180,150,180]
    VT_ROW = [1,1,5,1,0,6,6,2,6,12,13,4,16,3,17,10,9,19,19,18,1,2,13,8,2,14]
    print("\nTABLE C — per-para voice law (vt → personality row → VOX rate):")
    print("| para | vt | row | name | w1 % | engine rate | dur s |")
    print("|---|---|---|---|---|---|---|")
    for p in paras:
        row = VT_ROW[p["vt"] - 1]
        w1 = VT_W1[p["vt"] - 1]
        name = next(k for k, v in ROWS.items() if v[0] == row)
        eng = 15000 // w1
        print(f"| {p['n']} | {p['vt']} | {row} | {name} | {w1} | {eng} | {p['dur_s']:.2f} |")

    result = {
        "golden_audio": golden_audio,
        "golden_segments": golden,
        "tableA_golden_vs_port": tableA,
        "tableB_para001_sentences": tableB,
        "onset_crosscorrelation": onsets,
        "port_acoustic_inventory": [
            {"para": p["n"], "vt": p["vt"], "dur_s": round(p["dur_s"], 2),
             "rms": round(p["rms"], 4), "centroid_hz": round(p["centroid_hz"], 1),
             "bands_db": [round(b, 1) for b in p["bands_db"]]} for p in paras],
    }
    with open(os.path.join(args.out, "audio-parity.json"), "w") as f:
        json.dump(result, f, indent=1)

    # ---------------- console report ----------------
    print(f"GOLDEN AUDIO: {golden_audio['verdict']}  peak={golden_audio['peak']} rms={golden_audio['rms']}")
    print(f"\nTABLE A — golden caption windows vs port paras ({args.max_para} golden-covered):")
    print("| para | vt | open | golden ticks | golden dur | port dur | voiced | ratio | drift@open |")
    print("|---|---|---|---|---|---|---|---|---|")
    for r in tableA:
        print(f"| {r['para']} | {r['vt']} | {r['voice_open_tick']} | {r['golden_start_tick']}..{r['golden_end_tick']} "
              f"| {r['golden_dur_s']} | {r['port_dur_s']} | {r['port_voiced_s']} | {r['ratio_port_over_golden']} | {r['drift_ticks_at_open']} |")
    print(f"\nTABLE B — para001 sentence structure: {tableB['synth_sentences']} synth sentences, "
          f"pauses {tableB['intra_para_pauses_s']}, golden seg1→2 gap {tableB['golden_inter_seg_gap_s']} s")
    print("\nONSET CROSS-CORRELATION (mixdown vs schedule, ±100 ms):")
    for o in onsets:
        print(f"  para {o['para']:02d} tick {o['tick']:>4} corr={o['corr']} drift_ms={o.get('drift_ms')} {o.get('note','')}")
    print(f"\njson → {args.out}/audio-parity.json")


if __name__ == "__main__":
    main()
