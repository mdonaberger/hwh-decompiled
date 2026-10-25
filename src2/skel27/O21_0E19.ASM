; O21_0E19.ASM - MAIN16.DLL ord-21 cell [0x0e19,0x0fb2) (409 B of 7044; seg 21 gid 0x10a0, the 3-fn chain [0x0e19..0x0f8e) (0e19/0e9c/0f04) + run [0x0f8e,0x0fb2)).
; Segment md5 7d2b556a3c592d1a538cb05751481ec6. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 22: st2 x4, st2+add x4, st3 x12, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG21C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG21C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0e19 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.
; MINTS 004-recw3b (fn=1, data=0, record-demand asserted):
;   @Op21_0e9c$qnv@0x0e9c


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op21_15b4$qnv:FAR
        EXTRN   @Op30_0c3a$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op9_09ac$qnv:FAR
        EXTRN   @Op9_0a50$qnv:FAR

SEG21C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG21C

        PUBLIC  @Op21_0e9c$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x0e19 | st2@ (57,0x1ace) park @0x0e1a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0e26 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0e2b | st5@ (21,0x0e03) park @0x0e2f; st2@ (21,0x0c40) park @0x0e2c
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0e31 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x0e36
        DB 0eeh, 050h                                                                        ; 0x0e44
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0e46 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x0e4b
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x0e59
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0e67
        DB 0eeh, 050h                                                                        ; 0x0e75
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0e77 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0e7c
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0e8a
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0e98
@Op21_0e9c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0e9c | st2@ (57,0x1ace) park @0x0e9d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ea8 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0ead
        DB 000h, 074h, 041h, 0c4h, 05eh, 006h                                                ; 0x0ebb
        MOV    WORD PTR ES:[BX+2], SEG @Op21_15b4$qnv                                        ; 0x0ec1 st2@ (21,0x15b4) EMITTED
        DB 026h, 0c7h                                                                        ; 0x0ec7
        DB 007h, 0bch, 015h, 0c4h, 05eh, 006h                                                ; 0x0ec9
        MOV    WORD PTR ES:[BX+1ah], SEG @Op21_15b4$qnv                                      ; 0x0ecf st2@ (21,0x15b4) EMITTED
        DB 026h, 0c7h                                                                        ; 0x0ed5
        DB 047h, 018h, 018h, 016h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0ed7
        CALL   FAR PTR @Op9_0a50$qnv                                                         ; 0x0ee3 st3@ (9,0xa50) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x0ee8
        DB 006h                                                                              ; 0x0ef6
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0ef7 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0efc | st2@ (57,0x1ace) park @0x0f05
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x0f0a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f10 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 049h                              ; 0x0f15
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0f1e st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 04eh      ; 0x0f23
        CALL   FAR PTR @Op30_0c3a$qnv                                                        ; 0x0f30 st3@ (30,0xc3a) EMITTED
        DB 066h, 098h, 066h, 050h, 06ah, 010h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h; 0x0f35
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x0f43
        CALL   FAR PTR @Op9_09ac$qnv                                                         ; 0x0f47 st3@ (9,0x9ac) EMITTED
        DB 083h, 0c4h, 00eh, 0c4h, 05eh, 006h                                                ; 0x0f4c
        MOV    WORD PTR ES:[BX+2], SEG @Op21_15b4$qnv                                        ; 0x0f52 st2@ (21,0x15b4) EMITTED
        DB 026h, 0c7h                                                                        ; 0x0f58
        DB 007h, 0bch, 015h, 0c4h, 05eh, 006h                                                ; 0x0f5a
        MOV    WORD PTR ES:[BX+1ah], SEG @Op21_15b4$qnv                                      ; 0x0f60 st2@ (21,0x15b4) EMITTED
        DB 026h, 0c7h                                                                        ; 0x0f66
        DB 047h, 018h, 018h, 016h, 0c4h, 05eh, 006h, 08ah, 046h, 00eh, 026h, 088h, 047h, 048h; 0x0f68
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 042h, 001h, 066h, 036h, 0ffh, 006h, 010h, 000h; 0x0f76
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h; 0x0f84 | st3@ (8,0x1b05) park @0x0f8e
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0f92
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0fa0
        DB 000h, 000h, 0ffh, 0ffh                                                            ; 0x0fae | st5@ (21,0x0f8e) park @0x0fb0

SEG21C  ENDS
        END
