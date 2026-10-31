/*
 * O53T332B.C - MAIN16.DLL ord-53 band-ladder TU 2B (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3a, cell O53_04D4).  Code
 * TU for vendor fn [0x0572,0x05cb) (89 B), byte truth
 * src2/skel27/O53_04D4.ASM:56-67.  Compiled via the CMPWIN8 window,
 * tuple -N -3 -zCSEG53C -zR_DATA.  NO C long arithmetic (the counter
 * op and test are literal asm rows) - default -3 axis.
 *
 * STRUCTURAL LAW: byte-identical body to the boot-proven tranche-2
 * stem O53T32F.C (89 B, the 19B9 dtor) EXCEPT: (1) the es:[bx+2]
 * site is the WIRED st2+add row here (T32F's was the parked Q4
 * literal), so the store takes the pilot's PROVEN C far-const form
 * and the body splits around it; (2) es:[bx] = 0x094f (T32F:
 * 0x1cc3); (3) the first far call targets O52_0325 (T32F: O7_0303).
 *
 * THE CHKSTK LAW: vendor head `33 c0 9a [DD->1:4106]` = the -WD
 * F_CHKSTK@ call at frame 0; BCC generates it.  NO C locals: the
 * epilogue is the frame-0 form 1f 5d 4d cb.
 *
 * THE SI LAW (T32F): push/pop SI around `mov si,[bp+0xa]` and
 * `test si,1`, all body literals; the `5e` pop-si sits at the END
 * of the last asm block, immediately before BCC's generated
 * frame-0 epilogue.  si is never a C object.
 *
 * ROWS: st2a0 @0x0573 ->57:38cc (prologue); st3 rows (1:4106
 * chkstk, 52:0325, 1:3f8a) re-render EQUAL; THE st2+add SURVIVAL
 * ROW @0x059b ->53:0947 (readout 035 sec.1): the vt store's SEG
 * half via the C far-const assignment; off-half literal 0x094f.
 * The jz displacement 0x32 lands on the pop-si (position-exact:
 * every preceding byte is vendor-exact).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
/* THE .C PROTOTYPE LAW (CMPWIN8 boot-1, CEO fix round): dword args spell
 * as WORD pairs at the vendor's [bp+n] slots; the store-owner exception
 * keeps p as a 4-B far-pointer arg (void far *) — the vt store's st2+add
 * render requires a far-typed source.  [FORK-P], readout 046
 * §compile-fix.  Arg slots: p @0x6, a8 @0xa, aa @0xc (unchanged). */


extern void far O52_0325(void);     /* 52:325 */
extern void far O1_3f8a(void);      /* 1:3f8a */
extern void far O53_0947(void);     /* the vt SEG target (53:0947) */

void far Op53_0572(void far *p, WORD a8, WORD aa)
{
    asm {
        db 056h, 08bh, 076h, 00ah             /* push si; si=[bp+a]  */
        db 066h, 036h, 0ffh, 00eh, 010h, 000h /* ss: DEC dword 0x10
                                                 (dtor op, ff /1; vendor
                                                 bytes)              */
        db 066h, 083h, 07eh, 006h, 000h       /* cmp dword [bp+6],0  */
        db 074h, 032h                         /* jz +0x32 (pop-si)   */
    }
    *(void far * far *)((char far *)p) = &O53_0947;
    /* vt: c4 5e 06 / 26 c7 47 02 (st2+add @0x059b ->53:0947) /
     * 26 c7 07 4f 09 (the off-half vendor literal 0x094f). */
    asm {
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
