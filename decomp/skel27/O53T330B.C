/*
 * O53T330B.C - MAIN16.DLL ord-53 band-ladder TU 0B (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3a, cell O53_0000).  Code
 * TU for vendor fn [0x011a,0x019d) (131 B), byte truth
 * src2/skel27/O53_0000.ASM:67-81.  Compiled via the CMPWIN8 window,
 * tuple -N -2 -zCSEG53C -zR_DATA (0-len _DATA anchor class; the
 * prologue row resolves to the ZC1 seat 0x38cc).
 *
 * STRUCTURAL LAW: byte-identical body to the boot-proven tranche-1
 * stem O53T32B.C (131 B, O53_1732 cell) - only the dyad operands
 * (53:0000 / 53:0104, both REAL publics of this tranche's data
 * stems) and the near-call target (TU 0A's public Op53_0048, the
 * vendor fn entry 0x0048) differ.
 *
 * ROWS: st2a0 @0x011b ->57:38cc (prologue); the dyad st2a0 @0x012d
 * ->53:0000 + st5 @0x0130 ->53:0104 (2-B loc5 site); the st3 call
 * rows (55:0000, 34:0e42, 34:0f3c) re-render EQUAL.  The near-call
 * @0x015d (0e e8 e7 fe) = the TLINK same-seg 9a -> 0e e8 rewrite of
 * this OBJ's far call to Op53_0048 (T32B's cross-TU precedent); the
 * gate simulates the -1 B resync at LEDATA 0x43.  The trailing
 * `add sp,0xc` over 8 pushed bytes = the vendor's measured
 * asymmetry, kept verbatim.  Epilogue BCC-generated (frame 0x2e).
 *
 * THE -2 AXIS: the lvar increment is the two-word add/adc pair
 * (83 46 ea 04 / 83 56 ec 00) - this TU runs -N -2 (T32A/T32B law).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern BYTE far O53T33D_q1[];       /* pair off-half target  53:0000 */
extern BYTE far O53T33E_q4[12];     /* pair seg-slot target  53:0104
                                       (the O53T330E q4 record)     */
extern void far O55_0000(void);     /* 55:0 */
extern void far Op53_0048(WORD a6, WORD a8, WORD aa, WORD ac,
                          WORD ae, WORD a10);   /* TU 0A fn1 */
extern void far O34_0e42(void);     /* 34:e42 */
extern void far O34_0f3c(void);     /* 34:f3c */

void far Op53_011a(WORD a6, WORD a8, WORD aa, WORD ac, WORD ae,
                   WORD a10)
{
    struct {                        /* 46 B -> bp-0x30..bp-0x03 */
        WORD pad0[6];               /* +0x00 bp-0x30 (the 8b 46 d0 read) */
        WORD flag;                  /* +0x0c bp-0x24 (c7 46 dc sites)    */
        WORD pad1[6];               /* +0x0e bp-0x22                     */
        long lvar;                  /* +0x1a bp-0x16 (83 46 ea / 83 56 ec) */
        char pad2[16];              /* +0x1e bp-0x0a                     */
    } O53T_frm;

    asm {
        db 0b8h                               /* pair               */
        dw O53T33D_q1                         /* st2a0 ->53:0000    */
        db 0bbh
        dw O53T33E_q4                         /* st5    ->53:0104   */
        call far ptr O55_0000
    }
    O53T_frm.flag = 6;                        /* c7 46 dc 06 00 */
    asm {
        db 0ffh, 076h, 010h, 0ffh, 076h, 00eh /* push [bp+10],[bp+e] */
        db 0ffh, 076h, 00ch, 0ffh, 076h, 00ah /* push [bp+c],[bp+a] */
        db 016h, 08dh, 046h, 0eeh, 050h       /* push ss;lea;push   */
        call far ptr O34_0e42
        db 083h, 0c4h, 008h
        db 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h
        call far ptr Op53_0048                /* 9a -> same-seg 0e e8 */
        db 083h, 0c4h, 00ch                   /* vendor add sp,0xc    */
        db 08bh, 056h, 008h, 08bh, 046h, 006h /* dx=[bp+8],ax=[bp+6] */
    }
    O53T_frm.flag = 0x0e;                     /* c7 46 dc 0e 00 */
    asm {
        db 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h
        call far ptr O34_0f3c
        db 083h, 0c4h, 006h
    }
    O53T_frm.flag = 6;                        /* c7 46 dc 06 00 (tail) */
    O53T_frm.lvar += 4;                       /* 83 46 ea 04 / 83 56 ec 00 */
    asm {
        db 08bh, 046h, 0d0h                   /* ax = [bp-0x30]       */
        db 036h, 0a3h, 014h, 000h             /* ss: mov [0x14],ax    */
        db 058h, 05ah                         /* pop ax; pop dx       */
    }
}
