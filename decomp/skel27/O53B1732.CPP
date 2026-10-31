/*
 * O53B1732.CPP - the ord-53 BCC band-corridor TU for cell band
 * O53_1732 = seg-53 [0x1732,0x19b9), 647 B (band 9; readout
 * 018-band9-1732, org 20261029-1700).  Replaces the TASM cell
 * O53_1732.ASM same-slot in S27CUT-A.RSP line 122 position 1 (compile-out
 * stem O53B1732.OBJ; fixed artifact O53B732F.OBJ, tail-F law).
 *
 * BAND-2 MEGA-FN SHAPE (interior data runs are INSIDE the asm block):
 * ONE static C fn (no cross-band consumers of this band's offsets - live
 * NE census: zero external rows target [0x1732,0x19b9); the cell publishes
 * only the 6 in-band dw/dw targets via --pubdef synth):
 *  - the C -WD prologue IS fn1's (auto DGROUP row @rel 0x001);
 *  - the C -WD epilogue IS fn4's tail (1F 5D 4D CB, 4 B - fn4 carries no
 *    8d 66 fe; generator-asserted);
 *  - ONE asm block = fn1 body + run1 + fn2 + run2 + fn3 + fn4 sans tail
 *    ([0x173c,0x19b5), 633 B), db-verbatim INCLUDING the -WD
 *    prologue bytes of fns 2..4 (each iso head exactly B8 FF FF 45 55 8B
 *    EC 1E 8E D8; fn1/2/3 tails preceded by 8d 66 fe - asserted).
 *
 * THE 7 DEBT ROWS:
 *  - 4 x OFFSET add=0 tgt 57:3CFC (NOT 38cc!): the fd14 fold law
 *    (readout 014) is rec = grp_base(0x38cc) + LEDATA datum -> every row
 *    needs datum 0x430.  fn1's row = the BCC auto (datum 0000 -> --datum
 *    0x1:0x430); fns 2/3/4 = db'd B8 FF FF prologues + --clonefix
 *    0x1:{0xd3,0x192,0x215} (datum carry) + --datum 0430 each.
 *  - 3 x OFFSET add=0 tgt 53:16EA: the a0->53 inverse-datum law (band
 *    2/3) - datum = target + site + 2 (module-rel): 0x16FF @0x13,
 *    0x17D1 @0xe5, 0x1890 @0x1a4, db'd as the B8 operands; records via
 *    --rawfixup SITE:2:0x54:1:none (fd54 loc2 segidx-1, 4-B form).
 *
 * BASM mnemonics ONLY on the probe-proven iso-exact fixup forms
 * (readouts 006/009/011): call far ptr X x17 (9A + loc3 fd56 add=0),
 * dd far ptr X x6 (loc3), dw offset X x4 + mov bx, offset X x3 (loc5
 * fd56 add=0, PTR32), mov word ptr es:[bx+2], seg X x1 (loc2 fd56
 * add=1, disp8 spelling - the a1 row @0x1990 -> 53:1cbb).  Near calls
 * (0e e8 rel16 @0x1847/0x1903) and all relative jumps: db-verbatim
 * position-independent.  No jump tables -> no --adj; si/di db-only ->
 * no --rot; no leading data run -> no --prepend.
 *
 * SYNTH rows (ext53fix.py, single invocation; sites are FINAL = module-rel):
 *   --clonefix 0x1:0xd3   fn2 DGROUP row (iso site 0x1805)
 *   --clonefix 0x1:0x192  fn3 DGROUP row (iso site 0x18c4)
 *   --clonefix 0x1:0x215  fn4 DGROUP row (iso site 0x1947)
 *   --datum 0x1:0x430 --datum 0xd3:0x430 --datum 0x192:0x430 --datum 0x215:0x430
 *   --rawfixup 0x13:2:0x54:1:none   (a0->53:16ea @rel 0x13)
 *   --rawfixup 0xe5:2:0x54:1:none   (@rel 0xe5)
 *   --rawfixup 0x1a4:2:0x54:1:none  (@rel 0x1a4)
 *   --pubdef @Op53_17c8$qnv:0x96    (iso 0x17c8 = 0x1732 + 0x96)
 *   --pubdef @Op53_17e0$qnv:0xae    (iso 0x17e0 = 0x1732 + 0xae)
 *   --pubdef @Op53_17ee$qnv:0xbc    (iso 0x17ee = 0x1732 + 0xbc)
 *   --pubdef @Op53_1887$qnv:0x155   (iso 0x1887 = 0x1732 + 0x155)
 *   --pubdef @Op53_189f$qnv:0x16d   (iso 0x189f = 0x1732 + 0x16d)
 *   --pubdef @Op53_18ad$qnv:0x17b   (iso 0x18ad = 0x1732 + 0x17b)
 *   (BCC's $qv EXTDEF spellings auto-rename to the corridor $qnv x18.)
 * LEDATA == C prologue + iso band [0x173c..0x19b5) + C epilogue, except
 * the fixup-masked operand sites (122 B).
 */
void far Op1_402a(void);
void far Op1_4106(void);
void far Op34_0e42(void);
void far Op34_0f3c(void);
void far Op34_0fa8(void);
void far Op34_1486(void);
void far Op4_2908(void);
void far Op4_294a(void);
void far Op53_1714(void);
void far Op53_17c8(void);
void far Op53_17e0(void);
void far Op53_17ee(void);
void far Op53_1887(void);
void far Op53_189f(void);
void far Op53_18ad(void);
void far Op53_1cbb(void);
void far Op55_0000(void);
void far Op7_025c(void);
static void far Op53B1732_tu(void)
{
    asm {
        db 0B8h, 02Eh, 000h
        call far ptr Op1_4106
        db 0B8h, 0FFh, 016h
        mov bx, offset Op53_1714
        call far ptr Op55_0000
        db 0C7h, 046h, 0DCh, 006h, 000h, 0FFh, 076h, 00Ch, 0FFh, 076h, 00Ah, 016h, 08Dh, 046h, 0EEh, 050h
        call far ptr Op34_0fa8
        db 083h, 0C4h, 008h, 0C7h, 046h, 0DCh, 00Eh, 000h, 0FFh, 076h, 010h, 0FFh, 076h, 00Eh, 016h, 08Dh
        db 046h, 0EEh, 050h
        call far ptr Op34_1486
        db 083h, 0C4h, 008h, 052h, 050h, 0FFh, 076h, 008h, 0FFh, 076h, 006h
        call far ptr Op34_0fa8
        db 083h, 0C4h, 008h, 08Bh, 056h, 008h, 08Bh, 046h, 006h, 0C7h, 046h, 0DCh, 016h, 000h, 052h, 050h
        db 06Ah, 002h, 016h, 08Dh, 046h, 0EEh, 050h
        call far ptr Op34_0f3c
        db 083h, 0C4h, 006h, 0C7h, 046h, 0DCh, 00Eh, 000h, 083h, 046h, 0EAh, 004h, 083h, 056h, 0ECh, 000h
        db 08Bh, 046h, 0D0h, 036h, 0A3h, 014h, 000h, 058h, 05Ah, 08Dh, 066h, 0FEh, 01Fh, 05Dh, 04Dh, 0CBh
        dd far ptr Op4_2908
        db 004h, 000h, 0EEh, 0FFh, 000h, 000h
        dd far ptr Op4_294a
        db 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h
        dd far ptr Op4_294a
        db 0B4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0D0h, 0FFh
        db 000h, 000h, 005h, 000h, 000h, 000h
        dw offset Op53_17c8
        db 006h, 000h, 005h, 000h, 004h, 000h
        dw offset Op53_17e0
        db 0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 02Eh, 000h
        call far ptr Op1_4106
        db 0B8h, 0D1h, 017h
        mov bx, offset Op53_17ee
        call far ptr Op55_0000
        db 0C7h, 046h, 0DCh, 006h, 000h, 0FFh, 076h, 010h, 0FFh, 076h, 00Eh, 0FFh, 076h, 00Ch, 0FFh, 076h
        db 00Ah, 016h, 08Dh, 046h, 0EEh, 050h
        call far ptr Op34_0e42
        db 083h, 0C4h, 008h, 052h, 050h, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 00Eh, 0E8h, 0E7h, 0FEh, 083h
        db 0C4h, 00Ch, 08Bh, 056h, 008h, 08Bh, 046h, 006h, 0C7h, 046h, 0DCh, 00Eh, 000h, 052h, 050h, 06Ah
        db 002h, 016h, 08Dh, 046h, 0EEh, 050h
        call far ptr Op34_0f3c
        db 083h, 0C4h, 006h, 0C7h, 046h, 0DCh, 006h, 000h, 083h, 046h, 0EAh, 004h, 083h, 056h, 0ECh, 000h
        db 08Bh, 046h, 0D0h, 036h, 0A3h, 014h, 000h, 058h, 05Ah, 08Dh, 066h, 0FEh, 01Fh, 05Dh, 04Dh, 0CBh
        dd far ptr Op4_2908
        db 004h, 000h, 0EEh, 0FFh, 000h, 000h
        dd far ptr Op4_294a
        db 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h
        dd far ptr Op4_294a
        db 0B4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0D0h, 0FFh
        db 000h, 000h, 005h, 000h, 000h, 000h
        dw offset Op53_1887
        db 006h, 000h, 005h, 000h, 004h, 000h
        dw offset Op53_189f
        db 0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 02Eh, 000h
        call far ptr Op1_4106
        db 0B8h, 090h, 018h
        mov bx, offset Op53_18ad
        call far ptr Op55_0000
        db 0C7h, 046h, 0DCh, 006h, 000h, 0FFh, 076h, 010h, 0FFh, 076h, 00Eh, 016h, 08Dh, 046h, 0EEh, 050h
        call far ptr Op34_0e42
        db 083h, 0C4h, 008h, 052h, 050h, 0FFh, 076h, 00Ch, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 076h
        db 006h, 00Eh, 0E8h, 028h, 0FEh, 083h, 0C4h, 00Ch, 08Bh, 056h, 008h, 08Bh, 046h, 006h, 0C7h, 046h
        db 0DCh, 00Eh, 000h, 052h, 050h, 06Ah, 002h, 016h, 08Dh, 046h, 0EEh, 050h
        call far ptr Op34_0f3c
        db 083h, 0C4h, 006h, 0C7h, 046h, 0DCh, 006h, 000h, 083h, 046h, 0EAh, 004h, 083h, 056h, 0ECh, 000h
        db 08Bh, 046h, 0D0h, 036h, 0A3h, 014h, 000h, 058h, 05Ah, 08Dh, 066h, 0FEh, 01Fh, 05Dh, 04Dh, 0CBh
        db 0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h
        call far ptr Op1_4106
        db 066h, 083h, 07Eh, 006h, 000h, 075h, 014h, 06Ah, 016h
        call far ptr Op1_402a
        db 083h, 0C4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00Bh, 0C2h, 074h, 037h, 06Ah, 0FFh, 06Ah
        db 002h, 06Ah, 001h, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 076h, 006h
        call far ptr Op7_025c
        db 083h, 0C4h, 00Ch, 0C4h, 05Eh, 006h
        mov word ptr es:[bx+2], seg Op53_1cbb
        db 026h, 0C7h, 007h, 0C3h, 01Ch, 0C4h, 05Eh, 006h, 026h, 0C7h, 047h, 006h, 00Eh, 000h, 0C4h, 05Eh
        db 006h, 026h, 0C7h, 047h, 008h, 00Dh, 000h, 066h, 036h, 0FFh, 006h, 010h, 000h, 08Bh, 056h, 008h
        db 08Bh, 046h, 006h
    }
}
