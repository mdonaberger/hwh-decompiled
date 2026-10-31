; O18_1948.ASM - MAIN16.DLL ord-18 cell [0x1948,0x1bde) (662 B of 7962; seg 18 gid 0x1088, fn [0x1948,0x19de) + run [0x19de,0x1a1a) + fn [0x1a1a,0x1a9d) + run [0x1a9d,0x1ad9) + the 2-fn chain [0x1ad9..0x1bde) (1ad9/1b5c)).
; Segment md5 e4133980c8da009cce8bf5fd64226851. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 40: st2 x7, st2+add x1, st3 x25, st5 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG18C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG18C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1948 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op18_1b5c$qnv@0x1b5c


        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op7_0ca8$qnv:FAR

SEG18C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG18C

        PUBLIC  @Op18_1b5c$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x1948 | st2@ (57,0x127c) park @0x1949
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1955 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x195a | st5@ (18,0x192a) park @0x195e; st2@ (18,0x1900) park @0x195b
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1960 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x1965
        DB 0eeh, 050h                                                                        ; 0x1973
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x1975 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x197a
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x1988
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x198d st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x1992
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x199d st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x19a2
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x19b0
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x19b9 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x19be
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x19cc
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x19da | st3@ (4,0x2908) park @0x19de
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x19e8 | st3@ (4,0x294a) park @0x19e8
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x19f6 | st3@ (4,0x294a) park @0x19f6
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x1a04 | st5@ (18,0x19de) park @0x1a10
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x1a12 | st5@ (18,0x19f6) park @0x1a18; st2@ (57,0x127c) park @0x1a1b
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x1a20 | st2@ (18,0x1900) park @0x1a2d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1a27 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1a2c | st5@ (18,0x1a04) park @0x1a30; st2@ (18,0x1900) park @0x1a2d
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1a32 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x1a37
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x1a45
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1a4d st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x1a52
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x1a60
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x1a6e
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1a78 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x1a7d
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x1a8b
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x1a99 | st3@ (4,0x2908) park @0x1a9d
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1aa7 | st3@ (4,0x294a) park @0x1aa7
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1ab5 | st3@ (4,0x294a) park @0x1ab5
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x1ac3 | st5@ (18,0x1a9d) park @0x1acf
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x1ad1 | st2@ (57,0x127c) park @0x1ada; st5@ (18,0x1ab5) park @0x1ad7
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x1adf | st2@ (18,0x1900) park @0x1aec
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1ae6 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1aeb | st5@ (18,0x1ac3) park @0x1aef; st2@ (18,0x1900) park @0x1aec
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1af1 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x1af6
        DB 0eeh, 050h                                                                        ; 0x1b04
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1b06 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x1b0b
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x1b19
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x1b27
        DB 0eeh, 050h                                                                        ; 0x1b35
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1b37 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x1b3c
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x1b4a
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1b58
@Op18_1b5c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x1b5c | st2@ (57,0x127c) park @0x1b5d
        DB 033h, 0c0h                                                                        ; 0x1b66
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1b68 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 042h                              ; 0x1b6d
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x1b76 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 046h, 0ffh; 0x1b7b
        DB 076h, 008h, 0ffh, 076h, 006h                                                     ; 0x1b89
        CALL   FAR PTR @Op7_0ca8$qnv                                                        ; 0x1b8e st3@ (7,0xca8) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x1b93 | st2@ (18,0x1eb6) park @0x1b9d
        DB 007h, 0beh, 01eh, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 01eh, 000h, 0ffh, 076h; 0x1ba1
        DB 008h, 050h                                                                       ; 0x1baf
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1bb1 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 02eh, 000h, 0ffh, 076h; 0x1bb6
        DB 008h, 050h                                                                        ; 0x1bc4
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1bc6 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x1bcb
        DB 006h, 01fh, 05dh, 04dh, 0cbh                                                      ; 0x1bd9

SEG18C  ENDS
        END
