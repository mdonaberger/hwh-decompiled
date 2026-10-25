; O33_086B.ASM - MAIN16.DLL ord-33 cell [0x086b,0x0ac5) (602 B of 7496; seg 33 gid 0x1100, the 4-fn chain [0x086b..0x0ac5) (086b/08ee/0970/09f1)).
; Segment md5 70c9bfd28c5d425107145d9e2e3cddb5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 33: st2 x5, st2+add x2, st3 x25, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG33C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's SEG33C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x086b ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.
; MINTS 004-recw3b (fn=2, data=0, record-demand asserted):
;   @Op33_0970$qnv@0x0970, @Op33_09f1$qnv@0x09f1


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op33_0c48$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_10a6$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op7_0ca8$qnv:FAR
        EXTRN   @Op7_0d36$qnv:FAR
        EXTRN   @Op7_0da3$qnv:FAR
        EXTRN   @Op7_0dcf$qnv:FAR
        EXTRN   @Op7_0e5e$qnv:FAR
        EXTRN   @Op7_0f37$qnv:FAR

SEG33C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG33C

        PUBLIC  @Op33_0970$qnv, @Op33_09f1$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x086b | st2@ (57,0x22bc) park @0x086c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0878 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x087d | st5@ (33,0x0855) park @0x0881; st2@ (33,0x0692) park @0x087e
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0883 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x0888
        DB 0eeh, 050h                                                                        ; 0x0896
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0898 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x089d
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x08ab
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x08b9
        DB 0eeh, 050h                                                                        ; 0x08c7
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x08c9 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x08ce
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x08dc
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x08ea | st2@ (57,0x22bc) park @0x08ef
        DB 033h, 0c0h                                                                        ; 0x08f8
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x08fa st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 042h                              ; 0x08ff
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0908 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 046h, 0ffh; 0x090d
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x091b
        CALL   FAR PTR @Op7_0ca8$qnv                                                         ; 0x0920 st3@ (7,0xca8) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h                                                ; 0x0925
        MOV    WORD PTR ES:[BX+2], SEG @Op33_0c48$qnv                                        ; 0x092b st2@ (33,0xc48) EMITTED
        DB 026h, 0c7h                                                                        ; 0x0931
        DB 007h, 050h, 00ch, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 01eh, 000h, 0ffh, 076h; 0x0933
        DB 008h, 050h                                                                        ; 0x0941
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0943 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 02eh, 000h, 0ffh, 076h; 0x0948
        DB 008h, 050h                                                                        ; 0x0956
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0958 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x095d
        DB 006h, 01fh, 05dh, 04dh, 0cbh                                                      ; 0x096b
@Op33_0970$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0970 | st2@ (57,0x22bc) park @0x0971
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x097c st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0981
        DB 000h, 074h, 05ah, 0c4h, 05eh, 006h                                                ; 0x098f
        MOV    WORD PTR ES:[BX+2], SEG @Op33_0c48$qnv                                        ; 0x0995 st2@ (33,0xc48) EMITTED
        DB 026h, 0c7h                                                                        ; 0x099b
        DB 007h, 050h, 00ch, 06ah, 002h, 08bh, 046h, 006h, 005h, 02eh, 000h, 0ffh, 076h, 008h; 0x099d
        DB 050h                                                                              ; 0x09ab
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x09ac st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 01eh, 000h, 0ffh, 076h, 008h; 0x09b1
        DB 050h                                                                              ; 0x09bf
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x09c0 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x09c5
        CALL   FAR PTR @Op7_0d36$qnv                                                         ; 0x09d0 st3@ (7,0xd36) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x09d5
        DB 006h                                                                              ; 0x09e3
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x09e4 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x09e9
@Op33_09f1$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x09f1 | st2@ (57,0x22bc) park @0x09f2
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x09fd st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 089h, 077h, 008h, 06ah, 000h, 066h; 0x0a02
        DB 0ffh, 076h, 00ch, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                        ; 0x0a10
        CALL   FAR PTR @Op7_0dcf$qnv                                                         ; 0x0a1a st3@ (7,0xdcf) EMITTED
        DB 083h, 0c4h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x0a1f
        CALL   FAR PTR @Op7_0f37$qnv                                                         ; 0x0a28 st3@ (7,0xf37) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h, 08bh, 046h, 006h, 005h, 00eh, 000h, 0ffh, 076h, 008h; 0x0a2d
        DB 050h                                                                              ; 0x0a3b
        CALL   FAR PTR @Op34_10a6$qnv                                                        ; 0x0a3c st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x0a41
        CALL   FAR PTR @Op7_0f37$qnv                                                         ; 0x0a4a st3@ (7,0xf37) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h, 08bh, 046h, 006h, 005h, 01eh, 000h, 0ffh, 076h, 008h; 0x0a4f
        DB 050h                                                                              ; 0x0a5d
        CALL   FAR PTR @Op34_10a6$qnv                                                        ; 0x0a5e st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x0a63
        CALL   FAR PTR @Op7_0f37$qnv                                                         ; 0x0a6c st3@ (7,0xf37) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h, 08bh, 046h, 006h, 005h, 02eh, 000h, 0ffh, 076h, 008h; 0x0a71
        DB 050h                                                                              ; 0x0a7f
        CALL   FAR PTR @Op34_10a6$qnv                                                        ; 0x0a80 st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x0a85
        CALL   FAR PTR @Op7_0e5e$qnv                                                         ; 0x0a8e st3@ (7,0xe5e) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 03eh, 0ffh, 076h, 008h, 0ffh; 0x0a93
        DB 076h, 006h                                                                        ; 0x0aa1
        CALL   FAR PTR @Op7_0e5e$qnv                                                         ; 0x0aa3 st3@ (7,0xe5e) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 040h, 0ffh, 076h, 008h, 0ffh; 0x0aa8
        DB 076h, 006h                                                                        ; 0x0ab6
        CALL   FAR PTR @Op7_0da3$qnv                                                         ; 0x0ab8 st3@ (7,0xda3) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x0abd

SEG33C  ENDS
        END
