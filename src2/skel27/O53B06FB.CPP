/*
 * O53B06FB.CPP - the ord-53 BCC band-corridor TU for cell band
 * O53_06FB = seg-53 [0x06fb,0x0a00), 773 B (band 5; readout
 * 012-band5-06fb, org 20261029-1700).  Replaces the TASM cell
 * O53_06FB.OBJ same-slot in S27CUT-A.RSP.
 *
 * ONE public C fn: the -WD prologue IS fn1's (auto DGROUP row @0x001)
 * and the -WD epilogue IS fn6's tail (1f 5d 4d cb @0x1d8).  The band
 * ENDS WITH DATA (zone [0x1dc,0x305) = 5 internal DDs + 14 external
 * DDs + 3 dw-offset rows): the TU emits prologue-first and ext53fix
 * --rot 0xa:0x305:0x129 rotates the 297-B data zone from [0x00a,0x133)
 * to the tail (boundary-inclusive site re-site; band-3 N-ary --rot
 * law).  fn2..fn6 prologues are db-verbatim (b8 ff ff 45 55 8b ec 1e
 * 8e d8 at 0x034/0x050/0x120/0x18d/0x1c4); their DGROUP rows land via
 * --clonefix 0x1:{0x35,0x51,0x121,0x18e,0x1c5} + the pass-2b3 datum
 * carry (readout 014 law: NE rec = grp_base + LEDATA word at site).
 *
 * Fixup mechanisms (probe-proven iso-exact forms):
 *   call far ptr X         9A + loc3 fd56 add=0   (16 rows)
 *   dd far ptr X           loc3 fd56 add=0        (19 rows)
 *   dw offset X            loc5 fd56 add=0        (3 rows; the M1-loc5
 *                          fold is label + datum - (site+2), BCC
 *                          auto-encodes datum = site+2 - renders
 *                          label-exact; the 0x303 row straddles the
 *                          LEDATA end, obj_gate clamps its span-4 mask)
 *   mov w es:[bx+2],seg X  loc2 fd56 add=1        (the 2 a1 rows,
 *                          targets 53:08d7 = Op53_08d7)
 * SYNTH rows (ext53fix): the 5 cloned DGROUP rows, the SCOPY@ row
 * (@0x0fa: not a C identifier - --extdef SCOPY@ + --rawfixup
 * 0xfa:3:0x56:<idx>:none; the old cell binds it ext 21), 12 synth
 * PUBDEFs backing the st5/dd/a1 targets + the cross-band consumers
 * (@Op53_081b..09e2$qnv at module_rel = iso_target - 0x6fb merge
 * base) + --pub rename of the TU fn entry (@Op53_06fb$qnv @0x0000).
 * si/di handling db-only; no jump tables: no --adj; no --prepend.
 */
void far Op1_3f8a(void);
void far Op1_402a(void);
void far Op1_4106(void);
void far Op34_0e42(void);
void far Op34_0f3c(void);
void far Op34_10a6(void);
void far Op35_226a(void);
void far Op44_2a92(void);
void far Op44_2c2b(void);
void far Op44_4212(void);
void far Op44_43ae(void);
void far Op4_2908(void);
void far Op4_294a(void);
void far Op52_025c(void);
void far Op52_0325(void);
void far Op53_02f0(void);
void far Op53_0349(void);
void far Op53_0572(void);
void far Op53_05cb(void);
void far Op53_06a2(void);
void far Op53_06fb(void);
void far Op53_081b(void);
void far Op53_0888(void);
void far Op53_08d7(void);
void far Op53_08f7(void);
void far Op53_0957(void);
void far Op53_09b8(void);
void far Op53_09c6(void);
void far Op53_09d4(void);

void far Op53_06fb(void)
{
    asm {
        // ---- data zone [0x1dc,0x305): emitted FIRST; ----
        // ---- --rot 0xa:0x305:0x129 moves it to the ----
        // ---- band tail (fn bodies follow)            ----
        dd far ptr Op44_43ae
        db 000h, 000h, 000h, 000h
        dd far ptr Op53_081b
        dd far ptr Op53_0888
        dd far ptr Op53_08f7
        db 000h, 000h, 000h, 000h
        dd far ptr Op53_06a2
        dd far ptr Op53_06fb
        db 01Bh, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 03Ch, 000h, 048h, 000h, 000h, 000h
        db 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h, 003h, 000h
        dd far ptr Op53_06a2
        db 005h, 000h, 04Ch, 000h, 054h, 06Fh, 06Bh, 065h, 06Eh, 050h, 061h, 075h, 073h, 065h, 049h, 06Eh
        db 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06Fh, 06Eh, 000h
        dd far ptr Op35_226a
        db 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h
        dd far ptr Op53_0957
        db 000h, 000h, 000h, 000h
        dd far ptr Op53_0572
        dd far ptr Op53_05cb
        db 01Bh, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 03Ch, 000h, 048h, 000h, 000h, 000h
        db 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h, 003h, 000h
        dd far ptr Op53_0572
        db 005h, 000h, 04Ch, 000h, 054h, 06Fh, 06Bh, 065h, 06Eh, 053h, 06Fh, 075h, 06Eh, 064h, 049h, 06Eh
        db 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06Fh, 06Eh, 000h
        dd far ptr Op35_226a
        db 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h
        dd far ptr Op44_4212
        db 000h, 000h, 000h, 000h
        dd far ptr Op53_02f0
        dd far ptr Op53_0349
        db 000h
        dd far ptr Op4_2908
        db 004h, 000h, 0EEh, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h
        dd far ptr Op4_294a
        db 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h
        dd far ptr Op4_294a
        db 0B4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0D0h, 0FFh
        db 000h, 000h, 005h, 000h, 000h, 000h
        dw offset Op53_09b8
        db 006h, 000h, 005h, 000h, 004h, 000h
        dw offset Op53_09c6
        db 00Eh, 000h, 005h, 000h, 004h, 000h
        dw offset Op53_09d4
        // ---- fns 1..6 [0x00a,0x1d8): fn1 prologue = ----
        // ---- auto; fn6 tail = the C epilogue @0x1d8 ----
        db 033h, 0C0h
        call far ptr Op1_4106
        db 0C4h, 05Eh, 006h, 066h, 026h, 0FFh, 077h, 010h, 0C4h, 05Eh, 006h, 026h, 0FFh, 077h, 019h, 0FFh
        db 036h, 052h, 04Fh, 0FFh, 036h, 050h, 04Fh
        call far ptr Op44_2c2b
        db 083h, 0C4h, 00Ah, 01Fh, 05Dh, 04Dh, 0CBh
        db 0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h
        db 033h, 0C0h
        call far ptr Op1_4106
        db 0C4h, 05Eh, 006h, 026h, 08Bh, 047h, 010h, 01Fh, 05Dh, 04Dh, 0CBh
        db 0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h
        db 0B8h, 004h, 000h
        call far ptr Op1_4106
        db 066h, 083h, 07Eh, 006h, 000h, 075h, 016h, 06Ah, 04Bh
        call far ptr Op1_402a
        db 083h, 0C4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00Bh, 0C2h, 00Fh, 084h, 08Eh, 000h, 066h
        db 0FFh, 076h, 012h, 066h, 0FFh, 076h, 00Eh, 0FFh, 076h, 00Ch, 0FFh, 076h, 00Ah, 066h, 06Ah, 000h
        db 0FFh, 076h, 008h, 0FFh, 076h, 006h
        call far ptr Op52_025c
        db 083h, 0C4h, 014h, 0C4h, 05Eh, 006h
        mov word ptr es:[bx+2], seg Op53_08d7
        db 026h, 0C7h, 007h, 0DFh, 008h, 066h, 06Ah, 000h, 08Bh, 046h, 006h, 005h, 019h, 000h, 0FFh, 076h
        db 008h, 050h
        call far ptr Op34_0e42
        db 083h, 0C4h, 008h, 066h, 08Bh, 046h, 016h, 066h, 089h, 046h, 0FAh, 0C4h, 05Eh, 0FAh, 026h, 0FFh
        db 077h, 00Ah, 026h, 0FFh, 077h, 008h, 08Bh, 046h, 006h, 005h, 019h, 000h, 0FFh, 076h, 008h, 050h
        call far ptr Op34_10a6
        db 083h, 0C4h, 008h, 08Bh, 046h, 006h, 005h, 029h, 000h, 0FFh, 076h, 008h, 050h, 0FFh, 076h, 01Ch
        db 0FFh, 076h, 01Ah, 0B9h, 022h, 000h
        db 09Ah, 0FFh, 0FFh, 000h, 000h
        db 090h, 00Eh, 0E8h, 0C1h, 000h, 066h, 098h, 0C4h, 05Eh, 006h, 066h, 026h, 089h, 047h, 010h, 066h
        db 036h, 0FFh, 006h, 010h, 000h, 08Bh, 056h, 008h, 08Bh, 046h, 006h, 08Dh, 066h, 0FEh, 01Fh, 05Dh
        db 04Dh, 0CBh
        db 0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h
        db 033h, 0C0h
        call far ptr Op1_4106
        db 056h, 08Bh, 076h, 00Ah, 066h, 036h, 0FFh, 00Eh, 010h, 000h, 066h, 083h, 07Eh, 006h, 000h, 074h
        db 046h, 0C4h, 05Eh, 006h
        mov word ptr es:[bx+2], seg Op53_08d7
        db 026h, 0C7h, 007h, 0DFh, 008h, 06Ah, 002h, 08Bh, 046h, 006h, 005h, 019h, 000h, 0FFh, 076h, 008h
        db 050h
        call far ptr Op34_0f3c
        db 083h, 0C4h, 006h, 06Ah, 000h, 0FFh, 076h, 008h, 0FFh, 076h, 006h
        call far ptr Op52_0325
        db 083h, 0C4h, 006h, 0F7h, 0C6h, 001h, 000h, 074h, 00Eh, 0FFh, 076h, 008h, 0FFh, 076h, 006h
        call far ptr Op1_3f8a
        db 083h, 0C4h, 004h, 05Eh, 01Fh, 05Dh, 04Dh, 0CBh
        db 0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h
        db 033h, 0C0h
        call far ptr Op1_4106
        db 0C4h, 05Eh, 006h, 066h, 026h, 0FFh, 077h, 010h, 08Bh, 046h, 006h, 005h, 019h, 000h, 0FFh, 076h
        db 008h, 050h, 0FFh, 036h, 052h, 04Fh, 0FFh, 036h, 050h, 04Fh
        call far ptr Op44_2a92
        db 083h, 0C4h, 00Ch, 01Fh, 05Dh, 04Dh, 0CBh
        db 0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h
        db 033h, 0C0h
        call far ptr Op1_4106
        db 0B8h, 003h, 000h
    }
}
