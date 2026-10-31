/*
 * O53B19B9.CPP - the ord-53 BCC band-corridor TU for cell band
 * O53_19B9 = seg-53 [0x19b9,0x1cd7), 798 B (band 10, the LAST ord-53
 * module; readout 022-band10-19b9, org 20261029-1700).  Replaces the
 * TASM cell O53_19B9.ASM same-slot in S27CUT-A.RSP:122 (O53 block
 * position 2; pos 1 = band 9's O53B732F).
 *
 * MEGA-FN shape (band-2/4 law) with ONE band-10 wrinkle: the band TRAILS
 * with a 38-B data run ([0x1cb1,0x1cd7): 5 jump-table words, no fixups +
 * 6 DD FAR PTR rows) AFTER fn4's retf - BCC's -WD epilogue would land
 * before it.  The TU emits [prologue][asm1][asm2=tail run][C epilogue]
 * and ext53fix --rot 0x2f4:0x31e:0x26 rotates the 4-B epilogue to the
 * window front: post-rot LEDATA == iso band VERBATIM except the
 * fold-word sites.  Generator pins the split: /tmp/band10/gen_cpp.py.
 *
 * ONE static C mega-fn (the cell publishes 9 corridor publics - fn1's
 * entry 0x19b9, data labels 0x1a12/0x1a20/0x1a2e/0x1b51/0x1b66/0x1b7e/
 * 0x1b8c and the a1 target 0x1cbb - ALL via --pubdef synth; none is the
 * mega itself, hence static):
 *  - the C -WD prologue IS fn1's head (B8 DGROUP row @rel 0x1; iso fold
 *    57:3cfc = 0x38cc grp base + 0x430 datum - the late-module datum
 *    law, band-9/10 census; --datum overrides the auto 0000);
 *  - the C -WD epilogue IS fn4's tail (1F 5D 4D CB; auto);
 *  - asm1 = fn1 body/tail + run + fns 2..4 complete (db-verbatim,
 *    INCLUDING the B8 FF FF heads of fns 2..4 - each is exactly
 *    B8 FF FF 45 55 8B EC 1E 8E D8, generator-asserted; the 3 clone
 *    DGROUP rows ride --clonefix 0x1:0x76/0x199/0x1d4);
 *  - asm2 = the tail run (jmp-table words db + 6 dd far ptr rows).
 * SYNTH rows (ext53fix.py, single invocation; ALL offsets FINAL
 * post-rot; merge base = module slot start 0x19b9):
 *   --segalign 1            (odd-start slot law: 0x19b9 is ODD - BCC
 *                            emits SEGDEF A=WORD; without the patch
 *                            TLINK pads +1 B and smears the chain)
 *   --rot 0x2f4:0x31e:0x26  (rotate the C epilogue over the tail run)
 *   --clonefix 0x1:0x76 --clonefix 0x1:0x199 --clonefix 0x1:0x1d4
 *   --rawfixup 0x89:2:0x54:1:none --rawfixup 0x1e7:2:0x54:1:none
 *                           (a0->53:16ea rows; inverse-datum law)
 *   --datum 0x1:0x430 --datum 0x76:0x430 --datum 0x199:0x430
 *   --datum 0x1d4:0x430     (DGROUP fold words; 57:3cfc)
 *   --datum 0x89:0x1775 --datum 0x1e7:0x18d3
 *                           (inverse datums = 0x16ea + site + 2)
 *   --pubdef @Op53_19b9$qnv:0x0  --pubdef @Op53_1a12$qnv:0x59
 *   --pubdef @Op53_1a20$qnv:0x67 --pubdef @Op53_1a2e$qnv:0x75
 *   --pubdef @Op53_1b51$qnv:0x198 --pubdef @Op53_1b66$qnv:0x1ad
 *   --pubdef @Op53_1b7e$qnv:0x1c5 --pubdef @Op53_1b8c$qnv:0x1d3
 *   --pubdef @Op53_1cbb$qnv:0x302
 *                           (iso_target - merge base 0x19b9)
 * BASM mnemonics ONLY on the probe-proven iso-exact fixup forms
 * (readouts 006/009/011; the a1 row is the disp8 es:[bx+2] spelling):
 *   dd far ptr X                   loc3 fd56 add=0  (32 st3 rows; the
 *                                   16 far-CALL 9A opcodes ride the db
 *                                   run - bytes+records identical)
 *   dw offset X / mov bx, offset X loc5 fd56 add=0  (4 st5 rows)
 *   mov word ptr es:[bx+2], seg X  loc2 fd56 add=1  (the a1 row)
 * The 2 a0->53:16ea rows db iso-verbatim ff ff; --datum sets their fold
 * words (0x1775/0x18d3).  No jump-table fixups (the 5 dispatch words at
 * 0x1cb1 are in-band targets, NO records) -> no --adj; si/db-only.
 * Compile-out LEDATA == iso band except exactly site 0x1 (auto 0000).
 * Pubdef offsets are iso_target - 0x19b9 (merge base = slot start).
 * Externs: 18 cross-module corridor names (STUBS2 union covers all) +
 * the 9 self publics (EXTDEF auto-renamed $qv->$qnv, satisfied by the
 * synth PUBDEFs in-OBJ).
 */

void far Op1_3f8a(void);
void far Op1_4106(void);
void far Op29_16ef(void);
void far Op34_0e42(void);
void far Op34_0f3c(void);
void far Op34_10a6(void);
void far Op34_1790(void);
void far Op42_3205(void);
void far Op42_3df9(void);
void far Op43_08ce(void);
void far Op4_2908(void);
void far Op53_19b9(void);
void far Op53_1a12(void);
void far Op53_1a20(void);
void far Op53_1a2e(void);
void far Op53_1b51(void);
void far Op53_1b66(void);
void far Op53_1b7e(void);
void far Op53_1b8c(void);
void far Op53_1cbb(void);
void far Op55_0000(void);
void far Op7_0303(void);
void far Op7_03ae(void);
void far Op7_04db(void);
void far Op7_0520(void);
void far Op7_0635(void);
void far Op7_06ab(void);

static void far Op53_19b9_tu(void)
{
    asm {
        db 033h, 0C0h, 09Ah
        dd far ptr Op1_4106
        db 056h, 08Bh, 076h, 00Ah, 066h, 036h, 0FFh, 00Eh, 010h, 000h, 066h, 083h, 07Eh, 006h, 000h, 074h
        db 032h, 0C4h, 05Eh, 006h
        mov word ptr es:[bx+2], seg Op53_1cbb
        db 026h, 0C7h, 007h, 0C3h, 01Ch, 06Ah, 000h, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 09Ah
        dd far ptr Op7_0303
        db 083h, 0C4h, 006h, 0F7h, 0C6h, 001h, 000h, 074h, 00Eh, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 09Ah
        dd far ptr Op1_3f8a
        db 083h, 0C4h, 004h, 05Eh, 01Fh, 05Dh, 04Dh, 0CBh
        dd far ptr Op4_2908
        db 004h, 000h, 0EEh, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0D0h, 0FFh
        db 000h, 000h, 005h, 000h, 000h, 000h
        dw offset Op53_1a12
        db 0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 03Ch, 000h, 09Ah
        dd far ptr Op1_4106
        db 056h, 0B8h, 0FFh, 0FFh
        mov bx, offset Op53_1a20
        db 09Ah
        dd far ptr Op55_0000
        db 0C7h, 046h, 0DCh, 006h, 000h, 066h, 06Ah, 000h, 016h, 08Dh, 046h, 0EEh, 050h, 09Ah
        dd far ptr Op34_0e42
        db 083h, 0C4h, 008h, 0C4h, 01Eh, 04Ch, 04Fh, 026h, 08Bh, 047h, 014h, 03Dh, 001h, 000h, 074h, 05Ah
        db 03Dh, 002h, 000h, 074h, 003h, 0E9h, 084h, 000h, 0FFh, 036h, 052h, 04Fh, 0FFh, 036h, 050h, 04Fh
        db 09Ah
        dd far ptr Op42_3df9
        db 083h, 0C4h, 004h, 089h, 056h, 0C8h, 089h, 046h, 0C6h, 066h, 083h, 07Eh, 0C6h, 000h, 074h, 030h
        db 08Bh, 046h, 0C8h, 08Bh, 056h, 0C6h, 083h, 0C2h, 044h, 089h, 046h, 0C4h, 089h, 056h, 0C2h, 0C4h
        db 05Eh, 0C2h, 026h, 0FFh, 077h, 00Ah, 026h, 0FFh, 077h, 008h, 016h, 08Dh, 046h, 0EEh, 050h, 09Ah
        dd far ptr Op34_10a6
        db 083h, 0C4h, 008h, 0C4h, 05Eh, 0C6h, 026h, 08Bh, 077h, 054h, 0EBh, 003h, 0BEh, 004h, 000h, 0EBh
        db 034h, 0A1h, 08Eh, 02Ch, 08Bh, 016h, 08Ch, 02Ch, 083h, 0C2h, 01Ch, 089h, 046h, 0CEh, 089h, 056h
        db 0CCh, 0C4h, 05Eh, 0CCh, 026h, 0FFh, 077h, 00Ah, 026h, 0FFh, 077h, 008h, 016h, 08Dh, 046h, 0EEh
        db 050h, 09Ah
        dd far ptr Op34_10a6
        db 083h, 0C4h, 008h, 0C4h, 01Eh, 08Ch, 02Ch, 026h, 08Bh, 077h, 02Ch, 0EBh, 002h, 0EBh, 000h, 08Bh
        db 0C6h, 099h, 02Bh, 0C2h, 0D1h, 0F8h, 089h, 046h, 0CAh, 016h, 08Dh, 046h, 0EEh, 050h, 06Ah, 003h
        db 0FFh, 076h, 008h, 0FFh, 076h, 006h, 09Ah
        dd far ptr Op7_04db
        db 083h, 0C4h, 00Ah, 0FFh, 076h, 0CAh, 06Ah, 004h, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 09Ah
        dd far ptr Op7_0520
        db 083h, 0C4h, 008h, 0B8h, 001h, 000h, 050h, 06Ah, 002h, 016h, 08Dh, 046h, 0EEh, 050h, 09Ah
        dd far ptr Op34_0f3c
        db 083h, 0C4h, 006h, 08Bh, 046h, 0D0h, 036h, 0A3h, 014h, 000h, 058h, 05Eh, 08Dh, 066h, 0FEh, 01Fh
        db 05Dh, 04Dh, 0CBh, 0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah
        dd far ptr Op1_4106
        db 01Fh, 05Dh, 04Dh, 0CBh
        dd far ptr Op4_2908
        db 004h, 000h, 0EEh, 0FFh, 000h, 000h
        dd far ptr Op4_2908
        db 004h, 000h, 0DEh, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0C0h, 0FFh
        db 000h, 000h, 005h, 000h, 000h, 000h
        dw offset Op53_1b66
        db 0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 03Eh, 000h, 09Ah
        dd far ptr Op1_4106
        db 056h, 0B8h, 0FFh, 0FFh
        mov bx, offset Op53_1b7e
        db 09Ah
        dd far ptr Op55_0000
        db 0BEh, 004h, 000h, 0C7h, 046h, 0CCh, 006h, 000h, 06Ah, 003h, 0FFh, 076h, 008h, 0FFh, 076h, 006h
        db 016h, 08Dh, 046h, 0EEh, 050h, 09Ah
        dd far ptr Op7_0635
        db 083h, 0C4h, 00Ah, 066h, 06Ah, 000h, 016h, 08Dh, 046h, 0DEh, 050h, 09Ah
        dd far ptr Op34_0e42
        db 083h, 0C4h, 008h, 016h, 08Dh, 046h, 0DEh, 050h, 06Ah, 00Ah, 016h, 08Dh, 046h, 0EEh, 050h, 09Ah
        dd far ptr Op34_1790
        db 083h, 0C4h, 00Ah, 066h, 083h, 07Eh, 0F2h, 000h, 075h, 005h, 0B8h, 001h, 000h, 0EBh, 002h, 033h
        db 0C0h, 00Ah, 0C0h, 00Fh, 085h, 085h, 000h, 06Ah, 001h, 06Ah, 004h, 0FFh, 076h, 008h, 0FFh, 076h
        db 006h, 09Ah
        dd far ptr Op7_06ab
        db 083h, 0C4h, 008h, 048h, 08Bh, 0D8h, 083h, 0FBh, 004h, 077h, 020h, 003h, 0DBh, 02Eh, 0FFh, 0A7h
        db 0B1h, 01Ch, 0BEh, 002h, 000h, 0EBh, 019h, 0BEh, 004h, 000h, 0EBh, 014h, 0BEh, 006h, 000h, 0EBh
        db 00Fh, 0BEh, 008h, 000h, 0EBh, 00Ah, 0BEh, 00Ah, 000h, 0EBh, 005h, 0BEh, 004h, 000h, 0EBh, 000h
        db 0C4h, 01Eh, 04Ch, 04Fh, 026h, 08Bh, 047h, 014h, 03Dh, 001h, 000h, 074h, 01Fh, 03Dh, 002h, 000h
        db 074h, 002h, 0EBh, 030h, 056h, 016h, 08Dh, 046h, 0EEh, 050h, 0FFh, 036h, 052h, 04Fh, 0FFh, 036h
        db 050h, 04Fh, 09Ah
        dd far ptr Op42_3205
        db 083h, 0C4h, 00Ah, 0EBh, 01Ah, 056h, 016h, 08Dh, 046h, 0EEh, 050h, 0FFh, 036h, 052h, 04Fh, 0FFh
        db 036h, 050h, 04Fh, 09Ah
        dd far ptr Op43_08ce
        db 083h, 0C4h, 00Ah, 0EBh, 002h, 0EBh, 000h, 06Ah, 002h, 016h, 08Dh, 046h, 0DEh, 050h, 09Ah
        dd far ptr Op34_0f3c
        db 083h, 0C4h, 006h, 06Ah, 002h, 016h, 08Dh, 046h, 0EEh, 050h, 09Ah
        dd far ptr Op34_0f3c
        db 083h, 0C4h, 006h, 08Bh, 046h, 0C0h, 036h, 0A3h, 014h, 000h, 05Eh, 08Dh, 066h, 0FEh
    }
    asm {
        db 020h, 01Ch, 025h, 01Ch, 02Ah, 01Ch, 02Fh, 01Ch, 034h, 01Ch
        dd far ptr Op29_16ef
        db 000h, 000h, 000h, 000h
        dd far ptr Op53_19b9
        dd far ptr Op53_1a2e
        dd far ptr Op53_1b51
        dd far ptr Op7_03ae
        dd far ptr Op53_1b8c
    }
}

