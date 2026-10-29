/*
 * O53T330C.C - MAIN16.DLL ord-53 band-ladder TU 0C (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3a, cell O53_0000).  Code
 * TU for vendor fn [0x01d9,0x025c) (131 B), byte truth
 * src2/skel27/O53_0000.ASM:90-105.  Compiled via the CMPWIN8 window,
 * tuple -N -2 -zCSEG53C -zR_DATA (0-len _DATA anchor class; the
 * prologue row resolves to the ZC1 seat 0x38cc).
 *
 * STRUCTURAL LAW: byte-identical body to the boot-proven tranche-1
 * stem O53T32C.C fn3 (131 B, O53_1732 cell) - only the dyad
 * operands (53:0000 / 53:01c3, both REAL publics of this tranche's
 * data stems) and the near-call target differ: the vendor
 * near-call @0x021d (0e e8 28 fe) lands on fn1's ENTRY 0x0048 (the
 * vendor's shared template instance 1), so this OBJ far-calls the
 * REAL public Op53_0048 (TU 0A) - no mid-fn stub mint needed (the
 * T32C O53_1832 mid-fn-stub class does not arise here).
 *
 * ROWS: st2a0 @0x01da ->57:38cc (prologue); the dyad st2a0 @0x01ec
 * ->53:0000 + st5 @0x01ef ->53:01c3 (2-B loc5 site); the st3 call
 * rows (55:0000, 34:0e42, 34:0f3c) re-render EQUAL.  The gate
 * simulates the near-call -1 B resync at LEDATA 0x43.
 *
 * THE -2 AXIS: the lvar increment is the two-word add/adc pair -
 * this TU runs -N -2 (T32A/T32C law).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern BYTE far O53T33D_q1[];       /* pair off-half target  53:0000 */
extern BYTE far O53T33F_q4[12];     /* pair seg-slot target  53:01c3
                                       (the O53T330F q4 record)     */
extern void far O55_0000(void);     /* 55:0 */
extern void far Op53_0048(WORD a6, WORD a8, WORD aa, WORD ac,
                          WORD ae, WORD a10);   /* TU 0A fn1 */
extern void far O34_0e42(void);     /* 34:e42 */
extern void far O34_0f3c(void);     /* 34:f3c */

void far Op53_01d9(WORD a6, WORD a8, WORD aa, WORD ac, WORD ae,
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
        dw O53T33F_q4                         /* st5    ->53:01c3   */
        call far ptr O55_0000
    }
    O53T_frm.flag = 6;                        /* c7 46 dc 06 00 */
    asm {
        db 0ffh, 076h, 010h, 0ffh, 076h, 00eh /* push [bp+10],[bp+e] */
        db 016h, 08dh, 046h, 0eeh, 050h
        call far ptr O34_0e42
        db 083h, 0c4h, 008h
        db 052h, 050h
        db 0ffh, 076h, 00ch, 0ffh, 076h, 00ah
        db 0ffh, 076h, 008h, 0ffh, 076h, 006h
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
