/*
 * O53B10A5.CPP - the ord-53 BCC band-corridor TU for cell band
 * O53_10A5 = seg-53 [0x10a5,0x13c0), 795 B (band 7; readout
 * 016-band7-10a5, org 20261029-1700).  Replaces the TASM cell
 * O53_10A5.OBJ SAME-SLOT at S27CUT-A.RSP:121 position 3.
 *
 * Band-3 rot shape (readout 009): ONE static C fn whose -WD prologue
 * IS fn1's head (iso 0x110b; the B8 DGROUP row lands at 0x110c via
 * ext53fix --rot 0x0:0x70:0xa) and whose -WD epilogue IS fn2's tail
 * (1f 5d 4d cb @0x13bc, auto).  fn2's head is db-verbatim inside the
 * block (b8 ff ff 45 55 8b ec 1e 8e d8 @0x129f); its DGROUP row lands
 * via --clonefix 0x67:0x1fb (fd14 5-byte law + readout-014 datum
 * carry).  The lead data run [0x10a5,0x110b) (102 B: the m16tail DD
 * table + st5 offset tables) precedes fn1 and rotates under the
 * prologue; it carries fixup forms, so --prepend is not applicable
 * (prepend injects bytes only - no fixup synthesis).
 *
 * Fixup mechanisms:
 *   call far ptr X    loc3 fd56 add=0 (15 rows; chkstk x2)
 *   dd far ptr X      loc3 fd56 add=0 (6 off-word-anchored DD rows)
 *   dw offset X       loc5 fd56 add=0 (7 st5 rows, incl. the 2 debt
 *                     sites 0x10f1/0x128d the 111-lc54 sidecar
 *                     EXCLUDED - now landed)
 *   mov bx, offset X  loc5 fd56 add=0 (2 st5 rows)
 *   mov ax, offset X  0x111e/0x12b2 a0->53:09b8 (probe; fallback
 *                     --rawfixup fd50 disp)
 *   push seg X        0x11cc/0x11e7 a1 rows (probe; fallback
 *                     --rawfixup fd56)
 * SYNTH publics (10): the staged cell's 8 (@Op53_10a5/10c1/10cf/
 * 10dd/110b/126b/1279/129f$qnv) + the 2 debt fold targets
 * @Op53_10b3$qnv:0xe / @Op53_125d$qnv:0x1b8.  Merge base 0x10a5 (the
 * slot's iso start; --pubdef off = iso_target - base).
 * si/di db-only; no jump tables (no --adj); no --prepend; odd-start
 * slot law: --segalign 1 (vendor A-field BYTE, readout 012).
 */
void far Op1_402a(void);
void far Op1_4106(void);
void far Op34_0e42(void);
void far Op34_0f3c(void);
void far Op34_0fa8(void);
void far Op35_2171(void);
void far Op44_0eec(void);
void far Op4_2908(void);
void far Op4_294a(void);
void far Op52_13ec(void);
void far Op53_10a5(void);
void far Op53_10b3(void);
void far Op53_10c1(void);
void far Op53_10cf(void);
void far Op53_10dd(void);
void far Op53_125d(void);
void far Op53_126b(void);
void far Op53_1279(void);
void far Op53_1654(void);
void far Op54_0f2e(void);
void far Op55_0000(void);
void far Op55_030b(void);
void far Op55_18c9(void);
void far Op8_1bbf(void);
void far Op8_1bf3(void);
extern "C" void far sprintf(void);

static void far Op53B10A5_tu(void)
{
    asm {
        // ---- lead data run [0x10a5,0x110b): rotates under ----
        // ---- the auto prologue via --rot 0x0:0x70:0xa   ----
        dd far ptr Op4_2908
        db 004h, 000h, 0EEh, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h
        dd far ptr Op4_294a
        db 08Fh, 040h, 0EAh, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h
        dd far ptr Op4_294a
        db 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h
        dd far ptr Op4_294a
        db 0B4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0CCh, 0FFh
        db 000h, 000h, 005h, 000h, 000h, 000h, 0FFh, 0FFh, 006h, 000h, 005h, 000h, 000h, 000h
        dw offset Op53_10b3
        db 000h, 000h, 005h, 000h, 000h, 000h
        dw offset Op53_10a5
        db 016h, 000h, 005h, 000h, 004h, 000h
        dw offset Op53_10c1
        db 01Eh, 000h, 005h, 000h, 004h, 000h
        dw offset Op53_10cf
        // ---- fn1 body [0x110b,0x125d) (prologue = auto) --
        // ---- run-2 [0x125d,0x129f) + fn2 [0x129f,0x13bc)-
        db 0B8h, 03Ah, 004h
        call far ptr Op1_4106
        // a0->53:09b8: BASM offset-forms
        // emit loc5; lands via --rawfixup fd50
        db 0B8h, 0FFh, 0FFh
        mov bx, offset Op53_10dd
        call far ptr Op55_0000
        db 08Bh, 046h, 00Ah, 005h, 044h, 000h, 0FFh, 076h, 00Ch, 050h
        // @Op34_1a28$qnvt1: BASM rejects @-leading syms;
        // lands via --extdef + --rawfixup 0x8e
        db 09Ah, 0FFh, 0FFh, 000h, 000h
        db 083h, 0C4h, 004h, 089h, 056h, 0C8h, 089h, 046h, 0C6h, 0C4h, 05Eh, 00Ah, 026h, 08Ah, 047h, 056h
        db 0B4h, 000h, 050h, 0C4h, 05Eh, 0C6h, 026h, 0FFh, 077h, 00Ah, 026h, 0FFh, 077h, 008h, 0C4h, 05Eh
        db 00Ah, 026h, 0FFh, 077h, 054h, 06Ah, 009h, 01Eh, 068h, 0D7h, 03Ch, 016h, 08Dh, 086h, 0C4h, 0FBh
        db 050h
        call far ptr sprintf
        db 083h, 0C4h, 012h, 089h, 046h, 0CAh, 066h, 08Bh, 046h, 0C6h, 066h, 089h, 046h, 0EAh, 066h, 083h
        db 07Eh, 0EAh, 000h, 074h, 03Ah, 06Ah, 000h, 0FFh, 076h, 0ECh, 0FFh, 076h, 0EAh
        call far ptr Op55_030b
        db 083h, 0C4h, 006h, 066h, 00Fh, 0B7h, 0C0h, 066h, 036h, 001h, 006h, 010h, 000h, 0C7h, 046h, 0D8h
        db 00Eh, 000h, 06Ah, 003h, 0FFh, 076h, 0ECh, 0FFh, 076h, 0EAh, 0C4h, 05Eh, 0EAh, 026h, 0C4h, 01Fh
        db 026h, 0FFh, 01Fh, 083h, 0C4h, 006h, 0C7h, 046h, 0D8h, 006h, 000h, 0EBh, 000h, 083h, 07Eh, 0CAh
        db 0FFh, 075h, 032h, 066h, 06Ah, 000h, 06Ah, 000h, 06Ah, 000h, 06Ah, 005h
        push seg Op8_1bf3
        db 068h
        dw offset Op8_1bf3
        db 066h, 06Ah, 000h, 016h, 08Dh, 046h, 0C4h, 050h
        call far ptr Op54_0f2e
        db 083h, 0C4h, 004h, 08Dh, 046h, 0C4h, 016h, 050h
        push seg Op8_1bbf
        db 068h, 0BFh, 01Bh
        call far ptr Op55_18c9
        db 083h, 0C4h, 01Ah, 0C7h, 046h, 0D8h, 016h, 000h, 016h, 08Dh, 086h, 0C4h, 0FBh, 050h, 016h, 08Dh
        db 046h, 0EEh, 050h
        call far ptr Op34_0e42
        db 083h, 0C4h, 008h, 0C7h, 046h, 0D8h, 01Eh, 000h, 016h, 08Dh, 046h, 0EEh, 050h, 0FFh, 076h, 008h
        db 0FFh, 076h, 006h
        call far ptr Op34_0fa8
        db 083h, 0C4h, 008h, 08Bh, 056h, 008h, 08Bh, 046h, 006h, 0C7h, 046h, 0D8h, 026h, 000h, 052h, 050h
        db 06Ah, 002h, 016h, 08Dh, 046h, 0EEh, 050h
        call far ptr Op34_0f3c
        db 083h, 0C4h, 006h, 0C7h, 046h, 0D8h, 01Eh, 000h, 083h, 046h, 0E6h, 004h, 083h, 056h, 0E8h, 000h
        db 08Bh, 046h, 0CCh, 036h, 0A3h, 014h, 000h, 058h, 05Ah, 08Dh, 066h, 0FEh, 01Fh, 05Dh, 04Dh, 0CBh
        dd far ptr Op35_2171
        db 087h, 020h, 0FAh, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h
        dd far ptr Op53_1654
        db 087h, 020h, 0F6h, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0D8h, 0FFh
        db 000h, 000h, 005h, 000h, 000h, 000h, 0FFh, 0FFh, 006h, 000h, 005h, 000h, 000h, 000h
        dw offset Op53_125d
        db 000h, 000h, 005h, 000h, 000h, 000h, 0FFh, 0FFh, 016h, 000h, 005h, 000h, 000h, 000h
        dw offset Op53_126b
        db 0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 02Ah, 000h
        call far ptr Op1_4106
        // a0->53:09b8: BASM offset-forms
        // emit loc5; lands via --rawfixup fd50
        db 0B8h, 0FFh, 0FFh
        mov bx, offset Op53_1279
        call far ptr Op55_0000
        db 066h, 0C7h, 046h, 0D4h, 000h, 000h, 000h, 000h, 06Ah, 019h
        call far ptr Op1_402a
        db 083h, 0C4h, 002h, 089h, 056h, 0FCh, 089h, 046h, 0FAh, 00Bh, 0C2h, 074h, 033h, 0C7h, 046h, 0E4h
        db 00Eh, 000h, 066h, 08Bh, 046h, 00Ah, 066h, 040h, 066h, 050h, 066h, 0FFh, 076h, 00Ah, 0FFh, 076h
        db 008h, 0FFh, 076h, 006h, 0FFh, 076h, 0FCh, 0FFh, 076h, 0FAh
        call far ptr Op52_13ec
        db 083h, 0C4h, 010h, 066h, 036h, 083h, 02Eh, 010h, 000h, 003h, 0C7h, 046h, 0E4h, 006h, 000h, 0EBh
        db 000h, 08Bh, 056h, 0FCh, 08Bh, 046h, 0FAh, 089h, 056h, 0D6h, 089h, 046h, 0D4h, 066h, 083h, 07Eh
        db 0D4h, 000h, 074h, 018h, 06Ah, 001h, 0FFh, 076h, 0D6h, 0FFh, 076h, 0D4h, 0FFh, 036h, 052h, 04Fh
        db 0FFh, 036h, 050h, 04Fh
        call far ptr Op44_0eec
        db 083h, 0C4h, 00Ah, 06Ah, 01Bh
        call far ptr Op1_402a
        db 083h, 0C4h, 002h, 089h, 056h, 0F8h, 089h, 046h, 0F6h, 00Bh, 0C2h, 074h, 03Dh, 0C7h, 046h, 0E4h
        db 01Eh, 000h, 066h, 06Ah, 002h, 0C4h, 05Eh, 006h, 026h, 0FFh, 077h, 054h, 066h, 08Bh, 046h, 00Ah
        db 066h, 040h, 066h, 050h, 066h, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 0FFh, 076h
        db 0F8h, 0FFh, 076h, 0F6h, 090h, 00Eh, 0E8h, 0A1h, 0F2h, 083h, 0C4h, 016h, 066h, 036h, 083h, 02Eh
        db 010h, 000h, 003h, 0C7h, 046h, 0E4h, 016h, 000h, 0EBh, 000h, 08Bh, 056h, 0F8h, 08Bh, 046h, 0F6h
        db 089h, 056h, 0D6h, 089h, 046h, 0D4h, 066h, 083h, 07Eh, 0D4h, 000h, 074h, 018h, 06Ah, 001h, 0FFh
        db 076h, 0D6h, 0FFh, 076h, 0D4h, 0FFh, 036h, 052h, 04Fh, 0FFh, 036h, 050h, 04Fh
        call far ptr Op44_0eec
        db 083h, 0C4h, 00Ah, 08Bh, 046h, 0D8h, 036h, 0A3h, 014h, 000h, 08Dh, 066h, 0FEh
    }
}
