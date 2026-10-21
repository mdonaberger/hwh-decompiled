/*
 * HV1736.CPP - MAIN16.DLL gid 0x10f8 ord 32 @ 0x1736 - the dirty-set
 * walk (fn22, 152 B; the fn08 mirror that SETS the bit)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord32.bin,
 * base 0x10f80000.
 *
 * fn22 [0x1736,0x17ce) 152 B - CastSetDirty(this): CHK(0xc); the
 *   fn08 double loop (di<5 x si<count); ent->+0x16 != 0 -> byte ptr
 *   [es:bx+0x14] = 1 0x17a2..0x17ac (the SET variant; fn08 wrote 0).
 *   NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far CastCellGet(void far *tbl, LONG idx);
                             /* SELF:0x1aab (fn28) */
extern void far * far ListFetch24(void far *lst, LONG idx);
                             /* seg24:0x0ec1 */

void far CastSetDirty(void far *cast)
{
    register WORD di, si;
    void far *cell, *ent;

    for (di = 0; di < 5; di++) {        /* 0x174a..0x17c3 */
        cell = CastCellGet((char far *)cast + 0x17, di);
        for (si = 0; si < *(LONG far *)((char far *)cell + 4); si++) {
            ent = ListFetch24(cell, si);          /* 0x1770 */
            if (ent == (void far *)0L)            /* 0x1790 */
                continue;
            if (*(LONG far *)((char far *)ent + 0x16) == 0L)
                continue;                         /* 0x17a0 */
            *(BYTE far *)((char far *)
                *(void far * far *)((char far *)ent + 0x16)
                + 0x14) = 1;                      /* 0x17a5 */
        }
    }
}
