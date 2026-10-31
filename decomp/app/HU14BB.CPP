/*
 * HU14BB.CPP - MAIN16.DLL gid 0x10f8 ord 32 @ 0x14bb - the token
 * lookup + carve (fn21; the walk's span [0x14bb,0x151a) is TRUNCATED
 * by the 0xCA-operand artifact of les bx,[bp-0x36] at 0x1518 - the
 * TRUE span is [0x14bb,0x1736) = 635 B, whose tail is the census's
 * run [0x151a,0x1736) 540 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord32.bin,
 * base 0x10f80000.
 *
 * fn21 [0x14bb,0x1736) 635 B - CastFind(this, ent): CHK(0x48); EH
 *   OFF at head (the ax=seg/bx + lcall seg55:0 pair 0x14cd..0x14d7;
 *   NO ladder); ent->+0x1e == -1 (0f 84 43 02 -> 0x1728 tail) ->
 *   return; found [bp-0x29] = 0; scan loop k < count (0f 87 4c ff
 *   ja 0x14f4): rec = ListFetch24(this+0x27, k) 0x14f4..0x150f ->
 *   [bp-0x36]; [truncated head:] rec->+8 -> [bp-0x3e]; e1e = ent->
 *   +0x1e [bp-0x42]; rend = rec->+8+rec->+4-1 [bp-0x46]; eend =
 *   ent->+0x1e+ent->+0x1a-1 [bp-0x4a]; rend == e1e (jne 0x1564) &&
 *   rec->+8 == eend (jne 0x1594): rec->+8 -= ent->+0x1a 0x156e..
 *   0x1579; rec->+4 += ent->+0x1a 0x157e..0x1589; found = 1 0x158e.
 *   !found -> p = FarAlloc(0xc) 0x15ae..0x15bb; ladder 0xe:
 *   SubFill23(ent->+0x1e, ent->+0x1a, p) near fn23 0x15c7..0x15e2;
 *   gInstCount -= 2; ladder 6; Insert(seg5:0x95b)(this+0x27, p)
 *   0x1607..0x161c; ORDER PASS k: slot[k]->+4 vs slot[k+1]->+4
 *   (0f 8e 84 00 jle 0x1706): Remove(this+0x27, k) 0x168a..0x169d;
 *   k+1 >= count -> OrdPut(seg5:0x95b) 0x16b6..0x16d3 else Insert
 *   (seg5:0x9c9) 0x16ea..0x1703; tail: ent->+0x1e = -1 0x171c..
 *   0x1727; return.
 * The fn19 (HS0D7B) mirror arm. 66-form + 386-branch classes.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far ListFetch24(void far *lst, LONG idx);
                             /* seg24:0x0ec1 */
extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void far SubFill23(LONG start, LONG len, void far *p);
                             /* SELF:0x17ce (fn23, near-called) */
extern void far OrdPut5(void far *tbl, void far *key);
                             /* seg5:0x095b */
extern void far Remove5(void far *lst, LONG idx);
                             /* seg5:0x0aa1 */
extern void far Insert5(void far *lst, LONG idx, void far *key);
                             /* seg5:0x09c9 (add sp,0xc) */

void far CastFind(void far *cast, void far *ent)
{
    void far *rec;                      /* [bp-0x36] */
    void far *p;                        /* [bp-6] */
    BYTE found;                         /* [bp-0x29] */
    LONG r8, e1e, rend, eend;
    register LONG k;

    if (*(LONG far *)((char far *)ent + 0x1e) == -1L)
        return;                         /* 0x14db (0f 84) */
    found = 0;                          /* 0x14e5 */
    for (k = 0; k < *(LONG far *)((char far *)cast + 0x2b); k++) {
        rec = ListFetch24((char far *)cast + 0x27, k);    /* 0x14f4 */
        r8 = *(LONG far *)((char far *)rec + 8);
        e1e = *(LONG far *)((char far *)ent + 0x1e);
        rend = r8 + *(LONG far *)((char far *)rec + 4) - 1;
        eend = e1e + *(LONG far *)((char far *)ent + 0x1a) - 1;
        if (rend == e1e) {              /* 0x155c */
            if (r8 == eend) {           /* 0x1564 */
                *(LONG far *)((char far *)rec + 8) -=
                    *(LONG far *)((char far *)ent + 0x1a);
                *(LONG far *)((char far *)rec + 4) +=
                    *(LONG far *)((char far *)ent + 0x1a);
                found = 1;              /* 0x158e */
            }
        }
        if (found)
            break;                      /* 0x1592 */
    }
    if (!found) {                       /* 0x15a8 */
        p = FarAlloc(0xc);              /* 0x15ae */
        if (p != (void far *)0L) {
            SubFill23(*(LONG far *)((char far *)ent + 0x1e),
                *(LONG far *)((char far *)ent + 0x1a), p);
            (*(LONG near *)0x10) -= 2;  /* 0x15e5 */
        }
        OrdPut5((char far *)cast + 0x27, p);              /* 0x1607 */
        for (k = 0; (LONG)k
             < *(LONG far *)((char far *)cast + 0x2b) - 1; k++) {
            if (*(LONG far *)((char far *)
                  ListFetch24((char far *)cast + 0x27, k) + 4)
                > *(LONG far *)((char far *)
                  ListFetch24((char far *)cast + 0x27, k + 1) + 4)) {
                Remove5((char far *)cast + 0x27, k);      /* 0x168a */
                if ((LONG)(k + 1)
                    >= *(LONG far *)((char far *)cast + 0x2b))
                    OrdPut5((char far *)cast + 0x27, (void far *)0L);
                else
                    Insert5((char far *)cast + 0x27, k + 1,
                        (void far *)0L);
            }
        }
    }
    *(LONG far *)((char far *)ent + 0x1e) = -1L;          /* 0x171c */
}
