; O54_0CCF.ASM - MAIN16.DLL ord-54 cell [0x0ccf,0x0ea8) (473 B of 3953; seg 54 gid 0x11a8, run [0x0ccf,0x0d00) 49 B + fns 25-28).
; Segment md5 cbe3357550aa33e9e0d55de1fbb574c9. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 28: st2 x5, st3 x23; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG54C block in
; S27CUT-A/B.RSP directly after the ord-48 block (after O48_1C38.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG54C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0ccf ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w1b, org run 20261023-2124, lane WaveW1b.
; MINTS 004-st3-mint (fn=4, data=0, record-demand asserted):
;   @Op54_0d36$qnv@0x0d36, @Op54_0d9c$qnv@0x0d9c, @Op54_0e02$qnv@0x0e02
;   @Op54_0e5b$qnv@0x0e5b


        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op1_47c9$qnv:FAR
        EXTRN   @Op54_05c3$qnv:FAR
        EXTRN   @Op54_06d2$qnv:FAR
        EXTRN   @Op54_074d$qnv:FAR
        EXTRN   @Op54_0930$qnv:FAR
        EXTRN   @Op54_0947$qnv:FAR
        EXTRN   @Op54_0aa4$qnv:FAR
        EXTRN   @Op7_0977$qnv:FAR
        EXTRN   @Op7_09bb$qnv:FAR
        EXTRN   @Op7_09dc$qnv:FAR
        EXTRN   @Op7_09ff$qnv:FAR

SEG54C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG54C
; MINTS T8 (boot-32 tranche, lane Tq8): @Op54_0ccf$qnv
; (zero image bytes; header-list PUBLIC - the 028 sec-1 law).
        PUBLIC  @Op54_0ccf$qnv

        PUBLIC  @Op54_0d36$qnv, @Op54_0d9c$qnv, @Op54_0e02$qnv, @Op54_0e5b$qnv

@Op54_0ccf$qnv  LABEL   BYTE
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                                   ; 0x0ccf | st3@ (50,0x2300) park @0x0ccf
        DD     FAR PTR @Op54_05c3$qnv                                                       ; 0x0cd7 st3@ (54,0x5c3) EMITTED
        DD     FAR PTR @Op54_0930$qnv                                                       ; 0x0cdb st3@ (54,0x930) EMITTED
        DD     FAR PTR @Op7_09ff$qnv                                                        ; 0x0cdf st3@ (7,0x9ff) EMITTED
        DD     FAR PTR @Op54_0aa4$qnv                                                       ; 0x0ce3 st3@ (54,0xaa4) EMITTED
        DD     FAR PTR @Op7_0977$qnv                                                        ; 0x0ce7 st3@ (7,0x977) EMITTED
        DD     FAR PTR @Op54_0947$qnv                                                       ; 0x0ceb st3@ (54,0x947) EMITTED
        DD     FAR PTR @Op7_09bb$qnv                                                        ; 0x0cef st3@ (7,0x9bb) EMITTED
        DD     FAR PTR @Op7_09dc$qnv                                                        ; 0x0cf3 st3@ (7,0x9dc) EMITTED
        DD     FAR PTR @Op54_06d2$qnv                                                       ; 0x0cf7 st3@ (54,0x6d2) EMITTED
        DD     FAR PTR @Op54_074d$qnv                                                       ; 0x0cfb st3@ (54,0x74d) EMITTED
        DB 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h     ; 0x0cff | st2@ (57,0x3d04) park @0x0d01
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d0c st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 001h                              ; 0x0d11
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0d1a st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 000h, 08bh; 0x0d1f
        DB 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                             ; 0x0d2d
@Op54_0d36$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h                                                     ; 0x0d36 | st2@ (57,0x3d04) park @0x0d37
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                          ; 0x0d3b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d42 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 015h, 068h, 009h, 001h                        ; 0x0d47
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0d51 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 02fh, 0ffh; 0x0d56
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 093h, 0ffh, 083h, 0c4h, 004h, 08bh, 046h; 0x0d64
        DB 006h, 005h, 003h, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah; 0x0d72
        DB 0b9h, 006h, 001h                                                                  ; 0x0d80
        CALL   FAR PTR @Op1_47c9$qnv                                                         ; 0x0d83 st3@ (1,0x47c9) EMITTED
        DB 0c4h, 05eh, 006h, 08bh, 046h, 00eh, 026h, 089h, 047h, 001h, 08bh, 056h, 008h, 08bh; 0x0d88
        DB 046h, 006h, 01fh, 05dh, 04dh, 0cbh                                               ; 0x0d96
@Op54_0d9c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh                                   ; 0x0d9c | st2@ (57,0x3d04) park @0x0d9d
        DB 08eh, 0d8h, 033h, 0c0h                                                            ; 0x0da4
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0da8 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 015h, 068h, 009h, 001h                        ; 0x0dad
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0db7 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 02fh, 0ffh; 0x0dbc
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 02dh, 0ffh, 083h, 0c4h, 004h, 08bh, 046h; 0x0dca
        DB 006h, 005h, 003h, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah; 0x0dd8
        DB 0b9h, 006h, 001h                                                                  ; 0x0de6
        CALL   FAR PTR @Op1_47c9$qnv                                                         ; 0x0de9 st3@ (1,0x47c9) EMITTED
        DB 0c4h, 05eh, 006h, 08bh, 046h, 00eh, 026h, 089h, 047h, 001h, 08bh, 056h, 008h, 08bh; 0x0dee
        DB 046h, 006h, 01fh, 05dh, 04dh, 0cbh                                               ; 0x0dfc
@Op54_0e02$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh                                   ; 0x0e02 | st2@ (57,0x3d04) park @0x0e03
        DB 08eh, 0d8h, 033h, 0c0h                                                            ; 0x0e0a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0e0e st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 007h                              ; 0x0e13
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0e1c st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 023h, 0ffh; 0x0e21
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c8h, 0feh, 083h, 0c4h, 004h, 0c4h, 05eh; 0x0e2f
        DB 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 001h, 0c4h, 05eh, 006h, 066h, 08bh, 046h; 0x0e3d
        DB 00ch, 066h, 026h, 089h, 047h, 003h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh; 0x0e4b
        DB 04dh, 0cbh                                                                       ; 0x0e59
@Op54_0e5b$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0e5b | st2@ (57,0x3d04) park @0x0e5c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0e67 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 003h                              ; 0x0e6c
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0e75 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 017h, 0ffh; 0x0e7a
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 06fh, 0feh, 083h, 0c4h, 004h, 0c4h, 05eh; 0x0e88
        DB 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 001h, 08bh, 056h, 008h, 08bh, 046h, 006h; 0x0e96
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0ea4

SEG54C  ENDS
        END
