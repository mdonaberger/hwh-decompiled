; O9_0929.ASM - MAIN16.DLL ord-9 cell [0x0929,0x0b32) (521 B of 6003; seg 9 gid 0x1040, the 4-fn chain [0x0929..0x0ab8) (0929/09ac/0a26/0a50)).
; Segment md5 87a46704aaf2d4d7178cd59102bf533e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 27: st2 x6, st2+add x6, st3 x14, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG09C block in
; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG09C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0929 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2c, org run 20261023-2328, lane WaveW2c.
; MINTS 004-st3-mint (fn=4, data=0, record-demand asserted):
;   @Op9_09ac$qnv@0x09ac, @Op9_0a26$qnv@0x0a26, @Op9_0a50$qnv@0x0a50
;   @Op9_0ab8$qnv@0x0ab8
; MINTS 092-mintall16 (fn=0, data=3; the 114-name carrier-vacate mint, iso-true):
;   @EntryBaseCtor$qusususususl@0x83 (iso-true 0009:09ac)
;   @MenuCleanup9$qnvus@0x127 (iso-true 0009:0a50)
;   @MenuInit9$qnvusl@0x18f (iso-true 0009:0ab8)


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op21_1884$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG09C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG09C

        PUBLIC  @Op9_09ac$qnv, @Op9_0a26$qnv, @Op9_0a50$qnv, @Op9_0ab8$qnv
        PUBLIC  @EntryBaseCtor$qusususususl
        PUBLIC  @MenuCleanup9$qnvus
        PUBLIC  @MenuInit9$qnvusl

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x0929 | st2@ (57,0x050c) park @0x092a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0936 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x093b | st5@ (9,0x0913) park @0x093f; st2@ (9,0x0750) park @0x093c
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0941 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x0946
        DB 0eeh, 050h                                                                        ; 0x0954
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0956 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x095b
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x0969
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0977
        DB 0eeh, 050h                                                                        ; 0x0985
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0987 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x098c
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x099a
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x09a8
@Op9_09ac$qnv:
@EntryBaseCtor$qusususususl:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x09ac | st2@ (57,0x050c) park @0x09ad
        DB 033h, 0c0h                                                                        ; 0x09b6
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x09b8 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 048h                              ; 0x09bd
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x09c6 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 03eh, 066h; 0x09cb
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x09d9
        CALL   FAR PTR @Op21_1884$qnv                                                        ; 0x09e5 st3@ (21,0x1884) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x09ea | st2@ (9,0x0bb2) park @0x09f4
        DB 007h, 0bah, 00bh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h; 0x09f8 | st2@ (9,0x0bb2) park @0x0a02
        DB 047h, 018h, 016h, 00ch, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h; 0x0a06
        DB 047h, 044h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h; 0x0a14
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x0a22
@Op9_0a26$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x0a26 | st2@ (57,0x050c) park @0x0a27
        DB 033h, 0c0h                                                                        ; 0x0a30
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a32 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 044h, 066h, 03bh, 046h, 00ah, 075h, 005h; 0x0a37
        DB 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh                 ; 0x0a45
@Op9_0a50$qnv:
@MenuCleanup9$qnvus:
        DB 0b8h, 0ffh, 0ffh                                                                 ; 0x0a50 | st2@ (57,0x050c) park @0x0a51
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                              ; 0x0a53
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a5c st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0a61
        DB 000h, 074h, 041h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0a6f | st2@ (9,0x0bb2) park @0x0a79
        DB 007h, 0bah, 00bh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h; 0x0a7d | st2@ (9,0x0bb2) park @0x0a87
        DB 047h, 018h, 016h, 00ch, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh; 0x0a8b | st3@ (21,0x18fa) park @0x0a98
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h; 0x0a99
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x0aa7
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0aab st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x0ab0
@Op9_0ab8$qnv:
@MenuInit9$qnvusl:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x0ab8 | st2@ (57,0x050c) park @0x0ab9
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x0abe
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ac4 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 048h                              ; 0x0ac9
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0ad2 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 03eh, 066h; 0x0ad7
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0ae5
        CALL   FAR PTR @Op21_1884$qnv                                                        ; 0x0af1 st3@ (21,0x1884) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0af6 | st2@ (9,0x0bb2) park @0x0b00
        DB 007h, 0bah, 00bh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h; 0x0b04 | st2@ (9,0x0bb2) park @0x0b0e
        DB 047h, 018h, 016h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 044h, 000h, 000h; 0x0b12
        DB 000h, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h; 0x0b20
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0b2e

SEG09C  ENDS
        END
