; U0B4370A.ASM - UNLOCK.EXE ord-13 cell [0x30b4,0x370a) (1622 B of 27621; seg 13 gid 0x1060, actor_manager (records)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 27,621; fixup TABLES DIFFER (541/541 records, identical soffset sets; 20 far-call targets shifted per binary: H -> 0x18e5, 0x447d, 0x18e5, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x18e5, 0x1938, 0x18e5, 0x18e5, 0x1938, 0x24b9, 0x4557, U -> 0x189d, 0x438d, 0x189d, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x189d, 0x18f0, 0x189d, 0x189d, 0x18f0, 0x2475, 0x4467); data differs at 18 B in 9 clusters of the per-binary DGROUP-immediate class (
;         [0x07cc,0x07ce) [0x40fe,0x4100) [0x4129,0x412b) [0x4192,0x4194)
;         [0x457c,0x457e) [0x4d2e,0x4d30) [0x4d88,0x4d8a) [0x4df2,0x4df4)
;         [0x4e43,0x4e45)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 93 fns (1E-class) 19,282 B + 34 runs 8,339 B = 27,621 checksum-true (both binaries, identical span tables); 541 fixups by-tgt 1:131 10:2 11:1 13:76 14:205 15:17 19:7 20:2 22:1 3:1 31:13 35:7 37:11 40:24 7:39 8:4; by-stype st2 16 / st3 495 / st5 30; 453 far-call sites.
; zone md5 3e42961bc3195422a8dae1818c777b6a fixups 33 span 1622 B
; DEBT CLASSES: st3 -> (1,*) CRT x125, (10,*) x2, (11,*) x1, (14,*) x203, (15,*) x16, (19,*) x7, (20,*) x2, (22,*) x1, (3,*) x1, (31,*) x13, (35,*) x7, (37,*) x11, (40,*) x24, (7,*) x36, (8,*) x4 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; standing @Op13_* scaffolds (x4, mid-fn) STAY - landed-provider debt (the W-6 @Op36_*/@Op37_* class)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x30 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG13C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PA4A pad (now SEG12C only) and before the SEG14C cells; DEF ordinal 13 by first appearance); WORD SEGDEF at the 0x30b4 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op14_0bad$qnv:FAR
        EXTRN   @Op14_0bf7$qnv:FAR
        EXTRN   @Op14_0c92$qnv:FAR
        EXTRN   @Op14_0d30$qnv:FAR
        EXTRN   @Op14_141c$qnv:FAR
        EXTRN   @Op14_14ba$qnv:FAR
        EXTRN   @Op14_15f6$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op31_45ff$qnv:FAR
        EXTRN   @Op31_469d$qnv:FAR
        EXTRN   @Op7_1f64$qnv:FAR

        PUBLIC  @Op13_30b4$qnv
        PUBLIC  @Op13_3686$qnv
        PUBLIC  @Op13_36a6$qnv
        PUBLIC  @Op13_36e6$qnv
        PUBLIC  @Op13_36f4$qnv
SEG13C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG13C

FN30b4:
@Op13_30b4$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 038h ; 0x30b4
        DB 000h                                        ; 0x30c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x30c1 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00eh, 0c4h, 05eh, 006h, 026h, 083h, 07fh ; 0x30c6
        DB 004h, 0ffh, 075h, 008h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 026h ; 0x30d0
        DB 083h, 07fh, 01fh, 000h, 075h, 012h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 023h, 000h, 075h, 008h ; 0x30e0
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 016h, 08dh, 046h, 0f2h, 050h, 016h, 08dh, 046h ; 0x30f0
        DB 0f6h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 004h ; 0x3100
        CALL    FAR PTR @Op31_469d$qnv                 ; 0x3109 9a +st3 -> (31,0x469d) EMITTED
        DB 083h, 0c4h                                  ; 0x310e
        DB 00ah, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 03bh, 046h ; 0x3110
        DB 0f2h, 07dh, 010h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h ; 0x3120
        DB 089h, 046h, 0f2h, 066h, 08bh, 046h, 0f2h, 066h, 089h, 046h, 0eeh, 083h, 0feh, 003h, 00fh, 085h ; 0x3130
        DB 06ch, 001h, 066h, 083h, 07eh, 00ah, 000h, 07dh, 051h, 0ebh, 037h, 066h, 0ffh, 04eh, 0f2h, 066h ; 0x3140
        DB 06ah, 001h, 066h, 0ffh, 076h, 0f2h, 066h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x3150
        DB 004h                                        ; 0x3160
        CALL    FAR PTR @Op31_45ff$qnv                 ; 0x3161 9a +st3 -> (31,0x45ff) EMITTED
        DB 083h, 0c4h, 00eh, 016h, 08dh, 046h, 0f2h, 050h, 016h, 08dh ; 0x3166
        DB 046h, 0f6h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 004h ; 0x3170
        CALL    FAR PTR @Op31_469d$qnv                 ; 0x317a 9a +st3 -> (31,0x469d) EMITTED
        DB 083h                                        ; 0x317f
        DB 0c4h, 00ah, 066h, 08bh, 046h, 00ah, 066h, 0ffh, 046h, 00ah, 066h, 083h, 0f8h, 000h, 07dh, 007h ; 0x3180
        DB 066h, 083h, 07eh, 0f2h, 000h, 07fh, 0b4h, 0e9h, 011h, 001h, 066h, 06ah, 000h, 066h, 0ffh, 076h ; 0x3190
        DB 0f2h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x31a0
        CALL    FAR PTR @Op14_15f6$qnv                 ; 0x31ac 9a +st3 -> (14,0x15f6) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 056h, 0ech, 089h, 046h, 0eah, 0e9h, 0bdh, 000h, 0c4h, 05eh, 0eah ; 0x31b1
        DB 066h, 026h, 083h, 07fh, 00ch, 000h, 074h, 00dh, 0c4h, 05eh, 0eah, 026h, 08bh, 057h, 00eh, 026h ; 0x31c0
        DB 08bh, 047h, 00ch, 0ebh, 00eh, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah ; 0x31d0
        CALL    FAR PTR @Op14_0d30$qnv                 ; 0x31db 9a +st3 -> (14,0x0d30) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 01eh, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah ; 0x31e0
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x31ed 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0e8h, 089h, 046h, 0e6h, 0c4h, 05eh, 0e6h, 066h, 026h ; 0x31f2; e8 -> 0x7883 cross-cell
        DB 08bh, 047h, 025h, 0ebh, 003h, 066h, 033h, 0c0h, 0c4h, 05eh, 0eah, 066h, 026h, 003h, 047h, 021h ; 0x3200
        DB 066h, 050h, 0c4h, 05eh, 0eah, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0eah ; 0x3210
        DB 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00eh, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah ; 0x3220
        CALL    FAR PTR @Op14_0c92$qnv                 ; 0x3230 9a +st3 -> (14,0x0c92) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 01eh, 0ffh, 076h, 0ech, 0ffh ; 0x3235
        DB 076h, 0eah                                  ; 0x3240
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x3242 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0e4h, 089h, 046h, 0e2h ; 0x3247
        DB 0c4h, 05eh, 0e2h, 066h, 026h, 08bh, 047h, 029h, 0ebh, 003h, 066h, 033h, 0c0h, 066h, 05ah, 066h ; 0x3250
        DB 003h, 0d0h, 066h, 001h, 056h, 0f2h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah ; 0x3260
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x326c 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0ech, 089h, 046h, 0eah, 066h, 08bh, 046h, 00ah, 066h, 0ffh ; 0x3271
        DB 04eh, 00ah, 066h, 083h, 0f8h, 000h, 07eh, 009h, 066h, 083h, 07eh, 0eah, 000h, 00fh, 085h, 02ch ; 0x3280
        DB 0ffh, 066h, 06ah, 001h, 066h, 0ffh, 076h, 0f2h, 066h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 006h, 026h ; 0x3290
        DB 0ffh, 077h, 004h                            ; 0x32a0
        CALL    FAR PTR @Op31_45ff$qnv                 ; 0x32a3 9a +st3 -> (31,0x45ff) EMITTED
        DB 083h, 0c4h, 00eh, 0e9h, 093h, 003h, 083h, 0feh ; 0x32a8
        DB 004h, 00fh, 085h, 08ch, 003h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 023h, 0c4h, 05eh, 006h, 026h ; 0x32b0
        DB 02bh, 047h, 01fh, 066h, 098h, 066h, 089h, 046h, 0eah, 066h, 083h, 07eh, 00ah, 000h, 00fh, 08dh ; 0x32c0
        DB 09fh, 002h, 066h, 083h, 07eh, 00ah, 0ffh, 00fh, 085h, 060h, 002h, 066h, 06ah, 000h, 066h, 0ffh ; 0x32d0
        DB 076h, 0f2h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x32e0
        CALL    FAR PTR @Op14_15f6$qnv                 ; 0x32ed 9a +st3 -> (14,0x15f6) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 056h, 0e8h, 089h, 046h, 0e6h, 066h, 083h, 07eh, 0e6h, 000h ; 0x32f2; e8 -> 0x7983 cross-cell
        DB 075h, 02ah, 06ah, 000h, 066h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h ; 0x3300
        DB 0ffh, 077h, 01dh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x3310
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x331e 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0e8h, 089h, 046h, 0e6h, 0c4h, 05eh, 0e6h, 066h ; 0x3323; e8 -> 0x79b4 cross-cell
        DB 026h, 083h, 07fh, 00ch, 000h, 074h, 00dh, 0c4h, 05eh, 0e6h, 026h, 08bh, 057h, 00eh, 026h, 08bh ; 0x3330
        DB 047h, 00ch, 0ebh, 00eh, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h ; 0x3340; e8 -> 0xaa48 cross-cell
        CALL    FAR PTR @Op14_0d30$qnv                 ; 0x334a 9a +st3 -> (14,0x0d30) EMITTED
        DB 083h                                        ; 0x334f
        DB 0c4h, 004h, 00bh, 0c2h, 075h, 01eh, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h ; 0x3350; e8 -> 0xaa5a cross-cell
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x335c 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0e0h, 089h, 046h, 0deh, 0c4h, 05eh, 0deh, 066h, 026h, 08bh ; 0x3361
        DB 047h, 025h, 0ebh, 003h, 066h, 033h, 0c0h, 0c4h, 05eh, 0e6h, 066h, 026h, 003h, 047h, 021h, 066h ; 0x3370
        DB 050h, 0c4h, 05eh, 0e6h, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0e6h, 026h ; 0x3380
        DB 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00eh, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h ; 0x3390; e8 -> 0xaa9d cross-cell
        CALL    FAR PTR @Op14_0c92$qnv                 ; 0x339f 9a +st3 -> (14,0x0c92) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 01eh, 0ffh, 076h, 0e8h, 0ffh, 076h ; 0x33a4; e8 -> 0xaaaf cross-cell
        DB 0e6h                                        ; 0x33b0
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x33b1 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0dch, 089h, 046h, 0dah, 0c4h ; 0x33b6
        DB 05eh, 0dah, 066h, 026h, 08bh, 047h, 029h, 0ebh, 003h, 066h, 033h, 0c0h, 066h, 05ah, 066h, 003h ; 0x33c0
        DB 0d0h, 066h, 003h, 056h, 0f2h, 066h, 089h, 056h, 0e2h, 066h, 08bh, 046h, 0f2h, 066h, 02bh, 046h ; 0x33d0
        DB 0eah, 066h, 089h, 046h, 0d6h, 066h, 083h, 07eh, 0d6h, 000h, 07dh, 008h, 066h, 0c7h, 046h, 0d6h ; 0x33e0
        DB 000h, 000h, 000h, 000h, 016h, 08dh, 046h, 0fah, 050h, 066h, 0ffh, 076h, 0d6h, 0c4h, 05eh, 006h ; 0x33f0
        DB 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x3400
        CALL    FAR PTR @Op14_15f6$qnv                 ; 0x3408 9a +st3 -> (14,0x15f6) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x340d
        DB 089h, 056h, 0d4h, 089h, 046h, 0d2h, 066h, 08bh, 046h, 0d6h, 066h, 02bh, 046h, 0fah, 066h, 089h ; 0x3410
        DB 046h, 0ceh, 0e9h, 0bdh, 000h, 0c4h, 05eh, 0d2h, 066h, 026h, 083h, 07fh, 00ch, 000h, 074h, 00dh ; 0x3420
        DB 0c4h, 05eh, 0d2h, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch, 0ebh, 00eh, 0ffh, 076h, 0d4h ; 0x3430
        DB 0ffh, 076h, 0d2h                            ; 0x3440
        CALL    FAR PTR @Op14_0d30$qnv                 ; 0x3443 9a +st3 -> (14,0x0d30) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 01eh, 0ffh ; 0x3448
        DB 076h, 0d4h, 0ffh, 076h, 0d2h                ; 0x3450
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x3455 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0cch          ; 0x345a
        DB 089h, 046h, 0cah, 0c4h, 05eh, 0cah, 066h, 026h, 08bh, 047h, 025h, 0ebh, 003h, 066h, 033h, 0c0h ; 0x3460
        DB 0c4h, 05eh, 0d2h, 066h, 026h, 003h, 047h, 021h, 066h, 050h, 0c4h, 05eh, 0d2h, 066h, 026h, 083h ; 0x3470
        DB 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0d2h, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h ; 0x3480
        DB 0ebh, 00eh, 0ffh, 076h, 0d4h, 0ffh, 076h, 0d2h ; 0x3490
        CALL    FAR PTR @Op14_0c92$qnv                 ; 0x3498 9a +st3 -> (14,0x0c92) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x349d
        DB 00bh, 0c2h, 075h, 01eh, 0ffh, 076h, 0d4h, 0ffh, 076h, 0d2h ; 0x34a0
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x34aa 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h                                        ; 0x34af
        DB 0c4h, 004h, 089h, 056h, 0c8h, 089h, 046h, 0c6h, 0c4h, 05eh, 0c6h, 066h, 026h, 08bh, 047h, 029h ; 0x34b0
        DB 0ebh, 003h, 066h, 033h, 0c0h, 066h, 05ah, 066h, 003h, 0d0h, 066h, 001h, 056h, 0ceh, 0ffh, 076h ; 0x34c0
        DB 0d4h, 0ffh, 076h, 0d2h                      ; 0x34d0
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x34d4 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0d4h, 089h    ; 0x34d9
        DB 046h, 0d2h, 066h, 08bh, 046h, 0d2h, 066h, 03bh, 046h, 0e6h, 074h, 010h, 066h, 08bh, 046h, 0e2h ; 0x34e0
        DB 066h, 02bh, 046h, 0ceh, 066h, 03bh, 046h, 0eah, 00fh, 08fh, 029h, 0ffh, 066h, 08bh, 046h, 0e6h ; 0x34f0
        DB 066h, 03bh, 046h, 0d2h, 075h, 011h, 066h, 08bh, 046h, 0d6h, 066h, 089h, 046h, 0f2h, 066h, 06ah ; 0x3500
        DB 001h, 066h, 0ffh, 076h, 0d6h, 0ebh, 00fh, 066h, 08bh, 046h, 0ceh, 066h, 089h, 046h, 0f2h, 066h ; 0x3510
        DB 06ah, 001h, 066h, 0ffh, 076h, 0ceh, 066h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x3520
        DB 004h                                        ; 0x3530
        CALL    FAR PTR @Op31_45ff$qnv                 ; 0x3531 9a +st3 -> (31,0x45ff) EMITTED
        DB 083h, 0c4h, 00eh, 0ebh, 033h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x3536
        DB 047h, 023h, 0c4h, 05eh, 006h, 026h, 02bh, 047h, 01fh, 066h, 098h, 066h, 00fh, 0afh, 046h, 00ah ; 0x3540
        DB 066h, 001h, 046h, 0f2h, 066h, 06ah, 001h, 066h, 0ffh, 076h, 0f2h, 066h, 0ffh, 076h, 0f6h, 0c4h ; 0x3550
        DB 05eh, 006h, 026h, 0ffh, 077h, 004h          ; 0x3560
        CALL    FAR PTR @Op31_45ff$qnv                 ; 0x3566 9a +st3 -> (31,0x45ff) EMITTED
        DB 083h, 0c4h, 00eh, 0e9h, 0d0h                ; 0x356b
        DB 000h, 066h, 083h, 07eh, 00ah, 001h, 00fh, 085h, 094h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x3570
        DB 00eh, 0e8h, 05bh, 0f5h, 083h, 0c4h, 004h, 089h, 056h, 0e8h, 089h, 046h, 0e6h, 06ah, 000h, 066h ; 0x3580; e8 -> 0x2adf cross-cell; e8 -> 0x7c15 cross-cell
        DB 06ah, 000h, 066h, 0ffh, 076h, 0e6h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h ; 0x3590
        DB 006h                                        ; 0x35a0
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x35a1 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0e4h, 089h, 046h, 0e2h, 0ffh ; 0x35a6
        DB 076h, 0e4h, 0ffh, 076h, 0e2h                ; 0x35b0
        CALL    FAR PTR @Op14_141c$qnv                 ; 0x35b5 9a +st3 -> (14,0x141c) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0e0h          ; 0x35ba
        DB 089h, 046h, 0deh, 066h, 08bh, 046h, 0deh, 066h, 03bh, 046h, 0f2h, 075h, 01dh, 0c4h, 05eh, 006h ; 0x35c0
        DB 026h, 08bh, 047h, 023h, 0c4h, 05eh, 006h, 026h, 02bh, 047h, 01fh, 066h, 098h, 066h, 001h, 046h ; 0x35d0
        DB 0f2h, 066h, 06ah, 001h, 066h, 0ffh, 076h, 0f2h, 0ebh, 00fh, 066h, 08bh, 046h, 0deh, 066h, 089h ; 0x35e0
        DB 046h, 0f2h, 066h, 06ah, 001h, 066h, 0ffh, 076h, 0deh, 066h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 006h ; 0x35f0
        DB 026h, 0ffh, 077h, 004h                      ; 0x3600
        CALL    FAR PTR @Op31_45ff$qnv                 ; 0x3604 9a +st3 -> (31,0x45ff) EMITTED
        DB 083h, 0c4h, 00eh, 0ebh, 033h, 0c4h, 05eh    ; 0x3609
        DB 006h, 026h, 08bh, 047h, 023h, 0c4h, 05eh, 006h, 026h, 02bh, 047h, 01fh, 066h, 098h, 066h, 00fh ; 0x3610
        DB 0afh, 046h, 00ah, 066h, 001h, 046h, 0f2h, 066h, 06ah, 001h, 066h, 0ffh, 076h, 0f2h, 066h, 0ffh ; 0x3620
        DB 076h, 0f6h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 004h ; 0x3630
        CALL    FAR PTR @Op31_45ff$qnv                 ; 0x3639 9a +st3 -> (31,0x45ff) EMITTED
        DB 083h, 0c4h                                  ; 0x363e
        DB 00eh, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 01fh, 08bh, 056h, 0f2h, 02bh, 056h, 0eeh, 003h, 0c2h ; 0x3640
        DB 0c4h, 05eh, 006h, 026h, 089h, 047h, 01fh, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 023h, 08bh, 056h ; 0x3650
        DB 0f2h, 02bh, 056h, 0eeh, 003h, 0c2h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 023h, 066h, 06ah, 000h ; 0x3660
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 026h, 031h, 083h, 0c4h, 008h, 05eh, 08dh ; 0x3670; e8 -> 0x67a1 cross-cell
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x3680
FN3686:
@Op13_3686$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x3686
        DB 033h, 0c0h                                  ; 0x3690
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3692 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 057h, 059h, 026h, 08bh ; 0x3697
        DB 047h, 057h, 01fh, 05dh, 04dh, 0cbh          ; 0x36a0
FN36a6:
@Op13_36a6$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x36a6
        DB 033h, 0c0h                                  ; 0x36b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x36b2 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 00ah, 0ffh, 075h, 010h, 0c4h, 05eh ; 0x36b7
        DB 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 089h, 046h, 00ah, 0c4h, 05eh ; 0x36c0
        DB 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 05bh, 0c4h, 05eh, 006h, 066h, 026h, 089h ; 0x36d0
        DB 047h, 057h, 01fh, 05dh, 04dh, 0cbh ; 0x36e0
@Op13_36e6$qnv LABEL BYTE                        ; = 0x36e6 (XL0715 mint)
        DD      FAR PTR @Op7_1f64$qnv                  ; 0x36e6 +st3 -> (7,0x1f64) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h ; 0x36ea
        DB 000h, 000h, 000h, 000h ; 0x36f0
@Op13_36f4$qnv LABEL BYTE                        ; = 0x36f4 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x36f4
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x3700; st5@0x3708 (13,0x36e6) RAW/DEBT

; DEBT rows:
;   0x36e6 st3 -> (7,0x1f64)
;   0x3708 st5 -> (13,0x36e6)

SEG13C  ENDS
        END
