; UB702038.ASM - UNLOCK.EXE ord-5 cell [0x1b70,0x2038) (1224 B of 15985; seg 5 gid 0x1020, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 89e05c503f537b3f388b125f20c2dac6 fixups 22 span 1224 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x115, (11,*) x6, (17,*) x3, (19,*) x4, (20,*) x4, (21,*) x32, (22,*) x9, (29,*) x5, (31,*) x30, (33,*) x4, (35,*) x19, (36,*) x16, (37,*) x17, (38,*) x12, (4,*) x1, (8,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op5_* set (x30)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG05C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PA2B pad was - between the SEG4C chain's last cell (HC511F3E) and the SEG06C cell (H0000F8); ticket 001-exe-w10bc, the S43PA2B retirement - SEG05C was its only coverage since the W-9 head shrink; DEF ordinal 5 by first appearance); WORD SEGDEF at the 0x1b70 start; mints 21 (the relay mint law: every walked fn start of this side; the EXT43 @Op5_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op35_189d$qnv:FAR

        PUBLIC  @Op5_1b70$qnv
        PUBLIC  @Op5_1c2b$qnv
        PUBLIC  @Op5_1c5d$qnv
        PUBLIC  @Op5_1c9a$qnv
        PUBLIC  @Op5_1cfb$qnv
        PUBLIC  @Op5_1d5c$qnv
        PUBLIC  @Op5_1da7$qnv
        PUBLIC  @Op5_1df2$qnv
        PUBLIC  @Op5_1e20$qnv
        PUBLIC  @Op5_1e5b$qnv
        PUBLIC  @Op5_1e8a$qnv
        PUBLIC  @Op5_1eb5$qnv
        PUBLIC  @Op5_1ee9$qnv
        PUBLIC  @Op5_1f14$qnv
        PUBLIC  @Op5_1f39$qnv
        PUBLIC  @Op5_1f5b$qnv
        PUBLIC  @Op5_1f7d$qnv
        PUBLIC  @Op5_1fbb$qnv
        PUBLIC  @Op5_1fe3$qnv
        PUBLIC  @Op5_2005$qnv
        PUBLIC  @Op5_201d$qnv

SEG05C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG05C

FN1b70:
@Op5_1b70$qnv:                          ; = FN1B70 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1b70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b7d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0f6h, 0feh, 083h, 0c4h, 004h, 0c4h ; 0x1b82
        DB 05eh, 006h, 026h, 083h, 07fh, 01eh, 000h, 075h, 02ah, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 031h ; 0x1b90
        DB 000h, 075h, 020h                            ; 0x1ba0
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x1ba3 9a +st3 -> (35,0x189d) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h ; 0x1ba8
        DB 010h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 03ah, 07eh, 008h, 0c4h, 05eh, 006h, 026h, 0c6h ; 0x1bb0
        DB 047h, 031h, 001h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 01eh, 026h, 0ffh, 047h, 01eh, 06bh, 0c0h ; 0x1bc0
        DB 00dh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 020h, 026h, 08bh, 057h, 002h, 026h, 003h, 007h, 089h ; 0x1bd0
        DB 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 08ah, 046h, 00ah, 026h, 088h, 007h, 0c4h, 05eh ; 0x1be0
        DB 0fah, 066h, 08bh, 046h, 012h, 066h, 026h, 089h, 047h, 001h, 0c4h, 05eh, 0fah, 066h, 08bh, 046h ; 0x1bf0
        DB 00ch, 066h, 026h, 089h, 047h, 005h, 0c4h, 05eh, 0fah, 08bh, 046h, 010h, 026h, 089h, 047h, 009h ; 0x1c00
        DB 0c4h, 05eh, 0fah, 08ah, 046h, 016h, 026h, 088h, 047h, 00bh, 0c4h, 05eh, 0fah, 08ah, 046h, 018h ; 0x1c10
        DB 026h, 088h, 047h, 00ch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1c20
FN1c2b:
@Op5_1c2b$qnv:                          ; = FN1C2B (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x1c2b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1c30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c37 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 06ah, 000h                      ; 0x1c3c
        DB 066h, 0ffh, 076h, 00ch, 06ah, 000h, 066h, 06ah, 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x1c40
        DB 076h, 006h, 00eh, 0e8h, 01ah, 0ffh, 083h, 0c4h, 014h, 01fh, 05dh, 04dh, 0cbh ; 0x1c50; e8 -> 0x1b70 intra-cell
FN1c5d:
@Op5_1c5d$qnv:                          ; = FN1C5D (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x1c5d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1c60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c69 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 00fh                                  ; 0x1c6e
        DB 0bfh, 046h, 00ah, 066h, 050h, 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0aah ; 0x1c70; e8 -> 0x1c2b intra-cell
        DB 0ffh, 083h, 0c4h, 00ah, 066h, 06ah, 0ffh, 06ah, 003h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x1c80
        DB 0e8h, 098h, 0ffh, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x1c90; e8 -> 0x1c2b intra-cell
FN1c9a:
@Op5_1c9a$qnv:                          ; = FN1C9A (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x1c9a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1ca0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1ca6 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 00fh, 0bfh, 046h, 00ah                ; 0x1cab
        DB 066h, 050h, 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 06dh, 0ffh, 083h, 0c4h ; 0x1cb0; e8 -> 0x1c2b intra-cell
        DB 00ah, 066h, 00fh, 0bfh, 046h, 00eh, 066h, 0c1h, 0e0h, 010h, 08bh, 056h, 00ch, 066h, 00fh, 0b7h ; 0x1cc0
        DB 0d2h, 066h, 00bh, 0c2h, 066h, 050h, 06ah, 002h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x1cd0; e8 -> 0x1c2b intra-cell
        DB 049h, 0ffh, 083h, 0c4h, 00ah, 066h, 06ah, 0ffh, 06ah, 003h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1ce0
        DB 00eh, 0e8h, 037h, 0ffh, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x1cf0; e8 -> 0x1c2b intra-cell
FN1cfb:
@Op5_1cfb$qnv:                          ; = FN1CFB (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x1cfb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1d00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1d07 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 00fh, 0bfh, 046h                      ; 0x1d0c
        DB 00ah, 066h, 050h, 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 00ch, 0ffh, 083h ; 0x1d10; e8 -> 0x1c2b intra-cell
        DB 0c4h, 00ah, 066h, 00fh, 0bfh, 046h, 00eh, 066h, 0c1h, 0e0h, 010h, 08bh, 056h, 00ch, 066h, 00fh ; 0x1d20
        DB 0b7h, 0d2h, 066h, 00bh, 0c2h, 066h, 050h, 06ah, 006h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x1d30
        DB 0e8h, 0e8h, 0feh, 083h, 0c4h, 00ah, 066h, 06ah, 0ffh, 06ah, 003h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1d40; e8 -> 0x1c2b intra-cell
        DB 006h, 00eh, 0e8h, 0d6h, 0feh, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x1d50; e8 -> 0x1c2b intra-cell
FN1d5c:
@Op5_1d5c$qnv:                          ; = FN1D5C (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x1d5c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1d60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1d68 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 00fh, 0bfh                            ; 0x1d6d
        DB 046h, 00ch, 066h, 0c1h, 0e0h, 010h, 08bh, 056h, 00ah, 066h, 00fh, 0b7h, 0d2h, 066h, 00bh, 0c2h ; 0x1d70
        DB 066h, 050h, 06ah, 002h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 09dh, 0feh, 083h, 0c4h ; 0x1d80; e8 -> 0x1c2b intra-cell
        DB 00ah, 066h, 06ah, 0ffh, 06ah, 003h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 08bh, 0feh ; 0x1d90; e8 -> 0x1c2b intra-cell
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh    ; 0x1da0
FN1da7:
@Op5_1da7$qnv:                          ; = FN1DA7 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1da7
        DB 0d8h, 033h, 0c0h                            ; 0x1db0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1db3 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 00fh, 0bfh, 046h, 00ch, 066h, 0c1h, 0e0h ; 0x1db8
        DB 010h, 08bh, 056h, 00ah, 066h, 00fh, 0b7h, 0d2h, 066h, 00bh, 0c2h, 066h, 050h, 06ah, 006h, 0ffh ; 0x1dc0
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 052h, 0feh, 083h, 0c4h, 00ah, 066h, 06ah, 0ffh, 06ah ; 0x1dd0; e8 -> 0x1c2b intra-cell
        DB 003h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 040h, 0feh, 083h, 0c4h, 00ah, 01fh, 05dh ; 0x1de0; e8 -> 0x1c2b intra-cell
        DB 04dh, 0cbh                                  ; 0x1df0
FN1df2:
@Op5_1df2$qnv:                          ; = FN1DF2 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1df2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1dfe 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h, 00ah, 06bh, 0c0h, 0ffh, 066h, 098h, 066h, 050h, 06ah, 003h, 0ffh ; 0x1e03
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 012h, 0feh, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x1e10; e8 -> 0x1c2b intra-cell
FN1e20:
@Op5_1e20$qnv:                          ; = FN1E20 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1e20
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1e2c 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah, 046h, 014h, 050h, 0ffh, 076h, 012h, 066h, 00fh, 0bfh, 046h, 00ah, 066h, 050h, 0ffh ; 0x1e31
        DB 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 06ah, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1e40
        DB 00eh, 0e8h, 01ch, 0fdh, 083h, 0c4h, 014h, 01fh, 05dh, 04dh, 0cbh ; 0x1e50; e8 -> 0x1b70 intra-cell
FN1e5b:
@Op5_1e5b$qnv:                          ; = FN1E5B (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x1e5b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1e60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1e67 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 06ah                      ; 0x1e6c
        DB 005h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0b0h, 0fdh, 083h, 0c4h, 00ah, 0c4h, 05eh ; 0x1e70; e8 -> 0x1c2b intra-cell
        DB 006h, 026h, 0c6h, 047h, 02fh, 001h, 01fh, 05dh, 04dh, 0cbh ; 0x1e80
FN1e8a:
@Op5_1e8a$qnv:                          ; = FN1E8A (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x1e8a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1e90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1e96 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 00fh, 0bfh, 046h, 00ah                ; 0x1e9b
        DB 066h, 050h, 06ah, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 07dh, 0fdh, 083h, 0c4h ; 0x1ea0; e8 -> 0x1c2b intra-cell
        DB 00ah, 01fh, 05dh, 04dh, 0cbh                ; 0x1eb0
FN1eb5:
@Op5_1eb5$qnv:                          ; = FN1EB5 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x1eb5
        DB 0c0h                                        ; 0x1ec0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1ec1 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 06ah, 000h, 066h, 06ah, 000h, 0ffh, 076h, 00eh ; 0x1ec6
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 06ah, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x1ed0; e8 -> 0x1b70 intra-cell
        DB 08eh, 0fch, 083h, 0c4h, 014h, 01fh, 05dh, 04dh, 0cbh ; 0x1ee0
FN1ee9:
@Op5_1ee9$qnv:                          ; = FN1EE9 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1ee9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x1ef0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1ef5 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 00fh, 0bfh, 046h, 00ah, 066h          ; 0x1efa
        DB 050h, 06ah, 00bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 01eh, 0fdh, 083h, 0c4h, 00ah ; 0x1f00; e8 -> 0x1c2b intra-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1f10
FN1f14:
@Op5_1f14$qnv:                          ; = FN1F14 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1f14
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1f20 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 014h, 026h, 08bh, 007h, 01fh ; 0x1f25
        DB 05dh, 04dh, 0cbh, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x1f30
FN1f39:
@Op5_1f39$qnv:                          ; = FN1F39 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1f39
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x1f40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1f45 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h          ; 0x1f4a
        DB 01eh, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x1f50
FN1f5b:
@Op5_1f5b$qnv:                          ; = FN1F5B (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x1f5b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1f60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1f67 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h                      ; 0x1f6c
        DB 08bh, 047h, 034h, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x1f70
FN1f7d:
@Op5_1f7d$qnv:                          ; = FN1F7D (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x1f7d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1f80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1f8a 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h                                        ; 0x1f8f
        DB 0a1h, 0e6h, 008h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 018h, 066h ; 0x1f90
        DB 00fh, 0a4h, 0c2h, 010h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 066h, 08bh, 046h, 0fah, 066h ; 0x1fa0
        DB 00fh, 0a4h, 0c2h, 010h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1fb0
FN1fbb:
@Op5_1fbb$qnv:                          ; = FN1FBB (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x1fbb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1fc0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1fc7 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h                      ; 0x1fcc
        DB 08bh, 057h, 042h, 026h, 08bh, 047h, 040h, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 01fh ; 0x1fd0
        DB 05dh, 04dh, 0cbh                            ; 0x1fe0
FN1fe3:
@Op5_1fe3$qnv:                          ; = FN1FE3 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1fe3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1fef 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 036h, 01fh, 05dh, 04dh, 0cbh, 033h ; 0x1ff4
        DB 0c0h, 01fh, 05dh, 04dh, 0cbh                ; 0x2000
FN2005:
@Op5_2005$qnv:                          ; = FN2005 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x2005
        DB 0c0h                                        ; 0x2010
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2011 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a1h, 030h, 05ah, 01fh, 05dh, 04dh, 0cbh    ; 0x2016
FN201d:
@Op5_201d$qnv:                          ; = FN201D (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x201d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2020
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2029 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h                                  ; 0x202e
        DB 006h, 0a3h, 030h, 05ah, 01fh, 05dh, 04dh, 0cbh ; 0x2030

SEG05C  ENDS
        END
