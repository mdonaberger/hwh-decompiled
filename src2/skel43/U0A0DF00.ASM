; U0A0DF00.ASM - UNLOCK.EXE ord-31 cell [0x0a0d,0x0f00) (1267 B of 27282; seg 31 gid 0x10f0, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 94b8838f0f6a91b41d8483ebd832d90a fixups 22 span 1267 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x245, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x80 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x88 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); BYTE SEGDEF at the 0x0a0d start; mints 12 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   __AHSHIFT:FAR

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op23_1036$qnv:FAR
        EXTRN   @Op27_103d$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op37_0fe6$qnv:FAR
        EXTRN   @Op8_022a$qnv:FAR

        PUBLIC  @Op31_0a0d$qnv
        PUBLIC  @Op31_0af8$qnv
        PUBLIC  @Op31_0b51$qnv
        PUBLIC  @Op31_0b8b$qnv
        PUBLIC  @Op31_0bd1$qnv
        PUBLIC  @Op31_0c0e$qnv
        PUBLIC  @Op31_0c74$qnv
        PUBLIC  @Op31_0c8d$qnv
        PUBLIC  @Op31_0cca$qnv
        PUBLIC  @Op31_0d11$qnv
        PUBLIC  @Op31_0d96$qnv
        PUBLIC  @Op31_0e93$qnv

SEG31C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN0a0d:
@Op31_0a0d$qnv:                          ; = FN0A0D (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x0a0d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0a10
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 066h                                        ; 0x0a1f
        DB 08bh, 046h, 006h, 066h, 03bh, 006h, 028h, 024h, 07eh, 034h, 066h, 081h, 07eh, 006h, 000h, 000h ; 0x0a20
        DB 010h, 000h, 07fh, 01fh, 066h, 0a1h, 028h, 024h, 066h, 089h, 046h, 0f6h, 066h, 0ffh, 076h, 006h ; 0x0a30
        DB 00eh, 0e8h, 068h, 0ffh, 083h, 0c4h, 004h, 066h, 0a1h, 028h, 024h, 066h, 03bh, 046h, 0f6h, 07eh ; 0x0a40
        DB 002h, 0ebh, 0cch, 066h, 0c7h, 046h, 0fah, 0ffh, 0ffh, 0ffh, 0ffh, 0e9h, 08dh, 000h, 080h, 03eh ; 0x0a50
        DB 03ch, 024h, 000h, 074h, 037h, 066h, 0a1h, 038h, 024h, 066h, 003h, 046h, 006h, 066h, 03bh, 006h ; 0x0a60
        DB 034h, 024h, 07fh, 002h, 0ebh, 047h, 066h, 0a1h, 038h, 024h, 066h, 003h, 046h, 006h, 066h, 03bh ; 0x0a70
        DB 006h, 028h, 024h, 07eh, 011h, 066h, 08bh, 046h, 006h, 066h, 03bh, 006h, 034h, 024h, 07fh, 006h ; 0x0a80
        DB 00eh, 0e8h, 034h, 0fdh, 0ebh, 004h, 00eh, 0e8h, 0eah, 0fch, 0ebh, 01fh, 066h, 0a1h, 038h, 024h ; 0x0a90
        DB 066h, 003h, 046h, 006h, 066h, 03bh, 006h, 028h, 024h, 07fh, 002h, 0ebh, 010h, 066h, 0c7h, 006h ; 0x0aa0
        DB 038h, 024h, 000h, 000h, 000h, 000h, 0c6h, 006h, 03ch, 024h, 001h, 0ebh, 0a1h, 066h, 0a1h, 038h ; 0x0ab0
        DB 024h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 006h, 066h, 001h, 006h, 038h, 024h, 066h, 0a1h ; 0x0ac0
        DB 038h, 024h, 066h, 03bh, 006h, 028h, 024h, 07eh, 012h, 06ah, 000h, 01eh, 068h, 0c0h, 025h, 01eh ; 0x0ad0
        DB 068h, 0a2h, 025h                            ; 0x0ae0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x0ae3 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 056h, 0fch, 08bh, 046h ; 0x0ae8
        DB 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0af0
FN0af8:
@Op31_0af8$qnv:                          ; = FN0AF8 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0af8
        DB 08eh, 0d8h, 0b8h, 008h, 000h                ; 0x0b00
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00f9 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 0a1h, 07ah, 07fh, 066h, 089h          ; 0x0b0a
        DB 046h, 0fah, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 036h, 07fh, 0c4h, 05eh, 0fah, 066h, 08bh, 046h ; 0x0b10
        DB 006h, 066h, 026h, 089h, 047h, 048h, 0c4h, 05eh, 0f6h, 066h, 08bh, 046h, 006h, 066h, 026h, 089h ; 0x0b20
        DB 047h, 044h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 047h, 044h, 0c4h, 05eh ; 0x0b30
        DB 006h, 066h, 08bh, 046h, 0f6h, 066h, 026h, 089h, 047h, 048h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0b40
        DB 0cbh                                        ; 0x0b50
FN0b51:
@Op31_0b51$qnv:                          ; = FN0B51 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0b51
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0151 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 03eh, 024h, 024h, 000h, 074h, 018h, 066h, 083h, 03eh, 030h, 024h, 000h ; 0x0b62
        DB 075h, 010h, 0ffh, 036h, 026h, 024h, 0ffh, 036h, 024h, 024h ; 0x0b70
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x0b7a 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h                                        ; 0x0b7f
        DB 0c4h, 004h, 066h, 0ffh, 006h, 030h, 024h, 01fh, 05dh, 04dh, 0cbh ; 0x0b80
FN0b8b:
@Op31_0b8b$qnv:                          ; = FN0B8B (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x0b8b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0b90
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x018b 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 0ffh, 00eh, 030h                      ; 0x0b9c
        DB 024h, 066h, 083h, 03eh, 024h, 024h, 000h, 074h, 018h, 066h, 083h, 03eh, 030h, 024h, 000h, 075h ; 0x0ba0
        DB 010h, 0ffh, 036h, 026h, 024h, 0ffh, 036h, 024h, 024h ; 0x0bb0
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x0bb9 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h                                  ; 0x0bbe
        DB 004h, 066h, 083h, 03eh, 030h, 024h, 000h, 075h, 004h, 00eh, 0e8h, 0ffh, 0fdh, 01fh, 05dh, 04dh ; 0x0bc0
        DB 0cbh                                        ; 0x0bd0
FN0bd1:
@Op31_0bd1$qnv:                          ; = FN0BD1 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0bd1
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01d1 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 08bh, 046h, 006h, 066h, 03bh, 006h, 028h, 024h, 07eh, 00bh, 066h, 0ffh, 076h ; 0x0be2
        DB 006h, 00eh, 0e8h, 0b7h, 0fdh, 083h, 0c4h, 004h, 066h, 08bh, 046h, 006h, 066h, 03bh, 006h, 028h ; 0x0bf0
        DB 024h, 07fh, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x0c00
FN0c0e:
@Op31_0c0e$qnv:                          ; = FN0C0E (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x0c0e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0c10
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x020e 9a +st3 -> (1,0x41cb) X2942
        DB 08bh                                        ; 0x0c1f
        DB 046h, 006h, 0c1h, 0e0h, 003h, 005h, 01fh, 000h, 0bbh, 020h, 000h, 099h, 0f7h, 0fbh, 0c1h, 0e0h ; 0x0c20
        DB 002h, 066h, 098h, 066h, 00fh, 0bfh, 056h, 008h, 066h, 00fh, 0afh, 0c2h, 0c4h, 05eh, 00ah, 066h ; 0x0c30
        DB 026h, 089h, 007h, 0c4h, 05eh, 00ah, 066h, 026h, 0ffh, 037h, 00eh, 0e8h, 083h, 0ffh, 083h, 0c4h ; 0x0c40; e8 -> 0x0bd1 intra-cell
        DB 004h, 00ah, 0c0h, 074h, 017h, 00eh, 0e8h, 003h, 0fch, 00eh, 0e8h, 0f4h, 0feh, 0c4h, 01eh, 024h ; 0x0c50; e8 -> 0x0b51 intra-cell
        DB 024h, 026h, 08bh, 057h, 002h, 026h, 08bh, 007h, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h ; 0x0c60
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0c70
FN0c74:
@Op31_0c74$qnv:                          ; = FN0C74 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0c74
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0274 9a +st3 -> (1,0x41cb) X2942
        DB 00eh, 0e8h, 002h, 0ffh, 01fh, 05dh, 04dh, 0cbh ; 0x0c85; e8 -> 0x0b8b intra-cell
FN0c8d:
@Op31_0c8d$qnv:                          ; = FN0C8D (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x0c8d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0c90
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x028e 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh                                        ; 0x0c9f
        DB 076h, 006h, 090h, 00eh, 0e8h, 0edh, 01ch, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x0ca0
        DB 066h, 083h, 07eh, 0fah, 000h, 074h, 00ch, 0c4h, 05eh, 0fah, 066h, 08bh, 046h, 008h, 066h, 026h ; 0x0cb0
        DB 089h, 047h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0cc0
FN0cca:
@Op31_0cca$qnv:                          ; = FN0CCA (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x0cca
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h    ; 0x0cd0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02cb 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 090h                      ; 0x0cdc
        DB 00eh, 0e8h, 0b0h, 01ch, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh ; 0x0ce0
        DB 0fah, 000h, 074h, 012h, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 006h, 026h, 08bh, 047h, 004h, 08dh ; 0x0cf0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0d00
        DB 0cbh                                        ; 0x0d10
FN0d11:
@Op31_0d11$qnv:                          ; = FN0D11 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0d11
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0312 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 008h, 000h, 075h, 061h, 033h, 0c0h ; 0x0d23
        DB 089h, 046h, 0f6h, 089h, 046h, 0f8h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 010h, 089h, 046h, 0fch ; 0x0d30
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00ch, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 081h, 03fh ; 0x0d40
        DB 08bh, 03ch, 07fh, 016h, 0c4h, 05eh, 006h, 026h, 0ffh, 037h, 01eh, 068h, 003h, 026h, 01eh, 068h ; 0x0d50
        DB 0d1h, 025h                                  ; 0x0d60
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x0d62 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x0d67
        DB 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0d70
        CALL    FAR PTR @Op27_103d$qnv                 ; 0x0d7c 9a +st3 -> (27,0x103d) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h, 08dh ; 0x0d81
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x0d90
FN0d96:
@Op31_0d96$qnv:                          ; = FN0D96 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0d96
        DB 0b8h, 020h, 000h                            ; 0x0da0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0397 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 080h ; 0x0da8
        DB 07fh, 00ah, 000h, 075h, 00fh, 0c4h, 05eh, 00ah, 026h, 08bh, 057h, 002h, 026h, 08bh, 007h, 005h ; 0x0db0
        DB 00ch, 000h, 0ebh, 014h, 0c4h, 05eh, 00ah, 026h, 08bh, 057h, 002h, 026h, 08bh, 007h, 0c4h, 05eh ; 0x0dc0
        DB 00ah, 026h, 0c4h, 01fh, 026h, 003h, 047h, 01ch, 089h, 056h, 0e8h, 089h, 046h, 0e6h, 0c4h, 05eh ; 0x0dd0
        DB 00ah, 026h, 0c4h, 01fh, 026h, 080h, 07fh, 00ah, 000h, 075h, 016h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x0de0
        DB 00ah                                        ; 0x0df0
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x0df1 9a +st3 -> (37,0x0e33) EMITTED
        DB 083h, 0c4h, 004h, 02dh, 00ch, 000h, 083h, 0dah, 000h, 0ebh ; 0x0df6
        DB 00eh, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 08bh, 057h, 022h, 026h, 08bh, 047h, 020h, 003h ; 0x0e00
        DB 046h, 0e6h, 083h, 0d2h, 000h, 0b9h     ; 0x0e10
        DB      0ffh, 0ffh                     ; 0x0409 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e2h, 003h, 056h, 0e8h, 089h, 056h, 0ech  ; 0x0e18
        DB 089h, 046h, 0eah, 066h, 08bh, 046h, 012h, 066h, 089h, 046h, 0eeh, 08bh, 046h, 010h, 08bh, 056h ; 0x0e20
        DB 00eh, 003h, 056h, 0eeh, 015h, 000h, 000h, 0b9h  ; 0x0e30
        DB      0ffh, 0ffh                     ; 0x042b +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h, 003h, 046h, 0f0h, 089h     ; 0x0e3a
        DB 046h, 0f4h, 089h, 056h, 0f2h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 066h, 026h, 00fh, 0beh, 047h ; 0x0e40
        DB 00bh, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 004h, 089h ; 0x0e50
        DB 046h, 0fah, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 050h, 089h, 046h, 0fch, 016h, 08dh, 046h, 0deh ; 0x0e60
        DB 050h                                        ; 0x0e70
        CALL    FAR PTR @Op23_1036$qnv                 ; 0x0e71 9a +st3 -> (23,0x1036) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh ; 0x0e76
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 088h, 0feh, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh ; 0x0e80; e8 -> 0x0d11 intra-cell
        DB 05dh, 04dh, 0cbh                            ; 0x0e90
FN0e93:
@Op31_0e93$qnv:                          ; = FN0E93 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0e93
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0494 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 040h, 066h, 089h, 046h ; 0x0ea5
        DB 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah    ; 0x0eb0
        CALL    FAR PTR @Op8_022a$qnv             ; 0x04ab 9a +st3 -> (8,0x022a) X2942
        DB 083h, 0c4h, 004h, 0c4h                      ; 0x0ebc
        DB 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 050h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 066h, 026h ; 0x0ec0
        DB 00fh, 0bfh, 057h, 004h, 066h, 00fh, 0afh, 0c2h, 066h, 089h, 046h, 0f6h, 0ffh, 076h, 00ch, 0ffh ; 0x0ed0
        DB 076h, 00ah, 066h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh ; 0x0ee0
        DB 076h, 006h, 00eh, 0e8h, 0a0h, 0feh, 083h, 0c4h, 010h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0ef0; e8 -> 0x0d96 intra-cell

; DEBT rows:
;   0x0e38 st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0e16 st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)

SEG31C  ENDS
        END
