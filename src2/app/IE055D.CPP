/*
 * IE055D.CPP - MAIN16.DLL gid 0x1100 ord 33 @ 0x055d - the text-state
 * reset (fn18, 221 B; decomp-def prologue)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord33.bin,
 * base 0x11000000.
 *
 * fn18 [0x055d,0x063a) 221 B - TextFill(this): CHK(0); the LITERAL
 *   FIVE-GROUP sweep (the ord-31 fn06/fn07 unrolled-field law —
 *   EXPECTED to hold size; the OBJSIZE-GATE row): for each group g at
 *   +0x04/+0x08 (dwords = 0), +0x0c/0x0d (bytes = 1/0), +0x0e/+0x12
 *   (dwords = 0), repeating at +0x16..+0x35 with stride 0x12:
 *   +0x04 = 0, +0x08 = 0, [+0x0c] = 1, [+0x0d] = 0, +0x0e = 0,
 *   +0x12 = 0, [+0x16] = 1, [+0x17] = 0, +0x18 = 0, +0x1c = 0,
 *   [+0x20] = 1, [+0x21] = 0, +0x22 = 0, +0x26 = 0, [+0x2a] = 1,
 *   [+0x2b] = 0, +0x2c = 0, +0x30 = 0, [+0x34] = 1, [+0x35] = 0,
 *   +0x2c = 0, +0x30 = 0 (0x056e..0x0635 - the 22-store literal
 *   sweep, zero fixups). NON-EH.
 *   (decomp FUN_1100_055d.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

void far TextFill(void far *p)
{
    *(LONG far *)((char far *)p + 0x04) = 0;      /* 0x056e */
    *(LONG far *)((char far *)p + 0x08) = 0;      /* 0x057a */
    *(BYTE far *)((char far *)p + 0x0c) = 1;      /* 0x0586 */
    *(BYTE far *)((char far *)p + 0x0d) = 0;      /* 0x058e */
    *(LONG far *)((char far *)p + 0x0e) = 0;      /* 0x0596 */
    *(LONG far *)((char far *)p + 0x12) = 0;      /* 0x05a2 */
    *(BYTE far *)((char far *)p + 0x16) = 1;      /* 0x05ae */
    *(BYTE far *)((char far *)p + 0x17) = 0;      /* 0x05b6 */
    *(LONG far *)((char far *)p + 0x18) = 0;      /* 0x05be */
    *(LONG far *)((char far *)p + 0x1c) = 0;      /* 0x05ca */
    *(BYTE far *)((char far *)p + 0x20) = 1;      /* 0x05d6 */
    *(BYTE far *)((char far *)p + 0x21) = 0;      /* 0x05de */
    *(LONG far *)((char far *)p + 0x22) = 0;      /* 0x05e6 */
    *(LONG far *)((char far *)p + 0x26) = 0;      /* 0x05f2 */
    *(BYTE far *)((char far *)p + 0x2a) = 1;      /* 0x05fe */
    *(BYTE far *)((char far *)p + 0x2b) = 0;      /* 0x0606 */
    *(LONG far *)((char far *)p + 0x2c) = 0;      /* 0x060e */
    *(LONG far *)((char far *)p + 0x30) = 0;      /* 0x061a */
    *(BYTE far *)((char far *)p + 0x34) = 1;      /* 0x0626 */
    *(BYTE far *)((char far *)p + 0x35) = 0;      /* 0x062e */
}
