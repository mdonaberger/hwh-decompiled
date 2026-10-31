; O54_0000.ASM - MAIN16.DLL ord-54 cell [0x0000,0x019d) (413 B of 3953; seg 54 gid 0x11a8, head run 72 B + the shared trio-start pair [0x0048,0x00de)/[0x011a,0x019d) + run [0x00de,0x011a)).
; Segment md5 cbe3357550aa33e9e0d55de1fbb574c9. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 27: st2 x4, st3 x16, st5 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG54C block in
; S27CUT-A/B.RSP directly after the ord-48 block (after O48_1C38.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG54C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0000 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w1b, org run 20261023-2124, lane WaveW1b.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG54C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG54C

; MINTS T4T5Ledger16 (readout 024/025): @Op54_0000$qnv - the seg offset-0 anchor
; (zero image bytes: PUBLIC + LABEL at the cell start).
        PUBLIC  @Op54_0000$qnv
@Op54_0000$qnv  LABEL   BYTE

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h; 0x0000 | st3@ (4,0x2908) park @0x0000
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x000e | st3@ (4,0x294a) park @0x000e
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x001c | st3@ (4,0x294a) park @0x001c
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x002a | st5@ (54,0x0000) park @0x0036
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h; 0x0038 | st5@ (54,0x000e) park @0x003e
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh; 0x0046 | st2@ (57,0x3cfc) park @0x0049; st5@ (54,0x001c) park @0x0046
        DB 000h                                                                              ; 0x0054 | st5@ (54,0x002a) park @0x005e; st2@ (54,0x0000) park @0x005b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0055 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x005a | st5@ (54,0x002a) park @0x005e; st2@ (54,0x0000) park @0x005b
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0060 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x0065
        DB 0eeh, 050h                                                                        ; 0x0073
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0075 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x007a
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x0088
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x008d st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0092
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x009d st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x00a2
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x00b0
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x00b9 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x00be
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x00cc
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x00da | st3@ (4,0x2908) park @0x00de
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x00e8 | st3@ (4,0x294a) park @0x00e8
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x00f6 | st3@ (4,0x294a) park @0x00f6
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0104 | st5@ (54,0x00de) park @0x0110
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0112 | st2@ (57,0x3cfc) park @0x011b; st5@ (54,0x00f6) park @0x0118
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x0120 | st2@ (54,0x0000) park @0x012d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0127 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x012c | st5@ (54,0x0104) park @0x0130; st2@ (54,0x0000) park @0x012d
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0132 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x0137
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x0145
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x014d st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x0152
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x0160
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x016e
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0178 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x017d
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x018b
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0199

SEG54C  ENDS
        END
