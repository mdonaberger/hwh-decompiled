/*
 * O53T32B.C - MAIN16.DLL ord-53 band-ladder TU-B (ticket
 * 009-m16-ladder, run 20261027-1100, lane BccLadder).  Code TU for
 * vendor piece M-code2: fn2 [0x1804,0x1887) (131 B), byte truth
 * src2/skel27/O53_1732.ASM.  Same -zCSEG53C -zR_DATA tuple class as
 * O53T32A: the DGROUP _DATA SEGDEF is present and 0-LEN, so this
 * fn's -WD prologue DS-load fixup resolves to the shared Times seat
 * (DGROUP 0x3cfc) - the second and third of the eight ->57:3cfc
 * rows ride f2/f3 in M-code2/M-code3.
 *
 * ROWS: st2a0 @0x1805 ->57:3cfc (prologue); the pair st2a0 @0x1817
 * ->53:16ea + st5 @0x181a ->53:17ee (&O53T_q4 - TU-A data-half's
 * run1 record, cross-module, public by source form).  The far-call
 * rows re-render EQUAL (st3).  The near-call @0x1847 (0e e8 e7 fe)
 * = the TLINK same-seg 9a -> 0e e8 rewrite of THIS OBJ's far call
 * to TU-A's public Op53Title1; the gate simulates the -1 B resync.
 * The trailing `add sp,0xc` over 8 pushed bytes = the vendor's
 * measured asymmetry, kept verbatim (the pilot's fn3 case-9
 * temp-leak class).  Epilogue BCC-generated.
 *
 * BC++ INLINE-ASM LAWS (CEO broadcast #4): no `;` comments inside
 * blocks; 6a-push = `db 06ah,imm`; db pairs where canonicalization
 * would drift the vendor bytes.
 *
 * THE CHKSTK LAW (boot-2/3 gates, readout 024; same as O53T32A): the
 * vendor fn head `b8 2e 00 9a [DD->1:4106]` = the -WD F_CHKSTK@
 * call at frame 0x2e; BCC generates it.  Boot-3 falsified the
 * unreferenced pad spellings (BCC 4.52 drops unreferenced locals
 * even volatile -> frame 0 = the measured -4).  The ONE 46-B struct
 * O53T_frm lands at bp-0x30; its flag/lvar fields ARE the vendor's
 * c7 46 dc / 83 46 ea+83 56 ec sites, converted to real C.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern char far O53_16ea_rec[];     /* pair off-half target  53:16ea */
extern BYTE far O53T_q4[12];        /* pair seg-slot target  53:17ee
                                       (TU-A data-half's O53T_q4)   */
extern void far O55_0000(void);     /* 55:0 */
extern void far Op53Title1(WORD a6, WORD a8, WORD aa, WORD ac,
                           WORD ae, WORD a10);   /* TU-A fn1 */
extern void far O34_0e42(void);     /* 34:e42 */
extern void far O34_0f3c(void);     /* 34:f3c */

void far Op53Title2(WORD a6, WORD a8, WORD aa, WORD ac, WORD ae,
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
        dw O53_16ea_rec                       /* st2a0 ->53:16ea    */
        db 0bbh
        dw O53T_q4                            /* st5    ->53:17ee   */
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
        call far ptr Op53Title1               /* 9a -> same-seg 0e e8 */
        db 083h, 0c4h, 00ch                   /* vendor add sp,0xc    */
        db 08bh, 056h, 008h, 08bh, 046h, 006h /* dx=[bp+8],ax=[bp+6] */
    }
    O53T_frm.flag = 0x0e;                     /* c7 46 dc 0e 00 */
    asm {
        db 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h
        call far ptr O34_0f3c
        db 083h, 0c4h, 006h
    }
    O53T_frm.flag = 6;                        /* c7 46 dc 06 00 (f2 tail) */
    O53T_frm.lvar += 4;                       /* 83 46 ea 04 / 83 56 ec 00 */
    asm {
        db 08bh, 046h, 0d0h                   /* ax = [bp-0x30]       */
        db 036h, 0a3h, 014h, 000h             /* ss: mov [0x14],ax    */
        db 058h, 05ah                         /* pop ax; pop dx       */
    }
}
