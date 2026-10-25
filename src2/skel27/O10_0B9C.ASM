; O10_0B9C.ASM - MAIN16.DLL ord-10 cell [0x0b9c,0x0e4f) (691 B of 5666; seg 10 gid 0x1048, fns [0x0b9c,0x0c32)/[0x0c6e,0x0cf1)/[0x0d2d,0x0db0)/[0x0db0,0x0e37) + runs [0x0c32,0x0c6e)/[0x0cf1,0x0d2d)/[0x0e37,0x0e4f)).
; Segment md5 56a9c9d3bca5e6f91792603be698a177. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 35: st2 x7, st3 x21, st5 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG10C block in
; S27CUT-A/B.RSP directly after the wave-W1B block (after O54_0EA8.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG10C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0b9c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2a, org run 20261023-2235, lane WaveW2a.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG10C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG10C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x0b9c | st2@ (57,0x05ea) park @0x0b9d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ba9 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0bae | st5@ (10,0x0b7e) park @0x0bb2; st2@ (10,0x0b54) park @0x0baf
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0bb4 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x0bb9
        DB 0eeh, 050h                                                                        ; 0x0bc7
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0bc9 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x0bce
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x0bdc
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x0be1 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0be6
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0bf1 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x0bf6
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x0c04
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0c0d st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0c12
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0c20
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0c2e | st3@ (4,0x2908) park @0x0c32
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0c3c | st3@ (4,0x294a) park @0x0c3c
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0c4a | st3@ (4,0x294a) park @0x0c4a
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0c58 | st5@ (10,0x0c32) park @0x0c64
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0c66 | st5@ (10,0x0c4a) park @0x0c6c; st2@ (57,0x05ea) park @0x0c6f
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x0c74 | st2@ (10,0x0b54) park @0x0c81
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0c7b st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0c80 | st5@ (10,0x0c58) park @0x0c84; st2@ (10,0x0b54) park @0x0c81
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0c86 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x0c8b
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x0c99
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0ca1 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x0ca6
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x0cb4
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x0cc2
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0ccc st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0cd1
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0cdf
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0ced | st3@ (4,0x2908) park @0x0cf1
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0cfb | st3@ (4,0x294a) park @0x0cfb
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0d09 | st3@ (4,0x294a) park @0x0d09
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0d17 | st5@ (10,0x0cf1) park @0x0d23
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0d25 | st2@ (57,0x05ea) park @0x0d2e; st5@ (10,0x0d09) park @0x0d2b
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x0d33 | st2@ (10,0x0b54) park @0x0d40
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d3a st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0d3f | st5@ (10,0x0d17) park @0x0d43; st2@ (10,0x0b54) park @0x0d40
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0d45 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x0d4a
        DB 0eeh, 050h                                                                        ; 0x0d58
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0d5a st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x0d5f
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x0d6d
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0d7b
        DB 0eeh, 050h                                                                        ; 0x0d89
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0d8b st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0d90
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0d9e
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0dac | st2@ (57,0x05ea) park @0x0db1
        DB 033h, 0c0h                                                                        ; 0x0dba
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0dbc st3@ (1,0x4106) EMITTED
        DB 0b2h, 000h, 08ah, 046h, 006h, 098h, 03dh, 02ch, 000h, 074h, 05dh, 07fh, 029h, 03dh; 0x0dc1
        DB 021h, 000h, 074h, 056h, 07fh, 011h, 02dh, 0d2h, 0ffh, 08bh, 0d8h, 083h, 0fbh, 003h; 0x0dcf
        DB 077h, 04eh, 003h, 0dbh, 02eh, 0ffh, 0a7h, 047h, 00eh, 02dh, 022h, 000h, 08bh, 0d8h; 0x0ddd
        DB 083h, 0fbh, 007h, 077h, 03dh, 003h, 0dbh, 02eh, 0ffh, 0a7h, 037h, 00eh, 03dh, 05bh; 0x0deb
        DB 000h, 074h, 02dh, 07fh, 01ah, 03dh, 03bh, 000h, 074h, 026h, 07fh, 00ch, 03dh, 02eh; 0x0df9
        DB 000h, 074h, 01fh, 03dh, 03ah, 000h, 074h, 01ah, 0ebh, 01ch, 03dh, 03fh, 000h, 074h; 0x0e07
        DB 013h, 0ebh, 015h, 03dh, 05dh, 000h, 074h, 00ch, 03dh, 07bh, 000h, 074h, 007h, 03dh; 0x0e15
        DB 07dh, 000h, 074h, 002h, 0ebh, 004h, 0b2h, 001h, 0ebh, 004h, 0b2h, 000h, 0ebh, 000h; 0x0e23
        DB 08ah, 0c2h, 01fh, 05dh, 04dh, 0cbh, 029h, 00eh, 02dh, 00eh, 02dh, 00eh, 02dh, 00eh; 0x0e31
        DB 02dh, 00eh, 029h, 00eh, 029h, 00eh, 029h, 00eh, 029h, 00eh, 029h, 00eh, 029h, 00eh; 0x0e3f
        DB 029h, 00eh                                                                        ; 0x0e4d

SEG10C  ENDS
        END
