; O16_0ACC.ASM - MAIN16.DLL ord-16 cell [0x0acc,0x0daf) (739 B of 3503; seg 16 gid 0x1078, fns 20-24 + the 12-B tail run).
; Segment md5 415b63988e4571d15bf77133385af2f9. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 45: st2 x8, st2+add x2, st3 x28, st5 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG16C block in
; S27CUT-A/B.RSP directly after the ord-48 block (after O48_1C38.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG16C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0acc even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w1b, org run 20261023-2124, lane WaveW1b.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op16_0d4a$qnv@0x0d4a


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG16C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG16C

        PUBLIC  @Op16_0d4a$qnv, @Op16_0da3$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x0acc | st2@ (57,0x087e) park @0x0acd
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ad9 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0ade | st5@ (16,0x0aae) park @0x0ae2; st2@ (16,0x0a84) park @0x0adf
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0ae4 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x0ae9
        DB 0eeh, 050h                                                                        ; 0x0af7
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0af9 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x0afe
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x0b0c
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x0b11 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0b16
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0b21 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x0b26
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x0b34
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0b3d st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0b42
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0b50
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0b5e | st3@ (4,0x2908) park @0x0b62
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0b6c | st3@ (4,0x294a) park @0x0b6c
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0b7a | st3@ (4,0x294a) park @0x0b7a
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0b88 | st5@ (16,0x0b62) park @0x0b94
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0b96 | st5@ (16,0x0b7a) park @0x0b9c; st2@ (57,0x087e) park @0x0b9f
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x0ba4 | st2@ (16,0x0a84) park @0x0bb1
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0bab st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0bb0 | st5@ (16,0x0b88) park @0x0bb4; st2@ (16,0x0a84) park @0x0bb1
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0bb6 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x0bbb
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x0bc9
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0bd1 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x0bd6
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x0be4
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x0bf2
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0bfc st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0c01
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0c0f
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0c1d | st3@ (4,0x2908) park @0x0c21
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0c2b | st3@ (4,0x294a) park @0x0c2b
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0c39 | st3@ (4,0x294a) park @0x0c39
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0c47 | st5@ (16,0x0c21) park @0x0c53
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0c55 | st2@ (57,0x087e) park @0x0c5e; st5@ (16,0x0c39) park @0x0c5b
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x0c63 | st2@ (16,0x0a84) park @0x0c70
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0c6a st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0c6f | st5@ (16,0x0c47) park @0x0c73; st2@ (16,0x0a84) park @0x0c70
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0c75 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x0c7a
        DB 0eeh, 050h                                                                        ; 0x0c88
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0c8a st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x0c8f
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x0c9d
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0cab
        DB 0eeh, 050h                                                                        ; 0x0cb9
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0cbb st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0cc0
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0cce
        DB 01fh, 05dh, 04dh, 0cbh ; pre-split piece
; MINTS T3Ledger16 (readout 023): @Op16_0ce0$qnv - true-split at the
; additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op16_0ce0$qnv
@Op16_0ce0$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0cdc | st2@ (57,0x087e) park @0x0ce1

        DB 033h, 0c0h                                                                        ; 0x0cea
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0cec st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 008h                              ; 0x0cf1
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0cfa st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 02eh, 0ffh; 0x0cff
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h; 0x0d0d | st3@ (29,0x18d0) park @0x0d13
        DB 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0abh, 00dh, 0c4h; 0x0d1b | st2@ (16,0x0da3) park @0x0d21
        DB 05eh, 006h, 026h, 0c7h, 047h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h; 0x0d29
        DB 006h, 0ffh, 0ffh, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x0d37
        DB 006h, 01fh, 05dh, 04dh, 0cbh                                                     ; 0x0d45
@Op16_0d4a$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh                             ; 0x0d4a | st2@ (57,0x087e) park @0x0d4b
        DB 0d8h, 033h, 0c0h                                                                  ; 0x0d53
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d56 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0d5b
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0d69 | st2@ (16,0x0da3) park @0x0d73
        DB 007h, 0abh, 00dh, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh; 0x0d77 | st3@ (29,0x191a) park @0x0d83
        DB 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x0d85
        DB 0ffh, 076h, 006h                                                                  ; 0x0d93
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0d96 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x0d9b
; MINTS TQ4Ledger16 (dev2 tail-of-queue, ord-16 additive home @0x0da3 - true-
; split at +8, zero image bytes, the 104 sec-2 edit class):
@Op16_0da3$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h                                                ; 0x0da3 tail of the split row | st3@ (15,0x1ced) park @0x0da3
        DB 000h, 000h                                                                       ; 0x0da9
        DD     FAR PTR @Op16_0d4a$qnv                                                       ; 0x0dab st3@ (16,0xd4a) EMITTED

SEG16C  ENDS
        END
