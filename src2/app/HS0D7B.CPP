/*
 * HS0D7B.CPP - MAIN16.DLL gid 0x10f8 ord 32 @ 0x0d7b - the block
 * carve importer (fn19, 1230 B — the segment's largest body)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord32.bin,
 * base 0x10f80000.
 *
 * fn19 [0x0d7b,0x1249) 1230 B - CastCarve(this, v LONG): CHK(0x7c);
 *   EH ON (cell [bp-0x1c], states 6/0xe/0x16/0x1e; the ax=seg/bx
 *   pair + lcall seg55:0 0x0d8e..0x0d98). this->+0x23 = v
 *   0x0d99..0x0da0; vcall es:[bx+0x27]+4 (the +0x27 object's
 *   release slot) 0x0da5..0x0dba (add sp,4); p = FarAlloc(0xc)
 *   seg1:0x402a 0x0dbd..0x0dc7 -> [bp-6]; ladder 0xe: SubFill
 *   (SELF:0x17ce fn23 near via nop+push cs) (v-0x80, 0x80, p)
 *   0x0dd6..0x0df5 (add sp,0xc); gInstCount -= 2 0x0df8; ladder 6;
 *   OrdPut(seg5:0x95b)(this+0x27, p) 0x0e12..0x0e27.
 *   OUTER si<5: cell = CastCellGet(this+0x17, si) 0x0e2f..0x0e44 ->
 *   [bp-0x40]; INNER j<count (0f 87 23 fd ja 0xe58): ent =
 *   ListFetch24(cell, j) 0x0e58..0x0e6f -> [bp-0x44]; null skip
 *   (0f 84 a0 02 - 386-branch row); ent->+0x10 == 0 -> ent->+0x1e =
 *   -1 0x0e81..0x0ea2, next.
 *   K-LOOP k<this->+0x2b (0f 87 6a fe): rec = ListFetch24(this+
 *   0x27, k) 0x0ebc..0x0ed7 -> [bp-0x62]; r8 = rec->+8 [bp-0x6a];
 *   e1e = ent->+0x1e [bp-0x6e]; rend = r8+rec->+4-1 [bp-0x72];
 *   eend = e1e+ent->+0x1a-1 [bp-0x76]; e1e < r8 (0f 8c 0e 01) or
 *   eend > rend (0f 8f 02 01) -> next k.
 *   FOUR LITERAL ARMS (the RP0667 no-factoring law):
 *   (a) exact (e1e==r8 && eend==rend): Remove(seg5:0xaa1)(this+
 *       0x27, k) 0x0f50..0x0f6b;
 *   (b) head (e1e==r8): rec->+4 -= ent->+0x1a; rec->+8 += ent->
 *       +0x1a 0x0f70..0x0f8f; Remove(..k) 0x0f90..0x0fab; keep=rec
 *       0x0fae..0x0fb2;
 *   (c) tail (eend==rend): rec->+4 -= ent->+0x1a 0x0fb9..0x0fd3;
 *   (d) middle: rec->+4 = e1e - r8 0x0fd5..0x0fe4; p2 = FarAlloc
 *       (0xc) 0x0fe5..0x0ff2; ladder 0x1e: SubFill(eend+1, rend-
 *       eend, p2) near fn23 0x0ffe..0x101b; gInstCount -= 2; ladder
 *       0x16; keep = p2 0x102c..0x1035.
 *   found [bp-0x4d] = 1 0x1038; k-loop continue.
 *   !found -> ErrBuild(seg29:0x1963)(ds:0x2263) 0x1058..0x1064 ->
 *   tail. keep != 0 (0f 84 b1 00): SORT-INSERT loop: compare key of
 *   slot k vs keep->+8 (0f 8e jle 0x10d9); seg5:0x9c9 insert 3-far
 *   0x10bb..0x10d4 (add sp,0xc); tail: seg5:0x95b 0x1101..0x1116;
 *   keep = 0 0x1119.
 *   FINAL ORDER PASS [0x113d,0x1238): bubble j: slot[j].+4 vs
 *   slot[j+1].+4 (0f 8e 84 00 jle 0x1224); Remove(this+0x27, j)
 *   seg5:0xaa1 0x11a8..0x11bb; tail/j+1 >= count -> seg5:0x95b
 *   0x11dc..0x11f1 else seg5:0x9c9 0x1208..0x1221.
 * NON-EH bodies aside from the [bp-0x1c] ladder arms. EH band.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a -> dx:ax */
extern void far * far CastCellGet(void far *tbl, LONG idx);
                             /* SELF:0x1aab (fn28) */
extern void far * far ListFetch24(void far *lst, LONG idx);
                             /* seg24:0x0ec1 */
extern void far SubFill23(LONG start, LONG len, void far *p);
                             /* SELF:0x17ce (fn23, near-called) */
extern void far OrdPut5(void far *tbl, void far *key);
                             /* seg5:0x095b */
extern void far Remove5(void far *lst, LONG idx);
                             /* seg5:0x0aa1 */
extern void far Insert5(void far *lst, LONG idx, void far *key);
                             /* seg5:0x09c9 (add sp,0xc) */
extern void far ErrBuild29(void far *cell);
                             /* seg29:0x1963 */

#define DG_2263 ((void far *)0x2263L)  /* ds:0x2263 */

void far CastCarve(void far *cast, LONG v)
{
    void far *p;                        /* [bp-6] */
    void far *p2;                       /* [bp-0xa] */
    void far *cell;                     /* [bp-0x40] */
    void far *ent;                      /* [bp-0x44] */
    void far *rec;                      /* [bp-0x62] */
    void far *keep;                     /* [bp-0x4c] */
    BYTE found;                         /* [bp-0x4d] */
    LONG r8, e1e, rend, eend;
    register WORD si, j, k;

    *(LONG far *)((char far *)cast + 0x23) = v;        /* 0x0d99 */
    ((void(far *)(void far *))
        *(void far * far *)
        *(void far * far *)((char far *)cast + 0x27))
        ((char far *)cast + 0x27);      /* 0x0daf vcall +4 */
    p = FarAlloc(0xc);                  /* 0x0dbd */
    if (p != (void far *)0L) {
        SubFill23(v - 0x80, 0x80, p);   /* 0x0dd6 near */
        (*(LONG near *)0x10) -= 2;      /* 0x0df8 */
    }
    OrdPut5((char far *)cast + 0x27, p);          /* 0x0e12 */
    for (si = 0; si < 5; si++) {        /* 0x0e2a..0x1139 */
        cell = CastCellGet((char far *)cast + 0x17, si);
        for (j = 0; j < *(LONG far *)((char far *)cell + 4); j++) {
            ent = ListFetch24(cell, j); /* 0x0e58 */
            if (ent == (void far *)0L)  /* 0x0e78 (0f 84) */
                goto next_j;
            if (*(LONG far *)((char far *)ent + 0x10) == 0) {
                *(LONG far *)((char far *)ent + 0x1e) = -1L;
                goto next_j;            /* 0x0e96 */
            }
            keep = (void far *)0L;      /* 0x0ea5 */
            found = 0;                  /* 0x0ead */
            for (k = 0; k < *(LONG far *)((char far *)cast + 0x2b);
                 k++) {                 /* 0x0eb1..0x104e */
                rec = ListFetch24((char far *)cast + 0x27, k);
                r8 = *(LONG far *)((char far *)rec + 8);
                e1e = *(LONG far *)((char far *)ent + 0x1e);
                rend = r8 + *(LONG far *)((char far *)rec + 4) - 1;
                eend = e1e
                     + *(LONG far *)((char far *)ent + 0x1a) - 1;
                if (e1e < r8 || eend > rend)      /* 0x0f24/0x0f30 */
                    continue;
                if (e1e == r8) {        /* 0x0f3c */
                    if (eend == rend) {           /* 0x0f46 */
                        Remove5((char far *)cast + 0x27, k);
                        continue;     /* 0x0f6e */
                    }
                    *(LONG far *)((char far *)rec + 4) -=
                        *(LONG far *)((char far *)ent + 0x1a);
                    *(LONG far *)((char far *)rec + 8) +=
                        *(LONG far *)((char far *)ent + 0x1a);
                    Remove5((char far *)cast + 0x27, k);
                    keep = rec;       /* 0x0fae */
                } else if (eend == rend) {        /* 0x0fb9 */
                    *(LONG far *)((char far *)rec + 4) -=
                        *(LONG far *)((char far *)ent + 0x1a);
                } else {                /* 0x0fd5 */
                    *(LONG far *)((char far *)rec + 4) = e1e - r8;
                    p2 = FarAlloc(0xc); /* 0x0fe5 */
                    if (p2 != (void far *)0L) {
                        SubFill23(eend + 1, rend - eend, p2);
                        (*(LONG near *)0x10) -= 2;    /* 0x101e */
                    }
                    keep = p2;          /* 0x102c */
                }
                found = 1;              /* 0x1038 */
            }
            if (!found) {               /* 0x1052 */
                ErrBuild29(DG_2263);    /* 0x1058 */
                goto next_j;
            }
            if (keep != (void far *)0L) {         /* 0x1067 */
                for (k = 0; k < *(LONG far *)((char far *)cast + 0x2b);
                     k++) {             /* 0x1070..0x10e9 */
                    if (*(LONG far *)((char far *)
                        ListFetch24((char far *)cast + 0x27, k) + 8)
                        > *(LONG far *)((char far *)keep + 8)) {
                        Insert5((char far *)cast + 0x27, k, keep);
                        break;          /* 0x10bb */
                    }
                }
                if (k >= *(LONG far *)((char far *)cast + 0x2b))
                    OrdPut5((char far *)cast + 0x27, keep);
                keep = (void far *)0L;  /* 0x1119 */
            }
next_j:     ;
        }
    }
    /* the final order pass 0x113d..0x1236 */
    for (k = 0; (LONG)k < *(LONG far *)((char far *)cast + 0x2b) - 1;
         k++) {
        if (*(LONG far *)((char far *)
              ListFetch24((char far *)cast + 0x27, k) + 4)
            > *(LONG far *)((char far *)
              ListFetch24((char far *)cast + 0x27, k + 1) + 4)) {
            Remove5((char far *)cast + 0x27, k);      /* 0x11a8 */
            if ((LONG)(k + 1)
                >= *(LONG far *)((char far *)cast + 0x2b))
                OrdPut5((char far *)cast + 0x27, keep);
            else
                Insert5((char far *)cast + 0x27, k + 1, keep);
        }
    }
}
