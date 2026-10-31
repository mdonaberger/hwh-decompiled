/*
 * O53T332F.C - MAIN16.DLL ord-53 band-ladder TU 2F (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3a, cell O53_04D4).  Code
 * TU for vendor fn [0x06a2,0x06fb) (89 B), byte truth
 * src2/skel27/O53_04D4.ASM:94-105.  Compiled via the CMPWIN8 window,
 * tuple -N -3 -zCSEG53C -zR_DATA.  All-opaque body - default -3
 * axis.
 *
 * STRUCTURAL LAW: byte-identical body to the boot-proven tranche-2
 * stem O53T32F.C (89 B, the 19B9 dtor) EXCEPT: es:[bx] = 0x8ef
 * (T32F: 0x1cc3) and the first far call targets O52_0325 (T32F:
 * O7_0303).  Both es:[bx+2] stores are PARKED Q4 literals here (no
 * C far-const form needed).
 *
 * THE CHKSTK LAW (T32F verbatim): f's vendor head `33 c0 9a
 * [DD->1:4106]` = the -WD F_CHKSTK@ call at frame 0 (xor form, no
 * lea in the epilogue).  BCC generates it - do NOT author it.  NO
 * C locals: the epilogue is BCC's frame-0 form 1f 5d 4d cb.
 *
 * THE SI LAW (T32F verbatim): push/pop SI around `mov si,[bp+0xa]`
 * and `test si,1`, all as body literals; the `5e` pop-si sits at
 * the END of the asm block, immediately before BCC's generated
 * frame-0 epilogue.  si is never a C object.
 *
 * ROWS: st2a0 @0x06a3 ->57:38cc (prologue); st3 rows (1:4106
 * chkstk, 52:0325, 1:3f8a) re-render EQUAL; Q4 0x06cb
 * expected-missing (park, literal `26 c7 47 02 00 00`; the
 * additive row the vendor carried ->53:08e7, session-43 verdict).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
/* THE .C PROTOTYPE LAW (CMPWIN8 boot-1, CEO fix round): dword args spell
 * as WORD pairs (p_lo @0x6, p_hi @0x8, a8 @0xa, aa @0xc); byte-inert —
 * the asm db-literal stream is the emission contract.  All-opaque
 * body: no far-typed arg needed. */


extern void far O52_0325(void);     /* 52:325 */
extern void far O1_3f8a(void);      /* 1:3f8a */

/*
 * fn @0x06a2 (89 B = 10-B -WD prologue + 7-B frame-0 F_CHKSTK@ call
 * + 68-B body + 4-B unwind 1f 5d 4d cb).  The dtor twin of TU 2B.
 */
void far Op53_06a2(WORD p_lo, WORD p_hi, WORD a8, WORD aa)
{
    asm {
        db 056h, 08bh, 076h, 00ah             /* push si; si=[bp+a]  */
        db 066h, 036h, 0ffh, 00eh, 010h, 000h /* ss: DEC dword 0x10
                                                 (dtor op, ff /1; vendor
                                                 bytes)              */
        db 066h, 083h, 07eh, 006h, 000h       /* cmp dword [bp+6],0  */
        db 074h, 032h                         /* jz +0x32            */
        db 0c4h, 05eh, 006h                   /* les bx,[bp+6]       */
        db 026h, 0c7h, 047h, 002h, 000h, 000h /* es:[bx+2] = 0 (the
                                                 Q4 0x06cb park:
                                                 literal, no fixup)  */
        db 026h, 0c7h, 007h, 0efh, 008h       /* es:[bx] = 0x8ef     */
        db 06ah, 000h                         /* push 0 (6a form)    */
        db 0ffh, 076h, 008h, 0ffh, 076h, 006h /* push [bp+8],[bp+6]  */
        call far ptr O52_0325                 /* 9a + st3 (52:325)   */
        db 083h, 0c4h, 006h
        db 0f7h, 0c6h, 001h, 000h             /* test si,1           */
        db 074h, 00eh                         /* jz +0xe             */
        db 0ffh, 076h, 008h, 0ffh, 076h, 006h
        call far ptr O1_3f8a                  /* 9a + st3 (1:3f8a)   */
        db 083h, 0c4h, 004h, 05eh             /* add sp,4; pop si    */
    }
}
