#!/usr/bin/env python3
"""patch_tail_jumps.py - run guest jumps as tail calls.

ne_lift.py gives every guest basic block its own C function, and renders a
guest jump to another block as a plain call followed by return. The
compiler keeps that call nested (the return block restores registers, so it
is not a sibling call), which turns every guest loop into host recursion:
one host frame per iteration, with the guest stack standing still. A paint
loop in Hollywood High has been measured 840,000 frames deep, 75 MB of
host stack, overflowing the default 8 MB stack intermittently.

This patch (run after patch_nonlocal_jump.py) rewrites each direct transfer
that is a guest jump into a real tail call:

    { seg084_0267(cpu); return; }          ->  { recomp_jump_handoff();
                                                 __attribute__((musttail)) return seg084_0267(cpu); }

so the block jumped to reuses the transferring block's frame and the host
stack tracks the guest call depth, as in the original program. Guest calls
and returns are not direct: they push a return address and go through the
dispatcher, and stay as they are. recomp_jump_handoff() passes the
transferring function's jump point on to the block entered (see
recomp/hal/nonlocal_jump.h).

    python3 tools/lift/patch_tail_jumps.py --work work/recomp

Idempotent.
"""
import argparse
import os
import re
import sys

# a direct transfer with a jump's comment (never a call: those push and dispatch)
TRANSFER = re.compile(r'\{ (seg\d+_[0-9A-F]+)\(cpu\); return; \}( /\* (?:j[a-z]+|jmp|fall-through)\b[^*]*\*/)')
TAIL = r'{ recomp_jump_handoff(); __attribute__((musttail)) return \1(cpu); }\2'
# the same transfer as a function's last line, with no braces of its own
BARE = re.compile(r'^(    )(seg\d+_[0-9A-F]+)\(cpu\); return;(/\* fall-through \*/)$', re.M)
BARE_TAIL = r'\1recomp_jump_handoff(); __attribute__((musttail)) return \2(cpu);\3'


def patch_source(text):
    """returns (text, transfers rewritten)"""
    new, n = TRANSFER.subn(lambda m: TAIL.replace('\\1', m.group(1)).replace('\\2', m.group(2)), text)
    new, m = BARE.subn(BARE_TAIL, new)
    return new, n + m


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--work', default='work/recomp')
    args = ap.parse_args()
    src = os.path.join(args.work, 'src')

    total = 0
    for f in sorted(os.listdir(src)):
        if not re.fullmatch(r'seg\d+\.c', f):
            continue
        path = os.path.join(src, f)
        with open(path, errors='surrogateescape') as fh:
            text = fh.read()
        new, n = patch_source(text)
        if n:
            # written whole or not at all: a failed write must not leave a source truncated
            tmp = path + '.tailtmp'
            with open(tmp, 'w', errors='surrogateescape') as fh:
                fh.write(new)
            os.replace(tmp, path)
        total += n
    print(f'patch_tail_jumps: {total} guest jump(s) made tail calls')


if __name__ == '__main__':
    main()
