; O19_103C.ASM - MAIN16.DLL ord-19 cell [0x103c,0x1219) (477 B of 6169; seg 19 gid 0x1090, the 5-fn chain [0x103c..0x1219) (103c/1073/10cc/1102/111a)).
; Segment md5 42857ce4f08669c7e2bd4d4cc360fb36. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 24: st2 x5, st2+add x4, st3 x14, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG19C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG19C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x103c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op19_103c$qnv@0x103c, @Op19_1073$qnv@0x1073


        .286

        EXTRN   @Op1_2c65$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op54_0eeb$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   @Op45_09f7$qnv:FAR
        EXTRN   @Op9_0ab8$qnv:FAR

SEG19C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG19C

        PUBLIC  @Op19_103c$qnv, @Op19_1073$qnv

@Op19_103c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x103c | st2@ (57,0x12fe) park @0x103d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1048 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 048h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h; 0x104d
        DB 026h, 0ffh, 077h, 044h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh           ; 0x105b
        CALL   FAR PTR @Op45_09f7$qnv                                                       ; 0x1067 st3@ (45,0x9f7) EMITTED
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh                                         ; 0x106c
@Op19_1073$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h                                                           ; 0x1073 | st2@ (57,0x12fe) park @0x1074
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x1077
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x107f st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 048h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h; 0x1084
        DB 026h, 0ffh, 077h, 044h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh           ; 0x1092
        CALL   FAR PTR @Op45_09f7$qnv                                                       ; 0x109e st3@ (45,0x9f7) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 048h, 0c4h, 05eh, 006h, 026h; 0x10a3
        DB 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h; 0x10b1
        DB 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh, 0b8h; 0x10bf | st3@ (44,0x2bf7) park @0x10c1
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                 ; 0x10cd | st2@ (57,0x12fe) park @0x10cd
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x10d8 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 044h, 066h, 03bh, 046h, 00ah, 075h, 011h; 0x10dd
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 048h, 03bh, 046h, 00eh, 075h, 005h, 0b8h, 001h; 0x10eb
        DB 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h; 0x10f9 | st2@ (57,0x12fe) park @0x1103
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                          ; 0x1107
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x110e st3@ (1,0x4106) EMITTED
        DB 0b8h, 002h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x1113 | st2@ (57,0x12fe) park @0x111b
        DB 01eh, 08eh, 0d8h, 0b8h, 00eh, 000h                                                ; 0x1121
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1127 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 04ah                              ; 0x112c
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x1135 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 0bdh; 0x113a
        DB 000h, 00eh, 0e8h, 0b5h, 0ffh, 066h, 098h, 066h, 050h, 06ah, 013h, 0ffh, 076h, 008h; 0x1148
        DB 0ffh, 076h, 006h                                                                 ; 0x1156
        CALL   FAR PTR @Op9_0ab8$qnv                                                        ; 0x1159 st3@ (9,0xab8) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x115e | st2@ (19,0x1247) park @0x1168
        DB 007h, 04fh, 012h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h; 0x116c | st2@ (19,0x1247) park @0x1176
        DB 047h, 018h, 0abh, 012h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 008h, 066h, 089h; 0x117a
        DB 046h, 0f2h, 016h, 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h, 0f8h, 050h, 016h, 08dh; 0x1188
        DB 046h, 0fah, 050h, 01eh, 068h, 024h, 013h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h     ; 0x1196
        CALL   FAR PTR @Op1_2c65$qnv                                                         ; 0x11a3 st3@ (1,0x2c65) EMITTED
        DB 083h, 0c4h, 014h, 089h, 046h, 0fch, 083h, 07eh, 0fch, 003h, 074h, 032h, 066h, 06ah; 0x11a8
        DB 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h; 0x11b6 | st5@ (8,0x1a05) park @0x11c1; st2@ (8,0x1a05) park @0x11be
        DB 06ah, 000h, 016h, 08dh, 046h, 0f0h, 050h                                          ; 0x11c4
        CALL   FAR PTR @Op54_0eeb$qnv                                                        ; 0x11cb st3@ (54,0xeeb) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 046h, 0f0h, 016h, 050h, 068h, 000h, 000h, 068h, 0d1h, 019h; 0x11d0 | st2@ (8,0x19d1) park @0x11d9
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x11de st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 0c4h, 05eh, 006h, 08bh, 046h, 0f6h, 026h, 089h, 047h, 048h, 0ffh; 0x11e3
        DB 076h, 0f8h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h; 0x11f1 | st3@ (12,0x0641) park @0x11f4
        DB 089h, 057h, 046h, 026h, 089h, 047h, 044h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh; 0x11ff
        DB 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh            ; 0x120d

SEG19C  ENDS
        END
