; UF3A2499.ASM - UNLOCK.EXE ord-14 cell [0x1f3a,0x2499) (1375 B of 26256; seg 14 gid 0x1068, census band).
; NEAR TWIN (measured this session): fixup tables identical (272/272); data differs at SEVEN per-binary immediate sites (14 B in 7 clusters of 2 B: [0x19c7,0x19c9) H=44 61 U=2c 58; [0x65e0,0x65e2) H=48 61 U=30 58; [0x65e4,0x65e6) same pair; [0x65ee,0x65f0) H=50 61 U=38 58; [0x65f2,0x65f4) H=4c 61 U=34 58; [0x65f7,0x65f9) H=54 61 U=3c 58; [0x6600,0x6602) H=58 61 U=40 58) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 57 fns (1E-class) 11,715 B + 36 runs 14,541 B = 26,256 checksum-true (both binaries, identical span tables); 272 fixups by-tgt 1:90 13:15 16:6 25:7 28:24 7:36 d:18 e:72 f:4; by-stype st2 19 / st3 216 / st5 37; 182 far-call sites.
; zone md5 206f9a47c5cc42ade42ebe9b8b2f63f8 fixups 16 span 1375 B
; DEBT CLASSES: st3 -> (13,{690f,6944,69cb,6a59}) + (22,03b1) neighbor providers (NEW EXT43 scaffold mints); (7,*)(15,*)(19,*)(22,03dd)(37,0ddd)(37,103c)(40,*)(1,*) real providers (landed); st2 (14,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C group in both EXE RSPs target-offset order (the S43PA4 split: SEG11C..SEG13C cushions S43PA4A slot between the SEG10C/SEG14C bands); WORD SEGDEF at the 0x1f3a start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w2, org run 20261024-0252, lane ExeW2. PARKED UNWIRED.

        .286

        EXTRN   @Op15_09d6$qnv:FAR
        EXTRN   @Op15_0a0e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_4831$qnv:FAR
        EXTRN   @Op37_103c$qnv:FAR
        EXTRN   @Op7_0ed2$qnv:FAR
        EXTRN   @Op13_690f$qnv:FAR
        EXTRN   @Op14_660a$qnv:FAR

        PUBLIC  @Op14_1f3a$qnv
        PUBLIC  @Op14_2187$qnv
        PUBLIC  @Op14_2439$qnv
        PUBLIC  @Op14_2447$qnv
        PUBLIC  @Op14_2455$qnv
        PUBLIC  @Op14_2463$qnv
SEG14C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG14C

FN1f3a:
@Op14_1f3a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x1f3a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 042h, 000h    ; 0x1f40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1f47 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h                      ; 0x1f4c
        DB 066h, 089h, 046h, 0fah, 0c7h, 046h, 0bch, 000h, 000h, 0c7h, 046h, 0beh, 000h, 000h, 0c7h, 046h ; 0x1f50
        DB 0c0h, 000h, 000h, 0c7h, 046h, 0c2h, 0ffh, 0ffh, 0c7h, 046h, 0c4h, 0ffh, 0ffh, 0c7h, 046h, 0c6h ; 0x1f60
        DB 0ffh, 0ffh, 0c7h, 046h, 0c8h, 000h, 000h, 0c7h, 046h, 0cah, 009h, 000h, 0c7h, 046h, 0cch, 000h ; 0x1f70
        DB 000h, 0c7h, 046h, 0ceh, 000h, 000h, 0c7h, 046h, 0d0h, 000h, 000h, 0c7h, 046h, 0d2h, 000h, 000h ; 0x1f80
        DB 0c7h, 046h, 0d8h, 0ffh, 0ffh, 0c7h, 046h, 0dch, 001h, 000h, 0c7h, 046h, 0d6h, 0ffh, 0ffh, 0c7h ; 0x1f90
        DB 046h, 0dah, 001h, 000h, 0c7h, 046h, 0d4h, 000h, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh ; 0x1fa0
        DB 0e8h, 0d7h, 0f3h, 083h, 0c4h, 004h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh, 0fah, 066h ; 0x1fb0; e8 -> 0x138a cross-cell
        DB 026h, 08bh, 047h, 02dh, 066h, 089h, 046h, 0f2h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x1fc0
        CALL    FAR PTR @Op7_0ed2$qnv                  ; 0x1fce 9a +st3 -> (7,0x0ed2) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 066h, 08bh, 046h, 00eh ; 0x1fd3
        DB 066h, 001h, 046h, 012h, 0e9h, 082h, 001h, 0ebh, 018h, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 047h ; 0x1fe0
        DB 040h, 066h, 001h, 046h, 0eeh, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h ; 0x1ff0
        DB 0f2h, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 047h, 040h, 066h, 003h, 046h, 0eeh, 066h, 08bh, 056h ; 0x2000
        DB 0f6h, 066h, 003h, 056h, 00eh, 066h, 03bh, 0c2h, 07fh, 00bh, 0c4h, 05eh, 0f2h, 066h, 026h, 083h ; 0x2010
        DB 07fh, 008h, 000h, 075h, 0c4h, 066h, 08bh, 046h, 0f2h, 066h, 089h, 046h, 0eah, 0c4h, 05eh, 0eah ; 0x2020
        DB 066h, 026h, 08bh, 047h, 040h, 066h, 08bh, 056h, 0f6h, 066h, 003h, 056h, 00eh, 066h, 02bh, 056h ; 0x2030
        DB 0eeh, 066h, 02bh, 0c2h, 066h, 089h, 046h, 0e6h, 066h, 08bh, 046h, 00eh, 066h, 089h, 046h, 0e2h ; 0x2040
        DB 0e9h, 0cdh, 000h, 0c4h, 05eh, 0eah, 026h, 083h, 07fh, 010h, 001h, 075h, 04ah, 0c4h, 05eh, 0eah ; 0x2050
        DB 026h, 0ffh, 077h, 03eh, 026h, 0ffh, 077h, 03ch ; 0x2060
        CALL    FAR PTR @Op15_09d6$qnv                 ; 0x2068 9a +st3 -> (15,0x09d6) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x206d
        DB 089h, 056h, 0e0h, 089h, 046h, 0deh, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 0ffh ; 0x2070
        DB 076h, 00ch, 0ffh, 076h, 00ah, 08dh, 046h, 0bch, 08ch, 0d2h, 0b9h, 022h, 000h ; 0x2080
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x208d 9a +st3 -> (1,0x4831) EMITTED
        DB 0c4h, 05eh, 0eah, 026h, 0ffh, 077h, 03eh, 026h, 0ffh, 077h, 03ch ; 0x2092
        CALL    FAR PTR @Op15_0a0e$qnv                 ; 0x209d 9a +st3 -> (15,0x0a0e) EMITTED
        DB 083h, 0c4h, 036h, 0ebh, 04ch, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 01dh, 066h ; 0x20a2
        DB 02bh, 046h, 00eh, 066h, 03bh, 046h, 0e6h, 07eh, 006h, 066h, 08bh, 046h, 0e6h, 0ebh, 00ch, 0c4h ; 0x20b0
        DB 05eh, 0fah, 066h, 026h, 08bh, 047h, 01dh, 066h, 02bh, 046h, 00eh, 066h, 089h, 046h, 0deh, 066h ; 0x20c0
        DB 0ffh, 076h, 0deh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 043h ; 0x20d0
        DB 026h, 08bh, 007h, 003h, 046h, 00eh, 026h, 0ffh, 077h, 002h, 050h ; 0x20e0
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x20eb 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 08bh, 046h, 0deh, 001h, 046h, 00ah, 066h, 08bh, 046h, 0e6h, 066h, 001h, 046h ; 0x20f0
        DB 00eh, 0c4h, 05eh, 0eah, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0eah, 066h, 083h, 07eh ; 0x2100
        DB 0eah, 000h, 074h, 00ch, 0c4h, 05eh, 0eah, 066h, 026h, 08bh, 047h, 040h, 066h, 089h, 046h, 0e6h ; 0x2110
        DB 066h, 08bh, 046h, 00eh, 066h, 03bh, 046h, 012h, 07dh, 010h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh ; 0x2120
        DB 047h, 01dh, 066h, 03bh, 046h, 00eh, 00fh, 08fh, 019h, 0ffh, 0c4h, 05eh, 0fah, 066h, 026h, 08bh ; 0x2130
        DB 047h, 01dh, 066h, 001h, 046h, 0f6h, 066h, 08bh, 046h, 00eh, 066h, 029h, 046h, 012h, 0ffh, 076h ; 0x2140
        DB 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 09fh, 0eah, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h ; 0x2150; e8 -> 0x0bf7 cross-cell
        DB 0fah, 066h, 0c7h, 046h, 00eh, 000h, 000h, 000h, 000h, 066h, 083h, 07eh, 0fah, 000h, 074h, 009h ; 0x2160
        DB 066h, 083h, 07eh, 012h, 000h, 00fh, 08fh, 06eh, 0feh, 0c4h, 05eh, 00ah, 026h, 0c6h, 007h, 000h ; 0x2170
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x2180
FN2187:
@Op14_2187$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x2187
        DB 0d8h, 0b8h, 020h, 000h                      ; 0x2190
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2194 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 089h, 046h    ; 0x2199
        DB 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0dfh, 0f1h, 083h, 0c4h, 004h, 089h, 056h ; 0x21a0; e8 -> 0x138a cross-cell
        DB 0f4h, 089h, 046h, 0f2h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 02dh, 066h, 089h, 046h, 0eeh ; 0x21b0
        DB 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh          ; 0x21c0
        CALL    FAR PTR @Op7_0ed2$qnv                  ; 0x21c6 9a +st3 -> (7,0x0ed2) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h                ; 0x21cb
        DB 0ech, 089h, 046h, 0eah, 066h, 0c7h, 046h, 0f6h, 000h, 000h, 000h, 000h, 066h, 08bh, 046h, 00ah ; 0x21d0
        DB 066h, 001h, 046h, 00eh, 0e9h, 02bh, 001h, 0ebh, 018h, 0c4h, 05eh, 0eeh, 066h, 026h, 08bh, 047h ; 0x21e0
        DB 040h, 066h, 001h, 046h, 0eah, 0c4h, 05eh, 0eeh, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h ; 0x21f0
        DB 0eeh, 0c4h, 05eh, 0eeh, 066h, 026h, 08bh, 047h, 040h, 066h, 003h, 046h, 0eah, 066h, 08bh, 056h ; 0x2200
        DB 0f2h, 066h, 003h, 056h, 00ah, 066h, 03bh, 0c2h, 07fh, 00bh, 0c4h, 05eh, 0eeh, 066h, 026h, 083h ; 0x2210
        DB 07fh, 008h, 000h, 075h, 0c4h, 066h, 08bh, 046h, 0eeh, 066h, 089h, 046h, 0e6h, 0c4h, 05eh, 0e6h ; 0x2220
        DB 066h, 026h, 08bh, 047h, 040h, 066h, 08bh, 056h, 0f2h, 066h, 003h, 056h, 00ah, 066h, 02bh, 056h ; 0x2230
        DB 0eah, 066h, 02bh, 0c2h, 066h, 089h, 046h, 0e2h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0deh ; 0x2240
        DB 0ebh, 077h, 0c4h, 05eh, 0e6h, 026h, 083h, 07fh, 010h, 001h, 075h, 01eh, 0c4h, 05eh, 0e6h, 026h ; 0x2250
        DB 0ffh, 077h, 03eh, 026h, 0ffh, 077h, 03ch    ; 0x2260
        CALL    FAR PTR @Op15_09d6$qnv                 ; 0x2267 9a +st3 -> (15,0x09d6) EMITTED
        DB 066h, 0c1h, 0e0h, 010h                      ; 0x226c
        DB 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 0ebh, 024h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh ; 0x2270
        DB 047h, 01dh, 066h, 02bh, 046h, 00ah, 066h, 03bh, 046h, 0e2h, 07eh, 006h, 066h, 08bh, 046h, 0e2h ; 0x2280
        DB 0ebh, 00ch, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 01dh, 066h, 02bh, 046h, 00ah, 066h, 001h ; 0x2290
        DB 046h, 0f6h, 066h, 08bh, 046h, 0e2h, 066h, 001h, 046h, 00ah, 0c4h, 05eh, 0e6h, 066h, 026h, 08bh ; 0x22a0
        DB 047h, 008h, 066h, 089h, 046h, 0e6h, 066h, 083h, 07eh, 0e6h, 000h, 074h, 00ch, 0c4h, 05eh, 0e6h ; 0x22b0
        DB 066h, 026h, 08bh, 047h, 040h, 066h, 089h, 046h, 0e2h, 066h, 08bh, 046h, 00ah, 066h, 03bh, 046h ; 0x22c0
        DB 00eh, 07dh, 010h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh, 046h, 00ah, 00fh ; 0x22d0
        DB 08fh, 06fh, 0ffh, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 01dh, 066h, 001h, 046h, 0f2h, 066h ; 0x22e0
        DB 08bh, 046h, 00ah, 066h, 029h, 046h, 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0f6h ; 0x22f0; e8 -> 0x0bf7 cross-cell
        DB 0e8h, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 0c7h, 046h, 00ah, 000h, 000h ; 0x2300; e8 -> 0x-187a cross-cell
        DB 000h, 000h, 066h, 083h, 07eh, 0fah, 000h, 074h, 009h, 066h, 083h, 07eh, 00eh, 000h, 00fh, 08fh ; 0x2310
        DB 0c5h, 0feh, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2320
FN232f:
        DB 08ch                                        ; 0x232f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x2330
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x233c 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 00eh, 000h, 07eh, 074h, 08bh, 05eh, 00eh, 08eh, 046h, 008h, 003h, 05eh ; 0x2341
        DB 006h, 026h, 08ah, 04fh, 0ffh, 08ah, 0c1h, 098h, 03dh, 020h, 000h, 074h, 010h, 08ah, 0c1h, 098h ; 0x2350
        DB 03dh, 009h, 000h, 074h, 008h, 08ah, 0c1h, 098h, 03dh, 00dh, 000h, 075h, 005h, 0b8h, 001h, 000h ; 0x2360
        DB 0ebh, 002h, 033h, 0c0h, 00bh, 0c0h, 074h, 044h, 0ebh, 004h, 066h, 0ffh, 046h, 00eh, 066h, 08bh ; 0x2370
        DB 046h, 00eh, 066h, 03bh, 046h, 00ah, 07dh, 032h, 0c4h, 05eh, 006h, 003h, 05eh, 00eh, 026h, 08ah ; 0x2380
        DB 007h, 088h, 046h, 0fdh, 08ah, 046h, 0fdh, 098h, 03dh, 020h, 000h, 074h, 012h, 08ah, 046h, 0fdh ; 0x2390
        DB 098h, 03dh, 009h, 000h, 074h, 009h, 08ah, 046h, 0fdh, 098h, 03dh, 00dh, 000h, 075h, 005h, 0b8h ; 0x23a0
        DB 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00bh, 0c0h, 075h, 0c0h, 0ebh, 070h, 066h, 083h, 07eh, 00eh ; 0x23b0
        DB 000h, 07eh, 013h, 0c4h, 05eh, 006h, 003h, 05eh, 00eh, 026h, 08ah, 007h, 098h, 03dh, 0fah, 0ffh ; 0x23c0
        DB 075h, 004h, 0ebh, 058h, 0ebh, 056h, 0ebh, 004h, 066h, 0ffh, 04eh, 00eh, 066h, 083h, 07eh, 00eh ; 0x23d0
        DB 000h, 07eh, 049h, 08bh, 05eh, 00eh, 08eh, 046h, 008h, 003h, 05eh, 006h, 026h, 08ah, 047h, 0ffh ; 0x23e0
        DB 098h, 03dh, 0fah, 0ffh, 074h, 036h, 08bh, 05eh, 00eh, 08eh, 046h, 008h, 003h, 05eh, 006h, 026h ; 0x23f0
        DB 08ah, 047h, 0ffh, 088h, 046h, 0fch, 08ah, 046h, 0fch, 098h, 03dh, 020h, 000h, 074h, 012h, 08ah ; 0x2400
        DB 046h, 0fch, 098h, 03dh, 009h, 000h, 074h, 009h, 08ah, 046h, 0fch, 098h, 03dh, 00dh, 000h, 075h ; 0x2410
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00bh, 0c0h, 074h, 0ach, 08bh, 056h, 010h, 08bh ; 0x2420
        DB 046h, 00eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2430
@Op14_2439$qnv LABEL BYTE                        ; = 0x2439 (XL0715 mint)
        DD      FAR PTR @Op14_660a$qnv                  ; 0x2439 +st3 -> (14,0x660a) EMITTED
        DB 087h, 020h, 0fah ; 0x243d
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2440
@Op14_2447$qnv LABEL BYTE                        ; = 0x2447 (XL0715 mint)
        DD      FAR PTR @Op13_690f$qnv                  ; 0x2447 +st3 -> (13,0x690f) EMITTED
        DB 08fh, 040h, 0f6h, 0ffh, 000h ; 0x244b
        DB 000h, 000h, 000h, 000h, 000h ; 0x2450
@Op14_2455$qnv LABEL BYTE                        ; = 0x2455 (XL0715 mint)
        DD      FAR PTR @Op13_690f$qnv                  ; 0x2455 +st3 -> (13,0x690f) EMITTED
        DB 08fh, 040h, 0f2h, 0ffh, 000h, 000h, 000h ; 0x2459
        DB 000h, 000h, 000h ; 0x2460
@Op14_2463$qnv LABEL BYTE                        ; = 0x2463 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0d4h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x2463
        DB 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x2470; st5@0x2477 (14,0x2439) RAW/DEBT
        DB 0ffh, 016h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x2480; st5@0x2487 (14,0x2447) RAW/DEBT
        DB 0ffh, 026h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x2490; st5@0x2497 (14,0x2455) RAW/DEBT

; DEBT rows:
;   0x2439 st3 -> (14,0x660a)
;   0x2447 st3 -> (13,0x690f)
;   0x2455 st3 -> (13,0x690f)
;   0x2477 st5 -> (14,0x2439)
;   0x2487 st5 -> (14,0x2447)
;   0x2497 st5 -> (14,0x2455)

SEG14C  ENDS
        END
