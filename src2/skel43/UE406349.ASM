; UE406349.ASM - UNLOCK.EXE ord-31 cell [0x5e40,0x6349) (1289 B of 27282; seg 31 gid 0x10f0, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 04a75c29e004c748836e357795bcaed5 fixups 21 span 1289 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x245, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x80 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x88 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); WORD SEGDEF at the 0x5e40 start; mints 14 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op18_0aa8$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_202b$qnv:FAR
        EXTRN   @Op22_060b$qnv:FAR
        EXTRN   @Op30_0865$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR

        PUBLIC  @Op31_5e40$qnv
        PUBLIC  @Op31_5e7a$qnv
        PUBLIC  @Op31_5f66$qnv
        PUBLIC  @Op31_6021$qnv
        PUBLIC  @Op31_6092$qnv
        PUBLIC  @Op31_60ae$qnv
        PUBLIC  @Op31_60cd$qnv
        PUBLIC  @Op31_615f$qnv
        PUBLIC  @Op31_61d5$qnv
        PUBLIC  @Op31_6216$qnv
        PUBLIC  @Op31_625c$qnv
        PUBLIC  @Op31_6277$qnv
        PUBLIC  @Op31_6294$qnv
        PUBLIC  @Op31_62b6$qnv

SEG31C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN5e40:
@Op31_5e40$qnv:                          ; = FN5E40 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x5e40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5e4c 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ch, 01eh, 08ch, 07fh, 0c7h, 006h, 08ah, 07fh, 090h, 07fh, 0c4h, 01eh, 08ah, 07fh, 066h ; 0x5e51
        DB 0a1h, 08ah, 07fh, 066h, 026h, 089h, 007h, 0c4h, 01eh, 08ah, 07fh, 066h, 026h, 089h, 047h, 004h ; 0x5e60
        DB 0c7h, 006h, 08eh, 07fh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x5e70
FN5e7a:
@Op31_5e7a$qnv:                          ; = FN5E7A (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x5e7a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h    ; 0x5e80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5e87 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0c7h, 046h, 0fah                      ; 0x5e8c
        DB 000h, 000h, 000h, 000h, 066h, 06ah, 01dh    ; 0x5e90
        CALL    FAR PTR @Op22_060b$qnv                 ; 0x5e97 9a +st3 -> (22,0x060b) EMITTED
        DB 083h, 0c4h, 004h, 089h                      ; 0x5e9c
        DB 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 00fh, 084h, 0abh, 000h, 0c4h, 05eh ; 0x5ea0
        DB 0fah, 066h, 0a1h, 08ah, 07fh, 066h, 026h, 089h, 047h, 004h, 0c4h, 01eh, 08ah, 07fh, 066h, 026h ; 0x5eb0
        DB 08bh, 007h, 0c4h, 05eh, 0fah, 066h, 026h, 089h, 007h, 0c4h, 01eh, 08ah, 07fh, 026h, 0c4h, 01fh ; 0x5ec0
        DB 08bh, 046h, 0fch, 08bh, 056h, 0fah, 026h, 089h, 047h, 006h, 026h, 089h, 057h, 004h, 0c4h, 01eh ; 0x5ed0
        DB 08ah, 07fh, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 007h, 0c4h, 05eh, 0fah, 066h, 026h, 0c7h ; 0x5ee0
        DB 047h, 019h, 000h, 000h, 000h, 000h, 0ffh, 006h, 08eh, 07fh, 0c4h, 05eh, 0fah, 0a1h, 08eh, 07fh ; 0x5ef0
        DB 026h, 089h, 047h, 008h, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 00ah, 000h, 000h, 0ffh, 076h, 006h ; 0x5f00
        DB 00eh, 0e8h, 080h, 0cah, 083h, 0c4h, 002h, 0c4h, 05eh, 0fah, 026h, 089h, 057h, 00eh, 026h, 089h ; 0x5f10
        DB 047h, 00ch, 0c4h, 05eh, 0fah, 066h, 08bh, 046h, 008h, 066h, 026h, 089h, 047h, 014h, 0c4h, 05eh ; 0x5f20
        DB 0fah, 0a0h, 04ah, 024h, 026h, 088h, 047h, 018h, 0c4h, 05eh, 0fah, 066h, 026h, 0c7h, 047h, 010h ; 0x5f30
        DB 000h, 000h, 000h, 000h                      ; 0x5f40
        CALL    FAR PTR @Op18_0aa8$qnv                 ; 0x5f44 9a +st3 -> (18,0x0aa8) EMITTED
        DB 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h    ; 0x5f49
        DB 0fah, 090h, 00eh, 0e8h, 0deh, 007h, 083h, 0c4h, 006h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh ; 0x5f50
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x5f60
FN5f66:
@Op31_5f66$qnv:                          ; = FN5F66 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x5f66
        DB 0b8h, 010h, 000h                            ; 0x5f70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5f73 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 00fh, 084h, 099h ; 0x5f78
        DB 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 059h, 004h, 083h, 0c4h ; 0x5f80
        DB 006h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 066h ; 0x5f90
        DB 026h, 08bh, 047h, 004h, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 0fah, 066h, 08bh, 046h, 0f6h, 066h ; 0x5fa0
        DB 026h, 089h, 047h, 004h, 0c4h, 05eh, 0f6h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 007h, 016h ; 0x5fb0
        DB 08dh, 046h, 0eeh, 050h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 014h, 0c4h, 05eh, 006h, 026h ; 0x5fc0
        DB 0ffh, 077h, 00eh, 026h, 0ffh, 077h, 00ch, 00eh, 0e8h, 087h, 0ddh, 083h, 0c4h, 00ch, 06ah, 000h ; 0x5fd0
        DB 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 090h, 00eh, 0e8h, 000h, 007h ; 0x5fe0
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 00ah, 000h, 074h, 00fh, 0c4h, 05eh, 006h ; 0x5ff0
        DB 026h, 0ffh, 077h, 00ah                      ; 0x6000
        CALL    FAR PTR @Op30_0865$qnv                 ; 0x6004 9a +st3 -> (30,0x0865) EMITTED
        DB 083h, 0c4h, 002h, 0ffh, 076h, 008h, 0ffh    ; 0x6009
        DB 076h, 006h                                  ; 0x6010
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x6012 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x6017
        DB 0cbh                                        ; 0x6020
FN6021:
@Op31_6021$qnv:                          ; = FN6021 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x6021
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x602e 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 083h, 0feh, 001h, 07dh, 011h, 056h, 01eh, 068h, 0a4h ; 0x6033
        DB 02ah, 01eh, 068h, 096h, 02ah                ; 0x6040
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x6045 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 01eh, 08ah          ; 0x604a
        DB 07fh, 066h, 026h, 08bh, 047h, 004h, 0ebh, 01fh, 0c4h, 05eh, 0fah, 026h, 039h, 077h, 008h, 075h ; 0x6050
        DB 00eh, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h ; 0x6060
        DB 05eh, 0fah, 066h, 026h, 08bh, 047h, 004h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h ; 0x6070
        DB 03bh, 006h, 08ah, 07fh, 075h, 0d2h, 033h, 0d2h, 033h, 0c0h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x6080
        DB 04dh, 0cbh                                  ; 0x6090
FN6092:
@Op31_6092$qnv:                          ; = FN6092 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x6092
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x609e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x60a3
FN60ae:
@Op31_60ae$qnv:                          ; = FN60AE (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x60ae
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x60b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x60ba 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h                                        ; 0x60bf
        DB 05eh, 006h, 026h, 0c4h, 05fh, 00ch, 026h, 08bh, 007h, 01fh, 05dh, 04dh, 0cbh ; 0x60c0
FN60cd:
@Op31_60cd$qnv:                          ; = FN60CD (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x60cd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x60d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x60da 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh                                        ; 0x60df
        DB 04eh, 00ah, 0c4h, 01eh, 08ah, 07fh, 066h, 026h, 08bh, 007h, 0ebh, 059h, 0c4h, 05eh, 0fah, 026h ; 0x60e0
        DB 080h, 07fh, 018h, 000h, 074h, 048h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 00ch, 026h, 039h, 00fh ; 0x60f0
        DB 075h, 03ch, 0c4h, 05eh, 0fah, 08bh, 046h, 008h, 026h, 02bh, 047h, 016h, 089h, 046h, 0f8h, 0c4h ; 0x6100
        DB 05eh, 0fah, 08bh, 046h, 006h, 026h, 02bh, 047h, 014h, 089h, 046h, 0f6h, 08bh, 046h, 0f8h, 0f7h ; 0x6110
        DB 06eh, 0f8h, 050h, 08bh, 046h, 0f6h, 0f7h, 06eh, 0f6h, 05ah, 003h, 0d0h, 083h, 0fah, 040h, 07dh ; 0x6120
        DB 00dh, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh ; 0x6130
        DB 0fah, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 03bh, 006h ; 0x6140
        DB 08ah, 07fh, 075h, 098h, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x6150
FN615f:
@Op31_615f$qnv:                          ; = FN615F (the SEG31C wiring public, relay mint law)
        DB 08ch                                        ; 0x615f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x6160
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x616c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 01eh, 08ah, 07fh, 066h, 026h, 08bh, 007h, 0ebh, 040h, 0c4h, 05eh, 0fah, 08bh, 046h ; 0x6171
        DB 006h, 026h, 02bh, 047h, 014h, 050h, 0c4h, 05eh, 0fah, 08bh, 046h, 008h, 026h, 02bh, 047h, 016h ; 0x6180
        DB 050h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00eh, 026h, 0ffh, 077h, 00ch, 00eh, 0e8h, 06eh, 0dah ; 0x6190
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 00dh, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh ; 0x61a0
        DB 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 066h ; 0x61b0
        DB 08bh, 046h, 0fah, 066h, 03bh, 006h, 08ah, 07fh, 075h, 0b1h, 033h, 0d2h, 033h, 0c0h, 08dh, 066h ; 0x61c0
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x61d0
FN61d5:
@Op31_61d5$qnv:                          ; = FN61D5 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x61d5
        DB 0c0h                                        ; 0x61e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x61e1 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x61e6
        DB 0e8h, 0f4h, 001h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h ; 0x61f0
        DB 047h, 014h, 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 025h, 005h, 083h ; 0x6200
        DB 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh          ; 0x6210
FN6216:
@Op31_6216$qnv:                          ; = FN6216 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x6216
        DB 033h, 0c0h                                  ; 0x6220
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x6222 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 02ah, 06ah, 000h ; 0x6227
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0ach, 001h, 083h, 0c4h, 006h, 0c4h, 05eh ; 0x6230
        DB 006h, 08ah, 046h, 00ah, 026h, 088h, 047h, 018h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x6240
        DB 090h, 00eh, 0e8h, 0dfh, 004h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x6250
FN625c:
@Op31_625c$qnv:                          ; = FN625C (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x625c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x6260
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x6268 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h, 006h                            ; 0x626d
        DB 0a3h, 04ah, 024h, 01fh, 05dh, 04dh, 0cbh    ; 0x6270
FN6277:
@Op31_6277$qnv:                          ; = FN6277 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x6277
        DB 0d8h, 033h, 0c0h                            ; 0x6280
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x6283 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08ah, 047h, 018h, 098h ; 0x6288
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x6290
FN6294:
@Op31_6294$qnv:                          ; = FN6294 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x6294
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x62a0 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 014h, 066h, 00fh, 0a4h ; 0x62a5
        DB 0c2h, 010h, 01fh, 05dh, 04dh, 0cbh          ; 0x62b0
FN62b6:
@Op31_62b6$qnv:                          ; = FN62B6 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x62b6
        DB 0b8h, 008h, 000h                            ; 0x62c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x62c3 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 08ah, 07fh, 000h, 074h, 072h ; 0x62c8
        DB 0c4h, 01eh, 08ah, 07fh, 066h, 026h, 08bh, 047h, 004h, 066h, 089h, 046h, 0fah, 0ebh, 03dh, 0c4h ; 0x62d0
        DB 05eh, 0fah, 066h, 026h, 08bh, 047h, 004h, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 0fah, 066h, 026h ; 0x62e0
        DB 083h, 07fh, 010h, 000h, 074h, 010h, 0c4h, 05eh, 0fah, 066h, 026h, 0ffh, 077h, 010h ; 0x62f0
        CALL    FAR PTR @Op20_202b$qnv                 ; 0x62fe 9a +st3 -> (20,0x202b) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x6303
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x630c 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 0fah ; 0x6311
        DB 066h, 03bh, 006h, 08ah, 07fh, 075h, 0b8h, 0c7h, 006h, 08eh, 07fh, 000h, 000h, 0c4h, 01eh, 08ah ; 0x6320
        DB 07fh, 066h, 0a1h, 08ah, 07fh, 066h, 026h, 089h, 007h, 0c4h, 01eh, 08ah, 07fh, 066h, 026h, 089h ; 0x6330
        DB 047h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x6340

SEG31C  ENDS
        END
