; O33_1094.ASM - MAIN16.DLL ord-33 cell [0x1094,0x1225) (401 B of 7496; seg 33 gid 0x1100, fn [0x1094,0x112a) + run [0x112a,0x1166) + fn [0x1166,0x11e9) + run [0x11e9,0x1225)).
; Segment md5 70c9bfd28c5d425107145d9e2e3cddb5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 26: st2 x4, st3 x16, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG33C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's SEG33C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1094 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG33C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG33C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x1094 | st2@ (57,0x22bc) park @0x1095
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x10a1 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x10a6 | st5@ (33,0x1076) park @0x10aa; st2@ (33,0x104c) park @0x10a7
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x10ac st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x10b1
        DB 0eeh, 050h                                                                        ; 0x10bf
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x10c1 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x10c6
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x10d4
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x10d9 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x10de
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x10e9 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x10ee
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x10fc
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1105 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x110a
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x1118
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x1126 | st3@ (4,0x2908) park @0x112a
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1134 | st3@ (4,0x294a) park @0x1134
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1142 | st3@ (4,0x294a) park @0x1142
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x1150 | st5@ (33,0x112a) park @0x115c
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x115e | st5@ (33,0x1142) park @0x1164; st2@ (57,0x22bc) park @0x1167
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x116c | st2@ (33,0x104c) park @0x1179
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1173 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1178 | st5@ (33,0x1150) park @0x117c; st2@ (33,0x104c) park @0x1179
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x117e st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x1183
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x1191
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1199 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x119e
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x11ac
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x11ba
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x11c4 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x11c9
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x11d7
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x11e5 | st3@ (4,0x2908) park @0x11e9
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x11f3 | st3@ (4,0x294a) park @0x11f3
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1201 | st3@ (4,0x294a) park @0x1201
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x120f | st5@ (33,0x11e9) park @0x121b
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh                                    ; 0x121d | st5@ (33,0x1201) park @0x1223

SEG33C  ENDS
        END
