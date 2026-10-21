/*
 * SD06CD.CPP - MAIN16.DLL gid 0x1130 ord 39 @ 0x06cd - the cursor
 * detach (54 B, fn09) + tail28 vtable note
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 3 (2026-10-21). Byte evidence: /tmp/main16_ord39.bin
 * (1964 B, MD5 e08edeff8de3b28a611058ff7bd691b2), capstone CS_MODE_16,
 * base 0x11300000. Bytes [0x06cd,0x0703). NOT in the decomp -
 * byte-walked. App band, NON-EH.
 *
 * Flow: CHK(0) 0x06d9; if p->[0x1a] != -1 (cmp word es:[bx+0x1a],ff
 * ff; je 0x06ff 0x06e1-0x06e6): h(g[0x4f50], g[0x4f52], p->[0x1a])
 * add sp,6 0x06e8-0x06fc - the (gexpr-seg pair, cursor) release; the
 * two globals are the [0x4f50]/[0x4f52] far pair (the gExpr cell).
 *
 * tail28 [0x0790,0x07ac) (after fn10) = 7 far-pointer slots (6
 * fixup-masked dwords at 0x790/0x798/0x79c/0x7a0/0x7a4/0x7a8 + the
 * explicit NULL slot 0x794) + no pad - the class vtable/dispatch
 * table of this segment's object family; compiler-emitted.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far cursorDetach(void far *gexpr, WORD cursor);
                             /* 0x06e8-0x06fc (the [0x4f50] pair,
                              * p->[0x1a]) add sp,6 (?-name, masked) */

void far ScriptCursorDetach(void far *p)         /* fn09 */
{
    /* CHK(0) 0x06d9 */
    if (*(WORD far *)((char far *)p + 0x1a) != (WORD)-1)  /* 0x06e1 */
        cursorDetach(*(void far * far *)0x4f50,
                     *(WORD far *)((char far *)p + 0x1a));  /* 0x06e8 */
}
