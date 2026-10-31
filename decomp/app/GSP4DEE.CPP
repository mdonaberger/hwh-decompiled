/*
 * GSP4DEE.CPP — HH16.EXE seg 41 (gid 0x1140), the draw-object/RTL tail
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-3 draft — the six DGROUP-slot exchange stubs @ 1140:0xa2d..0xacb
 * (P3 census rows ?Fn0a2d/0a4a/0a67/0a84/0aa1/0acb). One COMBINED file:
 * the six are mechanically identical 29-42 B shims on six consecutive
 * 2-byte DGROUP slots (0x4dee..0x4df8); one file per stub would be pure
 * ceremony, so they share the header + typedefs here. Documented choice.
 *
 *   spans   0xa2d (29 B) / 0xa4a (29 B) / 0xa67 (29 B) / 0xa84 (29 B) /
 *           0xaa1 (42 B) / 0xacb (29 B)
 *   bytes:  /tmp/hh16_1140.bin  (capstone CS_ARCH_X86 CS_MODE_16, base
 *           0x11400000); offsets below are segment-relative file offsets
 *   census: src2/target/p3-census-2026-10-20.md §1140 (29-42 B, "a1/a3
 *           XX 4d on DGROUP slots 0x4dee-0x4df8")
 *
 * These are HH16.EXE copies (Ghidra defined no bodies here — no decomp
 * twin in hh16_raw.c); the raw bytes are the ground truth.
 *
 * SHAPE (all six, byte-cited): each is a far function (retf) that takes
 * ONE WORD param and EXCHANGES it into a DGROUP slot, returning the
 * previous slot value. The census's "getter/setter" label is a
 * half-read: the body reads the old value FIRST (a1 imm16), saves it to
 * the local ([bp-2]), writes the incoming param to the slot (a3 imm16),
 * then reloads and returns the saved old. So it is set-and-return-old,
 * not a pure getter.
 *
 *   0xa2d: 45 55 8b ec 83 ec 02 56 57 | a1 ee 4d 89 46 fe | 8b 46 06
 *          a3 ee 4d | 8b 46 fe | 5f 5e c9 4d cb
 *         = push si/di; sub sp,2 (one WORD local); mov ax,[0x4dee]
 *           (a1 ee 4d = near DGROUP read); mov [bp-2],ax; mov ax,[bp+6]
 *           (the param); mov [0x4dee],ax (a3 ee 4d = near DGROUP write);
 *           mov ax,[bp-2]; return ax.  -> exchange slot 0x4dee.
 *
 * The 0x4dee/0x4df0/0x4df2/0x4df4/0x4df8 stubs are byte-identical except
 * the immediate: 0xa4a reads/writes 0x4df0 (a1 f0 4d / a3 f0 4d),
 * 0xa67 -> 0x4df2, 0xa84 -> 0x4df4, 0xacb -> 0x4df8.
 *
 * FLAG (0xaa1 / slot 0x4df6, 42 B): the same exchange PLUS a clamp.
 *   0xab3: 83 3e f6 4d 00   cmp word [0x4df6], 0
 *   0xab9: 75 06            jne +6 (skip)
 *   0xabd: c7 06 f6 4d 01 00 mov word [0x4df6], 1
 *  i.e. after storing the param, if the slot is 0 force it to 1 — a
 *  "never-zero" slot (a count/index that must stay >= 1). Bytes win:
 *  the clamp is real, not a decomp artifact.
 *
 * Near-cast idiom: the seg-27 family reads DGROUP words as
 * *(WORD near *)<hard-off> (ss/ds-relative); that is exactly the a1/a3
 * imm16 the bytes show. No windows.h; minimal typedefs.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;

/* One DGROUP slot, near-cast (the a1/a3 imm16 form). The six slots are
 * a consecutive 6-word block at DGROUP:0x4dee..0x4df8. */

/* Xchg4DEE @ 1140:0xa2d (?Fn0a2d) — exchange DGROUP:0x4dee, return old. */
WORD far Xchg4DEE(WORD v)
{
    WORD old;
    old        = *(WORD near *)0x4dee;
    *(WORD near *)0x4dee = v;
    return old;
}

/* Xchg4DF0 @ 1140:0xa4a (?Fn0a4a) — exchange DGROUP:0x4df0, return old. */
WORD far Xchg4DF0(WORD v)
{
    WORD old;
    old        = *(WORD near *)0x4df0;
    *(WORD near *)0x4df0 = v;
    return old;
}

/* Xchg4DF2 @ 1140:0xa67 (?Fn0a67) — exchange DGROUP:0x4df2, return old. */
WORD far Xchg4DF2(WORD v)
{
    WORD old;
    old        = *(WORD near *)0x4df2;
    *(WORD near *)0x4df2 = v;
    return old;
}

/* Xchg4DF4 @ 1140:0xa84 (?Fn0a84) — exchange DGROUP:0x4df4, return old. */
WORD far Xchg4DF4(WORD v)
{
    WORD old;
    old        = *(WORD near *)0x4df4;
    *(WORD near *)0x4df4 = v;
    return old;
}

/* Xchg4DF6 @ 1140:0xaa1 (?Fn0a61..0xaa1; census ?Fn0aa1) — exchange
 * DGROUP:0x4df6 with the never-zero clamp (0 -> 1), return old. */
WORD far Xchg4DF6(WORD v)
{
    WORD old;
    old        = *(WORD near *)0x4df6;
    *(WORD near *)0x4df6 = v;
    if (*(WORD near *)0x4df6 == 0)
        *(WORD near *)0x4df6 = 1;
    return old;
}

/* Xchg4DF8 @ 1140:0xacb (?Fn0acb) — exchange DGROUP:0x4df8, return old. */
WORD far Xchg4DF8(WORD v)
{
    WORD old;
    old        = *(WORD near *)0x4df8;
    *(WORD near *)0x4df8 = v;
    return old;
}
