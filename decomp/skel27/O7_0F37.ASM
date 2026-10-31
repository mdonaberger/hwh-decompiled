; O7_0F37.ASM - MAIN16.DLL ord-7 cell [0x0f37,0x115e) (551 B of 6316; seg 7 gid 0x1030, fns [0x0f37,0x0fb1)/[0x0fe5,0x101e)/[0x10c8,0x115e) + runs [0x0fb1,0x0fe5)/[0x101e,0x10c8)).
; Segment md5 481e9c5ec6e1e05b08a1bfacbe2032eb. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 29: st2 x4, st3 x21, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG07C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG07C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0f37 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=1, data=1, record-demand asserted):
;   @Op7_0f37$qnv@0x0f37, @Op7_1036$qnv@0x1036
; MINTS 004-recw3b (fn=0, data=1, record-demand asserted):
;   @Op7_0fb1$qnv@0x0fb1
; MINTS 092-mintall16 (fn=0, data=1; the 114-name carrier-vacate mint, iso-true):
;   @PosePair7$qnv@0x0 (iso-true 0007:0f37)



        .286

        EXTRN   @Op1_0f52$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op1_4862$qnv:FAR
        EXTRN   @Op6_189f$qnv:FAR
        EXTRN   @Op7_0d36$qnv:FAR

SEG07C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG07C

        PUBLIC  @Op7_0f37$qnv, @Op7_1036$qnv
        PUBLIC  @Op7_0fb1$qnv
        PUBLIC  @PosePair7$qnv

@Op7_0f37$qnv:
@PosePair7$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h     ; 0x0f37 | st2@ (57,0x04e4) park @0x0f38
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f44 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 00bh, 0ffh, 083h, 0c4h, 004h, 089h; 0x0f49
        DB 046h, 0fch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00ah, 066h, 089h, 046h, 0f8h; 0x0f57
        DB 06ah, 001h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h                                    ; 0x0f65
        CALL   FAR PTR @Op1_0f52$qnv                                                         ; 0x0f6d st3@ (1,0xf52) EMITTED
        DB 083h, 0c4h, 004h, 050h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 0c4h, 01eh, 00ch, 04fh; 0x0f72
        DB 026h, 0ffh, 09fh, 068h, 005h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 08bh, 047h; 0x0f80
        DB 00ch, 026h, 08bh, 057h, 00ah, 003h, 056h, 0fch, 083h, 0c2h, 0feh, 0c4h, 05eh, 006h; 0x0f8e
        DB 026h, 089h, 047h, 00ch, 026h, 089h, 057h, 00ah, 08bh, 056h, 0fah, 08bh, 046h, 0f8h; 0x0f9c
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                         ; 0x0faa
@Op7_0fb1$qnv:
        DB 007h, 000h, 003h, 000h, 01ah, 000h, 0ffh                                         ; 0x0fb1
        DB 0ffh, 005h, 000h, 024h, 000h, 030h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0fb8
        DB 000h, 000h, 000h, 000h, 000h, 058h, 04ch, 06fh, 061h, 064h, 052h, 065h, 073h, 000h; 0x0fc6
        DB 000h                                                                             ; 0x0fd4
        DD     FAR PTR @Op6_189f$qnv                                                        ; 0x0fd5 st3@ (6,0x189f) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; pre-split piece
; MINTS T2Ledger16 (readout 022): @Op7_0fe5$qnv - true-split at
; the additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op7_0fe5$qnv
@Op7_0fe5$qnv:
        DB 0b8h, 0ffh ; 0x0fd9
; | st2@ (57,0x04e4) park @0x0fe6
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                       ; 0x0fe7
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ff1 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 001h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 001h; 0x0ff6
        DB 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 003h, 0c4h, 05eh, 006h, 066h, 026h, 089h; 0x1004
        DB 047h, 003h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh           ; 0x1012
; MINTS TQ2Ledger16 (readout 027): @Op7_101e$qnv - additive home at
; the standing row start (zero image bytes).
        PUBLIC  @Op7_101e$qnv
@Op7_101e$qnv:
        DD     FAR PTR @Op7_1036$qnv                                                        ; 0x101e st3@ (7,0x1036) EMITTED
        DB 000h, 000h, 000h, 000h                                                           ; 0x1022
        DD     FAR PTR @Op7_0d36$qnv                                                        ; 0x1026 st3@ (7,0xd36) EMITTED
        DD     FAR PTR @Op1_4862$qnv                                                        ; 0x102a st3@ (1,0x4862) EMITTED
        DD     FAR PTR @Op1_4862$qnv                                                        ; 0x102e st3@ (1,0x4862) EMITTED
        DD     FAR PTR @Op1_4862$qnv                                                        ; 0x1032 st3@ (1,0x4862) EMITTED
@Op7_1036$qnv:
        DB 01eh, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h, 000h, 03ch, 000h; 0x1036
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 006h, 000h; 0x1044
        DB 006h, 000h                                                                       ; 0x1052
        DD     FAR PTR @Op7_0d36$qnv                                                        ; 0x1054 st3@ (7,0xd36) EMITTED
        DB 005h, 000h, 040h, 000h, 044h, 042h, 04fh, 062h, 06ah, 065h, 063h, 074h, 000h, 000h; 0x1058
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1066 | st3@ (4,0x2c69) park @0x1066
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 00eh, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x1074 | st3@ (4,0x2908) park @0x1076; st3@ (4,0x2908) park @0x1080
        DB 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x1082 | st3@ (4,0x294a) park @0x108e
        DB 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x1090 | st3@ (4,0x294a) park @0x109c
        DB 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x109e
        DB 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h; 0x10ac | st5@ (7,0x1080) park @0x10b6
        DB 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh; 0x10ba | st5@ (7,0x108e) park @0x10be; st5@ (7,0x109c) park @0x10c6
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h     ; 0x10c8 | st2@ (57,0x04e4) park @0x10c9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x10d5 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x10da | st5@ (7,0x10aa) park @0x10de; st2@ (7,0x1080) park @0x10db
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x10e0 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x10e5
        DB 0eeh, 050h                                                                        ; 0x10f3
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x10f5 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x10fa
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x1108
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x110d st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x1112
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x111d st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x1122
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x1130
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1139 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x113e
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x114c
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x115a

SEG07C  ENDS
        END
