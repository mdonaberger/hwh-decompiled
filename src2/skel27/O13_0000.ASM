; O13_0000.ASM - MAIN16.DLL ord-13 cell [0x0000,0x023e) (574 B of 7355; seg 13 gid 0x1060, fn [0x0000,0x00a4) + run [0x00a4,0x00c8) + the 2-fn chain [0x00c8..0x021a) (00c8/0186) + run [0x021a,0x023e)).
; Segment md5 60b82c4f479b3c06838d8dfae787a4b1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 23: st2 x4, st2+add x3, st3 x13, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG13C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG13C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0000 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op13_0000$qnv@0x0000, @Op13_00c8$qnv@0x00c8


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR

SEG13C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG13C

        PUBLIC  @Op13_0000$qnv, @Op13_00c8$qnv

@Op13_0000$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h     ; 0x0000 | st2@ (57,0x0794) park @0x0001
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x000d st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 08bh, 076h, 00eh, 08bh, 07eh, 010h, 066h, 083h, 07eh, 006h, 000h, 075h; 0x0012
        DB 014h, 06ah, 015h                                                                  ; 0x0020
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0023 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 05ah, 0ffh; 0x0028
        DB 076h, 01ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0ffh, 076h, 012h; 0x0036
        DB 057h, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x0044 | st3@ (12,0x1834) park @0x004d
        DB 0c4h, 012h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h; 0x0052 | st2@ (13,0x060c) park @0x005b
        DB 014h, 006h, 089h, 076h, 0fch, 089h, 07eh, 0fah, 0ffh, 076h, 01ah, 0ffh, 076h, 018h; 0x0060
        DB 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 0fah, 0ffh; 0x006e
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h; 0x007c
        DB 0b2h, 001h, 083h, 0c4h, 016h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h; 0x008a
        DB 08bh, 046h, 006h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh; 0x0098 | st3@ (4,0x295d) park @0x00a4
        DB 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x00a6
        DB 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h; 0x00b4
        DB 005h, 000h, 0ffh, 0ffh, 0ffh, 0ffh                                               ; 0x00c2
@Op13_00c8$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh                                   ; 0x00c8 | st2@ (57,0x0794) park @0x00c9; st5@ (13,0x00a4) park @0x00c6
        DB 08eh, 0d8h, 0b8h, 022h, 000h                                                      ; 0x00d0
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x00d5 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                        ; 0x00da | st2@ (13,0x0000) park @0x00df; st5@ (13,0x00b2) park @0x00e2
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x00e4 st3@ (55,0x0) EMITTED
        DB 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 00fh, 084h, 07fh; 0x00e9
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 014h; 0x00f7 | st2@ (13,0x060c) park @0x00ff
        DB 006h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00ah, 066h, 089h, 046h, 0fah, 066h; 0x0105
        DB 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah; 0x0113
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x0121 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x0126
        DB 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh; 0x0134
        DB 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h; 0x0142
        DB 000h, 0ebh, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh; 0x0150 | st3@ (12,0x1916) park @0x015c
        DB 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x015e
        DB 0ffh, 076h, 006h                                                                  ; 0x016c
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x016f st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 05eh, 08dh, 066h, 0feh; 0x0174
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0182 | st2@ (57,0x0794) park @0x0187
        DB 033h, 0c0h                                                                        ; 0x0190
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0192 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 08bh, 076h, 012h, 08bh, 07eh, 014h, 066h, 083h, 07eh, 006h, 000h, 075h; 0x0197
        DB 014h, 06ah, 015h                                                                  ; 0x01a5
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x01a8 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 04eh, 0ffh; 0x01ad
        DB 076h, 01ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 057h, 056h, 066h, 0ffh, 076h, 00eh; 0x01bb
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 012h; 0x01c9 | st3@ (12,0x1986) park @0x01d0
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 014h, 006h; 0x01d7 | st2@ (13,0x060c) park @0x01de
        DB 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 057h, 056h, 066h, 0ffh, 076h; 0x01e5
        DB 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h; 0x01f3
        DB 00eh, 0e8h, 039h, 000h, 083h, 0c4h, 016h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh; 0x0201
        DB 056h, 008h, 08bh, 046h, 006h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h; 0x020f | st3@ (4,0x295d) park @0x021a
        DB 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x021d
        DB 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h; 0x022b
        DB 000h, 000h, 000h, 0ffh, 0ffh                                                      ; 0x0239 | st5@ (13,0x021a) park @0x023c

SEG13C  ENDS
        END
