; O54_019D.ASM - MAIN16.DLL ord-54 cell [0x019d,0x04e6) (841 B of 3953; seg 54 gid 0x11a8, run [0x019d,0x01d9) + fns 2-3 (fn3 = the 642-B [0x025c,0x04e6) member)).
; Segment md5 cbe3357550aa33e9e0d55de1fbb574c9. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 30: st2 x5, st2+add x1, st3 x19, st5 x5; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG54C block in
; S27CUT-A/B.RSP directly after the ord-48 block (after O48_1C38.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG54C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x019d ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w1b, org run 20261023-2124, lane WaveW1b.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op13_0000$qnv:FAR
        EXTRN   @Op34_025c$qnv:FAR

SEG54C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG54C

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x019d | st3@ (4,0x294a) park @0x01a7; st3@ (4,0x2908) park @0x019d
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x01ab | st3@ (4,0x294a) park @0x01b5
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x01b9
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x01c7 | st5@ (54,0x019d) park @0x01cf
        DB 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x01d5 | st2@ (57,0x3cfc) park @0x01da; st5@ (54,0x01b5) park @0x01d7
        DB 0b8h, 02eh, 000h                                                                  ; 0x01e3 | st5@ (54,0x01c3) park @0x01ef; st2@ (54,0x0000) park @0x01ec
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x01e6 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x01eb | st5@ (54,0x01c3) park @0x01ef; st2@ (54,0x0000) park @0x01ec
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x01f1 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x01f6
        DB 0eeh, 050h                                                                        ; 0x0204
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0206 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x020b
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x0219
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0227
        DB 0eeh, 050h                                                                        ; 0x0235
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0237 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x023c
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x024a
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0258 | st2@ (57,0x3cfc) park @0x025d
        DB 0b8h, 036h, 000h                                                                  ; 0x0266
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0269 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 08bh, 076h, 012h, 08bh, 07eh, 014h, 066h, 083h, 07eh, 006h, 000h, 075h; 0x026e
        DB 017h, 068h, 0afh, 000h                                                            ; 0x027c
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0280 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 01ah; 0x0285
        DB 003h, 057h, 056h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h; 0x0293
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x02a1 | st3@ (48,0x1c38) park @0x02a9
        DB 010h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0d7h; 0x02af | st2@ (54,0x0ccf) park @0x02b7
        DB 00ch, 057h, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h, 006h, 005h, 018h; 0x02bd
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 06ah; 0x02cb | st3@ (12,0x1c58) park @0x02d1
        DB 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h, 006h, 005h, 027h; 0x02d9
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 06ah; 0x02e7 | st3@ (12,0x1c58) park @0x02ed
        DB 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h, 006h, 005h, 036h; 0x02f5
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 06ah; 0x0303 | st3@ (12,0x1c58) park @0x0309
        DB 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h, 006h, 005h, 045h; 0x0311
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 06ah; 0x031f | st3@ (12,0x1c58) park @0x0325
        DB 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h, 006h, 005h, 054h; 0x032d
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 06ah; 0x033b | st3@ (12,0x1c58) park @0x0341
        DB 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h, 006h, 005h, 063h; 0x0349
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 06ah; 0x0357 | st3@ (12,0x1c58) park @0x035d
        DB 001h, 068h, 032h, 001h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 010h, 005h, 048h, 000h; 0x0365
        DB 050h, 06ah, 02ch, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00ch, 005h, 070h, 0ffh, 050h; 0x0373
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h, 006h, 005h, 072h, 000h, 0ffh, 076h; 0x0381
        DB 008h, 050h                                                                       ; 0x038f | st2@ (54,0x0000) park @0x039a
        CALL   FAR PTR @Op34_025c$qnv                                                       ; 0x0391 st3@ (34,0x25c) EMITTED
        DB 083h, 0c4h, 012h, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 068h, 0a8h, 003h, 068h, 0a7h; 0x0396 | st2@ (54,0x0000) park @0x039a; st5@ (54,0x0ba0) park @0x039d
        DB 003h, 068h, 0a7h, 003h, 068h, 01ch, 001h, 068h, 03dh, 002h, 08bh, 046h, 006h, 005h; 0x03a4
        DB 090h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 012h; 0x03b2 | st3@ (12,0x1834) park @0x03b9
        DB 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 068h, 0a5h, 003h, 068h, 0a4h, 003h, 068h, 0a3h; 0x03c0 | st5@ (54,0x0b11) park @0x03c4; st2@ (54,0x0000) park @0x03c1
        DB 003h, 068h, 0abh, 001h, 06ah, 073h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h; 0x03ce
        DB 006h, 005h, 09ah, 000h, 0ffh, 076h, 008h, 050h                                   ; 0x03dc
        CALL   FAR PTR @Op13_0000$qnv                                                       ; 0x03e4 st3@ (13,0x0) EMITTED
        DB 083h, 0c4h, 016h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 027h, 089h, 046h; 0x03e9
        DB 0fch, 089h, 056h, 0fah, 068h, 0beh, 003h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00ah; 0x03f7
        DB 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h; 0x0405
        DB 006h, 0c4h, 05eh, 0fah, 026h, 0c6h, 047h, 00eh, 000h, 08bh, 046h, 008h, 08bh, 056h; 0x0413
        DB 006h, 083h, 0c2h, 036h, 089h, 046h, 0f8h, 089h, 056h, 0f6h, 068h, 0bfh, 003h, 0c4h; 0x0421
        DB 05eh, 0f6h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh; 0x042f
        DB 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0f6h, 026h, 0c6h, 047h, 00eh; 0x043d
        DB 000h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 045h, 089h, 046h, 0f4h, 089h; 0x044b
        DB 056h, 0f2h, 068h, 0c0h, 003h, 0c4h, 05eh, 0f2h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh; 0x0459
        DB 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h; 0x0467
        DB 05eh, 0f2h, 026h, 0c6h, 047h, 00eh, 000h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h; 0x0475
        DB 0c2h, 054h, 089h, 046h, 0f0h, 089h, 056h, 0eeh, 068h, 0c1h, 003h, 0c4h, 05eh, 0eeh; 0x0483
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh; 0x0491
        DB 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0eeh, 026h, 0c6h, 047h, 00eh, 000h, 08bh; 0x049f
        DB 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 063h, 089h, 046h, 0ech, 089h, 056h, 0eah; 0x04ad
        DB 068h, 0c2h, 003h, 0c4h, 05eh, 0eah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h; 0x04bb
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0eah; 0x04c9
        DB 026h, 0c6h, 047h, 00eh, 000h, 0c7h, 046h, 0c8h, 000h, 000h, 0c7h, 046h, 0cah, 000h; 0x04d7
        DB 000h                                                                             ; 0x04e5

SEG54C  ENDS
        END
