; O18_0F01.ASM - MAIN16.DLL ord-18 cell [0x0f01,0x1162) (609 B of 7962; seg 18 gid 0x1088, the 4-fn chain [0x0f01..0x1162) (0f01/0f84/1082/10ee)).
; Segment md5 e4133980c8da009cce8bf5fd64226851. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 22: st2 x5, st2+add x2, st3 x14, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG18C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG18C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0f01 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op18_1082$qnv@0x1082, @Op18_10ee$qnv@0x10ee


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   _sprintf:FAR
        EXTRN   @Op7_025c$qnv:FAR
        EXTRN   @Op7_0303$qnv:FAR

SEG18C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG18C

        PUBLIC  @Op18_1082$qnv, @Op18_10ee$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x0f01 | st2@ (57,0x0f3e) park @0x0f02
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f0e st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0f13 | st5@ (18,0x0eeb) park @0x0f17; st2@ (18,0x0d28) park @0x0f14
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0f19 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x0f1e
        DB 0eeh, 050h                                                                        ; 0x0f2c
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0f2e st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x0f33
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x0f41
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0f4f
        DB 0eeh, 050h                                                                        ; 0x0f5d
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0f5f st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0f64
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0f72
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0f80 | st2@ (57,0x0f3e) park @0x0f85
        DB 033h, 0c0h                                                                        ; 0x0f8e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f90 st3@ (1,0x4106) EMITTED
        DB 056h, 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 01ch                        ; 0x0f95
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0f9f st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 0beh; 0x0fa4
        DB 000h, 06ah, 0ffh, 06ah, 002h, 06ah, 001h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh; 0x0fb2
        DB 076h, 006h                                                                       ; 0x0fc0
        CALL   FAR PTR @Op7_025c$qnv                                                        ; 0x0fc2 st3@ (7,0x25c) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0fc7 | st2@ (18,0x118c) park @0x0fd1
        DB 007h, 094h, 011h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h, 03dh, 0ceh, 000h, 074h; 0x0fd5
        DB 007h, 03dh, 0cfh, 000h, 074h, 016h, 0ebh, 028h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h; 0x0fe3
        DB 006h, 018h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 008h, 00dh, 000h, 0ebh, 014h; 0x0ff1
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 006h, 0e0h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h; 0x0fff
        DB 047h, 008h, 02fh, 001h, 0ebh, 000h, 0c4h, 05eh, 006h, 08bh, 046h, 010h, 026h, 089h; 0x100d
        DB 047h, 016h, 068h, 000h, 004h                                                     ; 0x101b
        CALL   FAR PTR @Op1_4080$qnv                                                         ; 0x1020 st3@ (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 01ah, 026h, 089h, 047h, 018h; 0x1025
        DB 066h, 083h, 07eh, 00ch, 000h, 074h, 02ah, 033h, 0f6h, 0ebh, 015h, 0c4h, 05eh, 00ch; 0x1033
        DB 003h, 0deh, 026h, 08ah, 007h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 018h, 003h, 0deh; 0x1041
        DB 026h, 088h, 007h, 046h, 081h, 0feh, 0ffh, 000h, 07dh, 00bh, 0c4h, 05eh, 00ch, 003h; 0x104f
        DB 0deh, 026h, 080h, 03fh, 000h, 075h, 0dah, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 018h; 0x105d
        DB 003h, 0deh, 026h, 0c6h, 007h, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h; 0x106b
        DB 008h, 08bh, 046h, 006h, 05eh, 01fh, 05dh, 04dh, 0cbh                             ; 0x1079
@Op18_1082$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h                                                     ; 0x1082 | st2@ (57,0x0f3e) park @0x1083
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                          ; 0x1087
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x108e st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x1093
        DB 000h, 074h, 045h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x10a1 | st2@ (18,0x118c) park @0x10ab
        DB 007h, 094h, 011h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01ah, 026h, 0ffh, 077h, 018h; 0x10af
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x10bd st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                 ; 0x10c2
        CALL   FAR PTR @Op7_0303$qnv                                                        ; 0x10cd st3@ (7,0x303) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x10d2
        DB 006h                                                                             ; 0x10e0
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x10e1 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x10e6
@Op18_10ee$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x10ee | st2@ (57,0x0f3e) park @0x10ef
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h                                          ; 0x10f4
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x10fb st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 01eh, 068h, 03eh, 00fh, 016h, 08dh, 046h; 0x1100
        DB 0f6h, 050h                                                                        ; 0x110e
        CALL   FAR PTR _sprintf                                                              ; 0x1110 st3@ (1,0x2bdf) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h, 03dh, 0ceh, 000h, 074h; 0x1115
        DB 007h, 03dh, 0cfh, 000h, 074h, 009h, 0ebh, 02dh, 016h, 08dh, 046h, 0f6h, 050h, 0ebh; 0x1123
        DB 00bh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01ah, 026h, 0ffh, 077h, 018h, 06ah, 002h; 0x1131
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h, 0c4h, 01eh, 00ch; 0x113f
        DB 04fh, 026h, 0ffh, 09fh, 000h, 004h, 083h, 0c4h, 00ah, 0ebh, 000h, 0b8h, 001h, 000h; 0x114d
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                          ; 0x115b

SEG18C  ENDS
        END
