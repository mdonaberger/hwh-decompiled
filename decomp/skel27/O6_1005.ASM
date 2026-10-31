; O6_1005.ASM - MAIN16.DLL ord-6 cell [0x1005,0x1207) (514 B of 7219; seg 6 gid 0x1028, the 486-B fn [0x1005,0x11eb) + run [0x11eb,0x1207)).
; Segment md5 dcdf50143ece252c80ca3a5d1d84e88d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 22: st2 x1, st2+add x6, st3 x11, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG06C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG06C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1005 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op6_1005$qnv@0x1005


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op29_1963$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   @Op32_0b56$qnv:FAR
        EXTRN   @Op32_14bb$qnv:FAR
        EXTRN   @Op54_0d9c$qnv:FAR
        EXTRN   @Op6_1771$qnv:FAR

SEG06C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG06C

        PUBLIC  @Op6_1005$qnv

@Op6_1005$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 003h     ; 0x1005 | st2@ (57,0x02b4) park @0x1006
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1012 st3@ (1,0x4106) EMITTED
        DB 056h, 033h, 0f6h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 00ah, 066h, 026h, 08bh, 047h; 0x1017
        DB 023h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 00ah, 026h, 083h, 07fh, 014h, 003h, 075h; 0x1025
        DB 01ah, 0c4h, 05eh, 00ah, 066h, 026h, 0c7h, 047h, 01eh, 000h, 000h, 000h, 000h, 0c4h; 0x1033
        DB 05eh, 00ah, 066h, 026h, 0c7h, 047h, 01ah, 080h, 000h, 000h, 000h, 0ebh, 046h, 0ffh; 0x1041
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch, 026h, 0ffh; 0x104f
        DB 077h, 00ah                                                                       ; 0x105d
        CALL   FAR PTR @Op32_14bb$qnv                                                       ; 0x105f st3@ (32,0x14bb) EMITTED
        DB 083h, 0c4h, 008h, 066h, 08bh, 046h, 012h, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 00ah; 0x1064
        DB 066h, 08bh, 046h, 0f6h, 066h, 026h, 089h, 047h, 01ah, 0ffh, 076h, 00ch, 0ffh, 076h; 0x1072
        DB 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch, 026h, 0ffh, 077h, 00ah           ; 0x1080
        CALL   FAR PTR @Op32_0b56$qnv                                                       ; 0x108c st3@ (32,0xb56) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 01eh, 066h, 03bh, 046h; 0x1091
        DB 0fah, 07eh, 00ch, 01eh, 068h, 03eh, 003h                                         ; 0x109f
        CALL   FAR PTR @Op29_1963$qnv                                                        ; 0x10a6 st3@ (29,0x1963) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 00ah, 066h, 026h, 0ffh, 077h, 01eh, 06ah, 001h, 0c4h; 0x10ab
        DB 05eh, 006h, 026h, 0ffh, 077h, 00fh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 010h; 0x10b9
        DB 005h, 083h, 0c4h, 008h, 08bh, 0f0h, 00bh, 0f6h, 074h, 03fh, 066h, 06ah, 000h, 06ah; 0x10c7
        DB 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h; 0x10d5 | st5@ (6,0x185a) park @0x10de; st2@ (6,0x185a) park @0x10db
        DB 056h, 08bh, 046h, 006h, 005h, 011h, 000h, 0ffh, 076h, 008h, 050h, 016h, 08dh, 086h; 0x10e3
        DB 0e4h, 0feh, 050h                                                                 ; 0x10f1
        CALL   FAR PTR @Op54_0d9c$qnv                                                       ; 0x10f4 st3@ (54,0xd9c) EMITTED
        DB 083h, 0c4h, 00ah, 08dh, 086h, 0e4h, 0feh, 016h, 050h, 068h, 000h, 000h, 068h, 02ah; 0x10f9 | st2@ (6,0x182a) park @0x1103
        DB 018h                                                                             ; 0x1107
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x1108 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 01ah, 066h, 089h, 046h; 0x110d
        DB 0f2h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 01eh, 066h, 03bh, 046h, 0fah, 075h; 0x111b
        DB 004h, 066h, 0ffh, 046h, 0f2h, 066h, 08bh, 046h, 0f2h, 066h, 089h, 046h, 0eeh, 0ffh; 0x1129
        DB 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eeh, 050h, 0c4h, 05eh, 006h, 026h; 0x1137
        DB 0ffh, 077h, 00fh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 01ch, 005h, 083h, 0c4h; 0x1145
        DB 00ah, 08bh, 0f0h, 00bh, 0f6h, 074h, 03fh, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h; 0x1153
        DB 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 056h, 08bh, 046h; 0x1161 | st5@ (6,0x185a) park @0x1167; st2@ (6,0x185a) park @0x1164
        DB 006h, 005h, 011h, 000h, 0ffh, 076h, 008h, 050h, 016h, 08dh, 086h, 0dah, 0fdh, 050h; 0x116f
        CALL   FAR PTR @Op54_0d9c$qnv                                                       ; 0x117d st3@ (54,0xd9c) EMITTED
        DB 083h, 0c4h, 00ah, 08dh, 086h, 0dah, 0fdh, 016h, 050h, 068h, 000h, 000h, 068h, 02ah; 0x1182 | st2@ (6,0x182a) park @0x118c
        DB 018h                                                                             ; 0x1190
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x1191 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 066h, 08bh, 046h, 0eeh, 066h, 03bh, 046h, 0f2h, 074h, 040h, 066h; 0x1196
        DB 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh; 0x11a4 | st5@ (6,0x185a) park @0x11b0; st2@ (6,0x185a) park @0x11ad
        DB 066h, 06ah, 000h, 06ah, 0d9h, 08bh, 046h, 006h, 005h, 011h, 000h, 0ffh, 076h, 008h; 0x11b2
        DB 050h, 016h, 08dh, 086h, 0d0h, 0fch, 050h                                         ; 0x11c0
        CALL   FAR PTR @Op54_0d9c$qnv                                                       ; 0x11c7 st3@ (54,0xd9c) EMITTED
        DB 083h, 0c4h, 00ah, 08dh, 086h, 0d0h, 0fch, 016h, 050h, 068h, 000h, 000h, 068h, 02ah; 0x11cc | st2@ (6,0x182a) park @0x11d6
        DB 018h                                                                             ; 0x11da
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x11db st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                 ; 0x11e0
        DD     FAR PTR @Op6_1771$qnv                                                        ; 0x11eb st3@ (6,0x1771) EMITTED
        DB 004h, 000h, 0dch, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x11ef
        DB 0beh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh                       ; 0x11fd | st5@ (6,0x11eb) park @0x1205

SEG06C  ENDS
        END
