; H21D47E9.ASM - HH16.EXE ord-31 cell [0x421d,0x47e9) (1484 B of 27522; seg 31 gid 0x10f0, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 222f480153ce071228ccfc4617a45bfe fixups 26 span 1484 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x248, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x93 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x101 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); BYTE SEGDEF at the 0x421d start; mints 13 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op13_30b4$qnv:FAR
        EXTRN   @Op13_4e60$qnv:FAR
        EXTRN   @Op17_06b7$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op1_4831$qnv:FAR
        EXTRN   @Op36_0cfe$qnv:FAR

        PUBLIC  @Op31_421d$qnv
        PUBLIC  @Op31_42f3$qnv
        PUBLIC  @Op31_438f$qnv
        PUBLIC  @Op31_4441$qnv
        PUBLIC  @Op31_447d$qnv
        PUBLIC  @Op31_44c1$qnv
        PUBLIC  @Op31_4518$qnv
        PUBLIC  @Op31_4557$qnv
        PUBLIC  @Op31_45e4$qnv
        PUBLIC  @Op31_46a9$qnv
        PUBLIC  @Op31_46ef$qnv
        PUBLIC  @Op31_4738$qnv
        PUBLIC  @Op31_478d$qnv

SEG31C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN421d:
@Op31_421d$qnv:                          ; = FN421D (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x421d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x4220
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4229 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh                                  ; 0x422e
        DB 006h, 026h, 083h, 07fh, 01ah, 000h, 074h, 07ch, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 016h, 003h ; 0x4230
        DB 046h, 00ch, 066h, 098h, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 026h ; 0x4240
        DB 08bh, 047h, 014h, 003h, 046h, 00ah, 066h, 098h, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 007h, 0c4h ; 0x4250
        DB 05eh, 00eh, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 003h, 047h, 010h, 0c4h ; 0x4260
        DB 05eh, 00eh, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 007h, 0c4h, 05eh ; 0x4270
        DB 006h, 066h, 026h, 003h, 047h, 00ch, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh ; 0x4280
        DB 006h, 066h, 026h, 08bh, 047h, 01ch, 066h, 0f7h, 0d8h, 066h, 050h, 0c4h, 05eh, 006h, 066h, 026h ; 0x4290
        DB 08bh, 047h, 020h, 066h, 0f7h, 0d8h, 066h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 00eh, 0e8h ; 0x42a0
        DB 064h, 0feh, 0ebh, 014h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x42b0
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 08ah, 0fdh, 083h, 0c4h, 00ch, 0ebh, 022h, 0c4h, 05eh, 00eh ; 0x42c0
        DB 066h, 033h, 0c0h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h, 00ch ; 0x42d0
        DB 0c4h, 05eh, 00eh, 066h, 026h, 089h, 007h, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h, 004h, 01fh ; 0x42e0
        DB 05dh, 04dh, 0cbh                            ; 0x42f0
FN42f3:
@Op31_42f3$qnv:                          ; = FN42F3 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x42f3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x42ff 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 00eh, 08bh, 046h, 00ah, 026h, 089h, 047h, 002h, 0c4h, 05eh ; 0x4304
        DB 00eh, 08bh, 046h, 00ch, 026h, 089h, 007h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 002h, 0c4h, 05eh ; 0x4310
        DB 006h, 026h, 003h, 047h, 010h, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 006h, 0c4h, 05eh, 006h, 026h ; 0x4320
        DB 08bh, 047h, 00ch, 0c4h, 05eh, 00eh, 026h, 003h, 007h, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 004h ; 0x4330
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 01ah, 000h, 074h, 022h, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; 0x4340
        DB 01ch, 0f7h, 0d8h, 050h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 020h, 0f7h, 0d8h, 050h, 0ffh, 076h ; 0x4350
        DB 010h, 0ffh, 076h, 00eh                      ; 0x4360
        CALL    FAR PTR @Op36_0cfe$qnv                 ; 0x4364 9a +st3 -> (36,0x0cfe) EMITTED
        DB 083h, 0c4h, 008h, 0ebh, 01dh, 0c4h, 05eh    ; 0x4369
        DB 00eh, 033h, 0c0h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 006h, 0c4h, 05eh ; 0x4370
        DB 00eh, 026h, 089h, 007h, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 002h, 01fh, 05dh, 04dh, 0cbh ; 0x4380
FN438f:
@Op31_438f$qnv:                          ; = FN438F (the SEG31C wiring public, relay mint law)
        DB 08ch                                        ; 0x438f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x4390
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x439b 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 00fh, 0bfh, 046h, 00ah, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h, 004h, 066h, 00fh, 0bfh ; 0x43a0
        DB 046h, 00ch, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 007h, 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 047h ; 0x43b0
        DB 004h, 0c4h, 05eh, 006h, 066h, 026h, 003h, 047h, 010h, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h ; 0x43c0
        DB 00ch, 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 007h, 0c4h, 05eh, 006h, 066h, 026h, 003h, 047h, 00ch ; 0x43d0
        DB 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 01ah, 000h ; 0x43e0
        DB 074h, 027h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01ch, 066h, 0f7h, 0d8h, 066h, 050h, 0c4h ; 0x43f0
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 020h, 066h, 0f7h, 0d8h, 066h, 050h, 0ffh, 076h, 010h, 0ffh ; 0x4400
        DB 076h, 00eh, 00eh, 0e8h, 000h, 0fdh, 083h, 0c4h, 00ch, 0ebh, 022h, 0c4h, 05eh, 00eh, 066h, 033h ; 0x4410
        DB 0c0h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh ; 0x4420
        DB 00eh, 066h, 026h, 089h, 007h, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h, 004h, 01fh, 05dh, 04dh ; 0x4430
        DB 0cbh                                        ; 0x4440
FN4441:
@Op31_4441$qnv:                          ; = FN4441 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x4441
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x444e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0d8h, 0e5h, 083h, 0c4h, 002h, 089h, 056h, 0fch ; 0x4453
        DB 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 00ch, 0c4h, 05eh, 0fah, 066h, 08bh, 046h ; 0x4460
        DB 008h, 066h, 026h, 089h, 047h, 024h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4470
FN447d:
@Op31_447d$qnv:                          ; = FN447D (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x447d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x4480
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x448a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh                                        ; 0x448f
        DB 076h, 006h, 00eh, 0e8h, 09ch, 0e5h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x4490
        DB 083h, 07eh, 0fah, 000h, 074h, 014h, 0c4h, 05eh, 0fah, 08bh, 046h, 008h, 026h, 089h, 047h, 01ah ; 0x44a0
        DB 0c4h, 05eh, 0fah, 08bh, 046h, 00ah, 026h, 089h, 047h, 018h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x44b0
        DB 0cbh                                        ; 0x44c0
FN44c1:
@Op31_44c1$qnv:                          ; = FN44C1 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x44c1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x44cd 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 024h, 000h, 074h, 037h, 066h, 0ffh, 076h ; 0x44d2
        DB 01ah, 08dh, 046h, 012h, 08ch, 0d2h, 0b9h, 008h, 000h ; 0x44e0
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x44e9 9a +st3 -> (1,0x4831) EMITTED
        DB 08dh, 046h                                  ; 0x44ee
        DB 00ah, 08ch, 0d2h, 0b9h, 008h, 000h          ; 0x44f0
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x44f6 9a +st3 -> (1,0x4831) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh                ; 0x44fb
        DB 037h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 026h, 026h, 0ffh, 077h, 024h ; 0x4500
        CALL    FAR PTR @Op17_06b7$qnv                 ; 0x450c 9a +st3 -> (17,0x06b7) EMITTED
        DB 083h, 0c4h, 01ah, 01fh, 05dh, 04dh, 0cbh    ; 0x4511
FN4518:
@Op31_4518$qnv:                          ; = FN4518 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x4518
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x4520
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4524 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 0ffh, 08dh, 046h, 012h, 08ch    ; 0x4529
        DB 0d2h, 0b9h, 008h, 000h                      ; 0x4530
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x4534 9a +st3 -> (1,0x4831) EMITTED
        DB 08dh, 046h, 00ah, 08ch, 0d2h, 0b9h, 008h    ; 0x4539
        DB 000h                                        ; 0x4540
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x4541 9a +st3 -> (1,0x4831) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 071h, 0ffh ; 0x4546; e8 -> 0x44c1 intra-cell
        DB 083h, 0c4h, 018h, 01fh, 05dh, 04dh, 0cbh    ; 0x4550
FN4557:
@Op31_4557$qnv:                          ; = FN4557 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x4557
        DB 0d8h, 0b8h, 004h, 000h                      ; 0x4560
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4564 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0c2h, 0e4h    ; 0x4569
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 05dh ; 0x4570
        DB 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 002h, 002h, 075h, 053h, 08dh, 046h, 008h, 08ch, 0d2h, 0b9h ; 0x4580
        DB 008h, 000h                                  ; 0x4590
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x4592 9a +st3 -> (1,0x4831) EMITTED
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 005h, 00ch, 000h ; 0x4597
        DB 0b9h, 008h, 000h                            ; 0x45a0
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x45a3 9a +st3 -> (1,0x4831) EMITTED
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h ; 0x45a8; e8 -> 0x4518 intra-cell
        DB 066h, 0ffh, 083h, 0c4h, 014h, 0c4h, 05eh, 0fah, 08bh, 046h, 008h, 026h, 089h, 047h, 00ch, 0c4h ; 0x45b0
        DB 05eh, 0fah, 08bh, 046h, 00ah, 026h, 089h, 047h, 00eh, 0c4h, 05eh, 0fah, 08bh, 046h, 00ch, 026h ; 0x45c0
        DB 089h, 047h, 010h, 0c4h, 05eh, 0fah, 08bh, 046h, 00eh, 026h, 089h, 047h, 012h, 08dh, 066h, 0feh ; 0x45d0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x45e0
FN45e4:
@Op31_45e4$qnv:                          ; = FN45E4 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h ; 0x45e4
        DB 000h                                        ; 0x45f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x45f1 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0f2h, 066h, 08bh ; 0x45f6
        DB 046h, 00eh, 066h, 089h, 046h, 0eeh, 08dh, 046h, 0f6h, 016h, 050h, 08bh, 046h, 006h, 005h, 01ch ; 0x4600
        DB 000h, 0ffh, 076h, 008h, 050h, 0b9h, 008h, 000h ; 0x4610
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x4618 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 006h                            ; 0x461d
        DB 026h, 080h, 07fh, 002h, 002h, 075h, 018h, 016h, 08dh, 046h, 0eeh, 050h, 0c4h, 05eh, 006h, 026h ; 0x4620
        DB 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h    ; 0x4630
        CALL    FAR PTR @Op13_4e60$qnv                 ; 0x4637 9a +st3 -> (13,0x4e60) EMITTED
        DB 083h, 0c4h, 008h, 0c4h                      ; 0x463c
        DB 05eh, 006h, 08bh, 046h, 0eeh, 026h, 089h, 047h, 01ch, 0c4h, 05eh, 006h, 08bh, 046h, 0f0h, 026h ; 0x4640
        DB 089h, 047h, 01eh, 0c4h, 05eh, 006h, 08bh, 046h, 0f2h, 026h, 089h, 047h, 020h, 0c4h, 05eh, 006h ; 0x4650
        DB 08bh, 046h, 0f4h, 026h, 089h, 047h, 022h, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x4660
        DB 00eh, 0e8h, 007h, 0ddh, 083h, 0c4h, 008h, 066h, 0ffh, 076h, 012h, 08dh, 046h, 0eeh, 08ch, 0d2h ; 0x4670
        DB 0b9h, 008h, 000h                            ; 0x4680
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x4683 9a +st3 -> (1,0x4831) EMITTED
        DB 08dh, 046h, 0f6h, 08ch, 0d2h, 0b9h, 008h, 000h ; 0x4688
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x4690 9a +st3 -> (1,0x4831) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 022h, 0feh, 083h ; 0x4695; e8 -> 0x44c1 intra-cell
        DB 0c4h, 018h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x46a0
FN46a9:
@Op31_46a9$qnv:                          ; = FN46A9 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x46a9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x46b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x46b5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh          ; 0x46ba
        DB 047h, 020h, 0c4h, 05eh, 00ah, 066h, 026h, 089h, 007h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h ; 0x46c0
        DB 01ch, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 007h, 0ebh, 011h, 0c4h, 05eh, 00eh, 066h, 033h, 0c0h ; 0x46d0
        DB 066h, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 066h, 026h, 089h, 007h, 01fh, 05dh, 04dh, 0cbh ; 0x46e0
FN46ef:
@Op31_46ef$qnv:                          ; = FN46EF (the SEG31C wiring public, relay mint law)
        DB 08ch                                        ; 0x46ef
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x46f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x46fc 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 02ah, 0e3h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h ; 0x4701
        DB 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 019h, 066h, 0ffh, 076h, 010h, 066h, 0ffh, 076h, 00ch ; 0x4710
        DB 066h, 0ffh, 076h, 008h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0b6h, 0feh, 083h, 0c4h ; 0x4720; e8 -> 0x45e4 intra-cell
        DB 010h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4730
FN4738:
@Op31_4738$qnv:                          ; = FN4738 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x4738
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x4740
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4745 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0c1h          ; 0x474a
        DB 0e3h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h ; 0x4750
        DB 025h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 01ah, 0ffh, 076h, 00ch, 066h ; 0x4760
        DB 0ffh, 076h, 008h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x4770
        CALL    FAR PTR @Op13_30b4$qnv                 ; 0x477e 9a +st3 -> (13,0x30b4) EMITTED
        DB 083h, 0c4h, 00ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4783
FN478d:
@Op31_478d$qnv:                          ; = FN478D (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x478d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x4790
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x479a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh                                        ; 0x479f
        DB 076h, 006h, 00eh, 0e8h, 08ch, 0e2h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x47a0
        DB 083h, 07eh, 0fah, 000h, 074h, 01bh, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh ; 0x47b0
        DB 076h, 008h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0ddh, 0feh, 083h, 0c4h, 00ch, 0ebh ; 0x47c0; e8 -> 0x46a9 intra-cell
        DB 011h, 0c4h, 05eh, 00ch, 066h, 033h, 0c0h, 066h, 026h, 089h, 007h, 0c4h, 05eh, 008h, 066h, 026h ; 0x47d0
        DB 089h, 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x47e0

SEG31C  ENDS
        END
