/*
 * HN08B6.CPP - MAIN16.DLL gid 0x10f8 ord 32 @ 0x08b6 - the dirty
 * scan + flush (fn13, 194 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord32.bin,
 * base 0x10f80000.
 *
 * fn13 [0x08b6,0x0978) 194 B - CastFlushDirty(this): CHK(0xc); the
 *   fn09 double loop (di<5 x si<count); reads byte [es:bx+0x14]
 *   0x0923..0x0932 (al=0 when ->+0x16 null 0x0930); or al,al je
 *   continue; HIT: push si, di, ds:0x2200 -> vcall [0x4f0c]+0x54c
 *   0x0936..0x0945 (add sp,8) - the APIVTBL slot law (the flush
 *   callback); loop tail jl 0x8cf (0f 8c 70 ff - 386-branch row);
 *   tail: push ds:0x221d -> vcall [0x4f0c]+0x54c 0x095f..0x096c
 *   (add sp,4). NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far CastCellGet(void far *tbl, LONG idx);
                             /* SELF:0x1aab (fn28) */
extern void far * far ListFetch24(void far *lst, LONG idx);
                             /* seg24:0x0ec1 */
extern void far * far ApiVtbl(void);
                             /* the [0x4f0c] APIVTBL fetch */
#define FLUSH_SLOT 0x54c                /* the +0x54c slot (roll4 law) */
#define DG_FLUSH_A ((void far *)0x2200L) /* ds:0x2200 arg cell */
#define DG_FLUSH_B ((void far *)0x221dL) /* ds:0x221d tail cell */

void far CastFlushDirty(void far *cast)
{
    register WORD di, si;
    void far *cell, *ent;
    void far *vt;

    for (di = 0; di < 5; di++) {        /* 0x08ca..0x095b (0f 8c) */
        cell = CastCellGet((char far *)cast + 0x17, di);
        for (si = 0; si < *(LONG far *)((char far *)cell + 4); si++) {
            ent = ListFetch24(cell, si);          /* 0x08f1 */
            if (ent == (void far *)0L)            /* 0x0911 */
                continue;
            if (*(LONG far *)((char far *)ent + 0x16) == 0L)
                continue;               /* al = 0 arm 0x0930 -> je */
            if (*(BYTE far *)((char far *)
                *(void far * far *)((char far *)ent + 0x16)
                + 0x14) == 0)           /* 0x0932 */
                continue;
            vt = ApiVtbl();             /* 0x093c */
            ((void(far *)(WORD, WORD, void far *))
                *(void far * far *)((char far *)vt + FLUSH_SLOT))
                (si, di, DG_FLUSH_A);            /* 0x0940 */
        }
    }
    vt = ApiVtbl();                     /* 0x0963 */
    ((void(far *)(void far *))
        *(void far * far *)((char far *)vt + FLUSH_SLOT))
        (DG_FLUSH_B);                    /* 0x0967 */
}
