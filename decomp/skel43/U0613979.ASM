; U0613979.ASM - UNLOCK.EXE ord-4 cell [0x0613,0x0979) (870 B of 7998; seg 4 gid 0x1018, census).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 7,998; fixup TABLES DIFFER (258/258 records, identical soffset sets; 3 far-call targets shifted per binary: H -> 0x18e5, 0x18e5, 0x18e5, U -> 0x189d, 0x189d, 0x189d); data differs at 424 B in 123 clusters of the per-binary DGROUP-immediate class (
;         [0x002b,0x002d) [0x003a,0x0040) [0x0049,0x0055) [0x0065,0x0074)
;         [0x00b0,0x00b9) [0x00c6,0x00cf) [0x0116,0x0120) [0x012e,0x0130)
;         [0x014c,0x014e) [0x0168,0x016a) [0x01a3,0x01bc) [0x01fd,0x0205)
;         [0x0255,0x025d) [0x0267,0x02b2) [0x02df,0x02e7) [0x0301,0x0303)
;         [0x030c,0x030e) [0x0317,0x0319) [0x0322,0x0324) [0x032d,0x032f)
;         [0x034d,0x034f) [0x0358,0x035a) [0x0363,0x0365) [0x036e,0x0370)
;         [0x037c,0x0384) [0x038c,0x038e) [0x0397,0x0399) [0x03a1,0x03af)
;         [0x03b7,0x03b9) [0x03c2,0x03c4) [0x03d4,0x03d6) [0x03f3,0x03f5)
;         [0x03fe,0x0400) [0x041a,0x0428) [0x045f,0x04b6) [0x0650,0x0652)
;         [0x0711,0x0713) [0x0759,0x075b) [0x077b,0x077d) [0x078d,0x078f)
;         [0x07ae,0x07b0) [0x07de,0x07e4) [0x0807,0x080d) [0x08ad,0x08af)
;         [0x091d,0x091f) [0x0929,0x092b) [0x0955,0x0957) [0x09af,0x09b1)
;         [0x0a7e,0x0a80) [0x0ab6,0x0abc) [0x0b58,0x0b5a) [0x0b97,0x0b99)
;         [0x0c23,0x0c25) [0x0c2d,0x0c2f) [0x0c48,0x0c4a) [0x0c52,0x0c54)
;         [0x0e42,0x0e44) [0x0e5d,0x0e5f) [0x0e7b,0x0e7d) [0x0eab,0x0ead)
;         [0x0ef2,0x0ef4) [0x0fa2,0x0fa8) [0x10b3,0x10b5) [0x121e,0x1220)
;         [0x12da,0x12dc) [0x13f8,0x13fa) [0x18ad,0x18af) [0x18c7,0x18c9)
;         [0x18d6,0x18d8) [0x18e5,0x18e7) [0x18f3,0x18f5) [0x1915,0x1917)
;         [0x1931,0x1933) [0x1941,0x1943) [0x194f,0x1951) [0x195c,0x1963)
;         [0x1971,0x1977) [0x19a5,0x19ab) [0x19be,0x19c4) [0x19dc,0x19de)
;         [0x19fb,0x19fd) [0x1a05,0x1a0c) [0x1a1a,0x1a20) [0x1a40,0x1a46)
;         [0x1a6a,0x1a6c) [0x1a74,0x1a76) [0x1a7e,0x1a85) [0x1a93,0x1a99)
;         [0x1ab9,0x1abf) [0x1ad7,0x1ad9) [0x1ae5,0x1ae7) [0x1af7,0x1af9)
;         [0x1b01,0x1b03) [0x1b0b,0x1b0d) [0x1b15,0x1b1c) [0x1b2d,0x1b2f)
;         [0x1b3b,0x1b3d) [0x1b49,0x1b4f) [0x1b70,0x1b72) [0x1b7f,0x1b84)
;         [0x1b90,0x1b95) [0x1bad,0x1bba) [0x1bc5,0x1bdb) [0x1be6,0x1be8)
;         [0x1c03,0x1c09) [0x1c13,0x1c19) [0x1c3e,0x1c44) [0x1c64,0x1c66)
;         [0x1c97,0x1c9d) [0x1cc9,0x1ccf) [0x1d0c,0x1d12) [0x1d3d,0x1d43)
;         [0x1d7b,0x1d81) [0x1dad,0x1dba) [0x1dd4,0x1ddc) [0x1e16,0x1e18)
;         [0x1e42,0x1e48) [0x1e82,0x1e88) [0x1ead,0x1eb3) [0x1eca,0x1ed2)
;         [0x1ee1,0x1ee3) [0x1efe,0x1f06) [0x1f28,0x1f33)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 73 fns (1E-class) 7,168 B + 10 runs 830 B = 7,998 checksum-true (both binaries, identical span tables); 258 fixups by-tgt 1:94 11:2 17:3 19:8 20:17 21:22 22:6 25:7 29:2 3:9 30:7 32:11 35:3 36:2 37:3 4:8 8:1 IMP:53; by-stype st3 258; 258 far-call sites.; 53 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 5bf869152bd30e92e104196ab978aed0 fixups 35 span 870 B
; DEBT CLASSES: st3 -> (1,*) CRT x94, (11,*) x2, (17,*) x3, (19,*) x8, (20,*) x17, (21,*) x22, (22,*) x6, (25,*) x7, (29,*) x2, (3,*) x9, (30,*) x7, (32,*) x11, (35,*) x3, (36,*) x2, (37,*) x3, (8,*) x1, (IMP,*) x53 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op4_* set); IMP:x53 -> @OpIMP umbrellas (IMPORT#0/#1/#2/#3 band, 4 modref, landed, no IMPORT.LIB rows); ; 8 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w9): TASM /ml /t; SEG04C group in both EXE RSPs target-offset order (this chain slots between the SEG03C cells and the shrunk S43PA2B pad (now SEG05C only; ticket 001-exe-w9, the PA2B head shrink); DEF ordinal 4 by first appearance); BYTE SEGDEF at the 0x0613 start; mints 1 (the EXT43 @Op4_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w9, org run 20261024-1400, lane ExeW9. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).
; DEAD-TILE SPLIT: this cell ENDS at a split-law point (the oversized fn continues in the next cell at 0x0979; the split law: ticket 001-exe-w8, first use, the 250-line kit hard-assert vs the oversized fns).

        .286

        EXTRN   @Op19_0000$qnv:FAR
        EXTRN   @Op19_003a$qnv:FAR
        EXTRN   @Op1_1600$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_4831$qnv:FAR
        EXTRN   @Op20_0b82$qnv:FAR
        EXTRN   @Op20_0c79$qnv:FAR
        EXTRN   @Op20_0d29$qnv:FAR
        EXTRN   @Op20_0f34$qnv:FAR
        EXTRN   @Op20_19ce$qnv:FAR
        EXTRN   @Op21_1241$qnv:FAR
        EXTRN   @Op22_0763$qnv:FAR
        EXTRN   @Op37_0269$qnv:FAR
        EXTRN   @Op3_2280$qnv:FAR
        EXTRN   @Op3_2338$qnv:FAR
        EXTRN   @Op3_2bb9$qnv:FAR
        EXTRN   @Op8_01fd$qnv:FAR
        EXTRN   @OpIMP_0001$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op4_06ff$qnv

SEG04C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG04C

FN0613:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 03ch, 000h ; 0x0613
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0620 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0beh, 001h, 000h, 0bfh, 001h, 000h, 0c4h, 05eh, 008h ; 0x0625
        DB 026h, 08bh, 047h, 006h, 0c4h, 05eh, 008h, 026h, 02bh, 047h, 002h, 089h, 046h, 0fch, 0c4h, 05eh ; 0x0630
        DB 008h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 008h, 026h, 02bh, 007h, 089h, 046h, 0fah, 066h, 0a1h ; 0x0640
        DB 080h, 005h, 066h, 089h, 046h, 0f6h, 083h, 07eh, 0fch, 000h, 07eh, 051h, 083h, 07eh, 0fah, 000h ; 0x0650
        DB 07eh, 04bh, 066h, 00fh, 0bfh, 0c7h, 066h, 050h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 016h, 08dh ; 0x0660
        DB 046h, 0c2h, 050h, 00eh, 0e8h, 038h, 0ffh, 083h, 0c4h, 00ch, 0ffh, 076h, 006h, 0c4h, 05eh, 008h ; 0x0670; e8 -> 0x05af cross-cell
        DB 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 008h, 026h, 0ffh, 037h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0680
        DB 06ah, 000h, 06ah, 000h, 056h, 057h, 016h, 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h, 0c2h, 050h ; 0x0690
        DB 06ah, 000h, 066h, 068h, 020h, 000h, 0cch, 000h ; 0x06a0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x06a8 9a +st3 -> IMPORT#1:439 EMITTED
        DB 05fh, 05eh, 08dh                            ; 0x06ad
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x06b0
FN06b6:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x06b6
        DB 0b8h, 008h, 000h                            ; 0x06c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x06c3 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 033h, 0c0h, 089h, 046h ; 0x06c8
        DB 0f6h, 089h, 046h, 0f8h, 056h, 06ah, 008h    ; 0x06d0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x06d7 9a +st3 -> IMPORT#1:80 EMITTED
        DB 089h, 046h, 0fch, 056h                      ; 0x06dc
        DB 06ah, 00ah                                  ; 0x06e0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x06e2 9a +st3 -> IMPORT#1:80 EMITTED
        DB 089h, 046h, 0fah, 016h, 08dh, 046h, 0f6h, 050h, 056h ; 0x06e7
        DB 00eh, 0e8h, 01fh, 0ffh, 083h, 0c4h, 006h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x06f0; e8 -> 0x0613 intra-cell
FN06ff:
@Op4_06ff$qnv:                          ; = FN06FF (the SEG04C wiring public)
        DB 08ch                                        ; 0x06ff
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0700
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x070b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a0h, 072h, 047h, 01fh, 05dh, 04dh, 0cbh    ; 0x0710
        PUBLIC  @Op4_0717$qnv
@Op4_0717$qnv:

        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0717
        DB 0d8h, 0b8h, 086h, 000h                      ; 0x0720
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0724 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c7h, 046h, 0fch, 000h, 000h    ; 0x0729
        DB 033h, 0f6h, 066h, 068h, 050h, 0c3h, 000h, 000h ; 0x0730
        CALL    FAR PTR @Op22_0763$qnv                 ; 0x0738 9a +st3 -> (22,0x0763) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x073d
        DB 00ah, 0c0h, 075h, 00fh, 06ah, 094h          ; 0x0740
        CALL    FAR PTR @Op37_0269$qnv                 ; 0x0746 9a +st3 -> (37,0x0269) EMITTED
        DB 083h, 0c4h, 002h                            ; 0x074b
        CALL    FAR PTR @Op8_01fd$qnv                  ; 0x074e 9a +st3 -> (8,0x01fd) EMITTED
        CALL    FAR PTR @Op21_1241$qnv                 ; 0x0753 9a +st3 -> (21,0x1241) EMITTED
        DB 0a3h, 096h, 047h, 06ah, 000h, 066h, 068h, 002h ; 0x0758
        DB 07fh, 000h, 000h                            ; 0x0760
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0763 9a +st3 -> IMPORT#3:173 EMITTED
        DB 050h                                        ; 0x0768
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0769 9a +st3 -> IMPORT#3:69 EMITTED
        DB 089h, 046h                                  ; 0x076e
        DB 0f8h, 0ffh, 076h, 0f8h                      ; 0x0770
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0774 9a +st3 -> IMPORT#3:69 EMITTED
        DB 0ffh, 036h, 096h, 047h                      ; 0x0779
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x077d 9a +st3 -> IMPORT#3:66 EMITTED
        DB 089h, 046h, 0f6h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 036h, 096h, 047h, 00eh ; 0x0782
        DB 0e8h, 038h, 0fah, 083h, 0c4h, 006h, 089h, 046h, 0fah, 083h, 07eh, 0fah, 000h, 00fh, 084h, 021h ; 0x0790; e8 -> 0x01cb cross-cell
        DB 004h, 0c6h, 046h, 0d3h, 000h, 0c6h, 046h, 0d2h, 000h, 0bfh, 001h, 000h, 0ffh, 036h, 096h, 047h ; 0x07a0
        DB 06ah, 000h                                  ; 0x07b0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x07b2 9a +st3 -> IMPORT#3:34 EMITTED
        DB 016h, 08dh, 046h, 0b4h, 050h, 090h, 00eh, 0e8h, 02fh ; 0x07b7; e8 -> 0x0bf0 cross-cell
        DB 004h, 083h, 0c4h, 004h, 08bh, 046h, 0b8h, 089h, 046h, 0eah, 08bh, 046h, 0bah, 089h, 046h, 0ech ; 0x07c0
        DB 08bh, 046h, 0bch, 089h, 046h, 0eeh, 08bh, 046h, 0beh, 089h, 046h, 0f0h, 0ffh, 036h, 000h, 05ah ; 0x07d0
        DB 0ffh, 036h, 0feh, 059h                      ; 0x07e0
        CALL    FAR PTR @Op20_0f34$qnv                 ; 0x07e4 9a +st3 -> (20,0x0f34) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h, 016h, 08dh    ; 0x07e9
        DB 046h, 0eah, 050h, 0ffh, 076h, 0fah, 06ah, 000h, 016h, 08dh, 046h, 0e4h, 050h ; 0x07f0
        CALL    FAR PTR @Op20_0d29$qnv                 ; 0x07fd 9a +st3 -> (20,0x0d29) EMITTED
        DB 083h, 0c4h, 010h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h ; 0x0802
        CALL    FAR PTR @Op20_0f34$qnv                 ; 0x080d 9a +st3 -> (20,0x0f34) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 0f6h, 06ah, 00eh ; 0x0812
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x081c 9a +st3 -> IMPORT#1:80 EMITTED
        DB 050h, 0ffh, 076h, 0f6h, 06ah, 00ch          ; 0x0821
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0827 9a +st3 -> IMPORT#1:80 EMITTED
        DB 08bh, 0d0h, 058h, 0f7h                      ; 0x082c
        DB 0eah, 050h, 08dh, 046h, 0eah, 08ch, 0d2h, 0b9h, 008h, 000h ; 0x0830
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x083a 9a +st3 -> (1,0x4831) EMITTED
        CALL    FAR PTR @Op20_0b82$qnv                 ; 0x083f 9a +st3 -> (20,0x0b82) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0dch, 089h, 046h, 0dah, 066h, 083h, 07eh ; 0x0844
        DB 0dah, 000h, 075h, 003h, 0e9h, 0ach, 002h, 0ffh, 076h, 0dch, 0ffh, 076h, 0dah, 016h, 08dh, 046h ; 0x0850
        DB 0deh, 050h                                  ; 0x0860
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x0862 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0eah, 050h ; 0x0867
        CALL    FAR PTR @Op20_19ce$qnv                 ; 0x086f 9a +st3 -> (20,0x19ce) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0dch, 0ffh, 076h, 0dah ; 0x0874
        CALL    FAR PTR @Op20_0c79$qnv                 ; 0x087d 9a +st3 -> (20,0x0c79) EMITTED
        DB 083h, 0c4h, 004h, 089h, 046h, 0f4h, 0ffh, 076h, 0f4h, 06ah, 00eh ; 0x0882
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x088d 9a +st3 -> IMPORT#1:87 EMITTED
        DB 050h                                        ; 0x0892
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0893 9a +st3 -> IMPORT#1:45 EMITTED
        DB 0c4h, 05eh, 012h, 026h, 083h, 03fh, 002h, 07ch ; 0x0898
        DB 00ah, 0c4h, 05eh, 012h, 026h, 080h, 07fh, 007h, 000h, 075h, 013h, 0ffh, 036h, 096h, 047h, 016h ; 0x08a0
        DB 08dh, 086h, 078h, 0ffh, 050h, 06ah, 03ch    ; 0x08b0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x08b7 9a +st3 -> IMPORT#3:36 EMITTED
        DB 0ebh, 01ah, 06ah, 01fh                      ; 0x08bc
        DB 08bh, 046h, 012h, 005h, 007h, 000h, 0ffh, 076h, 014h, 050h, 016h, 08dh, 086h, 078h, 0ffh, 050h ; 0x08c0
        CALL    FAR PTR @Op1_1600$qnv                  ; 0x08d0 9a +st3 -> (1,0x1600) EMITTED
        DB 083h, 0c4h, 00ah, 0c6h, 046h, 097h, 000h, 0c6h, 046h, 097h, 000h ; 0x08d5
        DB 016h, 08dh, 046h, 0d4h, 050h, 0ffh, 076h, 0fah, 016h, 08dh, 086h, 078h, 0ffh, 050h ; 0x08e0
        CALL    FAR PTR @Op3_2280$qnv                  ; 0x08ee 9a +st3 -> (3,0x2280) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 0f0h, 016h, 08dh, 046h, 0deh, 050h ; 0x08f3
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x08fd 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0dch, 0ffh, 076h, 0dah, 016h, 08dh, 046h, 0deh, 050h ; 0x0902
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x0910 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 0e9h, 035h, 002h, 03bh, 03eh, 054h, 004h, 07ch ; 0x0915
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 0a2h, 072h, 047h, 047h, 080h, 07eh, 0d2h, 000h ; 0x0920
        DB 075h, 017h, 00bh, 0f6h, 075h, 011h, 0ffh, 076h, 0d4h ; 0x0930
        CALL    FAR PTR @Op3_2338$qnv                  ; 0x0939 9a +st3 -> (3,0x2338) EMITTED
        DB 083h, 0c4h                                  ; 0x093e
        DB 002h, 08bh, 0f0h, 0c6h, 046h, 0d2h, 001h, 0ebh, 00ah, 0ffh, 076h, 0d4h, 00eh, 0e8h, 066h, 0fdh ; 0x0940; e8 -> 0x06b6 intra-cell
        DB 083h, 0c4h, 002h, 080h, 03eh, 072h, 047h, 000h, 074h, 00ch, 08dh, 045h, 0ffh, 050h ; 0x0950
        CALL    FAR PTR @Op3_2bb9$qnv                  ; 0x095e 9a +st3 -> (3,0x2bb9) EMITTED
        DB 083h, 0c4h, 002h, 0c6h, 046h, 0c1h, 000h, 066h, 083h, 07eh, 006h, 000h, 00fh ; 0x0963
        DB 084h, 0bbh, 000h, 06ah, 000h, 066h, 068h, 002h, 07fh ; 0x0970

SEG04C  ENDS
        END
