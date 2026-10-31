/*
 * EN08EA.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x08ea - ?Noop08ea
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000.
 *
 * Bytes 08ea-08fe (21 B). CENSUS CORRECTION: the DRAFT-10b8 span
 * [0x08ea,0x0947) 93 B is this EMPTY FUNCTION (zero-locals CHK(0)
 * 0x08f4-0x08fa, immediate retf 0x08fe - the seg-27 PoseNoop class
 * with the DGROUP head) + 72 B of EH DESCRIPTOR TABLES
 * [0x08ff,0x0947): the two 20-B function tables at 0x090d and 0x0931
 * (the DD0947/DC09E9 registration `mov bx` targets - `dc ff` = the
 * -0x24 park displacement, `06 00` = the disarm state, the last word
 * a self/selector chain) plus the shared-cell references. The tables
 * are compiler-emitted by the EH TU (DD0947 + DC09E9 compile -Vf, no
 * -Vs); they land in-band like seg-27's per-function blocks.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

void far Noop08ea(void)
{
    /* CHK(0): xor ax,ax @ 0x08f4; retf 0x08fe - the empty body */
}
