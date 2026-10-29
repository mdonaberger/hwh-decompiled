; O7_0BE9.ASM - MAIN16.DLL ord-7 cell [0x0be9,0x0da3) (442 B of 6316; seg 7 gid 0x1030, run [0x0be9,0x0c25) + fns [0x0c25,0x0ca8)/[0x0ca8,0x0d36)/[0x0d36,0x0da3)).
; Segment md5 481e9c5ec6e1e05b08a1bfacbe2032eb. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 24: st2 x4, st2+add x2, st3 x15, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG07C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG07C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0be9 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op7_0ca8$qnv@0x0ca8, @Op7_0d36$qnv@0x0d36
; MINTS 092-mintall16 (fn=0, data=2; the 114-name carrier-vacate mint, iso-true):
;   @PoseInit7b$qnv@0xbf (iso-true 0007:0ca8)
;   @PoseCleanup7b$qnvus@0x14d (iso-true 0007:0d36)


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG07C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG07C

        PUBLIC  @Op7_0ca8$qnv, @Op7_0d36$qnv
        PUBLIC  @PoseInit7b$qnv
        PUBLIC  @PoseCleanup7b$qnvus

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x0be9 | st3@ (4,0x294a) park @0x0bf3; st3@ (4,0x2908) park @0x0be9
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x0bf7 | st3@ (4,0x294a) park @0x0c01
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0c05
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0c13 | st5@ (7,0x0be9) park @0x0c1b
        DB 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0c21 | st2@ (57,0x04e4) park @0x0c26; st5@ (7,0x0c01) park @0x0c23
        DB 0b8h, 02eh, 000h                                                                  ; 0x0c2f | st5@ (7,0x0c0f) park @0x0c3b; st2@ (7,0x0a4c) park @0x0c38
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0c32 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0c37 | st5@ (7,0x0c0f) park @0x0c3b; st2@ (7,0x0a4c) park @0x0c38
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0c3d st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x0c42
        DB 0eeh, 050h                                                                        ; 0x0c50
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0c52 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x0c57
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x0c65
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0c73
        DB 0eeh, 050h                                                                        ; 0x0c81
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0c83 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0c88
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0c96
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x0ca4
@Op7_0ca8$qnv:
@PoseInit7b$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x0ca8 | st2@ (57,0x04e4) park @0x0ca9
        DB 033h, 0c0h                                                                        ; 0x0cb2
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0cb4 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 01eh                              ; 0x0cb9
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0cc2 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 052h, 0ffh; 0x0cc7
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h; 0x0cd5 | st3@ (29,0x18d0) park @0x0cdb
        DB 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 026h, 010h, 066h; 0x0ce3 | st2@ (7,0x101e) park @0x0ce9
        DB 06ah, 000h, 08bh, 046h, 006h, 005h, 00eh, 000h, 0ffh, 076h, 008h, 050h            ; 0x0cf1
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0cfd st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 004h, 000h, 000h, 000h; 0x0d02
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 008h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 066h; 0x0d10
        DB 026h, 0c7h, 047h, 00ah, 000h, 000h, 000h, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h; 0x0d1e
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                       ; 0x0d2c
@Op7_0d36$qnv:
@PoseCleanup7b$qnvus:
        DB 0b8h, 0ffh, 0ffh, 045h                                                           ; 0x0d36 | st2@ (57,0x04e4) park @0x0d37
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x0d3a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d42 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0d47
        DB 000h, 074h, 046h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0d55 | st2@ (7,0x101e) park @0x0d5f
        DB 007h, 026h, 010h, 06ah, 002h, 08bh, 046h, 006h, 005h, 00eh, 000h, 0ffh, 076h, 008h; 0x0d63
        DB 050h                                                                              ; 0x0d71
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0d72 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh; 0x0d77 | st3@ (29,0x191a) park @0x0d83
        DB 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x0d85
        DB 0ffh, 076h, 006h                                                                  ; 0x0d93
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0d96 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x0d9b

SEG07C  ENDS
        END
