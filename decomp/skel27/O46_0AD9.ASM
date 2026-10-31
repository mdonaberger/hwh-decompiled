; O46_0AD9.ASM - MAIN16.DLL ord-46 cell [0x0ad9,0x0d2b) (594 B of 3371; seg 46 gid 0x1168, fns 13-20 (the 8-fn tail incl. the 21-B [0x0c83,0x0c98) CHK-class) + 24-B tail run).
; Segment md5 813aa914f98f79b2db281aedc46130de. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 36: st2 x9, st2+add x2, st3 x24, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG46C block in
; S27CUT-A/B.RSP directly after the ord-48 block (after O48_1C38.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG46C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0ad9 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w1b, org run 20261023-2124, lane WaveW1b.
; MINTS 004-st3-mint (fn=5, data=0, record-demand asserted):
;   @Op46_0b5c$qnv@0x0b5c, @Op46_0bb4$qnv@0x0bb4, @Op46_0c0d$qnv@0x0c0d
;   @Op46_0c83$qnv@0x0c83, @Op46_0c98$qnv@0x0c98


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0727$qnv:FAR
        EXTRN   @Op24_07a5$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op25_1856$qnv:FAR
        EXTRN   @Op34_10a6$qnv:FAR
        EXTRN   @Op38_0968$qnv:FAR
        EXTRN   @Op7_0ca8$qnv:FAR
        EXTRN   @Op7_0d36$qnv:FAR

SEG46C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG46C

        PUBLIC  @Op46_0b5c$qnv, @Op46_0bb4$qnv, @Op46_0c0d$qnv, @Op46_0c83$qnv
        PUBLIC  @Op46_0c98$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x0ad9 | st2@ (57,0x2c88) park @0x0ada
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ae6 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0aeb | st5@ (46,0x0ac3) park @0x0aef; st2@ (46,0x0900) park @0x0aec
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0af1 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x0af6
        DB 0eeh, 050h                                                                        ; 0x0b04
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0b06 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x0b0b
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x0b19
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0b27
        DB 0eeh, 050h                                                                        ; 0x0b35
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0b37 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0b3c
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0b4a
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x0b58
@Op46_0b5c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x0b5c | st2@ (57,0x2c88) park @0x0b5d
        DB 033h, 0c0h                                                                        ; 0x0b66
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b68 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 01eh                              ; 0x0b6d
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0b76 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 01ch, 0ffh; 0x0b7b
        DB 076h, 008h, 0ffh, 076h, 006h                                                     ; 0x0b89
        CALL   FAR PTR @Op7_0ca8$qnv                                                        ; 0x0b8e st3@ (7,0xca8) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0b93 | st2@ (46,0x0d13) park @0x0b9d
        DB 007h, 01bh, 00dh, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x0ba1
        DB 006h, 01fh, 05dh, 04dh, 0cbh                                                     ; 0x0baf
@Op46_0bb4$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0bb4 | st2@ (57,0x2c88) park @0x0bb5
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0bc0 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0bc5
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0bd3 | st2@ (46,0x0d13) park @0x0bdd
        DB 007h, 01bh, 00dh, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                 ; 0x0be1
        CALL   FAR PTR @Op7_0d36$qnv                                                        ; 0x0bec st3@ (7,0xd36) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x0bf1
        DB 006h                                                                             ; 0x0bff
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0c00 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x0c05
@Op46_0c0d$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x0c0d | st2@ (57,0x2c88) park @0x0c0e
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h                                          ; 0x0c13
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0c1a st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 008h, 0c4h, 05eh, 006h, 026h; 0x0c1f
        DB 0ffh, 077h, 008h, 0c4h, 01eh, 050h, 04fh, 026h, 0ffh, 077h, 06ch, 026h, 0ffh, 077h; 0x0c2d
        DB 06ah                                                                             ; 0x0c3b
        CALL   FAR PTR @Op38_0968$qnv                                                       ; 0x0c3c st3@ (38,0x968) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h; 0x0c41
        DB 075h, 006h, 01eh, 068h, 088h, 02ch, 0ebh, 013h, 066h, 08bh, 046h, 0fah, 066h, 089h; 0x0c4f
        DB 046h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 08bh; 0x0c5d
        DB 046h, 006h, 005h, 00eh, 000h, 0ffh, 076h, 008h, 050h                             ; 0x0c6b
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x0c74 st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                       ; 0x0c79
@Op46_0c83$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0c83 | st2@ (57,0x2c88) park @0x0c84
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0c8f st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x0c94
@Op46_0c98$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x0c98 | st2@ (57,0x2c88) park @0x0c99
        DB 033h, 0c0h                                                                        ; 0x0ca2
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ca4 st3@ (1,0x4106) EMITTED
        DB 0bah, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x0ca9 | st2@ (57,0x2c88) park @0x0cb4
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x0cb7
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0cbf st3@ (1,0x4106) EMITTED
        DB 06ah, 000h, 06ah, 00ch, 0ffh, 076h, 006h, 0ffh, 036h, 046h, 04fh, 0ffh, 036h, 044h; 0x0cc4
        DB 04fh                                                                              ; 0x0cd2
        CALL   FAR PTR @Op24_07a5$qnv                                                        ; 0x0cd3 st3@ (24,0x7a5) EMITTED
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0cd8 | st2@ (57,0x2c88) park @0x0ce0
        DB 01eh, 08eh, 0d8h, 0b8h, 002h, 000h                                                ; 0x0ce6
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0cec st3@ (1,0x4106) EMITTED
        DB 066h, 06ah, 000h, 06ah, 00ch, 0ffh, 036h, 046h, 04fh, 0ffh, 036h, 044h, 04fh      ; 0x0cf1
        CALL   FAR PTR @Op24_0727$qnv                                                        ; 0x0cfe st3@ (24,0x727) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 046h, 0fch, 08bh, 046h, 0fch, 08dh, 066h, 0feh, 01fh, 05dh; 0x0d03
        DB 04dh, 0cbh                                                                       ; 0x0d11
; MINTS TQ5B (readout 028): @Op46_0d13$qnv @0x0d13 (zero image bytes).
        PUBLIC  @Op46_0d13$qnv
@Op46_0d13$qnv  LABEL   BYTE
        DD     FAR PTR @Op25_1856$qnv                                                       ; 0x0d13 st3@ (25,0x1856) EMITTED
        DB 000h, 000h, 000h, 000h                                                           ; 0x0d17
        DD     FAR PTR @Op46_0bb4$qnv                                                       ; 0x0d1b st3@ (46,0xbb4) EMITTED
        DD     FAR PTR @Op46_0c0d$qnv                                                       ; 0x0d1f st3@ (46,0xc0d) EMITTED
        DD     FAR PTR @Op46_0c83$qnv                                                       ; 0x0d23 st3@ (46,0xc83) EMITTED
        DD     FAR PTR @Op46_0c98$qnv                                                       ; 0x0d27 st3@ (46,0xc98) EMITTED

SEG46C  ENDS
        END
