; U7C460C9.ASM - UNLOCK.EXE ord-13 cell [0x57c4,0x60c9) (2309 B of 27621; seg 13 gid 0x1060, actor_manager (records)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 27,621; fixup TABLES DIFFER (541/541 records, identical soffset sets; 20 far-call targets shifted per binary: H -> 0x18e5, 0x447d, 0x18e5, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x18e5, 0x1938, 0x18e5, 0x18e5, 0x1938, 0x24b9, 0x4557, U -> 0x189d, 0x438d, 0x189d, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x189d, 0x18f0, 0x189d, 0x189d, 0x18f0, 0x2475, 0x4467); data differs at 18 B in 9 clusters of the per-binary DGROUP-immediate class (
;         [0x07cc,0x07ce) [0x40fe,0x4100) [0x4129,0x412b) [0x4192,0x4194)
;         [0x457c,0x457e) [0x4d2e,0x4d30) [0x4d88,0x4d8a) [0x4df2,0x4df4)
;         [0x4e43,0x4e45)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 93 fns (1E-class) 19,282 B + 34 runs 8,339 B = 27,621 checksum-true (both binaries, identical span tables); 541 fixups by-tgt 1:131 10:2 11:1 13:76 14:205 15:17 19:7 20:2 22:1 3:1 31:13 35:7 37:11 40:24 7:39 8:4; by-stype st2 16 / st3 495 / st5 30; 453 far-call sites.
; zone md5 d123f7a8ec521d6d2a1c6e1434b9c358 fixups 23 span 2309 B
; DEBT CLASSES: st3 -> (1,*) CRT x125, (10,*) x2, (11,*) x1, (14,*) x203, (15,*) x16, (19,*) x7, (20,*) x2, (22,*) x1, (3,*) x1, (31,*) x13, (35,*) x7, (37,*) x11, (40,*) x24, (7,*) x36, (8,*) x4 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; standing @Op13_* scaffolds (x4, mid-fn) STAY - landed-provider debt (the W-6 @Op36_*/@Op37_* class)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x30 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG13C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PA4A pad (now SEG12C only) and before the SEG14C cells; DEF ordinal 13 by first appearance); WORD SEGDEF at the 0x57c4 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op14_0bad$qnv:FAR
        EXTRN   @Op14_0bf7$qnv:FAR
        EXTRN   @Op14_0c92$qnv:FAR
        EXTRN   @Op14_0d30$qnv:FAR
        EXTRN   @Op14_14ba$qnv:FAR
        EXTRN   @Op14_44fb$qnv:FAR
        EXTRN   @Op14_5125$qnv:FAR
        EXTRN   @Op15_0bb0$qnv:FAR
        EXTRN   @Op15_0be9$qnv:FAR
        EXTRN   @Op15_0c53$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op37_147c$qnv:FAR

        PUBLIC  @Op13_57c4$qnv
SEG13C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG13C

FN57c4:
@Op13_57c4$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 070h ; 0x57c4
        DB 000h                                        ; 0x57d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x57d1 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x57d6
        DB 047h, 057h, 066h, 089h, 046h, 0f4h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh, 066h, 089h ; 0x57e0
        DB 046h, 0f0h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 089h ; 0x57f0
        DB 046h, 0d8h, 08bh, 046h, 00ah, 03dh, 002h, 001h, 00fh, 084h, 0b9h, 000h, 07fh, 01eh, 03dh, 00dh ; 0x5800
        DB 000h, 00fh, 084h, 01dh, 005h, 07fh, 00dh, 03dh, 0ffh, 0ffh, 074h, 061h, 03dh, 008h, 000h, 074h ; 0x5810
        DB 023h, 0e9h, 01ah, 005h, 03dh, 001h, 001h, 074h, 032h, 0e9h, 012h, 005h, 03dh, 003h, 001h, 00fh ; 0x5820
        DB 084h, 015h, 001h, 03dh, 004h, 001h, 00fh, 084h, 0eeh, 001h, 03dh, 005h, 001h, 00fh, 084h, 038h ; 0x5830
        DB 003h, 0e9h, 0fah, 004h, 066h, 08bh, 046h, 0f4h, 066h, 03bh, 046h, 0f0h, 075h, 00bh, 066h, 083h ; 0x5840
        DB 07eh, 0f4h, 000h, 07eh, 004h, 066h, 0ffh, 04eh, 0f4h, 0ebh, 022h, 066h, 08bh, 046h, 0f4h, 066h ; 0x5850
        DB 03bh, 046h, 0f0h, 075h, 016h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h ; 0x5860
        DB 01dh, 066h, 03bh, 046h, 0f0h, 07eh, 004h, 066h, 0ffh, 046h, 0f0h, 0ebh, 000h, 06ah, 000h, 066h ; 0x5870
        DB 0ffh, 076h, 0f0h, 066h, 0ffh, 076h, 0f4h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c5h ; 0x5880; e8 -> 0x1456 cross-cell
        DB 0bbh, 083h, 0c4h, 00eh, 066h, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x5890
        DB 0e8h, 03ah, 00fh, 083h, 0c4h, 008h, 0ffh, 076h, 0f0h, 066h, 0ffh, 076h, 0f4h, 0c4h, 05eh, 006h ; 0x58a0; e8 -> 0x67dd cross-cell
        DB 026h, 0ffh, 0b7h, 089h, 000h, 026h, 0ffh, 0b7h, 087h, 000h ; 0x58b0
        CALL    FAR PTR @Op15_0bb0$qnv                 ; 0x58ba 9a +st3 -> (15,0x0bb0) EMITTED
        DB 083h                                        ; 0x58bf
        DB 0c4h, 00ah, 0e9h, 059h, 006h, 0f7h, 0c6h, 000h, 002h, 074h, 014h, 066h, 08bh, 046h, 0f4h, 066h ; 0x58c0
        DB 03bh, 046h, 0f0h, 075h, 00ah, 066h, 08bh, 046h, 0f0h, 066h, 089h, 046h, 0ech, 0ebh, 00ch, 0c4h ; 0x58d0
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 05fh, 066h, 089h, 046h, 0ech, 0f7h, 0c6h, 000h, 002h, 074h ; 0x58e0
        DB 02bh, 066h, 08bh, 046h, 0f4h, 066h, 03bh, 046h, 0f0h, 074h, 021h, 0c4h, 05eh, 006h, 066h, 026h ; 0x58f0
        DB 08bh, 047h, 05fh, 066h, 03bh, 046h, 0f4h, 075h, 006h, 066h, 0ffh, 04eh, 0f0h, 0ebh, 00bh, 066h ; 0x5900
        DB 083h, 07eh, 0f4h, 000h, 07eh, 004h, 066h, 0ffh, 04eh, 0f4h, 0ebh, 01bh, 066h, 08bh, 046h, 0f4h ; 0x5910
        DB 066h, 03bh, 046h, 0f0h, 074h, 006h, 0f7h, 0c6h, 000h, 002h, 074h, 00bh, 066h, 083h, 07eh, 0f4h ; 0x5920
        DB 000h, 07eh, 004h, 066h, 0ffh, 04eh, 0f4h, 0f7h, 0c6h, 000h, 002h, 075h, 008h, 066h, 08bh, 046h ; 0x5930
        DB 0f4h, 066h, 089h, 046h, 0f0h, 0e9h, 096h, 000h, 0f7h, 0c6h, 000h, 002h, 074h, 014h, 066h, 08bh ; 0x5940
        DB 046h, 0f4h, 066h, 03bh, 046h, 0f0h, 075h, 00ah, 066h, 08bh, 046h, 0f4h, 066h, 089h, 046h, 0ech ; 0x5950
        DB 0ebh, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05fh, 066h, 089h, 046h, 0ech, 0f7h, 0c6h ; 0x5960
        DB 000h, 002h, 074h, 036h, 066h, 08bh, 046h, 0f4h, 066h, 03bh, 046h, 0f0h, 074h, 02ch, 0c4h, 05eh ; 0x5970
        DB 006h, 066h, 026h, 08bh, 047h, 05fh, 066h, 03bh, 046h, 0f0h, 075h, 006h, 066h, 0ffh, 046h, 0f4h ; 0x5980
        DB 0ebh, 016h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh ; 0x5990
        DB 046h, 0f0h, 07eh, 004h, 066h, 0ffh, 046h, 0f0h, 0ebh, 026h, 066h, 08bh, 046h, 0f4h, 066h, 03bh ; 0x59a0
        DB 046h, 0f0h, 074h, 006h, 0f7h, 0c6h, 000h, 002h, 074h, 016h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x59b0
        DB 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh, 046h, 0f0h, 07eh, 004h, 066h, 0ffh, 046h, 0f0h ; 0x59c0
        DB 0f7h, 0c6h, 000h, 002h, 075h, 008h, 066h, 08bh, 046h, 0f0h, 066h, 089h, 046h, 0f4h, 066h, 0ffh ; 0x59d0
        DB 076h, 0f0h, 066h, 0ffh, 076h, 0f4h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 097h ; 0x59e0; e8 -> 0x6688 cross-cell
        DB 00ch, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0ech, 066h, 026h, 089h, 047h, 05fh ; 0x59f0
        DB 066h, 0ffh, 076h, 0f0h, 066h, 0ffh, 076h, 0f4h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 089h, 000h ; 0x5a00
        DB 026h, 0ffh, 0b7h, 087h, 000h                ; 0x5a10
        CALL    FAR PTR @Op15_0c53$qnv                 ; 0x5a15 9a +st3 -> (15,0x0c53) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h          ; 0x5a1a
        DB 026h, 0c6h, 047h, 06fh, 000h, 0e9h, 0fah, 002h, 066h, 08bh, 046h, 0f4h, 066h, 03bh, 046h, 0f0h ; 0x5a20
        DB 074h, 02ah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05fh, 066h, 03bh, 046h, 0f4h, 075h, 006h ; 0x5a30
        DB 066h, 08bh, 046h, 0f0h, 0ebh, 004h, 066h, 08bh, 046h, 0f4h, 066h, 089h, 046h, 0e8h, 0c4h, 05eh ; 0x5a40; e8 -> 0xb914 cross-cell
        DB 006h, 066h, 026h, 08bh, 047h, 05fh, 066h, 089h, 046h, 0e4h, 0ebh, 010h, 066h, 08bh, 046h, 0f4h ; 0x5a50
        DB 066h, 089h, 046h, 0e8h, 066h, 08bh, 046h, 0f0h, 066h, 089h, 046h, 0e4h, 016h, 08dh, 046h, 09eh ; 0x5a60; e8 -> 0x-1a34 cross-cell
        DB 050h, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 06fh, 050h, 066h, 0ffh, 076h, 0e8h, 066h, 0ffh, 076h ; 0x5a70; e8 -> 0x59e5 intra-cell
        DB 0e8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0b0h, 004h, 083h, 0c4h, 012h, 0ffh ; 0x5a80; e8 -> 0xd182 cross-cell; e8 -> 0x5f3c intra-cell
        DB 076h, 09eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 099h, 008h, 083h, 0c4h, 006h ; 0x5a90; e8 -> 0x6336 cross-cell
        DB 089h, 046h, 0fch, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 0e8h, 0c4h, 05eh, 006h, 026h ; 0x5aa0; e8 -> 0xb972 cross-cell
        DB 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h    ; 0x5ab0
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x5ab7 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h                      ; 0x5abc
        DB 056h, 0e2h, 089h, 046h, 0e0h, 0c4h, 05eh, 0e0h, 066h, 026h, 083h, 07fh, 00ch, 000h, 074h, 00dh ; 0x5ac0
        DB 0c4h, 05eh, 0e0h, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch, 0ebh, 00eh, 0ffh, 076h, 0e2h ; 0x5ad0
        DB 0ffh, 076h, 0e0h                            ; 0x5ae0
        CALL    FAR PTR @Op14_0d30$qnv                 ; 0x5ae3 9a +st3 -> (14,0x0d30) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 01eh, 0ffh ; 0x5ae8
        DB 076h, 0e2h, 0ffh, 076h, 0e0h                ; 0x5af0
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x5af5 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0d6h          ; 0x5afa
        DB 089h, 046h, 0d4h, 0c4h, 05eh, 0d4h, 066h, 026h, 08bh, 047h, 025h, 0ebh, 003h, 066h, 033h, 0c0h ; 0x5b00
        DB 066h, 040h, 066h, 089h, 046h, 0dch, 08bh, 046h, 0a2h, 02bh, 046h, 0dch, 089h, 046h, 0fah, 016h ; 0x5b10
        DB 08dh, 046h, 0f9h, 050h, 066h, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x5b20
        DB 0e8h, 096h, 005h, 083h, 0c4h, 00ch, 089h, 056h, 0eah, 089h, 046h, 0e8h, 066h, 08bh, 046h, 0e4h ; 0x5b30; e8 -> 0x60c9 cross-cell; e8 -> 0x-195c cross-cell
        DB 066h, 03bh, 046h, 0e8h, 07dh, 012h, 066h, 08bh, 046h, 0e4h, 066h, 089h, 046h, 0f4h, 066h, 08bh ; 0x5b40; e8 -> 0x6dc3 cross-cell
        DB 046h, 0e8h, 066h, 089h, 046h, 0f0h, 0ebh, 010h, 066h, 08bh, 046h, 0e8h, 066h, 089h, 046h, 0f4h ; 0x5b50; e8 -> 0x-1b46 cross-cell; e8 -> 0x-1b3c cross-cell
        DB 066h, 08bh, 046h, 0e4h, 066h, 089h, 046h, 0f0h, 0f7h, 0c6h, 000h, 002h, 075h, 008h, 066h, 08bh ; 0x5b60
        DB 046h, 0f4h, 066h, 089h, 046h, 0f0h, 0e9h, 058h, 001h, 066h, 08bh, 046h, 0f4h, 066h, 03bh, 046h ; 0x5b70
        DB 0f0h, 074h, 02ah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05fh, 066h, 03bh, 046h, 0f4h, 075h ; 0x5b80
        DB 006h, 066h, 08bh, 046h, 0f0h, 0ebh, 004h, 066h, 08bh, 046h, 0f4h, 066h, 089h, 046h, 0e8h, 0c4h ; 0x5b90; e8 -> 0xba65 cross-cell
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 05fh, 066h, 089h, 046h, 0e4h, 0ebh, 010h, 066h, 08bh, 046h ; 0x5ba0
        DB 0f0h, 066h, 089h, 046h, 0e8h, 066h, 08bh, 046h, 0f4h, 066h, 089h, 046h, 0e4h, 016h, 08dh, 046h ; 0x5bb0; e8 -> 0x-18e3 cross-cell
        DB 09eh, 050h, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 06fh, 050h, 066h, 0ffh, 076h, 0e8h, 066h, 0ffh ; 0x5bc0; e8 -> 0x5b36 intra-cell
        DB 076h, 0e8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 05fh, 003h, 083h, 0c4h, 012h ; 0x5bd0; e8 -> 0xd2d3 cross-cell; e8 -> 0x5f3c intra-cell
        DB 0ffh, 076h, 09eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 048h, 007h, 083h, 0c4h ; 0x5be0; e8 -> 0x6336 cross-cell
        DB 006h, 089h, 046h, 0fch, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 0e8h, 0c4h, 05eh, 006h ; 0x5bf0; e8 -> 0xbac3 cross-cell
        DB 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x5c00
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x5c08 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh                            ; 0x5c0d
        DB 089h, 056h, 0e2h, 089h, 046h, 0e0h, 0c4h, 05eh, 0e0h, 066h, 026h, 083h, 07fh, 010h, 000h, 074h ; 0x5c10
        DB 00dh, 0c4h, 05eh, 0e0h, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00eh, 0ffh, 076h ; 0x5c20
        DB 0e2h, 0ffh, 076h, 0e0h                      ; 0x5c30
        CALL    FAR PTR @Op14_0c92$qnv                 ; 0x5c34 9a +st3 -> (14,0x0c92) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 01eh    ; 0x5c39
        DB 0ffh, 076h, 0e2h, 0ffh, 076h, 0e0h          ; 0x5c40
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x5c46 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h                ; 0x5c4b
        DB 0d2h, 089h, 046h, 0d0h, 0c4h, 05eh, 0d0h, 066h, 026h, 08bh, 047h, 029h, 0ebh, 003h, 066h, 033h ; 0x5c50
        DB 0c0h, 066h, 040h, 066h, 089h, 046h, 0dch, 08bh, 046h, 0aeh, 003h, 046h, 0dch, 089h, 046h, 0fah ; 0x5c60
        DB 016h, 08dh, 046h, 0f9h, 050h, 066h, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x5c70
        DB 00eh, 0e8h, 045h, 004h, 083h, 0c4h, 00ch, 089h, 056h, 0eah, 089h, 046h, 0e8h, 066h, 08bh, 046h ; 0x5c80; e8 -> 0x60c9 cross-cell; e8 -> 0x-180b cross-cell
        DB 0e4h, 066h, 03bh, 046h, 0e8h, 07dh, 012h, 066h, 08bh, 046h, 0e4h, 066h, 089h, 046h, 0f4h, 066h ; 0x5c90; e8 -> 0x6f14 cross-cell
        DB 08bh, 046h, 0e8h, 066h, 089h, 046h, 0f0h, 0ebh, 010h, 066h, 08bh, 046h, 0e8h, 066h, 089h, 046h ; 0x5ca0; e8 -> 0x-19f5 cross-cell; e8 -> 0x-19eb cross-cell
        DB 0f4h, 066h, 08bh, 046h, 0e4h, 066h, 089h, 046h, 0f0h, 066h, 083h, 07eh, 0f0h, 0ffh, 075h, 003h ; 0x5cb0
        DB 0e9h, 085h, 000h, 0f7h, 0c6h, 000h, 002h, 075h, 008h, 066h, 08bh, 046h, 0f0h, 066h, 089h, 046h ; 0x5cc0
        DB 0f4h, 066h, 0ffh, 076h, 0f0h, 066h, 0ffh, 076h, 0f4h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x5cd0
        DB 00eh, 0e8h, 0a4h, 009h, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0e4h, 066h, 026h ; 0x5ce0; e8 -> 0x6688 cross-cell
        DB 089h, 047h, 05fh, 066h, 0ffh, 076h, 0f0h, 066h, 0ffh, 076h, 0f4h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x5cf0
        DB 0b7h, 089h, 000h, 026h, 0ffh, 0b7h, 087h, 000h ; 0x5d00
        CALL    FAR PTR @Op15_0c53$qnv                 ; 0x5d08 9a +st3 -> (15,0x0c53) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x5d0d
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 073h, 001h, 0c4h, 05eh, 006h, 08ah, 046h, 0f9h, 026h, 088h ; 0x5d10
        DB 047h, 06fh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 067h, 0f3h, 083h, 0c4h, 004h, 0e9h ; 0x5d20; e8 -> 0x5093 cross-cell
        DB 0ech, 001h, 0c4h, 05eh, 006h, 026h, 0f6h, 047h, 027h, 001h, 075h, 002h, 0ebh, 00ah, 0c4h, 05eh ; 0x5d30
        DB 006h, 026h, 080h, 07fh, 00ah, 000h, 075h, 00dh, 06ah, 005h ; 0x5d40
        CALL    FAR PTR @Op37_147c$qnv                 ; 0x5d4a 9a +st3 -> (37,0x147c) EMITTED
        DB 083h                                        ; 0x5d4f
        DB 0c4h, 002h, 0e9h, 0c9h, 001h, 083h, 07eh, 00ah, 020h, 07dh, 009h, 083h, 07eh, 00ah, 00dh, 074h ; 0x5d50
        DB 003h, 0e9h, 0bah, 001h, 016h, 08dh, 046h, 0c8h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x5d60
        DB 0e8h, 0bdh, 0f1h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 057h, 066h, 00fh, 0bfh, 046h, 0cah, 0c4h ; 0x5d70; e8 -> 0x4f30 cross-cell
        DB 05eh, 006h, 066h, 026h, 02bh, 047h, 00fh, 066h, 089h, 046h, 092h, 066h, 00fh, 0bfh, 046h, 0ceh ; 0x5d80
        DB 0c4h, 05eh, 006h, 066h, 026h, 02bh, 047h, 00fh, 066h, 089h, 046h, 09ah, 066h, 00fh, 0bfh, 046h ; 0x5d90
        DB 0c8h, 0c4h, 05eh, 006h, 066h, 026h, 02bh, 047h, 00bh, 066h, 089h, 046h, 08eh, 066h, 00fh, 0bfh ; 0x5da0
        DB 046h, 0cch, 0c4h, 05eh, 006h, 066h, 026h, 02bh, 047h, 00bh, 066h, 089h, 046h, 096h, 016h, 08dh ; 0x5db0
        DB 046h, 08eh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0d3h, 009h, 083h, 0c4h ; 0x5dc0; e8 -> 0x67a1 cross-cell
        DB 008h, 08ah, 046h, 00ah, 088h, 046h, 0ceh, 0c6h, 046h, 0cfh, 000h, 06ah, 001h, 066h, 0ffh, 076h ; 0x5dd0
        DB 0f0h, 066h, 0ffh, 076h, 0f4h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 067h, 0b6h, 083h ; 0x5de0; e8 -> 0x1456 cross-cell
        DB 0c4h, 00eh, 00ah, 0c0h, 00fh, 084h, 024h, 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h ; 0x5df0
        DB 026h, 08bh, 047h, 021h, 066h, 089h, 046h, 0cah, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah ; 0x5e00
        DB 000h, 066h, 0ffh, 076h, 0f4h, 066h, 0ffh, 076h, 0f4h, 016h, 08dh, 046h, 0ceh, 050h, 0ffh, 076h ; 0x5e10
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 067h, 0b1h, 083h, 0c4h, 01ch, 0c4h, 05eh, 006h, 026h, 0f6h ; 0x5e20; e8 -> 0x0f8f cross-cell
        DB 047h, 027h, 004h, 074h, 073h, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 0f4h, 0c4h, 05eh ; 0x5e30
        DB 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x5e40
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x5e49 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h                                  ; 0x5e4e
        DB 00eh, 089h, 056h, 0c8h, 089h, 046h, 0c6h, 0ffh, 076h, 0c8h, 0ffh, 076h, 0c6h ; 0x5e50
        CALL    FAR PTR @Op14_44fb$qnv                 ; 0x5e5d 9a +st3 -> (14,0x44fb) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 0c4h, 05eh ; 0x5e62
        DB 006h, 066h, 026h, 08bh, 057h, 017h, 0c4h, 05eh, 006h, 066h, 026h, 02bh, 057h, 00fh, 066h, 03bh ; 0x5e70
        DB 0c2h, 07eh, 025h, 06ah, 001h, 066h, 08bh, 046h, 0f4h, 066h, 040h, 066h, 050h, 066h, 0ffh, 076h ; 0x5e80
        DB 0f4h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e5h, 0b8h, 083h, 0c4h, 00eh, 06ah, 005h ; 0x5e90; e8 -> 0x1780 cross-cell
        CALL    FAR PTR @Op37_147c$qnv                 ; 0x5ea0 9a +st3 -> (37,0x147c) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h ; 0x5ea5
        DB 026h, 08bh, 047h, 021h, 066h, 03bh, 046h, 0cah, 075h, 01ch, 066h, 08bh, 046h, 0cah, 066h, 03bh ; 0x5eb0
        DB 046h, 0d8h, 074h, 012h, 066h, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x5ec0
        DB 0e8h, 00ah, 009h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 06fh, 001h, 06ah, 001h ; 0x5ed0; e8 -> 0x67dd cross-cell
        DB 066h, 0ffh, 076h, 0f4h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 089h, 000h, 026h, 0ffh, 0b7h, 087h ; 0x5ee0
        DB 000h                                        ; 0x5ef0
        CALL    FAR PTR @Op15_0bb0$qnv                 ; 0x5ef1 9a +st3 -> (15,0x0bb0) EMITTED
        DB 083h, 0c4h, 00ah, 083h, 07eh, 00ah, 00dh, 075h, 01dh, 066h ; 0x5ef6
        DB 08bh, 046h, 0f4h, 066h, 040h, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 089h, 000h, 026h ; 0x5f00
        DB 0ffh, 0b7h, 087h, 000h                      ; 0x5f10
        CALL    FAR PTR @Op15_0be9$qnv                 ; 0x5f14 9a +st3 -> (15,0x0be9) EMITTED
        DB 083h, 0c4h, 008h, 0ebh, 000h, 081h, 07eh    ; 0x5f19
        DB 00ah, 004h, 001h, 074h, 00fh, 081h, 07eh, 00ah, 005h, 001h, 074h, 008h, 0c4h, 05eh, 006h, 026h ; 0x5f20
        DB 0c6h, 047h, 073h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5f30
FN5f3c:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x5f3c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 034h, 000h ; 0x5f40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5f49 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h                                  ; 0x5f4e
        DB 08ah, 046h, 012h, 050h, 016h, 08dh, 046h, 0fah, 050h, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h ; 0x5f50
        DB 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x5f60
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x5f68 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh                            ; 0x5f6d
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh ; 0x5f70
        DB 046h, 0fah, 075h, 06ah, 066h, 08bh, 046h, 00ah, 066h, 03bh, 046h, 00eh, 075h, 060h, 080h, 07eh ; 0x5f80
        DB 012h, 000h, 074h, 02fh, 0c4h, 05eh, 0f6h, 066h, 026h, 083h, 07fh, 043h, 000h, 074h, 04fh, 0c4h ; 0x5f90
        DB 05eh, 0f6h, 066h, 026h, 08bh, 047h, 01dh, 0c4h, 05eh, 0f6h, 026h, 0c4h, 05fh, 043h, 026h, 08bh ; 0x5fa0
        DB 057h, 002h, 026h, 003h, 007h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 047h, 0ffh, 098h, 03dh, 00dh ; 0x5fb0
        DB 000h, 075h, 02bh, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x5fc0
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x5fc9 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h                                  ; 0x5fce
        DB 004h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 074h, 010h, 066h, 08bh ; 0x5fd0
        DB 046h, 0f2h, 066h, 089h, 046h, 0f6h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 066h, 08bh ; 0x5fe0
        DB 046h, 00eh, 066h, 02bh, 046h, 00ah, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 057h, 01dh, 066h, 02bh ; 0x5ff0
        DB 056h, 0fah, 066h, 03bh, 0c2h, 07dh, 033h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 066h, 08bh, 046h ; 0x6000
        DB 00eh, 066h, 02bh, 046h, 00ah, 066h, 003h, 046h, 0fah, 066h, 050h, 066h, 0ffh, 076h, 0fah, 08bh ; 0x6010
        DB 046h, 006h, 005h, 00bh, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x6020
        CALL    FAR PTR @Op14_5125$qnv                 ; 0x602f 9a +st3 -> (14,0x5125) EMITTED
        DB 083h, 0c4h, 014h, 0e9h, 086h, 000h, 0ffh, 076h, 016h, 0ffh, 076h, 014h ; 0x6034
        DB 066h, 0ffh, 076h, 0fah, 066h, 0ffh, 076h, 0fah, 08bh, 046h, 006h, 005h, 00bh, 000h, 0ffh, 076h ; 0x6040
        DB 008h, 050h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x6050
        CALL    FAR PTR @Op14_5125$qnv                 ; 0x6058 9a +st3 -> (14,0x5125) EMITTED
        DB 083h, 0c4h, 014h                            ; 0x605d
        DB 08ah, 046h, 012h, 050h, 016h, 08dh, 046h, 0fah, 050h, 066h, 0ffh, 076h, 00eh, 0c4h, 05eh, 006h ; 0x6060
        DB 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x6070
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x6078 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh                            ; 0x607d
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 016h, 08dh, 046h, 0cah, 050h, 066h, 0ffh, 076h, 0fah, 066h ; 0x6080
        DB 0ffh, 076h, 0fah, 08bh, 046h, 006h, 005h, 00bh, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 0f8h ; 0x6090
        DB 0ffh, 076h, 0f6h                            ; 0x60a0
        CALL    FAR PTR @Op14_5125$qnv                 ; 0x60a3 9a +st3 -> (14,0x5125) EMITTED
        DB 083h, 0c4h, 014h, 08dh, 076h, 0deh, 08ch, 0d0h ; 0x60a8
        DB 0c4h, 07eh, 014h, 083h, 0c7h, 014h, 01eh, 08eh, 0d8h, 0fch, 0b9h, 00ah, 000h, 0f3h, 0a5h, 01fh ; 0x60b0
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x60c0

SEG13C  ENDS
        END
