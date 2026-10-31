; UD583E71.ASM - UNLOCK.EXE ord-5 cell [0x3d58,0x3e71) (281 B of 15985; seg 5 gid 0x1020, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 16ad6207dc890a1cebc1eee047b5b5b5 fixups 3 span 281 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x115, (11,*) x6, (17,*) x3, (19,*) x4, (20,*) x4, (21,*) x32, (22,*) x9, (29,*) x5, (31,*) x30, (33,*) x4, (35,*) x19, (36,*) x16, (37,*) x17, (38,*) x12, (4,*) x1, (8,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op5_* set (x30)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG05C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PA2B pad was - between the SEG4C chain's last cell (HC511F3E) and the SEG06C cell (H0000F8); ticket 001-exe-w10bc, the S43PA2B retirement - SEG05C was its only coverage since the W-9 head shrink; DEF ordinal 5 by first appearance); WORD SEGDEF at the 0x3d58 start; mints 1 (the relay mint law: every walked fn start of this side; the EXT43 @Op5_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_00e9$qnv:FAR
        EXTRN   @Op21_02f5$qnv:FAR

        PUBLIC  @Op5_3d58$qnv

SEG05C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG05C

FN3d58:
@Op5_3d58$qnv:                          ; = FN3D58 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x3d58
        DB 08eh, 0d8h, 0b8h, 008h, 000h                ; 0x3d60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3d65 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 008h, 08bh          ; 0x3d6a
        DB 07eh, 00ah, 00eh, 0e8h, 03ah, 0d3h, 08bh, 05eh, 006h, 083h, 0fbh, 00ch, 00fh, 087h, 097h, 000h ; 0x3d70
        DB 003h, 0dbh, 02eh, 0ffh, 0a7h, 057h, 03eh, 057h, 056h, 00eh, 0e8h, 0f8h, 0edh, 083h, 0c4h, 004h ; 0x3d80
        DB 0e9h, 084h, 000h, 057h, 056h, 00eh, 0e8h, 05ch, 0eeh, 083h, 0c4h, 004h, 0ebh, 079h, 057h, 056h ; 0x3d90
        DB 00eh, 0e8h, 0f0h, 0f7h, 083h, 0c4h, 004h, 0ebh, 06eh, 057h, 056h, 00eh, 0e8h, 0dah, 0f8h, 083h ; 0x3da0
        DB 0c4h, 004h, 0ebh, 063h, 057h, 056h, 00eh, 0e8h, 044h, 0f9h, 083h, 0c4h, 004h, 0ebh, 058h, 057h ; 0x3db0
        DB 056h, 00eh, 0e8h, 0afh, 0f9h, 083h, 0c4h, 004h, 0ebh, 04dh, 057h, 056h, 00eh, 0e8h, 095h, 0fah ; 0x3dc0
        DB 083h, 0c4h, 004h, 0ebh, 042h, 057h, 056h, 00eh, 0e8h, 07ah, 0fbh, 083h, 0c4h, 004h, 0ebh, 037h ; 0x3dd0
        DB 057h, 056h, 00eh, 0e8h, 05fh, 0fch, 083h, 0c4h, 004h, 0ebh, 02ch, 057h, 056h, 00eh, 0e8h, 045h ; 0x3de0
        DB 0fdh, 083h, 0c4h, 004h, 0ebh, 021h, 057h, 056h, 00eh, 0e8h, 0c2h, 0fdh, 083h, 0c4h, 004h, 0ebh ; 0x3df0
        DB 016h, 057h, 056h, 00eh, 0e8h, 040h, 0feh, 083h, 0c4h, 004h, 0ebh, 00bh, 057h, 056h, 00eh, 0e8h ; 0x3e00
        DB 0bdh, 0feh, 083h, 0c4h, 004h, 0ebh, 000h, 0a1h, 0d2h, 009h, 089h, 046h, 0f6h, 0a1h, 0d4h, 009h ; 0x3e10
        DB 089h, 046h, 0f8h, 0a1h, 0d6h, 009h, 089h, 046h, 0fah, 0a1h, 0d8h, 009h, 089h, 046h, 0fch, 016h ; 0x3e20
        DB 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh ; 0x3e30
        DB 059h                                        ; 0x3e40
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x3e41 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x3e46
        CALL    FAR PTR @Op21_02f5$qnv                 ; 0x3e49 9a +st3 -> (21,0x02f5) EMITTED
        DB 05fh, 05eh                                  ; 0x3e4e
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 087h, 03dh, 09eh, 03dh, 0a9h, 03dh, 0b4h, 03dh, 0cah ; 0x3e50
        DB 03dh, 0bfh, 03dh, 0d5h, 03dh, 0e0h, 03dh, 0ebh, 03dh, 0f6h, 03dh, 001h, 03eh, 00ch, 03eh, 093h ; 0x3e60
        DB 03dh                                        ; 0x3e70

SEG05C  ENDS
        END
