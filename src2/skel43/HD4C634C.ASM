; HD4C634C.ASM - HH16.EXE ord-31 cell [0x5d4c,0x634c) (1536 B of 27522; seg 31 gid 0x10f0, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 3ee3254490cf9f1cc55821c440b46e72 fixups 23 span 1536 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x248, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x93 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x101 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); WORD SEGDEF at the 0x5d4c start; mints 15 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op18_0aa8$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op22_060b$qnv:FAR
        EXTRN   @Op30_0865$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR

        PUBLIC  @Op31_5d4c$qnv
        PUBLIC  @Op31_5d71$qnv
        PUBLIC  @Op31_5dae$qnv
        PUBLIC  @Op31_5e81$qnv
        PUBLIC  @Op31_5eaf$qnv
        PUBLIC  @Op31_5f30$qnv
        PUBLIC  @Op31_5f6a$qnv
        PUBLIC  @Op31_6056$qnv
        PUBLIC  @Op31_6111$qnv
        PUBLIC  @Op31_6182$qnv
        PUBLIC  @Op31_619e$qnv
        PUBLIC  @Op31_61bd$qnv
        PUBLIC  @Op31_624f$qnv
        PUBLIC  @Op31_62c5$qnv
        PUBLIC  @Op31_6306$qnv

SEG31C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN5d4c:
@Op31_5d4c$qnv:                          ; = FN5D4C (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x5d4c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x5d50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5d58 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h                            ; 0x5d5d
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 098h, 0fdh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh ; 0x5d60
        DB 0cbh                                        ; 0x5d70
FN5d71:
@Op31_5d71$qnv:                          ; = FN5D71 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x5d71
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5d7e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0a8h, 0cch, 083h, 0c4h, 002h, 089h, 056h, 0fch ; 0x5d83
        DB 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x5d90
        DB 00eh, 0e8h, 0deh, 0feh, 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5da0
FN5dae:
@Op31_5dae$qnv:                          ; = FN5DAE (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x5dae
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x5db0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5dbb 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 056h, 00eh, 0e8h, 08ch, 0cch, 083h, 0c4h, 002h, 089h, 056h, 0f4h, 089h ; 0x5dc0
        DB 046h, 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 074h, 059h, 0c4h, 05eh, 0f2h, 066h, 026h, 083h, 07fh ; 0x5dd0
        DB 00ch, 000h, 075h, 026h, 0c4h, 05eh, 0f2h, 066h, 026h, 083h, 07fh, 010h, 000h, 075h, 01bh, 066h ; 0x5de0
        DB 083h, 07eh, 00ch, 000h, 074h, 00ah, 0c4h, 05eh, 00ch, 026h, 0c7h, 007h, 002h, 000h, 0ebh, 008h ; 0x5df0
        DB 056h, 00eh, 0e8h, 00ah, 0cch, 083h, 0c4h, 002h, 0ebh, 00fh, 066h, 083h, 07eh, 00ch, 000h, 074h ; 0x5e00
        DB 008h, 0c4h, 05eh, 00ch, 026h, 0c7h, 007h, 000h, 000h, 08dh, 046h, 0f6h, 016h, 050h, 08bh, 046h ; 0x5e10
        DB 0f2h, 005h, 00ch, 000h, 0ffh, 076h, 0f4h, 050h, 0b9h, 008h, 000h ; 0x5e20
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x5e2b 9a +st3 -> (1,0x480f) EMITTED
        DB 0ebh, 01ah, 066h, 033h, 0c0h, 066h, 089h, 046h, 0f6h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh ; 0x5e30
        DB 00ch, 000h, 074h, 008h, 0c4h, 05eh, 00ch, 026h, 0c7h, 007h, 001h, 000h, 0c4h, 05eh, 006h, 08bh ; 0x5e40
        DB 046h, 0f6h, 026h, 089h, 007h, 0c4h, 05eh, 006h, 08bh, 046h, 0f8h, 026h, 089h, 047h, 002h, 0c4h ; 0x5e50
        DB 05eh, 006h, 08bh, 046h, 0fah, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 08bh, 046h, 0fch, 026h ; 0x5e60
        DB 089h, 047h, 006h, 08bh, 056h, 008h, 08bh, 046h, 006h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x5e70
        DB 0cbh                                        ; 0x5e80
FN5e81:
@Op31_5e81$qnv:                          ; = FN5E81 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x5e81
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5e8d 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x5e92; e8 -> 0x5dae intra-cell
        DB 00ch, 0ffh, 083h, 0c4h, 00ah, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x5ea0
FN5eaf:
@Op31_5eaf$qnv:                          ; = FN5EAF (the SEG31C wiring public, relay mint law)
        DB 08ch                                        ; 0x5eaf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x5eb0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5ebc 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 016h, 08dh, 046h, 0f6h, 050h, 00eh, 0e8h, 0b4h, 0ffh, 083h, 0c4h, 006h ; 0x5ec1; e8 -> 0x5e81 intra-cell
        DB 08bh, 046h, 0fah, 089h, 046h, 0f4h, 08bh, 046h, 0f6h, 089h, 046h, 0f2h, 066h, 00fh, 0bfh, 046h ; 0x5ed0
        DB 0f4h, 066h, 03bh, 046h, 0fah, 074h, 017h, 06ah, 000h, 01eh, 068h, 071h, 031h, 01eh, 068h, 054h ; 0x5ee0
        DB 031h                                        ; 0x5ef0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x5ef1 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 0c7h, 046h, 0f4h, 0ffh, 07fh, 066h, 00fh ; 0x5ef6
        DB 0bfh, 046h, 0f2h, 066h, 03bh, 046h, 0f6h, 074h, 017h, 06ah, 000h, 01eh, 068h, 09ch, 031h, 01eh ; 0x5f00
        DB 068h, 07fh, 031h                            ; 0x5f10
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x5f13 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 0c7h, 046h, 0f2h, 0ffh, 07fh ; 0x5f18
        DB 066h, 08bh, 046h, 0f2h, 066h, 00fh, 0a4h, 0c2h, 010h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5f20
FN5f30:
@Op31_5f30$qnv:                          ; = FN5F30 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x5f30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5f3c 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ch, 01eh, 0a4h, 088h, 0c7h, 006h, 0a2h, 088h, 0a8h, 088h, 0c4h, 01eh, 0a2h, 088h, 066h ; 0x5f41
        DB 0a1h, 0a2h, 088h, 066h, 026h, 089h, 007h, 0c4h, 01eh, 0a2h, 088h, 066h, 026h, 089h, 047h, 004h ; 0x5f50
        DB 0c7h, 006h, 0a6h, 088h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x5f60
FN5f6a:
@Op31_5f6a$qnv:                          ; = FN5F6A (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x5f6a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h    ; 0x5f70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5f77 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0c7h, 046h, 0fah                      ; 0x5f7c
        DB 000h, 000h, 000h, 000h, 066h, 06ah, 01dh    ; 0x5f80
        CALL    FAR PTR @Op22_060b$qnv                 ; 0x5f87 9a +st3 -> (22,0x060b) EMITTED
        DB 083h, 0c4h, 004h, 089h                      ; 0x5f8c
        DB 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 00fh, 084h, 0abh, 000h, 0c4h, 05eh ; 0x5f90
        DB 0fah, 066h, 0a1h, 0a2h, 088h, 066h, 026h, 089h, 047h, 004h, 0c4h, 01eh, 0a2h, 088h, 066h, 026h ; 0x5fa0
        DB 08bh, 007h, 0c4h, 05eh, 0fah, 066h, 026h, 089h, 007h, 0c4h, 01eh, 0a2h, 088h, 026h, 0c4h, 01fh ; 0x5fb0
        DB 08bh, 046h, 0fch, 08bh, 056h, 0fah, 026h, 089h, 047h, 006h, 026h, 089h, 057h, 004h, 0c4h, 01eh ; 0x5fc0
        DB 0a2h, 088h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 007h, 0c4h, 05eh, 0fah, 066h, 026h, 0c7h ; 0x5fd0
        DB 047h, 019h, 000h, 000h, 000h, 000h, 0ffh, 006h, 0a6h, 088h, 0c4h, 05eh, 0fah, 0a1h, 0a6h, 088h ; 0x5fe0
        DB 026h, 089h, 047h, 008h, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 00ah, 000h, 000h, 0ffh, 076h, 006h ; 0x5ff0
        DB 00eh, 0e8h, 00bh, 0cah, 083h, 0c4h, 002h, 0c4h, 05eh, 0fah, 026h, 089h, 057h, 00eh, 026h, 089h ; 0x6000
        DB 047h, 00ch, 0c4h, 05eh, 0fah, 066h, 08bh, 046h, 008h, 066h, 026h, 089h, 047h, 014h, 0c4h, 05eh ; 0x6010
        DB 0fah, 0a0h, 05eh, 02bh, 026h, 088h, 047h, 018h, 0c4h, 05eh, 0fah, 066h, 026h, 0c7h, 047h, 010h ; 0x6020
        DB 000h, 000h, 000h, 000h                      ; 0x6030
        CALL    FAR PTR @Op18_0aa8$qnv                 ; 0x6034 9a +st3 -> (18,0x0aa8) EMITTED
        DB 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h    ; 0x6039
        DB 0fah, 090h, 00eh, 0e8h, 0deh, 007h, 083h, 0c4h, 006h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh ; 0x6040
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x6050
FN6056:
@Op31_6056$qnv:                          ; = FN6056 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x6056
        DB 0b8h, 010h, 000h                            ; 0x6060
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x6063 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 00fh, 084h, 099h ; 0x6068
        DB 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 059h, 004h, 083h, 0c4h ; 0x6070
        DB 006h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 066h ; 0x6080
        DB 026h, 08bh, 047h, 004h, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 0fah, 066h, 08bh, 046h, 0f6h, 066h ; 0x6090
        DB 026h, 089h, 047h, 004h, 0c4h, 05eh, 0f6h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 007h, 016h ; 0x60a0
        DB 08dh, 046h, 0eeh, 050h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 014h, 0c4h, 05eh, 006h, 026h ; 0x60b0
        DB 0ffh, 077h, 00eh, 026h, 0ffh, 077h, 00ch, 00eh, 0e8h, 087h, 0ddh, 083h, 0c4h, 00ch, 06ah, 000h ; 0x60c0
        DB 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 090h, 00eh, 0e8h, 000h, 007h ; 0x60d0
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 00ah, 000h, 074h, 00fh, 0c4h, 05eh, 006h ; 0x60e0
        DB 026h, 0ffh, 077h, 00ah                      ; 0x60f0
        CALL    FAR PTR @Op30_0865$qnv                 ; 0x60f4 9a +st3 -> (30,0x0865) EMITTED
        DB 083h, 0c4h, 002h, 0ffh, 076h, 008h, 0ffh    ; 0x60f9
        DB 076h, 006h                                  ; 0x6100
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x6102 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x6107
        DB 0cbh                                        ; 0x6110
FN6111:
@Op31_6111$qnv:                          ; = FN6111 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x6111
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x611e 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 083h, 0feh, 001h, 07dh, 011h, 056h, 01eh, 068h, 0b8h ; 0x6123
        DB 031h, 01eh, 068h, 0aah, 031h                ; 0x6130
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x6135 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 01eh, 0a2h          ; 0x613a
        DB 088h, 066h, 026h, 08bh, 047h, 004h, 0ebh, 01fh, 0c4h, 05eh, 0fah, 026h, 039h, 077h, 008h, 075h ; 0x6140
        DB 00eh, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h ; 0x6150
        DB 05eh, 0fah, 066h, 026h, 08bh, 047h, 004h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h ; 0x6160
        DB 03bh, 006h, 0a2h, 088h, 075h, 0d2h, 033h, 0d2h, 033h, 0c0h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x6170
        DB 04dh, 0cbh                                  ; 0x6180
FN6182:
@Op31_6182$qnv:                          ; = FN6182 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x6182
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x618e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x6193
FN619e:
@Op31_619e$qnv:                          ; = FN619E (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x619e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x61a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x61aa 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h                                        ; 0x61af
        DB 05eh, 006h, 026h, 0c4h, 05fh, 00ch, 026h, 08bh, 007h, 01fh, 05dh, 04dh, 0cbh ; 0x61b0
FN61bd:
@Op31_61bd$qnv:                          ; = FN61BD (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x61bd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x61c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x61ca 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh                                        ; 0x61cf
        DB 04eh, 00ah, 0c4h, 01eh, 0a2h, 088h, 066h, 026h, 08bh, 007h, 0ebh, 059h, 0c4h, 05eh, 0fah, 026h ; 0x61d0
        DB 080h, 07fh, 018h, 000h, 074h, 048h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 00ch, 026h, 039h, 00fh ; 0x61e0
        DB 075h, 03ch, 0c4h, 05eh, 0fah, 08bh, 046h, 008h, 026h, 02bh, 047h, 016h, 089h, 046h, 0f8h, 0c4h ; 0x61f0
        DB 05eh, 0fah, 08bh, 046h, 006h, 026h, 02bh, 047h, 014h, 089h, 046h, 0f6h, 08bh, 046h, 0f8h, 0f7h ; 0x6200
        DB 06eh, 0f8h, 050h, 08bh, 046h, 0f6h, 0f7h, 06eh, 0f6h, 05ah, 003h, 0d0h, 083h, 0fah, 040h, 07dh ; 0x6210
        DB 00dh, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh ; 0x6220
        DB 0fah, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 03bh, 006h ; 0x6230
        DB 0a2h, 088h, 075h, 098h, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x6240
FN624f:
@Op31_624f$qnv:                          ; = FN624F (the SEG31C wiring public, relay mint law)
        DB 08ch                                        ; 0x624f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x6250
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x625c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 01eh, 0a2h, 088h, 066h, 026h, 08bh, 007h, 0ebh, 040h, 0c4h, 05eh, 0fah, 08bh, 046h ; 0x6261
        DB 006h, 026h, 02bh, 047h, 014h, 050h, 0c4h, 05eh, 0fah, 08bh, 046h, 008h, 026h, 02bh, 047h, 016h ; 0x6270
        DB 050h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00eh, 026h, 0ffh, 077h, 00ch, 00eh, 0e8h, 06eh, 0dah ; 0x6280
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 00dh, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh ; 0x6290
        DB 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 066h ; 0x62a0
        DB 08bh, 046h, 0fah, 066h, 03bh, 006h, 0a2h, 088h, 075h, 0b1h, 033h, 0d2h, 033h, 0c0h, 08dh, 066h ; 0x62b0
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x62c0
FN62c5:
@Op31_62c5$qnv:                          ; = FN62C5 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x62c5
        DB 0c0h                                        ; 0x62d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x62d1 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x62d6
        DB 0e8h, 0f4h, 001h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h ; 0x62e0
        DB 047h, 014h, 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 025h, 005h, 083h ; 0x62f0
        DB 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh          ; 0x6300
FN6306:
@Op31_6306$qnv:                          ; = FN6306 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x6306
        DB 033h, 0c0h                                  ; 0x6310
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x6312 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 02ah, 06ah, 000h ; 0x6317
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0ach, 001h, 083h, 0c4h, 006h, 0c4h, 05eh ; 0x6320
        DB 006h, 08ah, 046h, 00ah, 026h, 088h, 047h, 018h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x6330
        DB 090h, 00eh, 0e8h, 0dfh, 004h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x6340

SEG31C  ENDS
        END
