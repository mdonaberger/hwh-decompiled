; H04EDA51.ASM - HH16.EXE ord-31 cell [0x04ed,0x0a51) (1380 B of 27522; seg 31 gid 0x10f0, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 fb4b44991af99b2d8bab6f96438a3851 fixups 24 span 1380 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x248, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x93 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x101 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); BYTE SEGDEF at the 0x04ed start; mints 15 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR
        EXTRN   @Op37_0e6c$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op37_0fe6$qnv:FAR

        PUBLIC  @Op31_04ed$qnv
        PUBLIC  @Op31_056e$qnv
        PUBLIC  @Op31_0589$qnv
        PUBLIC  @Op31_05ae$qnv
        PUBLIC  @Op31_07c8$qnv
        PUBLIC  @Op31_080c$qnv
        PUBLIC  @Op31_0848$qnv
        PUBLIC  @Op31_085d$qnv
        PUBLIC  @Op31_08a0$qnv
        PUBLIC  @Op31_08c3$qnv
        PUBLIC  @Op31_0992$qnv
        PUBLIC  @Op31_09c8$qnv
        PUBLIC  @Op31_09f0$qnv
        PUBLIC  @Op31_0a10$qnv
        PUBLIC  @Op31_0a31$qnv

SEG31C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN04ed:
@Op31_04ed$qnv:                          ; = FN04ED (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x04ed
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x04f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x04f9 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h                                  ; 0x04fe
        DB 07eh, 006h, 000h, 074h, 007h, 066h, 083h, 07eh, 006h, 001h, 075h, 00dh, 01eh, 068h, 0d9h, 02bh ; 0x0500
        DB 06ah, 000h, 00eh, 0e8h, 04bh, 0fdh, 083h, 0c4h, 006h, 066h, 083h, 07eh, 006h, 000h, 074h, 007h ; 0x0510
        DB 066h, 083h, 07eh, 006h, 002h, 075h, 00dh, 01eh, 068h, 0eah, 02bh, 06ah, 001h, 00eh, 0e8h, 030h ; 0x0520
        DB 0fdh, 083h, 0c4h, 006h, 066h, 083h, 07eh, 006h, 000h, 074h, 007h, 066h, 083h, 07eh, 006h, 003h ; 0x0530
        DB 075h, 00dh, 01eh, 068h, 0fch, 02bh, 06ah, 002h, 00eh, 0e8h, 015h, 0fdh, 083h, 0c4h, 006h, 066h ; 0x0540
        DB 083h, 07eh, 006h, 000h, 074h, 007h, 066h, 083h, 07eh, 006h, 004h, 075h, 00dh, 01eh, 068h, 00fh ; 0x0550
        DB 02ch, 06ah, 003h, 00eh, 0e8h, 0fah, 0fch, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x0560
FN056e:
@Op31_056e$qnv:                          ; = FN056E (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x056e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0570
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x057a 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh                                        ; 0x057f
        DB 046h, 006h, 0a3h, 052h, 02bh, 01fh, 05dh, 04dh, 0cbh ; 0x0580
FN0589:
@Op31_0589$qnv:                          ; = FN0589 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0589
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0590
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0595 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 033h, 0c0h, 066h, 0a3h, 04ch          ; 0x059a
        DB 02bh, 066h, 0a3h, 048h, 02bh, 0c6h, 006h, 050h, 02bh, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x05a0
FN05ae:
@Op31_05ae$qnv:                          ; = FN05AE (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x05ae
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h ; 0x05b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x05bb 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 03bh, 006h, 096h, 088h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x05c0
        DB 033h, 0c0h, 088h, 046h, 0fdh, 066h, 08bh, 046h, 006h, 066h, 03bh, 006h, 092h, 088h, 075h, 005h ; 0x05d0
        DB 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0fch, 0c4h, 05eh, 006h, 066h, 026h, 083h ; 0x05e0
        DB 07fh, 044h, 000h, 00fh, 084h, 0cah, 001h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 044h, 066h ; 0x05f0
        DB 089h, 046h, 0f8h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 048h, 066h, 089h, 046h, 0f4h, 066h ; 0x0600
        DB 083h, 07eh, 0f8h, 000h, 00fh, 084h, 0a9h, 001h, 066h, 083h, 07eh, 0f4h, 000h, 00fh, 084h, 0a0h ; 0x0610
        DB 001h, 080h, 07eh, 0fdh, 000h, 074h, 00bh, 080h, 07eh, 0fch, 000h, 074h, 005h, 0b8h, 001h, 000h ; 0x0620
        DB 0ebh, 002h, 033h, 0c0h, 050h, 066h, 08bh, 046h, 0f4h, 066h, 03bh, 046h, 0f8h, 075h, 005h, 0b8h ; 0x0630
        DB 001h, 000h, 0ebh, 002h, 033h, 0c0h, 05ah, 03ah, 0d0h, 074h, 024h, 080h, 07eh, 0fdh, 000h, 074h ; 0x0640
        DB 00bh, 080h, 07eh, 0fch, 000h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 01eh ; 0x0650
        DB 068h, 042h, 02ch, 01eh, 068h, 026h, 02ch    ; 0x0660
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x0667 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 066h                      ; 0x066c
        DB 08bh, 046h, 0f4h, 066h, 03bh, 046h, 0f8h, 075h, 007h, 00eh, 0e8h, 00ch, 0ffh, 0e9h, 00ah, 001h ; 0x0670; e8 -> 0x0589 intra-cell
        DB 08ah, 046h, 0fdh, 0b4h, 000h, 050h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 04ch, 066h, 03bh ; 0x0680
        DB 006h, 048h, 02bh, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 05ah, 03bh, 0d0h, 074h ; 0x0690
        DB 016h, 08ah, 046h, 0fdh, 0b4h, 000h, 050h, 01eh, 068h, 074h, 02ch, 01eh, 068h, 052h, 02ch ; 0x06a0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x06af 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 010h, 066h ; 0x06b4
        DB 0c1h, 0e0h, 003h, 066h, 083h, 0c0h, 01fh, 066h, 0bbh, 020h, 000h, 000h, 000h, 066h, 099h, 066h ; 0x06c0
        DB 0f7h, 0fbh, 066h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0afh, 047h, 00ch, 0c4h ; 0x06d0
        DB 05eh, 006h, 066h, 026h, 003h, 047h, 04ch, 066h, 03bh, 006h, 04ch, 02bh, 075h, 005h, 0b8h, 001h ; 0x06e0
        DB 000h, 0ebh, 002h, 033h, 0c0h, 08ah, 056h, 0fch, 0b6h, 000h, 03bh, 0c2h, 074h, 016h, 08ah, 046h ; 0x06f0
        DB 0fch, 0b4h, 000h, 050h, 01eh, 068h, 0a6h, 02ch, 01eh, 068h, 084h, 02ch ; 0x0700
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x070c 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 080h, 07eh, 0fdh, 000h, 074h, 022h, 0c4h, 05eh, 0f4h, 066h, 026h, 08bh ; 0x0711
        DB 047h, 04ch, 066h, 03bh, 006h, 048h, 02bh, 07dh, 005h, 0c6h, 006h, 050h, 02bh, 000h, 0c4h, 05eh ; 0x0720
        DB 0f4h, 066h, 026h, 08bh, 047h, 04ch, 066h, 0a3h, 048h, 02bh, 0ebh, 04eh, 080h, 07eh, 0fch, 000h ; 0x0730
        DB 074h, 048h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 04ch, 066h, 03bh, 006h, 04ch, 02bh, 07eh ; 0x0740
        DB 005h, 0c6h, 006h, 050h, 02bh, 000h, 0c4h, 05eh, 0f8h, 066h, 026h, 08bh, 047h, 010h, 066h, 0c1h ; 0x0750
        DB 0e0h, 003h, 066h, 083h, 0c0h, 01fh, 066h, 0bbh, 020h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h ; 0x0760
        DB 0fbh, 066h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 0f8h, 066h, 026h, 00fh, 0afh, 047h, 00ch, 0c4h, 05eh ; 0x0770
        DB 0f8h, 066h, 026h, 003h, 047h, 04ch, 066h, 0a3h, 04ch, 02bh, 0c4h, 05eh, 0f4h, 066h, 08bh, 046h ; 0x0780
        DB 0f8h, 066h, 026h, 089h, 047h, 044h, 0c4h, 05eh, 0f8h, 066h, 08bh, 046h, 0f4h, 066h, 026h, 089h ; 0x0790
        DB 047h, 048h, 0c4h, 05eh, 006h, 066h, 033h, 0c0h, 066h, 026h, 089h, 047h, 048h, 0c4h, 05eh, 006h ; 0x07a0
        DB 066h, 026h, 089h, 047h, 044h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 04ch, 0ffh, 0ffh, 0ffh ; 0x07b0
        DB 0ffh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x07c0
FN07c8:
@Op31_07c8$qnv:                          ; = FN07C8 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x07c8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x07d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x07d4 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 096h, 088h, 000h, 074h    ; 0x07d9
        DB 025h, 08ch, 0d8h, 039h, 006h, 098h, 088h, 075h, 008h, 081h, 03eh, 096h, 088h, 04eh, 088h, 074h ; 0x07e0
        DB 015h, 0ffh, 036h, 098h, 088h, 0ffh, 036h, 096h, 088h, 00eh, 0e8h, 0b1h, 0fdh, 083h, 0c4h, 004h ; 0x07f0; e8 -> 0x05ae intra-cell
        DB 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x0800
FN080c:
@Op31_080c$qnv:                          ; = FN080C (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x080c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0810
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0818 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ch, 0d8h, 039h                            ; 0x081d
        DB 006h, 094h, 088h, 075h, 008h, 081h, 03eh, 092h, 088h, 04eh, 088h, 074h, 015h, 0ffh, 036h, 094h ; 0x0820
        DB 088h, 0ffh, 036h, 092h, 088h, 00eh, 0e8h, 075h, 0fdh, 083h, 0c4h, 004h, 0b0h, 001h, 01fh, 05dh ; 0x0830; e8 -> 0x05ae intra-cell
        DB 04dh, 0cbh, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x0840
FN0848:
@Op31_0848$qnv:                          ; = FN0848 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0848
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0850
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0854 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0859
FN085d:
@Op31_085d$qnv:                          ; = FN085D (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x085d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0860
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0869 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh                                  ; 0x086e
        DB 006h, 026h, 080h, 07fh, 002h, 001h, 075h, 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x0870; e8 -> 0x05ae intra-cell
        DB 02ch, 0fdh, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 002h, 001h, 075h, 00dh, 0ffh ; 0x0880
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0afh, 0ffh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x0890; e8 -> 0x0848 intra-cell
FN08a0:
@Op31_08a0$qnv:                          ; = FN08A0 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x08a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x08ac 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ebh, 000h, 00eh, 0e8h, 011h, 0ffh, 00ah, 0c0h, 075h, 0f8h, 00eh, 0e8h, 0cah, 0fch, 01fh ; 0x08b1; e8 -> 0x07c8 intra-cell; e8 -> 0x0589 intra-cell
        DB 05dh, 04dh, 0cbh                            ; 0x08c0
FN08c3:
@Op31_08c3$qnv:                          ; = FN08C3 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x08c3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x08cf 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 03bh, 006h, 03ch, 02bh, 07dh, 017h, 0ebh ; 0x08d4
        DB 004h, 00eh, 0e8h, 0e3h, 0feh, 080h, 03eh, 050h, 02bh, 000h, 075h, 0f5h, 066h, 0a1h, 04ch, 02bh ; 0x08e0; e8 -> 0x07c8 intra-cell
        DB 066h, 03bh, 046h, 006h, 07fh, 0ebh, 066h, 083h, 03eh, 038h, 02bh, 000h, 075h, 015h, 066h, 0ffh ; 0x08f0
        DB 076h, 006h                                  ; 0x0900
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x0902 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 089h, 016h, 03ah, 02bh, 0a3h, 038h ; 0x0907
        DB 02bh, 0ebh, 059h, 0ffh, 036h, 03ah, 02bh, 0ffh, 036h, 038h, 02bh ; 0x0910
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x091b 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0ffh, 076h, 006h, 0ffh, 036h, 03ah, 02bh, 0ffh, 036h, 038h, 02bh ; 0x0920
        CALL    FAR PTR @Op37_0e6c$qnv                 ; 0x092f 9a +st3 -> (37,0x0e6c) EMITTED
        DB 083h, 0c4h, 008h, 066h, 083h, 03eh, 044h, 02bh, 000h, 07eh, 010h, 0ffh ; 0x0934
        DB 036h, 03ah, 02bh, 0ffh, 036h, 038h, 02bh    ; 0x0940
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x0947 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0ffh                      ; 0x094c
        DB 036h, 03ah, 02bh, 0ffh, 036h, 038h, 02bh    ; 0x0950
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x0957 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h                      ; 0x095c
        DB 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 089h, 046h, 006h, 066h, 083h, 03eh, 038h ; 0x0960
        DB 02bh, 000h, 074h, 00ah, 066h, 08bh, 046h, 006h, 066h, 0a3h, 03ch, 02bh, 0ebh, 009h, 066h, 0c7h ; 0x0970
        DB 006h, 03ch, 02bh, 000h, 000h, 000h, 000h, 08bh, 016h, 03eh, 02bh, 0a1h, 03ch, 02bh, 01fh, 05dh ; 0x0980
        DB 04dh, 0cbh                                  ; 0x0990
FN0992:
@Op31_0992$qnv:                          ; = FN0992 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0992
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x099e 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 038h, 02bh, 000h, 074h, 019h, 0ffh, 036h, 03ah, 02bh, 0ffh ; 0x09a3
        DB 036h, 038h, 02bh                            ; 0x09b0
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x09b3 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0c7h, 006h, 038h, 02bh ; 0x09b8
        DB 000h, 000h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x09c0
FN09c8:
@Op31_09c8$qnv:                          ; = FN09C8 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x09c8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x09d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x09d4 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 0a3h, 040h    ; 0x09d9
        DB 02bh, 066h, 0ffh, 076h, 006h, 00eh, 0e8h, 0dah, 0feh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x09e0; e8 -> 0x08c3 intra-cell
FN09f0:
@Op31_09f0$qnv:                          ; = FN09F0 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x09f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x09fc 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 006h, 00eh, 0e8h, 0bah, 0feh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x0a01; e8 -> 0x08c3 intra-cell
FN0a10:
@Op31_0a10$qnv:                          ; = FN0A10 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0a10
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a1c 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 036h, 040h, 02bh, 00eh, 0e8h, 099h, 0feh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh ; 0x0a21; e8 -> 0x08c3 intra-cell
        DB 0cbh                                        ; 0x0a30
FN0a31:
@Op31_0a31$qnv:                          ; = FN0A31 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0a31
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a3d 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 006h, 00eh, 0e8h, 07eh, 0ffh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh ; 0x0a42; e8 -> 0x09c8 intra-cell
        DB 0cbh                                        ; 0x0a50

SEG31C  ENDS
        END
