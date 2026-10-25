; U00003BD.ASM - UNLOCK.EXE ord-23 cell [0x0000,0x03bd) (957 B of 4307; seg 23 gid 0x10b0, relay band; the U-side chain, correspondence by chain index).
; ; RELAY-SIZE TWIN (re-measured this round, the exe_twin.py law + the
;         relay_scope.py exact alignment): len HH16 4,315 / UNLOCK 4,307
;         (delta +8); fn counts 45/45 EQUAL, span tables PER BINARY
;         (correspondence by chain index); fixup tables 150/150 records;
;         the size difference is a per-ord shift staircase of 2 localized
;         step events +9@0x0afc -1@0x0da8; masked non-fixup twin delta
;         1332 B in [[19, 21], [100, 102], [291, 293], [332, 334], [360,
;         362], [380, 382], [394, 400], [472, 478], [493, 495], [512,
;         514], [529, 531], [545, 558], [597, 602], [614, 620], [661,
;         674], [689, 691], [736, 738], [753, 755], [861, 863], [906,
;         908], [930, 936], [1075, 1077], [1115, 1117], [1149, 1151],
;         [1185, 1187], [1216, 1218], [1609, 1615], [1818, 1820], [1830,
;         1832], [1860, 1869], [1900, 1915], [1925, 1927], [1942, 1944],
;         [1952, 1954], [1967, 1969], [1993, 2008], [2056, 2057], [2082,
;         2097], [2178, 2197], [2267, 2280], [2407, 2422], [2438, 2440],
;         [2453, 2462], [2606, 2608], [2619, 2625], [2687, 2707], [2760,
;         3233], [3296, 3331], [3344, 3362], [3370, 4307]] clusters.
; H bodies from HH16 bytes, U bodies from UNLOCK bytes (per-side cells, DB-verbatim from each binary's own iso window; EMITTED cross-segment rows carry that side's targets - the EXT43 union covers H u U).
; Segment census: fns 45/45 EQUAL count, span tables per binary (H fn 3,620 B + runs 695; U fn 3,545 B + runs 762; checksum-true both); fixups 150 H / 150 U; by-stype H st3 150; U st3 150. THE RELAY LAW (readout 003-relay-scope): same function set re-laid-out per binary; per-side cells + the per-binary length-equality gate.
; zone md5 73d9bf7fe5165e3ca1553b75fe7a877d fixups 56 span 957 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x53, (10,*) x2, (11,*) x6, (17,*) x13, (18,*) x7, (19,*) x2, (20,*) x3, (21,*) x6, (22,*) x2, (25,*) x1, (29,*) x33, (30,*) x2, (31,*) x5, (35,*) x2, (37,*) x3, (4,*) x4, (5,*) x3, (IMP,*) x2 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op23_* set (x17)); IMP:x2 -> @OpIMP umbrellas (IMPORT#2 band, 1 modref, landed, no IMPORT.LIB rows); ; 1 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG23C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB2F pad was - between the SEG22C cells and the SEG24C cells; ticket 001-exe-w10a, the S43PB2F retirement - SEG23C was its only coverage since the W-9 tail shrink; DEF ordinal 23 by first appearance); WORD SEGDEF at the 0x0000 start; mints 11 (the relay mint law: every walked fn start of this side; the EXT43 @Op23_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op10_1e29$qnv:FAR
        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op17_005c$qnv:FAR
        EXTRN   @Op17_0a15$qnv:FAR
        EXTRN   @Op17_0b10$qnv:FAR
        EXTRN   @Op18_0091$qnv:FAR
        EXTRN   @Op18_076a$qnv:FAR
        EXTRN   @Op18_0784$qnv:FAR
        EXTRN   @Op19_0000$qnv:FAR
        EXTRN   @Op19_003a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op20_0e39$qnv:FAR
        EXTRN   @Op20_10bd$qnv:FAR
        EXTRN   @Op20_1a01$qnv:FAR
        EXTRN   @Op21_02db$qnv:FAR
        EXTRN   @Op21_02f5$qnv:FAR
        EXTRN   @Op21_16a1$qnv:FAR
        EXTRN   @Op21_16cf$qnv:FAR
        EXTRN   @Op21_1745$qnv:FAR
        EXTRN   @Op29_0cc1$qnv:FAR
        EXTRN   @Op30_0053$qnv:FAR
        EXTRN   @Op31_2673$qnv:FAR
        EXTRN   @Op31_5c3d$qnv:FAR
        EXTRN   @Op31_67f6$qnv:FAR
        EXTRN   @Op35_15bf$qnv:FAR
        EXTRN   @Op4_0e30$qnv:FAR
        EXTRN   @Op4_0e48$qnv:FAR
        EXTRN   @Op5_10b0$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR

        PUBLIC  @Op23_0000$qnv
        PUBLIC  @Op23_001b$qnv
        PUBLIC  @Op23_0078$qnv
        PUBLIC  @Op23_00ac$qnv
        PUBLIC  @Op23_00df$qnv
        PUBLIC  @Op23_0110$qnv
        PUBLIC  @Op23_0137$qnv
        PUBLIC  @Op23_0152$qnv
        PUBLIC  @Op23_01ad$qnv
        PUBLIC  @Op23_0321$qnv
        PUBLIC  @Op23_0373$qnv

SEG23C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG23C

FN0000:
@Op23_0000$qnv:                          ; = FN0000 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c7h, 006h, 034h, 012h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x0011
FN001b:
@Op23_001b$qnv:                          ; = FN001B (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x001b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0020
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0028 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x002d
        CALL    FAR PTR @Op21_16cf$qnv                 ; 0x002e 9a +st3 -> (21,0x16cf) EMITTED
        DB 089h, 046h, 0fch, 06ah, 001h, 06ah, 002h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0033
        CALL    FAR PTR @Op17_0a15$qnv                 ; 0x0040 9a +st3 -> (17,0x0a15) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0f0h, 0ffh, 076h, 0fch ; 0x0045
        CALL    FAR PTR @Op21_1745$qnv                 ; 0x004d 9a +st3 -> (21,0x1745) EMITTED
        DB 083h, 0c4h, 002h, 083h, 0feh, 0ffh, 075h, 014h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh ; 0x0052
        DB 076h, 006h, 01eh, 068h, 048h, 012h          ; 0x0060
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x0066 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 0c6h                ; 0x006b
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0070
FN0078:
@Op23_0078$qnv:                          ; = FN0078 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0078
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0080
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0084 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 03fh, 0ffh    ; 0x0089
        DB 074h, 016h, 0c4h, 05eh, 006h, 026h, 0ffh, 037h ; 0x0090
        CALL    FAR PTR @Op21_16a1$qnv                 ; 0x0098 9a +st3 -> (21,0x16a1) EMITTED
        DB 083h, 0c4h, 002h                            ; 0x009d
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 007h, 0ffh, 0ffh, 01fh, 05dh, 04dh, 0cbh ; 0x00a0
FN00ac:
@Op23_00ac$qnv:                          ; = FN00AC (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x00ac
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x00b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00b9 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op4_0e30$qnv                  ; 0x00be 9a +st3 -> (4,0x0e30) EMITTED
        DB 089h, 046h, 0fch, 083h, 07eh, 0fch, 0ffh, 074h, 00ch, 016h, 08dh, 046h, 0fch ; 0x00c3
        DB 050h, 00eh, 0e8h, 0a3h, 0ffh, 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x00d0; e8 -> 0x0078 intra-cell
FN00df:
@Op23_00df$qnv:                          ; = FN00DF (the SEG23C wiring public, relay mint law)
        DB 08ch                                        ; 0x00df
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x00e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00eb 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 083h, 0feh, 0ffh, 074h, 012h, 056h ; 0x00f0
        CALL    FAR PTR @Op4_0e48$qnv                  ; 0x00fa 9a +st3 -> (4,0x0e48) EMITTED
        DB 083h                                        ; 0x00ff
        DB 0c4h, 002h, 056h                            ; 0x0100
        CALL    FAR PTR @Op21_1745$qnv                 ; 0x0103 9a +st3 -> (21,0x1745) EMITTED
        DB 083h, 0c4h, 002h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0108
FN0110:
@Op23_0110$qnv:                          ; = FN0110 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0110
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x011c 9a +st3 -> (1,0x41cb) EMITTED
        DB 01eh, 068h, 042h, 012h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0b9h, 006h, 000h ; 0x0121
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x012e 9a +st3 -> (1,0x480f) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0133
FN0137:
@Op23_0137$qnv:                          ; = FN0137 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0137
        DB 0d8h, 033h, 0c0h                            ; 0x0140
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0143 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah, 046h, 006h, 0a2h, 041h, 012h, 01fh, 05dh ; 0x0148
        DB 04dh, 0cbh                                  ; 0x0150
FN0152:
@Op23_0152$qnv:                          ; = FN0152 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0152
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x015f 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 00fh, 0beh, 006h, 0cah, 059h, 066h, 050h ; 0x0164
        CALL    FAR PTR @Op17_005c$qnv                 ; 0x016c 9a +st3 -> (17,0x005c) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c6h, 006h, 0cah, 059h, 000h, 066h ; 0x0171
        DB 083h, 07eh, 0fah, 000h, 075h, 01ah, 06ah, 000h, 01eh, 068h, 0bdh, 012h, 01eh, 068h, 07ah, 012h ; 0x0180
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x0190 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 066h, 0c7h, 046h, 0fah, 0ffh, 0ffh, 0ffh, 0ffh ; 0x0195
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x01a0
FN01ad:
@Op23_01ad$qnv:                          ; = FN01AD (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x01ad
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 014h, 000h ; 0x01b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x01ba 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x01bf 9a +st3 -> (29,0x0cc1) EMITTED
        DB 06ah, 005h                                  ; 0x01c4
        CALL    FAR PTR @Op10_1e29$qnv                 ; 0x01c6 9a +st3 -> (10,0x1e29) EMITTED
        DB 083h, 0c4h, 002h, 089h, 046h                ; 0x01cb
        DB 0eah, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h ; 0x01d0
        CALL    FAR PTR @Op20_0e39$qnv                 ; 0x01de 9a +st3 -> (20,0x0e39) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x01e3
        CALL    FAR PTR @Op21_02db$qnv                 ; 0x01e6 9a +st3 -> (21,0x02db) EMITTED
        DB 080h, 03eh, 041h, 012h, 000h                ; 0x01eb
        DB 074h, 00ch, 06ah, 000h                      ; 0x01f0
        CALL    FAR PTR @Op18_0091$qnv                 ; 0x01f4 9a +st3 -> (18,0x0091) EMITTED
        DB 083h, 0c4h, 002h, 0ebh, 011h, 080h, 03eh    ; 0x01f9
        DB 040h, 012h, 001h, 075h, 00ah, 06ah, 000h    ; 0x0200
        CALL    FAR PTR @Op18_0091$qnv                 ; 0x0207 9a +st3 -> (18,0x0091) EMITTED
        DB 083h, 0c4h, 002h, 0c7h                      ; 0x020c
        DB 006h, 030h, 05ah, 006h, 000h                ; 0x0210
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0215 9a +st3 -> (29,0x0cc1) EMITTED
        CALL    FAR PTR @Op18_076a$qnv                 ; 0x021a 9a +st3 -> (18,0x076a) EMITTED
        DB 0c7h                                        ; 0x021f
        DB 006h, 0d6h, 059h, 006h, 000h, 0c6h, 006h, 0d1h, 059h, 001h, 0c7h, 006h, 0d8h, 059h, 000h, 000h ; 0x0220
        CALL    FAR PTR @Op31_2673$qnv                 ; 0x0230 9a +st3 -> (31,0x2673) EMITTED
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0235 9a +st3 -> (29,0x0cc1) EMITTED
        CALL    FAR PTR @Op18_0784$qnv                 ; 0x023a 9a +st3 -> (18,0x0784) EMITTED
        CALL    FAR PTR @Op31_5c3d$qnv                 ; 0x023f 9a +st3 -> (31,0x5c3d) EMITTED
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0244 9a +st3 -> (29,0x0cc1) EMITTED
        DB 06ah, 000h                                  ; 0x0249
        CALL    FAR PTR @Op30_0053$qnv                 ; 0x024b 9a +st3 -> (30,0x0053) EMITTED
        DB 083h, 0c4h, 002h, 089h, 016h, 004h, 05ah, 0a3h, 002h, 05ah ; 0x0250
        CALL    FAR PTR @Op31_67f6$qnv                 ; 0x025a 9a +st3 -> (31,0x67f6) EMITTED
        DB 016h                                        ; 0x025f
        DB 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h ; 0x0260
        CALL    FAR PTR @Op20_10bd$qnv                 ; 0x026c 9a +st3 -> (20,0x10bd) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 0eah          ; 0x0271
        CALL    FAR PTR @Op10_1e29$qnv                 ; 0x0277 9a +st3 -> (10,0x1e29) EMITTED
        DB 083h, 0c4h, 002h                            ; 0x027c
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x027f 9a +st3 -> (29,0x0cc1) EMITTED
        DB 00eh, 0e8h, 0cah, 0feh, 089h, 056h, 0f4h, 089h, 046h, 0f2h ; 0x0284; e8 -> 0x0152 intra-cell
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x028e 9a +st3 -> (29,0x0cc1) EMITTED
        DB 080h, 03eh, 041h, 012h, 000h, 074h, 044h, 0ffh, 036h, 0bch, 059h, 0ffh, 036h ; 0x0293
        DB 0bah, 059h, 016h, 08dh, 046h, 0ech, 050h    ; 0x02a0
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x02a7 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 01eh                      ; 0x02ac
        DB 068h, 042h, 012h, 016h, 08dh, 046h, 0f6h, 050h ; 0x02b0
        CALL    FAR PTR @Op20_1a01$qnv                 ; 0x02b8 9a +st3 -> (20,0x1a01) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x02bd
        DB 016h, 08dh, 046h, 0ech, 050h                ; 0x02c0
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x02c5 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x02ca
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x02cd 9a +st3 -> (29,0x0cc1) EMITTED
        DB 06ah, 001h                                  ; 0x02d2
        CALL    FAR PTR @Op18_0091$qnv                 ; 0x02d4 9a +st3 -> (18,0x0091) EMITTED
        DB 083h, 0c4h, 002h, 0ebh, 016h, 080h, 03eh    ; 0x02d9
        DB 040h, 012h, 001h, 075h, 00fh, 06ah, 001h    ; 0x02e0
        CALL    FAR PTR @Op18_0091$qnv                 ; 0x02e7 9a +st3 -> (18,0x0091) EMITTED
        DB 083h, 0c4h, 002h, 0c6h                      ; 0x02ec
        DB 006h, 040h, 012h, 000h                      ; 0x02f0
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x02f4 9a +st3 -> (29,0x0cc1) EMITTED
        CALL    FAR PTR @Op21_02f5$qnv                 ; 0x02f9 9a +st3 -> (21,0x02f5) EMITTED
        CALL    FAR PTR @Op5_10b0$qnv                  ; 0x02fe 9a +st3 -> (5,0x10b0) EMITTED
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0303 9a +st3 -> (29,0x0cc1) EMITTED
        DB 06ah, 000h, 06ah, 006h                      ; 0x0308
        CALL    FAR PTR @Op35_15bf$qnv                 ; 0x030c 9a +st3 -> (35,0x15bf) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 056h, 0f4h, 08bh, 046h, 0f2h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0311
        DB 0cbh                                        ; 0x0320
FN0321:
@Op23_0321$qnv:                          ; = FN0321 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0321
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x032e 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 016h, 08dh, 046h, 0fah, 050h, 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0333
        DB 006h                                        ; 0x0340
        CALL    FAR PTR @Op17_0b10$qnv                 ; 0x0341 9a +st3 -> (17,0x0b10) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 0f0h, 066h, 083h, 07eh, 0fah, 000h ; 0x0346
        DB 074h, 017h, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 01eh, 068h, 0c8h, 012h ; 0x0350
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x035f 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 033h, 0f6h, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh, 01fh ; 0x0364
        DB 05dh, 04dh, 0cbh                            ; 0x0370
FN0373:
@Op23_0373$qnv:                          ; = FN0373 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0373
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0380 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 01eh, 068h, 0f1h, 012h    ; 0x0385
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x038c 9a +st3 -> IMPORT#2:50 EMITTED
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 012h, 06ah, 000h ; 0x0391
        DB 01eh, 068h, 013h, 013h, 01eh, 068h, 0fdh, 012h ; 0x03a0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x03a8 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah                            ; 0x03ad
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x03b0

SEG23C  ENDS
        END
