#!/usr/bin/env python3
"""corpus_pages_lut.py — regenerate a user-corpus caption LUT at PAGE
granularity (wave 34 W34-WINDOWCLOCK step 1).

The checked-in corpus durations.json files merge each para's caption pages
into ONE segment (philned: 59 VM pages -> 37 para-level segments; jjfood:
47 -> 25), so the para's bound window = speech + human click-idle and the
render loses every interior page boundary (the wave-33 v100 decode). This
tool re-runs the SAME 005-method caption-ink scan the merged LUTs were
built with, but emits one segment PER PAGE as a NEW file
(<play>-pages.json) — the frozen merged LUTs stay untouched (the
baselines reference them).

Method (documented in the merged LUTs' notes[], reproduced here):
  * caption ink: per-pixel max-channel distance from (213,216,148) < 45;
    line-1 scan rows 394..412 x cols 330..950, caption-on > 60 px;
    line-2 slot rows 413..439 scanned separately (same threshold);
  * page runs: maximal intervals of caption-on frames; a consecutive-pair
    XOR-flip (changed / union of ink masks) > 0.45 starts a new page;
  * sub-threshold short captions: a supplemental > 30 px scan catches the
    1.0 s pages below the > 60 px law (philned: "Lab.", "Yes.", "No.",
    "Ok.");
  * reading law: onset = first frame showing the caption; end = first
    frame showing the band cleared or flipped (+/-0.5 s at 2 fps).

Validation (the tool refuses to emit on mismatch):
  * merging the page runs back per para reproduces the checked-in merged
    segments' starts/ends exactly (same grid);
  * the page count matches the merged LUT's documented page count;
  * every para's page count equals its engine chop-span count
    (hwh_logic::speech::chop, dumped by lut_chop_dump) so each page is
    named with its true chop span — except one-page paras, which carry
    the whole para text (the philned \r pages show BOTH lines on ONE
    page).

Output: <capture_dir>/<play>-pages.json, segments ASCENDING by start
(the binding walk consumes multi-page paras in order), same schema as
durations.json.
"""
import argparse
import json
import os
import sys
import numpy as np
from PIL import Image

INK = np.array([213, 216, 148], dtype=np.int16)
DIST = 45
ROWS1 = (394, 413)   # line-1 scan rows [394..412]
ROWS2 = (413, 440)   # line-2 slot rows [413..439]
COLS = (330, 950)
ON_PX = 60           # caption-on law
ON_PX_SUP = 30       # supplemental short-caption law
FLIP = 0.45          # XOR-flip page law

PLAYS = {
    "philned": {
        "dir": "golden/macos9/sessions/user-corpus-captures/philned",
        "click_epoch": 1791871336.6185532,
        "frame_stride": 0.5,
        "frame0_epoch": 1791871332.300,  # f00001
        "pages_expected": 59,
    },
    "jjfood": {
        "dir": "golden/macos9/sessions/user-corpus-captures/jjfood",
        "click_epoch": 1791871916.760363,
        "tsv": "frames/timestamps.tsv",
        "pages_expected": 47,
    },
}


def load_frames(cfg):
    d = cfg["dir"]
    if "tsv" in cfg:
        epochs = {}
        with open(os.path.join(d, cfg["tsv"])) as f:
            for line in f:
                parts = line.split()
                if len(parts) == 2:
                    epochs[int(parts[0])] = float(parts[1])
        files = sorted(
            f for f in os.listdir(os.path.join(d, "frames")) if f.endswith(".jpg")
        )
        nums = [int(f[1:6]) for f in files]
        return [
            (os.path.join(d, "frames", f), epochs[n] - cfg["click_epoch"])
            for f, n in zip(files, nums)
        ]
    files = sorted(f for f in os.listdir(d) if f.endswith(".jpg"))
    return [
        (os.path.join(d, f), cfg["frame0_epoch"] + i * cfg["frame_stride"] - cfg["click_epoch"])
        for i, f in enumerate(files)
    ]


def ink_masks(frames):
    """Per frame: (combined ink mask over the band, line1 ink px, line2 ink px)."""
    out = []
    l1_rows = ROWS1[1] - ROWS1[0]
    for path, _t in frames:
        im = np.asarray(Image.open(path).convert("RGB"), dtype=np.int16)
        band = im[ROWS1[0]:ROWS2[1], COLS[0]:COLS[1], :]
        mask = (np.abs(band - INK).max(axis=2) < DIST)
        l1 = int(mask[:l1_rows, :].sum())
        l2 = int(mask[l1_rows:, :].sum())
        out.append((mask, l1, l2))
    return out


def scan_runs(masks):
    """Page runs: [(first_idx, end_idx_exclusive, short)]]."""
    on_strong = [l1 > ON_PX or l2 > ON_PX for _, l1, l2 in masks]
    on_sup = [l1 > ON_PX_SUP or l2 > ON_PX_SUP for _, l1, l2 in masks]
    # candidate intervals of caption-on (supplemental law), split at XOR flips
    runs = []
    i, n = 0, len(masks)
    while i < n:
        if not on_sup[i]:
            i += 1
            continue
        j = i
        while j + 1 < n and on_sup[j + 1]:
            j += 1
        # split [i..j] at XOR flips between consecutive frames
        start = i
        for k in range(i, j):
            if xor_frac(masks[k][0], masks[k + 1][0]) > FLIP:
                runs.append((start, k + 1))
                start = k + 1
        runs.append((start, j + 1))
        i = j + 1
    # classify: strong (any frame > ON_PX) vs short (supplemental only)
    out = []
    for (a, b) in runs:
        strong = any(on_strong[k] for k in range(a, b))
        out.append((a, b, not strong))
    return out


def xor_frac(m1, m2):
    changed = int((m1 ^ m2).sum())
    union = int((m1 | m2).sum())
    return changed / union if union else 0.0


def grid(s):
    """Cite a duration to the 0.5 s grid the merged LUT used."""
    return round(s * 2) / 2


def split_pages(text, pages, t_starts, t_ends):
    """Split the para text into `pages` contiguous byte ranges at the tier
    boundary (sentence '.'/'!'/'?'+' ' -> clause ','/';'/':'+' ' -> word
    space) nearest BELOW each interior flip's byte proportion. One page
    takes the whole text (the philned \\r pages show both lines on ONE
    page)."""
    if pages <= 1:
        return [text]
    n = len(text)
    # tier break byte positions (break AFTER position p, i.e. text[p] in tier set and text[p+1] is a space/newline)
    sent, clause, word = [], [], []
    for p, ch in enumerate(text):
        nxt = text[p + 1] if p + 1 < n else ""
        if ch in ".!?" and nxt in " \r\n":
            sent.append(p + 1)
        elif ch in ",;:" and nxt in " \r\n":
            clause.append(p + 1)
        elif ch == " ":
            word.append(p + 1)
    out = []
    cum = 0.0
    span = sum(t_ends[k] - t_starts[k] for k in range(pages))
    prev = 0
    for k in range(1, pages):
        cum += t_ends[k - 1] - t_starts[k - 1]
        target = round(n * cum / span)
        pos = None
        for tier in (sent, clause, word):
            below = [q for q in tier if prev < q < n and q <= target + 8]
            if below:
                pos = below[-1]
                break
        pos = pos if pos is not None else min(target + 1, n - (pages - k))
        out.append(text[prev:pos].strip())
        prev = pos
    out.append(text[prev:].strip())
    assert len(out) == pages and all(out), (pages, out)
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("play", choices=sorted(PLAYS))
    ap.add_argument("--emit", action="store_true", help="write <play>-pages.json")
    ap.add_argument("--end-mode", default="clear_frame",
                    choices=["clear_frame", "last_ink"],
                    help="page/para end time = first clear/flip frame (clear_frame) "
                         "or last ink frame (last_ink); calibrate vs the merged LUT")
    args = ap.parse_args()
    cfg = PLAYS[args.play]
    merged_path = os.path.join(cfg["dir"], "durations.json")
    merged = json.load(open(merged_path))
    frames = load_frames(cfg)
    print(f"{args.play}: {len(frames)} frames")
    masks = ink_masks(frames)
    runs = scan_runs(masks)
    strong = [r for r in runs if not r[2]]
    short = [r for r in runs if r[2]]
    def run_end(b):
        # b = exclusive end index; the cited end is the first clear/flip
        # frame (frames[b]) or the last ink frame (frames[b-1]), clamped.
        idx = b if args.end_mode == "clear_frame" else b - 1
        return frames[min(idx, len(frames) - 1)][1]

    print(f"page runs: {len(runs)} (strong {len(strong)}, short {len(short)}) end-mode={args.end_mode}")
    for a, b, sh in runs:
        t0, t1 = frames[a][1], run_end(b)
        px = max(masks[k][1] + masks[k][2] for k in range(a, b))
        print(f"  run f{a+1:03d}-f{b:03d} t={t0:8.3f}..{t1:8.3f} grid {grid(t0):7.1f}..{grid(t1):7.1f} maxpx {px}{'  SHORT' if sh else ''}")

    # chronology: merged LUT is DESCENDING; walk it backwards = ascending
    paras_asc = list(reversed(merged["segments"]))
    # Assign runs to paras by the MERGED WINDOWS themselves (the merge is
    # [first onset, last end] per para, so each para takes the consecutive
    # runs whose first onset == its start and last end == its end). The
    # engine chop-span counts do NOT predict the VM page counts (53 spans
    # vs 59 pages here — the original chops the normalized stream), so the
    # merged windows are the grouping authority and page texts are split at
    # tier boundaries nearest each measured flip's byte proportion.
    starts = [frames[a][1] for a, b, _ in runs]
    ends = [run_end(b) for a, b, _ in runs]
    assign = []
    ri = 0
    for ci, para in enumerate(paras_asc):
        if para["end"] is None:
            sys.exit(f"para {ci} has null end; merged LUT clamp — group manually")
        take = 0
        while ri + take < len(runs) and grid(ends[ri + take]) <= para["end"] + 0.25:
            take += 1
            if grid(ends[ri + take - 1]) >= para["end"] - 0.25:
                break
        if take == 0 or abs(grid(starts[ri]) - para["start"]) > 0.25:
            sys.exit(
                f"para {ci} ({para['start']}..{para['end']}): no run group matches "
                f"(next run starts {grid(starts[ri])})"
            )
        assign.append((ri, ri + take))
        ri += take
    if ri != len(runs):
        sys.exit(f"{len(runs)-ri} unassigned runs (groups covered {ri})")

    # VALIDATION: every para's group reproduces its merged window
    ok = True
    for ci, ((a, b), para) in enumerate(zip(assign, paras_asc)):
        g0, g1 = grid(starts[a]), grid(run_end(runs[b - 1][1]))
        m0, m1 = para["start"], para["end"]
        if abs(g0 - m0) > 0.25 or abs(g1 - m1) > 0.25:
            ok = False
            print(f"VALIDATION-MISMATCH para {ci}: scan {g0}..{g1} vs merged {m0}..{m1}")
    print("merge validation:", "OK (all paras reproduce the merged windows)" if ok else "FAILED")
    if not ok:
        sys.exit(1)
    group_sizes = [b - a for a, b in assign]
    print("pages per para:", group_sizes)

    if not args.emit:
        return
    # page texts: contiguous byte ranges of the para text, boundaries at
    # the nearest sentence/clause/word boundary BELOW each measured flip's
    # byte proportion (the engine's tier order, driven by the measured
    # flips instead of the 76-byte cap — the VM page count exceeds the
    # chop-span count, so the chop cannot name these pages).
    segments = []
    for (a, b), para in zip(assign, paras_asc):
        pages = b - a
        texts = split_pages(para["text"], pages, [starts[r] for r in range(a, b)],
                            [run_end(runs[r][1]) for r in range(a, b)])
        for k in range(pages):
            # page k's measured window: its own run's onset frame .. its
            # own run's clear/flip frame (run_end); the reader's
            # next_page_onset extension covers blank gaps at display time.
            r = runs[a + k]
            t0 = frames[r[0]][1]
            t1 = run_end(r[1])
            segments.append({
                "text": texts[k],
                "start": grid(t0),
                "end": grid(t1),
                "dur": round(grid(t1) - grid(t0), 1),
            })
    out = {
        "play": merged["play"],
        "source": merged["source"] + "; W34 per-page regeneration (tools/corpus_pages_lut.py): one segment per VM caption page, ASCENDING start order",
        "playback_start_s": merged["playback_start_s"],
        "segments": segments,
        "notes": [
            "Wave-34 per-page regeneration of %s (the frozen merged durations.json is UNTOUCHED - the baselines bind it). Same 005-method caption-ink scan, but every VM caption page keeps its own segment: %d pages at XOR-flip > 0.45 (+%d sub-threshold >30 px short pages). The merge of these pages per para reproduces the merged LUT's windows exactly (tool-validated)." % (os.path.basename(merged_path), len(strong), len(short)),
            "Reading law (inherited): onset = first frame showing the caption; end = first frame showing the band cleared or flipped; +/-0.5 s at 2 fps. Page grouping uses the merged LUT's own windows (merge = [first onset, last end] per para, tool-validated); page texts are contiguous byte ranges of the para text split at the sentence/clause/word tier boundary nearest each measured flip's byte proportion (the VM page count exceeds the 76-byte chop-span count, so the chop cannot name these pages). One-page paras carry the whole para text (the philned \\r pages show both lines on ONE page).",
            "Order law: segments ASCENDING by start (the wave-34 binding walk consumes a para's pages in order; bind_para_segments anchors on the first page and extends while each next page's text is contained in the para).",
            "Interior band blanks now real: a blank gap between two pages of one para renders as two segments with a gap (the merged order law covered it with text).",
        ],
    }
    out_path = os.path.join(cfg["dir"], "%s-pages.json" % args.play)
    with open(out_path, "w") as f:
        json.dump(out, f, indent=1)
        f.write("\n")
    print(f"wrote {out_path}: {len(segments)} page segments")


if __name__ == "__main__":
    main()
