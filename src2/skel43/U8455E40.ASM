; U8455E40.ASM - UNLOCK.EXE ord-31 cell [0x5845,0x5e40) (1531 B of 27282; seg 31 gid 0x10f0, relay band; the U-side chain, correspondence by chain index).
; ; RELAY-SIZE TWIN (re-measured this round, the exe_twin.py law + the
;         relay_scope.py exact alignment): len HH16 27,522 / UNLOCK 27,282
;         (delta +240); fn counts 211/211 EQUAL, span tables PER BINARY
;         (correspondence by chain index); fixup tables 611/595 records;
;         the size difference is a per-ord shift staircase of 17 localized
;         step events +1@0x00ad +11@0x02a5 +27@0x032e +29@0x048a
;         +20@0x26eb +1@0x26fe +11@0x28ac +2@0x291f +21@0x2994 +11@0x2e0e
;         +13@0x2e6e +1@0x3732 +12@0x377d +27@0x37c9 +13@0x382f +11@0x3870
;         +29@0x3a63; masked non-fixup twin delta 22140 B in [[20, 23],
;         [34, 71], [127, 128], [156, 211], [227, 285], [298, 361], [374,
;         427], [440, 519], [528, 569], [593, 629], [648, 716], [776,
;         811], [819, 822], [830, 839], [847, 850], [860, 861], [869,
;         878], [905, 911], [935, 936], [944, 950], [962, 963], [971,
;         981], [989, 994], [1012, 1020], [1061, 1064], [1080, 1084],
;         [1100, 1130], [1138, 1198], [1213, 1639], [1647, 1988], [2009,
;         2516], [2524, 4305], [4313, 5515], [5523, 7002], [7010, 7974],
;         [7984, 8032], [8040, 8086], [8094, 9186], [9194, 9394], [9411,
;         9413], [9422, 10433], [10441, 11118], [11127, 11495], [11504,
;         11555], [11563, 12170], [12178, 12187], [12197, 12334], [12344,
;         12656], [12666, 12803], [12813, 13475], [13485, 13612], [13621,
;         13622], [13632, 13671], [13679, 13869], [13878, 14017], [14025,
;         14250], [14258, 17700], [17708, 17823], [17831, 18245], [18253,
;         19754], [19762, 20190], [20198, 21414], [21424, 21540], [21548,
;         21654], [21666, 24435], [24443, 25484], [25492, 26345], [26362,
;         27278]] clusters.
; ord-31 SPEC NOTE (readout 001-exe-w10bc sec 2): the 17-step staircase (head +68 at 0x048a, mid +55, +24, tail +93, cum +240) - run1's +29 is a compiler-fragment (optimizer-isolate) difference, not padding (the REBUILD.md:182 precedent); IMP 93 H / 80 U rows ride the landed @OpIMP umbrellas. Only 5 fn starts are shared (206+206 per-side) - the heaviest mint load of the relay band.
; H bodies from HH16 bytes, U bodies from UNLOCK bytes (per-side cells, DB-verbatim from each binary's own iso window; EMITTED cross-segment rows carry that side's targets - the EXT43 union covers H u U).
; Segment census: fns 211/211 EQUAL count, span tables per binary (H fn 25,145 B + runs 2,377; U fn 25,093 B + runs 2,189; checksum-true both); fixups 611 H / 595 U; by-stype H st2 4 / st3 506 / st5 101; U st2 4 / st3 503 / st5 88. THE RELAY LAW (readout 003-relay-scope): same function set re-laid-out per binary; per-side cells + the per-binary length-equality gate.
; zone md5 6fa10d5ae882629f847efe0025b9d235 fixups 26 span 1531 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x245, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x80 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x88 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); BYTE SEGDEF at the 0x5845 start; mints 12 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op13_486b$qnv:FAR
        EXTRN   @Op13_51cb$qnv:FAR
        EXTRN   @Op19_0000$qnv:FAR
        EXTRN   @Op19_003a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op21_18a2$qnv:FAR
        EXTRN   @Op25_1450$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op4_11f7$qnv:FAR
        EXTRN   @Op4_15a1$qnv:FAR
        EXTRN   @Op4_15f9$qnv:FAR

        PUBLIC  @Op31_5845$qnv
        PUBLIC  @Op31_58ed$qnv
        PUBLIC  @Op31_593c$qnv
        PUBLIC  @Op31_5980$qnv
        PUBLIC  @Op31_5a12$qnv
        PUBLIC  @Op31_5b92$qnv
        PUBLIC  @Op31_5c3d$qnv
        PUBLIC  @Op31_5c5c$qnv
        PUBLIC  @Op31_5c81$qnv
        PUBLIC  @Op31_5cbe$qnv
        PUBLIC  @Op31_5d91$qnv
        PUBLIC  @Op31_5dbf$qnv

SEG31C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN5845:
@Op31_5845$qnv:                          ; = FN5845 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x5845
        DB 01ch, 000h                                  ; 0x5850
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5852 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 046h, 0f3h, 000h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x5857
        DB 035h, 0d2h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h ; 0x5860
        DB 074h, 071h, 016h, 08dh, 046h, 0e2h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch ; 0x5870
        DB 0ffh, 076h, 0fah, 00eh, 0e8h, 018h, 0eah, 083h, 0c4h, 00ch, 0ffh, 036h, 000h, 05ah, 0ffh, 036h ; 0x5880
        DB 0feh, 059h, 016h, 08dh, 046h, 0f4h, 050h    ; 0x5890
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x5897 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 016h                      ; 0x589c
        DB 08dh, 046h, 0e2h, 050h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x58a0
        CALL    FAR PTR @Op13_486b$qnv                 ; 0x58af 9a +st3 -> (13,0x486b) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x58b4
        DB 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x58c0
        CALL    FAR PTR @Op13_51cb$qnv                 ; 0x58cb 9a +st3 -> (13,0x51cb) EMITTED
        DB 083h, 0c4h, 00ah, 088h, 046h, 0f3h, 016h, 08dh, 046h, 0f4h, 050h ; 0x58d0
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x58db 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h, 08ah, 046h, 0f3h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x58e0
FN58ed:
@Op31_58ed$qnv:                          ; = FN58ED (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x58ed
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x58f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x58fa 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh                                        ; 0x58ff
        DB 076h, 006h, 00eh, 0e8h, 08eh, 0d0h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x5900
        DB 083h, 07eh, 0fah, 000h, 074h, 00eh, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 014h, 066h, 089h ; 0x5910
        DB 046h, 0f6h, 0ebh, 008h, 033h, 0c0h, 089h, 046h, 0f6h, 089h, 046h, 0f8h, 066h, 08bh, 046h, 0f6h ; 0x5920
        DB 066h, 00fh, 0a4h, 0c2h, 010h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5930
FN593c:
@Op31_593c$qnv:                          ; = FN593C (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x593c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x5940
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5949 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h                                  ; 0x594e
        DB 006h, 00eh, 0e8h, 085h, 0d0h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h ; 0x5950
        DB 07eh, 0fah, 000h, 074h, 014h, 0c4h, 05eh, 0fah, 08bh, 046h, 008h, 026h, 089h, 047h, 016h, 0c4h ; 0x5960
        DB 05eh, 0fah, 08bh, 046h, 00ah, 026h, 089h, 047h, 014h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5970
FN5980:
@Op31_5980$qnv:                          ; = FN5980 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00eh, 000h ; 0x5980
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x598d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 016h, 08dh, 046h, 0fch, 050h, 056h, 016h, 08dh, 046h, 0f4h ; 0x5992
        DB 050h, 090h, 00eh, 0e8h, 018h, 003h, 083h, 0c4h, 00ah, 083h, 07eh, 0fch, 002h, 075h, 02dh, 056h ; 0x59a0; e8 -> 0x5cbe intra-cell
        DB 00eh, 0e8h, 094h, 0d0h, 083h, 0c4h, 002h, 089h, 056h, 0f2h, 089h, 046h, 0f0h, 066h, 083h, 07eh ; 0x59b0
        DB 0f0h, 000h, 074h, 00ah, 0c4h, 05eh, 0f0h, 026h, 080h, 04fh, 053h, 002h, 0ebh, 00ch, 06ah, 000h ; 0x59c0
        DB 06ah, 000h, 056h, 00eh, 0e8h, 065h, 0ffh, 083h, 0c4h, 006h, 0ebh, 02eh, 066h, 08bh, 046h, 0f4h ; 0x59d0; e8 -> 0x593c intra-cell
        DB 066h, 0f7h, 0d8h, 066h, 0bbh, 002h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 050h, 066h ; 0x59e0
        DB 08bh, 046h, 0f8h, 066h, 0f7h, 0d8h, 066h, 0bbh, 002h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h ; 0x59f0
        DB 0fbh, 050h, 056h, 00eh, 0e8h, 035h, 0ffh, 083h, 0c4h, 006h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x5a00; e8 -> 0x593c intra-cell
        DB 04dh, 0cbh                                  ; 0x5a10
FN5a12:
@Op31_5a12$qnv:                          ; = FN5A12 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 018h, 001h ; 0x5a12
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5a1f 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c6h, 046h, 0ech, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x5a24
        DB 066h, 068h, 048h, 06fh, 074h, 023h          ; 0x5a30
        CALL    FAR PTR @Op4_15f9$qnv                  ; 0x5a36 9a +st3 -> (4,0x15f9) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0f8h                ; 0x5a3b
        DB 0beh, 001h, 000h, 0e9h, 03ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 056h, 066h, 068h, 048h ; 0x5a40
        DB 06fh, 074h, 023h                            ; 0x5a50
        CALL    FAR PTR @Op4_15a1$qnv                  ; 0x5a53 9a +st3 -> (4,0x15a1) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 056h, 0f4h, 089h, 046h ; 0x5a58
        DB 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 00fh, 084h, 015h, 001h, 066h, 083h, 07eh, 00ah, 000h, 075h ; 0x5a60
        DB 007h, 066h, 083h, 07eh, 006h, 000h, 075h, 006h, 0c6h, 046h, 0edh, 001h, 0ebh, 040h, 016h, 08dh ; 0x5a70
        DB 086h, 0e6h, 0feh, 050h, 016h, 08dh, 046h, 0e6h, 050h, 016h, 08dh, 046h, 0eah, 050h, 0ffh, 076h ; 0x5a80
        DB 0f4h, 0ffh, 076h, 0f2h                      ; 0x5a90
        CALL    FAR PTR @Op21_18a2$qnv                 ; 0x5a94 9a +st3 -> (21,0x18a2) EMITTED
        DB 083h, 0c4h, 010h, 0c4h, 05eh, 006h, 026h    ; 0x5a99
        DB 08bh, 047h, 010h, 03bh, 046h, 0eah, 07fh, 011h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 012h, 03bh ; 0x5aa0
        DB 046h, 0eah, 07ch, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0edh, 080h, 07eh ; 0x5ab0
        DB 0edh, 000h, 00fh, 084h, 0b9h, 000h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x5ac0
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x5acc 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x5ad1
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x5ada 9a +st3 -> (37,0x0e33) EMITTED
        DB 083h                                        ; 0x5adf
        DB 0c4h, 004h, 0c4h, 05eh, 0f2h, 026h, 08bh, 057h, 002h, 026h, 003h, 007h, 089h, 056h, 0f8h, 089h ; 0x5ae0
        DB 046h, 0f6h, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 0ebh, 062h, 0c4h ; 0x5af0
        DB 05eh, 0fah, 026h, 083h, 03fh, 000h, 074h, 055h, 066h, 083h, 07eh, 00ah, 000h, 074h, 024h, 0c4h ; 0x5b00
        DB 05eh, 0fah, 026h, 08bh, 007h, 0c4h, 05eh, 00ah, 026h, 03bh, 007h, 075h, 016h, 0c4h, 05eh, 0fah ; 0x5b10
        DB 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00ah, 066h, 026h, 089h, 047h, 014h, 0c6h, 046h, 0ech ; 0x5b20
        DB 001h, 0ebh, 036h, 0c4h, 05eh, 0fah, 026h, 0ffh, 037h, 00eh, 0e8h, 07ah, 0ceh, 083h, 0c4h, 002h ; 0x5b30
        DB 089h, 056h, 0f0h, 089h, 046h, 0eeh, 066h, 083h, 07eh, 0eeh, 000h, 074h, 010h, 0c4h, 05eh, 0fah ; 0x5b40
        DB 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 0eeh, 066h, 026h, 089h, 047h, 014h, 083h, 046h, 0fah ; 0x5b50
        DB 008h, 08bh, 046h, 0fah, 03bh, 046h, 0f6h, 072h, 096h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x5b60
        CALL    FAR PTR @Op25_1450$qnv                 ; 0x5b6f 9a +st3 -> (25,0x1450) EMITTED
        DB 083h, 0c4h, 004h, 080h, 07eh, 0ech, 000h, 074h, 002h, 0ebh, 007h, 046h ; 0x5b74
        DB 03bh, 0f7h, 00fh, 08eh, 0c0h, 0feh, 08ah, 046h, 0ech, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x5b80
        DB 04dh, 0cbh                                  ; 0x5b90
FN5b92:
@Op31_5b92$qnv:                          ; = FN5B92 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x5b92
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5b9f 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0c6h, 046h, 0f9h, 000h ; 0x5ba4
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 01bh, 066h, 06ah, 000h, 06ah, 000h, 0c4h, 05eh, 006h, 026h ; 0x5bb0
        DB 0ffh, 037h, 066h, 068h, 048h, 06fh, 074h, 023h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 06ah, 005h ; 0x5bc0
        DB 0ebh, 015h, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 066h, 068h, 048h, 06fh, 074h, 023h, 0ffh ; 0x5bd0
        DB 076h, 0fch, 0ffh, 076h, 0fah, 06ah, 001h    ; 0x5be0
        CALL    FAR PTR @Op4_11f7$qnv                  ; 0x5be7 9a +st3 -> (4,0x11f7) EMITTED
        DB 083h, 0c4h, 012h, 089h                      ; 0x5bec
        DB 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x5bf0
        DB 0fah, 00eh, 0e8h, 00dh, 0feh, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 004h, 0c6h, 046h, 0f9h, 001h ; 0x5c00; e8 -> 0x5a12 intra-cell
        DB 066h, 083h, 07eh, 0fah, 000h, 075h, 099h, 066h, 083h, 07eh, 006h, 000h, 074h, 018h, 080h, 07eh ; 0x5c10
        DB 0f9h, 000h, 075h, 012h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 016h, 000h, 000h, 0c4h, 05eh, 006h ; 0x5c20
        DB 026h, 0c7h, 047h, 014h, 000h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5c30
FN5c3d:
@Op31_5c3d$qnv:                          ; = FN5C3D (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x5c3d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x5c40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5c49 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah                                  ; 0x5c4e
        DB 000h, 00eh, 0e8h, 03dh, 0ffh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x5c50; e8 -> 0x5b92 intra-cell
FN5c5c:
@Op31_5c5c$qnv:                          ; = FN5C5C (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x5c5c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x5c60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5c68 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h                            ; 0x5c6d
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 098h, 0fdh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh ; 0x5c70; e8 -> 0x5a12 intra-cell
        DB 0cbh                                        ; 0x5c80
FN5c81:
@Op31_5c81$qnv:                          ; = FN5C81 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x5c81
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5c8e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 01dh, 0cdh, 083h, 0c4h, 002h, 089h, 056h, 0fch ; 0x5c93
        DB 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x5ca0
        DB 00eh, 0e8h, 0deh, 0feh, 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5cb0; e8 -> 0x5b92 intra-cell
FN5cbe:
@Op31_5cbe$qnv:                          ; = FN5CBE (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x5cbe
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x5cc0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5ccb 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 056h, 00eh, 0e8h, 001h, 0cdh, 083h, 0c4h, 002h, 089h, 056h, 0f4h, 089h ; 0x5cd0
        DB 046h, 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 074h, 059h, 0c4h, 05eh, 0f2h, 066h, 026h, 083h, 07fh ; 0x5ce0
        DB 00ch, 000h, 075h, 026h, 0c4h, 05eh, 0f2h, 066h, 026h, 083h, 07fh, 010h, 000h, 075h, 01bh, 066h ; 0x5cf0
        DB 083h, 07eh, 00ch, 000h, 074h, 00ah, 0c4h, 05eh, 00ch, 026h, 0c7h, 007h, 002h, 000h, 0ebh, 008h ; 0x5d00
        DB 056h, 00eh, 0e8h, 07fh, 0cch, 083h, 0c4h, 002h, 0ebh, 00fh, 066h, 083h, 07eh, 00ch, 000h, 074h ; 0x5d10
        DB 008h, 0c4h, 05eh, 00ch, 026h, 0c7h, 007h, 000h, 000h, 08dh, 046h, 0f6h, 016h, 050h, 08bh, 046h ; 0x5d20
        DB 0f2h, 005h, 00ch, 000h, 0ffh, 076h, 0f4h, 050h, 0b9h, 008h, 000h ; 0x5d30
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x5d3b 9a +st3 -> (1,0x480f) EMITTED
        DB 0ebh, 01ah, 066h, 033h, 0c0h, 066h, 089h, 046h, 0f6h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh ; 0x5d40
        DB 00ch, 000h, 074h, 008h, 0c4h, 05eh, 00ch, 026h, 0c7h, 007h, 001h, 000h, 0c4h, 05eh, 006h, 08bh ; 0x5d50
        DB 046h, 0f6h, 026h, 089h, 007h, 0c4h, 05eh, 006h, 08bh, 046h, 0f8h, 026h, 089h, 047h, 002h, 0c4h ; 0x5d60
        DB 05eh, 006h, 08bh, 046h, 0fah, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 08bh, 046h, 0fch, 026h ; 0x5d70
        DB 089h, 047h, 006h, 08bh, 056h, 008h, 08bh, 046h, 006h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x5d80
        DB 0cbh                                        ; 0x5d90
FN5d91:
@Op31_5d91$qnv:                          ; = FN5D91 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x5d91
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5d9d 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x5da2; e8 -> 0x5cbe intra-cell
        DB 00ch, 0ffh, 083h, 0c4h, 00ah, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x5db0
FN5dbf:
@Op31_5dbf$qnv:                          ; = FN5DBF (the SEG31C wiring public, relay mint law)
        DB 08ch                                        ; 0x5dbf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x5dc0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5dcc 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 016h, 08dh, 046h, 0f6h, 050h, 00eh, 0e8h, 0b4h, 0ffh, 083h, 0c4h, 006h ; 0x5dd1; e8 -> 0x5d91 intra-cell
        DB 08bh, 046h, 0fah, 089h, 046h, 0f4h, 08bh, 046h, 0f6h, 089h, 046h, 0f2h, 066h, 00fh, 0bfh, 046h ; 0x5de0
        DB 0f4h, 066h, 03bh, 046h, 0fah, 074h, 017h, 06ah, 000h, 01eh, 068h, 05dh, 02ah, 01eh, 068h, 040h ; 0x5df0
        DB 02ah                                        ; 0x5e00
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x5e01 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 0c7h, 046h, 0f4h, 0ffh, 07fh, 066h, 00fh ; 0x5e06
        DB 0bfh, 046h, 0f2h, 066h, 03bh, 046h, 0f6h, 074h, 017h, 06ah, 000h, 01eh, 068h, 088h, 02ah, 01eh ; 0x5e10
        DB 068h, 06bh, 02ah                            ; 0x5e20
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x5e23 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 0c7h, 046h, 0f2h, 0ffh, 07fh ; 0x5e28
        DB 066h, 08bh, 046h, 0f2h, 066h, 00fh, 0a4h, 0c2h, 010h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5e30

SEG31C  ENDS
        END
