; O52_126E.ASM - MAIN16.DLL ord-52 cell [0x126e,0x14b6) (584 B of 6693; seg 52 gid 0x1198, run [0x126e,0x12aa) + fn [0x12aa,0x132d) + run [0x132d,0x1369) + fns [0x1369,0x13ec)/[0x13ec,0x145d)/[0x145d,0x14b6)).
; Segment md5 98cdf2aee0256818e57b678eceea9484. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 32: st2 x6, st2+add x2, st3 x18, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG52C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG52C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x126e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op52_13ec$qnv@0x13ec, @Op52_145d$qnv@0x145d


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG52C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG52C

        PUBLIC  @Op52_13ec$qnv, @Op52_145d$qnv, _O52_13ec

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x126e | st3@ (4,0x294a) park @0x1278; st3@ (4,0x2908) park @0x126e
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x127c | st3@ (4,0x294a) park @0x1286
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x128a
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x1298 | st5@ (52,0x126e) park @0x12a0
        DB 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x12a6 | st2@ (57,0x3820) park @0x12ab; st5@ (52,0x1286) park @0x12a8
        DB 0b8h, 02eh, 000h                                                                  ; 0x12b4 | st5@ (52,0x1294) park @0x12c0; st2@ (52,0x1190) park @0x12bd
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x12b7 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x12bc | st5@ (52,0x1294) park @0x12c0; st2@ (52,0x1190) park @0x12bd
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x12c2 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x12c7
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x12d5
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x12dd st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x12e2
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x12f0
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x12fe
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1308 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x130d
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x131b
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x1329 | st3@ (4,0x2908) park @0x132d
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1337 | st3@ (4,0x294a) park @0x1337
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1345 | st3@ (4,0x294a) park @0x1345
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x1353 | st5@ (52,0x132d) park @0x135f
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x1361 | st5@ (52,0x1345) park @0x1367; st2@ (57,0x3820) park @0x136a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x136f | st2@ (52,0x1190) park @0x137c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1376 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x137b | st5@ (52,0x1353) park @0x137f; st2@ (52,0x1190) park @0x137c
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1381 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x1386
        DB 0eeh, 050h                                                                        ; 0x1394
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1396 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x139b
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x13a9
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x13b7
        DB 0eeh, 050h                                                                        ; 0x13c5
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x13c7 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x13cc
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x13da
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x13e8
@Op52_13ec$qnv:
_O52_13ec:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x13ec | st2@ (57,0x3820) park @0x13ed
        DB 033h, 0c0h                                                                        ; 0x13f6
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x13f8 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 019h                              ; 0x13fd
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x1406 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 035h, 066h; 0x140b
        DB 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h; 0x1419
        DB 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 028h, 0eeh, 083h; 0x1427
        DB 0c4h, 014h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h; 0x1435 | st2@ (52,0x1a15) park @0x143e
        DB 01dh, 01ah, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 014h, 001h, 066h, 036h, 0ffh, 006h; 0x1443
        DB 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh           ; 0x1451
@Op52_145d$qnv:
        DB 0b8h, 0ffh                                                                       ; 0x145d | st2@ (57,0x3820) park @0x145e
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                        ; 0x145f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1469 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x146e
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x147c | st2@ (52,0x1a15) park @0x1486
        DB 007h, 01dh, 01ah, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h; 0x148a
        DB 08bh, 0eeh, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x1498
        DB 0ffh, 076h, 006h                                                                  ; 0x14a6
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x14a9 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x14ae

SEG52C  ENDS
        END
