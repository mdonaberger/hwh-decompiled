#!/usr/bin/env python3
"""svtran_difftest.py — the app's SVTextToPhon against the lifted translator.

tools/svtran_oracle.sh answers every input line twice: through the lifted
svtran.dll export directly, and through the speech surface HH16 calls
(recomp/hal/svtts_mac.c -> svtran_text_to_phon -> the same lifted code). The
two must agree byte for byte — the answer in DX:AX and the whole buffer — so
what this guards is the plumbing: the guest's frame handed on, the DLL's
DGROUP loaded for the call, and what the sidecar is handed being what the
Win16 streamer would have read.

    python3 tools/svtran_difftest.py            # the built-in corpus
    python3 tools/svtran_difftest.py -v         # print every mismatch
"""
import os
import random
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
WORDS = ("the", "day", "Susan", "had", "been", "dreading", "all", "year", "They",
         "were", "supposed", "to", "dissect", "frogs", "in", "her", "biology",
         "class", "However", "animal", "lover", "believes", "Today", "was")
SYMBOLS = list("!\"#$%&'()*+,-./:;<=>?@[\\]^_`{|}~")


def corpus():
    """Input lines: fixed edge cases, every symbol, then seeded random text."""
    fixed = [
        "", " ", "     ", "\t", "hello", "Hello World", " Hello World", "Hello World  ",
        # MAIN16's chunks
        " {{usync 1}} Today was the day that Susan had been dreading all year.",
        " {{usync 1}} They were supposed to dissect frogs. {{usync 1}}  However, "
        "{{usync 1}}  Susan is an animal lover.",
        " {{usync 1}} ", "{{usync 1}}Hello", "Hello {{usync 1}}",
        "{{usync 1}}{{usync 2}} Hello world", " {{usync 65535}} Hello",
        " {{USYNC 1}} Hello world", " {{x}} Hello world", " {{ embed}} Hello world",
        " {{usync 1 Hello world", "{{ Hello world", "{ Hello world", "x{{usync 1}} hello",
        "{usync 1} hello", "{wordsync 1} hello", "a{b", "a}b", "}} hello", "{{}} hello",
        "tOdAy WaS tHe DaY", "Today\twas\tthe day", " ".join(["dreading"] * 60),
        # the play's own constructs
        "Blood! This counted as 20% of their final grade, and with a C minus in the class.",
        "I have 2 cats and 10 dogs.", "20th 20x b2b C++ $5.00 1,000 3.14 12, 13; 14?",
        "Mr. Smith, Dr. Jones, e.g., etc., U.S.A. 1996!", "Don't can't I'll we've it's well-known",
    ]
    for s in SYMBOLS:
        fixed += ["one%sstwo" % s, "one %s two" % s]
    rng = random.Random(1996)
    out = []
    for k in range(150):
        text, n = "", rng.randint(0, 12)
        for i in range(n):
            if i and rng.random() < 0.3:
                text += " {{usync %d}} " % rng.randint(1, 9)
            elif i and rng.random() < 0.15:
                text += " " + rng.choice(SYMBOLS) + rng.choice((" ", "", " "))
            else:
                text += rng.choice((" ", "  ", "\t"))
            w = rng.choice(WORDS)
            text += w if rng.random() < 0.5 else w.lower()
            if rng.random() < 0.1:
                text += rng.choice(".,!?;:0123456789")
        out.append(text)
    return fixed + out


def run(texts):
    env = dict(os.environ, SVTRAN_DIFFTEST="1")
    p = subprocess.run(["tools/svtran_oracle.sh", "1"], cwd=ROOT, env=env,
                       input="".join(t + "\n" for t in texts).encode("latin-1"),
                       stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, check=True)
    # each answer is one line: tag, answer, buffer
    rows = [l.split("\t") for l in p.stdout.decode("latin-1").splitlines()]
    pairs = []
    for i in range(0, len(rows), 2):
        real, shim = rows[i], rows[i + 1]
        assert real[0] == "real" and shim[0] == "shim", (real, shim)
        pairs.append((real[1], real[2], shim[1], shim[2]))
    return pairs


def main():
    verbose = "-v" in sys.argv[1:]
    texts = corpus()
    pairs = run(texts)
    bad = 0
    for text, (rr, rb, sr, sb) in zip(texts, pairs):
        if (rr, rb) != (sr, sb):
            bad += 1
            if verbose or bad <= 25:
                print("MISMATCH %r\n   real %s %r\n   shim %s %r" % (text, rr, rb, sr, sb))
    print("%d lines, %d agree byte for byte, %d differ" % (len(texts), len(texts) - bad, bad))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
