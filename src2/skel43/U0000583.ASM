; U0000583.ASM - UNLOCK.EXE ord-5 cell [0x0000,0x0583) (1411 B of 15985; seg 5 gid 0x1020, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 5ed092ce7c4808afa7ac8710976145f5 fixups 35 span 1411 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x115, (11,*) x6, (17,*) x3, (19,*) x4, (20,*) x4, (21,*) x32, (22,*) x9, (29,*) x5, (31,*) x30, (33,*) x4, (35,*) x19, (36,*) x16, (37,*) x17, (38,*) x12, (4,*) x1, (8,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op5_* set (x30)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG05C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PA2B pad was - between the SEG4C chain's last cell (HC511F3E) and the SEG06C cell (H0000F8); ticket 001-exe-w10bc, the S43PA2B retirement - SEG05C was its only coverage since the W-9 head shrink; DEF ordinal 5 by first appearance); WORD SEGDEF at the 0x0000 start; mints 9 (the relay mint law: every walked fn start of this side; the EXT43 @Op5_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op17_0309$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op31_223e$qnv:FAR
        EXTRN   @Op31_3c0e$qnv:FAR
        EXTRN   @Op31_3d62$qnv:FAR
        EXTRN   @Op31_5dbf$qnv:FAR
        EXTRN   @Op36_0de0$qnv:FAR
        EXTRN   @Op36_0f10$qnv:FAR
        EXTRN   @Op38_0000$qnv:FAR
        EXTRN   @Op38_0060$qnv:FAR
        EXTRN   @Op38_04d4$qnv:FAR
        EXTRN   @Op38_0534$qnv:FAR
        EXTRN   @Op38_074d$qnv:FAR

        PUBLIC  @Op5_0000$qnv
        PUBLIC  @Op5_0021$qnv
        PUBLIC  @Op5_0048$qnv
        PUBLIC  @Op5_013b$qnv
        PUBLIC  @Op5_01b0$qnv
        PUBLIC  @Op5_020e$qnv
        PUBLIC  @Op5_026b$qnv
        PUBLIC  @Op5_03da$qnv
        PUBLIC  @Op5_0434$qnv

SEG05C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG05C

FN0000:
@Op5_0000$qnv:                          ; = FN0000 (the SEG05C wiring public, relay mint law)
; FIDRQQ re-homed to the frame-0 ABSOLUTE public 05c32h (readout 091):
; the segment-relative (5,0) form overflowed TLINK's fixup x438 (boot 8);
; fp_sidecar.py synthesizes the S1FPINI2-shape absolute PUBDEF at window.
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 006h, 0dch, 008h, 001h, 08bh, 016h, 0e0h, 008h, 0a1h, 0deh, 008h, 01fh, 05dh, 04dh ; 0x0011
        DB 0cbh                                        ; 0x0020
FN0021:
@Op5_0021$qnv:                          ; = FN0021 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0021
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x002d 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 007h ; 0x0032; e8 -> 0x0048 intra-cell
        DB 000h, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x0040
FN0048:
@Op5_0048$qnv:                          ; = FN0048 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0048
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x0050
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0055 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 066h, 083h, 07eh, 00eh, 000h          ; 0x005a
        DB 074h, 007h, 0c4h, 05eh, 00eh, 026h, 0c6h, 007h, 000h, 066h, 083h, 03eh, 030h, 04dh, 000h, 00fh ; 0x0060
        DB 084h, 0adh, 000h, 066h, 0a1h, 030h, 04dh, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 066h, 026h ; 0x0070
        DB 08bh, 047h, 004h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 030h, 000h, 074h ; 0x0080
        DB 026h, 066h, 083h, 07eh, 00eh, 000h, 074h, 01dh, 066h, 0ffh, 076h, 006h, 0ffh, 076h, 0fch, 0ffh ; 0x0090
        DB 076h, 0fah, 090h, 00eh, 0e8h, 094h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 007h, 0c4h, 05eh ; 0x00a0; e8 -> 0x013b intra-cell
        DB 00eh, 026h, 0c6h, 007h, 001h, 0ebh, 05ch, 066h, 0ffh, 076h, 006h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x00b0
        DB 0fah, 090h, 00eh, 0e8h, 075h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 046h, 066h, 083h, 07eh ; 0x00c0; e8 -> 0x013b intra-cell
        DB 00ah, 000h, 074h, 031h, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 03eh, 001h, 075h, 016h, 066h, 0ffh ; 0x00d0
        DB 076h, 006h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x00e0
        CALL    FAR PTR @Op17_0309$qnv                 ; 0x00e8 9a +st3 -> (17,0x0309) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x00ed
        DB 08bh, 0f0h, 0ebh, 007h, 0c4h, 05eh, 0fah, 026h, 08bh, 077h, 03eh, 00bh, 0f6h, 074h, 006h, 0c4h ; 0x00f0
        DB 05eh, 00ah, 026h, 089h, 037h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh ; 0x0100
        DB 05dh, 04dh, 0cbh, 066h, 08bh, 046h, 0fah, 066h, 03bh, 006h, 030h, 04dh, 00fh, 085h, 05bh, 0ffh ; 0x0110
        DB 066h, 083h, 07eh, 00ah, 000h, 074h, 008h, 0c4h, 05eh, 00ah, 026h, 0c7h, 007h, 000h, 000h, 033h ; 0x0120
        DB 0d2h, 033h, 0c0h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0130
FN013b:
@Op5_013b$qnv:                          ; = FN013B (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x013b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0140
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0147 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h                      ; 0x014c
        DB 000h, 074h, 057h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 02ch, 000h, 074h, 01ah, 08bh, 046h, 006h ; 0x0150
        DB 005h, 024h, 000h, 0ffh, 076h, 008h, 050h, 066h, 0ffh, 076h, 00ah ; 0x0160
        CALL    FAR PTR @Op36_0f10$qnv                 ; 0x016b 9a +st3 -> (36,0x0f10) EMITTED
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 033h, 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 02bh, 047h ; 0x0170
        DB 018h, 050h, 0c4h, 05eh, 006h, 08bh, 046h, 00ch, 026h, 02bh, 047h, 01ah, 050h, 0c4h, 05eh, 006h ; 0x0180
        DB 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; 0x0190
        CALL    FAR PTR @Op31_3c0e$qnv                 ; 0x0198 9a +st3 -> (31,0x3c0e) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x019d
        DB 00ah, 0c0h, 074h, 006h, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x01a0
FN01b0:
@Op5_01b0$qnv:                          ; = FN01B0 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x01b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x01bc 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 018h, 0c4h ; 0x01c1
        DB 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; 0x01d0
        CALL    FAR PTR @Op31_3d62$qnv                 ; 0x01da 9a +st3 -> (31,0x3d62) EMITTED
        DB 083h                                        ; 0x01df
        DB 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 02ch, 000h, 074h, 01eh, 0ffh, 076h, 00ch, 0ffh ; 0x01e0
        DB 076h, 00ah, 08bh, 046h, 006h, 005h, 024h, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 00ch, 0ffh ; 0x01f0
        DB 076h, 00ah                                  ; 0x0200
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x0202 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh    ; 0x0207
FN020e:
@Op5_020e$qnv:                          ; = FN020E (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x020e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0210
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x021a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh                                        ; 0x021f
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 004h, 0c4h, 05eh, 006h ; 0x0220
        DB 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h    ; 0x0230
        CALL    FAR PTR @Op31_3d62$qnv                 ; 0x0237 9a +st3 -> (31,0x3d62) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h                      ; 0x023c
        DB 05eh, 006h, 026h, 080h, 07fh, 008h, 000h, 074h, 01eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 08bh ; 0x0240
        DB 046h, 006h, 005h, 009h, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0250
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x025f 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh    ; 0x0264
FN026b:
@Op5_026b$qnv:                          ; = FN026B (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x026b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h ; 0x0270
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0278 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h                            ; 0x027d
        DB 006h, 066h, 03bh, 046h, 00ah, 075h, 007h, 0c6h, 046h, 0fdh, 001h, 0e9h, 042h, 001h, 016h, 08dh ; 0x0280
        DB 046h, 0f4h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 013h, 0ffh, 083h, 0c4h, 008h ; 0x0290; e8 -> 0x01b0 intra-cell
        DB 016h, 08dh, 046h, 0ech, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h, 001h, 0ffh, 083h ; 0x02a0; e8 -> 0x01b0 intra-cell
        DB 0c4h, 008h, 016h, 08dh, 046h, 0e4h, 050h, 016h, 08dh, 046h, 0ech, 050h, 016h, 08dh, 046h, 0f4h ; 0x02b0
        DB 050h                                        ; 0x02c0
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x02c1 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h, 00ch, 00ah, 0c0h, 00fh, 084h, 0fdh, 000h, 0c4h ; 0x02c6
        DB 05eh, 006h, 066h, 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h, 0ffh ; 0x02d0
        DB 077h, 014h                                  ; 0x02e0
        CALL    FAR PTR @Op31_223e$qnv                 ; 0x02e2 9a +st3 -> (31,0x223e) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0e2h, 089h, 046h, 0e0h ; 0x02e7
        DB 0c4h, 05eh, 00ah, 066h, 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 016h, 026h ; 0x02f0
        DB 0ffh, 077h, 014h                            ; 0x0300
        CALL    FAR PTR @Op31_223e$qnv                 ; 0x0303 9a +st3 -> (31,0x223e) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0deh, 089h, 046h ; 0x0308
        DB 0dch                                        ; 0x0310
        CALL    FAR PTR @Op38_0000$qnv                 ; 0x0311 9a +st3 -> (38,0x0000) EMITTED
        DB 089h, 056h, 0dah, 089h, 046h, 0d8h, 066h, 083h, 07eh, 0e0h ; 0x0316
        DB 000h, 074h, 064h, 0c4h, 05eh, 0e0h, 066h, 026h, 083h, 03fh, 000h, 074h, 05ah, 066h, 083h, 07eh ; 0x0320
        DB 0dch, 000h, 074h, 053h, 0c4h, 05eh, 0dch, 066h, 026h, 083h, 03fh, 000h, 074h, 049h, 066h, 083h ; 0x0330
        DB 07eh, 0d8h, 000h, 074h, 042h, 0c4h, 05eh, 0d8h, 066h, 026h, 083h, 03fh, 000h, 074h, 038h, 0ffh ; 0x0340
        DB 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h, 0deh, 0ffh, 076h, 0dch, 0ffh, 076h, 0e2h, 0ffh, 076h ; 0x0350
        DB 0e0h                                        ; 0x0360
        CALL    FAR PTR @Op38_04d4$qnv                 ; 0x0361 9a +st3 -> (38,0x04d4) EMITTED
        DB 083h, 0c4h, 00ch, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h ; 0x0366
        CALL    FAR PTR @Op38_074d$qnv                 ; 0x036f 9a +st3 -> (38,0x074d) EMITTED
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x0374
        DB 033h, 0c0h, 088h, 046h, 0fdh, 0ebh, 004h, 0c6h, 046h, 0fdh, 000h, 066h, 083h, 07eh, 0e0h, 000h ; 0x0380
        DB 074h, 00eh, 0ffh, 076h, 0e2h, 0ffh, 076h, 0e0h ; 0x0390
        CALL    FAR PTR @Op38_0060$qnv                 ; 0x0398 9a +st3 -> (38,0x0060) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x039d
        DB 066h, 083h, 07eh, 0dch, 000h, 074h, 00eh, 0ffh, 076h, 0deh, 0ffh, 076h, 0dch ; 0x03a0
        CALL    FAR PTR @Op38_0060$qnv                 ; 0x03ad 9a +st3 -> (38,0x0060) EMITTED
        DB 083h, 0c4h, 004h, 066h, 083h, 07eh, 0d8h, 000h, 074h, 00eh, 0ffh, 076h, 0dah, 0ffh ; 0x03b2
        DB 076h, 0d8h                                  ; 0x03c0
        CALL    FAR PTR @Op38_0060$qnv                 ; 0x03c2 9a +st3 -> (38,0x0060) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 004h, 0c6h, 046h, 0fdh, 000h ; 0x03c7
        DB 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x03d0
FN03da:
@Op5_03da$qnv:                          ; = FN03DA (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x03da
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x03e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x03e6 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh                ; 0x03eb
        DB 047h, 002h, 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 002h, 07ch, 033h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x03f0
        DB 047h, 006h, 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 006h, 07fh, 023h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x0400
        DB 007h, 0c4h, 05eh, 00ah, 026h, 03bh, 007h, 07ch, 015h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h ; 0x0410
        DB 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 004h, 07fh, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h ; 0x0420
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0430
FN0434:
@Op5_0434$qnv:                          ; = FN0434 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01eh ; 0x0434
        DB 000h                                        ; 0x0440
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0441 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 046h, 0fdh, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 037h ; 0x0446
        CALL    FAR PTR @Op31_5dbf$qnv                 ; 0x0450 9a +st3 -> (31,0x5dbf) EMITTED
        DB 083h, 0c4h, 002h, 016h, 08dh, 046h, 0f4h, 050h, 066h, 0ffh, 076h ; 0x0455
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h    ; 0x0460
        CALL    FAR PTR @Op31_3d62$qnv                 ; 0x0467 9a +st3 -> (31,0x3d62) EMITTED
        DB 083h, 0c4h, 00ch, 016h                      ; 0x046c
        DB 08dh, 046h, 0ech, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 00eh, 0e8h, 032h, 0fdh, 083h, 0c4h ; 0x0470; e8 -> 0x01b0 intra-cell
        DB 008h, 016h, 08dh, 046h, 0ech, 050h, 016h, 08dh, 046h, 0f4h, 050h, 00eh, 0e8h, 04bh, 0ffh, 083h ; 0x0480; e8 -> 0x03da intra-cell
        DB 0c4h, 008h, 00ah, 0c0h, 00fh, 084h, 0e1h, 000h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x0490
        DB 076h, 006h                                  ; 0x04a0
        CALL    FAR PTR @Op31_223e$qnv                 ; 0x04a2 9a +st3 -> (31,0x223e) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0eah, 089h, 046h, 0e8h ; 0x04a7
        DB 0c4h, 05eh, 00eh, 066h, 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 016h, 026h ; 0x04b0
        DB 0ffh, 077h, 014h                            ; 0x04c0
        CALL    FAR PTR @Op31_223e$qnv                 ; 0x04c3 9a +st3 -> (31,0x223e) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0e6h, 089h, 046h ; 0x04c8
        DB 0e4h                                        ; 0x04d0
        CALL    FAR PTR @Op38_0000$qnv                 ; 0x04d1 9a +st3 -> (38,0x0000) EMITTED
        DB 089h, 056h, 0e2h, 089h, 046h, 0e0h, 066h, 083h, 07eh, 0e8h ; 0x04d6
        DB 000h, 074h, 057h, 0c4h, 05eh, 0e8h, 066h, 026h, 083h, 03fh, 000h, 074h, 04dh, 0c4h, 05eh, 0e4h ; 0x04e0
        DB 066h, 026h, 083h, 03fh, 000h, 074h, 043h, 066h, 083h, 07eh, 0e4h, 000h, 074h, 03ch, 066h, 083h ; 0x04f0
        DB 07eh, 0e0h, 000h, 074h, 035h, 0c4h, 05eh, 0e0h, 066h, 026h, 083h, 03fh, 000h, 074h, 02bh, 0ffh ; 0x0500
        DB 076h, 0e2h, 0ffh, 076h, 0e0h, 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h, 0ffh, 076h, 0eah, 0ffh, 076h ; 0x0510
        DB 0e8h                                        ; 0x0520; e8 -> 0x04bd intra-cell
        CALL    FAR PTR @Op38_0534$qnv                 ; 0x0521 9a +st3 -> (38,0x0534) EMITTED
        DB 083h, 0c4h, 00ch, 0ffh, 076h, 0e2h, 0ffh, 076h, 0e0h ; 0x0526
        CALL    FAR PTR @Op38_074d$qnv                 ; 0x052f 9a +st3 -> (38,0x074d) EMITTED
        DB 083h, 0c4h, 004h, 088h, 046h, 0fdh, 066h, 083h, 07eh, 0e8h, 000h, 074h ; 0x0534
        DB 00eh, 0ffh, 076h, 0eah, 0ffh, 076h, 0e8h    ; 0x0540; e8 -> 0x04e3 intra-cell
        CALL    FAR PTR @Op38_0060$qnv                 ; 0x0547 9a +st3 -> (38,0x0060) EMITTED
        DB 083h, 0c4h, 004h, 066h                      ; 0x054c
        DB 083h, 07eh, 0e4h, 000h, 074h, 00eh, 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h ; 0x0550
        CALL    FAR PTR @Op38_0060$qnv                 ; 0x055c 9a +st3 -> (38,0x0060) EMITTED
        DB 083h, 0c4h, 004h, 066h, 083h, 07eh, 0e0h, 000h, 074h, 00eh, 0ffh, 076h, 0e2h, 0ffh, 076h ; 0x0561
        DB 0e0h                                        ; 0x0570
        CALL    FAR PTR @Op38_0060$qnv                 ; 0x0571 9a +st3 -> (38,0x0060) EMITTED
        DB 083h, 0c4h, 004h, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh ; 0x0576
        DB 05dh, 04dh, 0cbh                            ; 0x0580

SEG05C  ENDS
        END
