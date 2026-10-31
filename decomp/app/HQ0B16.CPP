/*
 * HQ0B16.CPP - MAIN16.DLL gid 0x10f8 ord 32 @ 0x0b16 - the cell count
 * getter + the +0x1a/+0x1e field mover (fns 16-17)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord32.bin,
 * base 0x10f80000.
 *
 * fn16 [0x0b16,0x0b56) 64 B - CellCount(this, key) -> LONG: CHK(4);
 *   cell = CastCellGet(this+0x17, key) lcall SELF:0x1aab
 *   0x0b28..0x0b3e -> [bp-6]; return es:[bx+4] dword 0x0b47..0x0b4f.
 *   NON-EH. (fn15's near-call target.)
 * fn17 [0x0b56,0x0b9f) 73 B - CellMove(this, ent): CHK(8); src =
 *   es:[bx+0x1a] dword (the +0x1a field of [bp+0xa]) 0x0b68..0x0b6f;
 *   CallGrow20(this, src) - nop + push cs + near call SELF:0x126d
 *   (fn20) 0x0b76..0x077b (add sp,8) -> [bp-6]; [bp+0xa]->+0x1e =
 *   result 0x0b8c..0x0b96. NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far CastCellGet(void far *tbl, LONG idx);
                             /* SELF:0x1aab (fn28) */
extern LONG far CallGrow20(void far *cast, LONG v);
                             /* SELF:0x126d (fn20, near-called) */

LONG far CellCount(void far *cast, WORD key)
{
    void far *cell;                     /* [bp-6] */

    cell = CastCellGet((char far *)cast + 0x17, key);  /* 0x0b28 */
    return *(LONG far *)((char far *)cell + 4);        /* 0x0b47 */
}

void far CellMove(void far *cast, void far *ent)
{
    LONG src;                           /* [bp-6] */

    src = *(LONG far *)((char far *)ent + 0x1a);       /* 0x0b68 */
    src = CallGrow20(cast, src);        /* 0x0b76 near */
    *(LONG far *)((char far *)ent + 0x1e) = src;       /* 0x0b8c */
}
