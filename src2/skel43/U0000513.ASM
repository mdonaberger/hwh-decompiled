; U0000513.ASM - UNLOCK.EXE ord-33 cell [0x0000,0x0513) (1299 B of 3637; seg 33 gid 0x1100, relay band; the U-side chain, correspondence by chain index).
; ; RELAY-SIZE TWIN (re-measured this round, the exe_twin.py law + the
;         relay_scope.py exact alignment): len HH16 3,660 / UNLOCK 3,637
;         (delta +23); fn counts 37/37 EQUAL, span tables PER BINARY
;         (correspondence by chain index); fixup tables 104/103 records;
;         the size difference is a per-ord shift staircase of 1 localized
;         step events +23@0x0e2a; masked non-fixup twin delta 28 B in
;         [[3189, 3191], [3603, 3618], [3626, 3637]] clusters.
; H bodies from HH16 bytes, U bodies from UNLOCK bytes (per-side cells, DB-verbatim from each binary's own iso window; EMITTED cross-segment rows carry that side's targets - the EXT43 union covers H u U).
; Segment census: fns 37/37 EQUAL count, span tables per binary (H fn 3,650 B + runs 10; U fn 3,627 B + runs 10; checksum-true both); fixups 104 H / 103 U; by-stype H st3 104; U st3 103. THE RELAY LAW (readout 003-relay-scope): same function set re-laid-out per binary; per-side cells + the per-binary length-equality gate.
; zone md5 e8144ebce4ea28079eeb9a2e8daa5127 fixups 36 span 1299 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x39, (18,*) x1, (19,*) x2, (20,*) x2, (22,*) x8, (25,*) x6, (26,*) x1, (35,*) x3, (36,*) x20, (37,*) x14, (38,*) x4, (4,*) x3 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op33_* set (x7)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG33C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB3C pad was - between the SEG32C cells and the SEG34C cells; ticket 001-exe-w10a, the S43PB3C retirement - SEG33C was its only coverage; DEF ordinal 33 by first appearance); WORD SEGDEF at the 0x0000 start; mints 11 (the relay mint law: every walked fn start of this side; the EXT43 @Op33_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op22_0fff$qnv:FAR
        EXTRN   @Op36_0158$qnv:FAR
        EXTRN   @Op36_01fd$qnv:FAR
        EXTRN   @Op36_0256$qnv:FAR
        EXTRN   @Op36_027d$qnv:FAR
        EXTRN   @Op36_0312$qnv:FAR
        EXTRN   @Op36_03f2$qnv:FAR
        EXTRN   @Op36_0457$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op37_1010$qnv:FAR
        EXTRN   @Op37_1027$qnv:FAR

        PUBLIC  @Op33_0000$qnv
        PUBLIC  @Op33_0015$qnv
        PUBLIC  @Op33_003d$qnv
        PUBLIC  @Op33_0073$qnv
        PUBLIC  @Op33_01ae$qnv
        PUBLIC  @Op33_0208$qnv
        PUBLIC  @Op33_02b4$qnv
        PUBLIC  @Op33_0350$qnv
        PUBLIC  @Op33_03b7$qnv
        PUBLIC  @Op33_044e$qnv
        PUBLIC  @Op33_0463$qnv

SEG33C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG33C

FN0000:
@Op33_0000$qnv:                          ; = FN0000 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000c 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0011
FN0015:
@Op33_0015$qnv:                          ; = FN0015 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0015
        DB 0c0h                                        ; 0x0020
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0021 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 001h, 047h, 002h ; 0x0026
        DB 0c4h, 05eh, 006h, 08bh, 046h, 00ch, 026h, 001h, 007h, 01fh, 05dh, 04dh, 0cbh ; 0x0030
FN003d:
@Op33_003d$qnv:                          ; = FN003D (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x003d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0040
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0049 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 056h                                  ; 0x004e
        DB 00ah, 08bh, 04eh, 00ch, 0c4h, 05eh, 006h, 026h, 001h, 057h, 002h, 0c4h, 05eh, 006h, 026h, 001h ; 0x0050
        DB 00fh, 0c4h, 05eh, 006h, 026h, 001h, 057h, 006h, 0c4h, 05eh, 006h, 026h, 001h, 04fh, 004h, 01fh ; 0x0060
        DB 05dh, 04dh, 0cbh                            ; 0x0070
FN0073:
@Op33_0073$qnv:                          ; = FN0073 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0073
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0080 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b0h, 001h, 088h, 046h, 0fdh, 08ah, 0d0h, 0c4h, 05eh, 006h, 026h ; 0x0085
        DB 08bh, 047h, 002h, 0c4h, 05eh, 006h, 026h, 003h, 047h, 006h, 0c4h, 05eh, 006h, 026h, 003h, 007h ; 0x0090
        DB 0c4h, 05eh, 006h, 026h, 003h, 047h, 004h, 075h, 002h, 0b2h, 000h, 0c4h, 05eh, 00ah, 026h, 08bh ; 0x00a0
        DB 047h, 002h, 0c4h, 05eh, 00ah, 026h, 003h, 047h, 006h, 0c4h, 05eh, 00ah, 026h, 003h, 007h, 0c4h ; 0x00b0
        DB 05eh, 00ah, 026h, 003h, 047h, 004h, 075h, 004h, 0c6h, 046h, 0fdh, 000h, 00ah, 0d2h, 00fh, 084h ; 0x00c0
        DB 0a1h, 000h, 080h, 07eh, 0fdh, 000h, 00fh, 084h, 099h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; 0x00d0
        DB 002h, 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 002h, 07dh, 009h, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; 0x00e0
        DB 002h, 0ebh, 007h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 002h, 0c4h, 05eh, 00eh, 026h, 089h, 047h ; 0x00f0
        DB 002h, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 0c4h, 05eh, 00ah, 026h, 03bh, 007h, 07dh, 008h, 0c4h ; 0x0100
        DB 05eh, 006h, 026h, 08bh, 007h, 0ebh, 006h, 0c4h, 05eh, 00ah, 026h, 08bh, 007h, 0c4h, 05eh, 00eh ; 0x0110
        DB 026h, 089h, 007h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 00ah, 026h, 03bh, 047h ; 0x0120
        DB 006h, 07eh, 009h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 006h, 0ebh, 007h, 0c4h, 05eh, 00ah, 026h ; 0x0130
        DB 08bh, 047h, 006h, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 006h, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; 0x0140
        DB 004h, 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 004h, 07eh, 009h, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; 0x0150
        DB 004h, 0ebh, 007h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00eh, 026h, 089h, 047h ; 0x0160
        DB 004h, 0ebh, 034h, 00ah, 0d2h, 074h, 016h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 008h ; 0x0170
        DB 0ffh, 076h, 006h, 0b9h, 008h, 000h          ; 0x0180
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0186 9a +st3 -> (1,0x480f) EMITTED
        DB 0ebh, 01ah, 080h, 07eh, 0fdh                ; 0x018b
        DB 000h, 074h, 014h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0b9h ; 0x0190
        DB 008h, 000h                                  ; 0x01a0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x01a2 9a +st3 -> (1,0x480f) EMITTED
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x01a7
FN01ae:
@Op33_01ae$qnv:                          ; = FN01AE (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x01ae
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x01b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x01ba 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h                                        ; 0x01bf
        DB 05eh, 00ah, 026h, 08bh, 007h, 0c4h, 05eh, 006h, 026h, 03bh, 007h, 07ch, 035h, 0c4h, 05eh, 00ah ; 0x01c0
        DB 026h, 08bh, 047h, 002h, 0c4h, 05eh, 006h, 026h, 03bh, 047h, 002h, 07ch, 025h, 0c4h, 05eh, 00ah ; 0x01d0
        DB 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 026h, 03bh, 047h, 004h, 07fh, 015h, 0c4h, 05eh, 00ah ; 0x01e0
        DB 026h, 08bh, 047h, 006h, 0c4h, 05eh, 006h, 026h, 03bh, 047h, 006h, 07fh, 005h, 0b8h, 001h, 000h ; 0x01f0
        DB 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x0200
FN0208:
@Op33_0208$qnv:                          ; = FN0208 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0208
        DB 08eh, 0d8h, 0b8h, 008h, 000h                ; 0x0210
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0215 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 006h, 016h          ; 0x021a
        DB 08dh, 046h, 0fah, 050h, 057h                ; 0x0220
        CALL    FAR PTR @Op36_027d$qnv                 ; 0x0225 9a +st3 -> (36,0x027d) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 0f0h, 00bh          ; 0x022a
        DB 0f6h, 075h, 063h, 066h, 0ffh, 076h, 0fah    ; 0x0230
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x0237 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 089h                      ; 0x023c
        DB 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 048h, 066h, 06ah, 000h, 06ah ; 0x0240
        DB 001h, 057h                                  ; 0x0250
        CALL    FAR PTR @Op36_0312$qnv                 ; 0x0252 9a +st3 -> (36,0x0312) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0f0h, 00bh, 0f6h, 075h, 01ah ; 0x0257
        DB 0c4h, 05eh, 0f6h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 016h, 08dh, 046h, 0fah, 050h, 057h ; 0x0260
        CALL    FAR PTR @Op36_03f2$qnv                 ; 0x0270 9a +st3 -> (36,0x03f2) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 0f0h, 00bh, 0f6h, 074h, 016h, 0ffh, 076h ; 0x0275
        DB 0f8h, 0ffh, 076h, 0f6h                      ; 0x0280
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x0284 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0c7h, 046h, 0f6h    ; 0x0289
        DB 000h, 000h, 000h, 000h, 0ebh, 008h, 066h, 0c7h, 046h, 0f6h, 000h, 000h, 000h, 000h, 0c4h, 05eh ; 0x0290
        DB 008h, 066h, 08bh, 046h, 0f6h, 066h, 026h, 089h, 007h, 08bh, 0c6h, 05fh, 05eh, 08dh, 066h, 0feh ; 0x02a0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x02b0
FN02b4:
@Op33_02b4$qnv:                          ; = FN02B4 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h ; 0x02b4
        DB 000h                                        ; 0x02c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x02c1 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 006h, 066h, 06ah, 000h, 06ah, 001h ; 0x02c6
        DB 057h                                        ; 0x02d0
        CALL    FAR PTR @Op36_0312$qnv                 ; 0x02d1 9a +st3 -> (36,0x0312) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0f0h, 00bh, 0f6h, 075h, 066h, 0ffh ; 0x02d6
        DB 076h, 00ah, 0ffh, 076h, 008h                ; 0x02e0
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x02e5 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh          ; 0x02ea
        DB 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 089h, 046h, 0fah, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x02f0
        CALL    FAR PTR @Op37_1010$qnv                 ; 0x0300 9a +st3 -> (37,0x1010) EMITTED
        DB 083h, 0c4h, 004h, 088h, 046h, 0f9h, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x0305
        DB 008h                                        ; 0x0310
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x0311 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 008h, 026h, 0ffh, 077h, 002h ; 0x0316
        DB 026h, 0ffh, 037h, 016h, 08dh, 046h, 0fah, 050h, 057h ; 0x0320
        CALL    FAR PTR @Op36_0457$qnv                 ; 0x0329 9a +st3 -> (36,0x0457) EMITTED
        DB 083h, 0c4h                                  ; 0x032e
        DB 00ah, 08bh, 0f0h, 08ah, 046h, 0f9h, 050h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x0330
        CALL    FAR PTR @Op37_1027$qnv                 ; 0x033d 9a +st3 -> (37,0x1027) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 0c6h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0342
FN0350:
@Op33_0350$qnv:                          ; = FN0350 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x0350
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x035d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 066h, 0c7h, 046h, 0f8h, 000h, 000h, 000h, 000h, 016h, 08dh, 046h, 0fch, 050h ; 0x0362
        DB 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0370
        CALL    FAR PTR @Op36_01fd$qnv                 ; 0x0378 9a +st3 -> (36,0x01fd) EMITTED
        DB 083h, 0c4h, 00ah                            ; 0x037d
        DB 08bh, 0f0h, 00bh, 0f6h, 075h, 01ch, 016h, 08dh, 046h, 0f8h, 050h, 0ffh, 076h, 0fch, 00eh, 0e8h ; 0x0380; e8 -> 0x0208 intra-cell
        DB 076h, 0feh, 083h, 0c4h, 006h, 08bh, 0f0h, 0ffh, 076h, 0fch ; 0x0390
        CALL    FAR PTR @Op36_0256$qnv                 ; 0x039a 9a +st3 -> (36,0x0256) EMITTED
        DB 083h                                        ; 0x039f
        DB 0c4h, 002h, 0c4h, 05eh, 00ah, 066h, 08bh, 046h, 0f8h, 066h, 026h, 089h, 007h, 08bh, 0c6h, 05eh ; 0x03a0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x03b0
FN03b7:
@Op33_03b7$qnv:                          ; = FN03B7 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x03b7
        DB 0d8h, 0b8h, 002h, 000h                      ; 0x03c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x03c4 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 016h, 08dh, 046h, 0fch, 050h, 06ah    ; 0x03c9
        DB 002h, 0ffh, 076h, 008h, 0ffh, 076h, 006h    ; 0x03d0
        CALL    FAR PTR @Op36_01fd$qnv                 ; 0x03d7 9a +st3 -> (36,0x01fd) EMITTED
        DB 083h, 0c4h, 00ah, 08bh                      ; 0x03dc
        DB 0f0h, 083h, 0feh, 0d5h, 075h, 03dh, 066h, 083h, 07eh, 00eh, 000h, 075h, 007h, 066h, 083h, 07eh ; 0x03e0
        DB 012h, 000h, 074h, 02fh, 06ah, 000h, 066h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x03f0
        DB 008h, 0ffh, 076h, 006h                      ; 0x0400
        CALL    FAR PTR @Op36_0158$qnv                 ; 0x0404 9a +st3 -> (36,0x0158) EMITTED
        DB 083h, 0c4h, 00eh, 016h, 08dh, 046h, 0fch    ; 0x0409
        DB 050h, 06ah, 002h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0410
        CALL    FAR PTR @Op36_01fd$qnv                 ; 0x0419 9a +st3 -> (36,0x01fd) EMITTED
        DB 083h, 0c4h                                  ; 0x041e
        DB 00ah, 08bh, 0f0h, 00bh, 0f6h, 075h, 01dh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch ; 0x0420
        DB 00eh, 0e8h, 080h, 0feh, 083h, 0c4h, 006h, 08bh, 0f0h, 0ffh, 076h, 0fch ; 0x0430; e8 -> 0x02b4 intra-cell
        CALL    FAR PTR @Op36_0256$qnv                 ; 0x043c 9a +st3 -> (36,0x0256) EMITTED
        DB 083h, 0c4h, 002h, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0441
FN044e:
@Op33_044e$qnv:                          ; = FN044E (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x044e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0450
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x045a 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh                                        ; 0x045f
        DB 05dh, 04dh, 0cbh                            ; 0x0460
FN0463:
@Op33_0463$qnv:                          ; = FN0463 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0463
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0470 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0b8h, 0ffh, 0ffh, 089h, 046h, 0fah, 089h, 046h, 0fch, 016h ; 0x0475
        DB 08dh, 046h, 0fch, 050h, 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0480
        CALL    FAR PTR @Op36_01fd$qnv                 ; 0x048c 9a +st3 -> (36,0x01fd) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 0f0h, 050h          ; 0x0491
        CALL    FAR PTR @Op22_0fff$qnv                 ; 0x0497 9a +st3 -> (22,0x0fff) EMITTED
        DB 083h, 0c4h, 002h, 00ah                      ; 0x049c
        DB 0c0h, 075h, 002h, 0ebh, 042h, 016h, 08dh, 046h, 0fah, 050h, 06ah, 003h, 0ffh, 076h, 00ch, 0ffh ; 0x04a0
        DB 076h, 00ah                                  ; 0x04b0
        CALL    FAR PTR @Op36_01fd$qnv                 ; 0x04b2 9a +st3 -> (36,0x01fd) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 0f0h, 050h          ; 0x04b7
        CALL    FAR PTR @Op22_0fff$qnv                 ; 0x04bd 9a +st3 -> (22,0x0fff) EMITTED
        DB 083h, 0c4h, 002h, 00ah, 0c0h, 075h, 002h, 0ebh, 01ch, 083h, 07eh, 0fch, 0ffh, 074h ; 0x04c2
        DB 016h, 083h, 07eh, 0fah, 0ffh, 074h, 010h, 0ffh, 076h, 0fah, 0ffh, 076h, 0fch, 090h, 00eh, 0e8h ; 0x04d0; e8 -> 0x0513 cross-cell
        DB 031h, 000h, 083h, 0c4h, 004h, 08bh, 0f0h, 083h, 07eh, 0fch, 0ffh, 074h, 00bh, 0ffh, 076h, 0fch ; 0x04e0
        CALL    FAR PTR @Op36_0256$qnv                 ; 0x04f0 9a +st3 -> (36,0x0256) EMITTED
        DB 083h, 0c4h, 002h, 083h, 07eh, 0fah, 0ffh, 074h, 00bh, 0ffh, 076h ; 0x04f5
        DB 0fah                                        ; 0x0500
        CALL    FAR PTR @Op36_0256$qnv                 ; 0x0501 9a +st3 -> (36,0x0256) EMITTED
        DB 083h, 0c4h, 002h, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh, 01fh ; 0x0506
        DB 05dh, 04dh, 0cbh                            ; 0x0510

SEG33C  ENDS
        END
