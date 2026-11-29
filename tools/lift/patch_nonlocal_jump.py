#!/usr/bin/env python3
"""patch_nonlocal_jump.py - give a lifted tree the non-local jump.

Borland C++'s exception runtime ends its transfer into a catch block with a
stack switch and a far return: `mov sp, bx` (the catcher's saved SP), pops
back into the saved context, `retf` to the catch block. ne_lift.py renders
that RETF as a plain C `return`, so the target is lost and control falls
back into the thrower. This patch (run after ne_link.py and
patch_borland_eh.py) makes two mechanical changes to work/recomp/src:

  1. Every lifted function takes a host jump point at entry: a
     `RECOMP_JUMP_POINT(cpu);` line is written after its `RECOMP_ENTER`.
  2. The functions that switch the stack from a register and then far-return
     (found by their own lifted text, four in each copy of the runtime) end
     in `recomp_nonlocal_jump(cpu)` instead of the plain return.

It also adds the include of the mechanism's header to segments.h. The
mechanism itself lives in the port (recomp/hal/nonlocal_jump.[ch]); see
there for how a jump finds the frame that owns the catch block.

    python3 tools/lift/patch_nonlocal_jump.py --work work/recomp

Idempotent.
"""
import argparse
import os
import re
import sys

ENTER = re.compile(r'^(\s*)RECOMP_ENTER\("(seg\d+_[0-9A-F]+)"\);[ \t]*(/\*.*?\*/)?[ \t]*$', re.M)
HEAD = re.compile(r'(?m)^void (seg\d+_[0-9A-F]+)\(CPU \*cpu\)\n\{\n')
POINT_LINE = 'RECOMP_JUMP_POINT(cpu);'
SWITCH = 'cpu->sp = (uint16_t)(cpu->bx);           /* mov sp, bx */'
RETF = re.compile(r'cpu->sp \+= 4; return;[ \t]*/\* retf \*/(\s*\}\s*)$')
JUMP_RETURN = 'recomp_nonlocal_jump(cpu); return;      /* the far return into the switched context */'
INCLUDE = '#include "../../../recomp/hal/nonlocal_jump.h"'


def patch_source(text):
    """returns (text, jump points added, non-local jumps rewritten)"""
    n_points = 0

    def add_point(m):
        nonlocal n_points
        indent, name, comment = m.group(1), m.group(2), m.group(3)
        following = text[m.end():m.end() + 60].lstrip()
        if following.startswith(POINT_LINE):
            return m.group(0)
        n_points += 1
        return f'{indent}RECOMP_ENTER("{name}");{(" " + comment) if comment else ""}\n{indent}{POINT_LINE}'

    text = ENTER.sub(add_point, text)

    # each function runs from its head to the next head (or the end of the file)
    heads = list(HEAD.finditer(text))
    bounds = [(h.start(), h.group(1)) for h in heads]
    n_jumps = 0
    for k, (start, name) in enumerate(bounds):
        end = bounds[k + 1][0] if k + 1 < len(bounds) else len(text)
        body = text[start:end]
        if SWITCH not in body or 'recomp_nonlocal_jump(cpu);' in body:
            continue
        new, count = RETF.subn(lambda m: JUMP_RETURN + m.group(1), body)
        if count != 1:
            sys.exit(f'patch_nonlocal_jump: {name} switches the stack but does not end in one RETF')
        text = text[:start] + new + text[end:]
        for j in range(k + 1, len(bounds)):      # the rewrite changed the text after this function
            bounds[j] = (bounds[j][0] + len(new) - len(body), bounds[j][1])
        n_jumps += 1
    return text, n_points, n_jumps


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--work', default='work/recomp')
    args = ap.parse_args()
    src = os.path.join(args.work, 'src')

    points = jumps = 0
    for f in sorted(os.listdir(src)):
        if not re.fullmatch(r'seg\d+\.c', f):
            continue
        path = os.path.join(src, f)
        with open(path, errors='surrogateescape') as fh:
            text = fh.read()
        new, p, j = patch_source(text)
        if p or j:
            with open(path, 'w', errors='surrogateescape') as fh:
                fh.write(new)
        points += p
        jumps += j
        if j:
            print(f'  {f}: {j} non-local jump(s)')

    seg_h = os.path.join(args.work, 'runtime', 'segments.h')
    with open(seg_h, errors='surrogateescape') as fh:
        text = fh.read()
    if INCLUDE not in text:
        text = text.replace('#include "runtime_api.h"', '#include "runtime_api.h"\n' + INCLUDE, 1)
        with open(seg_h, 'w', errors='surrogateescape') as fh:
            fh.write(text)
        print('  runtime/segments.h: include added')

    print(f'patch_nonlocal_jump: {points} jump point(s) added, {jumps} non-local jump(s)')


if __name__ == '__main__':
    main()
