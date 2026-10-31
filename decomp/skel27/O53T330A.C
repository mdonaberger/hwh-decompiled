/*
 * O53T330A.C - MAIN16.DLL ord-53 band-ladder TU 0A (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3a, cell O53_0000).  Code
 * TU for vendor fn [0x0048,0x00de) (150 B), byte truth
 * src2/skel27/O53_0000.ASM:41-58 (obj_gate 0-drift, TASM-
 * transcribed rows = the emission contract).  Compiled via the
 * CMPWIN8 window, tuple -N -2 -zCSEG53C -zR_DATA (code -> SEG53C,
 * DGROUP _DATA present and EMPTY - the 0-len anchor class; the -WD
 * prologue DS-load fixup resolves to the ZC1 seat 0x38cc once the
 * O53T25CZ seat TU owns the zero stretch, readout 035 sec.2-3).
 *
 * STRUCTURAL LAW: byte-identical body to the boot-proven tranche-1
 * stem O53T32A.C (the TITLE writer template instance 1, 150 B,
 * O53_1732 cell) - only the dyad operands differ (53:16ea/53:1714
 * there; 53:0000/53:002a here), both REAL publics defined in this
 * tranche's data stems (no stub mints; the offsets are RSP-order
 * obligations, readout 046 demand list).
 *
 * ROWS (fixdiff --ord 53, this fn): st2a0 @0x0049 ->57:38cc (the
 * -WD prologue imm, LEDATA 0x01); the dyad st2a0 @0x005b ->53:0000
 * (off half) + st5 @0x005e ->53:002a (seg slot, 2-B loc5 site); the
 * five st3 call rows (55:0000, 34:0fa8 x2, 34:1486, 34:0f3c)
 * re-render EQUAL.
 *
 * THE PAIR LAW (open axis, gate-measured): `dw SYM` inline-asm
 * operands, the T32A/T32B boot-measured form (readout 035 sec.6
 * axis (a)).  Iteration fallback = the C far-const assignment (the
 * pilot's vt-store law).
 *
 * THE CHKSTK LAW (readout 024, boot-proven): the vendor fn head
 * `b8 2e 00 9a [DD->1:4106]` = the -WD F_CHKSTK@ call at frame
 * 0x2e; BCC generates it - do NOT author it.  The ONE 46-B struct
 * O53T_frm lands at bp-0x30; its flag/lvar fields ARE the vendor's
 * c7 46 dc / 83 46 ea+83 56 ec sites, converted to real C.
 *
 * THE -2 AXIS (T32A law): the vendor's long increment is the
 * two-word add/adc pair `83 46 ea 04 / 83 56 ec 00`; under -3 BCC
 * collapses it to one 66-prefixed dword add.  This TU runs -N -2.
 *
 * BC++ INLINE-ASM LAWS (CEO broadcast #4): no `;` comment lines
 * inside blocks; 6a-push = literal `db 06ah,imm`; db pairs where
 * canonicalization would drift the vendor bytes.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern BYTE far O53T33D_q1[];       /* pair off-half target  53:0000 */
extern BYTE far O53T33D_q4[12];     /* pair seg-slot target  53:002a
                                       (the O53T330D q4 record)     */
extern void far O55_0000(void);     /* 55:0 */
extern void far O34_0fa8(void);     /* 34:fa8 */
extern void far O34_1486(void);     /* 34:1486 */
extern void far O34_0f3c(void);     /* 34:f3c */

/*
 * fn @0x0048 (150 B = 10-B -WD prologue + 8-B F_CHKSTK@ call at
 * frame 0x2e + 125-B body + 7-B unwind 8d 66 fe 1f 5d 4d cb).
 */
void far Op53_0048(WORD a6, WORD a8, WORD aa, WORD ac, WORD ae,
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
        dw O53T33D_q4                         /* st5    ->53:002a   */
        call far ptr O55_0000                 /* 9a + st3 (55:0)    */
    }
    O53T_frm.flag = 6;                        /* c7 46 dc 06 00 */
    asm {
        db 0ffh, 076h, 00ch, 0ffh, 076h, 00ah /* push [bp+c],[bp+a] */
        db 016h, 08dh, 046h, 0eeh, 050h       /* push ss;lea;push   */
        call far ptr O34_0fa8
        db 083h, 0c4h, 008h
    }
    O53T_frm.flag = 0x0e;                     /* c7 46 dc 0e 00 */
    asm {
        db 0ffh, 076h, 010h, 0ffh, 076h, 00eh /* push [bp+10],[bp+e] */
        db 016h, 08dh, 046h, 0eeh, 050h
        call far ptr O34_1486
        db 083h, 0c4h, 008h
        db 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h
        call far ptr O34_0fa8
        db 083h, 0c4h, 008h
        db 08bh, 056h, 008h, 08bh, 046h, 006h /* dx=[bp+8],ax=[bp+6] */
    }
    O53T_frm.flag = 0x16;                     /* c7 46 dc 16 00 */
    asm {
        db 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h
        call far ptr O34_0f3c
        db 083h, 0c4h, 006h
    }
    O53T_frm.flag = 0x0e;                     /* c7 46 dc 0e 00 */
    O53T_frm.lvar += 4;                       /* 83 46 ea 04 / 83 56 ec 00 */
    asm {
        db 08bh, 046h, 0d0h                   /* ax = [bp-0x30]      */
        db 036h, 0a3h, 014h, 000h             /* ss: mov [0x14],ax   */
        db 058h, 05ah                         /* pop ax; pop dx      */
    }
}
