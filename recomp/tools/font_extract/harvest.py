#!/usr/bin/env python3
"""Harvest the original's caption glyphs from golden video frames.

Segments the yellow caption text (column projection), DP-aligns glyph boxes
to the known transcriptions (handles serif pairs that touch and dotted
letters that split), majority-votes glyph bitmaps per character, and writes:
  font/glyphs.npz        char -> bitmap (2x video scale)
  font/glyph_dims.json   char -> [h, w]
"""
from PIL import Image
import numpy as np, glob, json, collections, os, sys

ROOT = os.path.join(os.path.dirname(__file__), "..", "..", "..")
SESS = os.path.join(ROOT, "golden", "macos9", "sessions", "original-bioclass")

files = sorted(glob.glob(os.path.join(SESS, "frames", "*.jpg")))
lines = json.load(open(os.path.join(SESS, "lines.json")))
SEG = [
 "Today was the day that Susan had been dreading all year.",
 "They were supposed to dissect frogs in her biology class.",
 "However,",
 "Susan is an animal lover and believes that she should not have to",
 "participate. Not only that, but she faints at the first sight of blood!",
 "Unfortunately for her, this counted as 20% of their final grade,",
 "and with a C minus in the class, she cannot afford to take a zero.",
 "So Susan,",
 "are you ready to cut up Mr. Froggie?",
 "Very funny Gary.",
 "Not only do I think its wrong to kill these innocent animals just so I can get a real-live look at their insides,",
 "I'm probably going to pass out or throw up before I make the first cut.",
 "I hate to say I told you so, but....",
 "if you had worked a little harder in this class up until now, you could stand by your beliefs and take the F.",
]
KMAP = [0,0,0,1,2,3,3,3,4,4,4,4,5,6,6,7,8,8,9,9,10,10,10,10,11,11,12,12,13,13,13]

def prior(ch):
    if ch in "ilj!.,'": return 7
    if ch in "mwMW": return 24
    if ch.isupper(): return 16
    if ch.isdigit(): return 14
    return 13

def dp_align(boxes, chars):
    B, C = len(boxes), len(chars)
    INF = 10**9
    dp = [[INF]*(C+1) for _ in range(B+1)]
    bk = [[None]*(C+1) for _ in range(B+1)]
    dp[0][0] = 0
    W = lambda i: boxes[i][1]-boxes[i][0]
    w = lambda ci: prior(chars[ci]) if ci < C else 0
    for bi in range(B+1):
        for ci in range(C+1):
            if dp[bi][ci] >= INF: continue
            if bi < B and ci < C:
                c = dp[bi][ci] + abs(W(bi)-w(ci))
                if c < dp[bi+1][ci+1]: dp[bi+1][ci+1]=c; bk[bi+1][ci+1]=('1',ci)
            if bi < B and ci+1 < C:
                c = dp[bi][ci] + abs(W(bi)-w(ci)-w(ci+1)-4)
                if c < dp[bi+1][ci+2]: dp[bi+1][ci+2]=c; bk[bi+1][ci+2]=('M',ci)
            if bi+1 < B and ci < C:
                c = dp[bi][ci] + abs(W(bi)+W(bi+1)+2-w(ci))
                if c < dp[bi+2][ci+1]: dp[bi+2][ci+1]=c; bk[bi+2][ci+1]=('S',ci)
    if dp[B][C] >= INF: return None
    assign = [None]*B
    bi, ci = B, C
    while (bi,ci) != (0,0):
        kind, _ = bk[bi][ci]
        if kind == '1': assign[bi-1] = ('1', ci-1); bi,ci = bi-1,ci-1
        elif kind == 'M': assign[bi-1] = ('M', ci-2); bi,ci = bi-1,ci-2
        else: assign[bi-2] = ('S', ci-1); bi,ci = bi-2,ci-1
    return assign

def main():
    files = sorted(glob.glob(os.path.join(SESS, "frames", "*.jpg")))
    votes = collections.defaultdict(collections.Counter)
    reads = 0
    for k,(s,e) in enumerate(lines):
        txt = SEG[KMAP[k]]
        ns = [c for c in txt if c != ' ']
        for mid in range(max(0,s+2), min(e-2, s+60), 3):
            im = np.asarray(Image.open(files[mid]).convert("RGB"), dtype=int)
            band = im[655:715, 330:1000]
            r,g,b = band[:,:,0], band[:,:,1], band[:,:,2]
            t = (r>140)&(g>130)&(b<140)&(np.abs(r-g)<60)
            if t.sum() < 300: continue
            cols = t.sum(axis=0)
            boxes=[]; x=0; W=len(cols)
            while x < W:
                if cols[x]>0:
                    x2=x; gap=0
                    while x2<W and gap<1:
                        gap = 0 if cols[x2]>0 else gap+1
                        x2+=1
                    boxes.append((x,x2-gap)); x=x2
                else: x+=1
            if not (len(ns)*0.6 <= len(boxes) <= len(ns)*1.4): continue
            assign = dp_align(boxes, ns)
            if assign is None: continue
            rows = t.sum(axis=1); ys = np.where(rows>0)[0]
            y0,y1 = ys.min(), ys.max()+1
            for bi, item in enumerate(assign):
                if item is None: continue
                kind, ci = item
                ch = ns[ci]
                # reject implausible glyph boxes (line-sized merges etc.)
                bw = boxes[bi][1]-boxes[bi][0]
                if bw > 44 or bw < 2: continue
                if kind == '1':
                    x0,x1 = boxes[bi]
                    g = t[y0:y1, x0:x1].astype(np.uint8)
                    votes[ch][(g.shape, g.tobytes())] += 1
                elif kind == 'S' and bi+1 < len(boxes):
                    x0 = boxes[bi][0]; x1 = boxes[bi+1][1]
                    g = t[y0:y1, x0:x1].astype(np.uint8)
                    votes[ch][(g.shape, g.tobytes())] += 1
            reads += 1
            if reads > 400: break
        if reads > 400: break
    glyphs = {}
    for ch, c in votes.items():
        if c:
            (shape, data), n = c.most_common(1)[0]
            glyphs[ch] = np.frombuffer(data, dtype=np.uint8).reshape(shape)
    outd = os.path.join(SESS, "font")
    os.makedirs(outd, exist_ok=True)
    np.savez_compressed(os.path.join(outd, "glyphs.npz"), **glyphs)
    json.dump({k: list(v.shape) for k,v in glyphs.items()},
              open(os.path.join(outd, "glyph_dims.json"), "w"))
    print(f"reads: {reads} | alphabet: {len(glyphs)} -> {''.join(sorted(glyphs.keys()))}")

if __name__ == "__main__":
    main()
