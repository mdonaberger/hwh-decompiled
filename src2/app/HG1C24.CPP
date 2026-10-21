/*
 * HG1C24.CPP - MAIN16.DLL gid 0x10e8 ord 30 @ 0x1c24 - the world
 * tail: null-getter / token count / token read (fns 41-43)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord30.bin,
 * base 0x10e80000.
 *
 * fn41 [0x1c24,0x1c3f)  27 B - WorldNull(): CHK(0); return
 *   dx:ax = 0xffff:0xffff (mov dx,0xffff; mov ax,0xffff; the
 *   masked-segment null world handle; twin ord27@0x1221 ==
 *   ord38@0x150b). NON-EH.
 * fn42 [0x1c3f,0x1c73)  52 B - TokenCount() (decomp FUN_10e8_1c3f):
 *   CHK(2); push 0; push 9; push the [0x4f46]/[0x4f44] DGROUP pair;
 *   lcall seg24:0x727 (RF07A5 - the ord-24 band's token-count cell)
 *   0x01c5e..0x01c63 (add sp,0xa) -> [bp-4]; return ax. NON-EH.
 * fn43 [0x1c73,0x1c9f)  44 B - TokenRead(p LONG) (decomp
 *   FUN_10e8_1c73): CHK(0); push 0; push 9; push [bp+6]; push the
 *   [0x4f46]/[0x4f44] pair; lcall seg24:0x7a5 (RR07A5 - the
 *   token-read cell) 0x01c93..0x01c98 (add sp,0xa). NON-EH.
 * RUN [0x1c9f,0x1cb7) = the shared 24-B table (see HF1ACE).
 *
 * The [0x4f44]/[0x4f46] pair = the token-world DGROUP handle
 * (beside 0x4f4c's script window); the 9 = the world id.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern WORD       far TokenCount24(void far *w, WORD id, WORD a);
                             /* seg24:0x0727 (RF07A5) */
extern void       far TokenRead24(void far *w, WORD id,
                                  void far *p);
                             /* seg24:0x07a5 (RR07A5) */

#define TokenWorld (*(void far * near *)0x4f44)

void far * far WorldNull(void)
{
    return (void far *)0xffffffffL;     /* 0x01c35 */
}

WORD far TokenCount(void)
{
    return TokenCount24(TokenWorld, 9, 0);   /* 0x01c5e */
}

void far TokenRead(void far *p)
{
    TokenRead24(TokenWorld, 9, p);      /* 0x01c93 */
}
