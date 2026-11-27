#!/usr/bin/env python3
"""svtran_difftest.py — the app's speech surface against the lifted translator.

tools/svtran_oracle.sh answers every input line three times: through the
lifted svtran.dll export directly ("real"), through the export HH16 calls
("shim": recomp/hal/svtts_mac.c -> svtran_text_to_phon -> the same lifted
code), and then prints what the sidecar is handed ("shimtext": the copy the
surface keeps of the guest's buffer). What this guards is the plumbing, and
it demands:

  * the guest's answer in DX:AX and the guest's buffer, byte for byte;
  * the sidecar's text equal to that buffer — never cut, whatever the length
    (HH16 asks the translator for 8192 bytes; the copy follows that size).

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
    """Input lines: fixed edge cases, every symbol, long buffers, random text."""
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
        "tOdAy WaS tHe DaY", "Today\twas\tthe day",
        # the play's own constructs
        "Blood! This counted as 20% of their final grade, and with a C minus in the class.",
        "I have 2 cats and 10 dogs.", "20th 20x b2b C++ $5.00 1,000 3.14 12, 13; 14?",
        "Mr. Smith, Dr. Jones, e.g., etc., U.S.A. 1996!", "Don't can't I'll we've it's well-known",
    ]
    for s in SYMBOLS:
        fixed += ["one%sstwo" % s, "one %s two" % s]
    # long buffers: "dreading" spells to 10 characters, 11 with its separator
    long = " ".join(["dreading"] * 300)                 # ~3300 spelled: past any small cap
    marked = " ".join((" {{usync 1}} " if k % 10 == 9 else " ") + "dreading" for k in range(300))
    overflow = " ".join(["dreading"] * 900)        # past HH16's 8192 bytes: the buffer-full answer
    fixed += [long, marked, overflow]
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


def run(texts, size="0x2000"):
    env = dict(os.environ, SVTRAN_DIFFTEST="1")
    p = subprocess.run(["tools/svtran_oracle.sh", "1", size], cwd=ROOT, env=env,
                       input="".join(t + "\n" for t in texts).encode("latin-1"),
                       stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, check=True)
    # each answer is one line: tag, answer, buffer; every input answers three
    # times: real, shim, shimtext
    rows = [l.split("\t") for l in p.stdout.decode("latin-1").splitlines()]
    triples = []
    for i in range(0, len(rows), 3):
        real, shim, text = rows[i], rows[i + 1], rows[i + 2]
        assert [real[0], shim[0], text[0]] == ["real", "shim", "shimtext"], (real, shim, text)
        triples.append((real[1], real[2], shim[1], shim[2], text[2]))
    return triples


def main():
    verbose = "-v" in sys.argv[1:]
    texts = corpus()
    triples = run(texts)
    bad = 0
    for text, (rr, rb, sr, sb, st) in zip(texts, triples):
        diffs = []
        if (rr, rb) != (sr, sb):
            diffs.append("the guest's answer or buffer differs")
        if st != rb:
            diffs.append("the sidecar's text differs from the buffer (%d vs %d characters)"
                         % (len(st), len(rb)))
        if diffs:
            bad += 1
            if verbose or bad <= 25:
                print("MISMATCH %r\n   %s\n   real %s %r\n   shim %s %r\n   text %r"
                      % (text[:80], "; ".join(diffs), rr, rb[:200], sr, sb[:200], st[:200]))
    print("%d lines, %d agree (the guest's answer and buffer, and the sidecar's text), %d differ"
          % (len(texts), len(texts) - bad, bad))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
