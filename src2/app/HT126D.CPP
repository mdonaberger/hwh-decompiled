/*
 * HT126D.CPP - MAIN16.DLL gid 0x10f8 ord 32 @ 0x126d - the ordered
 * grow/insert (fn20, 554 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord32.bin,
 * base 0x10f80000.
 *
 * fn20 [0x126d,0x1497) 554 B - CastGrow(this, v LONG) -> LONG:
 *   CHK(0x4a); EH ON (cell [bp-0x18], states 6/0xe; ax=seg/bx pair
 *   + lcall seg55:0 0x127f..0x1289); scan loop k<count: slot =
 *   ListFetch24(this+0x27, k) 0x1294..0x12af -> [bp-0x2c];
 *   slot->+4 >= v -> break (jl 0x12c8 / jmp 0x12da).
 *   END: k >= count -> this->+0x23 += v (the 66 add form) and
 *   return this->+0x23 0x12e8..0x1300.
 *   EXACT arm (slot->+4 == v, jne 0x1387 - the 0f 8e 386-branch row
 *   at 0x1393): Remove(seg5:0xaa1)(this+0x27, k) 0x1319..0x132c;
 *   r8 = slot->+8 -> result [bp-0x28]; if slot [bp-6] != 0 (74 3a):
 *   PushFree(seg55:0x30b)(slot, 0) 0x134a..0x1357 (add sp,6) +
 *   gInstCount += (WORD)ax 0x135a..0x135e; ladder 0xe: vcall
 *   es:[bx+0] (the slot's vt slot 0!) arg 3 0x1369..0x137a (add
 *   sp,6); ladder 6; jmp tail.
 *   SPLIT arm (slot->+4 > v): Remove(this+0x27, k) 0x139f..0x13b2;
 *   r8 = slot->+8; slot->+8 += v; slot->+4 -= v 0x13b5..0x13d8;
 *   re-sort loop k2: slot[k2]->+4 vs slot->+4 (jle 0x1442): Insert
 *   (seg5:0x9c9)(this+0x27, k2, slot) 0x1424..0x143d; tail insert
 *   seg5:0x95b 0x1462..0x147f; return [bp-0x28].
 * 66-form class (the dword compares/adds); EH band.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far ListFetch24(void far *lst, LONG idx);
                             /* seg24:0x0ec1 */
extern void far Remove5(void far *lst, LONG idx);
                             /* seg5:0x0aa1 */
extern void far Insert5(void far *lst, LONG idx, void far *key);
                             /* seg5:0x09c9 (add sp,0xc) */
extern void far OrdPut5(void far *tbl, void far *key);
                             /* seg5:0x095b */
extern WORD far PushFree55(void far *p, WORD flag);
                             /* seg55:0x030b (add sp,6) */

LONG far CastGrow(void far *cast, LONG v)
{
    void far *slot;                     /* [bp-0x2c] */
    LONG r8;                            /* [bp-0x28] */
    register LONG k, k2;

    for (k = 0; k < *(LONG far *)((char far *)cast + 0x2b); k++) {
        slot = ListFetch24((char far *)cast + 0x27, k);   /* 0x1294 */
        if (*(LONG far *)((char far *)slot + 4) >= v)
            break;                      /* 0x12bb..0x12c6 */
    }
    if (k >= *(LONG far *)((char far *)cast + 0x2b)) {    /* 0x12da */
        *(LONG far *)((char far *)cast + 0x23) += v;      /* 0x12f4 */
        return *(LONG far *)((char far *)cast + 0x23);
    }
    if (*(LONG far *)((char far *)slot + 4) == v) {       /* 0x1303 */
        Remove5((char far *)cast + 0x27, k);              /* 0x1319 */
        r8 = *(LONG far *)((char far *)slot + 8);         /* 0x132f */
        if (slot != (void far *)0L) {   /* 0x1343 */
            (*(LONG near *)0x10) +=
                (LONG)(WORD)PushFree55(slot, 0);          /* 0x134a */
            ((void(far *)(WORD))
                *(void far * far *)*(void far * far *)slot)(3);
        }                               /* 0x1369 vcall slot 0 */
    } else {                            /* 0x1387 */
        if (*(LONG far *)((char far *)slot + 4) <= v)
            return r8;                  /* 0x138f (0f 8e) */
        Remove5((char far *)cast + 0x27, k);              /* 0x139f */
        r8 = *(LONG far *)((char far *)slot + 8);         /* 0x13b5 */
        *(LONG far *)((char far *)slot + 8) += v;         /* 0x13c1 */
        *(LONG far *)((char far *)slot + 4) -= v;         /* 0x13cd */
        for (k2 = 0; k2 < *(LONG far *)((char far *)cast + 0x2b);
             k2++) {                    /* 0x13d9..0x1452 */
            if (*(LONG far *)((char far *)
                ListFetch24((char far *)cast + 0x27, k2) + 4)
                > *(LONG far *)((char far *)slot + 4)) {
                Insert5((char far *)cast + 0x27, k2, slot);
                break;                  /* 0x1424 */
            }
        }
        if (k2 >= *(LONG far *)((char far *)cast + 0x2b))
            OrdPut5((char far *)cast + 0x27, slot);       /* 0x1462 */
    }
    return r8;                          /* 0x1482 */
}
