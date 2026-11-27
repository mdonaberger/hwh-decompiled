#!/usr/bin/env python3
"""svtran_difftest.py — measure recomp/hal/svtts_mac.c's SVTextToPhon against
the real svtran.dll.

tools/svtran_oracle.sh lifts the real translator and answers every input line
twice: through the lifted export, then through the app's stand-in. The two
buffers are not meant to be equal — the real one holds phonetic spellings, the
stand-in hands its words to hwh-tts, which does the spelling itself — so this
script compares what the two share, on the input class where that is the whole
contract (words of letters and MAIN16's ``{{usync N}}`` marks):

  * the answer in DX:AX (0, or 0xFFFF - bytes consumed when buf runs out);
  * buf empty exactly when the real one is;
  * one buffer field per word, the marks' fields verbatim and in place.

Lines with a stray brace (``{{`` that never closes, a lone ``{``) are compared
on the answer and emptiness only: the real translator strips braces from
inside a word in stages the stand-in does not carry. So are symbols and
digits, which it rewrites too ("#" → NAH4MBER, digits removed); read their
real law with tools/svtran_oracle.sh.

    python3 tools/svtran_difftest.py            # the built-in corpus
    python3 tools/svtran_difftest.py -v         # print every mismatch
"""
import os
import random
import re
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
WORDS = ("the", "day", "Susan", "had", "been", "dreading", "all", "year", "They",
         "were", "supposed", "to", "dissect", "frogs", "in", "her", "biology",
         "class", "However", "animal", "lover", "believes", "Today", "was")
# A command's spelling runs on with no separator ("/HEH5LOW" overwrites it):
# put the separator back before comparing fields.
ATTACHED = re.compile(r"(\{[^{}]*\})(?=\S)")


def corpus():
    """(name, text, whole) triples: fixed edge cases, then seeded chunks.
    whole = False compares the answer and emptiness only."""
    fixed = [
        ("empty", "", True),
        ("space", " ", True),
        ("spaces", "     ", True),
        ("tab", "\t", True),
        ("one word", "hello", True),
        ("One Word", "Hello World", True),
        ("lead space", " Hello World", True),
        ("trail space", "Hello World  ", True),
        ("MAIN16's first chunk",
         " {{usync 1}} Today was the day that Susan had been dreading all year.", True),
        ("two chunks",
         " {{usync 1}} They were supposed to dissect frogs. {{usync 1}}  However, "
         "{{usync 1}}  Susan is an animal lover.", True),
        ("mark only", " {{usync 1}} ", True),
        ("mark no space", "{{usync 1}}Hello", True),
        ("mark at end", "Hello {{usync 1}}", True),
        ("two marks", "{{usync 1}}{{usync 2}} Hello world", True),
        ("mark operand wide", " {{usync 65535}} Hello", True),
        ("upper mark", " {{USYNC 1}} Hello world", True),
        ("any keyword", " {{x}} Hello world", True),
        ("mixed case", "tOdAy WaS tHe DaY", True),
        ("tabs", "Today\twas\tthe day", True),
        ("long", " ".join(["dreading"] * 60), True),
        ("unterminated mark", " {{usync 1 Hello world", False),
        ("bare braces", "{{ Hello world", False),
        ("lone brace", "{ Hello world", False),
        ("brace inside a word", "x{{usync 1}} hello", False),
    ]
    rng = random.Random(1996)
    out = []
    for k in range(200):
        text, n = "", rng.randint(0, 12)
        for i in range(n):
            if i and rng.random() < 0.3:
                text += " {{usync %d}} " % rng.randint(1, 9)
            else:
                text += rng.choice((" ", "  ", "\t"))
            w = rng.choice(WORDS)
            text += w if rng.random() < 0.5 else w.lower()
        out.append(("random %d" % k, text, True))
    return fixed + out


def run(texts, size="0x2000"):
    env = dict(os.environ, SVTRAN_DIFFTEST="1")
    p = subprocess.run(["tools/svtran_oracle.sh", "1", size], cwd=ROOT, env=env,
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


def fields(buf):
    """The buffer's fields: its words, the leading separator dropped."""
    buf = ATTACHED.sub(r"\1 ", buf)
    if buf.startswith(" "):
        buf = buf[1:]
    return [f for f in buf.split(" ") if f]


def compare(real_ret, real_buf, shim_ret, shim_buf, whole):
    """The differences between one real answer and the stand-in's."""
    diffs = []
    if real_ret != shim_ret:
        diffs.append("answer %s vs %s" % (real_ret, shim_ret))
    if (real_buf == "") != (shim_buf == ""):
        diffs.append("empty %s vs %s" % (real_buf == "", shim_buf == ""))
    if not whole:
        return diffs
    rf, sf = fields(real_buf), fields(shim_buf)
    if len(rf) != len(sf):
        diffs.append("%d fields vs %d" % (len(rf), len(sf)))
    else:
        for i, (r, s) in enumerate(zip(rf, sf)):
            if (r.startswith("{") or s.startswith("{")) and r != s:
                diffs.append("field %d: %r vs %r" % (i, r, s))
    return diffs


def main():
    verbose = "-v" in sys.argv[1:]
    cases = corpus()
    pairs = run([t for _, t, _ in cases])
    bad = 0
    for (name, text, whole), (rr, rb, sr, sb) in zip(cases, pairs):
        diffs = compare(rr, rb, sr, sb, whole)
        if diffs:
            bad += 1
            if verbose or bad <= 25:
                print("MISMATCH %-22s %r\n   real %s %r\n   shim %s %r\n   %s"
                      % (name, text, rr, rb, sr, sb, "; ".join(diffs)))
    print("%d lines, %d agree (%d on fields and marks too), %d differ"
          % (len(cases), len(cases) - bad, sum(1 for _, _, w in cases if w) , bad))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
