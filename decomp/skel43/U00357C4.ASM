; U00357C4.ASM - UNLOCK.EXE ord-13 cell [0x5003,0x57c4) (1985 B of 27621; seg 13 gid 0x1060, actor_manager (records)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 27,621; fixup TABLES DIFFER (541/541 records, identical soffset sets; 20 far-call targets shifted per binary: H -> 0x18e5, 0x447d, 0x18e5, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x18e5, 0x1938, 0x18e5, 0x18e5, 0x1938, 0x24b9, 0x4557, U -> 0x189d, 0x438d, 0x189d, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x189d, 0x18f0, 0x189d, 0x189d, 0x18f0, 0x2475, 0x4467); data differs at 18 B in 9 clusters of the per-binary DGROUP-immediate class (
;         [0x07cc,0x07ce) [0x40fe,0x4100) [0x4129,0x412b) [0x4192,0x4194)
;         [0x457c,0x457e) [0x4d2e,0x4d30) [0x4d88,0x4d8a) [0x4df2,0x4df4)
;         [0x4e43,0x4e45)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 93 fns (1E-class) 19,282 B + 34 runs 8,339 B = 27,621 checksum-true (both binaries, identical span tables); 541 fixups by-tgt 1:131 10:2 11:1 13:76 14:205 15:17 19:7 20:2 22:1 3:1 31:13 35:7 37:11 40:24 7:39 8:4; by-stype st2 16 / st3 495 / st5 30; 453 far-call sites.
; zone md5 6857b0cca1d4815e9544e0c2dbe984bf fixups 29 span 1985 B
; DEBT CLASSES: st3 -> (1,*) CRT x125, (10,*) x2, (11,*) x1, (14,*) x203, (15,*) x16, (19,*) x7, (20,*) x2, (22,*) x1, (3,*) x1, (31,*) x13, (35,*) x7, (37,*) x11, (40,*) x24, (7,*) x36, (8,*) x4 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; standing @Op13_* scaffolds (x4, mid-fn) STAY - landed-provider debt (the W-6 @Op36_*/@Op37_* class)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x30 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG13C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PA4A pad (now SEG12C only) and before the SEG14C cells; DEF ordinal 13 by first appearance); BYTE SEGDEF at the 0x5003 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op14_0bad$qnv:FAR
        EXTRN   @Op14_0c92$qnv:FAR
        EXTRN   @Op14_0d30$qnv:FAR
        EXTRN   @Op14_15f6$qnv:FAR
        EXTRN   @Op15_0c53$qnv:FAR
        EXTRN   @Op19_0000$qnv:FAR
        EXTRN   @Op19_003a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op20_1aa1$qnv:FAR
        EXTRN   @Op35_189d$qnv:FAR
        EXTRN   @Op35_18f0$qnv:FAR

        PUBLIC  @Op13_50d3$qnv
        PUBLIC  @Op13_5110$qnv
        PUBLIC  @Op13_5143$qnv
        PUBLIC  @Op13_5170$qnv
        PUBLIC  @Op13_519d$qnv
        PUBLIC  @Op13_51b4$qnv
        PUBLIC  @Op13_51cb$qnv
        PUBLIC  @Op13_51e2$qnv
        PUBLIC  @Op13_5271$qnv
        PUBLIC  @Op13_5286$qnv
        PUBLIC  @Op13_540a$qnv
        PUBLIC  @Op13_55c7$qnv
        PUBLIC  @Op13_5766$qnv
SEG13C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG13C

FN5003:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00eh, 000h ; 0x5003
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5010 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0f8h, 050h ; 0x5015
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x5020 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0f0h, 050h, 0ffh, 076h, 008h ; 0x5025
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0f9h, 0feh, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 041h, 0c4h, 05eh ; 0x5030; e8 -> 0x4f30 cross-cell
        DB 00ah, 026h, 08bh, 047h, 004h, 03bh, 046h, 0f4h, 07ch, 035h, 016h, 08dh, 046h, 0f0h, 050h ; 0x5040
        CALL    FAR PTR @Op20_1aa1$qnv                 ; 0x504f 9a +st3 -> (20,0x1aa1) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x5054
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x5057 9a +st3 -> (35,0x189d) EMITTED
        DB 0c4h, 05eh, 006h, 026h                      ; 0x505c
        DB 089h, 057h, 076h, 026h, 089h, 047h, 074h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 071h, 000h, 075h ; 0x5060
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 0c4h, 05eh, 006h, 026h, 088h, 047h, 071h, 016h ; 0x5070
        DB 08dh, 046h, 0f8h, 050h                      ; 0x5080
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x5084 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh    ; 0x5089
        DB 05dh, 04dh, 0cbh                            ; 0x5090
FN5093:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x5093
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x509f 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x50a4 9a +st3 -> (35,0x189d) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach    ; 0x50a9
        DB 0d0h, 010h, 066h, 050h                      ; 0x50b0
        CALL    FAR PTR @Op35_18f0$qnv                 ; 0x50b4 9a +st3 -> (35,0x18f0) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach    ; 0x50b9
        DB 0d0h, 010h, 066h, 05ah, 066h, 02bh, 0d0h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 057h, 074h, 01fh ; 0x50c0
        DB 05dh, 04dh, 0cbh                            ; 0x50d0
FN50d3:
@Op13_50d3$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x50d3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x50df 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 05bh, 0c4h, 05eh ; 0x50e4
        DB 006h, 066h, 026h, 0ffh, 077h, 057h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0a3h ; 0x50f0; e8 -> 0x61a4 cross-cell
        DB 010h, 083h, 0c4h, 00eh, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 070h, 001h, 01fh, 05dh, 04dh, 0cbh ; 0x5100
FN5110:
@Op13_5110$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x5110
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x511c 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 066h, 06ah, 0ffh, 066h, 06ah, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x5121
        DB 00eh, 0e8h, 070h, 010h, 083h, 0c4h, 00eh, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 070h, 000h, 01fh ; 0x5130; e8 -> 0x61a4 cross-cell
        DB 05dh, 04dh, 0cbh                            ; 0x5140
FN5143:
@Op13_5143$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x5143
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x514f 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h, 006h, 005h, 029h, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h ; 0x5154
        DB 00ch, 0ffh, 076h, 00ah, 0b9h, 022h, 000h    ; 0x5160
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x5167 9a +st3 -> (1,0x480f) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x516c
FN5170:
@Op13_5170$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x5170
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x517c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 08bh, 046h, 006h, 005h, 029h, 000h, 0ffh, 076h, 008h ; 0x5181
        DB 050h, 0b9h, 022h, 000h                      ; 0x5190
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x5194 9a +st3 -> (1,0x480f) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x5199
FN519d:
@Op13_519d$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x519d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x51a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x51a9 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b0h, 000h                                  ; 0x51ae
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x51b0
FN51b4:
@Op13_51b4$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x51b4
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x51c0 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh          ; 0x51c5
FN51cb:
@Op13_51cb$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x51cb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x51d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x51d7 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b0h, 000h, 01fh, 05dh                      ; 0x51dc
        DB 04dh, 0cbh                                  ; 0x51e0
FN51e2:
@Op13_51e2$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 028h, 000h ; 0x51e2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x51ef 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 0d6h, 050h, 08ah, 046h, 012h, 050h, 066h, 0ffh, 076h ; 0x51f4
        DB 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 02ch, 00dh ; 0x5200; e8 -> 0x5f3c cross-cell
        DB 083h, 0c4h, 012h, 066h, 08bh, 046h, 0d6h, 066h, 03bh, 046h, 0eah, 07dh, 006h, 066h, 08bh, 046h ; 0x5210
        DB 0d6h, 0ebh, 004h, 066h, 08bh, 046h, 0eah, 0c4h, 05eh, 014h, 066h, 026h, 089h, 047h, 004h, 066h ; 0x5220
        DB 08bh, 046h, 0d6h, 066h, 03bh, 046h, 0eah, 07eh, 006h, 066h, 08bh, 046h, 0d6h, 0ebh, 004h, 066h ; 0x5230
        DB 08bh, 046h, 0eah, 0c4h, 05eh, 014h, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 014h, 066h, 08bh ; 0x5240
        DB 046h, 0deh, 066h, 026h, 089h, 007h, 0c4h, 05eh, 014h, 066h, 08bh, 046h, 0e6h, 066h, 026h, 089h ; 0x5250
        DB 047h, 008h, 0c4h, 05eh, 014h, 066h, 026h, 0ffh, 047h, 00ch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x5260
        DB 0cbh                                        ; 0x5270
FN5271:
@Op13_5271$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x5271
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x527d 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x5282
FN5286:
@Op13_5286$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x5286
        DB 0b8h, 018h, 000h                            ; 0x5290
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5293 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 046h, 018h, 02bh, 046h, 010h ; 0x5298
        DB 08bh, 0f0h, 08bh, 046h, 016h, 02bh, 046h, 00eh, 08bh, 0f8h, 08bh, 046h, 01ch, 02bh, 046h, 014h ; 0x52a0
        DB 089h, 046h, 0f8h, 08bh, 046h, 01ah, 02bh, 046h, 012h, 089h, 046h, 0f6h, 00bh, 0f6h, 07eh, 002h ; 0x52b0
        DB 033h, 0f6h, 00bh, 0ffh, 07eh, 002h, 033h, 0ffh, 083h, 07eh, 0f8h, 000h, 07eh, 003h, 08bh, 076h ; 0x52c0
        DB 0f8h, 083h, 07eh, 0f6h, 000h, 07eh, 003h, 08bh, 07eh, 0f6h, 066h, 00fh, 0bfh, 046h, 01ah, 0c4h ; 0x52d0
        DB 05eh, 00ah, 066h, 026h, 003h, 007h, 066h, 00fh, 0bfh, 056h, 00eh, 066h, 02bh, 0c2h, 066h, 089h ; 0x52e0
        DB 046h, 0f2h, 066h, 00fh, 0bfh, 0c7h, 0c4h, 05eh, 00ah, 066h, 026h, 001h, 007h, 066h, 00fh, 0bfh ; 0x52f0
        DB 0c6h, 0c4h, 05eh, 00ah, 066h, 026h, 001h, 047h, 004h, 016h, 08dh, 046h, 0fah, 050h, 0c4h, 05eh ; 0x5300
        DB 00ah, 066h, 026h, 0ffh, 037h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x5310
        CALL    FAR PTR @Op14_15f6$qnv                 ; 0x5320 9a +st3 -> (14,0x15f6) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 0c4h, 05eh ; 0x5325
        DB 00ah, 066h, 08bh, 046h, 0fah, 066h, 026h, 029h, 007h, 066h, 00fh, 0bfh, 046h, 012h, 0c4h, 05eh ; 0x5330
        DB 00ah, 066h, 026h, 003h, 007h, 066h, 00fh, 0bfh, 056h, 00eh, 066h, 02bh, 0c2h, 066h, 03bh, 046h ; 0x5340
        DB 0f2h, 00fh, 08dh, 0ach, 000h, 0c4h, 05eh, 0eeh, 066h, 026h, 083h, 07fh, 00ch, 000h, 074h, 00dh ; 0x5350
        DB 0c4h, 05eh, 0eeh, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch, 0ebh, 00eh, 0ffh, 076h, 0f0h ; 0x5360
        DB 0ffh, 076h, 0eeh                            ; 0x5370
        CALL    FAR PTR @Op14_0d30$qnv                 ; 0x5373 9a +st3 -> (14,0x0d30) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 01eh, 0ffh ; 0x5378
        DB 076h, 0f0h, 0ffh, 076h, 0eeh                ; 0x5380
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x5385 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0ech          ; 0x538a
        DB 089h, 046h, 0eah, 0c4h, 05eh, 0eah, 066h, 026h, 08bh, 047h, 025h, 0ebh, 003h, 066h, 033h, 0c0h ; 0x5390
        DB 0c4h, 05eh, 0eeh, 066h, 026h, 003h, 047h, 021h, 066h, 050h, 0c4h, 05eh, 0eeh, 066h, 026h, 083h ; 0x53a0
        DB 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0eeh, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h ; 0x53b0
        DB 0ebh, 00eh, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh ; 0x53c0
        CALL    FAR PTR @Op14_0c92$qnv                 ; 0x53c8 9a +st3 -> (14,0x0c92) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x53cd
        DB 00bh, 0c2h, 075h, 01eh, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh ; 0x53d0
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x53da 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h                                        ; 0x53df
        DB 0c4h, 004h, 089h, 056h, 0e8h, 089h, 046h, 0e6h, 0c4h, 05eh, 0e6h, 066h, 026h, 08bh, 047h, 029h ; 0x53e0; e8 -> 0x9a70 cross-cell
        DB 0ebh, 003h, 066h, 033h, 0c0h, 066h, 05ah, 066h, 003h, 0d0h, 0c4h, 05eh, 00ah, 066h, 026h, 001h ; 0x53f0
        DB 017h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5400
FN540a:
@Op13_540a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x540a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h    ; 0x5410
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5417 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h                      ; 0x541c
        DB 026h, 08bh, 047h, 057h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 067h, 0c4h, 05eh, 006h, 066h ; 0x5420
        DB 026h, 08bh, 047h, 05bh, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 06bh, 016h, 08dh, 046h, 0fdh ; 0x5430
        DB 050h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 079h, 00ch ; 0x5440; e8 -> 0x60c9 cross-cell
        DB 083h, 0c4h, 00ch, 089h, 056h, 0f2h, 089h, 046h, 0f0h, 066h, 00fh, 0bfh, 046h, 00ch, 0c4h, 05eh ; 0x5450
        DB 006h, 066h, 026h, 089h, 047h, 063h, 066h, 083h, 07eh, 0f0h, 0ffh, 075h, 014h, 0c4h, 05eh, 006h ; 0x5460
        DB 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 089h, 046h, 0f0h, 0c6h, 046h, 0fdh ; 0x5470
        DB 001h, 016h, 08dh, 046h, 0d8h, 050h, 08ah, 046h, 0fdh, 050h, 066h, 0ffh, 076h, 0f0h, 066h, 0ffh ; 0x5480
        DB 076h, 0f0h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 046h, 0fdh, 083h, 0c4h, 012h, 066h ; 0x5490; e8 -> 0x51e2 intra-cell
        DB 08bh, 046h, 016h, 066h, 089h, 046h, 0ech, 0c4h, 05eh, 0ech, 08bh, 046h, 0d8h, 026h, 089h, 007h ; 0x54a0
        DB 0c4h, 05eh, 0ech, 08bh, 046h, 0dch, 026h, 089h, 047h, 002h, 0c4h, 05eh, 0ech, 08bh, 046h, 0e0h ; 0x54b0
        DB 026h, 089h, 047h, 004h, 0c4h, 05eh, 0ech, 08bh, 046h, 0e4h, 026h, 089h, 047h, 006h, 083h, 07eh ; 0x54c0
        DB 014h, 001h, 07eh, 044h, 016h, 08dh, 046h, 0f4h, 050h, 016h, 08dh, 046h, 0f8h, 050h, 066h, 0ffh ; 0x54d0
        DB 076h, 0f0h, 066h, 00fh, 0bfh, 046h, 00ch, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x54e0
        DB 00eh, 0e8h, 004h, 010h, 083h, 0c4h, 014h, 066h, 0ffh, 076h, 0f4h, 066h, 0ffh, 076h, 0f8h, 0ffh ; 0x54f0; e8 -> 0x64f8 cross-cell
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 07eh, 011h, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h ; 0x5500; e8 -> 0x6688 cross-cell
        DB 026h, 0c6h, 047h, 072h, 001h, 0e9h, 090h, 000h, 0f6h, 046h, 013h, 002h, 074h, 06ch, 0c4h, 05eh ; 0x5510
        DB 006h, 066h, 026h, 08bh, 047h, 05fh, 066h, 03bh, 046h, 0f0h, 07ch, 036h, 0c4h, 05eh, 006h, 066h ; 0x5520
        DB 026h, 08bh, 047h, 05fh, 066h, 089h, 046h, 0e8h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 05fh ; 0x5530; e8 -> 0xb3fe cross-cell
        DB 066h, 0ffh, 076h, 0f0h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 039h, 011h, 083h ; 0x5540; e8 -> 0x6688 cross-cell
        DB 0c4h, 00ch, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0e8h, 066h, 026h, 089h, 047h, 05fh, 0ebh, 01ch ; 0x5550; e8 -> 0x7bc1 cross-cell
        DB 0ebh, 01ah, 066h, 0ffh, 076h, 0f0h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 05fh, 0ffh, 076h ; 0x5560
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 00fh, 011h, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 066h ; 0x5570; e8 -> 0x6688 cross-cell
        DB 026h, 08bh, 047h, 05fh, 066h, 089h, 046h, 0f0h, 0ebh, 016h, 066h, 0ffh, 076h, 0f0h, 066h, 0ffh ; 0x5580
        DB 076h, 0f0h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0ebh, 010h, 083h, 0c4h, 00ch ; 0x5590; e8 -> 0x6688 cross-cell
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 072h, 000h, 0c4h, 05eh, 006h, 08ah, 046h, 0fdh, 026h, 088h ; 0x55a0
        DB 047h, 06fh, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 073h, 000h, 08bh, 056h, 0f2h, 08bh, 046h, 0f0h ; 0x55b0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x55c0
FN55c7:
@Op13_55c7$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x55c7
        DB 0d8h, 0b8h, 036h, 000h                      ; 0x55d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x55d4 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 0fdh, 050h, 066h, 0ffh    ; 0x55d9
        DB 076h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0dch, 00ah, 083h, 0c4h, 00ch ; 0x55e0; e8 -> 0x60c9 cross-cell
        DB 089h, 056h, 0fah, 089h, 046h, 0f8h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 057h, 066h, 089h ; 0x55f0
        DB 046h, 0f4h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh, 066h, 089h, 046h, 0f0h, 0c4h, 05eh ; 0x5600
        DB 006h, 066h, 026h, 08bh, 047h, 05fh, 066h, 089h, 046h, 0ech, 066h, 083h, 07eh, 0f8h, 000h, 07dh ; 0x5610
        DB 010h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 089h, 046h ; 0x5620
        DB 0f8h, 016h, 08dh, 046h, 0c8h, 050h, 08ah, 046h, 0fdh, 050h, 066h, 0ffh, 076h, 0f8h, 066h, 0ffh ; 0x5630
        DB 076h, 0f8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 096h, 0fbh, 083h, 0c4h, 012h, 066h ; 0x5640; e8 -> 0x51e2 intra-cell
        DB 08bh, 046h, 012h, 066h, 089h, 046h, 0e8h, 0c4h, 05eh, 0e8h, 08bh, 046h, 0c8h, 026h, 089h, 007h ; 0x5650; e8 -> 0xb51d cross-cell; e8 -> 0x9ce7 cross-cell
        DB 0c4h, 05eh, 0e8h, 08bh, 046h, 0cch, 026h, 089h, 047h, 002h, 0c4h, 05eh, 0e8h, 08bh, 046h, 0d0h ; 0x5660; e8 -> 0x9cf0 cross-cell; e8 -> 0x9cfa cross-cell
        DB 026h, 089h, 047h, 004h, 0c4h, 05eh, 0e8h, 08bh, 046h, 0d4h, 026h, 089h, 047h, 006h, 0c4h, 05eh ; 0x5670; e8 -> 0x9d04 cross-cell
        DB 006h, 026h, 080h, 07fh, 072h, 000h, 074h, 074h, 016h, 08dh, 046h, 0e0h, 050h, 016h, 08dh, 046h ; 0x5680
        DB 0e4h, 050h, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 063h, 0ffh, 076h ; 0x5690
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 04fh, 00eh, 083h, 0c4h, 014h, 016h, 08dh, 046h, 0d8h ; 0x56a0; e8 -> 0x64f8 cross-cell
        DB 050h, 016h, 08dh, 046h, 0dch, 050h, 066h, 0ffh, 076h, 0f8h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh ; 0x56b0
        DB 077h, 063h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 02bh, 00eh, 083h, 0c4h, 014h ; 0x56c0; e8 -> 0x64f8 cross-cell
        DB 066h, 08bh, 046h, 0f8h, 066h, 03bh, 046h, 00ah, 07fh, 00ah, 066h, 0ffh, 076h, 0e0h, 066h, 0ffh ; 0x56d0
        DB 076h, 0dch, 0ebh, 008h, 066h, 0ffh, 076h, 0d8h, 066h, 0ffh, 076h, 0e4h, 0ffh, 076h, 008h, 0ffh ; 0x56e0
        DB 076h, 006h, 090h, 00eh, 0e8h, 091h, 00fh, 083h, 0c4h, 00ch, 0ebh, 02ah, 066h, 08bh, 046h, 0f8h ; 0x56f0; e8 -> 0x6688 cross-cell
        DB 066h, 03bh, 046h, 00ah, 07fh, 00ah, 066h, 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 0f8h, 0ebh, 008h ; 0x5700
        DB 066h, 0ffh, 076h, 0f8h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x5710
        DB 0e8h, 065h, 00fh, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 08ah, 046h, 0fdh, 026h, 088h, 047h, 06fh ; 0x5720; e8 -> 0x6688 cross-cell
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0ech, 066h, 026h, 089h, 047h, 05fh, 0c4h, 05eh, 006h, 066h ; 0x5730
        DB 026h, 08bh, 047h, 057h, 066h, 03bh, 046h, 0f4h, 075h, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x5740
        DB 047h, 05bh, 066h, 03bh, 046h, 0f0h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh ; 0x5750
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x5760
FN5766:
@Op13_5766$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x5766
        DB 033h, 0c0h                                  ; 0x5770
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5772 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 067h, 0c4h ; 0x5777
        DB 05eh, 006h, 066h, 026h, 03bh, 047h, 057h, 075h, 012h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h ; 0x5780
        DB 06bh, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 05bh, 074h, 025h, 0c4h, 05eh, 006h, 066h, 026h ; 0x5790
        DB 0ffh, 077h, 05bh, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 057h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x57a0
        DB 0b7h, 089h, 000h, 026h, 0ffh, 0b7h, 087h, 000h ; 0x57b0
        CALL    FAR PTR @Op15_0c53$qnv                 ; 0x57b8 9a +st3 -> (15,0x0c53) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x57bd
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x57c0

SEG13C  ENDS
        END
