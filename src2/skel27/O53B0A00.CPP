/*
 * O53B0A00.CPP - the ord-53 BCC band-corridor TU for cell band
 * O53_0A00 = seg-53 [0x0a00,0x0cb2), 690 B (band 6; readout
 * 015-band6-0a00, org 20261029-1700).  Replaces the TASM cell O53_0A00.ASM
 * same-slot in S27CUT-A.RSP (O53 block position 5, after O53_06FB).
 *
 * MEGA-FN shape (band-2/4 law; NO --prepend: the band's two data runs sit
 * BETWEEN fns, i.e. inside the one asm block).  FOUR iso fns at 0x0a00/
 * 0x0ad2/0x0b91/0x0c14 (heads exactly B8 FF FF 45 55 8B EC 1E 8E D8, tails
 * exactly 1F 5D 4D CB - generator-asserted):
 *  - the C -WD prologue IS fn1's (B8 DGROUP row @band-rel 0x001, auto);
 *  - the C -WD epilogue IS fn4's tail (auto);
 *  - ONE asm block = [0x0a0a,0x0cae) with BASM mnemonics ONLY on the
 *    probe-proven iso-exact fixup forms (readouts 006/011):
 *      call far ptr X   9A + loc3 fd56 add=0  (12 rows)
 *      dd far ptr X     loc3 fd56 add=0       (10 rows)
 *      mov bx, offset X BB + loc5 fd56 add=0  (3 st5 rows)
 *      dw offset X      loc5 fd56 add=0       (4 st5 rows in the runs)
 *      mov w es:[bx+d8], seg X loc2 fd56 add=1 (2 a1 rows, disp8 02/1a)
 * SYNTH rows (ext53fix.py, single invocation, EXISTING flags only):
 *   --clonefix 0x1:0xd3 / 0x1:0x192 / 0x1:0x215  fn2/3/4 DGROUP rows
 *       (iso sites 0x0ad3/0x0b92/0x0c15; fd14 5-B law).
 *   --rawfixup 0x13:2:0x54:1:none / 0xe5:... / 0x1a4:...  the 3 a0->53:09b8
 *       rows (inverse-datum fd54 law: LEDATA datum = target + site + 2).
 *   --pubdef x6  @Op53_0a96/0aae/0abc/0b55/0b6d/0b7b$qnv at module_rel =
 *       iso - merge_base 0x0a00 (the staged cell's full PUBLIC set; no fn
 *       publics - the mega is static and NO cross-band consumer targets
 *       [0x0a00,0x0cb2), iso census).
 * P2-PARKED law: the bytes 9A FF FF 00 00 @0x0c40 (iso POINTER record
 * -> 53:13f7) are db-verbatim with NO fixup: TLINK folds same-seg loc3
 * fixups at 9A/EA sites (no record + image rewrite), so the record is
 * structurally beyond the corridor; the row stays target-only (standing
 * record program, do NOT chase).
 * PROLOGUE-DATUM law: fn2/3/4 prologue datums are db'd 00 00 (band-2
 * boot-verified spelling), NOT the parked ff ff - TLINK folds the site's
 * LEDATA word into the fd14 DGROUP NE record (grp_base + datum; boot 27/28
 * -1 law, readout 014).  The in-tree --clonefix datum-carry is a no-op
 * (src auto @0x1 = 00 00 == dst).
 * Near call 0E E8 E7 FE @0x0b15 (-> fn1 @0x0a00) and all relative jumps
 * are position-independent same-segment bytes: db-verbatim exact.  si/di
 * db-only -> no --rot; no jump tables -> no --adj; no PTR32 in-band.
 * LEDATA == C prologue + iso band [0x0a0a..0x0cae) + C epilogue, except
 * the fixup-masked operand sites and the 3x2 clone-datum words.
 */
void far Op1_402a(void);
void far Op1_4106(void);
void far Op21_1884(void);
void far Op34_0e42(void);
void far Op34_0f3c(void);
void far Op34_0fa8(void);
void far Op34_1486(void);
void far Op4_2908(void);
void far Op4_294a(void);
void far Op53_09e2(void);
void far Op53_0a96(void);
void far Op53_0aae(void);
void far Op53_0abc(void);
void far Op53_0b55(void);
void far Op53_0b6d(void);
void far Op53_0b7b(void);
void far Op53_1676(void);
void far Op55_0000(void);

static void far Op53_0a00(void)
{
    asm {
        db 0B8h, 02Eh, 000h
        call far ptr Op1_4106
        db 0B8h, 0CDh, 009h
        mov bx, offset Op53_09e2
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
        dw offset Op53_0a96
        db 006h, 000h, 005h, 000h, 004h, 000h
        dw offset Op53_0aae
        db 0B8h, 000h, 000h, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 02Eh, 000h
        call far ptr Op1_4106
        db 0B8h, 09Fh, 00Ah
        mov bx, offset Op53_0abc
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
        dw offset Op53_0b55
        db 006h, 000h, 005h, 000h, 004h, 000h
        dw offset Op53_0b6d
        db 0B8h, 000h, 000h, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 02Eh, 000h
        call far ptr Op1_4106
        db 0B8h, 05Eh, 00Bh
        mov bx, offset Op53_0b7b
        call far ptr Op55_0000
        db 0C7h, 046h, 0DCh, 006h, 000h, 0FFh, 076h, 010h, 0FFh, 076h, 00Eh, 016h, 08Dh, 046h, 0EEh, 050h
        call far ptr Op34_0e42
        db 083h, 0C4h, 008h, 052h, 050h, 0FFh, 076h, 00Ch, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 076h
        db 006h, 00Eh, 0E8h, 028h, 0FEh, 083h, 0C4h, 00Ch, 08Bh, 056h, 008h, 08Bh, 046h, 006h, 0C7h, 046h
        db 0DCh, 00Eh, 000h, 052h, 050h, 06Ah, 002h, 016h, 08Dh, 046h, 0EEh, 050h
        call far ptr Op34_0f3c
        db 083h, 0C4h, 006h, 0C7h, 046h, 0DCh, 006h, 000h, 083h, 046h, 0EAh, 004h, 083h, 056h, 0ECh, 000h
        db 08Bh, 046h, 0D0h, 036h, 0A3h, 014h, 000h, 058h, 05Ah, 08Dh, 066h, 0FEh, 01Fh, 05Dh, 04Dh, 0CBh
        db 0B8h, 000h, 000h, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah
        dd far ptr Op1_4106
        db 066h, 083h, 07Eh, 006h, 000h, 075h, 014h, 06Ah, 057h, 09Ah
        dd far ptr Op1_402a
        db 083h, 0C4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00Bh, 0C2h, 074h, 062h, 09Ah, 0FFh, 0FFh
        db 000h, 000h, 066h, 098h, 066h, 050h, 06Ah, 009h, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 09Ah
        dd far ptr Op21_1884
        db 083h, 0C4h, 00Ah, 0C4h, 05Eh, 006h
        mov word ptr es:[bx+02h], seg Op53_1676
        db 026h, 0C7h, 007h, 07Eh, 016h, 0C4h, 05Eh, 006h
        mov word ptr es:[bx+1Ah], seg Op53_1676
        db 026h, 0C7h, 047h, 018h, 0DAh, 016h, 0FFh, 076h, 00Ch, 0FFh, 076h, 00Ah, 08Bh, 046h, 006h, 005h
        db 044h, 000h, 0FFh, 076h, 008h, 050h
        call far ptr Op34_0fa8
        db 083h, 0C4h, 008h, 0C4h, 05Eh, 006h, 08Ah, 046h, 010h, 026h, 088h, 047h, 056h, 0C4h, 05Eh, 006h
        db 08Bh, 046h, 00Eh, 026h, 089h, 047h, 054h, 066h, 036h, 0FFh, 006h, 010h, 000h, 08Bh, 056h, 008h
        db 08Bh, 046h, 006h
    }
}
