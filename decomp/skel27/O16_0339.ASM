; O16_0339.ASM - MAIN16.DLL ord-16 cell [0x0339,0x0552) (537 B of 3503; seg 16 gid 0x1078, fns 5-6 (fn6 = the 438-B [0x03bc,0x0552) member)).
; Segment md5 415b63988e4571d15bf77133385af2f9. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 17: st2 x3, st2+add x1, st3 x12, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG16C block in
; S27CUT-A/B.RSP directly after the ord-48 block (after O48_1C38.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG16C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0339 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w1b, org run 20261023-2124, lane WaveW1b.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG16C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG16C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x0339 | st2@ (57,0x087e) park @0x033a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0346 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x034b | st5@ (16,0x0323) park @0x034f; st2@ (16,0x0160) park @0x034c
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0351 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x0356
        DB 0eeh, 050h                                                                        ; 0x0364
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0366 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x036b
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x0379
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0387
        DB 0eeh, 050h                                                                        ; 0x0395
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0397 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x039c
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x03aa
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x03b8 | st2@ (57,0x087e) park @0x03bd
        DB 0b8h, 00ch, 000h                                                                  ; 0x03c6
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03c9 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 06ch                              ; 0x03ce
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x03d7 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 054h; 0x03dc
        DB 001h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh; 0x03ea
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh; 0x03f8 | st3@ (48,0x1c38) park @0x0404
        DB 000h, 000h, 083h, 0c4h, 010h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h; 0x0406 | st2@ (16,0x0926) park @0x0412
        DB 026h, 0c7h, 007h, 02eh, 009h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 012h, 0c4h, 05eh; 0x0414
        DB 006h, 026h, 0ffh, 077h, 010h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00eh, 0c4h, 05eh; 0x0422
        DB 006h, 026h, 0ffh, 077h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h, 006h; 0x0430
        DB 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x043e | st3@ (21,0x0628) park @0x0446
        DB 010h, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h, 006h; 0x044c
        DB 005h, 03fh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x045a | st3@ (12,0x1c58) park @0x0462
        DB 00ch, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h, 006h; 0x0468
        DB 005h, 04eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x0476 | st3@ (12,0x1c58) park @0x047e
        DB 00ch, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h, 006h; 0x0484
        DB 005h, 05dh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x0492 | st3@ (12,0x1c58) park @0x049a
        DB 00ch, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 03fh, 089h, 046h, 0fch, 089h; 0x04a0
        DB 056h, 0fah, 068h, 0bbh, 003h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh; 0x04ae
        DB 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h; 0x04bc
        DB 05eh, 0fah, 026h, 0c6h, 047h, 00eh, 000h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h; 0x04ca
        DB 0c2h, 04eh, 089h, 046h, 0f8h, 089h, 056h, 0f6h, 068h, 0bch, 003h, 0c4h, 05eh, 0f6h; 0x04d8
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh; 0x04e6
        DB 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0f6h, 026h, 0c6h, 047h, 00eh, 000h, 08bh; 0x04f4
        DB 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 05dh, 089h, 046h, 0f4h, 089h, 056h, 0f2h; 0x0502
        DB 068h, 0bdh, 003h, 0c4h, 05eh, 0f2h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h; 0x0510
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0f2h; 0x051e
        DB 026h, 0c6h, 047h, 00eh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh; 0x052c | st3@ (16,0x0698) park @0x0538
        DB 000h, 000h, 083h, 0c4h, 004h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h; 0x053a
        DB 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                        ; 0x0548

SEG16C  ENDS
        END
