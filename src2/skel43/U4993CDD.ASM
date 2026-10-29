; U4993CDD.ASM - UNLOCK.EXE ord-14 cell [0x2499,0x3cdd) (6212 B of 26256; seg 14 gid 0x1068, census band).
; NEAR TWIN (measured this session): fixup tables identical (272/272); data differs at SEVEN per-binary immediate sites (14 B in 7 clusters of 2 B: [0x19c7,0x19c9) H=44 61 U=2c 58; [0x65e0,0x65e2) H=48 61 U=30 58; [0x65e4,0x65e6) same pair; [0x65ee,0x65f0) H=50 61 U=38 58; [0x65f2,0x65f4) H=4c 61 U=34 58; [0x65f7,0x65f9) H=54 61 U=3c 58; [0x6600,0x6602) H=58 61 U=40 58) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 57 fns (1E-class) 11,715 B + 36 runs 14,541 B = 26,256 checksum-true (both binaries, identical span tables); 272 fixups by-tgt 1:90 13:15 16:6 25:7 28:24 7:36 d:18 e:72 f:4; by-stype st2 19 / st3 216 / st5 37; 182 far-call sites.
; zone md5 54ec92c49f8a32a96667de28755f9c2c fixups 40 span 6212 B
; DEBT CLASSES: st3 -> (13,{690f,6944,69cb,6a59}) + (22,03b1) neighbor providers (NEW EXT43 scaffold mints); (7,*)(15,*)(19,*)(22,03dd)(37,0ddd)(37,103c)(40,*)(1,*) real providers (landed); st2 (14,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C group in both EXE RSPs target-offset order (the S43PA4 split: SEG11C..SEG13C cushions S43PA4A slot between the SEG10C/SEG14C bands); BYTE SEGDEF at the 0x2499 start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w2, org run 20261024-0252, lane ExeW2. PARKED UNWIRED.

        .286

        EXTRN   @Op19_0860$qnv:FAR
        EXTRN   @Op19_0d5d$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op22_03b1$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op37_103c$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op40_030b$qnv:FAR
        EXTRN   @Op7_081d$qnv:FAR
        EXTRN   @Op7_094a$qnv:FAR
        EXTRN   @Op7_0be4$qnv:FAR
        EXTRN   @Op7_0ed2$qnv:FAR
        EXTRN   @Op7_1378$qnv:FAR
        EXTRN   @Op14_0000$qnv:FAR
        EXTRN   @Op14_660a$qnv:FAR

        PUBLIC  @Op14_2499$qnv
        PUBLIC  @Op14_3cb9$qnv
        PUBLIC  @Op14_3cc7$qnv
SEG14C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG14C

FN2499:
@Op14_2499$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x2499
        DB 01eh, 08eh, 0d8h, 0b8h, 0cah, 000h          ; 0x24a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x24a6 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x24ab
        DB      0ffh, 0ffh              ; 0x24ac +st2 -> (14,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op14_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh ; 0x24ae
        DB 0ffh                                        ; 0x24b0
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x24b1 9a +st3 -> (40,0x0000) EMITTED
        DB 06ah, 000h, 016h, 08dh, 046h, 0d0h, 050h, 066h, 0ffh, 076h ; 0x24b6
        DB 012h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0efh, 0efh, 083h, 0c4h, 00eh, 089h, 056h ; 0x24c0; e8 -> 0x14ba cross-cell
        DB 0ceh, 089h, 046h, 0cch, 066h, 083h, 07eh, 01ah, 000h, 074h, 012h, 0c4h, 05eh, 01ah, 066h, 026h ; 0x24d0
        DB 08bh, 047h, 00ch, 0c4h, 05eh, 01ah, 066h, 026h, 02bh, 047h, 004h, 0ebh, 003h, 066h, 033h, 0c0h ; 0x24e0
        DB 066h, 089h, 046h, 0c8h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h, 086h, 050h, 0ffh, 066h ; 0x24f0
        DB 089h, 086h, 04ch, 0ffh, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h, 086h, 058h, 0ffh, 066h ; 0x2500
        DB 089h, 086h, 054h, 0ffh, 066h, 0c7h, 086h, 05ch, 0ffh, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 0c7h, 086h ; 0x2510
        DB 060h, 0ffh, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 08bh, 046h, 012h, 066h, 02bh, 046h, 0d0h, 066h, 089h ; 0x2520
        DB 046h, 0b0h, 066h, 083h, 07eh, 00eh, 000h, 075h, 008h, 066h, 0c7h, 046h, 00ah, 000h, 000h, 000h ; 0x2530
        DB 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh, 046h, 012h, 075h, 067h, 0c4h ; 0x2540
        DB 05eh, 006h, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 006h, 026h, 08bh, 057h ; 0x2550
        DB 012h, 026h, 08bh, 047h, 010h, 0ebh, 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 021h ; 0x2560; e8 -> 0x0c92 cross-cell
        DB 0e7h, 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 03eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x2570; e8 -> 0x0bad cross-cell
        DB 02bh, 0e6h, 083h, 0c4h, 004h, 089h, 056h, 094h, 089h, 046h, 092h, 0c4h, 05eh, 092h, 066h, 026h ; 0x2580
        DB 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 092h, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h ; 0x2590
        DB 010h, 0ebh, 00dh, 0ffh, 076h, 094h, 0ffh, 076h, 092h, 00eh, 0e8h, 0e5h, 0e6h, 083h, 0c4h, 004h ; 0x25a0; e8 -> 0x0c92 cross-cell
        DB 00bh, 0c2h, 00fh, 085h, 06ah, 002h, 066h, 083h, 07eh, 00ah, 000h, 00fh, 084h, 061h, 002h, 08bh ; 0x25b0
        DB 05eh, 00eh, 08eh, 046h, 00ch, 003h, 05eh, 00ah, 026h, 08ah, 047h, 0ffh, 098h, 03dh, 00dh, 000h ; 0x25c0
        DB 00fh, 085h, 04ch, 002h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c9h, 0e8h, 083h, 0c4h ; 0x25d0; e8 -> 0x0ea7 cross-cell; e8 -> 0x-159d cross-cell
        DB 004h, 089h, 056h, 090h, 089h, 046h, 08eh, 0c4h, 05eh, 0cch, 026h, 0c6h, 047h, 042h, 001h, 066h ; 0x25e0
        DB 0ffh, 076h, 0d0h, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 090h, 00eh, 0e8h, 0dfh, 016h, 083h, 0c4h ; 0x25f0; e8 -> 0x3cdd cross-cell
        DB 008h, 0c4h, 05eh, 0cch, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0cch, 026h ; 0x2600
        DB 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00dh, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 00eh ; 0x2610
        DB 0e8h, 06fh, 0e6h, 083h, 0c4h, 004h, 089h, 056h, 08ch, 089h, 046h, 08ah, 066h, 083h, 07eh, 08ah ; 0x2620; e8 -> 0x0c92 cross-cell
        DB 000h, 00fh, 084h, 0dch, 001h, 06ah, 001h, 0ffh, 076h, 090h, 0ffh, 076h, 08eh, 0ffh, 076h, 08ch ; 0x2630
        DB 0ffh, 076h, 08ah, 00eh, 0e8h, 0ffh, 0e3h, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 066h, 026h, 083h ; 0x2640; e8 -> 0x0a46 cross-cell
        DB 07fh, 031h, 000h, 00fh, 084h, 0c7h, 000h, 06ah, 018h ; 0x2650
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x2659 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h                                  ; 0x265e
        DB 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 00fh, 084h, 082h, 000h, 0c7h, 046h, 0e0h ; 0x2660
        DB 00eh, 000h, 066h, 08bh, 046h, 0fah, 066h, 089h, 046h, 086h, 066h, 083h, 07eh, 086h, 000h, 074h ; 0x2670
        DB 008h, 08bh, 056h, 088h, 08bh, 046h, 086h, 0ebh, 010h, 06ah, 018h ; 0x2680
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x268b 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 088h, 089h, 046h, 086h, 00bh, 0c2h, 074h, 045h, 0c4h, 05eh, 086h ; 0x2690
        DB 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 086h, 066h, 026h ; 0x26a0
        DB 089h, 007h, 0c4h, 05eh, 086h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 026h, 089h, 047h, 00ch ; 0x26b0
        DB 0c4h, 05eh, 086h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 086h, 066h, 026h, 0c7h, 047h, 010h ; 0x26c0
        DB 0f0h, 0d8h, 0ffh, 0ffh, 0c4h, 05eh, 086h, 066h, 026h, 0c7h, 047h, 014h, 0f0h, 0d8h, 0ffh, 0ffh ; 0x26d0
        DB 0ebh, 000h, 08bh, 056h, 088h, 08bh, 046h, 086h, 0c7h, 046h, 0e0h, 006h, 000h, 0ebh, 000h, 08bh ; 0x26e0
        DB 056h, 0fch, 08bh, 046h, 0fah, 0c4h, 05eh, 08eh, 026h, 089h, 057h, 033h, 026h, 089h, 047h, 031h ; 0x26f0
        DB 0c4h, 05eh, 08eh, 026h, 0ffh, 077h, 033h, 026h, 0ffh, 077h, 031h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x2700
        DB 077h, 033h, 026h, 0ffh, 077h, 031h, 0b9h, 018h, 000h ; 0x2710
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x2719 9a +st3 -> (1,0x480f) EMITTED
        DB 066h, 0b8h                                  ; 0x271e
        DB 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h, 086h, 038h, 0ffh, 066h, 089h, 086h, 034h, 0ffh, 066h, 0b8h ; 0x2720
        DB 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h, 086h, 040h, 0ffh, 066h, 089h, 086h, 03ch, 0ffh, 066h, 0c7h ; 0x2730
        DB 086h, 044h, 0ffh, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 0c7h, 086h, 048h, 0ffh, 0f0h, 0d8h, 0ffh, 0ffh ; 0x2740
        DB 06ah, 001h, 016h, 08dh, 086h, 034h, 0ffh, 050h, 0ffh, 076h, 090h, 0ffh, 076h, 08eh, 00eh, 0e8h ; 0x2750; e8 -> 0x1980 cross-cell
        DB 01eh, 0f2h, 083h, 0c4h, 00ah, 066h, 081h, 0beh, 034h, 0ffh, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 012h ; 0x2760
        DB 066h, 0ffh, 0b6h, 034h, 0ffh, 0ffh, 076h, 090h, 0ffh, 076h, 08eh, 00eh, 0e8h, 061h, 0f1h, 083h ; 0x2770; e8 -> 0x18e0 cross-cell
        DB 0c4h, 008h, 066h, 081h, 0beh, 038h, 0ffh, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 012h, 066h, 0ffh, 0b6h ; 0x2780
        DB 038h, 0ffh, 0ffh, 076h, 090h, 0ffh, 076h, 08eh, 00eh, 0e8h, 094h, 0f1h, 083h, 0c4h, 008h, 0c4h ; 0x2790; e8 -> 0x1930 cross-cell
        DB 05eh, 08ah, 066h, 026h, 08bh, 047h, 02dh, 066h, 089h, 046h, 0b8h, 0ffh, 076h, 08ch, 0ffh, 076h ; 0x27a0
        DB 08ah, 00eh, 0e8h, 0d5h, 0ebh, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h ; 0x27b0; e8 -> 0x138a cross-cell
        DB 004h, 066h, 050h, 0ffh, 076h, 0bah, 0ffh, 076h, 0b8h ; 0x27c0
        CALL    FAR PTR @Op7_0ed2$qnv                  ; 0x27c9 9a +st3 -> (7,0x0ed2) EMITTED
        DB 066h, 0c1h                                  ; 0x27ce
        DB 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 05ah, 066h, 02bh, 0d0h, 0c4h ; 0x27d0
        DB 05eh, 0b8h, 066h, 026h, 08bh, 047h, 040h, 066h, 02bh, 0c2h, 066h, 089h, 046h, 0b4h, 0ffh, 076h ; 0x27e0
        DB 01ch, 0ffh, 076h, 01ah, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h ; 0x27f0
        DB 0ffh, 076h, 090h, 0ffh, 076h, 08eh, 00eh, 0e8h, 08fh, 0fch, 083h, 0c4h, 018h, 0ebh, 00fh, 0ebh ; 0x2800; e8 -> 0x2499 intra-cell
        DB 00dh, 0ffh, 076h, 090h, 0ffh, 076h, 08eh, 00eh, 0e8h, 08bh, 0e8h, 083h, 0c4h, 004h, 0ebh, 019h ; 0x2810; e8 -> 0x10a6 cross-cell; e8 -> 0x-1360 cross-cell
        DB 066h, 083h, 07eh, 00ah, 000h, 074h, 012h, 066h, 0ffh, 076h, 0d0h, 0ffh, 076h, 0ceh, 0ffh, 076h ; 0x2820
        DB 0cch, 090h, 00eh, 0e8h, 0a7h, 014h, 083h, 0c4h, 008h, 0c4h, 05eh, 0cch, 066h, 026h, 083h, 07fh ; 0x2830; e8 -> 0x3cdd cross-cell
        DB 00ch, 000h, 074h, 00dh, 0c4h, 05eh, 0cch, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch, 0ebh ; 0x2840
        DB 00dh, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 00eh, 0e8h, 0d5h, 0e4h, 083h, 0c4h, 004h, 00bh, 0c2h ; 0x2850; e8 -> 0x0d30 cross-cell
        DB 074h, 037h, 0c4h, 05eh, 0cch, 066h, 026h, 083h, 07fh, 00ch, 000h, 074h, 00dh, 0c4h, 05eh, 0cch ; 0x2860
        DB 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch, 0ebh, 00dh, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch ; 0x2870
        DB 00eh, 0e8h, 0ach, 0e4h, 083h, 0c4h, 004h, 089h, 056h, 0ceh, 089h, 046h, 0cch, 0c4h, 05eh, 0cch ; 0x2880; e8 -> 0x0d30 cross-cell
        DB 066h, 026h, 08bh, 047h, 01dh, 066h, 029h, 046h, 0b0h, 0e9h, 0f1h, 013h, 0c4h, 05eh, 0cch, 066h ; 0x2890
        DB 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0cch, 026h, 08bh, 057h, 012h, 026h, 08bh ; 0x28a0
        DB 047h, 010h, 0ebh, 00dh, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 00eh, 0e8h, 0d4h, 0e3h, 083h, 0c4h ; 0x28b0; e8 -> 0x0c92 cross-cell
        DB 004h, 089h, 056h, 090h, 089h, 046h, 08eh, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 02dh, 066h ; 0x28c0
        DB 089h, 046h, 0b8h, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 00eh, 0e8h, 0adh, 0eah, 066h, 0c1h, 0e0h ; 0x28d0; e8 -> 0x138a cross-cell
        DB 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 050h, 0ffh, 076h, 0bah, 0ffh, 076h ; 0x28e0
        DB 0b8h                                        ; 0x28f0
        CALL    FAR PTR @Op7_0ed2$qnv                  ; 0x28f1 9a +st3 -> (7,0x0ed2) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h ; 0x28f6
        DB 0c4h, 004h, 066h, 05ah, 066h, 02bh, 0d0h, 0c4h, 05eh, 0b8h, 066h, 026h, 08bh, 047h, 040h, 066h ; 0x2900
        DB 02bh, 0c2h, 066h, 089h, 046h, 0b4h, 06ah, 001h, 016h, 08dh, 086h, 04ch, 0ffh, 050h, 0ffh, 076h ; 0x2910
        DB 0ceh, 0ffh, 076h, 0cch, 00eh, 0e8h, 058h, 0f0h, 083h, 0c4h, 00ah, 066h, 081h, 0beh, 054h, 0ffh ; 0x2920; e8 -> 0x1980 cross-cell
        DB 0f0h, 0d8h, 0ffh, 0ffh, 074h, 007h, 066h, 08bh, 086h, 054h, 0ffh, 0ebh, 003h, 066h, 033h, 0c0h ; 0x2930
        DB 066h, 050h, 066h, 081h, 0beh, 058h, 0ffh, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 007h, 066h, 08bh, 086h ; 0x2940
        DB 058h, 0ffh, 0ebh, 003h, 066h, 033h, 0c0h, 066h, 05ah, 066h, 003h, 0d0h, 066h, 08bh, 046h, 0c8h ; 0x2950
        DB 066h, 02bh, 0c2h, 066h, 089h, 046h, 0c4h, 0c4h, 05eh, 0cch, 066h, 026h, 083h, 07fh, 00ch, 000h ; 0x2960
        DB 074h, 00dh, 0c4h, 05eh, 0cch, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch, 0ebh, 00dh, 0ffh ; 0x2970
        DB 076h, 0ceh, 0ffh, 076h, 0cch, 00eh, 0e8h, 0a7h, 0e3h, 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 019h ; 0x2980; e8 -> 0x0d30 cross-cell
        DB 066h, 081h, 0beh, 05ch, 0ffh, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 007h, 066h, 08bh, 086h, 05ch, 0ffh ; 0x2990
        DB 0ebh, 003h, 066h, 033h, 0c0h, 066h, 029h, 046h, 0c4h, 0c4h, 05eh, 0cch, 066h, 026h, 081h, 07fh ; 0x29a0
        DB 01dh, 000h, 001h, 000h, 000h, 07eh, 008h, 066h, 0b8h, 000h, 001h, 000h, 000h, 0ebh, 008h, 0c4h ; 0x29b0
        DB 05eh, 0cch, 066h, 026h, 08bh, 047h, 01dh, 066h, 089h, 046h, 0a0h, 016h, 08dh, 046h, 0bch, 050h ; 0x29c0
        DB 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh, 046h, 0a0h, 075h, 005h, 0b8h, 001h ; 0x29d0
        DB 000h, 0ebh, 002h, 033h, 0c0h, 050h, 066h, 0ffh, 076h, 0a0h, 0c4h, 05eh, 0cch, 066h, 026h, 083h ; 0x29e0
        DB 07fh, 043h, 000h, 074h, 010h, 0c4h, 05eh, 0cch, 026h, 0c4h, 05fh, 043h, 026h, 08bh, 057h, 002h ; 0x29f0
        DB 026h, 08bh, 007h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 052h, 050h, 08bh, 046h, 0cch, 005h, 035h ; 0x2a00
        DB 000h, 0ffh, 076h, 0ceh, 050h, 066h, 0ffh, 076h, 0b4h, 0ffh, 076h, 0bah, 0ffh, 076h, 0b8h ; 0x2a10
        CALL    FAR PTR @Op19_0860$qnv                 ; 0x2a1f 9a +st3 -> (19,0x0860) EMITTED
        DB 083h, 0c4h, 01ah, 066h, 00fh, 0bfh, 046h, 0bch, 066h, 089h, 046h, 08ah ; 0x2a24
        DB 0c4h, 05eh, 0b8h, 026h, 083h, 07fh, 02eh, 000h, 074h, 008h, 066h, 0c7h, 046h, 08ah, 000h, 000h ; 0x2a30
        DB 000h, 000h, 08bh, 046h, 0c2h, 003h, 046h, 0c0h, 066h, 098h, 066h, 050h, 0ffh, 076h, 0ceh, 0ffh ; 0x2a40
        DB 076h, 0cch, 00eh, 0e8h, 0c2h, 0edh, 083h, 0c4h, 008h, 066h, 083h, 07eh, 0c4h, 000h, 00fh, 08eh ; 0x2a50; e8 -> 0x1818 cross-cell
        DB 05fh, 001h, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh, 046h, 0a0h, 075h, 00dh ; 0x2a60
        DB 066h, 00fh, 0bfh, 046h, 0bch, 066h, 03bh, 046h, 0c4h, 00fh, 08eh, 044h, 001h, 016h, 08dh, 046h ; 0x2a70
        DB 0bch, 050h, 0ffh, 076h, 0c4h, 066h, 0ffh, 076h, 0a0h, 0c4h, 05eh, 0cch, 026h, 0c4h, 05fh, 043h ; 0x2a80
        DB 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 08bh, 046h, 0cch, 005h, 035h, 000h, 0ffh, 076h, 0ceh ; 0x2a90
        DB 050h, 066h, 0ffh, 076h, 0b4h, 0ffh, 076h, 0bah, 0ffh, 076h, 0b8h ; 0x2aa0
        CALL    FAR PTR @Op19_0d5d$qnv                 ; 0x2aab 9a +st3 -> (19,0x0d5d) EMITTED
        DB 083h, 0c4h, 01ah, 089h, 056h, 0aah, 089h, 046h, 0a8h, 066h, 0ffh, 076h, 0a8h, 0c4h, 05eh, 0cch ; 0x2ab0
        DB 066h, 026h, 0ffh, 077h, 01dh, 0c4h, 05eh, 0cch, 026h, 0c4h, 05fh, 043h, 026h, 0ffh, 077h, 002h ; 0x2ac0
        DB 026h, 0ffh, 037h, 00eh, 0e8h, 058h, 0f8h, 083h, 0c4h, 00ch, 089h, 056h, 0aeh, 089h, 046h, 0ach ; 0x2ad0; e8 -> 0x232f cross-cell
        DB 066h, 083h, 07eh, 0ach, 000h, 075h, 008h, 066h, 08bh, 046h, 0a8h, 066h, 089h, 046h, 0ach, 066h ; 0x2ae0
        DB 08bh, 046h, 0ach, 066h, 03bh, 046h, 0a8h, 07dh, 035h, 016h, 08dh, 046h, 0bch, 050h, 06ah, 000h ; 0x2af0
        DB 066h, 0ffh, 076h, 0ach, 0c4h, 05eh, 0cch, 026h, 0c4h, 05fh, 043h, 026h, 0ffh, 077h, 002h, 026h ; 0x2b00
        DB 0ffh, 037h, 08bh, 046h, 0cch, 005h, 035h, 000h, 0ffh, 076h, 0ceh, 050h, 066h, 0ffh, 076h, 0b4h ; 0x2b10
        DB 0ffh, 076h, 0bah, 0ffh, 076h, 0b8h          ; 0x2b20
        CALL    FAR PTR @Op19_0860$qnv                 ; 0x2b26 9a +st3 -> (19,0x0860) EMITTED
        DB 083h, 0c4h, 01ah, 066h, 08bh                ; 0x2b2b
        DB 046h, 0ach, 066h, 001h, 046h, 0b0h, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh ; 0x2b30
        DB 046h, 0ach, 07fh, 00ah, 066h, 08bh, 046h, 0b0h, 066h, 03bh, 046h, 012h, 075h, 045h, 066h, 0ffh ; 0x2b40
        DB 076h, 0ach, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 090h, 00eh, 0e8h, 080h, 011h, 083h, 0c4h, 008h ; 0x2b50; e8 -> 0x3cdd cross-cell
        DB 066h, 00fh, 0bfh, 046h, 0bch, 0c4h, 05eh, 0cch, 066h, 026h, 03bh, 047h, 03eh, 07dh, 00dh, 066h ; 0x2b60
        DB 00fh, 0bfh, 046h, 0bch, 0c4h, 05eh, 0cch, 066h, 026h, 089h, 047h, 03eh, 08bh, 046h, 0c2h, 003h ; 0x2b70
        DB 046h, 0c0h, 066h, 098h, 066h, 050h, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 00eh, 0e8h, 0e8h, 0ech ; 0x2b80; e8 -> 0x1878 cross-cell; e8 -> 0x-5083 cross-cell
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 0cch, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh ; 0x2b90
        DB 0cch, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00dh, 0ffh, 076h, 0ceh, 0ffh, 076h ; 0x2ba0
        DB 0cch, 00eh, 0e8h, 0ddh, 0e0h, 083h, 0c4h, 004h, 089h, 056h, 0ceh, 089h, 046h, 0cch, 0e9h, 0cch ; 0x2bb0; e8 -> 0x0c92 cross-cell
        DB 010h, 066h, 00fh, 0bfh, 046h, 0bch, 066h, 08bh, 056h, 0c4h, 066h, 02bh, 0d0h, 066h, 089h, 056h ; 0x2bc0
        DB 086h, 0c4h, 05eh, 0cch, 066h, 026h, 083h, 07fh, 01dh, 000h, 074h, 069h, 0c4h, 05eh, 0cch, 026h ; 0x2bd0
        DB 08bh, 047h, 01dh, 0c4h, 05eh, 0cch, 026h, 0c4h, 05fh, 043h, 026h, 08bh, 057h, 002h, 026h, 003h ; 0x2be0
        DB 007h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 047h, 0ffh, 088h, 046h, 084h, 08ah, 046h, 084h, 098h ; 0x2bf0
        DB 03dh, 020h, 000h, 074h, 012h, 08ah, 046h, 084h, 098h, 03dh, 009h, 000h, 074h, 009h, 08ah, 046h ; 0x2c00
        DB 084h, 098h, 03dh, 00dh, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00bh, 0c0h ; 0x2c10
        DB 075h, 023h, 0c4h, 05eh, 0cch, 026h, 08bh, 047h, 01dh, 0c4h, 05eh, 0cch, 026h, 0c4h, 05fh, 043h ; 0x2c20
        DB 026h, 08bh, 057h, 002h, 026h, 003h, 007h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 047h, 0ffh, 098h ; 0x2c30
        DB 03dh, 0fah, 0ffh, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 085h, 066h ; 0x2c40
        DB 083h, 07eh, 00ah, 000h, 00fh, 084h, 066h, 007h, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 01dh ; 0x2c50
        DB 066h, 003h, 046h, 0b0h, 066h, 03bh, 046h, 012h, 00fh, 085h, 052h, 007h, 0c4h, 05eh, 0cch, 066h ; 0x2c60
        DB 026h, 08bh, 047h, 01dh, 066h, 089h, 046h, 080h, 066h, 08bh, 046h, 0b4h, 066h, 03bh, 046h, 080h ; 0x2c70
        DB 07ch, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 086h, 07fh, 0ffh, 0ebh, 020h, 066h ; 0x2c80
        DB 08bh, 046h, 0b4h, 066h, 029h, 046h, 080h, 0c4h, 05eh, 0b8h, 066h, 026h, 08bh, 047h, 008h, 066h ; 0x2c90
        DB 089h, 046h, 0b8h, 0c4h, 05eh, 0b8h, 066h, 026h, 08bh, 047h, 040h, 066h, 089h, 046h, 0b4h, 0c4h ; 0x2ca0
        DB 05eh, 0b8h, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 00ah, 066h, 08bh, 046h, 0b4h, 066h, 03bh ; 0x2cb0
        DB 046h, 080h, 07ch, 0cbh, 066h, 08bh, 046h, 080h, 066h, 029h, 046h, 0b4h, 066h, 083h, 07eh, 016h ; 0x2cc0
        DB 000h, 00fh, 085h, 0afh, 001h, 0c4h, 05eh, 0b8h, 026h, 083h, 07fh, 010h, 001h, 00fh, 085h, 08fh ; 0x2cd0
        DB 001h, 066h, 08bh, 046h, 0b8h, 066h, 089h, 086h, 068h, 0ffh, 0c4h, 05eh, 0b8h, 066h, 026h, 0ffh ; 0x2ce0
        DB 077h, 040h, 0ffh, 076h, 0bah, 0ffh, 076h, 0b8h ; 0x2cf0
        CALL    FAR PTR @Op7_0be4$qnv                  ; 0x2cf8 9a +st3 -> (7,0x0be4) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x2cfd
        DB 089h, 056h, 0bah, 089h, 046h, 0b8h, 0ebh, 00eh, 0c4h, 09eh, 068h, 0ffh, 066h, 026h, 08bh, 047h ; 0x2d00
        DB 00ch, 066h, 089h, 086h, 068h, 0ffh, 066h, 083h, 0beh, 068h, 0ffh, 000h, 074h, 00bh, 0c4h, 09eh ; 0x2d10
        DB 068h, 0ffh, 026h, 083h, 07fh, 010h, 001h, 074h, 0dfh, 066h, 083h, 0beh, 068h, 0ffh, 000h, 074h ; 0x2d20
        DB 021h, 08bh, 046h, 0b8h, 005h, 01ah, 000h, 0ffh, 076h, 0bah, 050h, 08bh, 086h, 068h, 0ffh, 005h ; 0x2d30
        DB 01ah, 000h, 0ffh, 0b6h, 06ah, 0ffh, 050h, 0b9h, 022h, 000h ; 0x2d40
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x2d4a 9a +st3 -> (1,0x480f) EMITTED
        DB 0e9h                                        ; 0x2d4f
        DB 099h, 000h, 0c4h, 05eh, 0b8h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 0c4h, 05eh, 0b8h, 026h, 0c7h ; 0x2d50
        DB 047h, 01ch, 000h, 000h, 0c4h, 05eh, 0b8h, 026h, 0c7h, 047h, 01eh, 000h, 000h, 0c4h, 05eh, 0b8h ; 0x2d60
        DB 026h, 0c7h, 047h, 020h, 0ffh, 0ffh, 0c4h, 05eh, 0b8h, 026h, 0c7h, 047h, 022h, 0ffh, 0ffh, 0c4h ; 0x2d70
        DB 05eh, 0b8h, 026h, 0c7h, 047h, 024h, 0ffh, 0ffh, 0c4h, 05eh, 0b8h, 026h, 0c7h, 047h, 026h, 000h ; 0x2d80
        DB 000h, 0c4h, 05eh, 0b8h, 026h, 0c7h, 047h, 028h, 009h, 000h, 0c4h, 05eh, 0b8h, 026h, 0c7h, 047h ; 0x2d90
        DB 02ah, 000h, 000h, 0c4h, 05eh, 0b8h, 026h, 0c7h, 047h, 02ch, 000h, 000h, 0c4h, 05eh, 0b8h, 026h ; 0x2da0
        DB 0c7h, 047h, 02eh, 000h, 000h, 0c4h, 05eh, 0b8h, 026h, 0c7h, 047h, 030h, 000h, 000h, 0c4h, 05eh ; 0x2db0
        DB 0b8h, 026h, 0c7h, 047h, 036h, 0ffh, 0ffh, 0c4h, 05eh, 0b8h, 026h, 0c7h, 047h, 03ah, 001h, 000h ; 0x2dc0
        DB 0c4h, 05eh, 0b8h, 026h, 0c7h, 047h, 034h, 0ffh, 0ffh, 0c4h, 05eh, 0b8h, 026h, 0c7h, 047h, 038h ; 0x2dd0
        DB 001h, 000h, 0c4h, 05eh, 0b8h, 026h, 0c7h, 047h, 032h, 000h, 000h, 0ffh, 076h, 0ceh, 0ffh, 076h ; 0x2de0
        DB 0cch, 00eh, 0e8h, 002h, 0deh, 083h, 0c4h, 004h, 089h, 096h, 066h, 0ffh, 089h, 086h, 064h, 0ffh ; 0x2df0; e8 -> 0x0bf7 cross-cell
        DB 066h, 083h, 0beh, 064h, 0ffh, 000h, 074h, 068h, 0c4h, 05eh, 0cch, 066h, 026h, 0ffh, 077h, 01dh ; 0x2e00
        DB 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 0ffh, 076h, 0bah, 0ffh, 076h, 0b8h ; 0x2e10
        CALL    FAR PTR @Op7_081d$qnv                  ; 0x2e1c 9a +st3 -> (7,0x081d) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 0b8h, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 041h, 0ebh ; 0x2e21
        DB 028h, 0c4h, 05eh, 0b8h, 066h, 026h, 08bh, 047h, 008h, 0c4h, 09eh, 064h, 0ffh, 066h, 026h, 089h ; 0x2e30
        DB 047h, 02dh, 0ffh, 0b6h, 066h, 0ffh, 0ffh, 0b6h, 064h, 0ffh, 00eh, 0e8h, 0a9h, 0ddh, 083h, 0c4h ; 0x2e40; e8 -> 0x0bf7 cross-cell
        DB 004h, 089h, 096h, 066h, 0ffh, 089h, 086h, 064h, 0ffh, 066h, 083h, 0beh, 064h, 0ffh, 000h, 074h ; 0x2e50
        DB 00fh, 0c4h, 09eh, 064h, 0ffh, 066h, 026h, 08bh, 047h, 02dh, 066h, 03bh, 046h, 0b8h, 074h, 0c1h ; 0x2e60
        DB 066h, 08bh, 046h, 0b8h, 066h, 089h, 086h, 07ah, 0ffh, 066h, 08bh, 046h, 00eh, 066h, 089h, 086h ; 0x2e70
        DB 076h, 0ffh, 0ebh, 02ch, 066h, 08bh, 046h, 016h, 066h, 089h, 086h, 07ah, 0ffh, 066h, 08bh, 046h ; 0x2e80
        DB 0b8h, 066h, 089h, 086h, 072h, 0ffh, 0c4h, 05eh, 016h, 066h, 08bh, 086h, 072h, 0ffh, 066h, 026h ; 0x2e90
        DB 089h, 047h, 00ch, 0c4h, 05eh, 016h, 066h, 026h, 08bh, 047h, 040h, 066h, 089h, 086h, 076h, 0ffh ; 0x2ea0
        DB 066h, 083h, 07eh, 0c4h, 000h, 00fh, 08eh, 023h, 001h, 016h, 08dh, 046h, 0bch, 050h, 0ffh, 076h ; 0x2eb0
        DB 086h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h, 06ah, 000h, 066h, 0ffh ; 0x2ec0
        DB 0b6h, 076h, 0ffh, 0ffh, 0b6h, 07ch, 0ffh, 0ffh, 0b6h, 07ah, 0ffh ; 0x2ed0
        CALL    FAR PTR @Op19_0d5d$qnv                 ; 0x2edb 9a +st3 -> (19,0x0d5d) EMITTED
        DB 083h, 0c4h, 01ah, 089h, 056h, 0aah, 089h, 046h, 0a8h, 066h, 08bh, 046h, 0a8h, 066h, 03bh, 046h ; 0x2ee0
        DB 00eh, 075h, 00ah, 066h, 08bh, 046h, 0a8h, 066h, 089h, 046h, 0ach, 0ebh, 01bh, 066h, 0ffh, 076h ; 0x2ef0
        DB 0a8h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h, 020h, 0f4h, 083h ; 0x2f00; e8 -> 0x232f cross-cell
        DB 0c4h, 00ch, 089h, 056h, 0aeh, 089h, 046h, 0ach, 066h, 083h, 07eh, 0ach, 000h, 00fh, 085h, 0b9h ; 0x2f10
        DB 000h, 0c4h, 05eh, 0cch, 066h, 026h, 083h, 07fh, 01dh, 000h, 074h, 008h, 080h, 07eh, 085h, 000h ; 0x2f20
        DB 00fh, 085h, 0a6h, 000h, 0c4h, 05eh, 0cch, 066h, 026h, 083h, 07fh, 043h, 000h, 074h, 010h, 0c4h ; 0x2f30
        DB 05eh, 0cch, 026h, 0c4h, 05fh, 043h, 026h, 08bh, 057h, 002h, 026h, 08bh, 007h, 0ebh, 004h, 033h ; 0x2f40
        DB 0d2h, 033h, 0c0h, 089h, 056h, 09ah, 089h, 046h, 098h, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h ; 0x2f50
        DB 01dh, 066h, 089h, 046h, 09ch, 0c6h, 046h, 097h, 001h, 0ebh, 048h, 0c4h, 05eh, 098h, 026h, 08ah ; 0x2f60
        DB 007h, 098h, 03dh, 0fah, 0ffh, 074h, 036h, 0c4h, 05eh, 098h, 0ffh, 046h, 098h, 026h, 08ah, 007h ; 0x2f70
        DB 088h, 086h, 071h, 0ffh, 08ah, 086h, 071h, 0ffh, 098h, 03dh, 020h, 000h, 074h, 014h, 08ah, 086h ; 0x2f80
        DB 071h, 0ffh, 098h, 03dh, 009h, 000h, 074h, 00ah, 08ah, 086h, 071h, 0ffh, 098h, 03dh, 00dh, 000h ; 0x2f90
        DB 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00bh, 0c0h, 074h, 006h, 0c6h, 046h, 097h ; 0x2fa0
        DB 000h, 0ebh, 00eh, 066h, 08bh, 046h, 09ch, 066h, 0ffh, 04eh, 09ch, 066h, 083h, 0f8h, 000h, 07fh ; 0x2fb0
        DB 0aah, 0c4h, 05eh, 0cch, 066h, 026h, 083h, 07fh, 01dh, 000h, 074h, 006h, 080h, 07eh, 097h, 000h ; 0x2fc0
        DB 074h, 008h, 066h, 08bh, 046h, 0a8h, 066h, 089h, 046h, 0ach, 0ebh, 035h, 066h, 08bh, 046h, 00eh ; 0x2fd0
        DB 066h, 089h, 046h, 0ach, 066h, 089h, 046h, 0a8h, 016h, 08dh, 046h, 0bch, 050h, 06ah, 000h, 066h ; 0x2fe0
        DB 0ffh, 076h, 0ach, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h, 06ah, 000h, 066h, 0ffh, 0b6h, 076h ; 0x2ff0
        DB 0ffh, 0ffh, 0b6h, 07ch, 0ffh, 0ffh, 0b6h, 07ah, 0ffh ; 0x3000
        CALL    FAR PTR @Op19_0860$qnv                 ; 0x3009 9a +st3 -> (19,0x0860) EMITTED
        DB 083h, 0c4h                                  ; 0x300e
        DB 01ah, 066h, 083h, 07eh, 0ach, 000h, 00fh, 08eh, 046h, 002h, 0c4h, 05eh, 0cch, 066h, 026h, 083h ; 0x3010
        DB 07fh, 043h, 000h, 074h, 025h, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 01dh, 066h, 003h, 046h ; 0x3020
        DB 0ach, 066h, 040h, 066h, 050h, 0c4h, 05eh, 0cch, 026h, 0ffh, 077h, 045h, 026h, 0ffh, 077h, 043h ; 0x3030
        CALL    FAR PTR @Op22_03b1$qnv                 ; 0x3040 9a +st3 -> (22,0x03b1) EMITTED
        DB 083h, 0c4h, 008h, 0ebh, 01bh, 066h, 08bh, 046h, 0ach, 066h, 040h ; 0x3045
        DB 066h, 050h                                  ; 0x3050
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x3052 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0cch, 026h, 089h, 057h ; 0x3057
        DB 045h, 026h, 089h, 047h, 043h, 066h, 0ffh, 076h, 0ach, 0c4h, 05eh, 0cch, 026h, 0c4h, 05fh, 043h ; 0x3060
        DB 026h, 08bh, 007h, 053h, 006h, 0c4h, 05eh, 0cch, 026h, 003h, 047h, 01dh, 007h, 05bh, 026h, 0ffh ; 0x3070
        DB 077h, 002h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x3080
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x3089 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h                                  ; 0x308e
        DB 00ch, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 03eh, 066h, 03bh, 046h, 08ah, 07eh, 00ch, 0c4h ; 0x3090
        DB 05eh, 0cch, 066h, 08bh, 046h, 08ah, 066h, 026h, 089h, 047h, 03eh, 0c4h, 05eh, 0cch, 066h, 026h ; 0x30a0
        DB 08bh, 047h, 01dh, 066h, 003h, 046h, 0ach, 066h, 050h, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 00eh ; 0x30b0
        DB 0e8h, 0f5h, 0e6h, 083h, 0c4h, 008h, 0c4h, 05eh, 0cch, 026h, 0c4h, 05fh, 043h, 026h, 0c4h, 007h ; 0x30c0; e8 -> 0x17b8 cross-cell
        DB 006h, 0c4h, 05eh, 0cch, 026h, 003h, 047h, 01dh, 08bh, 0d8h, 007h, 026h, 0c6h, 007h, 000h, 066h ; 0x30d0
        DB 08bh, 046h, 0a8h, 066h, 03bh, 046h, 0ach, 07eh, 034h, 066h, 08bh, 086h, 076h, 0ffh, 066h, 03bh ; 0x30e0
        DB 046h, 0ach, 07dh, 029h, 016h, 08dh, 046h, 0bch, 050h, 06ah, 000h, 066h, 0ffh, 076h, 0ach, 0ffh ; 0x30f0
        DB 076h, 00ch, 0ffh, 076h, 00ah, 066h, 06ah, 000h, 066h, 0ffh, 0b6h, 076h, 0ffh, 0ffh, 0b6h, 07ch ; 0x3100
        DB 0ffh, 0ffh, 0b6h, 07ah, 0ffh                ; 0x3110
        CALL    FAR PTR @Op19_0860$qnv                 ; 0x3115 9a +st3 -> (19,0x0860) EMITTED
        DB 083h, 0c4h, 01ah, 08bh, 046h, 0c2h          ; 0x311a
        DB 003h, 046h, 0c0h, 066h, 098h, 0c4h, 05eh, 0cch, 066h, 026h, 03bh, 047h, 021h, 07eh, 017h, 08bh ; 0x3120
        DB 046h, 0c2h, 003h, 046h, 0c0h, 066h, 098h, 066h, 050h, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 00eh ; 0x3130
        DB 0e8h, 035h, 0e7h, 083h, 0c4h, 008h, 080h, 0beh, 07fh, 0ffh, 000h, 074h, 008h, 0c4h, 05eh, 0cch ; 0x3140; e8 -> 0x1878 cross-cell
        DB 026h, 0c6h, 047h, 03dh, 000h, 08bh, 046h, 0ach, 001h, 046h, 00ah, 066h, 08bh, 046h, 0ach, 066h ; 0x3150
        DB 029h, 046h, 00eh, 066h, 083h, 07eh, 016h, 000h, 075h, 042h, 0c4h, 09eh, 07ah, 0ffh, 066h, 026h ; 0x3160
        DB 08bh, 047h, 040h, 066h, 003h, 046h, 0ach, 066h, 089h, 086h, 06ch, 0ffh, 0c4h, 09eh, 07ah, 0ffh ; 0x3170
        DB 066h, 08bh, 086h, 06ch, 0ffh, 066h, 026h, 089h, 047h, 040h, 066h, 08bh, 046h, 0ach, 066h, 001h ; 0x3180
        DB 046h, 0b4h, 0c4h, 09eh, 07ah, 0ffh, 066h, 026h, 08bh, 047h, 012h, 066h, 03bh, 046h, 0cch, 075h ; 0x3190
        DB 009h, 0c4h, 09eh, 07ah, 0ffh, 026h, 0c6h, 047h, 058h, 000h, 0ebh, 045h, 0c4h, 05eh, 0b8h, 066h ; 0x31a0
        DB 026h, 08bh, 047h, 040h, 066h, 02bh, 046h, 0b4h, 066h, 089h, 086h, 068h, 0ffh, 066h, 0ffh, 076h ; 0x31b0
        DB 0ach, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 066h, 0ffh, 0b6h, 068h, 0ffh, 0ffh, 076h, 0bah, 0ffh ; 0x31c0
        DB 076h, 0b8h                                  ; 0x31d0
        CALL    FAR PTR @Op7_1378$qnv                  ; 0x31d2 9a +st3 -> (7,0x1378) EMITTED
        DB 083h, 0c4h, 010h, 089h, 056h, 018h, 089h, 046h, 016h ; 0x31d7
        DB 0c4h, 05eh, 0b8h, 066h, 026h, 08bh, 047h, 040h, 066h, 02bh, 086h, 068h, 0ffh, 066h, 089h, 046h ; 0x31e0
        DB 0b4h, 066h, 083h, 07eh, 00eh, 000h, 075h, 00ah, 066h, 0c7h, 046h, 00ah, 000h, 000h, 000h, 000h ; 0x31f0
        DB 0ebh, 05bh, 066h, 08bh, 046h, 0ach, 066h, 029h, 046h, 0b4h, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch ; 0x3200
        DB 00eh, 0e8h, 093h, 0dch, 083h, 0c4h, 004h, 089h, 056h, 0ceh, 089h, 046h, 0cch, 0ebh, 018h, 0c4h ; 0x3210; e8 -> 0x0ea7 cross-cell
        DB 05eh, 0b8h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0b8h, 0c4h, 05eh, 0b8h, 066h, 026h ; 0x3220
        DB 08bh, 047h, 040h, 066h, 001h, 046h, 0b4h, 0c4h, 05eh, 0b8h, 066h, 026h, 083h, 07fh, 008h, 000h ; 0x3230
        DB 074h, 007h, 066h, 083h, 07eh, 0b4h, 000h, 07ch, 0d6h, 0c4h, 05eh, 0cch, 066h, 08bh, 046h, 0b8h ; 0x3240
        DB 066h, 026h, 089h, 047h, 02dh, 066h, 08bh, 046h, 012h, 066h, 089h, 046h, 0b0h, 0e9h, 05bh, 001h ; 0x3250
        DB 080h, 07eh, 085h, 000h, 00fh, 085h, 01ah, 001h, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 01dh ; 0x3260
        DB 066h, 048h, 066h, 050h, 0c4h, 05eh, 0cch, 066h, 026h, 0ffh, 077h, 01dh, 0c4h, 05eh, 0cch, 026h ; 0x3270
        DB 0c4h, 05fh, 043h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 00eh, 0e8h, 0a1h, 0f0h, 083h, 0c4h ; 0x3280; e8 -> 0x232f cross-cell
        DB 00ch, 089h, 056h, 0aeh, 089h, 046h, 0ach, 066h, 083h, 07eh, 0ach, 000h, 00fh, 08eh, 0e2h, 000h ; 0x3290
        DB 066h, 0ffh, 076h, 0ach, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 090h, 00eh, 0e8h, 02eh, 00ah, 083h ; 0x32a0; e8 -> 0x3cdd cross-cell
        DB 0c4h, 008h, 089h, 056h, 090h, 089h, 046h, 08eh, 0c4h, 05eh, 0cch, 066h, 026h, 0c7h, 047h, 03eh ; 0x32b0
        DB 000h, 000h, 000h, 000h, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 01dh, 0c4h, 05eh, 08eh, 066h ; 0x32c0
        DB 026h, 003h, 047h, 01dh, 0c4h, 05eh, 0b8h, 066h, 026h, 08bh, 057h, 040h, 066h, 02bh, 056h, 0b4h ; 0x32d0
        DB 066h, 03bh, 0c2h, 00fh, 08eh, 09bh, 000h, 016h, 08dh, 046h, 0bch, 050h, 06ah, 001h, 0c4h, 05eh ; 0x32e0
        DB 0cch, 066h, 026h, 0ffh, 077h, 01dh, 0c4h, 05eh, 0cch, 026h, 0c4h, 05fh, 043h, 026h, 0ffh, 077h ; 0x32f0
        DB 002h, 026h, 0ffh, 037h, 08bh, 046h, 0cch, 005h, 035h, 000h, 0ffh, 076h, 0ceh, 050h, 0ffh, 076h ; 0x3300
        DB 0ceh, 0ffh, 076h, 0cch, 00eh, 0e8h, 072h, 0e0h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h ; 0x3310; e8 -> 0x138a cross-cell
        DB 010h, 083h, 0c4h, 004h, 066h, 050h, 0c4h, 05eh, 0cch, 026h, 0ffh, 077h, 02fh, 026h, 0ffh, 077h ; 0x3320
        DB 02dh                                        ; 0x3330
        CALL    FAR PTR @Op7_0ed2$qnv                  ; 0x3331 9a +st3 -> (7,0x0ed2) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h ; 0x3336
        DB 0c4h, 004h, 066h, 05ah, 066h, 02bh, 0d0h, 0c4h, 05eh, 0cch, 026h, 0c4h, 05fh, 02dh, 066h, 026h ; 0x3340
        DB 08bh, 047h, 040h, 066h, 02bh, 0c2h, 066h, 050h, 0c4h, 05eh, 0cch, 026h, 0ffh, 077h, 02fh, 026h ; 0x3350
        DB 0ffh, 077h, 02dh                            ; 0x3360
        CALL    FAR PTR @Op19_0860$qnv                 ; 0x3363 9a +st3 -> (19,0x0860) EMITTED
        DB 083h, 0c4h, 01ah, 08bh, 046h, 0c2h, 003h, 046h ; 0x3368
        DB 0c0h, 066h, 098h, 066h, 050h, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 00eh, 0e8h, 0f9h, 0e4h, 083h ; 0x3370; e8 -> 0x1878 cross-cell
        DB 0c4h, 008h, 080h, 07eh, 085h, 000h, 074h, 01fh, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 00eh, 0e8h ; 0x3380; e8 -> 0x0ea7 cross-cell
        DB 015h, 0dbh, 083h, 0c4h, 004h, 089h, 056h, 090h, 089h, 046h, 08eh, 0c4h, 05eh, 08eh, 066h, 08bh ; 0x3390
        DB 046h, 0b8h, 066h, 026h, 089h, 047h, 02dh, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 01dh, 066h ; 0x33a0
        DB 001h, 046h, 0b0h, 066h, 08bh, 046h, 08eh, 066h, 089h, 046h, 0cch, 0e9h, 0cfh, 008h, 066h, 083h ; 0x33b0
        DB 07eh, 08eh, 000h, 00fh, 084h, 036h, 001h, 0c4h, 05eh, 08eh, 066h, 026h, 083h, 07fh, 01dh, 000h ; 0x33c0
        DB 00fh, 085h, 029h, 001h, 066h, 08bh, 046h, 08eh, 066h, 089h, 046h, 080h, 0c4h, 05eh, 080h, 026h ; 0x33d0
        DB 080h, 07fh, 042h, 000h, 074h, 008h, 0c4h, 05eh, 0cch, 026h, 0c6h, 047h, 042h, 001h, 0c4h, 05eh ; 0x33e0
        DB 080h, 066h, 026h, 08bh, 047h, 02dh, 066h, 089h, 046h, 0a4h, 0c4h, 05eh, 0a4h, 066h, 026h, 08bh ; 0x33f0
        DB 047h, 012h, 066h, 03bh, 046h, 080h, 074h, 017h, 0c4h, 05eh, 0a4h, 066h, 026h, 083h, 07fh, 008h ; 0x3400
        DB 000h, 074h, 00ch, 0c4h, 05eh, 0a4h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0a4h, 0c4h ; 0x3410
        DB 05eh, 0a4h, 066h, 026h, 08bh, 047h, 012h, 066h, 03bh, 046h, 080h, 075h, 046h, 0ffh, 076h, 082h ; 0x3420
        DB 0ffh, 076h, 080h, 00eh, 0e8h, 0c0h, 0d7h, 083h, 0c4h, 004h, 089h, 096h, 07eh, 0ffh, 089h, 086h ; 0x3430; e8 -> 0x0bf7 cross-cell
        DB 07ch, 0ffh, 066h, 083h, 0beh, 07ch, 0ffh, 000h, 074h, 00dh, 066h, 06ah, 000h, 0ffh, 0b6h, 07eh ; 0x3440
        DB 0ffh, 0ffh, 0b6h, 07ch, 0ffh, 0ebh, 00eh, 0c4h, 05eh, 0cch, 066h, 026h, 0ffh, 077h, 01dh, 0ffh ; 0x3450
        DB 076h, 0ceh, 0ffh, 076h, 0cch, 0ffh, 076h, 0a6h, 0ffh, 076h, 0a4h ; 0x3460
        CALL    FAR PTR @Op7_081d$qnv                  ; 0x346b 9a +st3 -> (7,0x081d) EMITTED
        DB 083h, 0c4h, 00ch, 0ffh, 076h, 082h, 0ffh, 076h, 080h, 00eh, 0e8h, 0c0h, 0ddh, 083h, 0c4h, 004h ; 0x3470; e8 -> 0x123d cross-cell
        DB 066h, 08bh, 046h, 080h, 066h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 03ah, 06ah ; 0x3480
        DB 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h    ; 0x3490
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x3497 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h                      ; 0x349c
        DB 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e0h, 01eh, 000h, 06ah, 003h ; 0x34a0
        DB 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h ; 0x34b0
        DB 0c4h, 006h, 0c7h, 046h, 0e0h, 016h, 000h, 0ebh, 000h, 0c4h, 05eh, 0cch, 066h, 026h, 083h, 07fh ; 0x34c0
        DB 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0cch, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh ; 0x34d0
        DB 00dh, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 00eh, 0e8h, 0a7h, 0d7h, 083h, 0c4h, 004h, 00bh, 0c2h ; 0x34e0; e8 -> 0x0c92 cross-cell
        DB 075h, 008h, 066h, 0c7h, 046h, 0cch, 000h, 000h, 000h, 000h, 0e9h, 090h, 007h, 066h, 083h, 07eh ; 0x34f0
        DB 08eh, 000h, 00fh, 084h, 073h, 007h, 0c4h, 05eh, 0cch, 066h, 08bh, 046h, 0b4h, 066h, 026h, 02bh ; 0x3500
        DB 047h, 01dh, 066h, 089h, 046h, 080h, 066h, 08bh, 046h, 0b8h, 066h, 089h, 086h, 07ch, 0ffh, 0ebh ; 0x3510
        DB 01bh, 0c4h, 09eh, 07ch, 0ffh, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 086h, 07ch, 0ffh, 0c4h ; 0x3520
        DB 09eh, 07ch, 0ffh, 066h, 026h, 08bh, 047h, 040h, 066h, 001h, 046h, 080h, 0c4h, 09eh, 07ch, 0ffh ; 0x3530
        DB 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 007h, 066h, 083h, 07eh, 080h, 000h, 07eh, 0d2h, 066h ; 0x3540
        DB 083h, 07eh, 0c4h, 000h, 00fh, 08eh, 0d7h, 001h, 016h, 08dh, 046h, 0bch, 050h, 0ffh, 076h, 086h ; 0x3550
        DB 0c4h, 05eh, 08eh, 066h, 026h, 0ffh, 077h, 01dh, 0c4h, 05eh, 08eh, 066h, 026h, 083h, 07fh, 043h ; 0x3560
        DB 000h, 074h, 010h, 0c4h, 05eh, 08eh, 026h, 0c4h, 05fh, 043h, 026h, 08bh, 057h, 002h, 026h, 08bh ; 0x3570
        DB 007h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 052h, 050h, 08bh, 046h, 08eh, 005h, 035h, 000h, 0ffh ; 0x3580
        DB 076h, 090h, 050h, 066h, 0ffh, 076h, 080h, 0ffh, 0b6h, 07eh, 0ffh, 0ffh, 0b6h, 07ch, 0ffh ; 0x3590
        CALL    FAR PTR @Op19_0d5d$qnv                 ; 0x359f 9a +st3 -> (19,0x0d5d) EMITTED
        DB 083h, 0c4h, 01ah, 089h, 056h, 0aah, 089h, 046h, 0a8h, 0c4h, 05eh, 08eh ; 0x35a4
        DB 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh, 046h, 0a8h, 07eh, 03ch, 066h, 0ffh, 076h, 0a8h, 0c4h ; 0x35b0
        DB 05eh, 08eh, 066h, 026h, 0ffh, 077h, 01dh, 0c4h, 05eh, 08eh, 066h, 026h, 083h, 07fh, 043h, 000h ; 0x35c0
        DB 074h, 010h, 0c4h, 05eh, 08eh, 026h, 0c4h, 05fh, 043h, 026h, 08bh, 057h, 002h, 026h, 08bh, 007h ; 0x35d0
        DB 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 052h, 050h, 00eh, 0e8h, 043h, 0edh, 083h, 0c4h, 00ch, 089h ; 0x35e0; e8 -> 0x232f cross-cell
        DB 056h, 0aeh, 089h, 046h, 0ach, 0ebh, 008h, 066h, 08bh, 046h, 0a8h, 066h, 089h, 046h, 0ach, 066h ; 0x35f0
        DB 083h, 07eh, 0ach, 000h, 075h, 01ah, 0c4h, 05eh, 08eh, 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh ; 0x3600
        DB 046h, 0a8h, 075h, 00ch, 0c4h, 05eh, 08eh, 066h, 026h, 08bh, 047h, 01dh, 066h, 089h, 046h, 0ach ; 0x3610
        DB 066h, 083h, 07eh, 0ach, 000h, 00fh, 085h, 0b9h, 000h, 0c4h, 05eh, 0cch, 066h, 026h, 083h, 07fh ; 0x3620
        DB 01dh, 000h, 074h, 008h, 080h, 07eh, 085h, 000h, 00fh, 085h, 0a6h, 000h, 0c4h, 05eh, 0cch, 066h ; 0x3630
        DB 026h, 083h, 07fh, 043h, 000h, 074h, 010h, 0c4h, 05eh, 0cch, 026h, 0c4h, 05fh, 043h, 026h, 08bh ; 0x3640
        DB 057h, 002h, 026h, 08bh, 007h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h, 09ah, 089h, 046h ; 0x3650
        DB 098h, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 01dh, 066h, 089h, 046h, 09ch, 0c6h, 046h, 097h ; 0x3660
        DB 001h, 0ebh, 048h, 0c4h, 05eh, 098h, 026h, 08ah, 007h, 098h, 03dh, 0fah, 0ffh, 074h, 036h, 0c4h ; 0x3670
        DB 05eh, 098h, 0ffh, 046h, 098h, 026h, 08ah, 007h, 088h, 086h, 07bh, 0ffh, 08ah, 086h, 07bh, 0ffh ; 0x3680
        DB 098h, 03dh, 020h, 000h, 074h, 014h, 08ah, 086h, 07bh, 0ffh, 098h, 03dh, 009h, 000h, 074h, 00ah ; 0x3690
        DB 08ah, 086h, 07bh, 0ffh, 098h, 03dh, 00dh, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h ; 0x36a0
        DB 0c0h, 00bh, 0c0h, 074h, 006h, 0c6h, 046h, 097h, 000h, 0ebh, 00eh, 066h, 08bh, 046h, 09ch, 066h ; 0x36b0
        DB 0ffh, 04eh, 09ch, 066h, 083h, 0f8h, 000h, 07fh, 0aah, 0c4h, 05eh, 0cch, 066h, 026h, 083h, 07fh ; 0x36c0
        DB 01dh, 000h, 074h, 006h, 080h, 07eh, 097h, 000h, 074h, 008h, 066h, 08bh, 046h, 0a8h, 066h, 089h ; 0x36d0
        DB 046h, 0ach, 066h, 08bh, 046h, 0ach, 066h, 03bh, 046h, 0a8h, 07dh, 041h, 066h, 08bh, 046h, 0b4h ; 0x36e0
        DB 066h, 03bh, 046h, 0a8h, 07dh, 037h, 016h, 08dh, 046h, 0bch, 050h, 06ah, 000h, 066h, 0ffh, 076h ; 0x36f0
        DB 0ach, 0c4h, 05eh, 08eh, 026h, 0c4h, 05fh, 043h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 08bh ; 0x3700
        DB 046h, 08eh, 005h, 035h, 000h, 0ffh, 076h, 090h, 050h, 066h, 0ffh, 076h, 080h, 0ffh, 0b6h, 07eh ; 0x3710
        DB 0ffh, 0ffh, 0b6h, 07ch, 0ffh                ; 0x3720
        CALL    FAR PTR @Op19_0860$qnv                 ; 0x3725 9a +st3 -> (19,0x0860) EMITTED
        DB 083h, 0c4h, 01ah, 0ebh, 047h, 0c4h          ; 0x372a
        DB 05eh, 08eh, 066h, 026h, 08bh, 047h, 01dh, 066h, 089h, 046h, 0ach, 066h, 089h, 046h, 0a8h, 016h ; 0x3730
        DB 08dh, 046h, 0bch, 050h, 06ah, 000h, 066h, 0ffh, 076h, 0ach, 0c4h, 05eh, 08eh, 026h, 0c4h, 05fh ; 0x3740
        DB 043h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 08bh, 046h, 08eh, 005h, 035h, 000h, 0ffh, 076h ; 0x3750
        DB 090h, 050h, 066h, 0ffh, 076h, 080h, 0ffh, 0b6h, 07eh, 0ffh, 0ffh, 0b6h, 07ch, 0ffh ; 0x3760
        CALL    FAR PTR @Op19_0860$qnv                 ; 0x376e 9a +st3 -> (19,0x0860) EMITTED
        DB 083h, 0c4h, 01ah, 066h, 083h, 07eh, 0ach, 000h, 00fh, 08eh, 0d2h, 003h, 0c4h ; 0x3773
        DB 05eh, 0cch, 066h, 026h, 083h, 07fh, 043h, 000h, 074h, 025h, 0c4h, 05eh, 0cch, 066h, 026h, 08bh ; 0x3780
        DB 047h, 01dh, 066h, 003h, 046h, 0ach, 066h, 040h, 066h, 050h, 0c4h, 05eh, 0cch, 026h, 0ffh, 077h ; 0x3790
        DB 045h, 026h, 0ffh, 077h, 043h                ; 0x37a0
        CALL    FAR PTR @Op22_03b1$qnv                 ; 0x37a5 9a +st3 -> (22,0x03b1) EMITTED
        DB 083h, 0c4h, 008h, 0ebh, 01bh, 066h          ; 0x37aa
        DB 08bh, 046h, 0ach, 066h, 040h, 066h, 050h    ; 0x37b0
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x37b7 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h                      ; 0x37bc
        DB 05eh, 0cch, 026h, 089h, 057h, 045h, 026h, 089h, 047h, 043h, 066h, 0ffh, 076h, 0ach, 0c4h, 05eh ; 0x37c0
        DB 0cch, 026h, 0c4h, 05fh, 043h, 026h, 08bh, 007h, 053h, 006h, 0c4h, 05eh, 0cch, 026h, 003h, 047h ; 0x37d0
        DB 01dh, 007h, 05bh, 026h, 0ffh, 077h, 002h, 050h, 0c4h, 05eh, 08eh, 026h, 0c4h, 05fh, 043h, 026h ; 0x37e0
        DB 0ffh, 077h, 002h, 026h, 0ffh, 037h          ; 0x37f0
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x37f6 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh                ; 0x37fb
        DB 0cch, 066h, 026h, 08bh, 047h, 03eh, 066h, 03bh, 046h, 08ah, 07eh, 00ch, 0c4h, 05eh, 0cch, 066h ; 0x3800
        DB 08bh, 046h, 08ah, 066h, 026h, 089h, 047h, 03eh, 0c4h, 05eh, 08eh, 066h, 026h, 08bh, 047h, 02dh ; 0x3810
        DB 066h, 089h, 046h, 0a4h, 0c4h, 05eh, 0a4h, 066h, 026h, 08bh, 047h, 012h, 066h, 03bh, 046h, 0cch ; 0x3820
        DB 075h, 022h, 0c4h, 05eh, 0a4h, 066h, 026h, 08bh, 047h, 016h, 0c4h, 05eh, 0a4h, 066h, 026h, 003h ; 0x3830
        DB 047h, 040h, 0c4h, 05eh, 0cch, 066h, 026h, 03bh, 047h, 01dh, 07eh, 008h, 0c4h, 05eh, 0a4h, 026h ; 0x3840
        DB 0c6h, 047h, 058h, 000h, 0c4h, 05eh, 0cch, 066h, 026h, 083h, 07fh, 01dh, 000h, 075h, 01ah, 0c4h ; 0x3850
        DB 05eh, 0cch, 026h, 0c4h, 05fh, 010h, 026h, 08bh, 047h, 02fh, 026h, 08bh, 057h, 02dh, 0c4h, 05eh ; 0x3860
        DB 0cch, 026h, 089h, 047h, 02fh, 026h, 089h, 057h, 02dh, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h ; 0x3870
        DB 01dh, 066h, 003h, 046h, 0ach, 066h, 050h, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 00eh, 0e8h, 027h ; 0x3880; e8 -> 0x17b8 cross-cell
        DB 0dfh, 083h, 0c4h, 008h, 0c4h, 05eh, 0cch, 026h, 0c4h, 05fh, 043h, 026h, 0c4h, 007h, 006h, 0c4h ; 0x3890
        DB 05eh, 0cch, 026h, 003h, 047h, 01dh, 08bh, 0d8h, 007h, 026h, 0c6h, 007h, 000h, 0c4h, 05eh, 08eh ; 0x38a0
        DB 066h, 026h, 08bh, 047h, 01dh, 066h, 02bh, 046h, 0ach, 066h, 050h, 0ffh, 076h, 090h, 0ffh, 076h ; 0x38b0
        DB 08eh, 00eh, 0e8h, 0f3h, 0deh, 083h, 0c4h, 008h, 08bh, 046h, 0c2h, 003h, 046h, 0c0h, 066h, 098h ; 0x38c0; e8 -> 0x17b8 cross-cell
        DB 0c4h, 05eh, 0cch, 066h, 026h, 03bh, 047h, 021h, 07eh, 017h, 08bh, 046h, 0c2h, 003h, 046h, 0c0h ; 0x38d0
        DB 066h, 098h, 066h, 050h, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 00eh, 0e8h, 08ah, 0dfh, 083h, 0c4h ; 0x38e0; e8 -> 0x1878 cross-cell
        DB 008h, 0c4h, 05eh, 08eh, 026h, 0c6h, 047h, 03dh, 000h, 0c4h, 05eh, 08eh, 066h, 026h, 08bh, 047h ; 0x38f0
        DB 02dh, 066h, 089h, 086h, 076h, 0ffh, 0c4h, 09eh, 076h, 0ffh, 066h, 026h, 08bh, 047h, 012h, 066h ; 0x3900
        DB 03bh, 046h, 08eh, 075h, 024h, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 01dh, 066h, 02bh, 046h ; 0x3910
        DB 0ach, 066h, 050h, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 0ffh, 0b6h, 078h, 0ffh, 0ffh, 0b6h, 076h ; 0x3920
        DB 0ffh                                        ; 0x3930
        CALL    FAR PTR @Op7_081d$qnv                  ; 0x3931 9a +st3 -> (7,0x081d) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 09eh, 076h, 0ffh, 066h, 026h, 08bh ; 0x3936
        DB 047h, 008h, 066h, 089h, 086h, 076h, 0ffh, 0ebh, 061h, 0c4h, 09eh, 076h, 0ffh, 066h, 026h, 08bh ; 0x3940
        DB 047h, 016h, 066h, 03bh, 046h, 0ach, 07dh, 01fh, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 01dh ; 0x3950
        DB 066h, 02bh, 046h, 0ach, 0c4h, 09eh, 076h, 0ffh, 066h, 026h, 003h, 047h, 016h, 066h, 050h, 0ffh ; 0x3960
        DB 076h, 0ceh, 0ffh, 076h, 0cch, 0ebh, 015h, 0c4h, 09eh, 076h, 0ffh, 066h, 026h, 08bh, 047h, 016h ; 0x3970
        DB 066h, 02bh, 046h, 0ach, 066h, 050h, 0ffh, 076h, 090h, 0ffh, 076h, 08eh, 0ffh, 0b6h, 078h, 0ffh ; 0x3980
        DB 0ffh, 0b6h, 076h, 0ffh                      ; 0x3990
        CALL    FAR PTR @Op7_081d$qnv                  ; 0x3994 9a +st3 -> (7,0x081d) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 09eh, 076h, 0ffh    ; 0x3999
        DB 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 086h, 076h, 0ffh, 066h, 083h, 0beh, 076h, 0ffh, 000h ; 0x39a0
        DB 074h, 00fh, 0c4h, 09eh, 076h, 0ffh, 066h, 026h, 08bh, 047h, 012h, 066h, 03bh, 046h, 08eh, 074h ; 0x39b0
        DB 088h, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 01dh, 066h, 029h, 046h, 0b4h, 0ebh, 018h, 0c4h ; 0x39c0
        DB 05eh, 0b8h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0b8h, 0c4h, 05eh, 0b8h, 066h, 026h ; 0x39d0
        DB 08bh, 047h, 040h, 066h, 001h, 046h, 0b4h, 0c4h, 05eh, 0b8h, 066h, 026h, 083h, 07fh, 008h, 000h ; 0x39e0
        DB 074h, 007h, 066h, 083h, 07eh, 0b4h, 000h, 07eh, 0d6h, 0c4h, 05eh, 08eh, 066h, 08bh, 046h, 0b8h ; 0x39f0
        DB 066h, 026h, 089h, 047h, 02dh, 0c4h, 05eh, 08eh, 066h, 026h, 083h, 07fh, 01dh, 000h, 00fh, 08eh ; 0x3a00
        DB 082h, 000h, 0c4h, 05eh, 08eh, 066h, 026h, 08bh, 047h, 01dh, 066h, 089h, 046h, 09ch, 0c4h, 05eh ; 0x3a10
        DB 08eh, 026h, 0c4h, 05fh, 043h, 066h, 026h, 08bh, 007h, 066h, 089h, 086h, 072h, 0ffh, 08bh, 086h ; 0x3a20
        DB 074h, 0ffh, 08bh, 096h, 072h, 0ffh, 003h, 056h, 0ach, 089h, 086h, 070h, 0ffh, 089h, 096h, 06eh ; 0x3a30
        DB 0ffh, 0ebh, 016h, 0c4h, 09eh, 06eh, 0ffh, 026h, 08ah, 007h, 0c4h, 09eh, 072h, 0ffh, 026h, 088h ; 0x3a40
        DB 007h, 0ffh, 086h, 06eh, 0ffh, 0ffh, 086h, 072h, 0ffh, 066h, 08bh, 046h, 09ch, 066h, 0ffh, 04eh ; 0x3a50
        DB 09ch, 066h, 083h, 0f8h, 000h, 07fh, 0dch, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 01dh, 066h ; 0x3a60
        DB 001h, 046h, 0b0h, 066h, 08bh, 046h, 08eh, 066h, 089h, 046h, 0cch, 0c4h, 05eh, 0b8h, 066h, 026h ; 0x3a70
        DB 08bh, 047h, 012h, 066h, 03bh, 046h, 0cch, 074h, 008h, 0c4h, 05eh, 0b8h, 026h, 0c6h, 047h, 058h ; 0x3a80
        DB 000h, 0e9h, 0bah, 000h, 0c4h, 05eh, 08eh, 026h, 0c4h, 05fh, 02dh, 026h, 08bh, 047h, 014h, 026h ; 0x3a90
        DB 08bh, 057h, 012h, 03bh, 046h, 090h, 075h, 050h, 03bh, 056h, 08eh, 075h, 04bh, 0ffh, 076h, 090h ; 0x3aa0
        DB 0ffh, 076h, 08eh, 00eh, 0e8h, 040h, 0d1h, 083h, 0c4h, 004h, 089h, 096h, 074h, 0ffh, 089h, 086h ; 0x3ab0; e8 -> 0x0bf7 cross-cell
        DB 072h, 0ffh, 066h, 083h, 0beh, 072h, 0ffh, 000h, 074h, 00dh, 066h, 06ah, 000h, 0ffh, 0b6h, 074h ; 0x3ac0
        DB 0ffh, 0ffh, 0b6h, 072h, 0ffh, 0ebh, 00eh, 0c4h, 05eh, 0cch, 066h, 026h, 0ffh, 077h, 01dh, 0ffh ; 0x3ad0
        DB 076h, 0ceh, 0ffh, 076h, 0cch, 0c4h, 05eh, 08eh, 026h, 0ffh, 077h, 02fh, 026h, 0ffh, 077h, 02dh ; 0x3ae0
        CALL    FAR PTR @Op7_081d$qnv                  ; 0x3af0 9a +st3 -> (7,0x081d) EMITTED
        DB 083h, 0c4h, 00ch, 0ffh, 076h, 090h, 0ffh, 076h, 08eh, 00eh, 0e8h ; 0x3af5; e8 -> 0x123d cross-cell
        DB 03bh, 0d7h, 083h, 0c4h, 004h, 066h, 08bh, 046h, 08eh, 066h, 089h, 046h, 0f2h, 066h, 083h, 07eh ; 0x3b00
        DB 0f2h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x3b10
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x3b1c 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h ; 0x3b21
        DB 0e0h, 02eh, 000h, 06ah, 003h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0c4h, 05eh, 0f2h, 026h, 0c4h ; 0x3b30
        DB 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e0h, 026h, 000h, 0ebh, 000h, 0e9h, 026h ; 0x3b40
        DB 001h, 080h, 07eh, 085h, 000h, 00fh, 085h, 0d2h, 000h, 0c4h, 05eh, 08eh, 026h, 0c4h, 05fh, 02dh ; 0x3b50
        DB 026h, 083h, 07fh, 010h, 001h, 00fh, 084h, 0c2h, 000h, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h ; 0x3b60
        DB 01dh, 066h, 048h, 066h, 050h, 0c4h, 05eh, 0cch, 066h, 026h, 0ffh, 077h, 01dh, 0c4h, 05eh, 0cch ; 0x3b70
        DB 026h, 0c4h, 05fh, 043h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 00eh, 0e8h, 0a0h, 0e7h, 083h ; 0x3b80; e8 -> 0x232f cross-cell
        DB 0c4h, 00ch, 089h, 056h, 0aeh, 089h, 046h, 0ach, 066h, 083h, 07eh, 0ach, 000h, 00fh, 08eh, 08ah ; 0x3b90
        DB 000h, 066h, 0ffh, 076h, 0ach, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 090h, 00eh, 0e8h, 02dh, 001h ; 0x3ba0; e8 -> 0x3cdd cross-cell
        DB 083h, 0c4h, 008h, 089h, 056h, 090h, 089h, 046h, 08eh, 0c4h, 05eh, 0cch, 066h, 026h, 0c7h, 047h ; 0x3bb0
        DB 03eh, 000h, 000h, 000h, 000h, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 01dh, 0c4h, 05eh, 08eh ; 0x3bc0
        DB 066h, 026h, 003h, 047h, 01dh, 066h, 03bh, 046h, 0b4h, 07eh, 050h, 016h, 08dh, 046h, 0bch, 050h ; 0x3bd0
        DB 06ah, 001h, 0c4h, 05eh, 0cch, 066h, 026h, 0ffh, 077h, 01dh, 0c4h, 05eh, 0cch, 026h, 0c4h, 05fh ; 0x3be0
        DB 043h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 08bh, 046h, 0cch, 005h, 035h, 000h, 0ffh, 076h ; 0x3bf0
        DB 0ceh, 050h, 066h, 0ffh, 076h, 0b4h, 0ffh, 076h, 0bah, 0ffh, 076h, 0b8h ; 0x3c00
        CALL    FAR PTR @Op19_0860$qnv                 ; 0x3c0c 9a +st3 -> (19,0x0860) EMITTED
        DB 083h, 0c4h, 01ah, 08bh, 046h, 0c2h, 003h, 046h, 0c0h, 066h, 098h, 066h, 050h, 0ffh, 076h ; 0x3c11
        DB 0ceh, 0ffh, 076h, 0cch, 00eh, 0e8h, 050h, 0dch, 083h, 0c4h, 008h, 0c4h, 05eh, 0cch, 066h, 026h ; 0x3c20; e8 -> 0x1878 cross-cell
        DB 08bh, 047h, 01dh, 066h, 029h, 046h, 0b4h, 0ebh, 018h, 0c4h, 05eh, 0b8h, 066h, 026h, 08bh, 047h ; 0x3c30
        DB 008h, 066h, 089h, 046h, 0b8h, 0c4h, 05eh, 0b8h, 066h, 026h, 08bh, 047h, 040h, 066h, 001h, 046h ; 0x3c40
        DB 0b4h, 0c4h, 05eh, 0b8h, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 007h, 066h, 083h, 07eh, 0b4h ; 0x3c50
        DB 000h, 07eh, 0d6h, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 01dh, 066h, 001h, 046h, 0b0h, 066h ; 0x3c60
        DB 08bh, 046h, 08eh, 066h, 089h, 046h, 0cch, 0ebh, 014h, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h ; 0x3c70
        DB 01dh, 066h, 001h, 046h, 0b0h, 066h, 08bh, 046h, 08eh, 066h, 089h, 046h, 0cch, 066h, 083h, 07eh ; 0x3c80
        DB 0cch, 000h, 00fh, 085h, 006h, 0ech, 066h, 083h, 07eh, 016h, 000h, 074h, 00eh, 0ffh, 076h, 018h ; 0x3c90
        DB 0ffh, 076h, 016h                            ; 0x3ca0
        CALL    FAR PTR @Op7_094a$qnv                  ; 0x3ca3 9a +st3 -> (7,0x094a) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 046h, 0d4h, 036h, 0a3h ; 0x3ca8
        DB 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3cb0
@Op14_3cb9$qnv LABEL BYTE                        ; = 0x3cb9 (XL0715 mint)
        DD      FAR PTR @Op14_660a$qnv                  ; 0x3cb9 +st3 -> (14,0x660a) EMITTED
        DB 087h, 020h, 0fah ; 0x3cbd
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3cc0
@Op14_3cc7$qnv LABEL BYTE                        ; = 0x3cc7 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h ; 0x3cc7
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x3cd0; st5@0x3cdb (14,0x3cb9) RAW/DEBT

; DEBT rows:
;   0x24ac st2 -> (14,0x0000)
;   0x24af st5 -> (14,0x2463)
;   0x3cb9 st3 -> (14,0x660a)
;   0x3cdb st5 -> (14,0x3cb9)

SEG14C  ENDS
        END
