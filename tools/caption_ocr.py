#!/usr/bin/env python3
"""caption_ocr.py — read a golden session's caption band, frame by frame.

  tools/caption_ocr.py SESSION OUT.tsv

Every frame the session's manifest names (vm_manifest.tsv: frame, tick), its
caption band cropped and enlarged, read by macOS' Vision (tools/caption_ocr.mm,
compiled on first use into work/caption_ocr). OUT.tsv: `tick<TAB>text`. The
letters carry errors; the text is for pairing captions with the lifted app's
(tools/caption_schedule_ocr.py), not for reading.
"""
import os
import re
import subprocess
import sys
import tempfile

from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
# the golden's active content is the 1280x768 frame's (316,87,956,542); the
# caption band sits at y 278..322 of it, the EXIT sign past x 584
CROP = (316, 87 + 278, 316 + 584, 87 + 322)


def build():
    exe = os.path.join(ROOT, 'work', 'caption_ocr')
    src = os.path.join(HERE, 'caption_ocr.mm')
    if os.path.exists(exe) and os.path.getmtime(exe) >= os.path.getmtime(src):
        return exe
    os.makedirs(os.path.dirname(exe), exist_ok=True)
    subprocess.check_call(['clang', '-O1', '-fobjc-arc', '-o', exe, src,
                           '-framework', 'Foundation', '-framework', 'AppKit',
                           '-framework', 'Vision', '-lc++'])
    return exe


def main():
    session, out = sys.argv[1], sys.argv[2]
    frames = []
    for row in open(os.path.join(session, 'vm_manifest.tsv')):
        p = row.split()
        if len(p) >= 2 and p[1].isdigit():
            frames.append((int(p[1]), os.path.join(session, p[0])))
    frames.sort()
    exe = build()
    with tempfile.TemporaryDirectory() as tmp, open(out, 'w') as fo:
        names = []
        for tick, path in frames:
            name = os.path.join(tmp, 't%05d.png' % tick)
            Image.open(path).convert('RGB').crop(CROP).resize((1168, 88), Image.LANCZOS).save(name)
            names.append(name)
        texts = subprocess.check_output([exe] + names).decode('utf-8', 'replace').split('\n')
        by = {}
        for line in texts:
            if '\t' in line:
                f, t = line.split('\t', 1)
                by[os.path.basename(f)] = t.strip()
        for tick, _ in frames:
            fo.write('%d\t%s\n' % (tick, by.get('t%05d.png' % tick, '')))
    print('%s: %d frames read' % (out, len(frames)))


if __name__ == '__main__':
    main()
