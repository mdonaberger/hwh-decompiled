/*
 * O53T335A.C - MAIN16.DLL ord-53 band-ladder T3 lane-C TU 5A (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3c).  CODE TU for the 0CB2
 * cell's fn1: vendor [0x0cb2,0x0d2e) (124 B), byte truth
 * src2/skel27/O53_0CB2.ASM (obj_gate 0-drift, TASM-transcribed rows =
 * the emission contract).  Tuple -zCSEG53C -zR_DATA (code -> SEG53C,
 * DGROUP _DATA present and EMPTY - the 0-len anchor class; the -WD
 * prologue DS-load fixup resolves to the ZC1 seat 0x38cc, 035 sec.3).
 * Codegen axis -3 (no 286 add/adc pair in this fn).
 *
 * ROWS (035 sec.1, this cell): st2a0 @0x0cb3 ->57:38cc (the -WD
 * prologue imm, LEDATA 0x01 - AUTO, not authored).  Frame 0 -> the
 * xor-form F_CHKSTK@ call `33 c0 9a [DD->1:4106]` is BCC-generated
 * (the chkstk law, readout 024; F_CHKSTK@ provided by EXT27AM, no
 * demand).  The two st2+add rows @0x0cdb/0x0ce9 ->53:1676 are the
 * 035 sec.1 SURVIVAL rows for this cell: spelled via the pilot's
 * boot-2 vt-store law, TWO separate far-pointer-constant stores
 * (the vendor's les-reload between them = two C statements):
 *   *(void far * far *)p            = &O53_1676[2];   (seg fixup
 *       st2+add @0x0cdb, off half link-resolves to 0x167e)
 *   *(void far * far *)((char far *)p + 0x18)
 *                                   = &O53_1676[25];  (st2+add
 *       @0x0ce9, off half link-resolves to 0x16da)
 * O53_1676 = the vt-table head array defined in TU 7C (O53T337C.C)
 * at 53:0x1676; intra-campaign public _O53_1676, NO mint demand.
 * The three st3 call rows (34:0f3c, 21:18fa, 1:3f8a) re-render
 * EQUAL via `call far ptr` (O53T32F precedent).
 *
 * THE SI LAW (T2): si is pushed/popped as body literals (`56` ...
 * `5e`); si is never a C object.  The `5e` pop-si sits at the end of
 * the last asm block immediately before BCC's generated frame-0
 * epilogue `1f 5d 4d cb`.
 *
 * BC++ INLINE-ASM LAWS (CEO broadcast #4): no `;` comments inside
 * blocks; db pairs where canonicalization would drift the vendor
 * bytes; no C labels in blocks (fixed-displacement jumps = literal
 * `db 074h,disp`).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern void far * far O53_1676[];   /* vt-table head, 53:1676 (TU 7C) */
extern void far O34_0f3c(void);     /* 34:0f3c */
extern void far O21_18fa(void);     /* 21:18fa (demand: _O21_18fa) */
extern void far O1_3f8a(void);      /* 1:3f8a */

/*
 * fn1 @0x0cb2 (124 B = 10-B -WD prologue + 7-B frame-0 F_CHKSTK@ call
 * + body + 4-B unwind 1f 5d 4d cb).  DEC-counter dtor head + vt pair
 * write + null-this guard, three conditional far calls.
 */
void far Op53_0cb2(void far *p)
{
    asm {
        db 056h, 08bh, 076h, 00ah             /* push si; si=[bp+a]  */
        db 066h, 036h, 0ffh, 00eh, 010h, 000h /* ss: dec dword 0x10  */
        db 066h, 083h, 07eh, 006h, 000h       /* cmp dword [bp+6],0  */
        db 074h, 055h                         /* jz +0x55            */
    }
    *(void far * far *)p = &O53_1676[2];
    *(void far * far *)((char far *)p + 0x18) = &O53_1676[25];
    asm {
        db 06ah, 002h, 08bh, 046h, 006h, 005h, 044h, 000h
        db 0ffh, 076h, 008h, 050h
        call far ptr O34_0f3c                 /* 9a + st3 (34:0f3c)  */
        db 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h
        db 0ffh, 076h, 006h
        call far ptr O21_18fa                 /* 9a + st3 (21:18fa)  */
        db 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh
        db 0ffh, 076h, 008h, 0ffh, 076h, 006h
        call far ptr O1_3f8a                  /* 9a + st3 (1:3f8a)   */
        db 083h, 0c4h, 004h, 05eh             /* add sp,4; pop si    */
    }
}
