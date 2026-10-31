; U0821F5A.ASM - UNLOCK.EXE ord-21 cell [0x0821,0x0f5a) (1849 B of 7537; seg 21 gid 0x10a0, census).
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
; zone md5 a501365b169aec9fb273a89d37330325 fixups 61 span 1849 B
; DEBT CLASSES: st3 -> (1,*) CRT x102, (10,*) x3, (11,*) x3, (16,*) x2, (17,*) x4, (18,*) x3, (19,*) x4, (20,*) x10, (23,*) x4, (25,*) x5, (29,*) x10, (31,*) x3, (33,*) x2, (36,*) x7, (37,*) x1, (38,*) x6, (4,*) x5, (40,*) x3, (5,*) x1, (IMP,*) x2 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op21_* set); IMP:x32 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; 11 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x37 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w9): TASM /ml /t; SEG21C group in both EXE RSPs target-offset order (this chain slots exactly where the S43PB2E pad was - between the SEG20C cells and the SEG22C cells; ticket 001-exe-w9, the S43PB2E retirement - SEG21C was its only coverage; DEF ordinal 21 by first appearance); BYTE SEGDEF at the 0x0821 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w9, org run 20261024-1400, lane ExeW9. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        PUBLIC  @Op21_085e$qnv, @Op21_0848$qnv, @Op21_0821$qnv
        PUBLIC  @Op21_0b83$qnv

        EXTRN   @Op18_1389$qnv:FAR
        EXTRN   @Op18_15e2$qnv:FAR
        EXTRN   @Op18_15f7$qnv:FAR
        EXTRN   @Op18_160c$qnv:FAR
        EXTRN   @Op18_1621$qnv:FAR
        EXTRN   @Op18_1636$qnv:FAR
        EXTRN   @Op18_164b$qnv:FAR
        EXTRN   @Op18_1675$qnv:FAR
        EXTRN   @Op18_168c$qnv:FAR
        EXTRN   @Op18_16a1$qnv:FAR
        EXTRN   @Op18_16d8$qnv:FAR
        EXTRN   @Op18_1700$qnv:FAR
        EXTRN   @Op18_1728$qnv:FAR
        EXTRN   @Op18_1750$qnv:FAR
        EXTRN   @Op18_1796$qnv:FAR
        EXTRN   @Op18_17cf$qnv:FAR
        EXTRN   @Op18_1808$qnv:FAR
        EXTRN   @Op18_1828$qnv:FAR
        EXTRN   @Op18_184b$qnv:FAR
        EXTRN   @Op18_186c$qnv:FAR
        EXTRN   @Op18_1948$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_1a01$qnv:FAR

SEG21C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG21C

FN0821:
@Op21_0821$qnv:                         ; mint @ 0x0821 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0000 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x082d 9a +st3 -> (1,0x41cb) EMITTED
        DB 01eh, 068h, 054h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0832
        CALL    FAR PTR @Op20_1a01$qnv                 ; 0x083c 9a +st3 -> (20,0x1a01) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x0020 (XL1628)
@Op21_0848$qnv:                         ; mint @ 0x0848 (XL1628 provider round)
        DB 004h, 000h, 090h, 020h, 00ah, 000h    ; 0x0027 (XL1628)
        DD      FAR PTR @Op21_085e$qnv        ; 0x084e DD +st3 (XL1628 X-plane)
        DB 043h, 048h, 069h, 064h, 065h, 057h, 069h, 06eh, 064h, 020h, 02ah, 000h    ; 0x0031 (XL1628)
@Op21_085e$qnv:                         ; mint @ 0x085e (XL1628 provider round)
        DB 018h, 000h    ; 0x003d (XL1628)
        DB 003h, 000h, 01ah, 000h, 001h, 000h, 055h, 010h, 024h, 000h, 030h, 000h, 000h, 000h, 000h, 000h ; 0x0860
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 043h, 048h, 069h, 064h, 065h, 057h, 069h, 06eh ; 0x0870
        DB 064h, 000h    ; 0x005f (XL1628)
        DD      FAR PTR @Op18_1948$qnv        ; 0x0882 DD +st3 (XL1628 X-plane)
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h    ; 0x0065 (XL1628)
        DB 000h, 000h    ; 0x006f (XL1628)
        DD      FAR PTR @Op21_085e$qnv        ; 0x0892 DD +st3 (XL1628 X-plane)
        DB 000h, 000h, 000h, 000h    ; 0x0075 (XL1628)
        DD      FAR PTR @Op18_1389$qnv        ; 0x089a DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_15e2$qnv        ; 0x089e DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_15f7$qnv        ; 0x08a2 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_160c$qnv        ; 0x08a6 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1621$qnv        ; 0x08aa DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1636$qnv        ; 0x08ae DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_164b$qnv        ; 0x08b2 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op21_0821$qnv        ; 0x08b6 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1675$qnv        ; 0x08ba DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_168c$qnv        ; 0x08be DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_16a1$qnv        ; 0x08c2 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_16d8$qnv        ; 0x08c6 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1700$qnv        ; 0x08ca DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1728$qnv        ; 0x08ce DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1750$qnv        ; 0x08d2 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1796$qnv        ; 0x08d6 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_17cf$qnv        ; 0x08da DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1808$qnv        ; 0x08de DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1828$qnv        ; 0x08e2 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_184b$qnv        ; 0x08e6 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_186c$qnv        ; 0x08ea DD +st3 (XL1628 X-plane)
FN08ee:
        DB 08ch, 0d0h                                  ; 0x08ee
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x08f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x08fb 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 012h, 0ebh, 079h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 066h ; 0x0900
        DB 08bh, 046h, 00ch, 066h, 089h, 046h, 0f6h, 033h, 0f6h, 0ebh, 02fh, 0c4h, 05eh, 0fah, 026h, 08ah ; 0x0910
        DB 007h, 0c4h, 05eh, 0f6h, 026h, 088h, 007h, 033h, 0c0h, 083h, 046h, 0fah, 001h, 015h, 000h, 000h ; 0x0920
        DB 0b9h, 0ffh, 0ffh, 0d3h, 0e0h, 001h, 046h, 0fch, 033h, 0c0h, 083h, 046h, 0f6h, 001h, 015h, 000h ; 0x0930; st5@0x0931 IMPORT#2:113 RAW/DEBT
        DB 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e0h, 001h, 046h, 0f8h, 046h, 03bh, 0f7h, 07ch, 0cdh, 066h, 00fh ; 0x0940; st5@0x0942 IMPORT#2:113 RAW/DEBT
        DB 0bfh, 046h, 00ah, 066h, 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh, 001h, 046h, 006h, 013h, 0dah, 0b9h ; 0x0950
        DB 0ffh, 0ffh, 0d3h, 0e3h, 001h, 05eh, 008h, 066h, 00fh, 0bfh, 046h, 010h, 066h, 00fh, 0a4h, 0c2h ; 0x0960; st5@0x0960 IMPORT#2:113 RAW/DEBT
        DB 010h, 033h, 0dbh, 001h, 046h, 00ch, 013h, 0dah, 0b9h, 0ffh, 0ffh, 0d3h, 0e3h, 001h, 05eh, 00eh ; 0x0970; st5@0x0979 IMPORT#2:113 RAW/DEBT
        DB 08bh, 046h, 014h, 0ffh, 04eh, 014h, 00bh, 0c0h, 00fh, 08fh, 07bh, 0ffh, 05fh, 05eh, 08dh, 066h ; 0x0980
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x0990
FN0995:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x0995
        DB 008h, 000h                                  ; 0x09a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x09a2 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 012h, 0e9h, 0a9h, 000h, 066h ; 0x09a7
        DB 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 00ch, 066h, 089h, 046h, 0f6h, 033h ; 0x09b0
        DB 0f6h, 0ebh, 05fh, 0c4h, 05eh, 0fah, 026h, 08ah, 007h, 098h, 03dh, 0ffh, 0ffh, 074h, 030h, 0c4h ; 0x09c0
        DB 05eh, 0fah, 026h, 08ah, 007h, 0c4h, 05eh, 0f6h, 026h, 088h, 007h, 033h, 0c0h, 083h, 046h, 0fah ; 0x09d0
        DB 001h, 015h, 000h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e0h, 001h, 046h, 0fch, 033h, 0c0h, 083h, 046h ; 0x09e0; st5@0x09e5 IMPORT#2:113 RAW/DEBT
        DB 0f6h, 001h, 015h, 000h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e0h, 001h, 046h, 0f8h, 0ebh, 022h, 033h ; 0x09f0; st5@0x09f6 IMPORT#2:113 RAW/DEBT
        DB 0c0h, 083h, 046h, 0f6h, 001h, 015h, 000h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e0h, 001h, 046h, 0f8h ; 0x0a00; st5@0x0a09 IMPORT#2:113 RAW/DEBT
        DB 033h, 0c0h, 083h, 046h, 0fah, 001h, 015h, 000h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e0h, 001h, 046h ; 0x0a10; st5@0x0a1a IMPORT#2:113 RAW/DEBT
        DB 0fch, 046h, 03bh, 0f7h, 07ch, 09dh, 066h, 00fh, 0bfh, 046h, 00ah, 066h, 00fh, 0a4h, 0c2h, 010h ; 0x0a20
        DB 033h, 0dbh, 001h, 046h, 006h, 013h, 0dah, 0b9h, 0ffh, 0ffh, 0d3h, 0e3h, 001h, 05eh, 008h, 066h ; 0x0a30; st5@0x0a38 IMPORT#2:113 RAW/DEBT
        DB 00fh, 0bfh, 046h, 010h, 066h, 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh, 001h, 046h, 00ch, 013h, 0dah ; 0x0a40
        DB 0b9h, 0ffh, 0ffh, 0d3h, 0e3h, 001h, 05eh, 00eh, 08bh, 046h, 014h, 0ffh, 04eh, 014h, 00bh, 0c0h ; 0x0a50; st5@0x0a51 IMPORT#2:113 RAW/DEBT
        DB 00fh, 08fh, 04bh, 0ffh, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0a60
FN0a6d:
        DB 08ch, 0d0h, 090h                            ; 0x0a6d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x0a70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a7a 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x0a7f
        DB 057h, 0e9h, 0eah, 000h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 014h ; 0x0a80
        DB 066h, 089h, 046h, 0f6h, 066h, 08bh, 046h, 00ch, 066h, 089h, 046h, 0f2h, 08bh, 076h, 010h, 033h ; 0x0a90
        DB 0ffh, 0ebh, 07bh, 0c4h, 05eh, 0f2h, 026h, 08ah, 007h, 098h, 085h, 0c6h, 074h, 030h, 0c4h, 05eh ; 0x0aa0
        DB 0fah, 026h, 08ah, 007h, 0c4h, 05eh, 0f6h, 026h, 088h, 007h, 033h, 0c0h, 083h, 046h, 0fah, 001h ; 0x0ab0
        DB 015h, 000h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e0h, 001h, 046h, 0fch, 033h, 0c0h, 083h, 046h, 0f6h ; 0x0ac0; st5@0x0ac4 IMPORT#2:113 RAW/DEBT
        DB 001h, 015h, 000h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e0h, 001h, 046h, 0f8h, 0ebh, 022h, 033h, 0c0h ; 0x0ad0; st5@0x0ad5 IMPORT#2:113 RAW/DEBT
        DB 083h, 046h, 0f6h, 001h, 015h, 000h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e0h, 001h, 046h, 0f8h, 033h ; 0x0ae0; st5@0x0ae8 IMPORT#2:113 RAW/DEBT
        DB 0c0h, 083h, 046h, 0fah, 001h, 015h, 000h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e0h, 001h, 046h, 0fch ; 0x0af0; st5@0x0af9 IMPORT#2:113 RAW/DEBT
        DB 083h, 0feh, 001h, 075h, 016h, 033h, 0c0h, 083h, 046h, 0f2h, 001h, 015h, 000h, 000h, 0b9h, 0ffh ; 0x0b00; st5@0x0b0f IMPORT#2:113 RAW/DEBT
        DB 0ffh, 0d3h, 0e0h, 001h, 046h, 0f4h, 0beh, 080h, 000h, 0ebh, 002h, 0d1h, 0feh, 047h, 03bh, 07eh ; 0x0b10
        DB 01ah, 07ch, 080h, 066h, 00fh, 0bfh, 046h, 00ah, 066h, 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh, 001h ; 0x0b20
        DB 046h, 006h, 013h, 0dah, 0b9h, 0ffh, 0ffh, 0d3h, 0e3h, 001h, 05eh, 008h, 066h, 00fh, 0bfh, 046h ; 0x0b30; st5@0x0b35 IMPORT#2:113 RAW/DEBT
        DB 018h, 066h, 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh, 001h, 046h, 014h, 013h, 0dah, 0b9h, 0ffh, 0ffh ; 0x0b40; st5@0x0b4e IMPORT#2:113 RAW/DEBT
        DB 0d3h, 0e3h, 001h, 05eh, 016h, 066h, 00fh, 0bfh, 046h, 012h, 066h, 00fh, 0a4h, 0c2h, 010h, 033h ; 0x0b50
        DB 0dbh, 001h, 046h, 00ch, 013h, 0dah, 0b9h, 0ffh, 0ffh, 0d3h, 0e3h, 001h, 05eh, 00eh, 08bh, 046h ; 0x0b60; st5@0x0b67 IMPORT#2:113 RAW/DEBT
        DB 01ch, 0ffh, 04eh, 01ch, 00bh, 0c0h, 00fh, 08fh, 00ah, 0ffh, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x0b70
        DB 05dh, 04dh, 0cbh                            ; 0x0b80
FN0b83:
@Op21_0b83$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00eh, 000h ; 0x0b83
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b90 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0f8h, 066h ; 0x0b95
        DB 08bh, 046h, 00ch, 066h, 089h, 046h, 0f4h, 0c4h, 05eh, 01ah, 026h, 08bh, 047h, 002h, 089h, 046h ; 0x0ba0
        DB 0f2h, 0c4h, 05eh, 01ah, 026h, 08bh, 007h, 089h, 046h, 0f0h, 066h, 083h, 07eh, 012h, 000h, 074h ; 0x0bb0
        DB 070h, 066h, 083h, 07eh, 016h, 000h, 074h, 069h, 0c4h, 05eh, 012h, 026h, 08bh, 047h, 002h, 0c4h ; 0x0bc0
        DB 05eh, 016h, 026h, 02bh, 047h, 002h, 08bh, 0f0h, 00bh, 0f6h, 07dh, 005h, 029h, 076h, 0f2h, 0ebh ; 0x0bd0
        DB 018h, 066h, 00fh, 0bfh, 0c6h, 066h, 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh, 001h, 046h, 0f8h, 013h ; 0x0be0
        DB 0dah, 0b9h, 0ffh, 0ffh, 0d3h, 0e3h, 001h, 05eh, 0fah, 0c4h, 05eh, 012h, 026h, 08bh, 007h, 0c4h ; 0x0bf0; st5@0x0bf2 IMPORT#2:113 RAW/DEBT
        DB 05eh, 016h, 026h, 02bh, 007h, 08bh, 0f0h, 00bh, 0f6h, 07dh, 005h, 029h, 076h, 0f0h, 0ebh, 021h ; 0x0c00
        DB 066h, 00fh, 0bfh, 0c6h, 066h, 00fh, 0bfh, 056h, 00ah, 066h, 00fh, 0afh, 0c2h, 066h, 00fh, 0a4h ; 0x0c10
        DB 0c2h, 010h, 033h, 0dbh, 001h, 046h, 0f8h, 013h, 0dah, 0b9h, 0ffh, 0ffh, 0d3h, 0e3h, 001h, 05eh ; 0x0c20; st5@0x0c2a IMPORT#2:113 RAW/DEBT
        DB 0fah, 0c4h, 05eh, 01eh, 08bh, 046h, 0f2h, 026h, 02bh, 047h, 002h, 08bh, 0f0h, 00bh, 0f6h, 07dh ; 0x0c30
        DB 024h, 0c4h, 05eh, 01eh, 026h, 08bh, 047h, 002h, 089h, 046h, 0f2h, 066h, 00fh, 0bfh, 0c6h, 066h ; 0x0c40
        DB 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh, 029h, 046h, 0f8h, 01bh, 0dah, 0b9h, 0ffh, 0ffh, 0d3h, 0e3h ; 0x0c50; st5@0x0c5c IMPORT#2:113 RAW/DEBT
        DB 001h, 05eh, 0fah, 0ebh, 018h, 066h, 00fh, 0bfh, 0c6h, 066h, 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh ; 0x0c60
        DB 001h, 046h, 0f4h, 013h, 0dah, 0b9h, 0ffh, 0ffh, 0d3h, 0e3h, 001h, 05eh, 0f6h, 0c4h, 05eh, 01eh ; 0x0c70; st5@0x0c76 IMPORT#2:113 RAW/DEBT
        DB 08bh, 046h, 0f0h, 026h, 02bh, 007h, 08bh, 0f0h, 00bh, 0f6h, 07dh, 02ch, 0c4h, 05eh, 01eh, 026h ; 0x0c80
        DB 08bh, 007h, 089h, 046h, 0f0h, 066h, 00fh, 0bfh, 0c6h, 066h, 00fh, 0bfh, 056h, 00ah, 066h, 00fh ; 0x0c90
        DB 0afh, 0c2h, 066h, 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh, 029h, 046h, 0f8h, 01bh, 0dah, 0b9h, 0ffh ; 0x0ca0; st5@0x0caf IMPORT#2:113 RAW/DEBT
        DB 0ffh, 0d3h, 0e3h, 001h, 05eh, 0fah, 0ebh, 021h, 066h, 00fh, 0bfh, 0c6h, 066h, 00fh, 0bfh, 056h ; 0x0cb0
        DB 010h, 066h, 00fh, 0afh, 0c2h, 066h, 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh, 001h, 046h, 0f4h, 013h ; 0x0cc0
        DB 0dah, 0b9h, 0ffh, 0ffh, 0d3h, 0e3h, 001h, 05eh, 0f6h, 0c4h, 05eh, 01ah, 026h, 08bh, 07fh, 006h ; 0x0cd0; st5@0x0cd2 IMPORT#2:113 RAW/DEBT
        DB 0c4h, 05eh, 01ah, 026h, 08bh, 047h, 004h, 089h, 046h, 0fch, 0c4h, 05eh, 01eh, 026h, 039h, 07fh ; 0x0ce0
        DB 006h, 07dh, 007h, 0c4h, 05eh, 01eh, 026h, 08bh, 07fh, 006h, 0c4h, 05eh, 01eh, 026h, 08bh, 047h ; 0x0cf0
        DB 004h, 03bh, 046h, 0fch, 07dh, 00ah, 0c4h, 05eh, 01eh, 026h, 08bh, 047h, 004h, 089h, 046h, 0fch ; 0x0d00
        DB 02bh, 07eh, 0f2h, 08bh, 046h, 0f0h, 029h, 046h, 0fch, 066h, 083h, 07eh, 012h, 000h, 074h, 034h ; 0x0d10
        DB 066h, 083h, 07eh, 016h, 000h, 074h, 02dh, 0c4h, 05eh, 016h, 026h, 08bh, 047h, 006h, 0c4h, 05eh ; 0x0d20
        DB 012h, 026h, 02bh, 047h, 002h, 08bh, 0f0h, 03bh, 0feh, 07eh, 002h, 08bh, 0feh, 0c4h, 05eh, 016h ; 0x0d30
        DB 026h, 08bh, 047h, 004h, 0c4h, 05eh, 012h, 026h, 02bh, 007h, 08bh, 0f0h, 039h, 076h, 0fch, 07eh ; 0x0d40
        DB 003h, 089h, 076h, 0fch, 00bh, 0ffh, 07eh, 045h, 083h, 07eh, 0fch, 000h, 07eh, 03fh, 080h, 07eh ; 0x0d50
        DB 022h, 000h, 074h, 01ch, 0ffh, 076h, 0fch, 057h, 0ffh, 076h, 010h, 0ffh, 076h, 0f6h, 0ffh, 076h ; 0x0d60
        DB 0f4h, 0ffh, 076h, 00ah, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 00eh, 0e8h, 017h, 0fch, 0ebh, 01ah ; 0x0d70; e8 -> 0x0995 intra-cell
        DB 0ffh, 076h, 0fch, 057h, 0ffh, 076h, 010h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h, 0ffh, 076h, 00ah ; 0x0d80
        DB 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 00eh, 0e8h, 054h, 0fbh, 083h, 0c4h, 010h, 05fh, 05eh, 08dh ; 0x0d90; e8 -> 0x08ee intra-cell
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x0da0
FN0da6:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0da6
        DB 0b8h, 014h, 000h                            ; 0x0db0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0db3 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 066h, 08bh, 046h, 006h, 066h, 089h ; 0x0db8
        DB 046h, 0f8h, 066h, 08bh, 046h, 00ch, 066h, 089h, 046h, 0f4h, 066h, 08bh, 046h, 012h, 066h, 089h ; 0x0dc0
        DB 046h, 0f0h, 0c7h, 046h, 0eeh, 080h, 000h, 0c4h, 05eh, 018h, 026h, 08bh, 047h, 002h, 089h, 046h ; 0x0dd0
        DB 0ech, 0c4h, 05eh, 018h, 026h, 08bh, 007h, 089h, 046h, 0eah, 0c4h, 05eh, 01ch, 08bh, 046h, 0ech ; 0x0de0
        DB 026h, 02bh, 047h, 002h, 089h, 046h, 0fch, 083h, 07eh, 0fch, 000h, 07dh, 055h, 0c4h, 05eh, 01ch ; 0x0df0
        DB 026h, 08bh, 047h, 002h, 089h, 046h, 0ech, 08bh, 046h, 0fch, 0f7h, 0d8h, 089h, 046h, 0fch, 066h ; 0x0e00
        DB 00fh, 0bfh, 046h, 0fch, 066h, 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh, 001h, 046h, 0f8h, 013h, 0dah ; 0x0e10
        DB 0b9h, 0ffh, 0ffh, 0d3h, 0e3h, 001h, 05eh, 0fah, 08bh, 046h, 0fch, 0bbh, 008h, 000h, 099h, 0f7h ; 0x0e20; st5@0x0e21 IMPORT#2:113 RAW/DEBT
        DB 0fbh, 066h, 098h, 066h, 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh, 001h, 046h, 0f4h, 013h, 0dah, 0b9h ; 0x0e30
        DB 0ffh, 0ffh, 0d3h, 0e3h, 001h, 05eh, 0f6h, 08ah, 04eh, 0fch, 080h, 0e1h, 007h, 0d3h, 07eh, 0eeh ; 0x0e40; st5@0x0e40 IMPORT#2:113 RAW/DEBT
        DB 0ebh, 019h, 066h, 00fh, 0bfh, 046h, 0fch, 066h, 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh, 001h, 046h ; 0x0e50
        DB 0f0h, 013h, 0dah, 0b9h, 0ffh, 0ffh, 0d3h, 0e3h, 001h, 05eh, 0f2h, 0c4h, 05eh, 01ch, 08bh, 046h ; 0x0e60; st5@0x0e64 IMPORT#2:113 RAW/DEBT
        DB 0eah, 026h, 02bh, 007h, 089h, 046h, 0fch, 083h, 07eh, 0fch, 000h, 07dh, 04fh, 0c4h, 05eh, 01ch ; 0x0e70
        DB 026h, 08bh, 007h, 089h, 046h, 0eah, 066h, 00fh, 0bfh, 046h, 0fch, 066h, 00fh, 0bfh, 056h, 00ah ; 0x0e80
        DB 066h, 00fh, 0afh, 0c2h, 066h, 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh, 029h, 046h, 0f8h, 01bh, 0dah ; 0x0e90
        DB 0b9h, 0ffh, 0ffh, 0d3h, 0e3h, 001h, 05eh, 0fah, 066h, 00fh, 0bfh, 046h, 0fch, 066h, 00fh, 0bfh ; 0x0ea0; st5@0x0ea1 IMPORT#2:113 RAW/DEBT
        DB 056h, 010h, 066h, 00fh, 0afh, 0c2h, 066h, 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh, 029h, 046h, 0f4h ; 0x0eb0
        DB 01bh, 0dah, 0b9h, 0ffh, 0ffh, 0d3h, 0e3h, 001h, 05eh, 0f6h, 0ebh, 022h, 066h, 00fh, 0bfh, 046h ; 0x0ec0; st5@0x0ec3 IMPORT#2:113 RAW/DEBT
        DB 0fch, 066h, 00fh, 0bfh, 056h, 016h, 066h, 00fh, 0afh, 0c2h, 066h, 00fh, 0a4h, 0c2h, 010h, 033h ; 0x0ed0
        DB 0dbh, 001h, 046h, 0f0h, 013h, 0dah, 0b9h, 0ffh, 0ffh, 0d3h, 0e3h, 001h, 05eh, 0f2h, 0c4h, 05eh ; 0x0ee0; st5@0x0ee7 IMPORT#2:113 RAW/DEBT
        DB 018h, 026h, 08bh, 077h, 006h, 0c4h, 05eh, 018h, 026h, 08bh, 07fh, 004h, 0c4h, 05eh, 01ch, 026h ; 0x0ef0
        DB 039h, 077h, 006h, 07dh, 007h, 0c4h, 05eh, 01ch, 026h, 08bh, 077h, 006h, 0c4h, 05eh, 01ch, 026h ; 0x0f00
        DB 039h, 07fh, 004h, 07dh, 007h, 0c4h, 05eh, 01ch, 026h, 08bh, 07fh, 004h, 02bh, 076h, 0ech, 02bh ; 0x0f10
        DB 07eh, 0eah, 00bh, 0f6h, 07eh, 02bh, 00bh, 0ffh, 07eh, 027h, 057h, 056h, 0ffh, 076h, 016h, 0ffh ; 0x0f20
        DB 076h, 0f2h, 0ffh, 076h, 0f0h, 0ffh, 076h, 010h, 0ffh, 076h, 0eeh, 0ffh, 076h, 0f6h, 0ffh, 076h ; 0x0f30
        DB 0f4h, 0ffh, 076h, 00ah, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 00eh, 0e8h, 01fh, 0fbh, 083h, 0c4h ; 0x0f40; e8 -> 0x0a6d intra-cell
        DB 018h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0f50

; DEBT rows:
;   0x084e st3 -> (21,0x085e)
;   0x0882 st3 -> (18,0x1948)
;   0x0892 st3 -> (21,0x085e)
;   0x089a st3 -> (18,0x1389)
;   0x089e st3 -> (18,0x15e2)
;   0x08a2 st3 -> (18,0x15f7)
;   0x08a6 st3 -> (18,0x160c)
;   0x08aa st3 -> (18,0x1621)
;   0x08ae st3 -> (18,0x1636)
;   0x08b2 st3 -> (18,0x164b)
;   0x08b6 st3 -> (21,0x0821)
;   0x08ba st3 -> (18,0x1675)
;   0x08be st3 -> (18,0x168c)
;   0x08c2 st3 -> (18,0x16a1)
;   0x08c6 st3 -> (18,0x16d8)
;   0x08ca st3 -> (18,0x1700)
;   0x08ce st3 -> (18,0x1728)
;   0x08d2 st3 -> (18,0x1750)
;   0x08d6 st3 -> (18,0x1796)
;   0x08da st3 -> (18,0x17cf)
;   0x08de st3 -> (18,0x1808)
;   0x08e2 st3 -> (18,0x1828)
;   0x08e6 st3 -> (18,0x184b)
;   0x08ea st3 -> (18,0x186c)
;   0x0931 st5 -> IMPORT#2:113
;   0x0942 st5 -> IMPORT#2:113
;   0x0960 st5 -> IMPORT#2:113
;   0x0979 st5 -> IMPORT#2:113
;   0x09e5 st5 -> IMPORT#2:113
;   0x09f6 st5 -> IMPORT#2:113
;   0x0a09 st5 -> IMPORT#2:113
;   0x0a1a st5 -> IMPORT#2:113
;   0x0a38 st5 -> IMPORT#2:113
;   0x0a51 st5 -> IMPORT#2:113
;   0x0ac4 st5 -> IMPORT#2:113
;   0x0ad5 st5 -> IMPORT#2:113
;   0x0ae8 st5 -> IMPORT#2:113
;   0x0af9 st5 -> IMPORT#2:113
;   0x0b0f st5 -> IMPORT#2:113
;   0x0b35 st5 -> IMPORT#2:113
;   0x0b4e st5 -> IMPORT#2:113
;   0x0b67 st5 -> IMPORT#2:113
;   0x0bf2 st5 -> IMPORT#2:113
;   0x0c2a st5 -> IMPORT#2:113
;   0x0c5c st5 -> IMPORT#2:113
;   0x0c76 st5 -> IMPORT#2:113
;   0x0caf st5 -> IMPORT#2:113
;   0x0cd2 st5 -> IMPORT#2:113
;   0x0e21 st5 -> IMPORT#2:113
;   0x0e40 st5 -> IMPORT#2:113
;   0x0e64 st5 -> IMPORT#2:113
;   0x0ea1 st5 -> IMPORT#2:113
;   0x0ec3 st5 -> IMPORT#2:113
;   0x0ee7 st5 -> IMPORT#2:113

SEG21C  ENDS
        END
