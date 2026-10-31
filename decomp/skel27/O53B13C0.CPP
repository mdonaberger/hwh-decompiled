/*
 * O53B13C0.CPP - the ord-53 BCC band-corridor TU for cell band
 * O53_13C0 = seg-53 [0x13c0,0x1732), 882 B (band 8; readout
 * 017-band8-13c0, org 20261029-1700).  Replaces the TASM cell
 * O53_13C0.ASM same-slot in S27CUT-A.RSP (line 121 O53 block position 4,
 * after O53_10A5).
 *
 * MEGA-FN shape (band-2/4/6 law) with the band-8 wrinkle: the band ENDS
 * mid-table ([0x172e,0x1732) = 04 00 ff ff - b5/b8/b10 are the
 * data-ender bands; no fn tail at the band end), so the C -WD epilogue
 * would land at [0x1732,0x1736) PAST the band.  The TU compiles to
 * 886 B and ext53fix --trim 4 (NEW additive pass) removes the trailing
 * epilogue: SEGDEF len 882 exact, every fixup site/pubdef < 0x372.
 * Generator + verifier: /tmp/band8/gen_b8.py + verify_b8.py.
 *
 * ONE static C mega-fn (static: no PUBDEF of its own; the cell's 13
 * publics are --pubdef synths, plus the NEW mint @Op53_140f backing the
 * 0x1437 dw row - target of no other module):
 *  - the C -WD prologue IS fn1's (B8 DGROUP row @rel 0x1 = iso 0x13c1,
 *    auto);
 *  - fn2/fn3 prologues db'd with datum 00 00 (band-6 law; the DGROUP
 *    rows land via --clonefix 0x1:0x38 / 0x1:0x8a, datum-carry
 *    neutral - src auto 0000 == dst db 0000, readout 014);
 *  - ONE asm block = iso [0x13ca,0x1732) (rel 0x0a..0x372), 872 B.
 * ROW INVENTORY (63 emitted = 64 iso rows - the parked P2):
 *   48 st3 POINTER loc3 fd56: 39 dd far ptr + 9 call far ptr (9A heads
 *      generator-asserted); SCOPY@ (0x14db) is a db'd DD + --mfixup
 *      loc3 (BCC cannot spell the @-name in C; --extdef 'SCOPY@').
 *   3 st2 fd14 DGROUP (57:38cc): auto @rel 0x1 + 2 clones.
 *   1 st2 fd54 a0->53:09b8 @rel 0x9c: --rawfixup + --datum 0x9c:0xa56
 *      (inverse datum = target 0x9b8 + rel site 0x9c + 2; band-2/6 law;
 *      TU bytes stay iso-verbatim ff ff).
 *   4 st2 a1 add=1: debt pair @0x14a2/0x14b0 via the BCC mov-es form
 *      (bands 2/4/6; tgt = OWN public @Op53_1676 - cross-band demand
 *      from band 2/6 cells keeps it published); push-seg pair
 *      @0x152a/0x1545 via db-verbatim 68 00 00 + --mfixup loc2 fd56
 *      (the exact shape TASM emits; no BASM push-seg spelling needed).
 *   7 st5 PTR32 loc5: dw offset x5 + mov bx, offset (BB) + db 68/dw
 *      (0x152d push-imm operand overlay); includes the DD-species
 *      0x1437 row (img ff ff 00 00) the st5 SIDECAR manifest EXCLUDES -
 *      the TU lands it with the band-3/6 dw form (st5 species exact,
 *      img kept ff ff - loc5 sites are TLINK-parked like loc2 BASE).
 *   1 P2 POINTER @0x16e6 -> 53:0cb2: db ff ff 00 00, NO row (standing
 *      park: TLINK folds same-seg loc3 at EA-adjacent sites; do NOT
 *      chase - ticket standing record).
 * PUBDEF synths (14; merge base 0x13c0, module_rel = iso - base): the
 * retiring cell's full PUBLIC set (@Op53_13c0/13f7/141d/142b/1654/1676/
 * 16de/16ea/16f8/1706/1714 $qnv + _O53_16ea_rec/_O53_1714_rec mints) +
 * @Op53_140f (new).  EXTDEF synths: 'SCOPY@' and '@Op8_19d1$qnv'
 * (declared-but-unreferenced externs are dropped by BCC - the push-seg
 * a1 is Op8_19d1's only demand).  --trim 4 closes the tail.
 * LEDATA == C prologue + iso [0x13ca..0x1732) + C epilogue(4, trimmed),
 * except the fixup-masked operand sites and the 2 db'd prologue datums.
 */
void far Op1_4106(void);
void far Op44_2a92(void);
void far Op4_2908(void);
void far Op4_294a(void);
void far Op53_140f(void);
void far Op53_141d(void);
void far Op53_142b(void);
void far Op55_0000(void);
void far Op1_402a(void);
void far Op21_1884(void);
void far Op53_1676(void);
void far Op34_0e42(void);
void far Op1_2c65(void);
void far Op8_1a05(void);
void far Op54_0eeb(void);
void far Op55_18c9(void);
void far Op34_10a6(void);
void far Op34_0f3c(void);
void far Op34_1c0f(void);
void far Op55_030b(void);
void far Op53_08f7(void);
void far Op8_1fdf(void);
void far Op53_0cb2(void);
void far Op2_1d86(void);
void far Op51_1e72(void);
void far Op2_17d2(void);
void far Op2_1793(void);
void far Op2_17f2(void);
void far Op2_18d8(void);
void far Op2_18ed(void);
void far Op2_1902(void);
void far Op2_1919(void);
void far Op2_1954(void);
void far Op53_0d52(void);
void far Op2_1b92(void);
void far Op21_19ce(void);
void far Op53_129f(void);
void far Op53_13c0(void);
void far Op51_1821(void);
void far Op51_1849(void);
void far Op51_1871(void);
void far Op9_0c1a(void);
void far Op53_110b(void);
void far Op53_0eb8(void);
void far Op53_16de(void);
void far Op53_16ea(void);
void far Op53_16f8(void);
void far Op53_1706(void);

static void far Op53B13C0_tu(void)
{
    asm {
        db 033h, 0C0h
        call far ptr Op1_4106
        db 0C4h, 05Eh, 006h, 066h, 026h, 0FFh, 077h, 03Dh, 08Bh, 046h, 006h, 005h, 044h, 000h, 0FFh, 076h
        db 008h, 050h, 0FFh, 036h, 052h, 04Fh, 0FFh, 036h, 050h, 04Fh
        call far ptr Op44_2a92
        db 083h, 0C4h, 00Ch, 01Fh, 05Dh, 04Dh, 0CBh
        db 0B8h, 000h, 000h, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h
        db 033h, 0C0h
        call far ptr Op1_4106
        db 0B8h, 002h, 000h, 01Fh, 05Dh, 04Dh, 0CBh
        dd far ptr Op4_2908
        db 004h, 000h, 0EEh, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h
        dd far ptr Op4_294a
        db 08Fh, 040h, 0EAh, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0CCh, 0FFh
        db 000h, 000h, 005h, 000h, 010h, 000h
        dw offset Op53_140f
        db 000h, 000h, 005h, 000h, 000h, 000h, 0FFh, 0FFh, 00Eh, 000h, 005h, 000h, 010h, 000h
        dw offset Op53_141d
        db 0B8h, 000h, 000h, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h
        db 0B8h, 04Ah, 004h
        call far ptr Op1_4106
        db 0B8h, 0FFh, 0FFh
        mov bx, offset Op53_142b
        call far ptr Op55_0000
        db 066h, 083h, 07Eh, 006h, 000h, 075h, 016h, 06Ah, 057h
        call far ptr Op1_402a
        db 083h, 0C4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00Bh, 0C2h, 00Fh, 084h, 0B7h, 001h, 00Eh
        db 0E8h, 070h, 0FFh, 066h, 098h, 066h, 050h, 06Ah, 009h, 0FFh, 076h, 008h, 0FFh, 076h, 006h
        call far ptr Op21_1884
        db 083h, 0C4h, 00Ah, 0C4h, 05Eh, 006h
        mov word ptr es:[bx+02h], seg Op53_1676
        db 026h, 0C7h, 007h, 07Eh, 016h, 0C4h, 05Eh, 006h
        mov word ptr es:[bx+1Ah], seg Op53_1676
        db 026h, 0C7h, 047h, 018h, 0DAh, 016h, 066h, 06Ah, 000h, 08Bh, 046h, 006h, 005h, 044h, 000h, 0FFh
        db 076h, 008h, 050h
        call far ptr Op34_0e42
        db 083h, 0C4h, 008h, 08Dh, 086h, 0B4h, 0FBh, 016h, 050h, 01Eh, 068h, 0CCh, 038h, 0B9h, 000h, 004h
        db 09Ah
        db 000h, 000h, 000h, 000h
        db 0C4h, 05Eh, 00Ah, 066h, 026h, 08Bh, 047h, 008h, 066h, 089h, 046h, 0C2h, 016h, 08Dh, 046h, 0C6h
        db 050h, 016h, 08Dh, 086h, 0B4h, 0FBh, 050h, 08Bh, 046h, 006h, 005h, 054h, 000h, 0FFh, 076h, 008h
        db 050h, 016h, 08Dh, 046h, 0C8h, 050h, 01Eh, 068h, 0ECh, 03Ch, 0FFh, 076h, 0C4h, 0FFh, 076h, 0C2h
        call far ptr Op1_2c65
        db 083h, 0C4h, 018h, 089h, 046h, 0CAh, 083h, 07Eh, 0CAh, 004h, 074h, 032h, 066h, 06Ah, 000h, 06Ah
        db 000h, 06Ah, 000h, 06Ah, 005h, 068h, 000h, 000h
        db 068h
        dw offset Op8_1a05
        db 066h, 06Ah, 000h, 016h, 08Dh, 046h, 0C0h, 050h
        call far ptr Op54_0eeb
        db 083h, 0C4h, 004h, 08Dh, 046h, 0C0h, 016h, 050h, 068h, 000h, 000h, 068h, 0D1h, 019h
        call far ptr Op55_18c9
        db 083h, 0C4h, 01Ah, 0C4h, 05Eh, 006h, 006h, 053h, 083h, 07Eh, 0C6h, 001h, 075h, 005h, 0B8h, 001h
        db 000h, 0EBh, 002h, 033h, 0C0h, 05Bh, 007h, 026h, 088h, 047h, 056h, 0C7h, 046h, 0D8h, 006h, 000h
        db 016h, 08Dh, 086h, 0B4h, 0FBh, 050h, 016h, 08Dh, 046h, 0EEh, 050h
        call far ptr Op34_0e42
        db 083h, 0C4h, 008h, 089h, 056h, 0BEh, 089h, 046h, 0BCh, 0C4h, 05Eh, 0BCh, 026h, 0FFh, 077h, 00Ah
        db 026h, 0FFh, 077h, 008h, 08Bh, 046h, 006h, 005h, 044h, 000h, 0FFh, 076h, 008h, 050h
        call far ptr Op34_10a6
        db 083h, 0C4h, 008h, 06Ah, 002h, 016h, 08Dh, 046h, 0EEh, 050h
        call far ptr Op34_0f3c
        db 083h, 0C4h, 006h, 08Bh, 046h, 006h, 005h, 044h, 000h, 0FFh, 076h, 008h, 050h
        call far ptr Op34_1c0f
        db 083h, 0C4h, 004h, 089h, 056h, 0BAh, 089h, 046h, 0B8h, 066h, 08Bh, 046h, 0B8h, 066h, 089h, 046h
        db 0B4h, 0C4h, 05Eh, 0B4h, 026h, 0FFh, 077h, 00Ah, 026h, 0FFh, 077h, 008h, 08Bh, 046h, 006h, 005h
        db 044h, 000h, 0FFh, 076h, 008h, 050h
        call far ptr Op34_10a6
        db 083h, 0C4h, 008h, 066h, 08Bh, 046h, 0B8h, 066h, 089h, 046h, 0EAh, 066h, 083h, 07Eh, 0EAh, 000h
        db 074h, 03Ah, 06Ah, 000h, 0FFh, 076h, 0ECh, 0FFh, 076h, 0EAh
        call far ptr Op55_030b
        db 083h, 0C4h, 006h, 066h, 00Fh, 0B7h, 0C0h, 066h, 036h, 001h, 006h, 010h, 000h, 0C7h, 046h, 0D8h
        db 016h, 000h, 06Ah, 003h, 0FFh, 076h, 0ECh, 0FFh, 076h, 0EAh, 0C4h, 05Eh, 0EAh, 026h, 0C4h, 01Fh
        db 026h, 0FFh, 01Fh, 083h, 0C4h, 006h, 0C7h, 046h, 0D8h, 00Eh, 000h, 0EBh, 000h, 066h, 036h, 0FFh
        db 006h, 010h, 000h, 08Bh, 046h, 0CCh, 036h, 0A3h, 014h, 000h, 08Bh, 056h, 008h, 08Bh, 046h, 006h
        db 08Dh, 066h, 0FEh, 01Fh, 05Dh, 04Dh, 0CBh, 004h, 000h, 090h, 020h, 00Ah, 000h
        dd far ptr Op53_08f7
        db 054h, 06Fh, 06Bh, 065h, 06Eh, 050h, 061h, 075h, 073h, 065h, 049h, 06Eh, 073h, 074h, 072h, 075h
        db 063h, 074h, 069h, 06Fh, 06Eh, 020h, 02Ah, 000h
        dd far ptr Op8_1fdf
        db 000h, 000h, 000h, 000h
        dd far ptr Op53_0cb2
        dd far ptr Op2_1d86
        dd far ptr Op51_1e72
        dd far ptr Op2_17d2
        dd far ptr Op2_1793
        dd far ptr Op2_17f2
        dd far ptr Op2_18d8
        dd far ptr Op2_18ed
        dd far ptr Op2_1902
        dd far ptr Op2_1919
        dd far ptr Op2_1954
        dd far ptr Op53_0d52
        dd far ptr Op2_1b92
        dd far ptr Op21_19ce
        dd far ptr Op53_129f
        dd far ptr Op53_13c0
        dd far ptr Op51_1821
        dd far ptr Op51_1849
        dd far ptr Op51_1871
        dd far ptr Op9_0c1a
        dd far ptr Op53_110b
        dd far ptr Op53_0eb8
        db 018h, 000h, 05Ch, 000h
        dd far ptr Op53_16de
        db 08Bh, 0DCh, 036h, 083h, 047h, 004h, 0E8h, 0EAh, 0FFh, 0FFh, 000h, 000h
        dd far ptr Op4_2908
        db 004h, 000h, 0EEh, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h
        dd far ptr Op4_294a
        db 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h
        dd far ptr Op4_294a
        db 0B4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0D0h, 0FFh
        db 000h, 000h, 005h, 000h, 000h, 000h
        dw offset Op53_16ea
        db 006h, 000h, 005h, 000h, 004h, 000h
        dw offset Op53_16f8
        db 00Eh, 000h, 005h, 000h, 004h, 000h
        dw offset Op53_1706
    }
}
