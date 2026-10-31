; U03EB821.ASM - UNLOCK.EXE ord-21 cell [0x03eb,0x0821) (1078 B of 7537; seg 21 gid 0x10a0, census).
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
; zone md5 8fdede0cb039cb433aef37bbc73bb6c7 fixups 35 span 1078 B
; DEBT CLASSES: st3 -> (1,*) CRT x102, (10,*) x3, (11,*) x3, (16,*) x2, (17,*) x4, (18,*) x3, (19,*) x4, (20,*) x10, (23,*) x4, (25,*) x5, (29,*) x10, (31,*) x3, (33,*) x2, (36,*) x7, (37,*) x1, (38,*) x6, (4,*) x5, (40,*) x3, (5,*) x1, (IMP,*) x2 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op21_* set); IMP:x32 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; 11 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x37 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w9): TASM /ml /t; SEG21C group in both EXE RSPs target-offset order (this chain slots exactly where the S43PB2E pad was - between the SEG20C cells and the SEG22C cells; ticket 001-exe-w9, the S43PB2E retirement - SEG21C was its only coverage; DEF ordinal 21 by first appearance); BYTE SEGDEF at the 0x03eb start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w9, org run 20261024-1400, lane ExeW9. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        PUBLIC  @Op21_07f6$qnv, @Op21_062c$qnv, @Op21_060d$qnv, @Op21_05a0$qnv
        PUBLIC  @Op21_04a7$qnv
        PUBLIC  @Op21_0644$qnv, @Op21_0652$qnv

        EXTRN   @Op18_12f7$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_04fb$qnv:FAR
        EXTRN   @Op20_053d$qnv:FAR
        EXTRN   @Op20_1eca$qnv:FAR
        EXTRN   @Op21_0848$qnv:FAR
        EXTRN   @Op25_148e$qnv:FAR
        EXTRN   @Op36_0cc8$qnv:FAR
        EXTRN   @Op36_0d34$qnv:FAR
        EXTRN   @Op38_0c33$qnv:FAR
        EXTRN   @Op38_1551$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR

SEG21C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG21C

FN03eb:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x03eb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x03f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x03f7 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 0feh, 06ah, 0feh                      ; 0x03fc
        DB 016h, 08dh, 046h, 006h, 050h                ; 0x0400
        CALL    FAR PTR @Op36_0cc8$qnv                 ; 0x0405 9a +st3 -> (36,0x0cc8) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h          ; 0x040a
        DB 006h, 050h, 016h, 08dh, 046h, 006h, 050h, 0ffh, 036h, 08eh, 00dh, 0ffh, 036h, 08ch, 00dh, 0ffh ; 0x0410
        DB 036h, 0fch, 059h, 0ffh, 036h, 0fah, 059h    ; 0x0420
        CALL    FAR PTR @Op20_1eca$qnv                 ; 0x0427 9a +st3 -> (20,0x1eca) EMITTED
        DB 083h, 0c4h, 010h, 01fh                      ; 0x042c
        DB 05dh, 04dh, 0cbh                            ; 0x0430
FN0433:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0433
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x043f 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 04eh, 00eh, 08bh, 076h, 010h, 0f7h, 0c6h, 002h, 000h, 074h ; 0x0444
        DB 008h, 0f7h, 0c6h, 001h, 000h, 075h, 002h, 0ebh, 03bh, 0f7h, 0c6h, 001h, 000h, 074h, 016h, 0f7h ; 0x0450
        DB 0c6h, 002h, 000h, 075h, 010h, 0c4h, 05eh, 00ah, 026h, 08bh, 007h, 02bh, 0c1h, 0c4h, 05eh, 006h ; 0x0460
        DB 026h, 089h, 007h, 0ebh, 02dh, 0c4h, 05eh, 00ah, 026h, 08bh, 007h, 0c4h, 05eh, 006h, 026h, 02bh ; 0x0470
        DB 007h, 02bh, 0c1h, 099h, 02bh, 0c2h, 0d1h, 0f8h, 0c4h, 05eh, 006h, 026h, 003h, 007h, 0c4h, 05eh ; 0x0480
        DB 006h, 026h, 089h, 007h, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 003h, 0c1h, 0c4h, 05eh, 00ah, 026h ; 0x0490
        DB 089h, 007h, 05eh, 01fh, 05dh, 04dh, 0cbh    ; 0x04a0
FN04a7:
@Op21_04a7$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x04a7
        DB 0d8h, 033h, 0c0h                            ; 0x04b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x04b3 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 00eh, 066h, 0c1h, 0e8h, 010h ; 0x04b8; e8 -> 0x54d1 cross-cell
        DB 050h, 0ffh, 076h, 00ch, 08bh, 046h, 006h, 005h, 006h, 000h, 0ffh, 076h, 008h, 050h, 08bh, 046h ; 0x04c0
        DB 006h, 005h, 002h, 000h, 0ffh, 076h, 008h, 050h, 00eh, 0e8h, 057h, 0ffh, 083h, 0c4h, 00ch, 08bh ; 0x04d0; e8 -> 0x0433 intra-cell
        DB 046h, 00eh, 050h, 0ffh, 076h, 00ah, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h, 008h, 050h ; 0x04e0
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 039h, 0ffh, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh ; 0x04f0; e8 -> 0x0433 intra-cell
        DB 0cbh, 000h                                  ; 0x0500
FN0502:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0502
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x050e 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 0c4h, 01eh, 0beh, 059h, 026h, 0ffh, 077h, 012h, 026h, 0ffh ; 0x0513
        DB 077h, 010h                                  ; 0x0520
        CALL    FAR PTR @Op38_1551$qnv                 ; 0x0522 9a +st3 -> (38,0x1551) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x0527
FN052e:
        DB 08ch, 0d0h                                  ; 0x052e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0530
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x053a 9a +st3 -> (1,0x41cb) EMITTED
        DB 01eh                                        ; 0x053f
        DB 068h, 04bh, 00eh, 0c4h, 01eh, 0beh, 059h, 026h, 0ffh, 077h, 012h, 026h, 0ffh, 077h, 010h ; 0x0540
        CALL    FAR PTR @Op38_1551$qnv                 ; 0x054f 9a +st3 -> (38,0x1551) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x0554
FN055b:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x055b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0560
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0567 9a +st3 -> (1,0x41cb) EMITTED
        DB 080h, 07eh, 006h, 000h                      ; 0x056c
        DB 074h, 006h, 00eh, 0e8h, 0b8h, 0ffh, 0ebh, 004h, 00eh, 0e8h, 086h, 0ffh, 01fh, 05dh, 04dh, 0cbh ; 0x0570; e8 -> 0x052e intra-cell; e8 -> 0x0502 intra-cell
FN0580:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0580
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x058c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a0h, 04ah, 00eh, 050h, 00eh, 0e8h, 0c2h, 0ffh, 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh ; 0x0591; e8 -> 0x055b intra-cell
FN05a0:
@Op21_05a0$qnv:                         ; mint @ 0x05a0 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x01b5 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x05ac 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h                                  ; 0x05b1
        CALL    FAR PTR @Op25_148e$qnv                 ; 0x05b3 9a +st3 -> (25,0x148e) EMITTED
        DB 083h, 0c4h, 002h, 0a2h, 04ah, 00eh, 00eh, 0e8h ; 0x05b8; e8 -> 0x0580 intra-cell
        DB 0beh, 0ffh, 01fh, 05dh, 04dh, 0cbh          ; 0x05c0
FN05c6:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x05c6
        DB 033h, 0c0h                                  ; 0x05d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x05d2 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x05d7
FN05db:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x05db
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x05e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x05e7 9a +st3 -> (1,0x41cb) EMITTED
        DB 00eh, 0e8h, 03eh, 0ffh                      ; 0x05ec; e8 -> 0x052e intra-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x05f0
FN05f4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x05f4
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0600 9a +st3 -> (1,0x41cb) EMITTED
        DB 00eh, 0e8h, 077h, 0ffh, 01fh, 05dh, 04dh, 0cbh ; 0x0605; e8 -> 0x0580 intra-cell
FN060d:
@Op21_060d$qnv:                         ; mint @ 0x060d (XL1628 provider round)
        DB 08ch, 0d0h, 090h    ; 0x0222 (XL1628)
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0610
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0619 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah, 046h                                  ; 0x061e
        DB 006h, 0a2h, 04ah, 00eh, 00eh, 0e8h, 058h, 0ffh, 01fh, 05dh, 04dh, 0cbh ; 0x0620; e8 -> 0x0580 intra-cell
FN062c:
@Op21_062c$qnv:                         ; mint @ 0x062c (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h    ; 0x0241 (XL1628)
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0630
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0638 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a0h, 04ah, 00eh                            ; 0x063d
        DB 01fh, 05dh, 04dh, 0cbh    ; 0x0255 (XL1628)
@Op21_0644$qnv:                         ; mint @ 0x0644 (U-C pubdef re-pin)
        DD      FAR PTR @Op21_0848$qnv        ; 0x0644 DD +st3 (XL1628 X-plane)
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h    ; 0x025d (XL1628)
        DB 000h, 000h                                      ; 0x0650
@Op21_0652$qnv:                         ; mint @ 0x0652 (U-C pubdef re-pin)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0652
        DB 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0660; st5@0x0666 (21,0x0644) RAW/DEBT
FN0668:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0668
        DB 08eh, 0d8h, 0b8h, 032h, 000h                ; 0x0670
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0675 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh          ; 0x067a; st2@0x067b (21,0x0644) RAW/DEBT; st5@0x067e (21,0x0652) RAW/DEBT
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x0680 9a +st3 -> (40,0x0000) EMITTED
        DB 016h, 08dh, 046h, 0d4h, 050h                ; 0x0685
        CALL    FAR PTR @Op20_053d$qnv                 ; 0x068a 9a +st3 -> (20,0x053d) EMITTED
        DB 083h                                        ; 0x068f
        DB 0c4h, 004h, 081h, 07eh, 0d8h, 056h, 001h, 075h, 00eh, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h ; 0x0690
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 016h, 08dh, 046h, 0cch, 050h ; 0x06a0
        CALL    FAR PTR @Op20_04fb$qnv                 ; 0x06ac 9a +st3 -> (20,0x04fb) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0d4h, 050h, 016h, 08dh, 046h, 0cch, 050h, 016h, 08dh ; 0x06b1
        DB 046h, 0d4h, 050h                            ; 0x06c0
        CALL    FAR PTR @Op36_0d34$qnv                 ; 0x06c3 9a +st3 -> (36,0x0d34) EMITTED
        DB 083h, 0c4h, 00ch, 06ah, 000h, 06ah, 000h, 0ffh ; 0x06c8
        DB 036h, 0b8h, 059h, 0ffh, 036h, 0b6h, 059h, 06ah, 002h, 06ah, 000h, 066h, 06ah, 000h, 016h, 08dh ; 0x06d0
        DB 046h, 0d4h, 050h, 066h, 06ah, 000h          ; 0x06e0
        CALL    FAR PTR @Op38_0c33$qnv                 ; 0x06e6 9a +st3 -> (38,0x0c33) EMITTED
        DB 083h, 0c4h, 018h, 089h, 016h                ; 0x06eb
        DB 0c4h, 059h, 0a3h, 0c2h, 059h, 066h, 083h, 03eh, 0c2h, 059h, 000h, 00fh, 084h, 0b5h, 000h, 06ah ; 0x06f0
        DB 018h                                        ; 0x0700
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x0701 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh ; 0x0706
        DB 0c2h, 074h, 02ah, 0c7h, 046h, 0e8h, 00eh, 000h, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 003h, 000h ; 0x0710; e8 -> 0x0726 intra-cell; st2@0x071f (18,0x1978) RAW/DEBT
        DB 000h, 026h, 0c7h, 047h, 001h, 080h, 019h, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 003h, 000h, 000h ; 0x0720; st2@0x072e (21,0x0892) RAW/DEBT
        DB 026h, 0c7h, 047h, 001h, 09ah, 008h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch ; 0x0730; e8 -> 0x0741 intra-cell
        DB 08bh, 046h, 0fah, 089h, 016h, 05ch, 00eh, 0a3h, 05ah, 00eh, 0ffh, 036h, 0c4h, 059h, 0ffh, 036h ; 0x0740
        DB 0c2h, 059h, 0ffh, 036h, 05ch, 00eh, 0ffh, 036h, 05ah, 00eh ; 0x0750
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x075a 9a ff ff 00 00 - st3 -> (21,0x07f6) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h                                        ; 0x075f
        DB 0c4h, 008h, 0ffh, 036h, 05ch, 00eh, 0ffh, 036h, 05ah, 00eh, 0c4h, 01eh, 05ah, 00eh, 026h, 0c4h ; 0x0760
        DB 05fh, 001h, 026h, 0ffh, 05fh, 040h, 083h, 0c4h, 004h, 0ffh, 036h, 05ch, 00eh, 0ffh, 036h, 05ah ; 0x0770
        DB 00eh, 0c4h, 01eh, 05ah, 00eh, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 02ch, 083h, 0c4h, 004h ; 0x0780
        DB 0ffh, 036h, 05ch, 00eh, 0ffh, 036h, 05ah, 00eh, 0c4h, 01eh, 05ah, 00eh, 026h, 0c4h, 05fh, 001h ; 0x0790
        DB 026h, 0ffh, 05fh, 028h, 083h, 0c4h, 004h, 0c4h, 01eh, 05ah, 00eh, 066h, 026h, 08bh, 047h, 014h ; 0x07a0
        DB 066h, 0a3h, 0c6h, 059h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x07b0
        DB 04dh, 0cbh                                  ; 0x07c0
FN07c2:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x07c2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x07ce 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 0c2h, 059h, 000h, 074h, 017h, 0ffh, 036h, 05ch, 00eh, 0ffh ; 0x07d3
        DB 036h, 05ah, 00eh, 0c4h, 01eh, 05ah, 00eh, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 028h, 083h ; 0x07e0
        DB 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh          ; 0x07f0
FN07f6:
@Op21_07f6$qnv:                         ; mint @ 0x07f6 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h    ; 0x040b (XL1628)
        DB 033h, 0c0h                                  ; 0x0800
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0802 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 007h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh ; 0x0807
        DB 076h, 008h, 0ffh, 076h, 006h                ; 0x0810
        CALL    FAR PTR @Op18_12f7$qnv                 ; 0x0815 9a +st3 -> (18,0x12f7) EMITTED
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh          ; 0x081a
        DB 0cbh                                        ; 0x0820

; DEBT rows:
;   0x0644 st3 -> (21,0x0848)
;   0x0666 st5 -> (21,0x0644)
;   0x067b st2 -> (21,0x0644)
;   0x067e st5 -> (21,0x0652)
;   0x071f st2 -> (18,0x1978)
;   0x072e st2 -> (21,0x0892)

SEG21C  ENDS
        END
