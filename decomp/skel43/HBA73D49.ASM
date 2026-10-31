; HBA73D49.ASM - HH16.EXE ord-5 cell [0x3ba7,0x3d49) (418 B of 15689; seg 5 gid 0x1020, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 6d12da7750b6f335e83311654b7d06fd fixups 6 span 418 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x115, (11,*) x6, (17,*) x3, (19,*) x4, (20,*) x4, (21,*) x32, (22,*) x7, (29,*) x5, (31,*) x30, (33,*) x4, (35,*) x19, (36,*) x16, (37,*) x15, (38,*) x12, (4,*) x1, (8,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op5_* set (x30)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG05C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PA2B pad was - between the SEG4C chain's last cell (HC511F3E) and the SEG06C cell (H0000F8); ticket 001-exe-w10bc, the S43PA2B retirement - SEG05C was its only coverage since the W-9 head shrink; DEF ordinal 5 by first appearance); BYTE SEGDEF at the 0x3ba7 start; mints 2 (the relay mint law: every walked fn start of this side; the EXT43 @Op5_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_00e9$qnv:FAR
        EXTRN   @Op21_02f5$qnv:FAR
        EXTRN   @Op35_1800$qnv:FAR

        PUBLIC  @Op5_3ba7$qnv
        PUBLIC  @Op5_3c30$qnv

SEG05C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG05C

FN3ba7:
@Op5_3ba7$qnv:                          ; = FN3BA7 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x3ba7
        DB 0d8h, 0b8h, 010h, 000h                      ; 0x3bb0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3bb4 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 0a1h, 0d4h, 010h    ; 0x3bb9
        DB 089h, 046h, 0f6h, 0a1h, 0d6h, 010h, 089h, 046h, 0f8h, 0a1h, 0d8h, 010h, 089h, 046h, 0fah, 0a1h ; 0x3bc0
        DB 0dah, 010h, 089h, 046h, 0fch, 0a1h, 0dch, 010h, 089h, 046h, 0eeh, 0a1h, 0deh, 010h, 089h, 046h ; 0x3bd0
        DB 0f0h, 0a1h, 0e0h, 010h, 089h, 046h, 0f2h, 0a1h, 0e2h, 010h, 089h, 046h, 0f4h, 00bh, 0f6h, 07fh ; 0x3be0
        DB 003h, 0beh, 00ah, 000h, 0ebh, 02bh, 029h, 076h, 0f6h, 001h, 076h, 0f2h, 016h, 08dh, 046h, 0eeh ; 0x3bf0
        DB 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 018h, 063h, 0ffh, 036h, 016h, 063h ; 0x3c00
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x3c0e 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x3c13
        CALL    FAR PTR @Op35_1800$qnv                 ; 0x3c16 9a +st3 -> (35,0x1800) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh                ; 0x3c1b
        DB 007h, 081h, 07eh, 0f2h, 0e0h, 001h, 07ch, 0ceh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3c20
FN3c30:
@Op5_3c30$qnv:                          ; = FN3C30 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x3c30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3c3d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 008h, 08bh, 07eh, 00ah, 00eh, 0e8h, 062h, 0d4h, 08bh, 05eh ; 0x3c42
        DB 006h, 083h, 0fbh, 00ch, 00fh, 087h, 097h, 000h, 003h, 0dbh, 02eh, 0ffh, 0a7h, 02fh, 03dh, 057h ; 0x3c50
        DB 056h, 00eh, 0e8h, 0f8h, 0edh, 083h, 0c4h, 004h, 0e9h, 084h, 000h, 057h, 056h, 00eh, 0e8h, 05ch ; 0x3c60
        DB 0eeh, 083h, 0c4h, 004h, 0ebh, 079h, 057h, 056h, 00eh, 0e8h, 0f0h, 0f7h, 083h, 0c4h, 004h, 0ebh ; 0x3c70
        DB 06eh, 057h, 056h, 00eh, 0e8h, 0dah, 0f8h, 083h, 0c4h, 004h, 0ebh, 063h, 057h, 056h, 00eh, 0e8h ; 0x3c80
        DB 044h, 0f9h, 083h, 0c4h, 004h, 0ebh, 058h, 057h, 056h, 00eh, 0e8h, 0afh, 0f9h, 083h, 0c4h, 004h ; 0x3c90
        DB 0ebh, 04dh, 057h, 056h, 00eh, 0e8h, 095h, 0fah, 083h, 0c4h, 004h, 0ebh, 042h, 057h, 056h, 00eh ; 0x3ca0
        DB 0e8h, 07ah, 0fbh, 083h, 0c4h, 004h, 0ebh, 037h, 057h, 056h, 00eh, 0e8h, 05fh, 0fch, 083h, 0c4h ; 0x3cb0
        DB 004h, 0ebh, 02ch, 057h, 056h, 00eh, 0e8h, 045h, 0fdh, 083h, 0c4h, 004h, 0ebh, 021h, 057h, 056h ; 0x3cc0
        DB 00eh, 0e8h, 0c2h, 0fdh, 083h, 0c4h, 004h, 0ebh, 016h, 057h, 056h, 00eh, 0e8h, 040h, 0feh, 083h ; 0x3cd0
        DB 0c4h, 004h, 0ebh, 00bh, 057h, 056h, 00eh, 0e8h, 0bdh, 0feh, 083h, 0c4h, 004h, 0ebh, 000h, 0a1h ; 0x3ce0; e8 -> 0x3ba7 intra-cell
        DB 0e4h, 010h, 089h, 046h, 0f6h, 0a1h, 0e6h, 010h, 089h, 046h, 0f8h, 0a1h, 0e8h, 010h, 089h, 046h ; 0x3cf0
        DB 0fah, 0a1h, 0eah, 010h, 089h, 046h, 0fch, 016h, 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h, 0f6h ; 0x3d00
        DB 050h, 0ffh, 036h, 018h, 063h, 0ffh, 036h, 016h, 063h ; 0x3d10
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x3d19 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h                                  ; 0x3d1e
        DB 00ch                                        ; 0x3d20
        CALL    FAR PTR @Op21_02f5$qnv                 ; 0x3d21 9a +st3 -> (21,0x02f5) EMITTED
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 05fh ; 0x3d26
        DB 03ch, 076h, 03ch, 081h, 03ch, 08ch, 03ch, 0a2h, 03ch, 097h, 03ch, 0adh, 03ch, 0b8h, 03ch, 0c3h ; 0x3d30
        DB 03ch, 0ceh, 03ch, 0d9h, 03ch, 0e4h, 03ch, 06bh, 03ch ; 0x3d40

SEG05C  ENDS
        END
