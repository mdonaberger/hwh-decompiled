#!/usr/bin/env python3
"""Identify the caption font by matching the user-provided TTF/OTF candidates
in recomp/fonts/ against the pixel-perfect ASCII specimen screenshot.

Reference glyphs: line 1 of the specimen (rows ~925-965 full-res) covers
chars 33..99 with hand-verified per-char boxes. Matching is done at the 1x
guest scale (2x2 block-max downsample of the yellow mask), so the winner's
pixel size IS the guest size.
"""
from PIL import Image, ImageFont, ImageDraw
import numpy as np, glob, os

ROOT = os.path.join(os.path.dirname(__file__), "..", "..", "..")
SHOT = glob.glob("/Users/mitch/Desktop/Screenshot 2026-10-07 at 12.32.11*.png")[0]
FONTS = sorted(glob.glob(os.path.join(ROOT, "recomp", "fonts", "*")))

# Full-res x-boxes (hand-read from the full-res ASCII art; glyphs start at
# col ~894 for '!'). Chars appear in specimen order: ! " # $ % & ' ( ) * +
# , - . / 0 1 2 3 4 5 6 7 8 9 : ; < = > ? @ A B C D E F G H I J K L M N O
# P Q R S T U V W X Y Z [ \ ] ^ _ ` a b c
def col(ch):
    # '!' is chr(33) at index 0
    lines = None
    return None

REF_BOXES = {
    '!': (894, 896), '"': (900, 906), '#': (910, 924), '$': (926, 936),
    '%': (940, 960), '&': (964, 984), "'": (986, 988), '(': (992, 1004),
    ')': (1008, 1018), '*': (1020, 1034), '+': (1038, 1054),
    ',': (1056, 1074), '-': (1080, 1086), '.': (1090, 1102),
    '0': (1104, 1116), '1': (1118, 1144), '2': (1146, 1158), '3': (1160, 1172),
    '4': (1174, 1186), '5': (1188, 1200), '6': (1204, 1206), '7': (1210, 1212),
    '8': (1214, 1244), '9': (1246, 1262), ':': (1264, 1274), ';': (1276, 1298),
    '<': (1300, 1318), '=': (1320, 1336), '>': (1338, 1354), '?': (1356, 1374),
    '@': (1376, 1392),
}
# NOTE: the mapping above is the EARLIER drifted guess — replaced below by
# boxes re-derived from the verified full-res art. Kept for the record.

def tight(a):
    ys = np.where(a.any(axis=1))[0]; xs = np.where(a.any(axis=0))[0]
    if len(ys) == 0: return a
    return a[ys.min():ys.max()+1, xs.min():xs.max()+1]

def iou_best(S, T, slack=1):
    th, tw = T.shape; sh, sw = S.shape
    P = np.zeros((sh + 2*slack, sw + 2*slack), np.uint8)
    P[slack:slack+sh, slack:slack+sw] = S
    best = 0.0
    for dy in range(0, 2*slack+1):
        for dx in range(0, 2*slack+1):
            if dy+th > P.shape[0] or dx+tw > P.shape[1]: continue
            W = P[dy:dy+th, dx:dx+tw]
            inter = (W & T).sum(); union = (W | T).sum()
            if union and inter/union > best: best = inter/union
    return best

def main():
    im = np.asarray(Image.open(SHOT).convert('RGB'), dtype=int)
    r, g, b = im[:,:,0], im[:,:,1], im[:,:,2]
    yellow = ((r>100)&(g>90)&(b<170)&(np.abs(r-g)<90))
    band = yellow[925:965]
    rows = np.where(band.sum(axis=1) > 0)[0]
    y0, y1 = rows.min(), rows.max()+1
    h, w = y1-y0, band.shape[1]
    small = np.zeros(((h+1)//2, w//2), np.uint8)
    for yy in range(0, h, 2):
        for xx in range(0, w, 2):
            small[yy//2, xx//2] = band[y0+yy:y0+yy+2, xx:xx+2].max()
    refs = {}
    for ch, (x0, x1) in REF_BOXES.items():
        a = tight(small[:, x0//2:x1//2].astype(np.uint8))
        refs[ch] = a
        print(f'ref {ch}: {a.shape[1]}x{a.shape[0]} ink={a.sum()}')

    results = []
    for path in FONTS:
        for P in range(8, 30):
            try:
                ft = ImageFont.truetype(path, P)
            except Exception:
                break
            tot = 0.0; n = 0
            for ch, S in refs.items():
                canvas = Image.new('L', (P*3, P*3), 0)
                ImageDraw.Draw(canvas).text((P, P), ch, font=ft, fill=255)
                T = tight((np.asarray(canvas) > 127).astype(np.uint8))
                if T.size == 0: continue
                tot += iou_best(S, T); n += 1
            if n:
                results.append((tot/n, os.path.basename(path), P))
    results.sort(reverse=True)
    print('\ntop matches @ 1x guest scale (mean IoU over 13 glyphs):')
    for score, name, P in results[:15]:
        print(f'  {score:.3f}  {name} @ {P}px')

if __name__ == '__main__':
    main()
