/*
 * HM07D1.CPP - MAIN16.DLL gid 0x10f8 ord 32 @ 0x07d1 - the sub-cell
 * scan with the fallback message build (fn12, 229 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord32.bin,
 * base 0x10f80000.
 *
 * fn12 [0x07d1,0x08b6) 229 B - CellScan(this, key, n): di = n
 *   [bp+0xa]; r = 0 [bp-6]; cell = CastCellGet(this+0x17, key)
 *   lcall SELF:0x1aab 0x07f0..0x0806 -> [bp-0xa]; loop si < count
 *   (jb 0x813): ent = ListFetch24(cell, si) 0x0813..0x082b; match
 *   es:[bx+0x12] == di 0x0833..0x083a? -> ent = ListFetch24(cell, si)
 *   AGAIN 0x083c..0x0853 -> [bp-6] + break 0x085c (the double-fetch
 *   compare-collapse row); miss -> si++.
 *   r == 0 -> the fallback: push 0,0,0,5, seg32:0x1897 (SELF OFF16
 *   pair - the literal far ptr to the 0x1897 cell), 0, di, &[bp-0xe]
 *   -> lcall seg54:0xe5b 0x088c..0x0891 (add sp,6 - the LONG-arg
 *   fastcall ABI); then MsgBuild([bp-0xe], seg20:0x1ce5 string)
 *   lcall seg55:0x18c9 0x0894..0x08a4 (add sp,0x1a - the 13-word
 *   ABI). return r.
 * NON-EH (no ladder in this fn).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far CastCellGet(void far *tbl, LONG idx);
                             /* SELF:0x1aab (fn28) */
extern void far * far ListFetch24(void far *lst, LONG idx);
                             /* seg24:0x0ec1 */
extern void far CellMsg54(void far *out, void far *lit, LONG z,
                          WORD n, void far *p);
                             /* seg54:0x0e5b (add sp,6 tail) */
extern void far MsgBuild55(void far *buf, void far *str);
                             /* seg55:0x18c9 (add sp,0x1a tail) */

#define CELL_LIT ((void far *)0x1897L)   /* = seg32:0x1897 (SELF) */
#define STR_1CE5 ((void far *)0x1ce5L)   /* = seg20:0x1ce5 (string) */

void far * far CellScan(void far *cast, WORD key, WORD n)
{
    void far *r;                        /* [bp-6] */
    void far *cell;                     /* [bp-0xa] */
    void far *ent;                      /* [bp-0xe..] */
    void far *out;                      /* [bp-0xf2] block */
    register WORD si;
    register WORD di = n;

    r = (void far *)0L;                 /* 0x07e8 */
    cell = CastCellGet((char far *)cast + 0x17, key);
    for (si = 0; si < *(LONG far *)((char far *)cell + 4); si++) {
        ent = ListFetch24(cell, si);    /* 0x0813 */
        if (*(WORD far *)((char far *)ent + 0x12) == di) {
            ent = ListFetch24(cell, si);          /* 0x083c */
            r = ent;                    /* 0x0856 */
            break;
        }
    }
    if (r == (void far *)0L) {          /* 0x086d */
        CellMsg54(&out, CELL_LIT, 0L, 5, (void far *)0L);
        (void)di;                       /* 0x088c */
        MsgBuild55(&out, STR_1CE5);     /* 0x0894 */
    }
    return r;                           /* 0x08a7 */
}
