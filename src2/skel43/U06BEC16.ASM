; U06BEC16.ASM - UNLOCK.EXE ord-32 cell [0x06be,0x0c16) (1368 B of 6315; seg 32 gid 0x10f8, census (roster)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 6,315; fixup TABLES DIFFER (262/262 records, identical soffset sets; 7 far-call targets shifted per binary: H -> 0x0c3b, 0x6b4e, 0x6b6f, 0x6b6f, 0x6b6f, 0x31ed, 0x501b, U -> 0x0c32, 0x6a5e, 0x6a7f, 0x6a7f, 0x6a7f, 0x315a, 0x4f2b); data differs at 76 B in 25 clusters of the per-binary DGROUP-immediate class (
;         [0x04b6,0x04b8) [0x04c3,0x04c5) [0x06d7,0x06d9) [0x06ec,0x06ee)
;         [0x0701,0x0703) [0x0716,0x0718) [0x072b,0x072d) [0x0740,0x0742)
;         [0x0755,0x0757) [0x076a,0x076c) [0x077f,0x0781) [0x0794,0x0796)
;         [0x07a9,0x07ab) [0x07f2,0x07f8) [0x080a,0x0810) [0x0837,0x083d)
;         [0x0851,0x085f) [0x0870,0x0876) [0x088a,0x0898) [0x08a9,0x08ab)
;         [0x08b6,0x08be) [0x08c9,0x08cb) [0x090a,0x090c) [0x0925,0x092e)
;         [0x1527,0x152d)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 68 fns (1E-class) 5,743 B + 30 runs 572 B = 6,315 checksum-true (both binaries, identical span tables); 262 fixups by-tgt 1:74 13:42 19:2 20:6 22:16 23:1 29:2 31:6 32:105 37:3 40:4 5:1; by-stype st2 52 / st3 155 / st5 55; 152 far-call sites.
; zone md5 f544a0c32a761dbf8dc0406df5fbf10b fixups 59 span 1368 B
; DEBT CLASSES: st3 -> (1,*) CRT x74, (13,*) x42, (20,*) x6, (22,*) x16, (23,*) x1, (29,*) x2, (31,*) x3, (37,*) x3, (40,*) x4, (5,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op32_* set); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x55 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG32C group in both EXE RSPs target-offset order (this chain slots between the S43PB3A pad (SEG31C) and the S43PB3B pad (SEG33C..SEG35C; ticket 001-exe-w7, the S43PB3 split); DEF ordinal 32 by first appearance); WORD SEGDEF at the 0x06be start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op13_0042$qnv:FAR
        EXTRN   @Op13_0313$qnv:FAR
        EXTRN   @Op13_0684$qnv:FAR
        EXTRN   @Op13_0856$qnv:FAR
        EXTRN   @Op1_15dc$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_0e39$qnv:FAR
        EXTRN   @Op20_1118$qnv:FAR
        EXTRN   @Op20_1eca$qnv:FAR
        EXTRN   @Op22_0afe$qnv:FAR
        EXTRN   @Op22_0b85$qnv:FAR
        EXTRN   @Op22_0bdb$qnv:FAR
        EXTRN   @Op23_0c32$qnv:FAR
        EXTRN   @Op29_0e17$qnv:FAR
        EXTRN   @Op31_315a$qnv:FAR
        EXTRN   @Op31_4f2b$qnv:FAR
        EXTRN   @Op31_6a5e$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op40_030b$qnv:FAR
        EXTRN   @Op5_0c15$qnv:FAR

SEG32C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG32C

FN06be:
        DB 08ch, 0d0h                                  ; 0x06be
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x06c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x06ca 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x06cf
        DB 08bh, 076h, 00ah, 06ah, 031h, 01eh, 068h, 020h, 02bh, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x06d0
        CALL    FAR PTR @Op22_0afe$qnv                 ; 0x06e0 9a +st3 -> (22,0x0afe) EMITTED
        DB 083h, 0c4h, 00ch, 06ah, 000h, 01eh, 068h, 02fh, 02bh, 056h, 0ffh ; 0x06e5
        DB 076h, 008h, 0ffh, 076h, 006h                ; 0x06f0
        CALL    FAR PTR @Op22_0afe$qnv                 ; 0x06f5 9a +st3 -> (22,0x0afe) EMITTED
        DB 083h, 0c4h, 00ch, 06ah, 032h, 01eh          ; 0x06fa
        DB 068h, 031h, 02bh, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0700
        CALL    FAR PTR @Op22_0afe$qnv                 ; 0x070a 9a +st3 -> (22,0x0afe) EMITTED
        DB 083h                                        ; 0x070f
        DB 0c4h, 00ch, 06ah, 033h, 01eh, 068h, 040h, 02bh, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0710
        CALL    FAR PTR @Op22_0afe$qnv                 ; 0x071f 9a +st3 -> (22,0x0afe) EMITTED
        DB 083h, 0c4h, 00ch, 06ah, 034h, 01eh, 068h, 067h, 02bh, 056h, 0ffh, 076h ; 0x0724
        DB 008h, 0ffh, 076h, 006h                      ; 0x0730
        CALL    FAR PTR @Op22_0afe$qnv                 ; 0x0734 9a +st3 -> (22,0x0afe) EMITTED
        DB 083h, 0c4h, 00ch, 06ah, 000h, 01eh, 068h    ; 0x0739
        DB 090h, 02bh, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0740
        CALL    FAR PTR @Op22_0afe$qnv                 ; 0x0749 9a +st3 -> (22,0x0afe) EMITTED
        DB 083h, 0c4h                                  ; 0x074e
        DB 00ch, 06ah, 035h, 01eh, 068h, 092h, 02bh, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0750
        CALL    FAR PTR @Op22_0afe$qnv                 ; 0x075e 9a +st3 -> (22,0x0afe) EMITTED
        DB 083h, 0c4h, 00ch, 06ah, 036h, 01eh, 068h, 0a8h, 02bh, 056h, 0ffh, 076h, 008h ; 0x0763
        DB 0ffh, 076h, 006h                            ; 0x0770
        CALL    FAR PTR @Op22_0afe$qnv                 ; 0x0773 9a +st3 -> (22,0x0afe) EMITTED
        DB 083h, 0c4h, 00ch, 06ah, 000h, 01eh, 068h, 0c0h ; 0x0778
        DB 02bh, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0780
        CALL    FAR PTR @Op22_0afe$qnv                 ; 0x0788 9a +st3 -> (22,0x0afe) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x078d
        DB 06ah, 000h, 01eh, 068h, 0c2h, 02bh, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0790
        CALL    FAR PTR @Op22_0afe$qnv                 ; 0x079d 9a +st3 -> (22,0x0afe) EMITTED
        DB 083h, 0c4h, 00ch, 06ah, 000h, 01eh, 068h, 0d5h, 02bh, 056h, 0ffh, 076h, 008h, 0ffh ; 0x07a2
        DB 076h, 006h                                  ; 0x07b0
        CALL    FAR PTR @Op22_0afe$qnv                 ; 0x07b2 9a +st3 -> (22,0x0afe) EMITTED
        DB 083h, 0c4h, 00ch, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x07b7
FN07bf:
        DB 08ch                                        ; 0x07bf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x07c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x07cc 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 05eh, 006h, 04bh, 083h, 0fbh, 00ah, 00fh, 087h, 0f1h, 000h, 003h, 0dbh, 02eh, 0ffh ; 0x07d1
        DB 0a7h, 0dfh, 008h                            ; 0x07e0
        CALL    FAR PTR @Op29_0e17$qnv                 ; 0x07e3 9a +st3 -> (29,0x0e17) EMITTED
        CALL    FAR PTR @Op23_0c32$qnv                 ; 0x07e8 9a +st3 -> (23,0x0c32) EMITTED
        DB 0e9h, 0e6h, 000h                            ; 0x07ed
        DB 0ffh, 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h ; 0x07f0
        CALL    FAR PTR @Op20_1118$qnv                 ; 0x07f8 9a +st3 -> (20,0x1118) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x07fd
        DB 0e9h, 0d3h, 000h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h ; 0x0800
        CALL    FAR PTR @Op20_0e39$qnv                 ; 0x0810 9a +st3 -> (20,0x0e39) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0f6h, 050h ; 0x0815
        CALL    FAR PTR @Op5_0c15$qnv                  ; 0x081d 9a +st3 -> (5,0x0c15) EMITTED
        DB 083h, 0c4h, 004h, 0e9h, 0aeh, 000h          ; 0x0822
        CALL    FAR PTR @Op31_6a5e$qnv                 ; 0x0828 9a +st3 -> (31,0x6a5e) EMITTED
        DB 0e9h, 0a6h, 000h                            ; 0x082d
        DB 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h ; 0x0830
        CALL    FAR PTR @Op20_0e39$qnv                 ; 0x083d 9a +st3 -> (20,0x0e39) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh ; 0x0842
        DB 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h ; 0x0850
        CALL    FAR PTR @Op20_1eca$qnv                 ; 0x085f 9a +st3 -> (20,0x1eca) EMITTED
        DB 083h, 0c4h, 010h, 0ebh, 06dh, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h ; 0x0864
        DB 0fch, 059h, 0ffh, 036h, 0fah, 059h          ; 0x0870
        CALL    FAR PTR @Op20_0e39$qnv                 ; 0x0876 9a +st3 -> (20,0x0e39) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh                ; 0x087b
        DB 046h, 0f6h, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h ; 0x0880
        DB 0ffh, 036h, 0fch, 059h, 0ffh, 036h, 0fah, 059h ; 0x0890
        CALL    FAR PTR @Op20_1eca$qnv                 ; 0x0898 9a +st3 -> (20,0x1eca) EMITTED
        DB 083h, 0c4h, 010h                            ; 0x089d
        DB 0ebh, 034h                                  ; 0x08a0
        CALL    FAR PTR @Op29_0e17$qnv                 ; 0x08a2 9a +st3 -> (29,0x0e17) EMITTED
        DB 080h, 03eh, 026h, 080h, 000h, 075h, 005h, 0b8h, 001h ; 0x08a7
        DB 000h, 0ebh, 002h, 033h, 0c0h, 0a2h, 026h, 080h, 0ebh, 01ch, 080h, 03eh, 0b6h, 068h, 000h, 075h ; 0x08b0
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 0a2h, 0b6h, 068h, 0ebh, 009h, 0b0h, 000h, 08dh ; 0x08c0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b0h, 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0e3h ; 0x08d0
        DB 007h, 0cdh, 008h, 0f0h, 007h, 003h, 008h, 028h, 008h, 0cdh, 008h, 030h, 008h, 069h, 008h, 0cdh ; 0x08e0
        DB 008h, 0a2h, 008h, 0bah, 008h                ; 0x08f0
FN08f5:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x08f5
        DB 0c0h                                        ; 0x0900
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0901 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 00fh, 0bfh, 006h, 01eh, 02bh, 066h, 06bh, 0c0h, 064h ; 0x0906
        DB 066h, 083h, 0c0h, 00ah, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0910
        CALL    FAR PTR @Op22_0bdb$qnv                 ; 0x091c 9a +st3 -> (22,0x0bdb) EMITTED
        DB 083h, 0c4h, 008h, 0a0h, 0b6h, 068h, 050h, 066h, 00fh, 0bfh, 006h, 01eh, 02bh, 066h, 06bh ; 0x0921
        DB 0c0h, 064h, 066h, 083h, 0c0h, 00bh, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0930
        CALL    FAR PTR @Op22_0b85$qnv                 ; 0x093e 9a +st3 -> (22,0x0b85) EMITTED
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h ; 0x0943; st3@0x094a (31,0x6a7f) RAW/DEBT
        DB 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h ; 0x0950
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0960; st5@0x096c (32,0x094a) RAW/DEBT
FN096e:
        DB 08ch, 0d0h                                  ; 0x096e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h ; 0x0970
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x097b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh          ; 0x0980; st2@0x0981 (32,0x094a) RAW/DEBT; st5@0x0984 (32,0x0958) RAW/DEBT
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x0986 9a +st3 -> (40,0x0000) EMITTED
        DB 068h, 093h, 000h                            ; 0x098b
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x098e 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 053h ; 0x0993
        DB 0c7h, 046h, 0e8h, 00eh, 000h, 066h, 06ah, 000h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x09a0; e8 -> 0x09b3 intra-cell
        DB 00ah, 066h, 083h, 07eh, 006h, 000h, 074h, 010h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x09b0
        CALL    FAR PTR @Op1_15dc$qnv                  ; 0x09be 9a +st3 -> (1,0x15dc) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 002h, 033h, 0c0h, 066h, 00fh, 0b7h, 0c0h, 066h, 050h ; 0x09c3
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 06ah, 0ffh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x09d0
        CALL    FAR PTR @Op13_0042$qnv                 ; 0x09de 9a +st3 -> (13,0x0042) EMITTED
        DB 083h, 0c4h, 018h, 066h, 036h, 0ffh, 00eh, 010h, 000h, 0c7h, 046h, 0e8h, 006h ; 0x09e3; e8 -> 0x09f7 intra-cell
        DB 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0dah, 089h, 046h, 0d8h, 08bh ; 0x09f0
        DB 056h, 0dah, 08bh, 046h, 0d8h, 08bh, 05eh, 0dch, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh ; 0x0a00
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h ; 0x0a10; st3@0x0a14 (31,0x6a7f) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0a20
        DB 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0a30; st5@0x0a36 (32,0x0a14) RAW/DEBT
FN0a38:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0a38
        DB 08eh, 0d8h, 0b8h, 022h, 000h                ; 0x0a40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a45 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh          ; 0x0a4a; st2@0x0a4b (32,0x094a) RAW/DEBT; st5@0x0a4e (32,0x0a22) RAW/DEBT
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x0a50 9a +st3 -> (40,0x0000) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 049h, 066h, 08bh, 046h, 006h ; 0x0a55
        DB 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch ; 0x0a60
        DB 0ffh, 076h, 0fah                            ; 0x0a70
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x0a73 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h ; 0x0a78
        DB 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh ; 0x0a80; e8 -> 0x0a98 intra-cell
        DB 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h ; 0x0a90
        DB 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh ; 0x0aa0; e8 -> 0x0aa9 intra-cell
        DB 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x0ab0; st3@0x0ab3 (31,0x6a7f) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h ; 0x0ac0
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh    ; 0x0ad0; st5@0x0ad5 (32,0x0ab3) RAW/DEBT
FN0ad7:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0ad7
        DB 0d8h, 0b8h, 022h, 000h                      ; 0x0ae0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ae4 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh          ; 0x0ae9; st2@0x0aea (32,0x094a) RAW/DEBT; st5@0x0aed (32,0x0ac1) RAW/DEBT
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x0aef 9a +st3 -> (40,0x0000) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 056h, 068h, 093h, 000h ; 0x0af4
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x0afe 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 02ch ; 0x0b03
        DB 0c7h, 046h, 0e8h, 00eh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x0b10; e8 -> 0x0b23 intra-cell
        DB 0fah                                        ; 0x0b20
        CALL    FAR PTR @Op13_0313$qnv                 ; 0x0b21 9a +st3 -> (13,0x0313) EMITTED
        DB 083h, 0c4h, 008h, 036h, 083h, 02eh, 010h, 000h, 001h, 036h ; 0x0b26
        DB 083h, 01eh, 012h, 000h, 000h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh ; 0x0b30; e8 -> 0x0b40 intra-cell
        DB 046h, 0fah, 08bh, 05eh, 0dch, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0b40
        DB 0cbh, 033h, 0d2h, 033h, 0c0h, 08bh, 05eh, 0dch, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh ; 0x0b50
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0b60
FN0b64:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0b64
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b70 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0b75
        CALL    FAR PTR @Op31_315a$qnv                 ; 0x0b7e 9a +st3 -> (31,0x315a) EMITTED
        DB 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh    ; 0x0b83
FN0b8a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x0b8a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0b90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b96 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 00bh                ; 0x0b9b
        DB 0f6h, 075h, 009h, 033h, 0d2h, 033h, 0c0h, 05eh, 01fh, 05dh, 04dh, 0cbh, 056h ; 0x0ba0
        CALL    FAR PTR @Op31_4f2b$qnv                 ; 0x0bad 9a +st3 -> (31,0x4f2b) EMITTED
        DB 083h, 0c4h, 002h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0bb2
FN0bba:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x0bba
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0bc0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0bc6 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h                ; 0x0bcb
        DB 074h, 012h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0bd0
        CALL    FAR PTR @Op13_0684$qnv                 ; 0x0bdc 9a +st3 -> (13,0x0684) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x0be1
FN0be8:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0be8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0bf0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0bf4 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 012h    ; 0x0bf9
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0c00
        CALL    FAR PTR @Op13_0856$qnv                 ; 0x0c0a 9a +st3 -> (13,0x0856) EMITTED
        DB 083h                                        ; 0x0c0f
        DB 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh          ; 0x0c10

; DEBT rows:
;   0x094a st3 -> (31,0x6a7f)
;   0x096c st5 -> (32,0x094a)
;   0x0981 st2 -> (32,0x094a)
;   0x0984 st5 -> (32,0x0958)
;   0x0a14 st3 -> (31,0x6a7f)
;   0x0a36 st5 -> (32,0x0a14)
;   0x0a4b st2 -> (32,0x094a)
;   0x0a4e st5 -> (32,0x0a22)
;   0x0ab3 st3 -> (31,0x6a7f)
;   0x0ad5 st5 -> (32,0x0ab3)
;   0x0aea st2 -> (32,0x094a)
;   0x0aed st5 -> (32,0x0ac1)

SEG32C  ENDS
        END
