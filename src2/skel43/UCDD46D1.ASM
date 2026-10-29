; UCDD46D1.ASM - UNLOCK.EXE ord-14 cell [0x3cdd,0x46d1) (2548 B of 26256; seg 14 gid 0x1068, census band).
; NEAR TWIN (measured this session): fixup tables identical (272/272); data differs at SEVEN per-binary immediate sites (14 B in 7 clusters of 2 B: [0x19c7,0x19c9) H=44 61 U=2c 58; [0x65e0,0x65e2) H=48 61 U=30 58; [0x65e4,0x65e6) same pair; [0x65ee,0x65f0) H=50 61 U=38 58; [0x65f2,0x65f4) H=4c 61 U=34 58; [0x65f7,0x65f9) H=54 61 U=3c 58; [0x6600,0x6602) H=58 61 U=40 58) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 57 fns (1E-class) 11,715 B + 36 runs 14,541 B = 26,256 checksum-true (both binaries, identical span tables); 272 fixups by-tgt 1:90 13:15 16:6 25:7 28:24 7:36 d:18 e:72 f:4; by-stype st2 19 / st3 216 / st5 37; 182 far-call sites.
; zone md5 41c260a1153f0f357d3ceaa3b51f606a fixups 39 span 2548 B
; DEBT CLASSES: st3 -> (13,{690f,6944,69cb,6a59}) + (22,03b1) neighbor providers (NEW EXT43 scaffold mints); (7,*)(15,*)(19,*)(22,03dd)(37,0ddd)(37,103c)(40,*)(1,*) real providers (landed); st2 (14,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C group in both EXE RSPs target-offset order (the S43PA4 split: SEG11C..SEG13C cushions S43PA4A slot between the SEG10C/SEG14C bands); BYTE SEGDEF at the 0x3cdd start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w2, org run 20261024-0252, lane ExeW2. PARKED UNWIRED.

        .286

        EXTRN   @Op19_0860$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op37_103c$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op7_081d$qnv:FAR
        EXTRN   @Op7_0ed2$qnv:FAR
        EXTRN   @Op13_690f$qnv:FAR
        EXTRN   @Op14_0000$qnv:FAR
        EXTRN   @Op14_660a$qnv:FAR

        PUBLIC  @Op14_40b3$qnv
        PUBLIC  @Op14_40c1$qnv
        PUBLIC  @Op14_42a9$qnv
        PUBLIC  @Op14_42b7$qnv
        PUBLIC  @Op14_42cd$qnv
        PUBLIC  @Op14_44fb$qnv
        PUBLIC  @Op14_4671$qnv
        PUBLIC  @Op14_467f$qnv
        PUBLIC  @Op14_468d$qnv
        PUBLIC  @Op14_469b$qnv
SEG14C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG14C

FN3cdd:
        DB 08ch, 0d0h, 090h                            ; 0x3cdd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 036h, 000h ; 0x3ce0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3cea 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x3cef
        DB 0b8h ; 0x3cf0
        DB      0ffh, 0ffh              ; 0x3cf1 +st2 -> (14,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op14_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x3cf3
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x3cf6 9a +st3 -> (40,0x0000) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h                ; 0x3cfb
        DB 006h, 00eh, 0e8h, 0a2h, 0d1h, 083h, 0c4h, 004h, 089h, 056h, 0dah, 089h, 046h, 0d8h, 0c4h, 05eh ; 0x3d00; e8 -> 0x0ea7 cross-cell
        DB 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 02bh, 046h, 00ah, 066h, 040h, 066h, 050h ; 0x3d10
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x3d1e 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0d8h, 026h, 089h, 057h, 045h, 026h, 089h, 047h ; 0x3d23
        DB 043h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 02bh, 046h, 00ah, 066h, 083h, 0f8h ; 0x3d30
        DB 000h, 07eh, 036h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 02bh, 046h, 00ah, 066h ; 0x3d40
        DB 050h, 0c4h, 05eh, 0d8h, 026h, 0c4h, 05fh, 043h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 0c4h ; 0x3d50
        DB 05eh, 006h, 026h, 0c4h, 05fh, 043h, 026h, 08bh, 007h, 003h, 046h, 00ah, 026h, 0ffh, 077h, 002h ; 0x3d60
        DB 050h                                        ; 0x3d70
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x3d71 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 0d8h, 026h, 0c4h, 05fh, 043h ; 0x3d76
        DB 026h, 0c4h, 01fh, 006h, 0c4h, 076h, 006h, 026h, 08bh, 044h, 01dh, 02bh, 046h, 00ah, 003h, 0d8h ; 0x3d80
        DB 007h, 026h, 0c6h, 007h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 02bh, 046h ; 0x3d90
        DB 00ah, 066h, 050h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 00eh, 0e8h, 00bh, 0dah, 083h, 0c4h, 008h ; 0x3da0; e8 -> 0x17b8 cross-cell
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0fah, 0d9h, 083h, 0c4h ; 0x3db0; e8 -> 0x17b8 cross-cell
        DB 008h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 031h, 000h, 00fh, 084h, 0c7h, 000h, 06ah, 018h ; 0x3dc0
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x3dd0 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h ; 0x3dd5
        DB 00fh, 084h, 082h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 066h, 08bh, 046h, 0fah, 066h, 089h, 046h ; 0x3de0; e8 -> 0x3df7 intra-cell
        DB 0d4h, 066h, 083h, 07eh, 0d4h, 000h, 074h, 008h, 08bh, 056h, 0d6h, 08bh, 046h, 0d4h, 0ebh, 010h ; 0x3df0
        DB 06ah, 018h                                  ; 0x3e00
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x3e02 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0d6h, 089h, 046h, 0d4h ; 0x3e07
        DB 00bh, 0c2h, 074h, 045h, 0c4h, 05eh, 0d4h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 026h, 089h ; 0x3e10
        DB 047h, 004h, 0c4h, 05eh, 0d4h, 066h, 026h, 089h, 007h, 0c4h, 05eh, 0d4h, 066h, 0b8h, 0f0h, 0d8h ; 0x3e20
        DB 0ffh, 0ffh, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 0d4h, 066h, 026h, 089h, 047h, 008h, 0c4h ; 0x3e30
        DB 05eh, 0d4h, 066h, 026h, 0c7h, 047h, 010h, 0f0h, 0d8h, 0ffh, 0ffh, 0c4h, 05eh, 0d4h, 066h, 026h ; 0x3e40
        DB 0c7h, 047h, 014h, 0f0h, 0d8h, 0ffh, 0ffh, 0ebh, 000h, 08bh, 056h, 0d6h, 08bh, 046h, 0d4h, 0c7h ; 0x3e50
        DB 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 0c4h, 05eh, 0d8h, 026h ; 0x3e60; e8 -> 0x3e6a intra-cell
        DB 089h, 057h, 033h, 026h, 089h, 047h, 031h, 0c4h, 05eh, 0d8h, 026h, 0ffh, 077h, 033h, 026h, 0ffh ; 0x3e70
        DB 077h, 031h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 033h, 026h, 0ffh, 077h, 031h, 0b9h, 018h, 000h ; 0x3e80
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x3e90 9a +st3 -> (1,0x480f) EMITTED
        DB 066h, 083h, 07eh, 00ah, 000h, 075h, 044h, 0c4h, 05eh, 006h, 026h ; 0x3e95
        DB 0c4h, 05fh, 02dh, 026h, 08bh, 047h, 014h, 026h, 08bh, 057h, 012h, 03bh, 046h, 008h, 075h, 030h ; 0x3ea0
        DB 03bh, 056h, 006h, 075h, 02bh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 02dh, 026h, 08bh, 047h, 00ch ; 0x3eb0
        DB 026h, 00bh, 047h, 00eh, 074h, 01ah, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 02dh, 026h, 08bh, 047h ; 0x3ec0
        DB 00eh, 026h, 08bh, 057h, 00ch, 0c4h, 05eh, 006h, 026h, 089h, 047h, 02fh, 026h, 089h, 057h, 02dh ; 0x3ed0
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 089h, 046h, 0d0h, 0c4h, 05eh, 006h, 066h ; 0x3ee0
        DB 026h, 08bh, 047h, 02dh, 066h, 089h, 046h, 0cch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x3ef0; e8 -> 0x138a cross-cell
        DB 088h, 0d4h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 050h ; 0x3f00
        DB 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch          ; 0x3f10
        CALL    FAR PTR @Op7_0ed2$qnv                  ; 0x3f16 9a +st3 -> (7,0x0ed2) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h                ; 0x3f1b
        DB 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 05ah, 066h, 02bh, 0d0h, 0c4h, 05eh, 0cch, 066h ; 0x3f20
        DB 026h, 08bh, 047h, 040h, 066h, 02bh, 0c2h, 066h, 089h, 046h, 0c8h, 0c4h, 05eh, 006h, 066h, 026h ; 0x3f30
        DB 08bh, 047h, 01dh, 066h, 03bh, 046h, 0c8h, 07dh, 013h, 0c4h, 05eh, 0d8h, 066h, 026h, 083h, 07fh ; 0x3f40
        DB 01dh, 000h, 07eh, 008h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 03dh, 000h, 0ebh, 020h, 066h, 08bh ; 0x3f50
        DB 046h, 0c8h, 066h, 029h, 046h, 0d0h, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 008h, 066h, 089h ; 0x3f60
        DB 046h, 0cch, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 040h, 066h, 089h, 046h, 0c8h, 0c4h, 05eh ; 0x3f70
        DB 0cch, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 00ah, 066h, 08bh, 046h, 0d0h, 066h, 03bh, 046h ; 0x3f80
        DB 0c8h, 07dh, 0cbh, 0c4h, 05eh, 0d8h, 066h, 08bh, 046h, 0cch, 066h, 026h, 089h, 047h, 02dh, 0c4h ; 0x3f90
        DB 05eh, 0d8h, 066h, 026h, 083h, 07fh, 01dh, 000h, 075h, 044h, 066h, 083h, 07eh, 0d0h, 000h, 075h ; 0x3fa0
        DB 03dh, 0c4h, 05eh, 0d8h, 066h, 026h, 08bh, 047h, 02dh, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h ; 0x3fb0
        DB 02dh, 074h, 02bh, 0c4h, 05eh, 0d8h, 026h, 0c4h, 05fh, 02dh, 026h, 08bh, 047h, 00ch, 026h, 00bh ; 0x3fc0
        DB 047h, 00eh, 074h, 01ah, 0c4h, 05eh, 0d8h, 026h, 0c4h, 05fh, 02dh, 026h, 08bh, 047h, 00eh, 026h ; 0x3fd0
        DB 08bh, 057h, 00ch, 0c4h, 05eh, 0d8h, 026h, 089h, 047h, 02fh, 026h, 089h, 057h, 02dh, 0c4h, 05eh ; 0x3fe0
        DB 0cch, 066h, 026h, 08bh, 047h, 012h, 066h, 03bh, 046h, 006h, 075h, 044h, 0c4h, 05eh, 0cch, 066h ; 0x3ff0
        DB 026h, 08bh, 047h, 016h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 01dh, 075h, 032h, 0c4h, 05eh ; 0x4000
        DB 006h, 066h, 026h, 083h, 07fh, 01dh, 000h, 07fh, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h ; 0x4010
        DB 02dh, 066h, 03bh, 046h, 0cch, 074h, 019h, 066h, 06ah, 000h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h ; 0x4020
        DB 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch          ; 0x4030
        CALL    FAR PTR @Op7_081d$qnv                  ; 0x4036 9a +st3 -> (7,0x081d) EMITTED
        DB 083h, 0c4h, 00ch, 0ebh, 008h                ; 0x403b
        DB 0c4h, 05eh, 0cch, 026h, 0c6h, 047h, 058h, 000h, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 008h ; 0x4040
        DB 066h, 089h, 046h, 0cch, 0ebh, 032h, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 016h, 0c4h, 05eh ; 0x4050
        DB 006h, 066h, 026h, 02bh, 047h, 01dh, 066h, 050h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h ; 0x4060
        DB 0ceh, 0ffh, 076h, 0cch                      ; 0x4070
        CALL    FAR PTR @Op7_081d$qnv                  ; 0x4074 9a +st3 -> (7,0x081d) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 0cch, 066h    ; 0x4079
        DB 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0cch, 066h, 083h, 07eh, 0cch, 000h, 074h, 00eh, 0c4h ; 0x4080
        DB 05eh, 0cch, 066h, 026h, 08bh, 047h, 012h, 066h, 03bh, 046h, 006h, 074h, 0b9h, 08bh, 056h, 0dah ; 0x4090
        DB 08bh, 046h, 0d8h, 08bh, 05eh, 0dch, 036h, 089h, 01eh, 014h, 000h, 05eh, 08dh, 066h, 0feh, 01fh ; 0x40a0
        DB 05dh, 04dh, 0cbh ; 0x40b0
@Op14_40b3$qnv LABEL BYTE                        ; = 0x40b3 (XL0715 mint)
        DD      FAR PTR @Op14_660a$qnv                  ; 0x40b3 +st3 -> (14,0x660a) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x40b7
        DB 000h ; 0x40c0
@Op14_40c1$qnv LABEL BYTE                        ; = 0x40c1 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h ; 0x40c1
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh    ; 0x40d0; st5@0x40d5 (14,0x40b3) RAW/DEBT
FN40d7:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x40d7
        DB 0d8h, 0b8h, 04eh, 000h                      ; 0x40e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x40e4 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x40e9
        DB      0ffh, 0ffh              ; 0x40ea +st2 -> (14,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op14_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x40ec
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x40ef 9a +st3 -> (40,0x0000) EMITTED
        DB 06ah, 000h, 016h, 08dh, 046h, 0d8h, 050h, 066h, 0ffh, 076h, 00ah, 0ffh ; 0x40f4
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0b1h, 0d3h, 083h, 0c4h, 00eh, 089h, 056h, 0d6h, 089h ; 0x4100; e8 -> 0x14ba cross-cell
        DB 046h, 0d4h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 08bh, 0cdh, 083h, 0c4h, 004h, 089h ; 0x4110; e8 -> 0x0ea7 cross-cell
        DB 056h, 0d2h, 089h, 046h, 0d0h, 066h, 0ffh, 076h, 0d8h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 00eh ; 0x4120
        DB 0e8h, 0aah, 0fbh, 083h, 0c4h, 008h, 089h, 056h, 0ceh, 089h, 046h, 0cch, 06ah, 001h, 0ffh, 076h ; 0x4130; e8 -> 0x3cdd intra-cell
        DB 0d2h, 0ffh, 076h, 0d0h, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 00eh, 0e8h, 0f8h, 0c8h, 083h, 0c4h ; 0x4140; e8 -> 0x0a46 cross-cell
        DB 00ah, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 031h, 000h, 00fh, 084h, 0c7h, 000h, 06ah, 018h ; 0x4150
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x4160 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h ; 0x4165
        DB 00fh, 084h, 082h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 066h, 08bh, 046h, 0fah, 066h, 089h, 046h ; 0x4170; e8 -> 0x4187 intra-cell
        DB 0c8h, 066h, 083h, 07eh, 0c8h, 000h, 074h, 008h, 08bh, 056h, 0cah, 08bh, 046h, 0c8h, 0ebh, 010h ; 0x4180
        DB 06ah, 018h                                  ; 0x4190
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x4192 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0cah, 089h, 046h, 0c8h ; 0x4197
        DB 00bh, 0c2h, 074h, 045h, 0c4h, 05eh, 0c8h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 026h, 089h ; 0x41a0
        DB 047h, 004h, 0c4h, 05eh, 0c8h, 066h, 026h, 089h, 007h, 0c4h, 05eh, 0c8h, 066h, 0b8h, 0f0h, 0d8h ; 0x41b0
        DB 0ffh, 0ffh, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 0c8h, 066h, 026h, 089h, 047h, 008h, 0c4h ; 0x41c0
        DB 05eh, 0c8h, 066h, 026h, 0c7h, 047h, 010h, 0f0h, 0d8h, 0ffh, 0ffh, 0c4h, 05eh, 0c8h, 066h, 026h ; 0x41d0
        DB 0c7h, 047h, 014h, 0f0h, 0d8h, 0ffh, 0ffh, 0ebh, 000h, 08bh, 056h, 0cah, 08bh, 046h, 0c8h, 0c7h ; 0x41e0
        DB 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 0c4h, 05eh, 0d0h, 026h ; 0x41f0; e8 -> 0x41fa intra-cell
        DB 089h, 057h, 033h, 026h, 089h, 047h, 031h, 0c4h, 05eh, 0d0h, 026h, 0ffh, 077h, 033h, 026h, 0ffh ; 0x4200
        DB 077h, 031h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 033h, 026h, 0ffh, 077h, 031h, 0b9h, 018h, 000h ; 0x4210
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x4220 9a +st3 -> (1,0x480f) EMITTED
        DB 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h, 046h, 0b4h, 066h ; 0x4225
        DB 089h, 046h, 0b0h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h, 046h, 0bch, 066h, 089h, 046h ; 0x4230
        DB 0b8h, 066h, 0c7h, 046h, 0c0h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 0c7h, 046h, 0c4h, 0f0h, 0d8h, 0ffh ; 0x4240
        DB 0ffh, 06ah, 001h, 016h, 08dh, 046h, 0b0h, 050h, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 00eh, 0e8h ; 0x4250; e8 -> 0x1980 cross-cell
        DB 01eh, 0d7h, 083h, 0c4h, 00ah, 066h, 081h, 07eh, 0b0h, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 011h, 066h ; 0x4260
        DB 0ffh, 076h, 0b0h, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 00eh, 0e8h, 063h, 0d6h, 083h, 0c4h, 008h ; 0x4270; e8 -> 0x18e0 cross-cell
        DB 066h, 081h, 07eh, 0b4h, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 011h, 066h, 0ffh, 076h, 0b4h, 0ffh, 076h ; 0x4280
        DB 0d2h, 0ffh, 076h, 0d0h, 00eh, 0e8h, 098h, 0d6h, 083h, 0c4h, 008h, 08bh, 046h, 0dch, 036h, 0a3h ; 0x4290; e8 -> 0x1930 cross-cell
        DB 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x42a0
@Op14_42a9$qnv LABEL BYTE                        ; = 0x42a9 (XL0715 mint)
        DD      FAR PTR @Op14_660a$qnv                  ; 0x42a9 +st3 -> (14,0x660a) EMITTED
        DB 087h, 020h, 0fah ; 0x42ad
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x42b0
@Op14_42b7$qnv LABEL BYTE                        ; = 0x42b7 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h ; 0x42b7
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x42c0; st5@0x42cb (14,0x42a9) RAW/DEBT
FN42cd:
@Op14_42cd$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x42cd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 03eh, 000h ; 0x42d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x42da 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h                                        ; 0x42df
        DB      0ffh, 0ffh              ; 0x42e0 +st2 -> (14,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op14_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x42e2
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x42e5 9a +st3 -> (40,0x0000) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x42ea
        DB 00eh, 0e8h, 096h, 0d0h, 083h, 0c4h, 004h, 089h, 056h, 0dah, 089h, 046h, 0d8h, 06ah, 000h, 066h ; 0x42f0; e8 -> 0x138a cross-cell
        DB 06ah, 000h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0aah, 0d1h ; 0x4300; e8 -> 0x14ba cross-cell
        DB 083h, 0c4h, 00eh, 089h, 056h, 0d6h, 089h, 046h, 0d4h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 00eh ; 0x4310
        DB 0e8h, 08ah, 0c8h, 083h, 0c4h, 004h, 089h, 056h, 0d2h, 089h, 046h, 0d0h, 0ffh, 076h, 0d2h, 0ffh ; 0x4320; e8 -> 0x0bad cross-cell
        DB 076h, 0d0h, 00eh, 0e8h, 054h, 0d0h, 083h, 0c4h, 004h, 089h, 056h, 0cah, 089h, 046h, 0c8h, 0ffh ; 0x4330; e8 -> 0x138a cross-cell
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 05eh, 0cbh, 083h, 0c4h, 004h, 089h, 056h, 0c6h, 089h ; 0x4340; e8 -> 0x0ea7 cross-cell
        DB 046h, 0c4h, 066h, 08bh, 046h, 0d8h, 066h, 003h, 046h, 00ah, 066h, 03bh, 046h, 0c8h, 075h, 029h ; 0x4350
        DB 0c4h, 05eh, 0d0h, 066h, 026h, 083h, 07fh, 00ch, 000h, 074h, 00dh, 0c4h, 05eh, 0d0h, 026h, 08bh ; 0x4360
        DB 057h, 00eh, 026h, 08bh, 047h, 00ch, 0ebh, 00dh, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 00eh, 0e8h ; 0x4370; e8 -> 0x0d30 cross-cell
        DB 0aeh, 0c9h, 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 048h, 066h, 08bh, 046h, 0d8h, 066h, 003h, 046h ; 0x4380
        DB 00ah, 066h, 02bh, 046h, 0c8h, 066h, 050h, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 00eh, 0e8h, 036h ; 0x4390; e8 -> 0x40d7 intra-cell
        DB 0fdh, 083h, 0c4h, 008h, 0c4h, 05eh, 0d0h, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h ; 0x43a0
        DB 05eh, 0d0h, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00dh, 0ffh, 076h, 0d2h, 0ffh ; 0x43b0
        DB 076h, 0d0h, 00eh, 0e8h, 0cch, 0c8h, 083h, 0c4h, 004h, 089h, 056h, 0ceh, 089h, 046h, 0cch, 0ebh ; 0x43c0; e8 -> 0x0c92 cross-cell
        DB 033h, 066h, 08bh, 046h, 0d0h, 066h, 089h, 046h, 0cch, 0c4h, 05eh, 0d0h, 066h, 026h, 083h, 07fh ; 0x43d0
        DB 00ch, 000h, 074h, 00dh, 0c4h, 05eh, 0d0h, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch, 0ebh ; 0x43e0
        DB 00dh, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 00eh, 0e8h, 035h, 0c9h, 083h, 0c4h, 004h, 089h, 056h ; 0x43f0; e8 -> 0x0d30 cross-cell
        DB 0d2h, 089h, 046h, 0d0h, 06ah, 001h, 0ffh, 076h, 0c6h, 0ffh, 076h, 0c4h, 0ffh, 076h, 0ceh, 0ffh ; 0x4400
        DB 076h, 0cch, 00eh, 0e8h, 030h, 0c6h, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh ; 0x4410; e8 -> 0x0a46 cross-cell
        DB 031h, 000h, 00fh, 084h, 0c7h, 000h, 06ah, 018h ; 0x4420
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x4428 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h                            ; 0x442d
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 00fh, 084h, 082h, 000h, 0c7h, 046h, 0e8h, 00eh ; 0x4430; e8 -> 0x444f intra-cell
        DB 000h, 066h, 08bh, 046h, 0fah, 066h, 089h, 046h, 0c0h, 066h, 083h, 07eh, 0c0h, 000h, 074h, 008h ; 0x4440
        DB 08bh, 056h, 0c2h, 08bh, 046h, 0c0h, 0ebh, 010h, 06ah, 018h ; 0x4450
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x445a 9a +st3 -> (1,0x415e) EMITTED
        DB 083h                                        ; 0x445f
        DB 0c4h, 002h, 089h, 056h, 0c2h, 089h, 046h, 0c0h, 00bh, 0c2h, 074h, 045h, 0c4h, 05eh, 0c0h, 066h ; 0x4460
        DB 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 0c0h, 066h, 026h, 089h ; 0x4470
        DB 007h, 0c4h, 05eh, 0c0h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 026h, 089h, 047h, 00ch, 0c4h ; 0x4480
        DB 05eh, 0c0h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 0c0h, 066h, 026h, 0c7h, 047h, 010h, 0f0h ; 0x4490
        DB 0d8h, 0ffh, 0ffh, 0c4h, 05eh, 0c0h, 066h, 026h, 0c7h, 047h, 014h, 0f0h, 0d8h, 0ffh, 0ffh, 0ebh ; 0x44a0
        DB 000h, 08bh, 056h, 0c2h, 08bh, 046h, 0c0h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h ; 0x44b0; e8 -> 0x44c2 intra-cell
        DB 0fch, 08bh, 046h, 0fah, 0c4h, 05eh, 0c4h, 026h, 089h, 057h, 033h, 026h, 089h, 047h, 031h, 0c4h ; 0x44c0
        DB 05eh, 0c4h, 026h, 0ffh, 077h, 033h, 026h, 0ffh, 077h, 031h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x44d0
        DB 033h, 026h, 0ffh, 077h, 031h, 0b9h, 018h, 000h ; 0x44e0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x44e8 9a +st3 -> (1,0x480f) EMITTED
        DB 08bh, 046h, 0dch                            ; 0x44ed
        DB 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x44f0
FN44fb:
@Op14_44fb$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x44fb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 028h, 000h ; 0x4500
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4508 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h                            ; 0x450d
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 073h, 0ceh, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h ; 0x4510; e8 -> 0x138a cross-cell
        DB 083h, 0c4h, 004h, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02fh, 026h, 0ffh, 077h, 02dh ; 0x4520
        CALL    FAR PTR @Op7_0ed2$qnv                  ; 0x4530 9a +st3 -> (7,0x0ed2) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h ; 0x4535
        DB 004h, 066h, 05ah, 066h, 02bh, 0d0h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 02dh, 066h, 026h, 08bh ; 0x4540
        DB 047h, 040h, 066h, 02bh, 0c2h, 066h, 089h, 046h, 0f6h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h ; 0x4550
        DB 089h, 046h, 0dah, 066h, 089h, 046h, 0d6h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h, 046h ; 0x4560
        DB 0e2h, 066h, 089h, 046h, 0deh, 066h, 0c7h, 046h, 0e6h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 0c7h, 046h ; 0x4570
        DB 0eah, 0f0h, 0d8h, 0ffh, 0ffh, 06ah, 001h, 016h, 08dh, 046h, 0d6h, 050h, 0ffh, 076h, 008h, 0ffh ; 0x4580
        DB 076h, 006h, 00eh, 0e8h, 0eah, 0d3h, 083h, 0c4h, 00ah, 066h, 081h, 07eh, 0deh, 0f0h, 0d8h, 0ffh ; 0x4590; e8 -> 0x1980 cross-cell
        DB 0ffh, 074h, 006h, 066h, 08bh, 046h, 0deh, 0ebh, 003h, 066h, 033h, 0c0h, 066h, 050h, 066h, 081h ; 0x45a0
        DB 07eh, 0e2h, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 006h, 066h, 08bh, 046h, 0e2h, 0ebh, 003h, 066h, 033h ; 0x45b0
        DB 0c0h, 066h, 05ah, 066h, 003h, 0d0h, 066h, 089h, 056h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 083h ; 0x45c0
        DB 07fh, 00ch, 000h, 074h, 00dh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch ; 0x45d0
        DB 0ebh, 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 044h, 0c7h, 083h, 0c4h, 004h, 00bh ; 0x45e0; e8 -> 0x0d30 cross-cell
        DB 0c2h, 075h, 017h, 066h, 081h, 07eh, 0e6h, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 006h, 066h, 08bh, 046h ; 0x45f0
        DB 0e6h, 0ebh, 003h, 066h, 033h, 0c0h, 066h, 001h, 046h, 0fah, 016h, 08dh, 046h, 0eeh, 050h, 06ah ; 0x4600
        DB 001h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 01dh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh ; 0x4610
        DB 043h, 000h, 074h, 010h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 043h, 026h, 08bh, 057h, 002h, 026h ; 0x4620
        DB 08bh, 007h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 052h, 050h, 08bh, 046h, 006h, 005h, 035h, 000h ; 0x4630
        DB 0ffh, 076h, 008h, 050h, 066h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02fh, 026h ; 0x4640
        DB 0ffh, 077h, 02dh                            ; 0x4650
        CALL    FAR PTR @Op19_0860$qnv                 ; 0x4653 9a +st3 -> (19,0x0860) EMITTED
        DB 083h, 0c4h, 01ah, 066h, 00fh, 0bfh, 046h, 0eeh ; 0x4658
        DB 066h, 001h, 046h, 0fah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x4660
        DB 0cbh ; 0x4670
@Op14_4671$qnv LABEL BYTE                        ; = 0x4671 (XL0715 mint)
        DD      FAR PTR @Op13_690f$qnv                  ; 0x4671 +st3 -> (13,0x690f) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4675
@Op14_467f$qnv LABEL BYTE                        ; = 0x467f (XL0715 mint)
        DD      FAR PTR @Op13_690f$qnv                  ; 0x467f +st3 -> (13,0x690f) EMITTED
        DB 08fh, 040h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4683
@Op14_468d$qnv LABEL BYTE                        ; = 0x468d (XL0715 mint)
        DD      FAR PTR @Op13_690f$qnv                  ; 0x468d +st3 -> (13,0x690f) EMITTED
        DB 08fh, 040h, 0f2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4691
@Op14_469b$qnv LABEL BYTE                        ; = 0x469b (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0d4h ; 0x469b
        DB 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x46a0; st5@0x46af (14,0x4671) RAW/DEBT
        DB 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x46b0; st5@0x46bf (14,0x467f) RAW/DEBT
        DB 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 026h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x46c0; st5@0x46cf (14,0x468d) RAW/DEBT
        DB 0ffh                                        ; 0x46d0

; DEBT rows:
;   0x3cf1 st2 -> (14,0x0000)
;   0x3cf4 st5 -> (14,0x3cc7)
;   0x40b3 st3 -> (14,0x660a)
;   0x40d5 st5 -> (14,0x40b3)
;   0x40ea st2 -> (14,0x0000)
;   0x40ed st5 -> (14,0x40c1)
;   0x42a9 st3 -> (14,0x660a)
;   0x42cb st5 -> (14,0x42a9)
;   0x42e0 st2 -> (14,0x0000)
;   0x42e3 st5 -> (14,0x42b7)
;   0x4671 st3 -> (13,0x690f)
;   0x467f st3 -> (13,0x690f)
;   0x468d st3 -> (13,0x690f)
;   0x46af st5 -> (14,0x4671)
;   0x46bf st5 -> (14,0x467f)
;   0x46cf st5 -> (14,0x468d)

SEG14C  ENDS
        END
