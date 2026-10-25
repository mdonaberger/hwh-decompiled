; O10_025C.ASM - MAIN16.DLL ord-10 cell [0x025c,0x0486) (554 B of 5666; seg 10 gid 0x1048, fns [0x025c,0x02ec)/[0x02ec,0x0354)/[0x0378,0x0440)/[0x0440,0x0460) + runs [0x0354,0x0378)/[0x0460,0x0486)).
; Segment md5 56a9c9d3bca5e6f91792603be698a177. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 26: st2 x5, st2+add x4, st3 x14, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG10C block in
; S27CUT-A/B.RSP directly after the wave-W1B block (after O54_0EA8.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG10C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2a, org run 20261023-2235, lane WaveW2a.
; MINTS 004-st3-mint (fn=4, data=0, record-demand asserted):
;   @Op10_025c$qnv@0x025c, @Op10_02ec$qnv@0x02ec, @Op10_0378$qnv@0x0378
;   @Op10_0440$qnv@0x0440


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op28_0f96$qnv:FAR
        EXTRN   @Op28_100c$qnv:FAR
        EXTRN   @Op28_1074$qnv:FAR

SEG10C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG10C

        PUBLIC  @Op10_025c$qnv, @Op10_02ec$qnv, @Op10_0378$qnv, @Op10_0440$qnv

@Op10_025c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x025c | st2@ (57,0x05ba) park @0x025d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0268 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 049h                              ; 0x026d
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0276 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 054h, 090h; 0x027b
        DB 00eh, 0e8h, 008h, 006h, 066h, 098h, 066h, 050h, 06ah, 007h, 0ffh, 076h, 008h, 0ffh; 0x0289
        DB 076h, 006h                                                                       ; 0x0297
        CALL   FAR PTR @Op28_0f96$qnv                                                       ; 0x0299 st3@ (28,0xf96) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x029e | st2@ (10,0x0a73) park @0x02a8
        DB 007h, 07bh, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h; 0x02ac | st2@ (10,0x0a73) park @0x02b6
        DB 047h, 018h, 0dbh, 00ah, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h; 0x02ba
        DB 047h, 044h, 08ah, 046h, 00eh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh; 0x02c8
        DB 0e8h, 044h, 006h, 083h, 0c4h, 006h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h; 0x02d6
        DB 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                                   ; 0x02e4
@Op10_02ec$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x02ec | st2@ (57,0x05ba) park @0x02ed
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x02f8 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x02fd
        DB 000h, 074h, 041h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x030b | st2@ (10,0x0a73) park @0x0315
        DB 007h, 07bh, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h; 0x0319 | st2@ (10,0x0a73) park @0x0323
        DB 047h, 018h, 0dbh, 00ah, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h           ; 0x0327
        CALL   FAR PTR @Op28_100c$qnv                                                       ; 0x0333 st3@ (28,0x100c) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x0338
        DB 006h                                                                             ; 0x0346
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0347 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h; 0x034c | st3@ (8,0x1a37) park @0x0354
        DB 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh; 0x035a
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h; 0x0368
        DB 0ffh, 0ffh                                                                       ; 0x0376
@Op10_0378$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h           ; 0x0378 | st2@ (57,0x05ba) park @0x0379; st5@ (10,0x0354) park @0x0376
        DB 000h                                                                              ; 0x0384 | st5@ (10,0x0362) park @0x038e; st2@ (10,0x0000) park @0x038b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0385 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x038a | st5@ (10,0x0362) park @0x038e; st2@ (10,0x0000) park @0x038b
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0390 st3@ (55,0x0) EMITTED
        DB 066h, 083h, 07eh, 00ah, 000h, 075h, 055h, 06ah, 049h                              ; 0x0395
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x039e st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 033h, 0c7h; 0x03a3
        DB 046h, 0e8h, 00eh, 000h, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 048h, 050h, 0c4h, 05eh; 0x03b1
        DB 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 0ffh, 076h, 0fch, 0ffh, 076h; 0x03bf
        DB 0fah, 00eh, 0e8h, 08ah, 0feh, 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h, 000h; 0x03cd
        DB 00dh, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah; 0x03db
        DB 089h, 056h, 0dah, 089h, 046h, 0d8h, 0ebh, 008h, 066h, 08bh, 046h, 00ah, 066h, 089h; 0x03e9
        DB 046h, 0d8h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x03f7
        CALL   FAR PTR @Op28_1074$qnv                                                       ; 0x0405 st3@ (28,0x1074) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 044h, 0c4h, 05eh, 0d8h; 0x040a
        DB 066h, 026h, 089h, 047h, 044h, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 048h, 0c4h, 05eh; 0x0418
        DB 0d8h, 026h, 088h, 047h, 048h, 08bh, 056h, 0dah, 08bh, 046h, 0d8h, 08bh, 05eh, 0dch; 0x0426
        DB 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh           ; 0x0434
@Op10_0440$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h                 ; 0x0440 | st2@ (57,0x05ba) park @0x0441
        DB 002h, 000h                                                                        ; 0x044b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x044d st3@ (1,0x4106) EMITTED
        DB 0c6h, 046h, 0fdh, 001h, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh; 0x0452
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x0460 | st3@ (4,0x2908) park @0x0460; st3@ (4,0x2908) park @0x046a
        DB 004h, 000h, 0deh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x046e
        DB 0c0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh                        ; 0x047c | st5@ (10,0x0460) park @0x0484

SEG10C  ENDS
        END
