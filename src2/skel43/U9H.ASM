; U9H.ASM (was U26A02E7F.ASM - 8.3 rename at wiring, ticket 003-task-wire9-exe) - UNLOCK.EXE ord-9 cell [0x26a0,0x2e7f) (2015 B of 11903; seg 9 gid 0x1040, actor_manager band (atlas 3 files)).
; NEAR TWIN (measured this session): fixup tables identical (228/228); data differs at ONE cluster [0x0634,0x0639) (6 B, inside the 28-B fn @0x0622) - H bodies from HH16 bytes, U bodies from UNLOCK bytes.
; Segment census: 51 fns (1E-class) 11,077 B + 13 runs 826 B = 11,903 checksum-true; 228 fixups by-tgt 1:59 10:2 22:10 25:2 37:49 8:41 9:50(self) IMP:15 (DDEML modref-2 ord 113 x15); 125 far-call sites (masked 500).
; zone md5 2f076765e5625fcb0b1ffde7478f2bdc fixups 110 span 2015 B
; DEBT CLASSES: st3 -> (1,*)x59 CRT scaffold; (37,*)x49 (8,*)x41 (22,*)x10 (25,*)(10,*) neighbor providers; IMP -> @OpIMP_0002$qnv umbrella (DDEML ord 113 x15; per-ord public mints from IMPORT.LIB at wiring); (9,*)x50 SELF = PUBLIC @Op9_<off>$qnv; st2/st5 -> DGROUP rebinds.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG09C group in both EXE RSPs target-offset order (retires the SEG09C cushion row); WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_395c$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op37_029c$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR
        EXTRN   @Op37_0e6c$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op37_0fe6$qnv:FAR
        EXTRN   @Op37_103c$qnv:FAR
        EXTRN   @Op8_0c2a$qnv:FAR
        EXTRN   @Op8_0c6e$qnv:FAR
        EXTRN   @Op8_0cb2$qnv:FAR
        EXTRN   @Op8_0d09$qnv:FAR
        EXTRN   @Op8_0d49$qnv:FAR
        EXTRN   @Op8_0e43$qnv:FAR
        EXTRN   @Op8_0ea1$qnv:FAR
        EXTRN   @Op8_0f03$qnv:FAR
        EXTRN   @Op8_0f3d$qnv:FAR
        EXTRN   @Op8_0f68$qnv:FAR
        EXTRN   @Op8_0f94$qnv:FAR
        EXTRN   @Op8_0fbf$qnv:FAR
        EXTRN   @Op8_109b$qnv:FAR
        EXTRN   @Op8_10cb$qnv:FAR
        EXTRN   @Op8_1173$qnv:FAR
        EXTRN   @Op8_11d7$qnv:FAR
        EXTRN   @Op8_120d$qnv:FAR
        EXTRN   @Op8_1224$qnv:FAR
        EXTRN   @Op8_123c$qnv:FAR
        EXTRN   @Op8_1251$qnv:FAR
        EXTRN   @Op8_1295$qnv:FAR
        EXTRN   @Op8_12d4$qnv:FAR
        EXTRN   @Op9_00cb$qnv:FAR
        EXTRN   @Op9_026c$qnv:FAR
        EXTRN   @Op9_02c3$qnv:FAR
        EXTRN   @Op9_02fb$qnv:FAR
        EXTRN   @Op9_0453$qnv:FAR
        EXTRN   @Op9_049f$qnv:FAR
        EXTRN   @Op9_04e2$qnv:FAR
        EXTRN   @Op9_0514$qnv:FAR
        EXTRN   @Op9_05b2$qnv:FAR
        EXTRN   @Op9_05e9$qnv:FAR
        EXTRN   @Op9_063e$qnv:FAR
        EXTRN   @Op9_0bce$qnv:FAR
        EXTRN   @Op9_1057$qnv:FAR
        EXTRN   @Op9_114e$qnv:FAR
        EXTRN   @Op9_11ae$qnv:FAR
        EXTRN   @Op9_1241$qnv:FAR
        EXTRN   @Op9_12d2$qnv:FAR
        EXTRN   @Op9_1336$qnv:FAR
        EXTRN   @Op9_1414$qnv:FAR
        EXTRN   @Op9_153c$qnv:FAR
        EXTRN   @Op9_161f$qnv:FAR
        EXTRN   @Op9_1711$qnv:FAR
        EXTRN   @Op9_1881$qnv:FAR
        EXTRN   @Op9_192d$qnv:FAR
        EXTRN   @Op9_194c$qnv:FAR
        EXTRN   @Op9_196a$qnv:FAR
        EXTRN   @Op9_1989$qnv:FAR
        EXTRN   @Op9_1ab1$qnv:FAR
        EXTRN   @Op9_1aec$qnv:FAR
        EXTRN   @Op9_1bf5$qnv:FAR
        EXTRN   @Op9_1d11$qnv:FAR
        EXTRN   @Op9_1d92$qnv:FAR
        EXTRN   @Op9_1dc9$qnv:FAR
        EXTRN   @Op9_2047$qnv:FAR
        EXTRN   @Op9_2068$qnv:FAR
        EXTRN   @Op9_20a7$qnv:FAR
        EXTRN   @Op9_231a$qnv:FAR
        EXTRN   @Op9_23a8$qnv:FAR
        EXTRN   @Op9_2439$qnv:FAR
        EXTRN   @Op9_24c7$qnv:FAR

        PUBLIC  @Op9_26a0$qnv
        PUBLIC  @Op9_2747$qnv
        PUBLIC  @Op9_28a2$qnv
        PUBLIC  @Op9_29bd$qnv
        PUBLIC  @Op9_2b5a$qnv
        PUBLIC  @Op9_2c24$qnv
        PUBLIC  @Op9_2d23$qnv
        PUBLIC  @Op9_2e13$qnv
        PUBLIC  @Op9_2e3b$qnv
SEG09C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG09C

FN26a0:
@Op9_26a0$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x26a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x26ad 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 00ah, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 07ch, 0c4h, 05eh ; 0x26b2
        DB 00ah, 026h, 0c4h, 05fh, 008h, 066h, 026h, 083h, 03fh, 000h, 074h, 06eh, 0c4h, 05eh, 00ah, 026h ; 0x26c0
        DB 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h    ; 0x26d0
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x26d7 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h                      ; 0x26dc
        DB 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 083h, 0c0h, 004h, 066h, 050h, 0ffh, 076h ; 0x26e0
        DB 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0cch, 000h, 083h ; 0x26f0
        DB 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 0c1h, 0f8h, 010h ; 0x2700
        DB 024h, 0ffh, 0c4h, 05eh, 00ah, 026h, 088h, 047h, 005h, 08bh, 046h, 0fah, 0c1h, 0f8h, 008h, 024h ; 0x2710
        DB 0ffh, 0c4h, 05eh, 00ah, 026h, 088h, 047h, 006h, 08bh, 046h, 0fah, 024h, 0ffh, 0c4h, 05eh, 00ah ; 0x2720
        DB 026h, 088h, 047h, 007h, 033h, 0f6h, 0ebh, 005h, 0ebh, 003h, 0beh, 091h, 0ffh, 08bh, 0c6h, 05eh ; 0x2730
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x2740
FN2747:
@Op9_2747$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x2747
        DB 0d8h, 0b8h, 00ah, 000h                      ; 0x2750
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2754 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh    ; 0x2759
        DB 00ch, 001h, 026h, 08bh, 047h, 01eh, 026h, 08bh, 057h, 01ch, 089h, 046h, 0f6h, 089h, 056h, 0f4h ; 0x2760
        DB 0c4h, 05eh, 0f4h, 026h, 08bh, 007h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f4h, 026h ; 0x2770
        DB 08bh, 017h, 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 08bh, 0f0h, 0c4h, 05eh ; 0x2780
        DB 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 0ffh, 077h, 01ah, 026h, 0ffh, 077h, 018h ; 0x2790
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x279e 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 044h, 001h, 066h, 00fh, 0b7h, 0c0h, 066h, 06bh, 0c0h ; 0x27a3
        DB 00eh, 066h, 083h, 0c0h, 002h, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h ; 0x27b0
        DB 0ffh, 077h, 01ah, 026h, 0ffh, 077h, 018h    ; 0x27c0
        CALL    FAR PTR @Op37_0e6c$qnv                 ; 0x27c7 9a +st3 -> (37,0x0e6c) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x27cc
        CALL    FAR PTR @Op37_029c$qnv                 ; 0x27cf 9a +st3 -> (37,0x029c) EMITTED
        DB 089h, 046h, 0fch, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h ; 0x27d4
        DB 0ffh, 077h, 01ah, 026h, 0ffh, 077h, 018h    ; 0x27e0
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x27e7 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h                      ; 0x27ec
        DB 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 0c4h, 05fh, 018h, 026h, 08bh, 047h, 002h, 026h ; 0x27f0
        DB 08bh, 017h, 089h, 046h, 0f6h, 089h, 056h, 0f4h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h ; 0x2800
        DB 026h, 089h, 047h, 01eh, 026h, 089h, 057h, 01ch, 083h, 07eh, 0fch, 000h, 075h, 06eh, 08bh, 0c6h ; 0x2810
        DB 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 08bh, 0d6h, 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh ; 0x2820
        DB 0c2h, 0c4h, 05eh, 0f4h, 026h, 089h, 007h, 08bh, 0c6h, 06bh, 0c0h, 00eh, 08bh, 056h, 0f6h, 08bh ; 0x2830
        DB 05eh, 0f4h, 003h, 0d8h, 083h, 0c3h, 002h, 089h, 056h, 0fah, 089h, 05eh, 0f8h, 0c4h, 05eh, 0f8h ; 0x2840
        DB 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 007h, 0c4h, 05eh, 0f8h, 026h, 0c7h, 047h, 004h, 0ffh ; 0x2850
        DB 0ffh, 066h, 06ah, 00ch                      ; 0x2860
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x2864 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0f8h, 026h    ; 0x2869
        DB 089h, 057h, 008h, 026h, 089h, 047h, 006h, 0c4h, 05eh, 0f8h, 026h, 0c4h, 05fh, 006h, 066h, 026h ; 0x2870
        DB 08bh, 007h, 0c4h, 05eh, 0f8h, 066h, 026h, 089h, 047h, 00ah, 0ebh, 008h, 066h, 0c7h, 046h, 0f8h ; 0x2880
        DB 000h, 000h, 000h, 000h, 08bh, 056h, 0fah, 08bh, 046h, 0f8h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x2890
        DB 04dh, 0cbh                                  ; 0x28a0
FN28a2:
@Op9_28a2$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x28a2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x28af 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 080h, 03fh, 000h, 00fh, 086h, 0e9h, 000h, 0c4h ; 0x28b4
        DB 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h ; 0x28c0
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x28cf 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h ; 0x28d4
        DB 066h, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 0ffh, 077h, 022h ; 0x28e0
        DB 026h, 0ffh, 077h, 020h                      ; 0x28f0
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x28f4 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 00ah, 066h    ; 0x28f9
        DB 026h, 00fh, 0b6h, 007h, 066h, 003h, 046h, 0fah, 066h, 040h, 066h, 050h, 0c4h, 05eh, 006h, 026h ; 0x2900
        DB 0c4h, 09fh, 00ch, 001h, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h ; 0x2910
        CALL    FAR PTR @Op37_0e6c$qnv                 ; 0x291c 9a +st3 -> (37,0x0e6c) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x2921
        CALL    FAR PTR @Op37_029c$qnv                 ; 0x2924 9a +st3 -> (37,0x029c) EMITTED
        DB 089h, 046h, 0f8h, 0c4h, 05eh, 006h, 026h    ; 0x2929
        DB 0c4h, 09fh, 00ch, 001h, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h ; 0x2930
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x293c 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 0c4h, 05fh, 020h ; 0x2941
        DB 026h, 08bh, 047h, 002h, 026h, 08bh, 017h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h ; 0x2950
        DB 089h, 047h, 026h, 026h, 089h, 057h, 024h, 083h, 07eh, 0f8h, 000h, 075h, 031h, 0c4h, 05eh, 00ah ; 0x2960
        DB 026h, 08ah, 007h, 0b4h, 000h, 040h, 066h, 098h, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh ; 0x2970
        DB 00ch, 001h, 026h, 08bh, 047h, 024h, 003h, 046h, 0fah, 026h, 0ffh, 077h, 026h, 050h, 0ffh, 076h ; 0x2980
        DB 00ch, 0ffh, 076h, 00ah                      ; 0x2990
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x2994 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 0ebh, 008h, 066h, 0c7h    ; 0x2999
        DB 046h, 0fah, 0ffh, 0ffh, 0ffh, 0ffh, 0ebh, 008h, 066h, 0c7h, 046h, 0fah, 0ffh, 0ffh, 0ffh, 0ffh ; 0x29a0
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x29b0
FN29bd:
@Op9_29bd$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x29bd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x29c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x29ca 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x29cf
        DB 057h, 08bh, 07eh, 012h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 004h, 025h, 0ffh, 000h, 0c1h, 0e0h ; 0x29d0
        DB 008h, 0c4h, 05eh, 00eh, 026h, 08bh, 057h, 004h, 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh ; 0x29e0
        DB 0c2h, 040h, 08bh, 0f0h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x29f0
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x29ff 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 044h, 001h, 066h, 00fh, 0b7h, 0c0h, 066h, 06bh ; 0x2a04
        DB 0c0h, 00ch, 066h, 050h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x2a10
        CALL    FAR PTR @Op37_0e6c$qnv                 ; 0x2a1f 9a +st3 -> (37,0x0e6c) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x2a24
        CALL    FAR PTR @Op37_029c$qnv                 ; 0x2a27 9a +st3 -> (37,0x029c) EMITTED
        DB 089h, 046h, 0fch, 0c4h                      ; 0x2a2c
        DB 05eh, 00eh, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x2a30
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x2a3a 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h                                        ; 0x2a3f
        DB 0c4h, 004h, 0c4h, 05eh, 00eh, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 007h, 0c4h, 05eh, 00eh ; 0x2a40
        DB 066h, 026h, 089h, 047h, 00ah, 083h, 07eh, 0fch, 000h, 00fh, 085h, 0e6h, 000h, 08bh, 0c6h, 025h ; 0x2a50
        DB 0ffh, 000h, 0c1h, 0e0h, 008h, 08bh, 0d6h, 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h ; 0x2a60
        DB 0c4h, 05eh, 00eh, 026h, 089h, 047h, 004h, 08bh, 0deh, 033h, 0c9h, 033h, 0d2h, 0b8h, 00ch, 000h ; 0x2a70
        CALL    FAR PTR @Op1_395c$qnv                  ; 0x2a80 9a +st3 -> (1,0x395c) EMITTED
        DB 0c4h, 05eh, 00eh, 026h, 003h, 047h, 00ah, 083h, 0d2h, 000h, 0b9h ; 0x2a85
        DB 0ffh, 0ffh, 0d3h, 0e2h, 026h, 003h, 057h, 00ch, 089h, 056h, 0fah, 089h, 046h, 0f8h, 08bh, 0c7h ; 0x2a90; st5@0x2a90 IMPORT#2:113 RAW/DEBT
        DB 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 08bh, 0d7h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh ; 0x2aa0
        DB 0c2h, 0c4h, 05eh, 0f8h, 026h, 089h, 007h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0ffh, 076h, 008h ; 0x2ab0
        DB 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0d8h, 000h, 066h, 0c1h ; 0x2ac0
        DB 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h ; 0x2ad0
        DB 050h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h ; 0x2ae0
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0d8h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h ; 0x2af0
        DB 010h, 083h, 0c4h, 008h, 066h, 0c1h, 0f8h, 008h, 025h, 0ffh, 000h, 05ah, 00bh, 0d0h, 0c4h, 05eh ; 0x2b00
        DB 0f8h, 026h, 089h, 057h, 002h, 0c4h, 05eh, 0f8h, 026h, 0c6h, 047h, 004h, 000h, 0c4h, 05eh, 0f8h ; 0x2b10
        DB 026h, 0c6h, 047h, 005h, 0ffh, 0c4h, 05eh, 0f8h, 026h, 0c6h, 047h, 006h, 0ffh, 0c4h, 05eh, 0f8h ; 0x2b20
        DB 026h, 0c6h, 047h, 007h, 0ffh, 0c4h, 05eh, 0f8h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h ; 0x2b30
        DB 008h, 0ebh, 008h, 066h, 0c7h, 046h, 0f8h, 000h, 000h, 000h, 000h, 08bh, 056h, 0fah, 08bh, 046h ; 0x2b40
        DB 0f8h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2b50
FN2b5a:
@Op9_2b5a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x2b5a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h    ; 0x2b60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2b67 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 00eh                      ; 0x2b6c
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 06ch ; 0x2b70
        DB 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 0c7h, 046h, 0f6h, 000h, 000h, 000h ; 0x2b80
        DB 000h, 066h, 083h, 07eh, 0fah, 000h, 075h, 01eh, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 008h, 0ffh ; 0x2b90
        DB 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0d4h, 000h, 083h, 0c4h, 008h ; 0x2ba0
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 02fh, 0ffh, 076h, 016h ; 0x2bb0
        DB 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 00ch, 0ffh ; 0x2bc0
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x2bd0
        DB 09fh, 0dch, 000h, 083h, 0c4h, 012h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 08bh, 046h, 0f6h, 00bh ; 0x2be0
        DB 046h, 0f8h, 074h, 01ah, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x2bf0
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0ach, 000h, 083h, 0c4h, 008h, 08bh, 046h ; 0x2c00
        DB 0f6h, 00bh, 046h, 0f8h, 074h, 004h, 033h, 0c0h, 0ebh, 003h, 0b8h, 094h, 0ffh, 08dh, 066h, 0feh ; 0x2c10
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x2c20
FN2c24:
@Op9_2c24$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h ; 0x2c24
        DB 000h                                        ; 0x2c30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2c31 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 00ch ; 0x2c36
        DB 001h, 000h, 00fh, 084h, 0d2h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 08bh ; 0x2c40
        DB 047h, 01eh, 026h, 08bh, 057h, 01ch, 089h, 046h, 0fch, 089h, 056h, 0fah, 033h, 0ffh, 08bh, 046h ; 0x2c50
        DB 0fch, 08bh, 056h, 0fah, 083h, 0c2h, 002h, 089h, 046h, 0f8h, 089h, 056h, 0f6h, 0e9h, 086h, 000h ; 0x2c60
        DB 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 00ah, 066h, 089h, 046h, 0f2h, 0c4h, 05eh, 0f6h, 026h ; 0x2c70
        DB 08bh, 05fh, 004h, 081h, 0e3h, 0ffh, 000h, 0c1h, 0e3h, 008h, 0c4h, 076h, 0f6h, 026h, 08bh, 044h ; 0x2c80
        DB 004h, 0c1h, 0e8h, 008h, 025h, 0ffh, 000h, 00bh, 0d8h, 043h, 033h, 0c9h, 033h, 0d2h, 0b8h, 00ch ; 0x2c90; e8 -> 0x519d cross-cell
        DB 000h                                        ; 0x2ca0
        CALL    FAR PTR @Op1_395c$qnv                  ; 0x2ca1 9a +st3 -> (1,0x395c) EMITTED
        DB 003h, 046h, 0f2h, 083h, 0d2h, 000h, 0b9h, 0ffh, 0ffh, 0d3h ; 0x2ca6; st5@0x2cad IMPORT#2:113 RAW/DEBT
        DB 0e2h, 003h, 056h, 0f4h, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 08bh, 04eh, 0f4h, 08bh, 05eh, 0f2h ; 0x2cb0
        DB 08bh, 056h, 00ch, 08bh, 046h, 00ah, 03bh, 0d1h, 072h, 027h, 075h, 004h, 03bh, 0c3h, 072h, 021h ; 0x2cc0
        DB 08bh, 04eh, 0f0h, 08bh, 05eh, 0eeh, 08bh, 056h, 00ch, 08bh, 046h, 00ah, 03bh, 0d1h, 077h, 011h ; 0x2cd0
        DB 072h, 004h, 03bh, 0c3h, 073h, 00bh, 0b0h, 001h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x2ce0
        DB 0cbh, 047h, 083h, 046h, 0f6h, 00eh, 0c4h, 05eh, 0fah, 026h, 08bh, 007h, 025h, 0ffh, 000h, 0c1h ; 0x2cf0
        DB 0e0h, 008h, 0c4h, 05eh, 0fah, 026h, 08bh, 017h, 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh ; 0x2d00
        DB 0c2h, 040h, 03bh, 0c7h, 00fh, 087h, 058h, 0ffh, 0b0h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x2d10
        DB 05dh, 04dh, 0cbh ; 0x2d20
@Op9_2d23$qnv LABEL BYTE                        ; = 0x2d23 (XL0715 mint)
        DD      FAR PTR @Op8_0c2a$qnv                  ; 0x2d23 +st3 -> (8,0x0c2a) EMITTED
        DB 000h, 000h, 000h, 000h ; 0x2d27
        DD      FAR PTR @Op9_00cb$qnv                  ; 0x2d2b +st3 -> (9,0x00cb) EMITTED
        DD      FAR PTR @Op8_11d7$qnv                  ; 0x2d2f +st3 -> (8,0x11d7) EMITTED
        DD      FAR PTR @Op8_0e43$qnv                  ; 0x2d33 +st3 -> (8,0x0e43) EMITTED
        DD      FAR PTR @Op9_026c$qnv                  ; 0x2d37 +st3 -> (9,0x026c) EMITTED
        DD      FAR PTR @Op9_02c3$qnv                  ; 0x2d3b +st3 -> (9,0x02c3) EMITTED
        DD      FAR PTR @Op8_1251$qnv                  ; 0x2d3f +st3 -> (8,0x1251) EMITTED
        DD      FAR PTR @Op8_1295$qnv                  ; 0x2d43 +st3 -> (8,0x1295) EMITTED
        DD      FAR PTR @Op8_12d4$qnv                  ; 0x2d47 +st3 -> (8,0x12d4) EMITTED
        DD      FAR PTR @Op8_0f3d$qnv                  ; 0x2d4b +st3 -> (8,0x0f3d) EMITTED
        DD      FAR PTR @Op8_0f68$qnv                  ; 0x2d4f +st3 -> (8,0x0f68) EMITTED
        DD      FAR PTR @Op8_0f94$qnv                  ; 0x2d53 +st3 -> (8,0x0f94) EMITTED
        DD      FAR PTR @Op8_0fbf$qnv                  ; 0x2d57 +st3 -> (8,0x0fbf) EMITTED
        DD      FAR PTR @Op8_109b$qnv                  ; 0x2d5b +st3 -> (8,0x109b) EMITTED
        DD      FAR PTR @Op8_10cb$qnv                  ; 0x2d5f +st3 -> (8,0x10cb) EMITTED
        DD      FAR PTR @Op8_1173$qnv                  ; 0x2d63 +st3 -> (8,0x1173) EMITTED
        DD      FAR PTR @Op9_02fb$qnv                  ; 0x2d67 +st3 -> (9,0x02fb) EMITTED
        DD      FAR PTR @Op9_0453$qnv                  ; 0x2d6b +st3 -> (9,0x0453) EMITTED
        DD      FAR PTR @Op9_049f$qnv                  ; 0x2d6f +st3 -> (9,0x049f) EMITTED
        DD      FAR PTR @Op9_04e2$qnv                  ; 0x2d73 +st3 -> (9,0x04e2) EMITTED
        DD      FAR PTR @Op9_0514$qnv                  ; 0x2d77 +st3 -> (9,0x0514) EMITTED
        DD      FAR PTR @Op9_05b2$qnv                  ; 0x2d7b +st3 -> (9,0x05b2) EMITTED
        DD      FAR PTR @Op9_05e9$qnv                  ; 0x2d7f +st3 -> (9,0x05e9) EMITTED
        DD      FAR PTR @Op9_063e$qnv                  ; 0x2d83 +st3 -> (9,0x063e) EMITTED
        DD      FAR PTR @Op9_0bce$qnv                  ; 0x2d87 +st3 -> (9,0x0bce) EMITTED
        DD      FAR PTR @Op9_1057$qnv                  ; 0x2d8b +st3 -> (9,0x1057) EMITTED
        DD      FAR PTR @Op9_114e$qnv                  ; 0x2d8f +st3 -> (9,0x114e) EMITTED
        DD      FAR PTR @Op9_11ae$qnv                  ; 0x2d93 +st3 -> (9,0x11ae) EMITTED
        DD      FAR PTR @Op9_1241$qnv                  ; 0x2d97 +st3 -> (9,0x1241) EMITTED
        DD      FAR PTR @Op9_12d2$qnv                  ; 0x2d9b +st3 -> (9,0x12d2) EMITTED
        DD      FAR PTR @Op9_1336$qnv                  ; 0x2d9f +st3 -> (9,0x1336) EMITTED
        DD      FAR PTR @Op9_1414$qnv                  ; 0x2da3 +st3 -> (9,0x1414) EMITTED
        DD      FAR PTR @Op9_153c$qnv                  ; 0x2da7 +st3 -> (9,0x153c) EMITTED
        DD      FAR PTR @Op9_161f$qnv                  ; 0x2dab +st3 -> (9,0x161f) EMITTED
        DD      FAR PTR @Op9_1711$qnv                  ; 0x2daf +st3 -> (9,0x1711) EMITTED
        DD      FAR PTR @Op9_1881$qnv                  ; 0x2db3 +st3 -> (9,0x1881) EMITTED
        DD      FAR PTR @Op9_192d$qnv                  ; 0x2db7 +st3 -> (9,0x192d) EMITTED
        DD      FAR PTR @Op9_194c$qnv                  ; 0x2dbb +st3 -> (9,0x194c) EMITTED
        DD      FAR PTR @Op9_196a$qnv                  ; 0x2dbf +st3 -> (9,0x196a) EMITTED
        DD      FAR PTR @Op9_1ab1$qnv                  ; 0x2dc3 +st3 -> (9,0x1ab1) EMITTED
        DD      FAR PTR @Op9_1989$qnv                  ; 0x2dc7 +st3 -> (9,0x1989) EMITTED
        DD      FAR PTR @Op9_1aec$qnv                  ; 0x2dcb +st3 -> (9,0x1aec) EMITTED
        DD      FAR PTR @Op9_1bf5$qnv                  ; 0x2dcf +st3 -> (9,0x1bf5) EMITTED
        DD      FAR PTR @Op9_1d11$qnv                  ; 0x2dd3 +st3 -> (9,0x1d11) EMITTED
        DD      FAR PTR @Op9_1d92$qnv                  ; 0x2dd7 +st3 -> (9,0x1d92) EMITTED
        DD      FAR PTR @Op9_1dc9$qnv                  ; 0x2ddb +st3 -> (9,0x1dc9) EMITTED
        DD      FAR PTR @Op9_2047$qnv                  ; 0x2ddf +st3 -> (9,0x2047) EMITTED
        DD      FAR PTR @Op9_2068$qnv                  ; 0x2de3 +st3 -> (9,0x2068) EMITTED
        DD      FAR PTR @Op9_20a7$qnv                  ; 0x2de7 +st3 -> (9,0x20a7) EMITTED
        DD      FAR PTR @Op9_231a$qnv                  ; 0x2deb +st3 -> (9,0x231a) EMITTED
        DD      FAR PTR @Op9_23a8$qnv                  ; 0x2def +st3 -> (9,0x23a8) EMITTED
        DD      FAR PTR @Op9_2439$qnv                  ; 0x2df3 +st3 -> (9,0x2439) EMITTED
        DD      FAR PTR @Op9_24c7$qnv                  ; 0x2df7 +st3 -> (9,0x24c7) EMITTED
        DD      FAR PTR @Op9_26a0$qnv                  ; 0x2dfb +st3 -> (9,0x26a0) EMITTED
        DD      FAR PTR @Op9_2747$qnv                  ; 0x2dff +st3 -> (9,0x2747) EMITTED
        DD      FAR PTR @Op9_28a2$qnv                  ; 0x2e03 +st3 -> (9,0x28a2) EMITTED
        DD      FAR PTR @Op9_29bd$qnv                  ; 0x2e07 +st3 -> (9,0x29bd) EMITTED
        DD      FAR PTR @Op9_2b5a$qnv                  ; 0x2e0b +st3 -> (9,0x2b5a) EMITTED
        DD      FAR PTR @Op9_2c24$qnv                  ; 0x2e0f +st3 -> (9,0x2c24) EMITTED
@Op9_2e13$qnv LABEL BYTE                        ; = 0x2e13 (XL0715 mint)
        DD      FAR PTR @Op8_0d09$qnv                  ; 0x2e13 +st3 -> (8,0x0d09) EMITTED
        DB 000h, 000h, 000h, 000h ; 0x2e17
        DD      FAR PTR @Op8_0d49$qnv                  ; 0x2e1b +st3 -> (8,0x0d49) EMITTED
        DD      FAR PTR @Op8_11d7$qnv                  ; 0x2e1f +st3 -> (8,0x11d7) EMITTED
        DD      FAR PTR @Op8_120d$qnv                  ; 0x2e23 +st3 -> (8,0x120d) EMITTED
        DD      FAR PTR @Op8_1224$qnv                  ; 0x2e27 +st3 -> (8,0x1224) EMITTED
        DD      FAR PTR @Op8_123c$qnv                  ; 0x2e2b +st3 -> (8,0x123c) EMITTED
        DD      FAR PTR @Op8_1251$qnv                  ; 0x2e2f +st3 -> (8,0x1251) EMITTED
        DD      FAR PTR @Op8_1295$qnv                  ; 0x2e33 +st3 -> (8,0x1295) EMITTED
        DD      FAR PTR @Op8_12d4$qnv                  ; 0x2e37 +st3 -> (8,0x12d4) EMITTED
@Op9_2e3b$qnv LABEL BYTE                        ; = 0x2e3b (XL0715 mint)
        DD      FAR PTR @Op8_0c6e$qnv                  ; 0x2e3b +st3 -> (8,0x0c6e) EMITTED
        DB 000h ; 0x2e3f
        DB 000h, 000h, 000h ; 0x2e40
        DD      FAR PTR @Op8_0cb2$qnv                  ; 0x2e43 +st3 -> (8,0x0cb2) EMITTED
        DD      FAR PTR @Op8_11d7$qnv                  ; 0x2e47 +st3 -> (8,0x11d7) EMITTED
        DD      FAR PTR @Op8_0e43$qnv                  ; 0x2e4b +st3 -> (8,0x0e43) EMITTED
        DD      FAR PTR @Op8_0ea1$qnv                  ; 0x2e4f +st3 -> (8,0x0ea1) EMITTED
        DD      FAR PTR @Op8_0f03$qnv                  ; 0x2e53 +st3 -> (8,0x0f03) EMITTED
        DD      FAR PTR @Op8_1251$qnv                  ; 0x2e57 +st3 -> (8,0x1251) EMITTED
        DD      FAR PTR @Op8_1295$qnv                  ; 0x2e5b +st3 -> (8,0x1295) EMITTED
        DD      FAR PTR @Op8_12d4$qnv                  ; 0x2e5f +st3 -> (8,0x12d4) EMITTED
        DD      FAR PTR @Op8_0f3d$qnv                  ; 0x2e63 +st3 -> (8,0x0f3d) EMITTED
        DD      FAR PTR @Op8_0f68$qnv                  ; 0x2e67 +st3 -> (8,0x0f68) EMITTED
        DD      FAR PTR @Op8_0f94$qnv                  ; 0x2e6b +st3 -> (8,0x0f94) EMITTED
        DD      FAR PTR @Op8_0fbf$qnv                  ; 0x2e6f +st3 -> (8,0x0fbf) EMITTED
        DD      FAR PTR @Op8_109b$qnv                  ; 0x2e73 +st3 -> (8,0x109b) EMITTED
        DD      FAR PTR @Op8_10cb$qnv                  ; 0x2e77 +st3 -> (8,0x10cb) EMITTED
        DD      FAR PTR @Op8_1173$qnv                  ; 0x2e7b +st3 -> (8,0x1173) EMITTED
; EXTRN demanded: @Op1_395c$qnv, @Op1_41cb$qnv, @Op22_03dd$qnv, @Op37_029c$qnv, @Op37_0e33$qnv, @Op37_0e6c$qnv, @Op37_0fd1$qnv, @Op37_0fe6$qnv, @Op37_103c$qnv
; DEBT rows:
;   0x2a90 st5 -> IMPORT#2:113
;   0x2cad st5 -> IMPORT#2:113
;   0x2d23 st3 -> (8,0x0c2a)
;   0x2d2b st3 -> (9,0x00cb)
;   0x2d2f st3 -> (8,0x11d7)
;   0x2d33 st3 -> (8,0x0e43)
;   0x2d37 st3 -> (9,0x026c)
;   0x2d3b st3 -> (9,0x02c3)
;   0x2d3f st3 -> (8,0x1251)
;   0x2d43 st3 -> (8,0x1295)
;   0x2d47 st3 -> (8,0x12d4)
;   0x2d4b st3 -> (8,0x0f3d)
;   0x2d4f st3 -> (8,0x0f68)
;   0x2d53 st3 -> (8,0x0f94)
;   0x2d57 st3 -> (8,0x0fbf)
;   0x2d5b st3 -> (8,0x109b)
;   0x2d5f st3 -> (8,0x10cb)
;   0x2d63 st3 -> (8,0x1173)
;   0x2d67 st3 -> (9,0x02fb)
;   0x2d6b st3 -> (9,0x0453)
;   0x2d6f st3 -> (9,0x049f)
;   0x2d73 st3 -> (9,0x04e2)
;   0x2d77 st3 -> (9,0x0514)
;   0x2d7b st3 -> (9,0x05b2)
;   0x2d7f st3 -> (9,0x05e9)
;   0x2d83 st3 -> (9,0x063e)
;   0x2d87 st3 -> (9,0x0bce)
;   0x2d8b st3 -> (9,0x1057)
;   0x2d8f st3 -> (9,0x114e)
;   0x2d93 st3 -> (9,0x11ae)
;   0x2d97 st3 -> (9,0x1241)
;   0x2d9b st3 -> (9,0x12d2)
;   0x2d9f st3 -> (9,0x1336)
;   0x2da3 st3 -> (9,0x1414)
;   0x2da7 st3 -> (9,0x153c)
;   0x2dab st3 -> (9,0x161f)
;   0x2daf st3 -> (9,0x1711)
;   0x2db3 st3 -> (9,0x1881)
;   0x2db7 st3 -> (9,0x192d)
;   0x2dbb st3 -> (9,0x194c)
;   0x2dbf st3 -> (9,0x196a)
;   0x2dc3 st3 -> (9,0x1ab1)
;   0x2dc7 st3 -> (9,0x1989)
;   0x2dcb st3 -> (9,0x1aec)
;   0x2dcf st3 -> (9,0x1bf5)
;   0x2dd3 st3 -> (9,0x1d11)
;   0x2dd7 st3 -> (9,0x1d92)
;   0x2ddb st3 -> (9,0x1dc9)
;   0x2ddf st3 -> (9,0x2047)
;   0x2de3 st3 -> (9,0x2068)
;   0x2de7 st3 -> (9,0x20a7)
;   0x2deb st3 -> (9,0x231a)
;   0x2def st3 -> (9,0x23a8)
;   0x2df3 st3 -> (9,0x2439)
;   0x2df7 st3 -> (9,0x24c7)
;   0x2dfb st3 -> (9,0x26a0)
;   0x2dff st3 -> (9,0x2747)
;   0x2e03 st3 -> (9,0x28a2)
;   0x2e07 st3 -> (9,0x29bd)
;   0x2e0b st3 -> (9,0x2b5a)
;   0x2e0f st3 -> (9,0x2c24)
;   0x2e13 st3 -> (8,0x0d09)
;   0x2e1b st3 -> (8,0x0d49)
;   0x2e1f st3 -> (8,0x11d7)
;   0x2e23 st3 -> (8,0x120d)
;   0x2e27 st3 -> (8,0x1224)
;   0x2e2b st3 -> (8,0x123c)
;   0x2e2f st3 -> (8,0x1251)
;   0x2e33 st3 -> (8,0x1295)
;   0x2e37 st3 -> (8,0x12d4)
;   0x2e3b st3 -> (8,0x0c6e)
;   0x2e43 st3 -> (8,0x0cb2)
;   0x2e47 st3 -> (8,0x11d7)
;   0x2e4b st3 -> (8,0x0e43)
;   0x2e4f st3 -> (8,0x0ea1)
;   0x2e53 st3 -> (8,0x0f03)
;   0x2e57 st3 -> (8,0x1251)
;   0x2e5b st3 -> (8,0x1295)
;   0x2e5f st3 -> (8,0x12d4)
;   0x2e63 st3 -> (8,0x0f3d)
;   0x2e67 st3 -> (8,0x0f68)
;   0x2e6b st3 -> (8,0x0f94)
;   0x2e6f st3 -> (8,0x0fbf)
;   0x2e73 st3 -> (8,0x109b)
;   0x2e77 st3 -> (8,0x10cb)
;   0x2e7b st3 -> (8,0x1173)

SEG09C  ENDS
        END
