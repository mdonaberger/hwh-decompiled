; O6_0DCB.ASM - MAIN16.DLL ord-6 cell [0x0dcb,0x1005) (570 B of 7219; seg 6 gid 0x1028, fns [0x0dcb,0x0e3e)/[0x0e3e,0x0e97)/[0x0e97,0x0fdd)/[0x0fdd,0x1005)).
; Segment md5 dcdf50143ece252c80ca3a5d1d84e88d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 27: st2 x4, st2+add x6, st3 x14, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG06C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG06C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0dcb ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op6_0e3e$qnv@0x0e3e, @Op6_0e97$qnv@0x0e97
; MINTS 004-recw3b (fn=2, data=0, record-demand asserted):
;   @Op6_0dcb$qnv@0x0dcb, @Op6_0fdd$qnv@0x0fdd



        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op29_1a6d$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   @Op25_136d$qnv:FAR
        EXTRN   @Op32_07d1$qnv:FAR
        EXTRN   @Op32_1736$qnv:FAR
        EXTRN   @Op54_0d36$qnv:FAR

SEG06C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG06C

        PUBLIC  @Op6_0e3e$qnv, @Op6_0e97$qnv
        PUBLIC  @Op6_0dcb$qnv, @Op6_0fdd$qnv

@Op6_0dcb$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0dcb | st2@ (57,0x02b4) park @0x0dcc
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0dd7 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h; 0x0ddc
        DB 01eh, 0fbh, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 00eh, 001h, 0ffh; 0x0dea
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 025h, 0f9h, 083h, 0c4h, 004h, 0c4h, 05eh; 0x0df8
        DB 006h, 026h, 089h, 057h, 008h, 026h, 089h, 047h, 006h, 0ffh, 076h, 008h, 0ffh, 076h; 0x0e06
        DB 006h, 00eh, 0e8h, 0b4h, 0f9h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 057h; 0x0e14
        DB 00ch, 026h, 089h, 047h, 00ah, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 026h, 08bh; 0x0e22
        DB 047h, 017h, 0c4h, 05eh, 006h, 026h, 089h, 087h, 017h, 001h, 01fh, 05dh, 04dh, 0cbh; 0x0e30
@Op6_0e3e$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h     ; 0x0e3e | st2@ (57,0x02b4) park @0x0e3f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0e4b st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch, 026h; 0x0e50
        DB 0ffh, 077h, 00ah                                                                 ; 0x0e5e
        CALL   FAR PTR @Op32_07d1$qnv                                                       ; 0x0e61 st3@ (32,0x7d1) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h; 0x0e66
        DB 075h, 00ch, 01eh, 068h, 017h, 003h                                               ; 0x0e74
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x0e7a st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah                             ; 0x0e7f
        CALL   FAR PTR @Op25_136d$qnv                                                       ; 0x0e88 st3@ (25,0x136d) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                       ; 0x0e8d
@Op6_0e97$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h                                                           ; 0x0e97 | st2@ (57,0x02b4) park @0x0e98
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h, 003h                              ; 0x0e9b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ea4 st3@ (1,0x4106) EMITTED
        DB 056h, 033h, 0f6h, 0c4h, 05eh, 00ah, 066h, 026h, 0ffh, 077h, 01eh, 06ah, 001h, 0c4h; 0x0ea9
        DB 05eh, 006h, 026h, 0ffh, 077h, 00fh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 010h; 0x0eb7
        DB 005h, 083h, 0c4h, 008h, 08bh, 0f0h, 00bh, 0f6h, 074h, 03fh, 066h, 06ah, 000h, 06ah; 0x0ec5
        DB 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h; 0x0ed3 | st5@ (6,0x17e5) park @0x0edc; st2@ (6,0x17e5) park @0x0ed9
        DB 056h, 08bh, 046h, 006h, 005h, 011h, 000h, 0ffh, 076h, 008h, 050h, 016h, 08dh, 086h; 0x0ee1
        DB 0f0h, 0feh, 050h                                                                 ; 0x0eef
        CALL   FAR PTR @Op54_0d36$qnv                                                       ; 0x0ef2 st3@ (54,0xd36) EMITTED
        DB 083h, 0c4h, 00ah, 08dh, 086h, 0f0h, 0feh, 016h, 050h, 068h, 000h, 000h, 068h, 0b5h; 0x0ef7 | st2@ (6,0x17b5) park @0x0f01
        DB 017h                                                                             ; 0x0f05
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x0f06 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 01ah, 066h, 089h, 046h; 0x0f0b
        DB 0fah, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0fah, 050h, 0c4h, 05eh; 0x0f19
        DB 006h, 026h, 0ffh, 077h, 00fh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 018h, 005h; 0x0f27
        DB 083h, 0c4h, 00ah, 08bh, 0f0h, 00bh, 0f6h, 074h, 03fh, 066h, 06ah, 000h, 06ah, 000h; 0x0f35
        DB 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 056h; 0x0f43 | st5@ (6,0x17e5) park @0x0f4b; st2@ (6,0x17e5) park @0x0f48
        DB 08bh, 046h, 006h, 005h, 011h, 000h, 0ffh, 076h, 008h, 050h, 016h, 08dh, 086h, 0e6h; 0x0f51
        DB 0fdh, 050h                                                                       ; 0x0f5f
        CALL   FAR PTR @Op54_0d36$qnv                                                       ; 0x0f61 st3@ (54,0xd36) EMITTED
        DB 083h, 0c4h, 00ah, 08dh, 086h, 0e6h, 0fdh, 016h, 050h, 068h, 000h, 000h, 068h, 0b5h; 0x0f66 | st2@ (6,0x17b5) park @0x0f70
        DB 017h                                                                             ; 0x0f74
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x0f75 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 01ah, 066h, 03bh, 046h; 0x0f7a
        DB 0fah, 074h, 040h, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h; 0x0f88 | st2@ (6,0x17e5) park @0x0f95
        DB 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 06ah, 0d9h, 08bh, 046h, 006h, 005h, 011h; 0x0f96 | st5@ (6,0x17e5) park @0x0f98
        DB 000h, 0ffh, 076h, 008h, 050h, 016h, 08dh, 086h, 0dch, 0fch, 050h                 ; 0x0fa4
        CALL   FAR PTR @Op54_0d36$qnv                                                       ; 0x0faf st3@ (54,0xd36) EMITTED
        DB 083h, 0c4h, 00ah, 08dh, 086h, 0dch, 0fch, 016h, 050h, 068h, 000h, 000h, 068h, 0b5h; 0x0fb4 | st2@ (6,0x17b5) park @0x0fbe
        DB 017h                                                                             ; 0x0fc2
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x0fc3 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 0c4h, 05eh, 00eh, 003h, 05eh, 0fah, 026h, 0c6h, 007h, 000h, 05eh; 0x0fc8
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                         ; 0x0fd6
@Op6_0fdd$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                         ; 0x0fdd | st2@ (57,0x02b4) park @0x0fde
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0fe4
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0fe9 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch, 026h, 0ffh, 077h, 00ah                 ; 0x0fee
        CALL   FAR PTR @Op32_1736$qnv                                                       ; 0x0ff9 st3@ (32,0x1736) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x0ffe

SEG06C  ENDS
        END
