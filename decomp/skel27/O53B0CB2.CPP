/*
 * O53B0CB2.CPP - the ord-53 BCC band-corridor TU for cell band
 * O53_0CB2 = seg-53 [0x0cb2,0x10a5), 1011 B (band 2; readout
 * 006-band2-0cb2, org 20261029-1700).  Replaces the TASM cell
 * O53_0CB2.OBJ same-slot in S27CUT-A.RSP.
 *
 * ONE mega-fn: the C -WD prologue IS fn1's (its B8 DGROUP row @0x001
 * auto); the C -WD epilogue IS fn3's (1f 5d 4d cb, auto).  The asm
 * block carries the band bytes db-verbatim; BASM mnemonics only where
 * BCC's fixup renders are probe-proven iso-exact (batteries v5/v6 +
 * TASM, /tmp/rig-m16, readout 006):
 *   call far ptr X         9A + loc3 fd56 add=0   (21 rows)
 *   dd far ptr X           loc3 fd56 add=0        (8 DD rows)
 *   mov w es:[bx+n],seg X  loc2 fd56 add=1        (the 2 a1 rows)
 *   mov bx, offset X       BB + loc5 fd56 add=0   (2 rows)
 *   dw offset X            loc5 fd56 add=0        (5 rows)
 * SYNTH rows (ext53fix.py --clonefix/--ext5fixup/--a0fixup/--pubdef):
 *   fn2/fn3 prologue DGROUP clones (sites 0x0a1/0x207; fn1's = auto),
 *   the 2 a0->53 rows (sites 0x0b3/0x21a - no BCC/BASM/TASM form emits
 *   add=0 WITH the target offset: probe falsifier), 7 synth PUBDEFs
 *   backing the st5 targets (BCC cannot public mid-band data labels),
 *   fn2/fn3 entry PUBDEFs (0x0a0/0x206; band-13C0 POINTER consumers).
 * si/di handling is db-only (no C register vars, no BASM si ops): the
 * compiler hoists nothing -> no --rot; no jump tables -> no --adj.
 */
void far Op1_3f8a(void);
void far Op1_402a(void);
void far Op1_4106(void);
void far Op21_18fa(void);
void far Op21_1962(void);
void far Op34_0e42(void);
void far Op34_0f3c(void);
void far Op34_0fa8(void);
void far Op34_10a6(void);
void far Op34_11fd(void);
void far Op34_1486(void);
void far Op4_2908(void);
void far Op4_294a(void);
void far Op53_09b8(void);
void far Op53_0d2e(void);
void far Op53_0d3c(void);
void far Op53_0e3c(void);
void far Op53_0e68(void);
void far Op53_0e76(void);
void far Op53_0e84(void);
void far Op53_0e92(void);
void far Op53_1676(void);
void far Op55_0000(void);
void far Op8_1a52(void);

void far Op53_0cb2(void)
{
    asm {
        db 033h, 0C0h
        call far ptr Op1_4106
        db 056h, 08Bh, 076h, 00Ah, 066h, 036h, 0FFh, 00Eh, 010h, 000h, 066h, 083h, 07Eh, 006h, 000h, 074h
        db 055h, 0C4h, 05Eh, 006h
        mov word ptr es:[bx+2], seg Op53_1676
        db 026h, 0C7h, 007h, 07Eh, 016h, 0C4h, 05Eh, 006h
        mov word ptr es:[bx+1Ah], seg Op53_1676
        db 026h, 0C7h, 047h, 018h, 0DAh, 016h, 06Ah, 002h, 08Bh, 046h, 006h, 005h, 044h, 000h, 0FFh, 076h
        db 008h, 050h
        call far ptr Op34_0f3c
        db 083h, 0C4h, 006h, 06Ah, 000h, 0FFh, 076h, 008h, 0FFh, 076h, 006h
        call far ptr Op21_18fa
        db 083h, 0C4h, 006h, 0F7h, 0C6h, 001h, 000h, 074h, 00Eh, 0FFh, 076h, 008h, 0FFh, 076h, 006h
        call far ptr Op1_3f8a
        db 083h, 0C4h, 004h, 05Eh, 01Fh, 05Dh, 04Dh, 0CBh
        dd far ptr Op8_1a52
        db 087h, 020h, 0FAh, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0DCh, 0FFh
        db 000h, 000h, 005h, 000h, 000h, 000h, 0FFh, 0FFh, 006h, 000h, 005h, 000h, 000h, 000h
        dw offset Op53_0d2e
        db 0B8h, 000h, 000h, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 02Ah, 000h
        call far ptr Op1_4106
        db 0B8h, 06Dh, 00Ah
        mov bx, offset Op53_0d3c
        call far ptr Op55_0000
        db 066h, 083h, 07Eh, 00Ah, 000h, 075h, 05Bh, 06Ah, 057h
        call far ptr Op1_402a
        db 083h, 0C4h, 002h, 089h, 056h, 0FCh, 089h, 046h, 0FAh, 00Bh, 0C2h, 074h, 039h, 0C7h, 046h, 0E8h
        db 00Eh, 000h, 0C4h, 05Eh, 006h, 026h, 08Ah, 047h, 056h, 050h, 0C4h, 05Eh, 006h, 026h, 0FFh, 077h
        db 054h, 08Bh, 046h, 006h, 005h, 044h, 000h, 0FFh, 076h, 008h, 050h, 0FFh, 076h, 0FCh, 0FFh, 076h
        db 0FAh, 00Eh, 0E8h, 062h, 0FEh, 083h, 0C4h, 00Ch, 066h, 036h, 083h, 02Eh, 010h, 000h, 011h, 0C7h
        db 046h, 0E8h, 006h, 000h, 0EBh, 000h, 08Bh, 056h, 0FCh, 08Bh, 046h, 0FAh, 089h, 056h, 0DAh, 089h
        db 046h, 0D8h, 0EBh, 008h, 066h, 08Bh, 046h, 00Ah, 066h, 089h, 046h, 0D8h, 0FFh, 076h, 0DAh, 0FFh
        db 076h, 0D8h, 0FFh, 076h, 008h, 0FFh, 076h, 006h
        call far ptr Op21_1962
        db 083h, 0C4h, 008h, 08Bh, 046h, 008h, 08Bh, 056h, 006h, 083h, 0C2h, 044h, 089h, 046h, 0D6h, 089h
        db 056h, 0D4h, 0C4h, 05Eh, 0D4h, 026h, 0FFh, 077h, 00Ah, 026h, 0FFh, 077h, 008h, 08Bh, 046h, 0D8h
        db 005h, 044h, 000h, 0FFh, 076h, 0DAh, 050h
        call far ptr Op34_10a6
        db 083h, 0C4h, 008h, 0C4h, 05Eh, 006h, 026h, 08Ah, 047h, 056h, 0C4h, 05Eh, 0D8h, 026h, 088h, 047h
        db 056h, 08Bh, 056h, 0DAh, 08Bh, 046h, 0D8h, 08Bh, 05Eh, 0DCh, 036h, 089h, 01Eh, 014h, 000h, 08Dh
        db 066h, 0FEh, 01Fh, 05Dh, 04Dh, 0CBh
        dd far ptr Op4_2908
        db 004h, 000h, 0EEh, 0FFh, 000h, 000h
        dd far ptr Op4_2908
        db 004h, 000h, 0DEh, 0FFh, 000h, 000h
        dd far ptr Op4_2908
        db 004h, 000h, 0CEh, 0FFh, 000h, 000h
        dd far ptr Op4_2908
        db 004h, 000h, 0BEh, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h
        dd far ptr Op4_2908
        db 004h, 000h, 0AEh, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h
        dd far ptr Op4_294a
        db 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h
        dd far ptr Op4_294a
        db 0B4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 090h, 0FFh
        db 000h, 000h, 005h, 000h, 000h, 000h
        dw offset Op53_0e3c
        db 006h, 000h, 005h, 000h, 004h, 000h
        dw offset Op53_0e68
        db 006h, 000h, 005h, 000h, 010h, 000h
        dw offset Op53_0e76
        db 016h, 000h, 005h, 000h, 010h, 000h
        dw offset Op53_0e84
        db 0B8h, 000h, 000h, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 076h, 000h
        call far ptr Op1_4106
        db 056h, 0B8h, 0D4h, 00Bh
        mov bx, offset Op53_0e92
        call far ptr Op55_0000
        db 08Ch, 05Eh, 08Eh, 0C7h, 046h, 08Ch, 0CDh, 03Ch, 0C7h, 046h, 09Ch, 006h, 000h, 066h, 06Ah, 000h
        db 016h, 08Dh, 046h, 0EEh, 050h
        call far ptr Op34_0e42
        db 083h, 0C4h, 008h, 033h, 0F6h, 0E9h, 0C7h, 000h, 066h, 00Fh, 0BFh, 0C6h, 066h, 050h, 08Bh, 046h
        db 00Ah, 005h, 044h, 000h, 0FFh, 076h, 00Ch, 050h, 0C4h, 05Eh, 00Ah, 026h, 0C4h, 05Fh, 044h, 026h
        db 0FFh, 05Fh, 004h, 083h, 0C4h, 008h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 08Ah, 007h, 098h, 03Dh, 00Dh
        db 000h, 074h, 02Bh, 066h, 00Fh, 0BFh, 0C6h, 066h, 050h, 08Bh, 046h, 00Ah, 005h, 044h, 000h, 0FFh
        db 076h, 00Ch, 050h, 0C4h, 05Eh, 00Ah, 026h, 0C4h, 05Fh, 044h, 026h, 0FFh, 05Fh, 004h, 083h, 0C4h
        db 008h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 08Ah, 007h, 098h, 03Dh, 00Ah, 000h, 075h, 03Dh, 0C7h, 046h
        db 09Ch, 00Eh, 000h, 01Eh, 068h, 0D5h, 03Ch, 016h, 08Dh, 046h, 0AEh, 050h
        call far ptr Op34_0e42
        db 083h, 0C4h, 008h, 089h, 056h, 08Ah, 089h, 046h, 088h, 0FFh, 076h, 08Ah, 0FFh, 076h, 088h, 016h
        db 08Dh, 046h, 0EEh, 050h
        call far ptr Op34_1486
        db 083h, 0C4h, 008h, 06Ah, 002h, 016h, 08Dh, 046h, 0AEh, 050h
        call far ptr Op34_0f3c
        db 0EBh, 030h, 066h, 00Fh, 0BFh, 0C6h, 066h, 050h, 08Bh, 046h, 00Ah, 005h, 044h, 000h, 0FFh, 076h
        db 00Ch, 050h, 0C4h, 05Eh, 00Ah, 026h, 0C4h, 05Fh, 044h, 026h, 0FFh, 05Fh, 004h, 083h, 0C4h, 008h
        db 08Bh, 0D8h, 08Eh, 0C2h, 026h, 08Ah, 007h, 050h, 016h, 08Dh, 046h, 0EEh, 050h
        call far ptr Op34_11fd
        db 083h, 0C4h, 006h, 046h, 083h, 0FEh, 028h, 07Dh, 010h, 066h, 00Fh, 0BFh, 0C6h, 0C4h, 05Eh, 00Ah
        db 066h, 026h, 03Bh, 047h, 048h, 00Fh, 082h, 024h, 0FFh, 0C7h, 046h, 09Ch, 006h, 000h, 08Bh, 046h
        db 00Ah, 005h, 02Ch, 000h, 0FFh, 076h, 00Ch, 050h, 016h, 016h, 08Dh, 046h, 0EEh, 050h, 016h, 0FFh
        db 076h, 08Eh, 0FFh, 076h, 08Ch, 08Bh, 046h, 00Ah, 005h, 01Ch, 000h, 0FFh, 076h, 00Ch, 050h, 016h
        db 08Dh, 046h, 0DEh, 050h, 00Eh, 0E8h, 08Eh, 0FBh, 083h, 0C4h, 00Ch, 08Dh, 046h, 0DEh, 050h, 016h
        db 08Dh, 046h, 0CEh, 050h, 00Eh, 0E8h, 0EDh, 0F9h, 083h, 0C4h, 00Ch, 08Dh, 046h, 0CEh, 050h, 016h
        db 08Dh, 046h, 0BEh, 050h, 00Eh, 0E8h, 0DDh, 0F9h, 083h, 0C4h, 00Ch, 06Ah, 002h, 016h, 08Dh, 046h
        db 0CEh, 050h
        call far ptr Op34_0f3c
        db 083h, 0C4h, 006h, 06Ah, 002h, 016h, 08Dh, 046h, 0DEh, 050h
        call far ptr Op34_0f3c
        db 083h, 0C4h, 006h, 0C7h, 046h, 09Ch, 016h, 000h, 016h, 08Dh, 046h, 0BEh, 050h, 0FFh, 076h, 008h
        db 0FFh, 076h, 006h
        call far ptr Op34_0fa8
        db 083h, 0C4h, 008h, 08Bh, 056h, 008h, 08Bh, 046h, 006h, 0C7h, 046h, 09Ch, 01Eh, 000h, 052h, 050h
        db 06Ah, 002h, 016h, 08Dh, 046h, 0BEh, 050h
        call far ptr Op34_0f3c
        db 083h, 0C4h, 006h, 06Ah, 002h, 016h, 08Dh, 046h, 0EEh, 050h
        call far ptr Op34_0f3c
        db 083h, 0C4h, 006h, 0C7h, 046h, 09Ch, 016h, 000h, 083h, 046h, 0AAh, 004h, 083h, 056h, 0ACh, 000h
        db 08Bh, 046h, 090h, 036h, 0A3h, 014h, 000h, 058h, 05Ah, 05Eh, 08Dh, 066h, 0FEh
    }
}
