; HB72206C.ASM - HH16.EXE ord-5 cell [0x1b72,0x206c) (1274 B of 15689; seg 5 gid 0x1020, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 5e1c772e7eb8a7e0a2f8b2f0fff17414 fixups 27 span 1274 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x115, (11,*) x6, (17,*) x3, (19,*) x4, (20,*) x4, (21,*) x32, (22,*) x7, (29,*) x5, (31,*) x30, (33,*) x4, (35,*) x19, (36,*) x16, (37,*) x15, (38,*) x12, (4,*) x1, (8,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op5_* set (x30)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG05C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PA2B pad was - between the SEG4C chain's last cell (HC511F3E) and the SEG06C cell (H0000F8); ticket 001-exe-w10bc, the S43PA2B retirement - SEG05C was its only coverage since the W-9 head shrink; DEF ordinal 5 by first appearance); WORD SEGDEF at the 0x1b72 start; mints 20 (the relay mint law: every walked fn start of this side; the EXT43 @Op5_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_0e39$qnv:FAR
        EXTRN   @Op33_0073$qnv:FAR
        EXTRN   @Op36_0c32$qnv:FAR
        EXTRN   @Op36_0de0$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR

        PUBLIC  @Op5_1b72$qnv
        PUBLIC  @Op5_1bd3$qnv
        PUBLIC  @Op5_1c34$qnv
        PUBLIC  @Op5_1c7f$qnv
        PUBLIC  @Op5_1cca$qnv
        PUBLIC  @Op5_1cf8$qnv
        PUBLIC  @Op5_1d33$qnv
        PUBLIC  @Op5_1d62$qnv
        PUBLIC  @Op5_1d8d$qnv
        PUBLIC  @Op5_1dc1$qnv
        PUBLIC  @Op5_1dec$qnv
        PUBLIC  @Op5_1e11$qnv
        PUBLIC  @Op5_1e33$qnv
        PUBLIC  @Op5_1e55$qnv
        PUBLIC  @Op5_1e93$qnv
        PUBLIC  @Op5_1ebb$qnv
        PUBLIC  @Op5_1edd$qnv
        PUBLIC  @Op5_1ef5$qnv
        PUBLIC  @Op5_1f10$qnv
        PUBLIC  @Op5_201e$qnv

SEG05C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG05C

FN1b72:
@Op5_1b72$qnv:                          ; = FN1B72 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1b72
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b7e 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 00fh, 0bfh, 046h, 00ah, 066h, 050h, 06ah, 001h, 0ffh, 076h, 008h, 0ffh ; 0x1b83
        DB 076h, 006h, 00eh, 0e8h, 06dh, 0ffh, 083h, 0c4h, 00ah, 066h, 00fh, 0bfh, 046h, 00eh, 066h, 0c1h ; 0x1b90
        DB 0e0h, 010h, 08bh, 056h, 00ch, 066h, 00fh, 0b7h, 0d2h, 066h, 00bh, 0c2h, 066h, 050h, 06ah, 002h ; 0x1ba0
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 049h, 0ffh, 083h, 0c4h, 00ah, 066h, 06ah, 0ffh ; 0x1bb0
        DB 06ah, 003h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 037h, 0ffh, 083h, 0c4h, 00ah, 01fh ; 0x1bc0
        DB 05dh, 04dh, 0cbh                            ; 0x1bd0
FN1bd3:
@Op5_1bd3$qnv:                          ; = FN1BD3 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1bd3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1bdf 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 00fh, 0bfh, 046h, 00ah, 066h, 050h, 06ah, 001h, 0ffh, 076h, 008h ; 0x1be4
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 00ch, 0ffh, 083h, 0c4h, 00ah, 066h, 00fh, 0bfh, 046h, 00eh, 066h ; 0x1bf0
        DB 0c1h, 0e0h, 010h, 08bh, 056h, 00ch, 066h, 00fh, 0b7h, 0d2h, 066h, 00bh, 0c2h, 066h, 050h, 06ah ; 0x1c00
        DB 006h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e8h, 0feh, 083h, 0c4h, 00ah, 066h, 06ah ; 0x1c10
        DB 0ffh, 06ah, 003h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0d6h, 0feh, 083h, 0c4h, 00ah ; 0x1c20
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1c30
FN1c34:
@Op5_1c34$qnv:                          ; = FN1C34 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1c34
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c40 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 00fh, 0bfh, 046h, 00ch, 066h, 0c1h, 0e0h, 010h, 08bh, 056h ; 0x1c45
        DB 00ah, 066h, 00fh, 0b7h, 0d2h, 066h, 00bh, 0c2h, 066h, 050h, 06ah, 002h, 0ffh, 076h, 008h, 0ffh ; 0x1c50
        DB 076h, 006h, 00eh, 0e8h, 09dh, 0feh, 083h, 0c4h, 00ah, 066h, 06ah, 0ffh, 06ah, 003h, 0ffh, 076h ; 0x1c60
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 08bh, 0feh, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x1c70
FN1c7f:
@Op5_1c7f$qnv:                          ; = FN1C7F (the SEG05C wiring public, relay mint law)
        DB 08ch                                        ; 0x1c7f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1c80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c8b 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 00fh, 0bfh, 046h, 00ch, 066h, 0c1h, 0e0h, 010h, 08bh, 056h, 00ah, 066h, 00fh, 0b7h, 0d2h ; 0x1c90
        DB 066h, 00bh, 0c2h, 066h, 050h, 06ah, 006h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 052h ; 0x1ca0
        DB 0feh, 083h, 0c4h, 00ah, 066h, 06ah, 0ffh, 06ah, 003h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x1cb0
        DB 0e8h, 040h, 0feh, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x1cc0
FN1cca:
@Op5_1cca$qnv:                          ; = FN1CCA (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x1cca
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1cd0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1cd6 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h, 00ah, 06bh, 0c0h                ; 0x1cdb
        DB 0ffh, 066h, 098h, 066h, 050h, 06ah, 003h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 012h ; 0x1ce0
        DB 0feh, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x1cf0
FN1cf8:
@Op5_1cf8$qnv:                          ; = FN1CF8 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1cf8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x1d00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1d04 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah, 046h, 014h, 050h, 0ffh, 076h, 012h    ; 0x1d09
        DB 066h, 00fh, 0bfh, 046h, 00ah, 066h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x1d10
        DB 06ah, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 01ch, 0fdh, 083h, 0c4h, 014h, 01fh ; 0x1d20
        DB 05dh, 04dh, 0cbh                            ; 0x1d30
FN1d33:
@Op5_1d33$qnv:                          ; = FN1D33 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1d33
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1d3f 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 06ah, 005h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x1d44
        DB 0e8h, 0b0h, 0fdh, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 02fh, 001h, 01fh, 05dh ; 0x1d50
        DB 04dh, 0cbh                                  ; 0x1d60
FN1d62:
@Op5_1d62$qnv:                          ; = FN1D62 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1d62
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1d6e 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 00fh, 0bfh, 046h, 00ah, 066h, 050h, 06ah, 008h, 0ffh, 076h, 008h, 0ffh ; 0x1d73
        DB 076h, 006h, 00eh, 0e8h, 07dh, 0fdh, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x1d80
FN1d8d:
@Op5_1d8d$qnv:                          ; = FN1D8D (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x1d8d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1d90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1d99 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h                                  ; 0x1d9e
        DB 06ah, 000h, 066h, 06ah, 000h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 06ah, 00ah ; 0x1da0
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 08eh, 0fch, 083h, 0c4h, 014h, 01fh, 05dh, 04dh ; 0x1db0
        DB 0cbh                                        ; 0x1dc0
FN1dc1:
@Op5_1dc1$qnv:                          ; = FN1DC1 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1dc1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1dcd 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 00fh, 0bfh, 046h, 00ah, 066h, 050h, 06ah, 00bh, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1dd2
        DB 006h, 00eh, 0e8h, 01eh, 0fdh, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x1de0
FN1dec:
@Op5_1dec$qnv:                          ; = FN1DEC (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x1dec
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1df0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1df8 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h                            ; 0x1dfd
        DB 026h, 0c4h, 05fh, 014h, 026h, 08bh, 007h, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 01fh, 05dh, 04dh ; 0x1e00
        DB 0cbh                                        ; 0x1e10
FN1e11:
@Op5_1e11$qnv:                          ; = FN1E11 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1e11
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1e1d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 01eh, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 01fh ; 0x1e22
        DB 05dh, 04dh, 0cbh                            ; 0x1e30
FN1e33:
@Op5_1e33$qnv:                          ; = FN1E33 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1e33
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1e3f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 034h, 01fh, 05dh, 04dh, 0cbh, 033h ; 0x1e44
        DB 0c0h, 01fh, 05dh, 04dh, 0cbh                ; 0x1e50
FN1e55:
@Op5_1e55$qnv:                          ; = FN1E55 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x1e55
        DB 004h, 000h                                  ; 0x1e60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1e62 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0a1h, 0f8h, 00fh, 066h, 089h, 046h, 0fah, 0c4h ; 0x1e67
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 018h, 066h, 00fh, 0a4h, 0c2h, 010h, 08dh, 066h, 0feh, 01fh ; 0x1e70
        DB 05dh, 04dh, 0cbh, 066h, 08bh, 046h, 0fah, 066h, 00fh, 0a4h, 0c2h, 010h, 08dh, 066h, 0feh, 01fh ; 0x1e80
        DB 05dh, 04dh, 0cbh                            ; 0x1e90
FN1e93:
@Op5_1e93$qnv:                          ; = FN1E93 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1e93
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1e9f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 057h, 042h, 026h, 08bh, 047h, 040h, 01fh ; 0x1ea4
        DB 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x1eb0
FN1ebb:
@Op5_1ebb$qnv:                          ; = FN1EBB (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x1ebb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1ec0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1ec7 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h                      ; 0x1ecc
        DB 08bh, 047h, 036h, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x1ed0
FN1edd:
@Op5_1edd$qnv:                          ; = FN1EDD (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x1edd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1ee0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1ee9 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a1h, 048h                                  ; 0x1eee
        DB 063h, 01fh, 05dh, 04dh, 0cbh                ; 0x1ef0
FN1ef5:
@Op5_1ef5$qnv:                          ; = FN1EF5 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x1ef5
        DB 0c0h                                        ; 0x1f00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1f01 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h, 006h, 0a3h, 048h, 063h, 01fh, 05dh, 04dh, 0cbh ; 0x1f06
FN1f10:
@Op5_1f10$qnv:                          ; = FN1F10 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01ah, 000h ; 0x1f10
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1f1d 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 0d4h, 062h, 0ffh, 036h, 0d2h, 062h ; 0x1f22
        CALL    FAR PTR @Op20_0e39$qnv                 ; 0x1f2f 9a +st3 -> (20,0x0e39) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0eeh, 050h, 016h, 08dh, 046h, 0f6h ; 0x1f34
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h    ; 0x1f40
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x1f47 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h, 00ch, 088h                      ; 0x1f4c
        DB 046h, 0e5h, 016h, 08dh, 046h, 0e6h, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 00ch, 0ffh ; 0x1f50
        DB 076h, 00ah                                  ; 0x1f60
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x1f62 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h, 00ch, 088h, 046h, 0e4h, 080h, 07eh, 0e5h ; 0x1f67
        DB 000h, 074h, 01dh, 080h, 07eh, 0e4h, 000h, 074h, 017h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h ; 0x1f70
        DB 08dh, 046h, 0e6h, 050h, 016h, 08dh, 046h, 0eeh, 050h ; 0x1f80
        CALL    FAR PTR @Op33_0073$qnv                 ; 0x1f89 9a +st3 -> (33,0x0073) EMITTED
        DB 0ebh, 071h                                  ; 0x1f8e
        DB 080h, 07eh, 0e5h, 000h, 074h, 029h, 0c4h, 05eh, 00eh, 08bh, 046h, 0eeh, 026h, 089h, 007h, 0c4h ; 0x1f90
        DB 05eh, 00eh, 08bh, 046h, 0f0h, 026h, 089h, 047h, 002h, 0c4h, 05eh, 00eh, 08bh, 046h, 0f2h, 026h ; 0x1fa0
        DB 089h, 047h, 004h, 0c4h, 05eh, 00eh, 08bh, 046h, 0f4h, 026h, 089h, 047h, 006h, 0ebh, 045h, 080h ; 0x1fb0
        DB 07eh, 0e4h, 000h, 074h, 029h, 0c4h, 05eh, 00eh, 08bh, 046h, 0e6h, 026h, 089h, 007h, 0c4h, 05eh ; 0x1fc0
        DB 00eh, 08bh, 046h, 0e8h, 026h, 089h, 047h, 002h, 0c4h, 05eh, 00eh, 08bh, 046h, 0eah, 026h, 089h ; 0x1fd0
        DB 047h, 004h, 0c4h, 05eh, 00eh, 08bh, 046h, 0ech, 026h, 089h, 047h, 006h, 0ebh, 016h, 06ah, 000h ; 0x1fe0
        DB 06ah, 000h, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x1ff0
        CALL    FAR PTR @Op36_0c32$qnv                 ; 0x1ffc 9a +st3 -> (36,0x0c32) EMITTED
        DB 083h, 0c4h, 00ch, 080h, 07eh, 0e5h, 000h, 075h, 006h, 080h, 07eh, 0e4h, 000h, 074h, 005h ; 0x2001
        DB 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2010
FN201e:
@Op5_201e$qnv:                          ; = FN201E (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x201e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2020
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x202a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h                                        ; 0x202f
        DB 05eh, 006h, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h ; 0x2030
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x203a 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h                                        ; 0x203f
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 020h, 000h, 000h, 000h, 000h, 0c4h, 05eh ; 0x2040
        DB 006h, 066h, 026h, 0c7h, 047h, 008h, 061h, 06eh, 069h, 06dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x2050
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x2060 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x2065

SEG05C  ENDS
        END
