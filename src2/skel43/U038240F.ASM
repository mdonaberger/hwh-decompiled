; U038240F.ASM - UNLOCK.EXE ord-5 cell [0x2038,0x240f) (983 B of 15985; seg 5 gid 0x1020, relay band; the U-side chain, correspondence by chain index).
; ; RELAY-SIZE TWIN (re-measured this round, the exe_twin.py law + the
;         relay_scope.py exact alignment): len HH16 15,689 / UNLOCK 15,985
;         (delta -296); fn counts 106/106 EQUAL, span tables PER BINARY
;         (correspondence by chain index); fixup tables 274/278 records;
;         the size difference is a per-ord shift staircase of 6 localized
;         step events -1@0x1427 -1@0x1444 -212@0x17fb +14@0x183a
;         -95@0x18df -1@0x193c; masked non-fixup twin delta 9292 B in
;         [[19, 29], [108, 119], [282, 284], [1628, 1634], [1735, 1737],
;         [1761, 1780], [1795, 1797], [1811, 1813], [1832, 1834], [1864,
;         1866], [1973, 1975], [2740, 2742], [2751, 2753], [2761, 2771],
;         [2786, 2788], [2802, 2804], [2844, 2846], [2855, 2857], [2865,
;         2875], [2890, 2892], [2906, 2908], [2923, 2925], [2949, 2951],
;         [2961, 2969], [3119, 3129], [3141, 3143], [3157, 3159], [3177,
;         3179], [3187, 3189], [3199, 3201], [3316, 3318], [3788, 3790],
;         [3815, 3817], [3836, 3838], [3861, 3863], [3874, 3885], [3927,
;         3929], [3940, 3942], [4053, 4055], [4153, 4155], [4228, 4230],
;         [4242, 4244], [4262, 4264], [4358, 4360], [4782, 4784], [4859,
;         4874], [4885, 4887], [4925, 4927], [4954, 4986], [5000, 5014],
;         [5026, 5032], [5079, 5081], [5149, 6626], [6634, 8584], [8592,
;         9152], [9160, 9389], [9398, 13602], [13610, 13795], [13803,
;         14053], [14061, 15689]] clusters.
; ord-5 SPEC NOTE (the bespoke flag, readout 001-exe-w10bc sec 2): UNLOCK is LONGER by 296 - the U-only ~292-B duplicated block at U[0x17ad,0x18d1) (e9 4b 01 jmp head, 4 live st3 rows (22,1547)x2/(37,2099)/(37,4156); all targets present in H's own ord-5 fixups at 0x640/0x2061/0x15e0 - a duplicated/re-encoded instance, not new logic) rides DB-verbatim in the U-side cells. NO H==U correspondence; per-side spans only.
; H bodies from HH16 bytes, U bodies from UNLOCK bytes (per-side cells, DB-verbatim from each binary's own iso window; EMITTED cross-segment rows carry that side's targets - the EXT43 union covers H u U).
; Segment census: fns 106/106 EQUAL count, span tables per binary (H fn 14,137 B + runs 1,552; U fn 14,144 B + runs 1,841; checksum-true both); fixups 274 H / 278 U; by-stype H st3 274; U st3 278. THE RELAY LAW (readout 003-relay-scope): same function set re-laid-out per binary; per-side cells + the per-binary length-equality gate.
; zone md5 0897f5873aeacc5e11035b67f2e295cc fixups 17 span 983 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x115, (11,*) x6, (17,*) x3, (19,*) x4, (20,*) x4, (21,*) x32, (22,*) x9, (29,*) x5, (31,*) x30, (33,*) x4, (35,*) x19, (36,*) x16, (37,*) x17, (38,*) x12, (4,*) x1, (8,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op5_* set (x30)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG05C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PA2B pad was - between the SEG4C chain's last cell (HC511F3E) and the SEG06C cell (H0000F8); ticket 001-exe-w10bc, the S43PA2B retirement - SEG05C was its only coverage since the W-9 head shrink; DEF ordinal 5 by first appearance); WORD SEGDEF at the 0x2038 start; mints 9 (the relay mint law: every walked fn start of this side; the EXT43 @Op5_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_0e39$qnv:FAR
        EXTRN   @Op31_4dfd$qnv:FAR
        EXTRN   @Op33_0073$qnv:FAR
        EXTRN   @Op36_0c32$qnv:FAR
        EXTRN   @Op36_0de0$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR

        PUBLIC  @Op5_2038$qnv
        PUBLIC  @Op5_2146$qnv
        PUBLIC  @Op5_2194$qnv
        PUBLIC  @Op5_21e2$qnv
        PUBLIC  @Op5_2245$qnv
        PUBLIC  @Op5_22a7$qnv
        PUBLIC  @Op5_2311$qnv
        PUBLIC  @Op5_2399$qnv
        PUBLIC  @Op5_23d2$qnv

SEG05C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG05C

FN2038:
@Op5_2038$qnv:                          ; = FN2038 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x2038
        DB 08eh, 0d8h, 0b8h, 01ah, 000h                ; 0x2040
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2045 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 0f6h, 050h, 0ffh          ; 0x204a
        DB 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h    ; 0x2050
        CALL    FAR PTR @Op20_0e39$qnv                 ; 0x2057 9a +st3 -> (20,0x0e39) EMITTED
        DB 083h, 0c4h, 008h, 016h                      ; 0x205c
        DB 08dh, 046h, 0eeh, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x2060
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x206f 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h, 00ch, 088h, 046h, 0e5h, 016h, 08dh, 046h, 0e6h, 050h, 016h ; 0x2074
        DB 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x2080
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x208a 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h                                        ; 0x208f
        DB 0c4h, 00ch, 088h, 046h, 0e4h, 080h, 07eh, 0e5h, 000h, 074h, 01dh, 080h, 07eh, 0e4h, 000h, 074h ; 0x2090
        DB 017h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0e6h, 050h, 016h, 08dh, 046h, 0eeh ; 0x20a0
        DB 050h                                        ; 0x20b0
        CALL    FAR PTR @Op33_0073$qnv                 ; 0x20b1 9a +st3 -> (33,0x0073) EMITTED
        DB 0ebh, 071h, 080h, 07eh, 0e5h, 000h, 074h, 029h, 0c4h, 05eh ; 0x20b6
        DB 00eh, 08bh, 046h, 0eeh, 026h, 089h, 007h, 0c4h, 05eh, 00eh, 08bh, 046h, 0f0h, 026h, 089h, 047h ; 0x20c0
        DB 002h, 0c4h, 05eh, 00eh, 08bh, 046h, 0f2h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 00eh, 08bh, 046h ; 0x20d0
        DB 0f4h, 026h, 089h, 047h, 006h, 0ebh, 045h, 080h, 07eh, 0e4h, 000h, 074h, 029h, 0c4h, 05eh, 00eh ; 0x20e0
        DB 08bh, 046h, 0e6h, 026h, 089h, 007h, 0c4h, 05eh, 00eh, 08bh, 046h, 0e8h, 026h, 089h, 047h, 002h ; 0x20f0
        DB 0c4h, 05eh, 00eh, 08bh, 046h, 0eah, 026h, 089h, 047h, 004h, 0c4h, 05eh, 00eh, 08bh, 046h, 0ech ; 0x2100
        DB 026h, 089h, 047h, 006h, 0ebh, 016h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 0ffh, 076h ; 0x2110
        DB 010h, 0ffh, 076h, 00eh                      ; 0x2120
        CALL    FAR PTR @Op36_0c32$qnv                 ; 0x2124 9a +st3 -> (36,0x0c32) EMITTED
        DB 083h, 0c4h, 00ch, 080h, 07eh, 0e5h, 000h    ; 0x2129
        DB 075h, 006h, 080h, 07eh, 0e4h, 000h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh ; 0x2130
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x2140
FN2146:
@Op5_2146$qnv:                          ; = FN2146 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x2146
        DB 033h, 0c0h                                  ; 0x2150
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2152 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 022h, 026h, 0ffh ; 0x2157
        DB 077h, 020h                                  ; 0x2160
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x2162 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h ; 0x2167
        DB 047h, 020h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 008h, 061h, 06eh ; 0x2170
        DB 069h, 06dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x2180
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x2188 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x218d
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x2190
FN2194:
@Op5_2194$qnv:                          ; = FN2194 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2194
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x21a0 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 01eh, 030h, 04dh, 066h, 026h, 08bh, 007h, 066h, 03bh, 006h ; 0x21a5
        DB 030h, 04dh, 075h, 00bh, 066h, 0c7h, 006h, 030h, 04dh, 000h, 000h, 000h, 000h, 0ebh, 012h, 01eh ; 0x21b0
        DB 068h, 030h, 04dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 043h, 001h, 083h, 0c4h ; 0x21c0; e8 -> 0x2311 intra-cell
        DB 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 06bh, 0ffh, 083h, 0c4h, 004h, 01fh, 05dh ; 0x21d0; e8 -> 0x2146 intra-cell
        DB 04dh, 0cbh                                  ; 0x21e0
FN21e2:
@Op5_21e2$qnv:                          ; = FN21E2 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x21e2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x21ee 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 03bh, 006h, 0d0h, 008h, 075h, 00ah, 06ah, 000h ; 0x21f3
        DB 090h, 00eh, 0e8h, 078h, 007h, 083h, 0c4h, 002h, 066h, 08bh, 046h, 006h, 066h, 03bh, 006h, 03ah ; 0x2200
        DB 04dh, 075h, 00ah, 066h, 06ah, 000h, 00eh, 0e8h, 007h, 0f1h, 083h, 0c4h, 004h, 0ffh, 076h, 008h ; 0x2210
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 04ah, 0e9h, 083h, 0c4h, 004h, 06ah, 001h, 0ffh, 076h, 008h, 0ffh ; 0x2220
        DB 076h, 006h, 00eh, 0e8h, 086h, 0e5h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 02dh ; 0x2230
        DB 001h, 01fh, 05dh, 04dh, 0cbh                ; 0x2240
FN2245:
@Op5_2245$qnv:                          ; = FN2245 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x2245
        DB 008h, 000h                                  ; 0x2250
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2252 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 030h, 04dh, 000h, 074h, 041h, 066h ; 0x2257
        DB 0a1h, 030h, 04dh, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h, 089h ; 0x2260
        DB 046h, 0f6h, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 02dh, 000h, 074h, 00dh, 0ffh, 076h, 0fch, 0ffh ; 0x2270
        DB 076h, 0fah, 00eh, 0e8h, 00eh, 0ffh, 083h, 0c4h, 004h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h ; 0x2280; e8 -> 0x2194 intra-cell
        DB 0fah, 0ebh, 002h, 0ebh, 00bh, 066h, 08bh, 046h, 0fah, 066h, 03bh, 006h, 030h, 04dh, 075h, 0c7h ; 0x2290
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x22a0
FN22a7:
@Op5_22a7$qnv:                          ; = FN22A7 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x22a7
        DB 0d8h, 0b8h, 008h, 000h                      ; 0x22b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x22b4 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0c7h, 006h, 0d0h, 008h, 000h, 000h    ; 0x22b9
        DB 000h, 000h, 066h, 083h, 03eh, 030h, 04dh, 000h, 074h, 037h, 066h, 0a1h, 030h, 04dh, 066h, 089h ; 0x22c0
        DB 046h, 0fah, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0f6h, 0ffh, 076h, 0fch ; 0x22d0
        DB 0ffh, 076h, 0fah, 00eh, 0e8h, 05fh, 0feh, 083h, 0c4h, 004h, 066h, 08bh, 046h, 0f6h, 066h, 089h ; 0x22e0; e8 -> 0x2146 intra-cell
        DB 046h, 0fah, 0ebh, 002h, 0ebh, 00bh, 066h, 08bh, 046h, 0fah, 066h, 03bh, 006h, 030h, 04dh, 075h ; 0x22f0
        DB 0d1h, 066h, 0c7h, 006h, 030h, 04dh, 000h, 000h, 000h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x2300
        DB 0cbh                                        ; 0x2310
FN2311:
@Op5_2311$qnv:                          ; = FN2311 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2311
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x231d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 007h, 066h, 03bh, 046h, 006h, 075h, 03bh, 0c4h ; 0x2322
        DB 05eh, 006h, 026h, 08bh, 047h, 006h, 026h, 08bh, 057h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh ; 0x2330
        DB 026h, 089h, 047h, 006h, 026h, 089h, 057h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 007h, 0c4h ; 0x2340
        DB 05eh, 006h, 026h, 0c4h, 05fh, 004h, 066h, 026h, 089h, 007h, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x2350
        DB 007h, 0c4h, 05eh, 00ah, 066h, 026h, 089h, 007h, 0ebh, 02bh, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; 0x2360
        DB 006h, 026h, 08bh, 057h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 089h, 047h, 006h, 026h ; 0x2370
        DB 089h, 057h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 007h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x2380
        DB 004h, 066h, 026h, 089h, 007h, 01fh, 05dh, 04dh, 0cbh ; 0x2390
FN2399:
@Op5_2399$qnv:                          ; = FN2399 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x2399
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x23a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x23a5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h          ; 0x23aa
        DB 07fh, 014h, 000h, 074h, 017h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; 0x23b0
        CALL    FAR PTR @Op31_4dfd$qnv                 ; 0x23c0 9a +st3 -> (31,0x4dfd) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 01fh, 05dh ; 0x23c5
        DB 04dh, 0cbh                                  ; 0x23d0
FN23d2:
@Op5_23d2$qnv:                          ; = FN23D2 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x23d2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x23df 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x23e4
        DB 0e8h, 0bdh, 0ddh, 083h, 0c4h, 008h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x23f0
        DB 00ah, 00eh, 0e8h, 0d5h, 0dfh, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2400

SEG05C  ENDS
        END
