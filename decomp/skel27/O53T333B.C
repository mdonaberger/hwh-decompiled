/*
 * O53T333B.C - MAIN16.DLL ord-53 band-ladder TRANCHE-3 stem 06cB
 * (ticket 009-m16-ladder, run 20261027-1100, lane T3b).  Code TU for
 * the 06FB cell's fn2: vendor fn [0x072f,0x074b) (28 B), byte truth
 * src2/skel27/O53_06FB.ASM:50-54.  Tuple -zCSEG53C -zR_DATA; -WD
 * prologue row st2a0 @0x0730 ->57:38cc; the single st3 row (1:4106
 * chkstk) re-renders EQUAL.  Frame 0 (33 c0 xor form, BCC-generated),
 * frame-0 epilogue 1f 5d 4d cb.  Body = mov ax, es:[bx+0x10] (the
 * counter readback) as db literals.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


void far Op53_072f(WORD a6)
{
    asm {
        db 0c4h, 05eh, 006h                   /* les bx,[bp+6]       */
        db 026h, 08bh, 047h, 010h             /* mov ax,es:[bx+10h]  */
    }
}
