/*
 * O53T32A.C - MAIN16.DLL ord-53 band-ladder TU-A (ticket
 * 009-m16-ladder, run 20261027-1100, lane BccLadder).  Code TU for
 * vendor piece M-code1: fn1 [0x1732,0x17c8) (150 B), byte truth
 * src2/skel27/O53_1732.ASM (obj_gate 0-drift).  Compiled via the
 * CMPWIN7 window, tuple -zCSEG53C -zR_DATA (code -> SEG53C, the
 * DGROUP _DATA SEGDEF present and EMPTY - the TU48/SUBALLOC 0-len
 * anchor class: this TU's -WD prologue DS-load fixup targets its own
 * 0-len _DATA base, which resolves to the FIRST non-empty _DATA in
 * the DGROUP stream = O53T32Z's Times payload at 0x3cfc.  That is
 * the measured seat law behind all eight ->57:3cfc rows of the
 * band).
 *
 * THE M1 ROWS (fixdiff --ord 53, span-filtered; st3 far-call rows
 * re-render EQUAL):
 *   st2a0 @0x1733 OFFSET a0 -> 57:3cfc  (the -WD prologue imm)
 *   st2a0 @0x1745 OFFSET a0 -> 53:16ea  (the far-const pair, off half)
 *   st5   @0x1748 PTR32      -> 53:1714  (the pair, seg-slot; 2-B site)
 *
 * THE PAIR LAW (open, gate-marked): the vendor renders `mov ax,imm /
 * mov bx,imm` with BCC's fd-0x46 chain (the S2A/S5 TU-only species:
 * the NE OFFSET row load-deferred img ff ff; the NE PTR32 row with a
 * 2-B site - o53_band_gate LOC_SPAN: loc5 = loader-resolved 2 B).
 * This source spells the two operand words as inline-asm `dw SYM`
 * (TASM-in-BCC loc2 fixups); boot-1's OMF census measures the
 * species.  The documented iteration fallback = the C far-const
 * assignment form (the pilot's boot-2 vt-store law).  Bytes are
 * exact-by-construction around the two operand words either way.
 *
 * THE CHKSTK LAW (boot-2/3 gates, readout 024): the vendor fn head call
 * `b8 2e 00 9a [DD->1:4106]` IS the -WD F_CHKSTK@ call at frame
 * 0x2e (iso-wide: 17 mov-ax chkstk sites + 17 `8d 66 fe` epilogues;
 * TU48P boot law: arg = exact local-byte sum F, locals region
 * [bp-(F+2)..bp-3] over the saved DS at [bp-2], epilogue `lea
 * sp,[bp-2]` constant, xor ax,ax form at F=0, -N does not suppress).
 * BCC therefore GENERATES this call.  Boot-3 falsified both
 * unreferenced spellings (`char pad[0x30]`, `volatile char
 * pad[0x2e]`): BCC 4.52 drops unreferenced locals regardless of
 * volatile -> frame 0, xor form, no lea (the measured -4).  The
 * closed spelling = ONE anonymous 46-B struct: a single local lands
 * at the region start bp-0x30 deterministically, and its field
 * offsets hit the vendor's in-frame C sites exactly - flag@+0x0c =
 * bp-0x24 (the four `c7 46 dc imm` stores, converted to real C
 * assignments) and lvar@+0x1a = bp-0x16 (the `83 46 ea 04 / 83 56
 * ec 00` long increment, converted to `lvar += 4`).  Those encodings
 * are vendor-proven BCC output.  The below-frame read [bp-0x30] and
 * the ss:[0x14] store stay literal dbs.  The F_CHKSTK@ operand
 * re-binds to the 1:4106 mint at the CEO wiring round (byte-
 * invisible at OBJ level; gate masks call operands).  CODEGEN AXIS
 * (boot-4): the tuple runs `-2` (80286-class) - the vendor's long
 * increment is the two-word add/adc pair `83 46 ea 04 / 83 56 ec
 * 00`; under `-3` BCC collapses it to one 66-prefixed dword add
 * (66 83 46 xx 04, 5 B) = the measured -3.  fn4's 66-prefix ops are
 * literal dbs and unaffected by the flag.
 *
 * BC++ INLINE-ASM LAWS (CEO broadcast #4, pilot boots 5-7): no `;`
 * comment lines inside blocks; the 6a-push form = literal
 * `db 06ah,imm`; mnemonic canonicalization (or ax,dx -> 09 d0) =
 * db pairs where the vendor byte matters; no C labels in blocks
 * (fixed-displacement jumps = `db 074h,disp`).

 * The far-call stubs (O55_0000, O34_*, and the pair targets
 * O53_16ea_rec/O53_1714_rec) are the documented stub-set extension
 * for the CEO wiring round; EXTDEF spelling is byte-invisible.  fn2
 * (O53T32B) far-calls THIS fn's public Op53Title1 and TLINK renders
 * the same-seg 9a -> 0e e8 rewrite.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern char far O53_16ea_rec[];     /* pair off-half target  53:16ea */
extern char far O53_1714_rec[];     /* pair seg-slot target  53:1714 */
extern void far O55_0000(void);     /* 55:0 */
extern void far O34_0fa8(void);     /* 34:fa8 */
extern void far O34_1486(void);     /* 34:1486 */
extern void far O34_0f3c(void);     /* 34:f3c */

/*
 * fn1 @0x1732 (150 B = 10-B -WD prologue + 8-B F_CHKSTK@ call at
 * frame 0x2e + 125-B body + 7-B unwind 8d 66 fe 1f 5d 4d cb).
 * TITLE writer template instance 1.  The 46-B frame struct forces
 * the frame (see the CHKSTK LAW above); its flag/lvar fields ARE
 * the vendor's in-frame sites, so the stores convert to real C and
 * the remaining body pokes stay db-literals.  Epilogue is
 * BCC-generated from frame>0 - gate verifies 0x17c4..0x17c7.
 */
void far Op53Title1(WORD a6, WORD a8, WORD aa, WORD ac, WORD ae,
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
        db 0b8h                               /* mov ax,imm (pair)  */
        dw O53_16ea_rec                       /* st2a0 ->53:16ea    */
        db 0bbh                               /* mov bx,imm (pair)  */
        dw O53_1714_rec                       /* st5    ->53:1714   */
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
