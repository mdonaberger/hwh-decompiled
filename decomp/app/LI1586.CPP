/*
 * LI1586.CPP - MAIN16.DLL gid 0x1128 ord 38 @ 0x1586 - the item
 * accessors (4 functions, 0x1586..0x162d)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 3 (2026-10-21). Byte evidence: /tmp/main16_ord38.bin
 * (6947 B, MD5 ff3d367806f36c7f49224855847bdc6c), capstone CS_MODE_16,
 * base 0x11280000.
 *
 * Per-function census:
 *   56 [0x1586,0x15be)  56 ListItem   decomp FUN_1128_1586 (CHK(4)
 *      0x1590; movsx arg 0x1598; (this+0x20, (long)a) add sp,8
 *      0x15a1-0x15b4; returns the node)
 *   57 [0x15be,0x15dc)  30 VarTypeGet  decomp FUN_1128_15be (return
 *      this+0xe as dx:ax 0x15cf-0x15d5 - decomp renders `param + 0xe`)
 *   58 [0x15dc,0x15f8)  28 ListCount   decomp FUN_1128_15dc (return
 *      *(WORD*)(this+0x1e) 0x15ed-0x15f4)
 *   59 [0x15f8,0x162d)  53 ListWord   decomp FUN_1128_15f8 (CHK(0)
 *      0x1602; movsx arg 0x1609; (this+0x30, (long)a) add sp,8
 *      0x160e-0x161a; return *item (es:[bx] word) 0x1626)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far listAt20(void far *lst, LONG idx);
                             /* the (this+0x20, movsx idx) add sp,8
                              * fetch 0x15a1-0x15b4 (masked) */
extern void far * far listAt30(void far *lst, LONG idx);
                             /* the (this+0x30, movsx idx) add sp,8
                              * fetch 0x160e-0x161a (masked) */

void far * far ListItem(void far *p, int a)      /* fn56, FUN_1128_1586 */
{
    LONG idx;  /* [bp-6] */
    /* CHK(4) 0x1590 */
    idx = (LONG)a;                               /* 0x1598 movsx */
    return listAt20((char far *)p + 0x20, idx);  /* 0x15a1 */
}

void far * far VarTypeGet(void far *p)  /* fn57, FUN_1128_15be */
{
    /* CHK(0) 0x15ca; return p+0xe (dx:ax) 0x15cf-0x15d5 */
    return (void far *)((char far *)p + 0xe);
}

WORD far ListCount(void far *p)         /* fn58, FUN_1128_15dc */
{
    /* CHK(0) 0x15e8; return *(WORD far*)(p+0x1e) 0x15ed */
    return *(WORD far *)((char far *)p + 0x1e);
}

WORD far ListWord(void far *p, int a)   /* fn59, FUN_1128_15f8 */
{
    void far *item;  /* via FUN_1128_1821 (decomp: ListBoundsCheck) */
    LONG idx;
    /* CHK(0) 0x1602 */
    idx = (LONG)a;                               /* 0x1609 movsx */
    item = listAt30((char far *)p + 0x30, idx);  /* 0x160e */
    return *(WORD far *)item;                    /* 0x1626 */
}
