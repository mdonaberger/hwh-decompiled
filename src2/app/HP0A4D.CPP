/*
 * HP0A4D.CPP - MAIN16.DLL gid 0x10f8 ord 32 @ 0x0a4d - the cell
 * query + instance dup (fn15, 201 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord32.bin,
 * base 0x10f80000.
 *
 * fn15 [0x0a4d,0x0b16) 201 B - CellDup(this, key, src, a): si = a
 *   [bp+0xe]; EH ON (cell [bp-0x18], ladder; the ax=seg/bx preload
 *   + lcall seg55:0 pair 0x0a64..0x0a6e - the -Vf registration);
 *   cell = CastCellGet(this+0x17, si) lcall SELF:0x1aab
 *   0x0a6f..0x0a84 -> [bp-0x28]; CallDup16(this, key, si) - nop +
 *   push cs + near call SELF:0xb16 (fn16) 0x0a94..0x0a99 (add sp,6;
 *   the shared-tail/inline-call row) -> di; p = FarAlloc(0x22)
 *   seg1:0x402a 0x0a9e..0x0aa5 -> [bp-6]; null skip; ladder 0xe:
 *   SubCopy(seg25:0xdd0)(p, di, [bp+0xa], src) 0x0ab7..0x0aca (add
 *   sp,0xc); gInstCount -= 3 0x0acd; ladder 6; return p via the
 *   [bp-0x30] dword shunt + OrdPut(seg5:0x95b)(cell, p)
 *   0x0aef..0x0b00; ax = di; [0x14] = [bp-0x24].
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a -> dx:ax */
extern void far * far CastCellGet(void far *tbl, LONG idx);
                             /* SELF:0x1aab (fn28) */
extern WORD far CallDup16(void far *tbl, void far *key, WORD idx);
                             /* SELF:0x0b16 (fn16, near-called) */
extern void far SubCopy25(void far *dst, WORD src, void far *a,
                          void far *b);
                             /* seg25:0x0dd0 (add sp,0xc) */
extern void far OrdPut5(void far *tbl, void far *key);
                             /* seg5:0x095b */

void far * far CellDup(void far *cast, void far *key, void far *src,
                       WORD a)
{
    void far *cell;                     /* [bp-0x28] */
    void far *p;                        /* [bp-6] */
    LONG tally;                         /* [bp-0x30] */
    register WORD di;
    register WORD si = a;

    cell = CastCellGet((char far *)cast + 0x17, si);   /* 0x0a6f */
    di = CallDup16(cast, key, si);      /* 0x0a95 near */
    p = FarAlloc(0x22);                 /* 0x0a9e */
    if (p != (void far *)0L) {
        SubCopy25(p, di, src, (char far *)cell);       /* 0x0ab7 */
        (*(LONG near *)0x10) -= 3;      /* 0x0acd */
    }
    OrdPut5(cell, p);                   /* 0x0afb */
    return p;                           /* ax = di path 0x0b03 */
}
