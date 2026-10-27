; UD624467.ASM - UNLOCK.EXE ord-31 cell [0x3d62,0x4467) (1797 B of 27282; seg 31 gid 0x10f0, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 0a96d09f18999ba8d888a9db92ca29aa fixups 20 span 1797 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x245, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x80 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x88 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); WORD SEGDEF at the 0x3d62 start; mints 12 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op17_06b7$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_4831$qnv:FAR
        EXTRN   @Op36_0cfe$qnv:FAR
        EXTRN   @Op5_0000$qnv:FAR

        PUBLIC  @Op31_3d62$qnv
        PUBLIC  @Op31_3e08$qnv
        PUBLIC  @Op31_3f62$qnv
        PUBLIC  @Op31_4026$qnv
        PUBLIC  @Op31_406a$qnv
        PUBLIC  @Op31_412d$qnv
        PUBLIC  @Op31_4203$qnv
        PUBLIC  @Op31_429f$qnv
        PUBLIC  @Op31_4351$qnv
        PUBLIC  @Op31_438d$qnv
        PUBLIC  @Op31_43d1$qnv
        PUBLIC  @Op31_4428$qnv

SEG31C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN3d62:
@Op31_3d62$qnv:                          ; = FN3D62 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x3d62
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3d6e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 016h, 003h, 046h, 00ch, 0c4h, 05eh, 00eh ; 0x3d73
        DB 026h, 089h, 047h, 002h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 014h, 003h, 046h, 00ah, 0c4h, 05eh ; 0x3d80
        DB 00eh, 026h, 089h, 007h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 01ah, 000h, 074h, 01eh, 0c4h, 05eh ; 0x3d90
        DB 00eh, 026h, 08bh, 047h, 002h, 0c4h, 05eh, 006h, 026h, 003h, 047h, 01ah, 0c4h, 05eh, 00eh, 026h ; 0x3da0
        DB 089h, 047h, 006h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 018h, 0ebh, 01ch, 0c4h, 05eh, 00eh, 026h ; 0x3db0
        DB 08bh, 047h, 002h, 0c4h, 05eh, 006h, 026h, 003h, 047h, 010h, 0c4h, 05eh, 00eh, 026h, 089h, 047h ; 0x3dc0
        DB 006h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 00eh, 026h, 003h, 007h, 0c4h, 05eh ; 0x3dd0
        DB 00eh, 026h, 089h, 047h, 004h, 0ebh, 01dh, 0c4h, 05eh, 00eh, 033h, 0c0h, 026h, 089h, 047h, 004h ; 0x3de0
        DB 0c4h, 05eh, 00eh, 026h, 089h, 047h, 006h, 0c4h, 05eh, 00eh, 026h, 089h, 007h, 0c4h, 05eh, 00eh ; 0x3df0
        DB 026h, 089h, 047h, 002h, 01fh, 05dh, 04dh, 0cbh ; 0x3e00
FN3e08:
@Op31_3e08$qnv:                          ; = FN3E08 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x3e08
        DB 08eh, 0d8h, 0b8h, 012h, 000h                ; 0x3e10
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3e15 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 046h, 0fdh, 000h                      ; 0x3e1a
        CALL    FAR PTR @Op5_0000$qnv                  ; 0x3e1e 9a +st3 -> (5,0x0000) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 0c4h, 05eh, 006h, 066h ; 0x3e23
        DB 026h, 03bh, 047h, 02ch, 00fh, 085h, 020h, 001h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 0ffh ; 0x3e30
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 016h, 0ffh, 083h, 0c4h, 00ch, 066h ; 0x3e40; e8 -> 0x3d62 intra-cell
        DB 00fh, 0bfh, 046h, 00ah, 0c4h, 05eh, 006h, 066h, 026h, 003h, 047h, 030h, 0c4h, 05eh, 006h, 066h ; 0x3e50
        DB 026h, 02bh, 047h, 01ch, 066h, 089h, 046h, 0ech, 066h, 00fh, 0bfh, 046h, 00ch, 0c4h, 05eh, 006h ; 0x3e60
        DB 066h, 026h, 003h, 047h, 034h, 0c4h, 05eh, 006h, 066h, 026h, 02bh, 047h, 020h, 066h, 089h, 046h ; 0x3e70
        DB 0f0h, 066h, 00fh, 0bfh, 046h, 00ah, 0c4h, 05eh, 006h, 066h, 026h, 003h, 047h, 038h, 0c4h, 05eh ; 0x3e80
        DB 006h, 066h, 026h, 02bh, 047h, 01ch, 066h, 089h, 046h, 0f4h, 066h, 00fh, 0bfh, 046h, 00ch, 0c4h ; 0x3e90
        DB 05eh, 006h, 066h, 026h, 003h, 047h, 03ch, 0c4h, 05eh, 006h, 066h, 026h, 02bh, 047h, 020h, 066h ; 0x3ea0
        DB 089h, 046h, 0f8h, 0c4h, 05eh, 00eh, 066h, 026h, 00fh, 0bfh, 047h, 004h, 066h, 03bh, 046h, 0ech ; 0x3eb0
        DB 00fh, 08eh, 094h, 000h, 0c4h, 05eh, 00eh, 066h, 026h, 00fh, 0bfh, 047h, 006h, 066h, 03bh, 046h ; 0x3ec0
        DB 0f0h, 00fh, 08eh, 083h, 000h, 0c4h, 05eh, 00eh, 066h, 026h, 00fh, 0bfh, 047h, 002h, 066h, 03bh ; 0x3ed0
        DB 046h, 0f8h, 07dh, 074h, 0c4h, 05eh, 00eh, 066h, 026h, 00fh, 0bfh, 007h, 066h, 03bh, 046h, 0f4h ; 0x3ee0
        DB 07dh, 066h, 0c4h, 05eh, 00eh, 066h, 026h, 00fh, 0bfh, 047h, 002h, 066h, 03bh, 046h, 0f0h, 07dh ; 0x3ef0
        DB 00ah, 0c4h, 05eh, 00eh, 08bh, 046h, 0f0h, 026h, 089h, 047h, 002h, 0c4h, 05eh, 00eh, 066h, 026h ; 0x3f00
        DB 00fh, 0bfh, 007h, 066h, 03bh, 046h, 0ech, 07dh, 009h, 0c4h, 05eh, 00eh, 08bh, 046h, 0ech, 026h ; 0x3f10
        DB 089h, 007h, 0c4h, 05eh, 00eh, 066h, 026h, 00fh, 0bfh, 047h, 006h, 066h, 03bh, 046h, 0f8h, 07eh ; 0x3f20
        DB 00ah, 0c4h, 05eh, 00eh, 08bh, 046h, 0f8h, 026h, 089h, 047h, 006h, 0c4h, 05eh, 00eh, 066h, 026h ; 0x3f30
        DB 00fh, 0bfh, 047h, 004h, 066h, 03bh, 046h, 0f4h, 07eh, 00ah, 0c4h, 05eh, 00eh, 08bh, 046h, 0f4h ; 0x3f40
        DB 026h, 089h, 047h, 004h, 0c6h, 046h, 0fdh, 001h, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x3f50
        DB 04dh, 0cbh                                  ; 0x3f60
FN3f62:
@Op31_3f62$qnv:                          ; = FN3F62 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x3f62
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3f6e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 016h, 003h, 046h, 00ch, 066h, 098h, 0c4h ; 0x3f73
        DB 05eh, 00eh, 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 014h, 003h, 046h ; 0x3f80
        DB 00ah, 066h, 098h, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 007h, 0c4h, 05eh, 006h, 026h, 083h, 07fh ; 0x3f90
        DB 01ah, 000h, 074h, 02bh, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 01ah, 0c4h, 05eh, 00eh ; 0x3fa0
        DB 066h, 026h, 003h, 047h, 004h, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h ; 0x3fb0
        DB 066h, 026h, 00fh, 0bfh, 047h, 018h, 0c4h, 05eh, 00eh, 066h, 026h, 003h, 007h, 0ebh, 027h, 0c4h ; 0x3fc0
        DB 05eh, 00eh, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 003h, 047h, 010h, 0c4h ; 0x3fd0
        DB 05eh, 00eh, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 007h, 0c4h, 05eh ; 0x3fe0
        DB 006h, 066h, 026h, 003h, 047h, 00ch, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h, 008h, 0ebh, 022h ; 0x3ff0
        DB 0c4h, 05eh, 00eh, 066h, 033h, 0c0h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 00eh, 066h, 026h ; 0x4000
        DB 089h, 047h, 00ch, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 007h, 0c4h, 05eh, 00eh, 066h, 026h, 089h ; 0x4010
        DB 047h, 004h, 01fh, 05dh, 04dh, 0cbh          ; 0x4020
FN4026:
@Op31_4026$qnv:                          ; = FN4026 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x4026
        DB 033h, 0c0h                                  ; 0x4030
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4032 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h ; 0x4037
        DB 001h, 047h, 004h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 001h, 047h, 00ch, 0c4h ; 0x4040
        DB 05eh, 006h, 066h, 08bh, 046h, 00eh, 066h, 026h, 001h, 007h, 0c4h, 05eh, 006h, 066h, 08bh, 046h ; 0x4050
        DB 00eh, 066h, 026h, 001h, 047h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x4060
FN406a:
@Op31_406a$qnv:                          ; = FN406A (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x406a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x4070
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4076 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h                ; 0x407b
        DB 07fh, 01ah, 000h, 074h, 06eh, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 016h, 003h, 046h, 00ch, 0c4h ; 0x4080
        DB 05eh, 00eh, 026h, 089h, 047h, 002h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 014h, 003h, 046h, 00ah ; 0x4090
        DB 0c4h, 05eh, 00eh, 026h, 089h, 007h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 002h, 0c4h, 05eh, 006h ; 0x40a0
        DB 026h, 003h, 047h, 010h, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 006h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x40b0
        DB 047h, 00ch, 0c4h, 05eh, 00eh, 026h, 003h, 007h, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 004h, 0c4h ; 0x40c0
        DB 05eh, 006h, 026h, 08bh, 047h, 01ch, 0f7h, 0d8h, 050h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 020h ; 0x40d0
        DB 0f7h, 0d8h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x40e0
        CALL    FAR PTR @Op36_0cfe$qnv                 ; 0x40e9 9a +st3 -> (36,0x0cfe) EMITTED
        DB 083h, 0c4h                                  ; 0x40ee
        DB 008h, 0ebh, 017h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x40f0
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 05bh, 0fch, 083h, 0c4h, 00ch, 0ebh, 01dh, 0c4h, 05eh, 00eh, 033h ; 0x4100; e8 -> 0x3d62 intra-cell
        DB 0c0h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 006h, 0c4h, 05eh, 00eh, 026h ; 0x4110
        DB 089h, 007h, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 002h, 01fh, 05dh, 04dh, 0cbh ; 0x4120
FN412d:
@Op31_412d$qnv:                          ; = FN412D (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x412d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x4130
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4139 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh                                  ; 0x413e
        DB 006h, 026h, 083h, 07fh, 01ah, 000h, 074h, 07ch, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 016h, 003h ; 0x4140
        DB 046h, 00ch, 066h, 098h, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 026h ; 0x4150
        DB 08bh, 047h, 014h, 003h, 046h, 00ah, 066h, 098h, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 007h, 0c4h ; 0x4160
        DB 05eh, 00eh, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 003h, 047h, 010h, 0c4h ; 0x4170
        DB 05eh, 00eh, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 007h, 0c4h, 05eh ; 0x4180
        DB 006h, 066h, 026h, 003h, 047h, 00ch, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh ; 0x4190
        DB 006h, 066h, 026h, 08bh, 047h, 01ch, 066h, 0f7h, 0d8h, 066h, 050h, 0c4h, 05eh, 006h, 066h, 026h ; 0x41a0
        DB 08bh, 047h, 020h, 066h, 0f7h, 0d8h, 066h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 00eh, 0e8h ; 0x41b0; e8 -> 0x4026 intra-cell
        DB 064h, 0feh, 0ebh, 014h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x41c0
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 08ah, 0fdh, 083h, 0c4h, 00ch, 0ebh, 022h, 0c4h, 05eh, 00eh ; 0x41d0; e8 -> 0x3f62 intra-cell
        DB 066h, 033h, 0c0h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h, 00ch ; 0x41e0
        DB 0c4h, 05eh, 00eh, 066h, 026h, 089h, 007h, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h, 004h, 01fh ; 0x41f0
        DB 05dh, 04dh, 0cbh                            ; 0x4200
FN4203:
@Op31_4203$qnv:                          ; = FN4203 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x4203
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x420f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 00eh, 08bh, 046h, 00ah, 026h, 089h, 047h, 002h, 0c4h, 05eh ; 0x4214
        DB 00eh, 08bh, 046h, 00ch, 026h, 089h, 007h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 002h, 0c4h, 05eh ; 0x4220
        DB 006h, 026h, 003h, 047h, 010h, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 006h, 0c4h, 05eh, 006h, 026h ; 0x4230
        DB 08bh, 047h, 00ch, 0c4h, 05eh, 00eh, 026h, 003h, 007h, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 004h ; 0x4240
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 01ah, 000h, 074h, 022h, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; 0x4250
        DB 01ch, 0f7h, 0d8h, 050h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 020h, 0f7h, 0d8h, 050h, 0ffh, 076h ; 0x4260
        DB 010h, 0ffh, 076h, 00eh                      ; 0x4270
        CALL    FAR PTR @Op36_0cfe$qnv                 ; 0x4274 9a +st3 -> (36,0x0cfe) EMITTED
        DB 083h, 0c4h, 008h, 0ebh, 01dh, 0c4h, 05eh    ; 0x4279
        DB 00eh, 033h, 0c0h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 006h, 0c4h, 05eh ; 0x4280
        DB 00eh, 026h, 089h, 007h, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 002h, 01fh, 05dh, 04dh, 0cbh ; 0x4290
FN429f:
@Op31_429f$qnv:                          ; = FN429F (the SEG31C wiring public, relay mint law)
        DB 08ch                                        ; 0x429f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x42a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x42ab 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 00fh, 0bfh, 046h, 00ah, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h, 004h, 066h, 00fh, 0bfh ; 0x42b0
        DB 046h, 00ch, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 007h, 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 047h ; 0x42c0
        DB 004h, 0c4h, 05eh, 006h, 066h, 026h, 003h, 047h, 010h, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h ; 0x42d0
        DB 00ch, 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 007h, 0c4h, 05eh, 006h, 066h, 026h, 003h, 047h, 00ch ; 0x42e0
        DB 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 01ah, 000h ; 0x42f0
        DB 074h, 027h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01ch, 066h, 0f7h, 0d8h, 066h, 050h, 0c4h ; 0x4300
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 020h, 066h, 0f7h, 0d8h, 066h, 050h, 0ffh, 076h, 010h, 0ffh ; 0x4310
        DB 076h, 00eh, 00eh, 0e8h, 000h, 0fdh, 083h, 0c4h, 00ch, 0ebh, 022h, 0c4h, 05eh, 00eh, 066h, 033h ; 0x4320; e8 -> 0x4026 intra-cell
        DB 0c0h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh ; 0x4330
        DB 00eh, 066h, 026h, 089h, 007h, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h, 004h, 01fh, 05dh, 04dh ; 0x4340
        DB 0cbh                                        ; 0x4350
FN4351:
@Op31_4351$qnv:                          ; = FN4351 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x4351
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x435e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 04dh, 0e6h, 083h, 0c4h, 002h, 089h, 056h, 0fch ; 0x4363
        DB 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 00ch, 0c4h, 05eh, 0fah, 066h, 08bh, 046h ; 0x4370
        DB 008h, 066h, 026h, 089h, 047h, 024h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4380
FN438d:
@Op31_438d$qnv:                          ; = FN438D (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x438d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x4390
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x439a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh                                        ; 0x439f
        DB 076h, 006h, 00eh, 0e8h, 011h, 0e6h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x43a0
        DB 083h, 07eh, 0fah, 000h, 074h, 014h, 0c4h, 05eh, 0fah, 08bh, 046h, 008h, 026h, 089h, 047h, 01ah ; 0x43b0
        DB 0c4h, 05eh, 0fah, 08bh, 046h, 00ah, 026h, 089h, 047h, 018h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x43c0
        DB 0cbh                                        ; 0x43d0
FN43d1:
@Op31_43d1$qnv:                          ; = FN43D1 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x43d1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x43dd 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 024h, 000h, 074h, 037h, 066h, 0ffh, 076h ; 0x43e2
        DB 01ah, 08dh, 046h, 012h, 08ch, 0d2h, 0b9h, 008h, 000h ; 0x43f0
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x43f9 9a +st3 -> (1,0x4831) EMITTED
        DB 08dh, 046h                                  ; 0x43fe
        DB 00ah, 08ch, 0d2h, 0b9h, 008h, 000h          ; 0x4400
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x4406 9a +st3 -> (1,0x4831) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh                ; 0x440b
        DB 037h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 026h, 026h, 0ffh, 077h, 024h ; 0x4410
        CALL    FAR PTR @Op17_06b7$qnv                 ; 0x441c 9a +st3 -> (17,0x06b7) EMITTED
        DB 083h, 0c4h, 01ah, 01fh, 05dh, 04dh, 0cbh    ; 0x4421
FN4428:
@Op31_4428$qnv:                          ; = FN4428 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x4428
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x4430
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4434 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 0ffh, 08dh, 046h, 012h, 08ch    ; 0x4439
        DB 0d2h, 0b9h, 008h, 000h                      ; 0x4440
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x4444 9a +st3 -> (1,0x4831) EMITTED
        DB 08dh, 046h, 00ah, 08ch, 0d2h, 0b9h, 008h    ; 0x4449
        DB 000h                                        ; 0x4450
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x4451 9a +st3 -> (1,0x4831) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 071h, 0ffh ; 0x4456; e8 -> 0x43d1 intra-cell
        DB 083h, 0c4h, 018h, 01fh, 05dh, 04dh, 0cbh    ; 0x4460

SEG31C  ENDS
        END
