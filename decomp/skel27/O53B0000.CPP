/*
 * O53B0000.CPP - the ord-53 BCC band-corridor TU for cell band
 * O53_0000 = seg-53 [0x0000,0x025c), 604 B (band 3; readout
 * 009-band3-0000, org 20261029-1700).  Replaces the TASM cell
 * O53_0000.OBJ same-slot in S27CUT-A.RSP.
 *
 * Band-2 mega-fn shape (readout 006): ONE static C fn whose -WD
 * prologue IS fn1's (the B8 DGROUP row @0x049 after the --rot; the
 * vendor fn entries sit at 0x048/0x11a/0x1d9) and whose -WD epilogue
 * IS block 3's tail (1f 5d 4d cb @0x258, auto).  fn2/fn3 prologues are
 * db-verbatim inside the block (b8 ff ff 45 55 8b ec 1e 8e d8 at
 * 0x11a/0x1d9); their DGROUP rows land via --clonefix from the auto
 * row (fd14 5-byte law, readout 006 SS3).  The lead data zone
 * [0x0000,0x0048) precedes fn1: the TU emits prologue-first, and
 * ext53fix --rot 0x0:0x52:0xa rotates the 10-B prologue over the 72-B
 * zone (boundary-inclusive site re-site; additive N-ary --rot).
 *
 * Fixup mechanisms (probe-proven iso-exact forms, readouts 003/006):
 *   call far ptr X    9A + loc3 fd56 add=0   (14 rows)
 *   dd far ptr X      loc3 fd56 add=0        (9 DD rows)
 *   mov bx, offset X  BB + loc5 fd56 add=0   (3 st5 rows)
 *   dw offset X       loc5 fd56 add=0        (7 st5 rows)
 * SYNTH rows (ext53fix): 3 a0->53:0000 inverse-datum rows (sites
 * 0x05b/0x12d/0x1ec; --rawfixup S:2:0x54:1:none, datum = S+2), the 2
 * cloned DGROUP rows (0x11b/0x1da), 10 synth PUBDEFs backing the st5
 * targets + the PTR32 fold-target set (@Op53_0000..01c3$qnv; merge
 * base = 0x0000 so pubdef off = iso target verbatim - boot-verified
 * law, readout 007 band-2 + boot #26).
 * si/di handling db-only; no jump tables: no --adj; no --pub (the fn
 * entries 0x048/0x11a/0x1d9 have zero consumers - live-table scan).
 */
void far Op1_4106(void);
void far Op34_0e42(void);
void far Op34_0f3c(void);
void far Op34_0fa8(void);
void far Op34_1486(void);
void far Op4_2908(void);
void far Op4_294a(void);
void far Op53_0000(void);
void far Op53_000e(void);
void far Op53_001c(void);
void far Op53_002a(void);
void far Op53_00de(void);
void far Op53_00f6(void);
void far Op53_0104(void);
void far Op53_019d(void);
void far Op53_01b5(void);
void far Op53_01c3(void);
void far Op55_0000(void);

static void far Op53B0000_tu(void)
{
    asm {
        // ---- lead data zone [0x0000,0x0048): rotates under the ----
        // ---- auto prologue via ext53fix --rot 0x0:0x52:0xa    ----
        dd far ptr Op4_2908
        db 004h, 000h, 0EEh, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h
        dd far ptr Op4_294a
        db 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h
        dd far ptr Op4_294a
        db 0B4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0D0h, 0FFh
        db 000h, 000h, 005h, 000h, 000h, 000h
        dw offset Op53_0000
        db 006h, 000h, 005h, 000h, 004h, 000h
        dw offset Op53_000e
        db 00Eh, 000h, 005h, 000h, 004h, 000h
        dw offset Op53_001c
        // ---- fn1 body [0x0052,0x00dd) (prologue = auto) -------
        db 0B8h, 02Eh, 000h
        call far ptr Op1_4106
        db 0B8h, 05Dh, 000h
        mov bx, offset Op53_002a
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
        dw offset Op53_00de
        db 006h, 000h, 005h, 000h, 004h, 000h
        dw offset Op53_00f6
        db 0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 02Eh, 000h
        call far ptr Op1_4106
        db 0B8h, 02Fh, 001h
        mov bx, offset Op53_0104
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
        dw offset Op53_019d
        db 006h, 000h, 005h, 000h, 004h, 000h
        dw offset Op53_01b5
        db 0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 02Eh, 000h
        call far ptr Op1_4106
        db 0B8h, 0EEh, 001h
        mov bx, offset Op53_01c3
        call far ptr Op55_0000
        db 0C7h, 046h, 0DCh, 006h, 000h, 0FFh, 076h, 010h, 0FFh, 076h, 00Eh, 016h, 08Dh, 046h, 0EEh, 050h
        call far ptr Op34_0e42
        db 083h, 0C4h, 008h, 052h, 050h, 0FFh, 076h, 00Ch, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 076h
        db 006h, 00Eh, 0E8h, 028h, 0FEh, 083h, 0C4h, 00Ch, 08Bh, 056h, 008h, 08Bh, 046h, 006h, 0C7h, 046h
        db 0DCh, 00Eh, 000h, 052h, 050h, 06Ah, 002h, 016h, 08Dh, 046h, 0EEh, 050h
        call far ptr Op34_0f3c
        db 083h, 0C4h, 006h, 0C7h, 046h, 0DCh, 006h, 000h, 083h, 046h, 0EAh, 004h, 083h, 056h, 0ECh, 000h
        db 08Bh, 046h, 0D0h, 036h, 0A3h, 014h, 000h, 058h, 05Ah, 08Dh, 066h, 0FEh
    }
}
