; U00003EB.ASM - UNLOCK.EXE ord-21 cell [0x0000,0x03eb) (1003 B of 7537; seg 21 gid 0x10a0, census).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 7,537; fixup TABLES DIFFER (314/314 records, identical soffset sets; 2 far-call targets shifted per binary: H -> 0x5f30, 0x0d8b, U -> 0x5e40, 0x0d82); data differs at 436 B in 93 clusters of the per-binary DGROUP-immediate class (
;         [0x0108,0x010e) [0x013e,0x0144) [0x0153,0x0159) [0x0168,0x016e)
;         [0x018d,0x018f) [0x019d,0x019f) [0x01a7,0x01a9) [0x01b5,0x01b7)
;         [0x01e2,0x01e4) [0x01f4,0x01f6) [0x0238,0x0245) [0x02b6,0x02b8)
;         [0x02ee,0x02f0) [0x0308,0x030a) [0x0322,0x0324) [0x0343,0x0345)
;         [0x0353,0x0355) [0x0366,0x0368) [0x038b,0x039c) [0x0419,0x0427)
;         [0x0518,0x051a) [0x0541,0x0547) [0x0592,0x0594) [0x05bc,0x05be)
;         [0x0622,0x0624) [0x063e,0x0640) [0x06d1,0x06d7) [0x06f0,0x06fa)
;         [0x0745,0x075a) [0x0764,0x076e) [0x077b,0x0785) [0x0792,0x079c)
;         [0x07a9,0x07b4) [0x07d6,0x07e7) [0x0834,0x0836) [0x0f94,0x0fa2)
;         [0x0feb,0x0ff1) [0x100b,0x1011) [0x1020,0x1022) [0x1098,0x10a4)
;         [0x10ed,0x10ef) [0x113c,0x1141) [0x11a6,0x11ac) [0x11c0,0x11c2)
;         [0x11cc,0x11d6) [0x1219,0x122a) [0x1237,0x1239) [0x1254,0x125d)
;         [0x1266,0x126b) [0x1540,0x1545) [0x154d,0x1557) [0x1567,0x1569)
;         [0x1575,0x157d) [0x1588,0x158a) [0x1596,0x159e) [0x15c3,0x15cd)
;         [0x15f1,0x15fb) [0x1626,0x1630) [0x165b,0x1665) [0x1689,0x1693)
;         [0x16b7,0x16c1) [0x16e2,0x16ec) [0x170d,0x1717) [0x1761,0x1763)
;         [0x1770,0x177a) [0x179f,0x17a9) [0x17d0,0x17da) [0x1801,0x180b)
;         [0x182c,0x1836) [0x185b,0x1865) [0x188a,0x1894) [0x18cd,0x18d7)
;         [0x18fe,0x1908) [0x1932,0x193c) [0x1963,0x196d) [0x19a1,0x19ab)
;         [0x19d3,0x19dd) [0x1a05,0x1a0f) [0x1a37,0x1a41) [0x1a69,0x1a73)
;         [0x1aa1,0x1aab) [0x1ad8,0x1ae2) [0x1b12,0x1b1c) [0x1b4c,0x1b56)
;         [0x1b83,0x1b8d) [0x1bba,0x1bc4) [0x1c64,0x1c6e) [0x1c96,0x1ca0)
;         [0x1cc8,0x1cd2) [0x1cf5,0x1d06) [0x1d12,0x1d18) [0x1d23,0x1d25)
;         [0x1d44,0x1d4e)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 97 fns (1E-class) 6,633 B + 9 runs 904 B = 7,537 checksum-true (both binaries, identical span tables); 314 fixups by-tgt 1:102 10:4 11:3 16:2 17:4 18:71 19:4 20:10 21:33 23:4 25:5 26:2 29:10 31:3 33:2 36:7 37:1 38:6 4:5 40:3 5:1 IMP:32; by-stype st2 9 / st3 268 / st5 37; 191 far-call sites.; 32 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 39ad01941203ae6991ace01b6387013d fixups 40 span 1003 B
; DEBT CLASSES: st3 -> (1,*) CRT x102, (10,*) x3, (11,*) x3, (16,*) x2, (17,*) x4, (18,*) x3, (19,*) x4, (20,*) x10, (23,*) x4, (25,*) x5, (29,*) x10, (31,*) x3, (33,*) x2, (36,*) x7, (37,*) x1, (38,*) x6, (4,*) x5, (40,*) x3, (5,*) x1, (IMP,*) x2 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op21_* set); IMP:x32 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; 11 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x37 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w9): TASM /ml /t; SEG21C group in both EXE RSPs target-offset order (this chain slots exactly where the S43PB2E pad was - between the SEG20C cells and the SEG22C cells; ticket 001-exe-w9, the S43PB2E retirement - SEG21C was its only coverage; DEF ordinal 21 by first appearance); WORD SEGDEF at the 0x0000 start; mints 8 (the EXT43 @Op21_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w9, org run 20261024-1400, lane ExeW9. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op17_0fba$qnv:FAR
        EXTRN   @Op17_15f2$qnv:FAR
        EXTRN   @Op19_0000$qnv:FAR
        EXTRN   @Op19_003a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op20_10bd$qnv:FAR
        EXTRN   @Op20_1ac5$qnv:FAR
        EXTRN   @Op20_1eca$qnv:FAR
        EXTRN   @Op29_0cc1$qnv:FAR
        EXTRN   @Op36_0c32$qnv:FAR
        EXTRN   @Op36_0d34$qnv:FAR
        EXTRN   @Op36_0de0$qnv:FAR
        EXTRN   @Op36_0ed5$qnv:FAR
        EXTRN   @Op4_14d8$qnv:FAR
        EXTRN   @Op5_13c3$qnv:FAR

        PUBLIC  @Op21_0000$qnv
        PUBLIC  @Op21_0025$qnv
        PUBLIC  @Op21_003a$qnv
        PUBLIC  @Op21_00e9$qnv
        PUBLIC  @Op21_017a$qnv
        PUBLIC  @Op21_01c9$qnv
        PUBLIC  @Op21_02a4$qnv
        PUBLIC  @Op21_03ab$qnv, @Op21_0330$qnv
        PUBLIC  @Op21_0225$qnv
        PUBLIC  @Op21_0270$qnv
        PUBLIC  @Op21_02db$qnv
        PUBLIC  @Op21_02f5$qnv
        PUBLIC  @Op21_030f$qnv
        PUBLIC  @Op21_0378$qnv

SEG21C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG21C

FN0000:
@Op21_0000$qnv:                          ; = FN0000 (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000c 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 002h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0011
        CALL    FAR PTR @Op20_1ac5$qnv                 ; 0x0019 9a +st3 -> (20,0x1ac5) EMITTED
        DB 083h, 0c4h                                  ; 0x001e
        DB 006h, 01fh, 05dh, 04dh, 0cbh                ; 0x0020
FN0025:
@Op21_0025$qnv:                          ; = FN0025 (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0025
        DB 0c0h                                        ; 0x0030
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0031 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0036
FN003a:
@Op21_003a$qnv:                          ; = FN003A (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x003a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0040
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0046 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x004b
FN004f:
        DB 08ch                                        ; 0x004f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0050
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x005b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0060
        CALL    FAR PTR @Op5_13c3$qnv                  ; 0x006c 9a +st3 -> (5,0x13c3) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x0071
FN0078:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0078
        DB 08eh, 0d8h, 0b8h, 014h, 000h                ; 0x0080
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0085 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah          ; 0x008a
        DB 016h, 08dh, 046h, 0f8h, 050h                ; 0x0090
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x0095 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h          ; 0x009a
        DB 0eah, 050h, 00eh, 0e8h, 07fh, 0ffh, 083h, 0c4h, 004h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh ; 0x00a0; e8 -> 0x0025 intra-cell
        DB 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x00b0
        DB 006h                                        ; 0x00c0
        CALL    FAR PTR @Op20_1eca$qnv                 ; 0x00c1 9a +st3 -> (20,0x1eca) EMITTED
        DB 083h, 0c4h, 010h, 016h, 08dh, 046h, 0eah, 050h, 00eh, 0e8h ; 0x00c6; e8 -> 0x003a intra-cell
        DB 068h, 0ffh, 083h, 0c4h, 004h, 016h, 08dh, 046h, 0f8h, 050h ; 0x00d0
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x00da 9a +st3 -> (19,0x003a) EMITTED
        DB 083h                                        ; 0x00df
        DB 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x00e0
FN00e9:
@Op21_00e9$qnv:                          ; = FN00E9 (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x00e9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x00f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00f5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh          ; 0x00fa
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h, 0ffh, 076h ; 0x0100
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 060h, 0ffh, 083h, 0c4h, 010h, 01fh, 05dh, 04dh, 0cbh ; 0x0110; e8 -> 0x0078 intra-cell
FN011f:
        DB 08ch                                        ; 0x011f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0120
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x012b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 000h, 05ah ; 0x0130
        DB 0ffh, 036h, 0feh, 059h, 00eh, 0e8h, 0a1h, 0ffh, 083h, 0c4h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0140; e8 -> 0x00e9 intra-cell
        DB 006h, 0ffh, 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h, 00eh, 0e8h, 0f2h, 0feh, 083h, 0c4h, 008h ; 0x0150; e8 -> 0x004f intra-cell
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h ; 0x0160
        CALL    FAR PTR @Op20_10bd$qnv                 ; 0x016e 9a +st3 -> (20,0x10bd) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x0173
FN017a:
@Op21_017a$qnv:                          ; = FN017A (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x017a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0180
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0186 9a +st3 -> (1,0x41cb) EMITTED
        DB 01eh, 068h, 040h, 063h                      ; 0x018b
        CALL    FAR PTR @Op36_0ed5$qnv                 ; 0x018f 9a +st3 -> (36,0x0ed5) EMITTED
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 075h, 018h, 01eh, 068h, 040h, 063h, 0ffh ; 0x0194
        DB 076h, 008h, 0ffh, 076h, 006h, 01eh, 068h, 040h, 063h ; 0x01a0
        CALL    FAR PTR @Op36_0d34$qnv                 ; 0x01a9 9a +st3 -> (36,0x0d34) EMITTED
        DB 083h, 0c4h                                  ; 0x01ae
        DB 00ch, 0ebh, 012h, 01eh, 068h, 040h, 063h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0b9h, 008h, 000h ; 0x01b0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x01c0 9a +st3 -> (1,0x480f) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x01c5
FN01c9:
@Op21_01c9$qnv:                          ; = FN01C9 (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x01c9
        DB 01eh, 08eh, 0d8h, 0b8h, 008h, 000h          ; 0x01d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x01d6 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x01db 9a +st3 -> (29,0x0cc1) EMITTED
        DB 080h, 03eh, 048h, 00eh, 000h, 074h, 020h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 008h, 0ffh ; 0x01e0
        DB 076h, 006h, 01eh, 068h, 040h, 063h          ; 0x01f0
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x01f6 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h, 00ch, 00ah, 0c0h                ; 0x01fb
        DB 075h, 005h, 090h, 00eh, 0e8h, 029h, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 069h ; 0x0200; e8 -> 0x0330 intra-cell; e8 -> 0x017a intra-cell
        DB 0ffh, 083h, 0c4h, 004h, 090h, 00eh, 0e8h, 0f6h, 000h ; 0x0210; e8 -> 0x030f intra-cell
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0219 9a +st3 -> (29,0x0cc1) EMITTED
        DB 08dh, 066h                                  ; 0x021e
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x0220
FN0225:
@Op21_0225$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0225
        DB 0c0h                                        ; 0x0230
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0231 9a +st3 -> (1,0x41cb) EMITTED
        DB 080h, 03eh, 048h, 00eh, 000h, 074h, 02dh, 0ffh, 036h, 0bch ; 0x0236
        DB 059h, 0ffh, 036h, 0bah, 059h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0240
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x024b 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 046h, 006h, 005h, 005h, 000h, 0ffh, 076h, 008h, 050h, 00eh, 0e8h, 0c4h ; 0x0250; e8 -> 0x0025 intra-cell
        DB 0fdh, 083h, 0c4h, 004h, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x0260
FN0270:
@Op21_0270$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0270
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x027c 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h, 006h, 005h, 005h, 000h, 0ffh, 076h, 008h, 050h, 00eh, 0e8h, 0abh, 0fdh, 083h ; 0x0281; e8 -> 0x003a intra-cell
        DB 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0290
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x0298 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x029d
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x02a0
FN02a4:
@Op21_02a4$qnv:                          ; = FN02A4 (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x02a4
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x02b0 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a0h, 048h, 00eh, 01fh, 05dh, 04dh, 0cbh    ; 0x02b5
FN02bc:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x02bc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x02c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x02c8 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op17_0fba$qnv                 ; 0x02cd 9a +st3 -> (17,0x0fba) EMITTED
        CALL    FAR PTR @Op17_15f2$qnv                 ; 0x02d2 9a +st3 -> (17,0x15f2) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x02d7
FN02db:
@Op21_02db$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x02db
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x02e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x02e7 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 006h, 048h, 00eh                      ; 0x02ec
        DB 000h, 01fh, 05dh, 04dh, 0cbh                ; 0x02f0
FN02f5:
@Op21_02f5$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x02f5
        DB 0c0h                                        ; 0x0300
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0301 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 006h, 048h, 00eh, 001h, 01fh, 05dh, 04dh, 0cbh ; 0x0306
FN030f:
@Op21_030f$qnv:
        DB 08ch                                        ; 0x030f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0310
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x031b 9a +st3 -> (1,0x41cb) EMITTED
        DB 080h, 03eh, 048h, 00eh, 000h, 074h, 005h, 090h, 00eh, 0e8h, 004h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x0320; e8 -> 0x0330 intra-cell
FN0330:
@Op21_0330$qnv:                         ; mint @ 0x0330 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0330 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x033c 9a +st3 -> (1,0x41cb) EMITTED
        DB 01eh, 068h, 040h, 063h                      ; 0x0341
        CALL    FAR PTR @Op36_0ed5$qnv                 ; 0x0345 9a +st3 -> (36,0x0ed5) EMITTED
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 075h          ; 0x034a
        DB 01fh, 01eh, 068h, 040h, 063h, 00eh, 0e8h, 0c6h, 0fdh, 083h, 0c4h, 004h, 06ah, 000h, 06ah, 000h ; 0x0350; e8 -> 0x011f intra-cell
        DB 06ah, 000h, 06ah, 000h, 01eh, 068h, 040h, 063h ; 0x0360
        CALL    FAR PTR @Op36_0c32$qnv                 ; 0x0368 9a +st3 -> (36,0x0c32) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x036d
        DB 00eh, 0e8h, 048h, 0ffh, 01fh, 05dh, 04dh, 0cbh ; 0x0370; e8 -> 0x02bc intra-cell
FN0378:
@Op21_0378$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0378
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0380
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0384 9a +st3 -> (1,0x41cb) EMITTED
        DB 080h, 03eh, 048h, 00eh, 000h, 074h, 017h    ; 0x0389
        DB 0ffh, 036h, 0c0h, 059h, 0ffh, 036h, 0beh, 059h, 0c4h, 01eh, 0beh, 059h, 026h, 0c4h, 05fh, 001h ; 0x0390
        DB 026h, 0ffh, 05fh, 028h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x03a0
FN03ab:
@Op21_03ab$qnv:                          ; = FN03AB (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x03ab
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x03b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x03b8 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x03bd 9a +st3 -> (29,0x0cc1) EMITTED
        DB 0ffh, 076h, 006h, 066h, 068h, 049h, 06dh, 030h, 038h ; 0x03c2
        CALL    FAR PTR @Op4_14d8$qnv                  ; 0x03cb 9a +st3 -> (4,0x14d8) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x03d0
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x03d9 9a +st3 -> (29,0x0cc1) EMITTED
        DB 08bh, 056h                                  ; 0x03de
        DB 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x03e0

SEG21C  ENDS
        END
