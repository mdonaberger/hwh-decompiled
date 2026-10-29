/*
 * O53T337C.C - MAIN16.DLL ord-53 band-ladder T3 lane-C TU 7C (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3c).  FN-ONLY TU for the
 * 13C0 cell's fn: [0x1449,0x1654) (523 B), byte truth
 * src2/skel27/O53_13C0.ASM.  The tail run [0x1654,0x1732) (222 B)
 * RETIRED to the TASM carve src2/skel27/T337CT.ASM (readout 070: the
 * 060 file-scope asm{} block crashed BCC at compile - the CEO boot
 * exited dosbox with a 0-byte OBJ; the proven species is the T33GRG
 * carve, readout 061).  Tuple -zCSEG53C -zR_DATA, codegen axis
 * -3 (no add/adc pair in the cell).
 *
 * [FORK 7C-MERGE] the 035 sec.6 packet split fn [1449,151c) (211 B,
 * code) from run [151c,1732) (534 B, "data") - but the vendor fn's
 * body CONTINUES through the "run" (the 54:0eeb / 55:18c9 / 55:30b /
 * 34:* calls and the epilogue ride 0x151c..0x1653) and its
 * BCC-generated epilogue '8d 66 fe 1f 5d 4d cb' seats at
 * [0x164d,0x1653) INSIDE the run span, immediately before the run's
 * first data bytes at 0x1654 (the Op53_1654 head).  A TU boundary at
 * 0x151c would strand the generated epilogue mid-stream (+7 B
 * drift); the vendor's own module is code-then-data (035 sec.6 axis
 * e).  [FORK 7C-SPLIT, readout 070] the true TU boundary is the FN
 * END 0x1654: the epilogue completes at 0x1653 and the run's first
 * data byte is 0x1654 - this TU covers [0x1449,0x1654) and the TASM
 * carve T337CT.ASM covers [0x1654,0x1732) (linked IMMEDIATELY after
 * this TU); spans still tile (79+58+523+222 = 882; cells sum 2688
 * exactly).
 *
 * ROWS: st2a0 at 0x144a ->57:38cc (AUTO).  Frame 0x44a -> mov-ax
 * F_CHKSTK@ (AUTO).  Pair at 0x145c/0x145f (ledata 0x13/0x16): 'dw
 * O53_09b8' (O-half, T3b-provided) + 'dw O53T37B_b2' (st5 half
 * ->53:142b, TU 7B's public).  THE SURVIVAL ROWS (035 sec.1): the
 * two PUSH SEG st2+add rows at 0x152a ->8:1a05 and at 0x1545 ->8:19d1,
 * spelled [FORK 7C-SEG] as in-fn BASM 'dw SEG O8_xxx', with the
 * companion X row at 0x152d ->8:1a05 as 'dw O8_1a05' (the loc5
 * PTR32->8 closure on the wired seg-8 surface); the at 0x1547
 * companion = the vendor's LITERAL '68 d1 19' (no record), dbs.
 * THE Q4 SITES at 0x14a2/0x14b0 ->53:1676 render as the vendor's
 * LITERAL '26 c7 47 02 00 00' / '26 c7 47 1a 00 00' bytes (the Q4
 * park law: plain-0 stores, NO fixup, rows expected-missing).  THE
 * P2 SITE at 0x16e6 (fold family) renders as the literal 'ff ff 00 00'
 * bytes, row stays absent.  The SCOPY@ row at 0x14db re-renders as the
 * PURE LITERAL corridor (boot-4 adjudicated: BCC -O- inlines the 4-B
 * struct copy and never emits SCOPY@, and BASM SCOPY@ is fatal - the
 * fallback C assignment was the boot-4 -9 B defect).  The corridor is
 * 18 db bytes ending '9a ff ff 00 00' with NO fixup and NO demand row
 * (049 sec.2(c)); the src push-imm is the 0x38cc seat offset as the
 * literal the vendor's own link folded it to (1259 vt-off law).
 * st3 call/DD rows
 * re-render EQUAL: 55:0, 1:402a, 21:1884 (standing mints), 34:0e42
 * x2, 34:10a6 x2, 34:0f3c, 34:0fa8, 34:1c0f, 1:2c65, 54:0eeb,
 * 55:30b, 55:18c9 (alias demands _O34_1c0f/_O1_2c65/_O54_0eeb/
 * _O55_030b/_O55_18c9).  The TAIL-RUN DD SET (53:08f7, 8:1fdf,
 * 53:0cb2/0d52/0eb8/110b/129f/13c0, 53:16de, 2:1d86/2:1b92/2:17d2/
 * 2:1793/2:17f2/2:18d8/2:18ed/2:1902/2:1919/2:1954, 51:1e72/51:1821/
 * 51:1849/51:1871, 21:19ce, 9:0c1a, 4:2908/4:294a) RETIRED to
 * T337CT.ASM (readout 070): its 26 externs left this TU with the
 * tail block; the carve re-demands them C-spelled, providers
 * unchanged (readout 070 census).
 *
 * THE FRAME LAW: ONE 0x44a-B struct: dst[4] at +0 (bp-0x44c, the
 * SCOPY lea/dest site, db bytes), v1 at +0x408 (bp-0x44, the 89 56
 * be / 89 46 bc reg-pair stores stay dbs), f28 at +0x424 (bp-0x28,
 * the three 'c7 46 d8 imm' stores = real C: 6, 0x16, 0x0e).  The
 * '5e'-less tail ends '36 a3 14 00' before BCC's generated 7-B unwind.
 *
 * DATA STREAM (ledata 0x20b = 53:0x1654 on, 222 B): RETIRED to the
 * TASM carve src2/skel27/T337CT.ASM (readout 070; the 060 file-scope
 * asm{} block crashed BCC - the 057 far-object pad law had already
 * proven no C far-object species renders these odd seats, and the
 * asm{} escalation died at compile).  The carve carries, verbatim
 * from the twin rows: the Op53_1654 head[6] (public, consumed by TU
 * 6B's DD row) + DD 53:08f7 + the 24-B "TokenPauseInstruction *"
 * string + the vt table _O53_1676[24] at 0x1676 (PUBLIC - the 334F/
 * 335A st2+add stores bind; entry 0 = the wired 8:1fdf DD row,
 * entry 1 = literal NULL, no fixup) + the '18 00 5c 00' word pair +
 * DD 53:16de + the Op53_16de stub bytes (public, at 0x16de) + the P2
 * literal at 0x16e6 + the T1 pair-target publics _O53_16ea_rec at
 * 0x16ea / _O53_1714_rec at 0x1714 + the 035 sec.6 park slots at
 * 0x1720 ->53:16ea, at 0x1728 ->53:16f8, at 0x1730 ->53:1706.  The
 * 18 tail publics move to the carve name-identically (every consumer
 * binds unchanged); WAVE SLOT: T337CT immediately after O53T337C.
 */

/* THE CLASS LAW (readout 038): must precede the first real token.
 * The fn is unaffected (-zE/-zF gate far DATA only); the tail-run
 * statics emit as SEG53C class CODE far-data, NO DGROUP membership. */
#pragma option -zR_DATA
#pragma option -zESEG53C
#pragma option -zFCODE

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern char far O53_09b8[];         /* O-half target 53:09b8 (T3b)    */
extern char far O53T37B_b2[];       /* pair bx-half target 53:142b    */
extern void far O8_1a05(void);      /* 8:1a05 - WIRED SURFACE (alias) */
extern void far O8_19d1(void);      /* 8:19d1 - WIRED SURFACE (alias) */
extern void far O55_0000(void);     /* 55:0 */
extern void far O1_402a(void);      /* 1:402a */
extern void far O21_1884(void);     /* 21:1884 */
extern void far O34_0e42(void);     /* 34:0e42 */
extern void far O34_10a6(void);     /* 34:10a6 */
extern void far O34_0f3c(void);     /* 34:0f3c */
extern void far O34_0fa8(void);     /* 34:0fa8 */
extern void far O34_1c0f(void);     /* 34:1c0f (demand: _O34_1c0f) */
extern void far O55_30b(void);      /* 55:30b (demand: _O55_030b) */
extern void far O55_18c9(void);     /* 55:18c9 (demand: _O55_18c9) */
extern void far O1_2c65(void);      /* 1:2c65 (demand: _O1_2c65) */
extern void far O54_0eeb(void);     /* 54:0eeb (demand: _O54_0eeb) */

typedef struct { BYTE b[4]; } O53T37C_R4;

/*
 * fn 1449 (523 B of code = 10-B -WD prologue + 8-B F_CHKSTK@ at
 * frame 0x44a + body + 7-B unwind 8d 66 fe 1f 5d 4d cb).
 */
void far Op53_1449(void)
{
    struct {                        /* 0x44a B -> bp-0x44c..bp-0x03 */
        O53T37C_R4 dst;             /* +0x000 bp-0x44c (SCOPY dest) */
        char pad0[0x404];           /* +0x004                       */
        void far *v1;               /* +0x408 bp-0x44 (db stores)   */
        char pad1[0x18];            /* +0x40c                       */
        WORD f28;                   /* +0x424 bp-0x28 (c7 46 d8)    */
        char pad2[0x24];            /* +0x426                       */
    } O53T_frm;

    asm {
        db 0b8h                               /* mov ax,imm (pair)  */
        dw O53_09b8                           /* st2a0 ->53:09b8    */
        db 0bbh                               /* mov bx,imm (pair)  */
        dw O53T37B_b2                         /* st5    ->53:142b   */
        call far ptr O55_0000                 /* 9a + st3 (55:0)    */
        db 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 057h
        call far ptr O1_402a                  /* 9a + st3 (1:402a)  */
        db 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h
        db 00bh, 0c2h, 00fh, 084h, 0b7h, 001h, 00eh, 0e8h, 070h
        db 0ffh, 066h, 098h, 066h, 050h, 06ah, 009h, 0ffh, 076h
        db 008h, 0ffh, 076h, 006h
        call far ptr O21_1884                 /* 9a + st3 (21:1884) */
        db 083h, 0c4h, 00ah, 0c4h, 05eh, 006h
        db 026h, 0c7h, 047h, 002h, 000h, 000h /* Q4 park at 0x14a2:   */
        db 026h, 0c7h, 007h, 07eh, 016h       /* literal, no fixup  */
        db 0c4h, 05eh, 006h
        db 026h, 0c7h, 047h, 01ah, 000h, 000h /* Q4 park at 0x14b0    */
        db 026h, 0c7h, 047h, 018h, 0dah, 016h
        db 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 044h, 000h
        db 0ffh, 076h, 008h, 050h
        call far ptr O34_0e42                 /* 9a + st3 (34:0e42) */
        db 083h, 0c4h, 008h
    }
    /* [FORK 7C-SCOPY, boot-4 adjudicated -> PURE LITERAL corridor]:
     * BCC 4.0 -O- inlines the 4-B far-struct assignment (66 a1 imm +
     * store + a loc1 seat fixup: the boot-4 defect, -9 B and one
     * extra fixup) and never emits SCOPY@; BASM 'call far ptr
     * SCOPY@' is fatal (Undefined symbol, boot-3).  The vendor-true
     * render is the literal corridor (the 047 sec.6 P2-park class:
     * an unfixed 9a can never fold, the image stays vendor-exact,
     * the iso row stays masked-only).  push ss/lea dst (bp-0x44c),
     * push ds/push imm 0x38cc - the seat-head offset as the LITERAL
     * the vendor's own link folded it to (the 1259 vt-off law: no
     * iso record there, the byte compares unmasked) - mov cx,4, and
     * the far call with the iso's own unresolved image bytes
     * '9a ff ff 00 00' (iso record 0x14db span 4 masks the operand;
     * NO fixup, NO demand - 049 sec.2(c): _O1_47c9 is not minted
     * against this site).  18 B, zero compiler fixups; the stream
     * re-ties 745 and every downstream site re-seats +9. */
    asm {
        db 08dh, 086h, 0b4h, 0fbh            /* lea ax,[bp-0x44c] (dst)   */
        db 016h, 050h                        /* push ss; push ax          */
        db 01eh                              /* push ds                   */
        db 068h, 0cch, 038h                  /* push 0x38cc (seat head)   */
        db 0b9h, 000h, 004h                  /* mov cx,0x0004             */
        db 09ah, 0ffh, 0ffh, 000h, 000h      /* call far 1:0x47c9 literal */
        db 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 008h, 066h
        db 089h, 046h, 0c2h, 016h, 08dh, 046h, 0c6h, 050h, 016h
        db 08dh, 086h, 0b4h, 0fbh, 050h, 08bh, 046h, 006h, 005h
        db 054h, 000h, 0ffh, 076h, 008h, 050h, 016h, 08dh, 046h
        db 0c8h, 050h, 01eh, 068h, 0ech, 03ch, 0ffh, 076h, 0c4h
        db 0ffh, 076h, 0c2h
        call far ptr O1_2c65                  /* 9a + st3 (1:2c65)  */
        db 083h, 0c4h, 018h, 089h, 046h, 0cah, 083h, 07eh, 0cah
        db 004h, 074h, 032h
        db 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h
        db 068h
        dw SEG O8_1a05                        /* st2+add ->8:1a05 (SURVIVAL) */
        db 068h
        dw O8_1a05                            /* st5 PTR32->8 (the X row)    */
        db 066h, 06ah, 000h, 016h, 08dh, 046h, 0c0h, 050h
        call far ptr O54_0eeb                 /* 9a + st3 (54:0eeb) */
        db 083h, 0c4h, 004h, 08dh, 046h, 0c0h, 016h, 050h
        db 068h
        dw SEG O8_19d1                        /* st2+add ->8:19d1 (SURVIVAL) */
        db 068h, 0d1h, 019h                   /* the vendor LITERAL, no record */
        call far ptr O55_18c9                 /* 9a + st3 (55:18c9) */
        db 083h, 0c4h, 01ah, 0c4h, 05eh, 006h, 006h, 053h, 083h
        db 07eh, 0c6h, 001h, 075h, 005h, 0b8h, 001h, 000h, 0ebh
        db 002h, 033h, 0c0h, 05bh, 007h, 026h, 088h, 047h, 056h
    }
    O53T_frm.f28 = 0x06;                      /* c7 46 d8 06 00 */
    asm {
        db 016h, 08dh, 086h, 0b4h, 0fbh, 050h, 016h, 08dh, 046h
        db 0eeh, 050h
        call far ptr O34_0e42                 /* 9a + st3 (34:0e42) */
        db 083h, 0c4h, 008h, 089h, 056h, 0beh, 089h, 046h, 0bch
        db 0c4h, 05eh, 0bch, 026h, 0ffh, 077h, 00ah, 026h, 0ffh
        db 077h, 008h, 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh
        db 076h, 008h, 050h
        call far ptr O34_10a6                 /* 9a + st3 (34:10a6) */
        db 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 0eeh
        db 050h
        call far ptr O34_0f3c                 /* 9a + st3 (34:0f3c) */
        db 083h, 0c4h, 006h, 08bh, 046h, 006h, 005h, 044h, 000h
        db 0ffh, 076h, 008h, 050h
        call far ptr O34_1c0f                 /* 9a + st3 (34:1c0f) */
        db 083h, 0c4h, 004h, 089h, 056h, 0bah, 089h, 046h, 0b8h
        db 066h, 08bh, 046h, 0b8h, 066h, 089h, 046h, 0b4h, 0c4h
        db 05eh, 0b4h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h
        db 008h, 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h
        db 008h, 050h
        call far ptr O34_10a6                 /* 9a + st3 (34:10a6) */
        db 083h, 0c4h, 008h, 066h, 08bh, 046h, 0b8h, 066h, 089h
        db 046h, 0eah, 066h, 083h, 07eh, 0eah, 000h, 074h, 03ah
        db 06ah, 000h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah
        call far ptr O55_30b                  /* 9a + st3 (55:30b)  */
        db 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h
        db 001h, 006h, 010h, 000h
    }
    O53T_frm.f28 = 0x16;                      /* c7 46 d8 16 00 */
    asm {
        db 06ah, 003h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah
        db 0c4h, 05eh, 0eah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh
        db 083h, 0c4h, 006h
    }
    O53T_frm.f28 = 0x0e;                      /* c7 46 d8 0e 00 */
    asm {
        db 0ebh, 000h
        db 066h, 036h, 0ffh, 006h, 010h, 000h /* ss: inc dword 0x10 */
        db 08bh, 046h, 0cch                   /* ax = [bp-0x34]     */
        db 036h, 0a3h, 014h, 000h             /* ss: mov [0x14],ax  */
        db 08bh, 056h, 008h, 08bh, 046h, 006h
    }
}

/* THE TAIL (readout 070): the 222-B data run [0x1654,0x1732) and its
 * file-scope asm{} block are GONE from this TU - the block crashed
 * BCC at compile (CEO boot 2026-10-27: dosbox exit, 0-byte OBJ; the
 * 060 model spliced an old OBJ and never compiled the source).  The
 * run lives as the TASM carve src2/skel27/T337CT.ASM (the T33GRG
 * species, readout 061: 0-drift, pub census), which links
 * IMMEDIATELY after this TU and carries the 18 tail publics
 * name-identically.  THE PAD LAW survives as the reason: BCC
 * 2-aligns C far objects to their module offset (057 sec.2-2,
 * boot-falsified twice), every tail object's true seat is ODD, so no
 * C far-object species - and, as the crash proved, no file-scope
 * asm{} species either - renders this window.  The far-object pad
 * law row and the tail ROWS/seat map now live in T337CT.ASM's
 * header; this TU ends at its fn (LEDATA 523 B, pub _Op53_1449@0,
 * 16 extdefs = the 15 fn externs above + F_CHKSTK@).
 */
