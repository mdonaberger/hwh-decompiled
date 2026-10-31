; UA531FE6.ASM - UNLOCK.EXE ord-31 cell [0x1a53,0x1fe6) (1427 B of 27282; seg 31 gid 0x10f0, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 b2d9ec915a6133a3311b082f5367117c fixups 33 span 1427 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x245, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x80 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x88 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); BYTE SEGDEF at the 0x1a53 start; mints 5 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   __AHSHIFT:FAR

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op1_32f7$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op21_03ab$qnv:FAR
        EXTRN   @Op21_15b0$qnv:FAR
        EXTRN   @Op21_16cf$qnv:FAR
        EXTRN   @Op21_1745$qnv:FAR
        EXTRN   @Op22_03b1$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op22_06fa$qnv:FAR
        EXTRN   @Op25_1450$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR
        EXTRN   @Op37_0e6c$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op37_0fe6$qnv:FAR
        EXTRN   @Op37_103c$qnv:FAR
        EXTRN   @Op8_0167$qnv:FAR
        EXTRN   @Op8_022a$qnv:FAR

        PUBLIC  @Op31_1a53$qnv
        PUBLIC  @Op31_1bac$qnv
        PUBLIC  @Op31_1bcb$qnv
        PUBLIC  @Op31_1c11$qnv
        PUBLIC  @Op31_1c65$qnv

SEG31C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN1a53:
@Op31_1a53$qnv:                          ; = FN1A53 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00eh, 000h ; 0x1a53
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 090h, 00fh, 083h, 0c4h, 002h ; 0x1a65
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 00fh, 084h, 026h, 001h, 0c4h ; 0x1a70
        DB 05eh, 0fah, 026h, 0f6h, 047h, 053h, 001h, 074h, 00dh, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh ; 0x1a80
        DB 040h, 000h, 00fh, 085h, 00fh, 001h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 044h, 000h, 075h ; 0x1a90
        DB 00dh, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 00fh, 084h, 0efh, 000h, 066h, 0c7h ; 0x1aa0
        DB 046h, 0f6h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 0fah, 026h, 08ah, 047h, 052h, 088h, 046h, 0f5h ; 0x1ab0
        DB 0c4h, 05eh, 0fah, 026h, 0c6h, 047h, 052h, 001h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 044h ; 0x1ac0
        DB 000h, 074h, 02dh, 06ah, 000h, 016h, 08dh, 046h, 0f6h, 050h, 066h, 06ah, 000h, 0ffh, 076h, 0fch ; 0x1ad0
        DB 0ffh, 076h, 0fah, 00eh, 0e8h, 019h, 0f4h, 083h, 0c4h, 00eh, 066h, 083h, 07eh, 0f6h, 000h, 074h ; 0x1ae0
        DB 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 06fh, 0eah, 083h, 0c4h, 004h, 0ebh, 062h ; 0x1af0
        DB 0c4h, 05eh, 0fah, 066h, 026h, 00fh, 0bfh, 047h, 050h, 0c4h, 05eh, 0fah, 066h, 026h, 00fh, 0afh ; 0x1b00
        DB 047h, 00ch, 066h, 089h, 046h, 0f0h, 066h, 0ffh, 076h, 0f0h ; 0x1b10
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x1b1a 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h                                        ; 0x1b1f
        DB 0c4h, 004h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 033h, 0ffh ; 0x1b20
        DB 076h, 0f8h, 0ffh, 076h, 0f6h                ; 0x1b30
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x1b35 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0f6h          ; 0x1b3a
        DB 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 042h ; 0x1b40
        DB 0f3h, 083h, 0c4h, 008h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x1b50
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x1b5a 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h                                        ; 0x1b5f
        DB 0c4h, 004h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 02ah, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh ; 0x1b60
        DB 040h, 000h, 074h, 013h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x1b70
        CALL    FAR PTR @Op25_1450$qnv                 ; 0x1b7f 9a +st3 -> (25,0x1450) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0fah, 066h, 08bh, 046h, 0f6h, 066h, 026h ; 0x1b84
        DB 089h, 047h, 040h, 0c4h, 05eh, 0fah, 08ah, 046h, 0f5h, 026h, 088h, 047h, 052h, 0c4h, 05eh, 0fah ; 0x1b90
        DB 026h, 080h, 04fh, 053h, 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1ba0
FN1bac:
@Op31_1bac$qnv:                          ; = FN1BAC (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x1bac
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1bb0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0166 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h                            ; 0x1bbd
        DB 00eh, 0e8h, 08fh, 0feh, 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh ; 0x1bc0; e8 -> 0x1a53 intra-cell
FN1bcb:
@Op31_1bcb$qnv:                          ; = FN1BCB (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x1bcb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1bd0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0186 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h                            ; 0x1bdd
        DB 090h, 00eh, 0e8h, 018h, 00eh, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h ; 0x1be0
        DB 07eh, 0fah, 000h, 074h, 015h, 08ah, 046h, 008h, 025h, 001h, 000h, 0c4h, 05eh, 0fah, 026h, 080h ; 0x1bf0
        DB 067h, 053h, 0fbh, 0c0h, 0e0h, 002h, 026h, 008h, 047h, 053h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1c00
        DB 0cbh                                        ; 0x1c10
FN1c11:
@Op31_1c11$qnv:                          ; = FN1C11 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1c11
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01cc 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 006h, 081h, 0feh, 08bh, 03ch, 07fh, 011h, 056h ; 0x1c23
        CALL    FAR PTR @Op21_03ab$qnv                 ; 0x1c2e 9a +st3 -> (21,0x03ab) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ebh, 019h, 056h, 01eh ; 0x1c33
        DB 068h, 0a6h, 026h, 01eh, 068h, 068h, 026h    ; 0x1c40
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x1c47 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 066h                      ; 0x1c4c
        DB 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h ; 0x1c50
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x1c60
FN1c65:
@Op31_1c65$qnv:                          ; = FN1C65 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x1c65
        DB 042h, 000h                                  ; 0x1c70
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0220 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h                                  ; 0x1c77
        CALL    FAR PTR @Op21_16cf$qnv                 ; 0x1c79 9a +st3 -> (21,0x16cf) EMITTED
        DB 089h, 046h                                  ; 0x1c7e
        DB 0ech, 0ffh, 036h, 062h, 008h                ; 0x1c80
        CALL    FAR PTR @Op21_1745$qnv                 ; 0x1c85 9a +st3 -> (21,0x1745) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h          ; 0x1c8a
        DB 026h, 08bh, 03fh, 0c4h, 05eh, 006h, 026h, 0f6h, 047h, 053h, 001h, 075h, 00eh, 0ffh, 076h, 008h ; 0x1c90
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 05dh, 017h, 083h, 0c4h, 004h, 057h, 00eh, 0e8h, 061h, 0ffh ; 0x1ca0; e8 -> 0x1c11 intra-cell
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 00fh, 084h ; 0x1cb0
        DB 0a8h, 002h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 08ah, 047h, 00ah, 098h, 03dh, 001h, 000h ; 0x1cc0
        DB 00fh, 085h, 0d2h, 000h, 066h, 08bh, 046h, 0fah, 066h, 089h, 046h, 0e8h, 0c4h, 05eh, 006h, 066h ; 0x1cd0
        DB 026h, 083h, 07fh, 008h, 000h, 00fh, 085h, 097h, 000h, 0c4h, 05eh, 0e8h, 026h, 0c4h, 01fh, 066h ; 0x1ce0
        DB 026h, 08bh, 047h, 028h, 066h, 083h, 0c0h, 00ah, 066h, 050h ; 0x1cf0
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x1cfa 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h                                        ; 0x1cff
        DB 0c4h, 004h, 089h, 056h, 0e6h, 089h, 046h, 0e4h, 066h, 083h, 07eh, 0e4h, 000h, 074h, 071h, 0c4h ; 0x1d00
        DB 05eh, 0e4h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 0c4h, 05eh, 0e8h, 026h, 08bh, 007h, 005h ; 0x1d10
        DB 010h, 000h, 026h, 0ffh, 077h, 002h, 050h, 0b9h, 00ah, 000h ; 0x1d20
        CALL    FAR PTR @Op1_480f$qnv             ; 0x02d8 9a +st3 -> (1,0x480f) X2942
        DB 0c4h                                        ; 0x1d2f
        DB 05eh, 0e8h, 026h, 0c4h, 01fh, 066h, 026h, 0ffh, 077h, 028h, 0c4h, 05eh, 0e4h, 026h, 08bh, 007h ; 0x1d30
        DB 005h, 00ah, 000h, 026h, 0ffh, 077h, 002h, 050h, 0c4h, 05eh, 0e8h, 006h, 0c4h, 076h, 0e8h, 026h ; 0x1d40
        DB 0c4h, 034h, 026h, 08bh, 044h, 026h, 026h, 08bh, 054h, 024h, 007h, 026h, 003h, 017h, 015h, 000h ; 0x1d50
        DB 000h, 0b9h                             ; 0x1d60
        DB      0ffh, 0ffh                     ; 0x030f +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h, 026h, 003h, 047h, 002h, 050h, 052h  ; 0x1d64
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x1d6c 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0e4h, 066h, 026h, 089h, 047h, 008h ; 0x1d71
        DB 0c4h, 05eh, 0e8h, 026h, 0c4h, 01fh, 066h, 026h, 08bh, 047h, 01ch, 0c4h, 05eh, 0e8h, 026h, 0c4h ; 0x1d80
        DB 01fh, 066h, 026h, 003h, 047h, 020h, 066h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x1d90
        CALL    FAR PTR @Op37_0e6c$qnv                 ; 0x1d9e 9a +st3 -> (37,0x0e6c) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 006h ; 0x1da3
        DB 0c1h, 0e0h, 003h, 005h, 01fh, 000h, 0bbh, 020h, 000h, 099h, 0f7h, 0fbh, 0c1h, 0e0h, 002h, 0c4h ; 0x1db0
        DB 05eh, 006h, 026h, 089h, 047h, 050h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 066h, 026h, 08bh, 047h ; 0x1dc0
        DB 004h, 066h, 089h, 046h, 0f2h, 066h, 00fh, 0bfh, 046h, 0f4h, 0c4h, 05eh, 006h, 066h, 026h, 089h ; 0x1dd0
        DB 047h, 010h, 066h, 00fh, 0bfh, 046h, 0f2h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 00ch, 0c4h ; 0x1de0
        DB 05eh, 006h, 026h, 0f6h, 047h, 053h, 002h, 074h, 02ch, 08bh, 046h, 0f4h, 0f7h, 0d8h, 099h, 02bh ; 0x1df0
        DB 0c2h, 0d1h, 0f8h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 016h, 08bh, 046h, 0f2h, 0f7h, 0d8h, 099h ; 0x1e00
        DB 02bh, 0c2h, 0d1h, 0f8h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 014h, 0c4h, 05eh, 006h, 026h, 080h ; 0x1e10
        DB 067h, 053h, 0fdh, 0ebh, 026h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 066h, 026h, 08bh, 007h, 066h ; 0x1e20
        DB 089h, 046h, 0eeh, 083h, 07eh, 0eeh, 000h, 075h, 006h, 083h, 07eh, 0f0h, 000h, 074h, 00ch, 0c4h ; 0x1e30
        DB 05eh, 006h, 066h, 08bh, 046h, 0eeh, 066h, 026h, 089h, 047h, 014h, 0c4h, 05eh, 006h, 026h, 0f6h ; 0x1e40
        DB 047h, 053h, 001h, 075h, 00fh, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 047h ; 0x1e50
        DB 040h, 0e9h, 004h, 001h, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 050h, 0c4h, 05eh, 0fah ; 0x1e60
        DB 026h, 0c4h, 01fh, 066h, 026h, 00fh, 0bfh, 057h, 004h, 066h, 00fh, 0afh, 0c2h, 066h, 089h, 046h ; 0x1e70
        DB 0f6h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 02ch, 0c4h, 05eh, 006h, 026h ; 0x1e80
        DB 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h    ; 0x1e90
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x1e97 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 066h                      ; 0x1e9c
        DB 0ffh, 076h, 0f6h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x1ea0
        CALL    FAR PTR @Op22_03b1$qnv                 ; 0x1eae 9a +st3 -> (22,0x03b1) EMITTED
        DB 083h, 0c4h, 008h, 0ebh, 02ah, 066h, 0ffh, 076h, 0f6h ; 0x1eb3
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x1ebc 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 042h, 026h, 089h, 047h, 040h, 0c4h ; 0x1ec1
        DB 05eh, 006h, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x1ed0
        CALL    FAR PTR @Op8_022a$qnv             ; 0x0488 9a +st3 -> (8,0x022a) X2942
        DB 083h                                        ; 0x1edf
        DB 0c4h, 004h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x1ee0
        CALL    FAR PTR @Op22_06fa$qnv            ; 0x0496 9a +st3 -> (22,0x06fa) X2942
        DB 083h, 0c4h, 004h                            ; 0x1eed
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x1ef0
        CALL    FAR PTR @Op22_06fa$qnv            ; 0x04a9 9a +st3 -> (22,0x06fa) X2942
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 040h, 026h, 0ffh, 077h, 002h, 026h, 0ffh ; 0x1f00
        DB 037h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x1f10
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x1f1c 9a +st3 -> (37,0x0e33) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh ; 0x1f21
        DB 076h, 006h, 00eh, 0e8h, 060h, 0eeh, 083h, 0c4h, 010h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 042h ; 0x1f30
        DB 026h, 0ffh, 077h, 040h                      ; 0x1f40
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x1f44 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0fch, 0ffh    ; 0x1f49
        DB 076h, 0fah                                  ; 0x1f50
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x1f52 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x1f57
        CALL    FAR PTR @Op25_1450$qnv                 ; 0x1f60 9a +st3 -> (25,0x1450) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 068h, 0c4h, 05eh, 006h, 026h, 080h, 07fh ; 0x1f65
        DB 002h, 002h, 074h, 05eh, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 040h, 000h, 000h, 000h, 000h ; 0x1f70
        DB 0c4h, 05eh, 006h, 066h, 033h, 0c0h, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 066h, 026h ; 0x1f80
        DB 089h, 047h, 010h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 050h ; 0x1f90
        CALL    FAR PTR @Op21_15b0$qnv                 ; 0x1f9a 9a +st3 -> (21,0x15b0) EMITTED
        DB 03dh                                        ; 0x1f9f
        DB 040h, 0ffh, 074h, 02eh                      ; 0x1fa0
        CALL    FAR PTR @Op21_15b0$qnv                 ; 0x1fa4 9a +st3 -> (21,0x15b0) EMITTED
        DB 08bh, 0f0h, 00bh, 0f6h, 074h, 023h, 057h    ; 0x1fa9
        DB 01eh, 068h, 0b6h, 026h, 016h, 08dh, 046h, 0bch, 050h ; 0x1fb0
        CALL    FAR PTR @Op1_32f7$qnv             ; 0x0567 9a +st3 -> (1,0x32f7) X2942
        DB 083h, 0c4h                                  ; 0x1fbe
        DB 00ah, 016h, 08dh, 046h, 0bch, 050h, 066h, 06ah, 000h, 056h ; 0x1fc0
        CALL    FAR PTR @Op8_0167$qnv             ; 0x0578 9a +st3 -> (8,0x0167) X2942
        DB 083h                                        ; 0x1fcf
        DB 0c4h, 00ah, 0ffh, 076h, 0ech                ; 0x1fd0
        CALL    FAR PTR @Op21_1745$qnv                 ; 0x1fd5 9a +st3 -> (21,0x1745) EMITTED
        DB 083h, 0c4h, 002h, 05fh, 05eh, 08dh          ; 0x1fda
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x1fe0

; DEBT rows:
;   0x1d62 st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)

SEG31C  ENDS
        END
