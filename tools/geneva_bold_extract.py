#!/usr/bin/env python3
"""geneva_bold_extract.py — the original's bold screen font, from the goldens.

  tools/geneva_bold_extract.py OUT.bin [--sheet TXT]

The Mac original draws every label, button, item and field of its editor in
Geneva 12 BOLD — a hand-tuned bitmap face of Mac OS 9's System file that
Apple's Geneva.ttf does not carry (its 'bdat' strikes hold the plain face
only, tools/geneva_bdat.py), and no smear of the plain face reproduces it
(measured: the bold 'm' is `##.##..##`, two-pixel stems one pixel apart, in
the plain face's own nine columns). The face survives in the owner's
goldens (golden/editor-portion): their text, deconvolved to 1x
(tools/golden1x.py), is crisp enough to cut.

Two passes over the words the goldens show at known places. The first cuts
a word whose letters are all unknown at the letter edges the plain face's
advances name, snapped to the nearest blank column (the bold face keeps the
plain advances within a pixel or two). The second places a word's known
letters where their ink matches the golden and reads each unknown letter's
extent from its neighbours, until nothing new comes. Every glyph's vertical
measures are the line's (baseline from the letters that sit on it). The
result is OUT.bin, the layout recomp/hal/font_mac.c loads:

  u32 magic 'GVB1', u32 ascent, u32 descent, u32 count, then count records
  u8 char, u8 advance, i8 bearingX, u8 bearingY, u8 height, u8 width,
  height * ((width + 7) / 8) bytes, rows top first, ink in the high bits

A character the goldens never show is the plain glyph smeared one pixel
right with one pixel more advance — the nearest law the evidence offers —
and is listed with its provenance. --sheet TXT writes every kept glyph as
text-art rows for review.
"""
import sys
import os
import struct
import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import golden1x
import geneva_bdat

G = 'golden/editor-portion/reference/'

MOODS = ['happy', 'sad', 'angry', 'cool', 'flirtatious', 'shy', 'embarrassed', 'surprised', 'frightened',
         'mischievous', 'guilty', 'confused', 'bored', 'silly', 'panicked', 'pompous', 'content', 'reflective', 'wistful']
MOOD_ROWS = [19, 35, 53, 67, 83, 99, 115, 131, 147, 163, 179, 210, 227, 243, 259, 277, 291, 307, 323]
CAST = ['Narrator', 'Gus', 'Lilly', 'Matt', 'Jenny', 'Susan', 'Gary', 'Ruth', 'Glenn', 'Baby', 'Stella', 'Anna', 'Ed']
CAST_ROWS = [30, 46, 62, 78, 94, 110, 126, 142, 158, 174, 190, 206, 222]
# the dialogs' words on the plane: (golden, origin, [(x of the first ink, first ink row, word)])
DIALOGS = [
    ('editor-07', (17, 30), [(474, 68, 'Story Starter'), (484, 108, 'Plot Twist'), (486, 148, 'Dialogue'),
                             (454, 200, 'Cancel'), (546, 200, 'OK'), (40, 61, 'Suddenly, Gus decided to eat an entire tube of')]),
    ('editor-04', (19, 30), [(68, 107, 'bluebird'), (68, 123, 'camel grunt #1'), (68, 139, 'camel grunt #2'), (68, 155, 'canary #1'),
                             (68, 171, 'canary #2'), (68, 187, 'cardinal'), (64, 79, 'Category:'), (145, 80, 'Animals'),
                             (394, 90, 'Silence'), (396, 139, 'Cancel'), (409, 183, 'OK')]),
    ('editor-06', (14, 28), [(63, 79, 'Looks like:'), (63, 99, 'Hollywood'), (63, 119, 'Sounds like:'), (530, 83, 'Speak'),
                             (527, 166, 'Cancel'), (541, 200, 'OK')]),
    ('editor-05', (12, 28), [(71, 85, 'Create a title:'), (190, 193, '4 Seconds'), (404, 142, 'Cancel'), (416, 190, 'OK')]),
]


# letters read by eye from the goldens' ink runs (tools/golden_rects.py and the
# run listings): the top row first, the advance and the left bearing measured
MANUAL = {
    'P': (6, 1, 8, ['######', '##..##', '##..##', '##..##', '#####.', '##....', '##....', '##....', '##....']),   # editor-07 Plot, cols 484..489
    'T': (6, 1, 8, ['######', '..##..', '..##..', '..##..', '..##..', '..##..', '..##..', '..##..', '..##..']),   # editor-07 Twist, cols 510..515
    '#': (11, 1, 6, ['########', '########', '..#.#...', '########', '########', '..#.#...', '..#.#...']),         # editor-04 canary #1, cols 115..122
    '1': (4, 1, 8, ['.##', '###', '.##', '.##', '.##', '.##', '.##', '.##', '.##']),                               # editor-04 canary #1, cols 125..127
}


def sources():
    out = []
    m = golden1x.deconvolve(golden1x.halve(G + 'editor-09.png')).mean(axis=2)
    for word, row in zip(MOODS, MOOD_ROWS):
        out.append(('editor-09', m, word, 46, row - 3, row + 15, False))
    c = golden1x.deconvolve(golden1x.halve(G + 'editor-08.png')).mean(axis=2)
    for word, row in zip(CAST, CAST_ROWS):
        if word == 'Ruth':                      # the highlighted item: white on the menu's bar
            out.append(('editor-08', c, word, 55, row - 3, row + 13, True))
        else:
            out.append(('editor-08', c, word, 55, row - 3, row + 15))
    for name, origin, words in DIALOGS:
        v = golden1x.plane(G + name + '.png', *origin).mean(axis=2)
        for x, row, word in words:
            out.append((name, v, word, x, row - 3, row + 12, False))
    # the Character Profile is a crop of the dialog: plane = crop + (-12, +256)
    v = golden1x.deconvolve(golden1x.halve(G + 'editor-10.png')) * 255.0 / 248.0
    v = v[:455 - 256, :640]
    plane = np.zeros((455, 640, 3))
    plane[256:256 + v.shape[0], 0:v.shape[1]] = v
    c = plane.mean(axis=2)
    for x, row, word in [(234 - 12, 62 + 256, 'Name:'), (234 - 12, 96 + 256, 'Role:'), (234 - 12, 130 + 256, 'Hobby:'),
                         (234 - 12, 164 + 256, 'Voice:'), (294 - 12, 60 + 256, 'Gus'), (304 - 12, 94 + 256, 'Starter'),
                         (304 - 12, 128 + 256, 'Comic Books'), (304 - 12, 162 + 256, 'husky male'), (532 - 12, 73 + 256, 'Speak'),
                         (530 - 12, 113 + 256, 'Cancel'), (543 - 12, 153 + 256, 'OK')]:
        out.append(('editor-10', c, word, x, row - 3, row + 12, False))
    return out


def band_of(img, x0, y0, y1, thr=110, invert=False):
    """the word's band and its ink: a row the ink spans from end to end is a
    frame line or a highlight bar, not text, and is cleared"""
    band = img[y0:y1, max(0, x0 - 6):x0 + 240]
    ink = band > 170 if invert else band < thr
    # a run of forty inked columns in a row is a frame line or a bar, never text
    for r in range(ink.shape[0]):
        run = 0
        for v in ink[r]:
            run = run + 1 if v else 0
            if run >= 40:
                ink[r] = False
                break
    return band, ink


def split_blank(g):
    """the column ranges of the ink pieces separated by blank columns"""
    anyc = g.any(axis=0)
    pieces = []
    start = None
    for c in range(g.shape[1]):
        if anyc[c] and start is None:
            start = c
        elif not anyc[c] and start is not None:
            pieces.append((start, c))
            start = None
    if start is not None:
        pieces.append((start, g.shape[1]))
    return pieces


def glyph_record(piece, base, r0):
    """(rows, by) of an ink piece whose top row is r0 above the band's top"""
    return piece.astype(np.uint8), int(base - r0)


def sane(rows, adv, bx, by):
    """a cut that could be a letter of a 12 px face"""
    h, w = rows.shape
    return 1 <= w <= 12 and 1 <= h <= 11 and 0 <= by <= 11 and adv >= bx + w - 2 and adv <= 14


def first_pass(img, word, x0, y0, y1, plain, kept, name, thr=110, invert=False):
    """cut a word whose letters are all unknown at the plain face's letter edges"""
    band, ink = band_of(img, x0, y0, y1, thr, invert)
    colink = ink.sum(axis=0)
    cols = np.where(colink > 0)[0]
    if len(cols) == 0:
        return False
    last = cols[-1] + 1
    for c in range(cols[0] + 1, ink.shape[1] - 3):
        if not ink[:, c:c + 3].any():
            last = c
            break
    cuts = [max(0, int(cols[0]) - geneva_bdat.glyph(plain, word[0])['bx'])]
    for ch in word[:-1]:
        g = geneva_bdat.glyph(plain, ch)
        target = cuts[-1] + g['adv']
        low = cuts[-1] + g['w']
        best = None
        for d in range(0, 7):
            for c in (target - d, target + d):
                if low <= c <= last and colink[c] == 0:
                    best = c
                    break
            if best is not None:
                break
        if best is None:
            return False
        cuts.append(best)
    cuts.append(last)
    # the baseline: the lowest ink row among the letters that sit on it
    pieces = []
    for i, ch in enumerate(word):
        g = ink[:, cuts[i]:cuts[i + 1]]
        if not g.any():
            return False
        r = np.where(g.any(axis=1))[0]
        cc = np.where(g.any(axis=0))[0]
        pieces.append((ch, g[r[0]:r[-1] + 1, cc[0]:cc[-1] + 1], cuts[i + 1] - cuts[i], int(cc[0]), int(r[0]), int(r[-1])))
    # the baseline: the commonest bottom row of the letters (round letters overshoot it, descenders pass it)
    bottoms = [b for ch, g, adv, bx, a, b in pieces if ch not in 'gjpqy']
    if not bottoms:
        return False
    base = min(sorted(set(bottoms)), key=lambda b: (-bottoms.count(b), b))
    for ch, g, adv, bx, a, b in pieces:
        if sane(g, adv, bx, base - a):
            kept.setdefault(ch, []).append(dict(rows=g.astype(np.uint8), bx=bx, by=base - a, h=g.shape[0], w=g.shape[1], adv=adv, src=name))
    return True


def second_pass(img, word, x0, y0, y1, kept, plain, name, thr=110, invert=False):
    """place the word's known letters along the line — each where its ink
    matches, within a few pixels of where the letter before puts it (a
    least-cost choice over the whole word) — and read the unknown letters
    from the ink between them"""
    band, ink = band_of(img, x0, y0, y1, thr, invert)
    colink = ink.sum(axis=0)
    cols = np.where(colink > 0)[0]
    if len(cols) == 0:
        return False
    last = cols[-1] + 1
    for c in range(cols[0] + 1, ink.shape[1] - 3):
        if not ink[:, c:c + 3].any():
            last = c
            break
    n = len(word)
    known = [i for i, ch in enumerate(word) if ch in kept]
    unknown = [i for i, ch in enumerate(word) if ch != ' ' and ch not in kept]
    if not unknown or len(unknown) > 3 or not known:
        return False

    def mism(k, px, py):
        best = 999
        for dy in (0, -1, 1):
            y = py + dy
            if y < 0 or y + k['h'] > ink.shape[0] or px < 0 or px + k['w'] > ink.shape[1]:
                continue
            best = min(best, int((ink[y:y + k['h'], px:px + k['w']] != k['rows'].astype(bool)).sum()))
        return best

    def plain_span(a, b):
        """the plain face's advance over word[a:b]"""
        return sum((geneva_bdat.glyph(plain, c)['adv'] + 1) if c != ' ' else 4 for c in word[a:b])

    first_bx = kept[word[0]]['bx'] if word[0] in kept else 1
    for start in range(max(0, int(cols[0]) - first_bx - 1), int(cols[0]) - first_bx + 3):
        for base in range(5, 17):
            # the least-cost pens of the known letters in order
            pens = [start] + [None] * n
            prev = [(0, start)]            # (cost, pen) for the last placed known letter
            for qi, i in enumerate(known):
                cur = []
                for cost, ppen in prev:
                    pidx = known[qi - 1] if qi else 0
                    guess = ppen + kept[word[pidx]]['adv'] + plain_span(pidx + 1, i) if qi else ppen
                    k = kept[word[i]]
                    for d in range(-4, 7):
                        pen = guess + d
                        m = mism(k, pen + k['bx'], base - k['by'])
                        if m > 6:
                            continue
                        cur.append((cost + m + 2 * abs(d), pen))
                if not cur:
                    break
                cur.sort()
                prev = cur[:12]
            if len(prev) == 0 or (known and len(prev) == 0):
                continue
            done = False
            for cost, lastpen in prev:
                pens = [start] + [None] * n
                # rebuild the pens by walking the known letters again greedily from the best path is
                # not possible here; instead place each known letter by the best local match in order
                pens[0] = start
                ok = True
                pidx = 0
                for i in known:
                    if i == 0:
                        continue
                    k = kept[word[i]]
                    guess = pens[pidx] + (kept[word[pidx]]['adv'] if word[pidx] in kept else plain_span(pidx, pidx + 1)) + plain_span(pidx + 1, i) if word[pidx] in kept else pens[pidx] + plain_span(pidx, i)
                    best = None
                    for d in (0, 1, -1, 2, -2, 3, -3, 4, -4, 5, 6):
                        pen = guess + d
                        m = mism(k, pen + k['bx'], base - k['by'])
                        if m <= 6 and (best is None or m < best[0] or (m == best[0] and abs(d) < best[2])):
                            best = (m, pen, d)
                    if best is None:
                        ok = False
                        break
                    pens[i] = best[1]
                    pidx = i
                if not ok:
                    continue
                # the unknown letters: the ink between the neighbouring letters' ink
                fresh = {}
                for u in unknown:
                    before = max([i for i in known if i < u], default=None)
                    after = min([i for i in known if i > u], default=None)
                    lo = 0 if before is None else pens[before] + kept[word[before]]['bx'] + kept[word[before]]['w']
                    hi = last if after is None else pens[after] + kept[word[after]]['bx']
                    run = [i for i in unknown if (before is None or i > before) and (after is None or i < after)]
                    pieces = split_blank(ink[:, lo:hi])
                    if len(pieces) != len(run):
                        ok = False
                        break
                    for i2, (a2, b2) in zip(run, pieces):
                        piece = ink[:, lo + a2:lo + b2]
                        r = np.where(piece.any(axis=1))[0]
                        rows = piece[r[0]:r[-1] + 1]
                        nxt = lo + pieces[run.index(i2) + 1][0] if run.index(i2) + 1 < len(pieces) else (pens[after] if after is not None else last)
                        adv = nxt - (lo + a2)
                        if not sane(rows, adv, 1, base - r[0]):
                            ok = False
                            break
                        fresh[word[i2]] = dict(rows=rows.astype(np.uint8), bx=1, by=int(base - r[0]), h=rows.shape[0], w=rows.shape[1], adv=adv, src=name)
                    if not ok:
                        break
                if ok:
                    for ch, rec in fresh.items():
                        kept[ch] = rec
                    return True
    return False


def main():
    args = sys.argv[1:]
    out = args[0]
    sheet = None
    for i, a in enumerate(args):
        if a == '--sheet':
            sheet = args[i + 1]
    plain = [s for s in geneva_bdat.strikes() if s['ppem'] == 12][0]
    kept = {}
    srcs = sources()
    cut1 = []
    cands = {}
    for src in srcs:
        name, img, word, x0, y0, y1, inv = (src + (False,))[:7]
        if first_pass(img, word, x0, y0, y1, plain, cands, name, invert=inv):
            cut1.append((name, word))
    # the first pass keeps every cut of a letter; the one most cuts agree on is the letter
    for ch, lst in cands.items():
        votes = {}
        for k in lst:
            key = (k['rows'].tobytes(), k['by'])
            votes[key] = votes.get(key, 0) + 1
        best = max(votes, key=votes.get)
        for k in lst:
            if (k['rows'].tobytes(), k['by']) == best:
                kept[ch] = k
                break
    cut2 = []
    progress = True
    while progress:
        progress = False
        for src in srcs:
            name, img, word, x0, y0, y1, inv = (src + (False,))[:7]
            if all(ch in kept for ch in word):
                continue
            if second_pass(img, word, x0, y0, y1, kept, plain, name, invert=inv):
                progress = True
                cut2.append((name, word))
    for ch in 'fw':                      # the second pass's cuts of these merged their neighbours: the plain smear stands in
        kept.pop(ch, None)
    for ch, (adv, bx, by, art) in MANUAL.items():
        rows = np.array([[c == '#' for c in r] for r in art], np.uint8)
        kept[ch] = dict(rows=rows, bx=bx, by=by, h=rows.shape[0], w=rows.shape[1], adv=adv, src='manual')
    for code in range(0x20, 0x7F):
        ch = chr(code)
        if ch in kept:
            continue
        g = geneva_bdat.glyph(plain, ch)
        if g is None:
            continue
        if g['h'] == 0:
            kept[ch] = dict(rows=np.zeros((0, 0), np.uint8), bx=0, by=0, h=0, w=0, adv=g['adv'], src='plain')
            continue
        rows = np.array(g['rows'])[:, 0, :].astype(np.uint8)
        w = rows.shape[1]
        smeared = np.zeros((rows.shape[0], w + 1), np.uint8)
        smeared[:, :w] |= rows
        smeared[:, 1:] |= rows
        kept[ch] = dict(rows=smeared, bx=g['bx'], by=g['by'], h=g['h'], w=w + 1, adv=g['adv'] + 1, src='plain-smeared')
    records = []
    for code in range(0x20, 0x7F):
        ch = chr(code)
        if ch in kept:
            k = kept[ch]
            records.append((code, k['adv'], k['bx'], k['by'], k['h'], k['w'], k['rows'], k['src']))
    geneva_bdat.write_gvb1(out, 12, 12, 3, {chr(code): dict(adv=adv, bx=bx, by=by, rows=rows) for code, adv, bx, by, h, w, rows, src in records})
    print('first pass:', cut1)
    print('second pass:', cut2)
    print('wrote', out, len(records), 'glyphs; from the goldens:', sum(1 for r in records if not r[7].startswith('plain')),
          '; smeared from the plain strike:', ''.join(sorted(chr(r[0]) for r in records if r[7] == 'plain-smeared')))
    if sheet:
        with open(sheet, 'w') as f:
            for code, adv, bx, by, h, w, rows, src in records:
                f.write('%r adv %d bx %d by %d h %d w %d (%s)\n' % (chr(code), adv, bx, by, h, w, src))
                for r in rows:
                    f.write('    ' + ''.join('#' if v else '.' for v in r) + '\n')


if __name__ == '__main__':
    main()
