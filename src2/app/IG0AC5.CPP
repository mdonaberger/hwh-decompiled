/*
 * IG0AC5.CPP - MAIN16.DLL gid 0x1100 ord 33 @ 0x0ac5 - the stub /
 * null-getter / token pair (fns 25-28)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord33.bin,
 * base 0x11000000.
 *
 * fn25 [0x0ac5,0x0ada) 21 B - the bare CHK stub twin (frame + CHK(0)
 *   + retf; the Noop21/CHK21 family). -w-par law.
 * fn26 [0x0ada,0x0af5) 27 B - WaveNull(): CHK(0); return dx:ax =
 *   0xffff:0xffff (the masked-segment null handle; TWIN
 *   ord27@0x1221 == ord30@0x1c24 == ord38@0x150b). NON-EH.
 * fn27 [0x0af5,0x0b21) 44 B - TokenFree(w): CHK(0); push 0, 5, w,
 *   the [0x4f46]/[0x4f44] pair; lcall seg24:0x7a5 (RR07A5 - the
 *   token-read cell) 0x0b06..0x0b1a (add sp,0xa). NON-EH.
 * fn28 [0x0b21,0x0b98) 119 B - TokenSum() -> WORD: CHK(8); si = 0;
 *   loop i < [0x507c]->+4 (ja 0xb40): rec = ListFetch24
 *   ([0x507c], i) 0x0b40..0x0b59; TokenCount(seg24:0x727 = RF07A5)
 *   (TokenWorld, 5, rec->+0 pair) 0x0b60..0x0b76 (add sp,0xa);
 *   si += ax 0x0b79; return si. NON-EH.
 *
 * The [0x4f44]/[0x4f46] pair = the token-world handle (HG1C24's
 * TokenWorld); [0x507c]/[0x507e] = the wave-list handle pair (NEW
 * DGROUP cell pair this segment).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far TokenRead24(void far *w, WORD id, void far *p);
                             /* seg24:0x07a5 (RR07A5) */
extern WORD       far TokenCount24(void far *w, WORD id, void far *r);
                             /* seg24:0x0727 (RF07A5) */
extern void far * far ListFetch24(void far *lst, LONG idx);
                             /* seg24:0x0ec1 */

#define TokenWorld (*(void far * near *)0x4f44)
#define WaveList   (*(void far * near *)0x507c)

void far WaveStub25(void)
{
    /* fn25: the bare CHK stub (frame + CHK(0) + retf, -w-par law) */
}

void far * far WaveNull(void)
{
    return (void far *)0xffffffffL;     /* 0x0aeb */
}

void far TokenFree(void far *w)
{
    TokenRead24(TokenWorld, 5, w);      /* 0x0b06 */
}

WORD far TokenSum(void)
{
    register WORD si = 0;
    LONG i;                             /* [bp-6] */
    void far *rec;

    for (i = 0; i < *(LONG far *)((char far *)WaveList + 4); i++) {
        rec = ListFetch24(WaveList, i); /* 0x0b40 */
        si += TokenCount24(TokenWorld, 5,
            *(void far * far *)rec);    /* 0x0b60 */
    }
    return si;                          /* 0x0b8e */
}
