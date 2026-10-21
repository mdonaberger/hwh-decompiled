/*
 * HK064A.CPP - MAIN16.DLL gid 0x10f8 ord 32 @ 0x064a - the dirty-bit
 * clear / any-dirty query pair (fns 8-9)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord32.bin,
 * base 0x10f80000.
 *
 * fn08 [0x064a,0x06e2) 152 B - CastClearDirty(this): CHK(0xc); double
 *   loop di < 5 x si < count: cell = CastCellGet(this+0x17, di)
 *   lcall SELF:0x1aab 0x0662..0x0677; ent = ListFetch(cell, si)
 *   lcall seg24:0xec1 0x0684..0x069b (add sp,8); null skip; ent->+0x16
 *   != 0 -> byte ptr [es:bx+0x14] = 0 0x06ab..0x06bf. NON-EH.
 * fn09 [0x06e2,0x078e) 172 B - CastAnyDirty(this) -> BYTE: same
 *   double loop; found = [bp-3] byte; reads byte ptr [es:bx+0x14]
 *   0x0752..0x075d (al=0 when ->+0x16 null 0x075f); or al,al je
 *   continue; found=1 0x0765 -> early tail; loop guard jl 0x6fe
 *   (0f 8c 7c ff - the 386-branch row) 0x077e. NON-EH.
 *
 * The +0x14 byte = the per-entry dirty flag; +0x16 = the entry's
 * payload pointer (the ord-24 entry layout law).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far CastCellGet(void far *tbl, LONG idx);
                             /* SELF:0x1aab (fn28) */
extern void far * far ListFetch24(void far *lst, LONG idx);
                             /* seg24:0x0ec1 */

void far CastClearDirty(void far *cast)
{
    register WORD di, si;
    void far *cell, *ent;

    for (di = 0; di < 5; di++) {        /* 0x065e..0x06d7 */
        cell = CastCellGet((char far *)cast + 0x17, di);
        for (si = 0; si < *(LONG far *)((char far *)cell + 4); si++) {
            ent = ListFetch24(cell, si);          /* 0x0684 */
            if (ent == (void far *)0L)            /* 0x06a4 */
                continue;
            if (*(LONG far *)((char far *)ent + 0x16) == 0L)
                continue;                         /* 0x06b4 */
            *(BYTE far *)((char far *)
                *(void far * far *)((char far *)ent + 0x16)
                + 0x14) = 0;                      /* 0x06b9 */
        }
    }
}

BYTE far CastAnyDirty(void far *cast)
{
    register WORD di, si;
    BYTE found;                         /* [bp-3] */
    void far *cell, *ent;

    found = 0;                          /* 0x06f6 */
    for (di = 0; di < 5; di++) {        /* 0x06fa..0x077e (0f 8c) */
        cell = CastCellGet((char far *)cast + 0x17, di);
        for (si = 0; si < *(LONG far *)((char far *)cell + 4); si++) {
            ent = ListFetch24(cell, si);          /* 0x0720 */
            if (ent == (void far *)0L)            /* 0x0740 */
                continue;
            if (*(LONG far *)((char far *)ent + 0x16) == 0L)
                continue;               /* al = 0 arm 0x075f -> je */
            if (*(BYTE far *)((char far *)
                *(void far * far *)((char far *)ent + 0x16)
                + 0x14) != 0) {         /* 0x0761 */
                found = 1;              /* 0x0765 */
                goto done;
            }
        }
    }
done:
    return found;                       /* 0x0782 */
}
