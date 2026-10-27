; H06C260F.ASM - HH16.EXE ord-5 cell [0x206c,0x260f) (1443 B of 15689; seg 5 gid 0x1020, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 d2c9df5f803be1ca2a2bd013ba204c30 fixups 32 span 1443 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x115, (11,*) x6, (17,*) x3, (19,*) x4, (20,*) x4, (21,*) x32, (22,*) x7, (29,*) x5, (31,*) x30, (33,*) x4, (35,*) x19, (36,*) x16, (37,*) x15, (38,*) x12, (4,*) x1, (8,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op5_* set (x30)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG05C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PA2B pad was - between the SEG4C chain's last cell (HC511F3E) and the SEG06C cell (H0000F8); ticket 001-exe-w10bc, the S43PA2B retirement - SEG05C was its only coverage since the W-9 head shrink; DEF ordinal 5 by first appearance); WORD SEGDEF at the 0x206c start; mints 10 (the relay mint law: every walked fn start of this side; the EXT43 @Op5_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op17_0fff$qnv:FAR
        EXTRN   @Op19_0000$qnv:FAR
        EXTRN   @Op19_003a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op20_1060$qnv:FAR
        EXTRN   @Op20_1eca$qnv:FAR
        EXTRN   @Op21_0000$qnv:FAR
        EXTRN   @Op21_01c9$qnv:FAR
        EXTRN   @Op21_0378$qnv:FAR
        EXTRN   @Op29_0cc1$qnv:FAR
        EXTRN   @Op31_1651$qnv:FAR
        EXTRN   @Op31_1688$qnv:FAR
        EXTRN   @Op31_4eed$qnv:FAR
        EXTRN   @Op33_0073$qnv:FAR
        EXTRN   @Op36_0de0$qnv:FAR

        PUBLIC  @Op5_206c$qnv
        PUBLIC  @Op5_20ba$qnv
        PUBLIC  @Op5_211d$qnv
        PUBLIC  @Op5_217f$qnv
        PUBLIC  @Op5_21e9$qnv
        PUBLIC  @Op5_2271$qnv
        PUBLIC  @Op5_22aa$qnv
        PUBLIC  @Op5_22e7$qnv
        PUBLIC  @Op5_2542$qnv
        PUBLIC  @Op5_2586$qnv

SEG05C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG05C

FN206c:
@Op5_206c$qnv:                          ; = FN206C (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x206c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2070
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2078 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 01eh, 048h                            ; 0x207d
        DB 056h, 066h, 026h, 08bh, 007h, 066h, 03bh, 006h, 048h, 056h, 075h, 00bh, 066h, 0c7h, 006h, 048h ; 0x2080
        DB 056h, 000h, 000h, 000h, 000h, 0ebh, 012h, 01eh, 068h, 048h, 056h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x2090
        DB 006h, 090h, 00eh, 0e8h, 043h, 001h, 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x20a0; e8 -> 0x21e9 intra-cell
        DB 0e8h, 06bh, 0ffh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x20b0
FN20ba:
@Op5_20ba$qnv:                          ; = FN20BA (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x20ba
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x20c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x20c6 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h                ; 0x20cb
        DB 03bh, 006h, 0e2h, 00fh, 075h, 00ah, 06ah, 000h, 090h, 00eh, 0e8h, 078h, 007h, 083h, 0c4h, 002h ; 0x20d0
        DB 066h, 08bh, 046h, 006h, 066h, 03bh, 006h, 052h, 056h, 075h, 00ah, 066h, 06ah, 000h, 00eh, 0e8h ; 0x20e0
        DB 02fh, 0f2h, 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 072h, 0eah, 083h ; 0x20f0
        DB 0c4h, 004h, 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0aeh, 0e6h, 083h, 0c4h ; 0x2100
        DB 006h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 02dh, 001h, 01fh, 05dh, 04dh, 0cbh ; 0x2110
FN211d:
@Op5_211d$qnv:                          ; = FN211D (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x211d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x2120
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x212a 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h                                        ; 0x212f
        DB 083h, 03eh, 048h, 056h, 000h, 074h, 041h, 066h, 0a1h, 048h, 056h, 066h, 089h, 046h, 0fah, 0c4h ; 0x2130
        DB 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 0fah, 026h, 080h, 07fh ; 0x2140
        DB 02dh, 000h, 074h, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 00eh, 0ffh, 083h, 0c4h ; 0x2150; e8 -> 0x206c intra-cell
        DB 004h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0fah, 0ebh, 002h, 0ebh, 00bh, 066h, 08bh, 046h ; 0x2160
        DB 0fah, 066h, 03bh, 006h, 048h, 056h, 075h, 0c7h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2170
FN217f:
@Op5_217f$qnv:                          ; = FN217F (the SEG05C wiring public, relay mint law)
        DB 08ch                                        ; 0x217f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x2180
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x218c 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0c7h, 006h, 0e2h, 00fh, 000h, 000h, 000h, 000h, 066h, 083h, 03eh, 048h, 056h, 000h ; 0x2191
        DB 074h, 037h, 066h, 0a1h, 048h, 056h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 066h, 026h, 08bh ; 0x21a0
        DB 007h, 066h, 089h, 046h, 0f6h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 05fh, 0feh, 083h ; 0x21b0
        DB 0c4h, 004h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0fah, 0ebh, 002h, 0ebh, 00bh, 066h, 08bh ; 0x21c0
        DB 046h, 0fah, 066h, 03bh, 006h, 048h, 056h, 075h, 0d1h, 066h, 0c7h, 006h, 048h, 056h, 000h, 000h ; 0x21d0
        DB 000h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x21e0
FN21e9:
@Op5_21e9$qnv:                          ; = FN21E9 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x21e9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x21f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x21f5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 00ah, 066h, 026h, 08bh          ; 0x21fa
        DB 007h, 066h, 03bh, 046h, 006h, 075h, 03bh, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 006h, 026h, 08bh ; 0x2200
        DB 057h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 089h, 047h, 006h, 026h, 089h, 057h, 004h ; 0x2210
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 007h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 004h, 066h, 026h ; 0x2220
        DB 089h, 007h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 007h, 0c4h, 05eh, 00ah, 066h, 026h, 089h, 007h ; 0x2230
        DB 0ebh, 02bh, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 006h, 026h, 08bh, 057h, 004h, 0c4h, 05eh, 006h ; 0x2240
        DB 026h, 0c4h, 01fh, 026h, 089h, 047h, 006h, 026h, 089h, 057h, 004h, 0c4h, 05eh, 006h, 066h, 026h ; 0x2250
        DB 08bh, 007h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 004h, 066h, 026h, 089h, 007h, 01fh, 05dh, 04dh ; 0x2260
        DB 0cbh                                        ; 0x2270
FN2271:
@Op5_2271$qnv:                          ; = FN2271 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2271
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x227d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 014h, 000h, 074h, 017h, 0c4h, 05eh, 006h ; 0x2282
        DB 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; 0x2290
        CALL    FAR PTR @Op31_4eed$qnv                 ; 0x2298 9a +st3 -> (31,0x4eed) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x229d
        DB 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x22a0
FN22aa:
@Op5_22aa$qnv:                          ; = FN22AA (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x22aa
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h    ; 0x22b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x22b7 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 0f6h                      ; 0x22bc
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e5h, 0deh, 083h, 0c4h, 008h, 016h, 08dh ; 0x22c0
        DB 046h, 0f6h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h, 0fdh, 0e0h, 083h, 0c4h, 008h ; 0x22d0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x22e0
FN22e7:
@Op5_22e7$qnv:                          ; = FN22E7 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x22e7
        DB 0d8h, 0b8h, 022h, 000h                      ; 0x22f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x22f4 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 080h, 07eh, 006h, 000h, 074h, 005h    ; 0x22f9
        CALL    FAR PTR @Op21_0378$qnv                 ; 0x2300 9a +st3 -> (21,0x0378) EMITTED
        DB 066h, 083h, 07eh, 008h, 000h, 074h, 070h, 016h, 08dh, 046h, 0f0h ; 0x2305
        DB 050h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 00eh, 0e8h, 095h, 0deh, 083h, 0c4h, 008h, 016h, 08dh ; 0x2310
        DB 046h, 0f0h, 050h, 016h, 08dh, 046h, 0f0h, 050h, 08bh, 046h, 008h, 005h, 00ch, 000h, 0ffh, 076h ; 0x2320
        DB 00ah, 050h                                  ; 0x2330
        CALL    FAR PTR @Op33_0073$qnv                 ; 0x2332 9a +st3 -> (33,0x0073) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 008h, 026h, 0c7h, 047h ; 0x2337
        DB 01ah, 080h, 0fdh, 0c4h, 05eh, 008h, 026h, 0c7h, 047h, 018h, 020h, 0feh, 066h, 083h, 07eh, 00ch ; 0x2340
        DB 000h, 074h, 027h, 0c4h, 05eh, 00ch, 08bh, 046h, 0f0h, 026h, 089h, 007h, 0c4h, 05eh, 00ch, 08bh ; 0x2350
        DB 046h, 0f2h, 026h, 089h, 047h, 002h, 0c4h, 05eh, 00ch, 08bh, 046h, 0f4h, 026h, 089h, 047h, 004h ; 0x2360
        DB 0c4h, 05eh, 00ch, 08bh, 046h, 0f6h, 026h, 089h, 047h, 006h, 0ebh, 013h, 08dh, 046h, 0f0h, 016h ; 0x2370
        DB 050h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0b9h, 008h, 000h ; 0x2380
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x238a 9a +st3 -> (1,0x480f) EMITTED
        DB 0ffh                                        ; 0x238f
        DB 036h, 018h, 063h, 0ffh, 036h, 016h, 063h, 016h, 08dh, 046h, 0f8h, 050h ; 0x2390
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x239c 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 080h, 07eh, 010h, 000h, 074h, 027h, 016h, 08dh, 046h, 0f0h, 050h, 016h ; 0x23a1
        DB 08dh, 046h, 0f0h, 050h, 0ffh, 036h, 018h, 063h, 0ffh, 036h, 016h, 063h, 0ffh, 036h, 014h, 063h ; 0x23b0
        DB 0ffh, 036h, 012h, 063h                      ; 0x23c0
        CALL    FAR PTR @Op20_1eca$qnv                 ; 0x23c4 9a +st3 -> (20,0x1eca) EMITTED
        DB 083h, 0c4h, 010h                            ; 0x23c9
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x23cc 9a +st3 -> (29,0x0cc1) EMITTED
        DB 066h, 083h, 03eh, 048h, 056h, 000h, 00fh, 084h, 0b0h, 000h, 066h, 083h, 07eh, 012h, 000h ; 0x23d1
        DB 074h, 031h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 00eh, 0e8h, 085h, 0feh, 083h, 0c4h, 004h, 00ah ; 0x23e0; e8 -> 0x2271 intra-cell
        DB 0c0h, 074h, 020h, 016h, 08dh, 046h, 0f0h, 050h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 00eh, 0e8h ; 0x23f0; e8 -> 0x22aa intra-cell
        DB 0a8h, 0feh, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 00ah, 066h, 08bh, 046h, 012h, 066h, 089h, 046h ; 0x2400
        DB 0e4h, 0ebh, 008h, 066h, 0a1h, 048h, 056h, 066h, 089h, 046h, 0e4h, 016h, 08dh, 046h, 0dch, 050h ; 0x2410
        DB 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h, 00eh, 0e8h, 086h, 0ddh, 083h, 0c4h, 008h, 016h, 08dh, 046h ; 0x2420
        DB 0dch, 050h, 016h, 08dh, 046h, 0dch, 050h, 016h, 08dh, 046h, 0f0h, 050h ; 0x2430
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x243c 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h, 00ch, 00ah, 0c0h, 074h, 02dh, 016h, 08dh, 046h, 0dch, 050h, 0ffh, 036h, 018h ; 0x2441
        DB 063h, 0ffh, 036h, 016h, 063h, 0c4h, 05eh, 0e4h, 066h, 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 0e4h ; 0x2450
        DB 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; 0x2460
        CALL    FAR PTR @Op31_1651$qnv                 ; 0x2468 9a +st3 -> (31,0x1651) EMITTED
        DB 083h, 0c4h, 010h                            ; 0x246d
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x2470 9a +st3 -> (29,0x0cc1) EMITTED
        DB 0c4h, 05eh, 0e4h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0e4h ; 0x2475
        DB 066h, 08bh, 046h, 0e4h, 066h, 03bh, 006h, 048h, 056h, 075h, 090h, 016h, 08dh, 046h, 0f0h, 050h ; 0x2480
        DB 0ffh, 036h, 018h, 063h, 0ffh, 036h, 016h, 063h ; 0x2490
        CALL    FAR PTR @Op17_0fff$qnv                 ; 0x2498 9a +st3 -> (17,0x0fff) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x249d
        DB 016h, 08dh, 046h, 0f8h, 050h                ; 0x24a0
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x24a5 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x24aa
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x24ad 9a +st3 -> (29,0x0cc1) EMITTED
        DB 016h, 08dh, 046h, 0f0h, 050h                ; 0x24b2
        CALL    FAR PTR @Op21_01c9$qnv                 ; 0x24b7 9a +st3 -> (21,0x01c9) EMITTED
        DB 083h, 0c4h, 004h, 0ffh                      ; 0x24bc
        DB 036h, 0d4h, 062h, 0ffh, 036h, 0d2h, 062h, 016h, 08dh, 046h, 0f8h, 050h ; 0x24c0
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x24cc 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 0a1h, 01eh, 063h, 048h, 08bh, 0f0h, 08ch, 05eh, 0e6h, 0c7h, 046h, 0e4h ; 0x24d1
        DB 020h, 063h, 0ebh, 045h, 016h, 08dh, 046h, 0e8h, 050h, 016h, 08dh, 046h, 0f0h, 050h, 0ffh, 076h ; 0x24e0
        DB 0e6h, 0ffh, 076h, 0e4h                      ; 0x24f0
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x24f4 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h, 00ch, 00ah, 0c0h, 074h, 024h    ; 0x24f9
        DB 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h          ; 0x2500
        CALL    FAR PTR @Op21_0000$qnv                 ; 0x2506 9a +st3 -> (21,0x0000) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h                ; 0x250b
        DB 0e6h, 0ffh, 076h, 0e4h, 0ffh, 036h, 09ah, 014h, 0ffh, 036h, 098h, 014h ; 0x2510
        CALL    FAR PTR @Op20_1060$qnv                 ; 0x251c 9a +st3 -> (20,0x1060) EMITTED
        DB 083h, 0c4h, 008h, 04eh, 083h, 046h, 0e4h, 008h, 00bh, 0f6h, 07dh, 0b7h, 016h, 08dh, 046h ; 0x2521
        DB 0f8h, 050h                                  ; 0x2530
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x2532 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x2537
        DB 04dh, 0cbh                                  ; 0x2540
FN2542:
@Op5_2542$qnv:                          ; = FN2542 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x2542
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x254f 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x2554
        DB 0e8h, 04dh, 0dch, 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 06ah, 001h, 016h, 08dh ; 0x2560
        DB 046h, 0f6h, 050h, 066h, 06ah, 000h, 06ah, 001h, 00eh, 0e8h, 06bh, 0fdh, 083h, 0c4h, 010h, 08dh ; 0x2570; e8 -> 0x22e7 intra-cell
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x2580
FN2586:
@Op5_2586$qnv:                          ; = FN2586 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x2586
        DB 0b8h, 00ch, 000h                            ; 0x2590
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2593 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 014h ; 0x2598
        DB 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x25a0
        DB 0fah                                        ; 0x25b0
        CALL    FAR PTR @Op31_4eed$qnv                 ; 0x25b1 9a +st3 -> (31,0x4eed) EMITTED
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 03eh, 0ffh, 036h, 018h ; 0x25b6
        DB 063h, 0ffh, 036h, 016h, 063h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 018h, 0ffh, 076h, 0fch ; 0x25c0
        DB 0ffh, 076h, 0fah                            ; 0x25d0
        CALL    FAR PTR @Op31_1688$qnv                 ; 0x25d3 9a +st3 -> (31,0x1688) EMITTED
        DB 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0f2h, 050h ; 0x25d8
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c6h, 0dbh, 083h, 0c4h, 008h, 016h, 08dh, 046h ; 0x25e0
        DB 0f2h, 050h                                  ; 0x25f0
        CALL    FAR PTR @Op21_01c9$qnv                 ; 0x25f2 9a +st3 -> (21,0x01c9) EMITTED
        DB 0ebh, 00ch, 0ebh, 00dh, 0ffh, 076h, 008h, 0ffh, 076h ; 0x25f7
        DB 006h, 00eh, 0e8h, 03dh, 0ffh, 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2600; e8 -> 0x2542 intra-cell

SEG05C  ENDS
        END
