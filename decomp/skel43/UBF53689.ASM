; UBF53689.ASM - UNLOCK.EXE ord-5 cell [0x2bf5,0x3689) (2708 B of 15985; seg 5 gid 0x1020, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 4dbba7b659ed01fdb4bb3bc7e89a9bb5 fixups 12 span 2708 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x115, (11,*) x6, (17,*) x3, (19,*) x4, (20,*) x4, (21,*) x32, (22,*) x9, (29,*) x5, (31,*) x30, (33,*) x4, (35,*) x19, (36,*) x16, (37,*) x17, (38,*) x12, (4,*) x1, (8,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op5_* set (x30)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG05C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PA2B pad was - between the SEG4C chain's last cell (HC511F3E) and the SEG06C cell (H0000F8); ticket 001-exe-w10bc, the S43PA2B retirement - SEG05C was its only coverage since the W-9 head shrink; DEF ordinal 5 by first appearance); BYTE SEGDEF at the 0x2bf5 start; mints 2 (the relay mint law: every walked fn start of this side; the EXT43 @Op5_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_00e9$qnv:FAR
        EXTRN   @Op22_112c$qnv:FAR
        EXTRN   @Op35_17b8$qnv:FAR

        PUBLIC  @Op5_2bf5$qnv
        PUBLIC  @Op5_3594$qnv

SEG05C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG05C

FN2bf5:
@Op5_2bf5$qnv:                          ; = FN2BF5 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x2bf5
        DB 028h, 000h                                  ; 0x2c00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2c02 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 006h, 08bh, 07eh, 008h, 0a1h ; 0x2c07
        DB 0f2h, 008h, 089h, 046h, 0f6h, 0a1h, 0f4h, 008h, 089h, 046h, 0f8h, 0a1h, 0f6h, 008h, 089h, 046h ; 0x2c10
        DB 0fah, 0a1h, 0f8h, 008h, 089h, 046h, 0fch, 00bh, 0f6h, 07fh, 003h, 0beh, 00ah, 000h, 00bh, 0ffh ; 0x2c20
        DB 07fh, 003h, 0bfh, 00ah, 000h, 029h, 076h, 0f8h, 083h, 07eh, 0f8h, 000h, 07dh, 005h, 0c7h, 046h ; 0x2c30
        DB 0f8h, 000h, 000h, 001h, 076h, 0fch, 081h, 07eh, 0fch, 080h, 002h, 07eh, 005h, 0c7h, 046h, 0fch ; 0x2c40
        DB 080h, 002h, 029h, 07eh, 0f6h, 083h, 07eh, 0f6h, 000h, 07dh, 005h, 0c7h, 046h, 0f6h, 000h, 000h ; 0x2c50
        DB 001h, 07eh, 0fah, 081h, 07eh, 0fah, 0e0h, 001h, 07eh, 005h, 0c7h, 046h, 0fah, 0e0h, 001h, 016h ; 0x2c60
        DB 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh ; 0x2c70
        DB 059h                                        ; 0x2c80
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x2c81 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh ; 0x2c86
        DB 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h ; 0x2c90
        DB 0dch, 08bh, 046h, 0d6h, 089h, 046h, 0deh, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h ; 0x2ca0
        DB 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh ; 0x2cb0
        DB 046h, 0d8h, 089h, 046h, 0e0h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h ; 0x2cc0
        DB 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dah ; 0x2cd0
        DB 089h, 046h, 0e2h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh ; 0x2ce0
        DB 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dch, 089h, 046h ; 0x2cf0
        DB 0e4h, 08bh, 046h, 0deh, 089h, 046h, 0e6h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h ; 0x2d00
        DB 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh ; 0x2d10
        DB 046h, 0d6h, 089h, 046h, 0deh, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h ; 0x2d20
        DB 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d8h ; 0x2d30
        DB 089h, 046h, 0e0h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh ; 0x2d40
        DB 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dah, 089h, 046h ; 0x2d50
        DB 0e2h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah ; 0x2d60
        DB 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dch, 089h, 046h, 0e4h, 08bh ; 0x2d70
        DB 046h, 0e0h, 089h, 046h, 0e8h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h ; 0x2d80
        DB 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d6h ; 0x2d90
        DB 089h, 046h, 0deh, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh ; 0x2da0
        DB 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d8h, 089h, 046h ; 0x2db0
        DB 0e0h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah ; 0x2dc0
        DB 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dah, 089h, 046h, 0e2h, 08bh ; 0x2dd0
        DB 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h ; 0x2de0
        DB 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dch, 089h, 046h, 0e4h, 08bh, 046h, 0e2h ; 0x2df0
        DB 089h, 046h, 0eah, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh ; 0x2e00
        DB 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d6h, 089h, 046h ; 0x2e10
        DB 0deh, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah ; 0x2e20
        DB 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d8h, 089h, 046h, 0e0h, 08bh ; 0x2e30
        DB 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h ; 0x2e40
        DB 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dah, 089h, 046h, 0e2h, 08bh, 046h, 0f6h ; 0x2e50
        DB 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh ; 0x2e60
        DB 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dch, 089h, 046h, 0e4h, 08bh, 046h, 0e4h, 089h, 046h ; 0x2e70
        DB 0ech, 08bh, 046h, 0e6h, 089h, 046h, 0eeh, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h ; 0x2e80
        DB 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh ; 0x2e90
        DB 046h, 0d6h, 089h, 046h, 0deh, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h ; 0x2ea0
        DB 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d8h ; 0x2eb0
        DB 089h, 046h, 0e0h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh ; 0x2ec0
        DB 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dah, 089h, 046h ; 0x2ed0
        DB 0e2h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah ; 0x2ee0
        DB 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dch, 089h, 046h, 0e4h, 08bh ; 0x2ef0
        DB 046h, 0deh, 089h, 046h, 0e6h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h ; 0x2f00
        DB 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d6h ; 0x2f10
        DB 089h, 046h, 0deh, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh ; 0x2f20
        DB 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d8h, 089h, 046h ; 0x2f30
        DB 0e0h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah ; 0x2f40
        DB 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dah, 089h, 046h, 0e2h, 08bh ; 0x2f50
        DB 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h ; 0x2f60
        DB 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dch, 089h, 046h, 0e4h, 08bh, 046h, 0e0h ; 0x2f70
        DB 089h, 046h, 0e8h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh ; 0x2f80
        DB 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d6h, 089h, 046h ; 0x2f90
        DB 0deh, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah ; 0x2fa0
        DB 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d8h, 089h, 046h, 0e0h, 08bh ; 0x2fb0
        DB 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h ; 0x2fc0
        DB 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dah, 089h, 046h, 0e2h, 08bh, 046h, 0f6h ; 0x2fd0
        DB 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh ; 0x2fe0
        DB 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dch, 089h, 046h, 0e4h, 08bh, 046h, 0e2h, 089h, 046h ; 0x2ff0
        DB 0eah, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah ; 0x3000
        DB 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d6h, 089h, 046h, 0deh, 08bh ; 0x3010
        DB 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h ; 0x3020
        DB 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d8h, 089h, 046h, 0e0h, 08bh, 046h, 0f6h ; 0x3030
        DB 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh ; 0x3040
        DB 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dah, 089h, 046h, 0e2h, 08bh, 046h, 0f6h, 089h, 046h ; 0x3050
        DB 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch ; 0x3060
        DB 089h, 046h, 0dch, 08bh, 046h, 0dch, 089h, 046h, 0e4h, 08bh, 046h, 0e4h, 089h, 046h, 0ech, 08bh ; 0x3070
        DB 046h, 0e8h, 089h, 046h, 0f0h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h ; 0x3080
        DB 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d6h ; 0x3090
        DB 089h, 046h, 0deh, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh ; 0x30a0
        DB 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d8h, 089h, 046h ; 0x30b0
        DB 0e0h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah ; 0x30c0
        DB 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dah, 089h, 046h, 0e2h, 08bh ; 0x30d0
        DB 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h ; 0x30e0
        DB 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dch, 089h, 046h, 0e4h, 08bh, 046h, 0deh ; 0x30f0
        DB 089h, 046h, 0e6h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh ; 0x3100
        DB 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d6h, 089h, 046h ; 0x3110
        DB 0deh, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah ; 0x3120
        DB 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d8h, 089h, 046h, 0e0h, 08bh ; 0x3130
        DB 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h ; 0x3140
        DB 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dah, 089h, 046h, 0e2h, 08bh, 046h, 0f6h ; 0x3150
        DB 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh ; 0x3160
        DB 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dch, 089h, 046h, 0e4h, 08bh, 046h, 0e0h, 089h, 046h ; 0x3170
        DB 0e8h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah ; 0x3180
        DB 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d6h, 089h, 046h, 0deh, 08bh ; 0x3190
        DB 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h ; 0x31a0
        DB 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d8h, 089h, 046h, 0e0h, 08bh, 046h, 0f6h ; 0x31b0
        DB 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh ; 0x31c0
        DB 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dah, 089h, 046h, 0e2h, 08bh, 046h, 0f6h, 089h, 046h ; 0x31d0
        DB 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch ; 0x31e0
        DB 089h, 046h, 0dch, 08bh, 046h, 0dch, 089h, 046h, 0e4h, 08bh, 046h, 0e2h, 089h, 046h, 0eah, 08bh ; 0x31f0
        DB 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h ; 0x3200
        DB 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d6h, 089h, 046h, 0deh, 08bh, 046h, 0f6h ; 0x3210
        DB 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh ; 0x3220
        DB 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d8h, 089h, 046h, 0e0h, 08bh, 046h, 0f6h, 089h, 046h ; 0x3230
        DB 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch ; 0x3240
        DB 089h, 046h, 0dch, 08bh, 046h, 0dah, 089h, 046h, 0e2h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh ; 0x3250
        DB 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h ; 0x3260
        DB 0dch, 08bh, 046h, 0dch, 089h, 046h, 0e4h, 08bh, 046h, 0e4h, 089h, 046h, 0ech, 08bh, 046h, 0eah ; 0x3270
        DB 089h, 046h, 0f2h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh ; 0x3280
        DB 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d6h, 089h, 046h ; 0x3290
        DB 0deh, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah ; 0x32a0
        DB 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d8h, 089h, 046h, 0e0h, 08bh ; 0x32b0
        DB 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h ; 0x32c0
        DB 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dah, 089h, 046h, 0e2h, 08bh, 046h, 0f6h ; 0x32d0
        DB 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh ; 0x32e0
        DB 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dch, 089h, 046h, 0e4h, 08bh, 046h, 0deh, 089h, 046h ; 0x32f0
        DB 0e6h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah ; 0x3300
        DB 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d6h, 089h, 046h, 0deh, 08bh ; 0x3310
        DB 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h ; 0x3320
        DB 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d8h, 089h, 046h, 0e0h, 08bh, 046h, 0f6h ; 0x3330
        DB 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh ; 0x3340
        DB 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0dah, 089h, 046h, 0e2h, 08bh, 046h, 0f6h, 089h, 046h ; 0x3350
        DB 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch ; 0x3360
        DB 089h, 046h, 0dch, 08bh, 046h, 0dch, 089h, 046h, 0e4h, 08bh, 046h, 0e0h, 089h, 046h, 0e8h, 08bh ; 0x3370
        DB 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h ; 0x3380
        DB 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d6h, 089h, 046h, 0deh, 08bh, 046h, 0f6h ; 0x3390
        DB 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh ; 0x33a0
        DB 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d8h, 089h, 046h, 0e0h, 08bh, 046h, 0f6h, 089h, 046h ; 0x33b0
        DB 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch ; 0x33c0
        DB 089h, 046h, 0dch, 08bh, 046h, 0dah, 089h, 046h, 0e2h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh ; 0x33d0
        DB 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h ; 0x33e0
        DB 0dch, 08bh, 046h, 0dch, 089h, 046h, 0e4h, 08bh, 046h, 0e2h, 089h, 046h, 0eah, 08bh, 046h, 0f6h ; 0x33f0
        DB 089h, 046h, 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh ; 0x3400
        DB 046h, 0fch, 089h, 046h, 0dch, 08bh, 046h, 0d6h, 089h, 046h, 0deh, 08bh, 046h, 0f6h, 089h, 046h ; 0x3410
        DB 0d6h, 08bh, 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch ; 0x3420
        DB 089h, 046h, 0dch, 08bh, 046h, 0d8h, 089h, 046h, 0e0h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh ; 0x3430
        DB 046h, 0f8h, 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h ; 0x3440
        DB 0dch, 08bh, 046h, 0dah, 089h, 046h, 0e2h, 08bh, 046h, 0f6h, 089h, 046h, 0d6h, 08bh, 046h, 0f8h ; 0x3450
        DB 089h, 046h, 0d8h, 08bh, 046h, 0fah, 089h, 046h, 0dah, 08bh, 046h, 0fch, 089h, 046h, 0dch, 08bh ; 0x3460
        DB 046h, 0dch, 089h, 046h, 0e4h, 08bh, 046h, 0e4h, 089h, 046h, 0ech, 08bh, 046h, 0ech, 089h, 046h ; 0x3470
        DB 0f4h, 0e9h, 0e5h, 000h, 029h, 07eh, 0eeh, 083h, 07eh, 0eeh, 000h, 07dh, 005h, 0c7h, 046h, 0eeh ; 0x3480
        DB 000h, 000h, 08bh, 046h, 0eeh, 003h, 0c7h, 089h, 046h, 0f2h, 029h, 076h, 0f0h, 001h, 076h, 0f4h ; 0x3490
        DB 029h, 076h, 0e8h, 083h, 07eh, 0e8h, 000h, 07dh, 005h, 0c7h, 046h, 0e8h, 000h, 000h, 08bh, 046h ; 0x34a0; e8 -> 0x34ae intra-cell
        DB 0e8h, 003h, 0c6h, 089h, 046h, 0ech, 029h, 07eh, 0e6h, 001h, 07eh, 0eah, 001h, 07eh, 0e2h, 081h ; 0x34b0
        DB 07eh, 0e2h, 0e0h, 001h, 07eh, 005h, 0c7h, 046h, 0e2h, 0e0h, 001h, 08bh, 046h, 0e2h, 02bh, 0c7h ; 0x34c0
        DB 089h, 046h, 0deh, 029h, 076h, 0e0h, 001h, 076h, 0e4h, 001h, 076h, 0dch, 081h, 07eh, 0dch, 080h ; 0x34d0
        DB 002h, 07eh, 005h, 0c7h, 046h, 0dch, 080h, 002h, 08bh, 046h, 0dch, 02bh, 0c6h, 089h, 046h, 0d8h ; 0x34e0
        DB 029h, 07eh, 0d6h, 001h, 07eh, 0dah, 016h, 08dh, 046h, 0eeh, 050h, 016h, 08dh, 046h, 0eeh, 050h ; 0x34f0
        DB 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h ; 0x3500
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x3508 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x350d
        DB 016h, 08dh, 046h, 0e6h, 050h, 016h, 08dh, 046h, 0e6h, 050h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h ; 0x3510
        DB 0feh, 059h                                  ; 0x3520
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x3522 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0deh, 050h, 016h ; 0x3527
        DB 08dh, 046h, 0deh, 050h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h ; 0x3530
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x353c 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0d6h, 050h, 016h, 08dh, 046h, 0d6h, 050h, 0ffh, 036h ; 0x3541
        DB 000h, 05ah, 0ffh, 036h, 0feh, 059h          ; 0x3550
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x3556 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x355b
        CALL    FAR PTR @Op35_17b8$qnv                 ; 0x355e 9a +st3 -> (35,0x17b8) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 022h, 083h, 07eh, 0e8h, 000h, 00fh, 08fh, 013h ; 0x3563
        DB 0ffh, 083h, 07eh, 0eeh, 000h, 00fh, 08fh, 00bh, 0ffh, 081h, 07eh, 0e2h, 0e0h, 001h, 00fh, 08ch ; 0x3570
        DB 002h, 0ffh, 081h, 07eh, 0dch, 080h, 002h, 00fh, 08ch, 0f9h, 0feh, 05fh, 05eh, 08dh, 066h, 0feh ; 0x3580
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x3590
FN3594:
@Op5_3594$qnv:                          ; = FN3594 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 016h ; 0x3594
        DB 000h                                        ; 0x35a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x35a1 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 006h, 0a1h, 0fah, 008h, 089h, 046h ; 0x35a6
        DB 0f6h, 0a1h, 0fch, 008h, 089h, 046h, 0f8h, 0a1h, 0feh, 008h, 089h, 046h, 0fah, 0a1h, 000h, 009h ; 0x35b0
        DB 089h, 046h, 0fch, 00bh, 0f6h, 07fh, 003h, 0beh, 010h, 000h, 083h, 07eh, 008h, 000h, 07fh, 005h ; 0x35c0
        DB 0c7h, 046h, 008h, 088h, 013h, 066h, 0c7h, 046h, 0e8h, 000h, 000h, 000h, 000h, 0e9h, 085h, 000h ; 0x35d0; e8 -> 0x35db intra-cell
        DB 08bh, 046h, 0fch, 099h, 0f7h, 0feh, 050h    ; 0x35e0
        CALL    FAR PTR @Op22_112c$qnv                 ; 0x35e7 9a +st3 -> (22,0x112c) EMITTED
        DB 083h, 0c4h, 002h, 0f7h                      ; 0x35ec
        DB 0eeh, 08bh, 0f8h, 08bh, 046h, 0fah, 099h, 0f7h, 0feh, 050h ; 0x35f0
        CALL    FAR PTR @Op22_112c$qnv                 ; 0x35fa 9a +st3 -> (22,0x112c) EMITTED
        DB 083h                                        ; 0x35ff
        DB 0c4h, 002h, 0f7h, 0eeh, 089h, 046h, 0ech, 08bh, 046h, 0ech, 089h, 046h, 0eeh, 08bh, 046h, 0ech ; 0x3600
        DB 003h, 0c6h, 03dh, 0e0h, 001h, 07dh, 007h, 08bh, 046h, 0ech, 003h, 0c6h, 0ebh, 003h, 0b8h, 0e0h ; 0x3610
        DB 001h, 089h, 046h, 0f2h, 089h, 07eh, 0f0h, 08bh, 0c7h, 003h, 0c6h, 03dh, 080h, 002h, 07dh, 006h ; 0x3620
        DB 08bh, 0c7h, 003h, 0c6h, 0ebh, 003h, 0b8h, 080h, 002h, 089h, 046h, 0f4h, 016h, 08dh, 046h, 0eeh ; 0x3630
        DB 050h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h ; 0x3640
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x364e 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x3653
        CALL    FAR PTR @Op35_17b8$qnv                 ; 0x3656 9a +st3 -> (35,0x17b8) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh                ; 0x365b
        DB 011h, 066h, 0ffh, 046h, 0e8h, 066h, 00fh, 0bfh, 046h, 008h, 066h, 03bh, 046h, 0e8h, 00fh, 08fh ; 0x3660
        DB 06eh, 0ffh, 066h, 06ah, 000h, 00eh, 0e8h, 09ch, 0d5h, 083h, 0c4h, 004h, 00eh, 0e8h, 030h, 0dah ; 0x3670
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3680

SEG05C  ENDS
        END
