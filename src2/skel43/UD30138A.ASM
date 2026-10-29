; UD30138A.ASM - UNLOCK.EXE ord-14 cell [0x0d30,0x138a) (1626 B of 26256; seg 14 gid 0x1068, census band).
; NEAR TWIN (measured this session): fixup tables identical (272/272); data differs at SEVEN per-binary immediate sites (14 B in 7 clusters of 2 B: [0x19c7,0x19c9) H=44 61 U=2c 58; [0x65e0,0x65e2) H=48 61 U=30 58; [0x65e4,0x65e6) same pair; [0x65ee,0x65f0) H=50 61 U=38 58; [0x65f2,0x65f4) H=4c 61 U=34 58; [0x65f7,0x65f9) H=54 61 U=3c 58; [0x6600,0x6602) H=58 61 U=40 58) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 57 fns (1E-class) 11,715 B + 36 runs 14,541 B = 26,256 checksum-true (both binaries, identical span tables); 272 fixups by-tgt 1:90 13:15 16:6 25:7 28:24 7:36 d:18 e:72 f:4; by-stype st2 19 / st3 216 / st5 37; 182 far-call sites.
; zone md5 cfde5b49ef8c22b9b769caa798c510be fixups 21 span 1626 B
; DEBT CLASSES: st3 -> (13,{690f,6944,69cb,6a59}) + (22,03b1) neighbor providers (NEW EXT43 scaffold mints); (7,*)(15,*)(19,*)(22,03dd)(37,0ddd)(37,103c)(40,*)(1,*) real providers (landed); st2 (14,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C group in both EXE RSPs target-offset order (the S43PA4 split: SEG11C..SEG13C cushions S43PA4A slot between the SEG10C/SEG14C bands); WORD SEGDEF at the 0x0d30 start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w2, org run 20261024-0252, lane ExeW2. PARKED UNWIRED.

        .286

        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op7_0000$qnv:FAR
        EXTRN   @Op13_690f$qnv:FAR
        EXTRN   @Op14_0000$qnv:FAR

        PUBLIC  @Op14_0d30$qnv
        PUBLIC  @Op14_0de7$qnv
        PUBLIC  @Op14_0e83$qnv
        PUBLIC  @Op14_0e91$qnv
        PUBLIC  @Op14_1082$qnv
        PUBLIC  @Op14_1090$qnv
        PUBLIC  @Op14_10a6$qnv
SEG14C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG14C

FN0d30:
@Op14_0d30$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0d30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d3d 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 0ebh, 030h, 0c4h, 05eh, 0fah, 066h ; 0x0d42
        DB 026h, 083h, 07fh, 008h, 000h, 074h, 00eh, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 008h, 026h, 080h ; 0x0d50
        DB 07fh, 018h, 000h, 075h, 00bh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0d60
        DB 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 066h ; 0x0d70
        DB 026h, 083h, 07fh, 00ch, 000h, 074h, 0c5h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 00ch, 066h ; 0x0d80
        DB 089h, 046h, 0fah, 0ebh, 03bh, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 014h, 000h, 075h, 00bh ; 0x0d90
        DB 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 0fah, 066h, 026h ; 0x0da0
        DB 08bh, 047h, 014h, 066h, 089h, 046h, 0fah, 0ebh, 00ch, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h ; 0x0db0
        DB 010h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 010h, 000h, 075h, 0e9h ; 0x0dc0
        DB 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 018h, 000h, 075h, 0bbh, 08bh, 056h, 0fch, 08bh, 046h, 0fah ; 0x0dd0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0de0
FN0de7:
@Op14_0de7$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0de7
        DB 0d8h, 0b8h, 004h, 000h                      ; 0x0df0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0df4 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h    ; 0x0df9
        DB 014h, 066h, 089h, 046h, 0fah, 0ebh, 00ch, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 014h, 066h ; 0x0e00
        DB 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 00ah, 0c4h, 05eh, 0fah, 026h, 080h, 07fh ; 0x0e10
        DB 018h, 000h, 075h, 0e3h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0e20
        DB 0cbh                                        ; 0x0e30
FN0e31:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0e31
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e3d 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 03bh, 046h, 00ah, 075h, 008h, 0b0h, 001h, 01fh, 05dh ; 0x0e42
        DB 04dh, 0cbh, 0ebh, 02bh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 008h, 000h, 075h, 008h, 0b0h ; 0x0e50
        DB 000h, 01fh, 05dh, 04dh, 0cbh, 0ebh, 018h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h ; 0x0e60
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 00eh, 0e8h, 0b5h, 0ffh, 083h, 0c4h, 008h, 01fh ; 0x0e70; e8 -> 0x0e31 intra-cell
        DB 05dh, 04dh, 0cbh ; 0x0e80
@Op14_0e83$qnv LABEL BYTE                        ; = 0x0e83 (XL0715 mint)
        DD      FAR PTR @Op13_690f$qnv                  ; 0x0e83 +st3 -> (13,0x690f) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x0e87
        DB 000h ; 0x0e90
@Op14_0e91$qnv LABEL BYTE                        ; = 0x0e91 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h ; 0x0e91
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh    ; 0x0ea0; st5@0x0ea5 (14,0x0e83) RAW/DEBT
FN0ea7:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0ea7
        DB 0d8h, 0b8h, 026h, 000h                      ; 0x0eb0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0eb4 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x0eb9
        DB      0ffh, 0ffh              ; 0x0eba +st2 -> (14,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op14_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x0ebc
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x0ebf 9a +st3 -> (40,0x0000) EMITTED
        DB 06ah, 047h                                  ; 0x0ec4
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x0ec6 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h                ; 0x0ecb
        DB 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 020h, 0c7h, 046h, 0e8h, 00eh, 000h, 0ffh, 076h, 0fch ; 0x0ed0; e8 -> 0x0eeb intra-cell
        DB 0ffh, 076h, 0fah, 00eh, 0e8h, 019h, 0f1h, 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h ; 0x0ee0; e8 -> 0x0000 cross-cell
        DB 002h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h ; 0x0ef0; e8 -> 0x0efc intra-cell
        DB 0dah, 089h, 046h, 0d8h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 0d8h, 066h ; 0x0f00
        DB 026h, 089h, 047h, 008h, 0c4h, 05eh, 0d8h, 066h, 08bh, 046h, 006h, 066h, 026h, 089h, 047h, 00ch ; 0x0f10
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 025h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0f20
        DB 05fh, 010h, 08bh, 046h, 0dah, 08bh, 056h, 0d8h, 026h, 089h, 047h, 00eh, 026h, 089h, 057h, 00ch ; 0x0f30
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 010h, 0c4h, 05eh, 0d8h, 066h, 026h, 089h, 047h, 010h ; 0x0f40
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0d8h, 066h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 006h, 026h ; 0x0f50
        DB 0c4h, 05fh, 008h, 066h, 026h, 0ffh, 047h, 019h, 066h, 026h, 08bh, 047h, 019h, 066h, 083h, 0f8h ; 0x0f60
        DB 004h, 07ch, 012h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 00eh, 0e8h ; 0x0f70; e8 -> 0x0290 cross-cell
        DB 00eh, 0f3h, 083h, 0c4h, 004h, 08bh, 056h, 0dah, 08bh, 046h, 0d8h, 08bh, 05eh, 0dch, 036h, 089h ; 0x0f80
        DB 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0f90
FN0f9a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x0f9a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0fa0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0fa6 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h                ; 0x0fab
        DB 08bh, 047h, 008h, 0c4h, 05eh, 00ah, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 00ah, 066h, 08bh ; 0x0fb0
        DB 046h, 006h, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 010h, 000h ; 0x0fc0
        DB 074h, 025h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 010h, 08bh, 046h, 00ch, 08bh, 056h, 00ah, 026h ; 0x0fd0
        DB 089h, 047h, 00eh, 026h, 089h, 057h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 010h, 0c4h ; 0x0fe0
        DB 05eh, 00ah, 066h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 066h, 026h ; 0x0ff0
        DB 08bh, 047h, 01dh, 0c4h, 05eh, 00ah, 066h, 026h, 003h, 047h, 01dh, 066h, 050h, 0c4h, 05eh, 006h ; 0x1000
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 090h, 00eh, 0e8h, 09bh, 007h, 083h, 0c4h, 008h ; 0x1010; e8 -> 0x17b8 cross-cell
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 066h, 026h, 08bh, 047h, 021h, 0c4h, 05eh, 00ah, 066h ; 0x1020
        DB 026h, 003h, 047h, 021h, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h ; 0x1030
        DB 008h, 090h, 00eh, 0e8h, 0d2h, 007h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah ; 0x1040; e8 -> 0x1818 cross-cell
        DB 066h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 066h, 026h, 0ffh, 047h ; 0x1050
        DB 019h, 066h, 026h, 08bh, 047h, 019h, 066h, 083h, 0f8h, 004h, 07ch, 012h, 0c4h, 05eh, 006h, 026h ; 0x1060
        DB 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 00eh, 0e8h, 015h, 0f2h, 083h, 0c4h, 004h, 01fh, 05dh ; 0x1070; e8 -> 0x0290 cross-cell
        DB 04dh, 0cbh ; 0x1080
@Op14_1082$qnv LABEL BYTE                        ; = 0x1082 (XL0715 mint)
        DD      FAR PTR @Op13_690f$qnv                  ; 0x1082 +st3 -> (13,0x690f) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1086
@Op14_1090$qnv LABEL BYTE                        ; = 0x1090 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h ; 0x1090
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh          ; 0x10a0; st5@0x10a4 (14,0x1082) RAW/DEBT
FN10a6:
@Op14_10a6$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x10a6
        DB 0b8h, 026h, 000h                            ; 0x10b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x10b3 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x10b8
        DB      0ffh, 0ffh              ; 0x10b9 +st2 -> (14,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op14_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x10bb
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x10be 9a +st3 -> (40,0x0000) EMITTED
        DB 06ah, 047h                                  ; 0x10c3
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x10c5 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch          ; 0x10ca
        DB 089h, 046h, 0fah, 00bh, 0c2h, 074h, 020h, 0c7h, 046h, 0e8h, 00eh, 000h, 0ffh, 076h, 0fch, 0ffh ; 0x10d0; e8 -> 0x10ea intra-cell
        DB 076h, 0fah, 00eh, 0e8h, 01ah, 0efh, 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 002h ; 0x10e0; e8 -> 0x0000 cross-cell
        DB 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0dah ; 0x10f0; e8 -> 0x10fb intra-cell
        DB 089h, 046h, 0d8h, 0c4h, 05eh, 0d8h, 066h, 08bh, 046h, 006h, 066h, 026h, 089h, 047h, 008h, 0c4h ; 0x1100
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 014h, 0c4h, 05eh, 0d8h, 066h, 026h, 089h, 047h, 010h, 0c4h ; 0x1110
        DB 05eh, 006h, 066h, 026h, 083h, 07fh, 014h, 000h, 074h, 015h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x1120
        DB 014h, 08bh, 046h, 0dah, 08bh, 056h, 0d8h, 026h, 089h, 047h, 00eh, 026h, 089h, 057h, 00ch, 0c4h ; 0x1130
        DB 05eh, 006h, 066h, 08bh, 046h, 0d8h, 066h, 026h, 089h, 047h, 014h, 0c4h, 05eh, 006h, 066h, 026h ; 0x1140
        DB 0ffh, 047h, 019h, 066h, 026h, 08bh, 047h, 019h, 066h, 083h, 0f8h, 004h, 07ch, 00dh, 0ffh, 076h ; 0x1150
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0f1h, 083h, 0c4h, 004h, 08bh, 056h, 0dah, 08bh, 046h ; 0x1160; e8 -> 0x0290 cross-cell
        DB 0d8h, 08bh, 05eh, 0dch, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1170
FN1180:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1180
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x118c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 00ah, 066h, 08bh, 046h, 006h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 006h ; 0x1191
        DB 066h, 026h, 08bh, 047h, 014h, 0c4h, 05eh, 00ah, 066h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 006h ; 0x11a0
        DB 066h, 026h, 083h, 07fh, 014h, 000h, 074h, 015h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 014h, 08bh ; 0x11b0
        DB 046h, 00ch, 08bh, 056h, 00ah, 026h, 089h, 047h, 00eh, 026h, 089h, 057h, 00ch, 0c4h, 05eh, 006h ; 0x11c0
        DB 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 014h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h ; 0x11d0
        DB 01dh, 0c4h, 05eh, 00ah, 066h, 026h, 003h, 047h, 01dh, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x11e0
        DB 006h, 090h, 00eh, 0e8h, 0c2h, 005h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h ; 0x11f0; e8 -> 0x17b8 cross-cell
        DB 021h, 0c4h, 05eh, 00ah, 066h, 026h, 003h, 047h, 021h, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1200
        DB 006h, 090h, 00eh, 0e8h, 002h, 006h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 047h ; 0x1210; e8 -> 0x1818 cross-cell
        DB 019h, 066h, 026h, 08bh, 047h, 019h, 066h, 083h, 0f8h, 004h, 07ch, 00dh, 0ffh, 076h, 008h, 0ffh ; 0x1220
        DB 076h, 006h, 00eh, 0e8h, 05ah, 0f0h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x1230; e8 -> 0x0290 cross-cell
FN123d:
        DB 08ch, 0d0h, 090h                            ; 0x123d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1240
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x124a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh                                        ; 0x124f
        DB 076h, 008h, 0ffh, 076h, 006h                ; 0x1250
        CALL    FAR PTR @Op7_0000$qnv                  ; 0x1255 9a +st3 -> (7,0x0000) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h          ; 0x125a
        DB 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 03fh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h ; 0x1260
        DB 08bh, 047h, 016h, 026h, 08bh, 057h, 014h, 03bh, 046h, 008h, 075h, 01fh, 03bh, 056h, 006h, 075h ; 0x1270
        DB 01ah, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 012h, 026h, 08bh, 057h, 010h, 0c4h, 05eh, 006h, 026h ; 0x1280
        DB 0c4h, 05fh, 008h, 026h, 089h, 047h, 016h, 026h, 089h, 057h, 014h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x1290
        DB 05fh, 008h, 066h, 026h, 0ffh, 04fh, 019h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 008h, 0ebh ; 0x12a0
        DB 028h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01dh, 0c4h, 05eh, 0fah, 066h, 026h, 029h, 047h ; 0x12b0
        DB 01dh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 021h, 0c4h, 05eh, 0fah, 066h, 026h, 029h, 047h ; 0x12c0
        DB 021h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh ; 0x12d0
        DB 0fah, 000h, 075h, 0cdh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 01ah, 0c4h ; 0x12e0
        DB 05eh, 006h, 026h, 08bh, 047h, 00eh, 026h, 08bh, 057h, 00ch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x12f0
        DB 010h, 026h, 089h, 047h, 00eh, 026h, 089h, 057h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh ; 0x1300
        DB 00ch, 000h, 074h, 01ah, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 012h, 026h, 08bh, 057h, 010h, 0c4h ; 0x1310
        DB 05eh, 006h, 026h, 0c4h, 05fh, 00ch, 026h, 089h, 047h, 012h, 026h, 089h, 057h, 010h, 0c4h, 05eh ; 0x1320
        DB 006h, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 02fh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h ; 0x1330
        DB 026h, 080h, 07fh, 018h, 000h, 074h, 021h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 066h, 026h ; 0x1340
        DB 083h, 07fh, 019h, 002h, 07fh, 012h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h ; 0x1350
        DB 008h, 00eh, 0e8h, 0beh, 0f2h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 033h, 0c0h, 066h, 026h ; 0x1360; e8 -> 0x0623 cross-cell
        DB 089h, 047h, 010h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 066h, 026h ; 0x1370
        DB 089h, 047h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1380

; DEBT rows:
;   0x0e83 st3 -> (13,0x690f)
;   0x0ea5 st5 -> (14,0x0e83)
;   0x0eba st2 -> (14,0x0000)
;   0x0ebd st5 -> (14,0x0e91)
;   0x1082 st3 -> (13,0x690f)
;   0x10a4 st5 -> (14,0x1082)
;   0x10b9 st2 -> (14,0x0000)
;   0x10bc st5 -> (14,0x1090)

SEG14C  ENDS
        END
