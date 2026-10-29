/*
 * O53T32F.C - MAIN16.DLL ord-53 band-ladder TU-F (ticket
 * 009-m16-ladder, run 20261027-1100, lane BccLadder T2).  Code TU for
 * the 19B9 cell's f4': vendor fn [0x19b9,0x1a12) (89 B), byte truth
 * src2/skel27/O53_19B9.ASM (obj_gate 0-drift, TASM-transcribed rows =
 * the emission contract).  Compiled via the CMPWIN7 window, tuple
 * -zCSEG53C -zR_DATA (code -> SEG53C, DGROUP _DATA present and EMPTY
 * - the TU48/SUBALLOC 0-len anchor class: the -WD prologue DS-load
 * fixup resolves to the shared Times seat 0x3cfc, the tranche-1 seat
 * law, readout 014 S2).
 *
 * ROWS (fixdiff --ord 53, this cell): st2a0 @0x19ba ->57:3cfc (the
 * -WD prologue imm, LEDATA 0x01).  The two st3 call rows (7:0303,
 * 1:3f8a) re-render EQUAL.  The Q4 additive row @0x19e2 ->53:1cbb
 * rides the es:[bx+2] immediate: PARKED (session-43 verdict) - this
 * source renders the vendor's literal `26 c7 47 02 00 00` bytes
 * WITHOUT the fixup; the row stays expected-missing, gate-asserted.
 *
 * THE CHKSTK LAW (readout 024, tranche-1 boot-proven): f4's vendor
 * head `33 c0 9a [DD->1:4106]` = the -WD F_CHKSTK@ call at frame 0
 * (xor form, no lea in the epilogue).  BCC generates it - do NOT
 * author it.  f4' keeps NO locals: the epilogue is BCC's frame-0
 * form `1f 5d 4d cb`.
 *
 * THE SI LAW (T2-new): f4' pushes/pops SI around `mov si,[bp+0xa]`
 * and `test si,1`, all as body literals (`56` ... `5e`); the `5e`
 * pop-si sits at the END of the last asm block, immediately before
 * BCC's generated frame-0 epilogue.  si is never a C object, so BCC
 * itself allocates none.
 *
 * BC++ INLINE-ASM LAWS (CEO broadcast #4): no `;` comment lines
 * inside blocks; the 6a-push form = literal `db 06ah,imm`; db pairs
 * where canonicalization would drift the vendor bytes.
 *
 * The far-call stubs (O7_0303, O1_3f8a) are the documented stub-set
 * extension for the CEO wiring round (EXT27AM retf-mint class,
 * byte-invisible EXTDEF spelling); the F_CHKSTK@ operand re-binds to
 * the 1:4106 mint at the wall.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern void far O7_0303(void);      /* 7:303 */
extern void far O1_3f8a(void);      /* 1:3f8a */

/*
 * f4' @0x19b9 (89 B = 10-B -WD prologue + 7-B frame-0 F_CHKSTK@ call
 * `33 c0 9a` + 68-B body + 4-B unwind 1f 5d 4d cb).  The dtor
 * counterpart of tranche-1 fn4 (Op53Ctor3): ss: DEC dword [0x14]
 * (the dec-in-dtor half of the counter op law), null-this test,
 * es:[bx]/es:[bx+2] init stores, two conditional far calls.
 */
void far Op53_19b9(WORD a6, WORD a8, WORD aa)
{
    asm {
        db 056h, 08bh, 076h, 00ah             /* push si; si=[bp+a]  */
        db 066h, 036h, 0ffh, 00eh, 010h, 000h /* ss: dec dword 0x10
                                                 (the dtor op, ff /1 -
                                                 inc in ctor, dec in
                                                 dtor; vendor bytes) */
        db 066h, 083h, 07eh, 006h, 000h       /* cmp dword [bp+6],0  */
        db 074h, 032h                         /* jz +0x32            */
        db 0c4h, 05eh, 006h                   /* les bx,[bp+6]       */
        db 026h, 0c7h, 047h, 002h, 000h, 000h /* es:[bx+2] = 0 (the
                                                 Q4 park: literal, no
                                                 fixup)              */
        db 026h, 0c7h, 007h, 0c3h, 01ch       /* es:[bx] = 0x1cc3    */
        db 06ah, 000h                         /* push 0 (6a form)    */
        db 0ffh, 076h, 008h, 0ffh, 076h, 006h /* push [bp+8],[bp+6]  */
        call far ptr O7_0303                  /* 9a + st3 (7:303)    */
        db 083h, 0c4h, 006h
        db 0f7h, 0c6h, 001h, 000h             /* test si,1           */
        db 074h, 00eh                         /* jz +0xe             */
        db 0ffh, 076h, 008h, 0ffh, 076h, 006h
        call far ptr O1_3f8a                  /* 9a + st3 (1:3f8a)   */
        db 083h, 0c4h, 004h, 05eh             /* add sp,4; pop si    */
    }
}
