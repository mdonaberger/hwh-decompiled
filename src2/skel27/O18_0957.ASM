; O18_0957.ASM - MAIN16.DLL ord-18 cell [0x0957,0x0cc5) (878 B of 7962; seg 18 gid 0x1088, the 2-fn chain [0x0957..0x0a98) (0957/0a08) + run [0x0a98,0x0ae8) + the 477-B fn [0x0ae8,0x0cc5)).
; Segment md5 e4133980c8da009cce8bf5fd64226851. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 31: st2 x4, st3 x23, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG18C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG18C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0957 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=3, data=0, record-demand asserted):
;   @Op18_0957$qnv@0x0957, @Op18_0a08$qnv@0x0a08, @Op18_0ae8$qnv@0x0ae8


        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op2_109d$qnv:FAR
        EXTRN   @Op2_10f9$qnvt1ul:FAR
        EXTRN   @Op2_112f$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op10_025c$qnv:FAR
        EXTRN   @Op34_10a6$qnv:FAR
        EXTRN   @Op45_02ca$qnv:FAR

SEG18C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG18C

        PUBLIC  @Op18_0957$qnv, @Op18_0a08$qnv, @Op18_0ae8$qnv

@Op18_0957$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h     ; 0x0957 | st2@ (57,0x0f0a) park @0x0958
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0964 st3@ (1,0x4106) EMITTED
        DB 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x0969 | st3@ (40,0x0cad) park @0x0972
        DB 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 083h, 07fh; 0x0977
        DB 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 0c4h, 05eh, 006h; 0x0985
        DB 026h, 088h, 087h, 0e8h, 007h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0e8h, 007h, 000h; 0x0993
        DB 074h, 01bh, 06ah, 000h, 06ah, 005h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h; 0x09a1
        DB 0ffh, 077h, 012h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0f4h, 003h, 083h, 0c4h; 0x09af
        DB 008h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 016h, 000h, 01eh, 068h, 00ah, 00fh, 06ah; 0x09bd
        DB 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h, 0c4h, 01eh; 0x09cb
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 000h, 004h, 083h, 0c4h, 00ah, 06ah, 000h, 06ah, 001h; 0x09d9
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h, 0c4h, 01eh, 00ch; 0x09e7
        DB 04fh, 026h, 0ffh, 09fh, 0f4h, 003h, 083h, 0c4h, 008h, 0b8h, 001h, 000h, 08dh, 066h; 0x09f5
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                                                     ; 0x0a03
@Op18_0a08$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh                             ; 0x0a08 | st2@ (57,0x0f0a) park @0x0a09
        DB 0d8h, 033h, 0c0h                                                                  ; 0x0a11
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a14 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00eh, 083h, 0feh, 003h, 07ch, 071h, 083h, 0feh, 005h, 07fh, 06ch; 0x0a19
        DB 0c4h, 05eh, 006h, 026h, 089h, 0b7h, 0e6h, 007h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h; 0x0a27
        DB 016h, 000h, 06ah, 001h, 06ah, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h; 0x0a35
        DB 0ffh, 077h, 012h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0f4h, 003h, 083h, 0c4h; 0x0a43
        DB 008h, 08bh, 046h, 006h, 005h, 016h, 000h, 0ffh, 076h, 008h, 050h, 08dh, 044h, 0fdh; 0x0a51
        DB 050h, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h; 0x0a5f | st3@ (50,0x108c) park @0x0a69
        DB 083h, 0c4h, 00ah, 08bh, 046h, 006h, 005h, 016h, 000h, 0ffh, 076h, 008h, 050h, 06ah; 0x0a6d
        DB 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h, 0c4h, 01eh; 0x0a7b
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 000h, 004h, 083h, 0c4h, 00ah, 05eh, 01fh, 05dh, 04dh; 0x0a89
        DB 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h; 0x0a97 | st3@ (4,0x2908) park @0x0a98
        DB 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0eah, 0ffh, 000h, 000h, 000h, 000h, 000h; 0x0aa5 | st3@ (8,0x1a37) park @0x0aa6
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0dah, 0ffh, 000h, 000h, 000h, 000h, 000h; 0x0ab3 | st3@ (4,0x2908) park @0x0ab4
        DB 000h, 000h, 000h, 000h, 000h, 0bch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh; 0x0ac1 | st5@ (18,0x0a98) park @0x0ace
        DB 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h; 0x0acf
        DB 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh                 ; 0x0add | st5@ (18,0x0aa6) park @0x0ade; st2@ (57,0x0f0a) park @0x0ae9; st5@ (18,0x0ab4) park @0x0ae6
@Op18_0ae8$qnv:
        DB 0b8h, 0ffh, 0ffh                                                                 ; 0x0ae8
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 04ah, 000h                        ; 0x0aeb
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0af5 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0afa | st5@ (18,0x0ac2) park @0x0afe; st2@ (18,0x062e) park @0x0afb
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0b00 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0c8h, 006h, 000h, 066h, 06ah, 000h, 016h, 08dh, 046h, 0eeh, 050h      ; 0x0b05
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0b12 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0e8h, 007h, 000h, 00fh, 085h; 0x0b17
        DB 01eh, 001h, 0c4h, 05eh, 006h, 026h, 083h, 0bfh, 0e6h, 007h, 003h, 074h, 00dh, 0c4h; 0x0b25
        DB 05eh, 006h, 026h, 083h, 0bfh, 0e6h, 007h, 004h, 00fh, 085h, 006h, 001h, 0c4h, 01eh; 0x0b33
        DB 050h, 04fh, 066h, 026h, 08bh, 047h, 066h, 066h, 089h, 046h, 0b8h, 06ah, 049h      ; 0x0b41
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0b4e st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0ech, 089h, 046h, 0eah, 00bh, 0c2h, 074h, 02fh, 0c7h; 0x0b53
        DB 046h, 0c8h, 016h, 000h, 06ah, 000h, 06ah, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x0b61 | st3@ (12,0x0641) park @0x0b6a
        DB 0c4h, 002h, 052h, 050h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah                       ; 0x0b6f
        CALL   FAR PTR @Op10_025c$qnv                                                       ; 0x0b79 st3@ (10,0x25c) EMITTED
        DB 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h, 000h, 00dh, 0c7h, 046h, 0c8h, 00eh; 0x0b7e
        DB 000h, 0ebh, 000h, 08bh, 056h, 0ech, 08bh, 046h, 0eah, 089h, 056h, 0b6h, 089h, 046h; 0x0b8c
        DB 0b4h, 0ffh, 076h, 0b6h, 0ffh, 076h, 0b4h, 0c4h, 05eh, 0b4h, 026h, 0c4h, 01fh, 026h; 0x0b9a
        DB 0ffh, 05fh, 034h, 083h, 0c4h, 004h, 06ah, 000h, 06ah, 000h, 0c7h, 046h, 0c8h, 01eh; 0x0ba8
        DB 000h, 01eh, 068h, 03ch, 00fh, 016h, 08dh, 046h, 0dah, 050h                       ; 0x0bb6
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0bc0 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 046h, 0dah, 016h, 050h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h; 0x0bc5
        DB 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 06ah, 002h, 016h, 08dh; 0x0bd3 | st3@ (42,0x169b) park @0x0bd6
        DB 046h, 0dah, 050h                                                                  ; 0x0be1
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0be4 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 066h, 06ah, 0ffh, 0ffh, 076h, 0b6h, 0ffh, 076h, 0b4h, 0ffh, 076h; 0x0be9
        DB 0bah, 0ffh, 076h, 0b8h                                                            ; 0x0bf7
        CALL   FAR PTR @Op2_10f9$qnvt1ul                                                     ; 0x0bfb st3@ (2,0x10f9) EMITTED
        DB 083h, 0c4h, 00ch, 0ffh, 076h, 0b6h, 0ffh, 076h, 0b4h, 0c4h, 05eh, 0b4h, 026h, 0c4h; 0x0c00
        DB 01fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 004h, 0ffh, 076h, 0bah, 0ffh, 076h, 0b8h; 0x0c0e
        CALL   FAR PTR @Op2_109d$qnv                                                         ; 0x0c1c st3@ (2,0x109d) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 048h; 0x0c21
        DB 066h, 050h, 0ffh, 076h, 0b6h, 0ffh, 076h, 0b4h, 0ffh, 076h, 0bah, 0ffh, 076h, 0b8h; 0x0c2f
        CALL   FAR PTR @Op2_112f$qnv                                                         ; 0x0c3d st3@ (2,0x112f) EMITTED
        DB 083h, 0c4h, 00ch, 08bh, 046h, 006h, 005h, 016h, 000h, 0ffh, 076h, 008h, 050h, 016h; 0x0c42
        DB 08dh, 046h, 0eeh, 050h                                                           ; 0x0c50
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x0c54 st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 000h, 06ah, 000h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 036h; 0x0c59
        DB 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch; 0x0c67 | st3@ (42,0x169b) park @0x0c6e
        DB 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0e8h, 007h, 000h, 075h, 028h, 0c4h, 05eh, 006h; 0x0c75
        DB 026h, 083h, 0bfh, 0e6h, 007h, 003h, 074h, 00bh, 0c4h, 05eh, 006h, 026h, 083h, 0bfh; 0x0c83
        DB 0e6h, 007h, 004h, 075h, 012h, 06ah, 000h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h; 0x0c91
        DB 04fh                                                                             ; 0x0c9f
        CALL   FAR PTR @Op45_02ca$qnv                                                       ; 0x0ca0 st3@ (45,0x2ca) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                       ; 0x0ca5
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0caf st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 046h, 0bch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh; 0x0cb4
        DB 05dh, 04dh, 0cbh                                                                  ; 0x0cc2

SEG18C  ENDS
        END
