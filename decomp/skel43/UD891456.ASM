; UD891456.ASM - UNLOCK.EXE ord-13 cell [0x0d89,0x1456) (1741 B of 27621; seg 13 gid 0x1060, actor_manager (records)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 27,621; fixup TABLES DIFFER (541/541 records, identical soffset sets; 20 far-call targets shifted per binary: H -> 0x18e5, 0x447d, 0x18e5, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x18e5, 0x1938, 0x18e5, 0x18e5, 0x1938, 0x24b9, 0x4557, U -> 0x189d, 0x438d, 0x189d, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x189d, 0x18f0, 0x189d, 0x189d, 0x18f0, 0x2475, 0x4467); data differs at 18 B in 9 clusters of the per-binary DGROUP-immediate class (
;         [0x07cc,0x07ce) [0x40fe,0x4100) [0x4129,0x412b) [0x4192,0x4194)
;         [0x457c,0x457e) [0x4d2e,0x4d30) [0x4d88,0x4d8a) [0x4df2,0x4df4)
;         [0x4e43,0x4e45)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 93 fns (1E-class) 19,282 B + 34 runs 8,339 B = 27,621 checksum-true (both binaries, identical span tables); 541 fixups by-tgt 1:131 10:2 11:1 13:76 14:205 15:17 19:7 20:2 22:1 3:1 31:13 35:7 37:11 40:24 7:39 8:4; by-stype st2 16 / st3 495 / st5 30; 453 far-call sites.
; zone md5 13aed5f60d3fc3aaf97baa602f22acf5 fixups 28 span 1741 B
; DEBT CLASSES: st3 -> (1,*) CRT x125, (10,*) x2, (11,*) x1, (14,*) x203, (15,*) x16, (19,*) x7, (20,*) x2, (22,*) x1, (3,*) x1, (31,*) x13, (35,*) x7, (37,*) x11, (40,*) x24, (7,*) x36, (8,*) x4 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; standing @Op13_* scaffolds (x4, mid-fn) STAY - landed-provider debt (the W-6 @Op36_*/@Op37_* class)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x30 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG13C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PA4A pad (now SEG12C only) and before the SEG14C cells; DEF ordinal 13 by first appearance); BYTE SEGDEF at the 0x0d89 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op14_0bad$qnv:FAR
        EXTRN   @Op14_0c92$qnv:FAR
        EXTRN   @Op14_138a$qnv:FAR
        EXTRN   @Op14_14ba$qnv:FAR
        EXTRN   @Op14_1aea$qnv:FAR
        EXTRN   @Op14_1f3a$qnv:FAR
        EXTRN   @Op14_2187$qnv:FAR
        EXTRN   @Op14_2499$qnv:FAR
        EXTRN   @Op14_5b92$qnv:FAR
        EXTRN   @Op1_14f8$qnv:FAR
        EXTRN   @Op1_15dc$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op7_0a34$qnv:FAR
        EXTRN   @Op7_1f4f$qnv:FAR
        EXTRN   @Op13_6929$qnv:FAR

        PUBLIC  @Op13_0d89$qnv
        PUBLIC  @Op13_0e88$qnv
        PUBLIC  @Op13_0f29$qnv
        PUBLIC  @Op13_0f8f$qnv
        PUBLIC  @Op13_1414$qnv
        PUBLIC  @Op13_1422$qnv
        PUBLIC  @Op13_1430$qnv
SEG13C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG13C

FN0d89:
@Op13_0d89$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0d89
        DB 01eh, 08eh, 0d8h, 0b8h, 008h, 000h          ; 0x0d90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d96 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00eh, 066h                ; 0x0d9b
        DB 083h, 07eh, 00ah, 0ffh, 074h, 012h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh ; 0x0da0
        DB 047h, 01dh, 066h, 03bh, 046h, 00ah, 07dh, 010h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h ; 0x0db0
        DB 026h, 08bh, 047h, 01dh, 066h, 089h, 046h, 00ah, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h ; 0x0dc0
        DB 026h, 08bh, 047h, 021h, 066h, 089h, 046h, 0fah, 083h, 0feh, 001h, 074h, 056h, 06ah, 000h, 066h ; 0x0dd0
        DB 06ah, 000h, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h ; 0x0de0
        DB 006h                                        ; 0x0df0
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x0df1 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 083h ; 0x0df6
        DB 0feh, 004h, 074h, 02dh, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x0e00
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x0e0a 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h                                        ; 0x0e0f
        DB 0c4h, 004h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 083h, 0feh, 003h, 074h, 014h, 0ffh, 076h, 0f8h ; 0x0e10
        DB 0ffh, 076h, 0f6h                            ; 0x0e20
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x0e23 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0f8h, 089h, 046h ; 0x0e28
        DB 0f6h, 0ebh, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 006h, 066h, 089h, 046h, 0f6h, 08bh ; 0x0e30
        DB 046h, 006h, 005h, 00bh, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh ; 0x0e40
        DB 076h, 0f8h, 0ffh, 076h, 0f6h                ; 0x0e50
        CALL    FAR PTR @Op14_1aea$qnv                 ; 0x0e55 9a +st3 -> (14,0x1aea) EMITTED
        DB 083h, 0c4h, 00ch, 066h, 06ah, 000h          ; 0x0e5a
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 036h, 059h, 083h, 0c4h, 008h, 066h, 0ffh ; 0x0e60; e8 -> 0x67a1 cross-cell
        DB 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 060h, 059h, 083h, 0c4h, 008h ; 0x0e70; e8 -> 0x67dd cross-cell
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0e80
FN0e88:
@Op13_0e88$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0e88
        DB 08eh, 0d8h, 0b8h, 00ch, 000h                ; 0x0e90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e95 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 00eh, 050h, 016h          ; 0x0e9a
        DB 08dh, 046h, 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 03ch, 058h, 083h ; 0x0ea0; e8 -> 0x66eb cross-cell
        DB 0c4h, 00ch, 066h, 08bh, 046h, 00ah, 066h, 03bh, 046h, 00eh, 07eh, 00bh, 033h, 0d2h, 033h, 0c0h ; 0x0eb0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 06ah, 000h, 016h, 08dh, 046h, 0fah, 050h, 066h, 0ffh ; 0x0ec0
        DB 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x0ed0
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x0edd 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 0c7h, 046h, 0f2h, 000h ; 0x0ee2
        DB 000h, 000h, 000h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 022h, 066h, 08bh, 046h, 00eh, 066h, 02bh ; 0x0ef0
        DB 046h, 00ah, 066h, 050h, 066h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x0f00
        CALL    FAR PTR @Op14_2187$qnv                 ; 0x0f0e 9a +st3 -> (14,0x2187) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 08bh, 056h, 0f4h, 08bh ; 0x0f13
        DB 046h, 0f2h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0f20
FN0f29:
@Op13_0f29$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0f29
        DB 01eh, 08eh, 0d8h, 0b8h, 008h, 000h          ; 0x0f30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f36 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 016h, 08dh, 046h                ; 0x0f3b
        DB 0fah, 050h, 066h, 0ffh, 076h, 00eh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h ; 0x0f40
        DB 006h                                        ; 0x0f50
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x0f51 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h ; 0x0f56
        DB 083h, 07eh, 0f6h, 000h, 074h, 022h, 066h, 08bh, 046h, 012h, 066h, 02bh, 046h, 00eh, 066h, 050h ; 0x0f60
        DB 066h, 0ffh, 076h, 0fah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x0f70
        CALL    FAR PTR @Op14_1f3a$qnv                 ; 0x0f80 9a +st3 -> (14,0x1f3a) EMITTED
        DB 083h, 0c4h, 010h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0f85
FN0f8f:
@Op13_0f8f$qnv:
        DB 08ch                                        ; 0x0f8f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 046h, 000h ; 0x0f90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f9c 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 012h, 050h, 016h, 08dh, 046h, 00eh, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0fa1
        DB 006h, 090h, 00eh, 0e8h, 035h, 057h, 083h, 0c4h, 00ch, 066h, 08bh, 046h, 012h, 066h, 03bh, 046h ; 0x0fb0; e8 -> 0x66eb cross-cell
        DB 00eh, 07eh, 018h, 06ah, 001h, 066h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 008h ; 0x0fc0
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0a8h, 007h, 083h, 0c4h, 00eh, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0fd0; e8 -> 0x1780 cross-cell
        DB 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 089h, 046h, 0f8h, 0c4h, 05eh, 006h, 066h, 026h ; 0x0fe0
        DB 08bh, 047h, 057h, 066h, 089h, 046h, 0f4h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh, 066h ; 0x0ff0
        DB 089h, 046h, 0f0h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 057h, 066h, 03bh, 046h, 00eh, 07dh ; 0x1000
        DB 00eh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh, 066h, 03bh, 046h, 00eh, 07eh, 026h, 0c4h ; 0x1010
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 057h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 05bh, 074h ; 0x1020
        DB 014h, 066h, 06ah, 000h, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x1030; e8 -> 0x22c3 cross-cell
        DB 081h, 012h, 083h, 0c4h, 00ch, 06ah, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 04dh, 026h, 0ffh ; 0x1040
        DB 077h, 04bh                                  ; 0x1050
        CALL    FAR PTR @Op7_1f4f$qnv                  ; 0x1052 9a +st3 -> (7,0x1f4f) EMITTED
        DB 083h, 0c4h, 006h, 066h, 083h, 07eh, 00ah, 000h, 074h ; 0x1057
        DB 010h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah    ; 0x1060
        CALL    FAR PTR @Op1_15dc$qnv                  ; 0x1067 9a +st3 -> (1,0x15dc) EMITTED
        DB 083h, 0c4h, 004h, 0ebh                      ; 0x106c
        DB 002h, 033h, 0c0h, 066h, 00fh, 0b7h, 0c0h, 066h, 089h, 046h, 0ech, 066h, 08bh, 046h, 0ech, 066h ; 0x1070
        DB 089h, 046h, 0e8h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x1080; e8 -> 0x0feb intra-cell; e8 -> 0x2637 cross-cell
        DB 0a5h, 015h, 083h, 0c4h, 008h, 089h, 056h, 0e6h, 089h, 046h, 0e4h, 066h, 083h, 07eh, 00ah, 000h ; 0x1090
        DB 074h, 01ah, 06ah, 00dh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x10a0
        CALL    FAR PTR @Op1_14f8$qnv                  ; 0x10aa 9a +st3 -> (1,0x14f8) EMITTED
        DB 083h                                        ; 0x10af
        DB 0c4h, 006h, 089h, 056h, 0dah, 089h, 046h, 0d8h, 00bh, 0c2h, 075h, 00ah, 066h, 08bh, 046h, 0e8h ; 0x10b0; e8 -> 0x-65d8 cross-cell
        DB 066h, 089h, 046h, 0e0h, 0ebh, 01ah, 08bh, 046h, 0d8h, 033h, 0d2h, 02bh, 046h, 00ah, 083h, 0dah ; 0x10c0
        DB 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 040h, 066h, 089h, 046h, 0e0h ; 0x10d0
        DB 066h, 0c7h, 046h, 0d0h, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0cch, 000h, 000h, 000h, 000h ; 0x10e0
        DB 0c4h, 05eh, 0e4h, 066h, 026h, 08bh, 047h, 021h, 066h, 089h, 046h, 0c8h, 066h, 0ffh, 076h, 0e0h ; 0x10f0
        DB 016h, 08dh, 046h, 0cch, 050h, 016h, 08dh, 046h, 0d0h, 050h, 0ffh, 076h, 01ch, 0ffh, 076h, 01ah ; 0x1100
        DB 0ffh, 076h, 018h, 0ffh, 076h, 016h, 066h, 0ffh, 076h, 01eh ; 0x1110
        CALL    FAR PTR @Op7_0a34$qnv                  ; 0x111a 9a +st3 -> (7,0x0a34) EMITTED
        DB 083h                                        ; 0x111f
        DB 0c4h, 018h, 089h, 056h, 0d6h, 089h, 046h, 0d4h, 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h ; 0x1120
        CALL    FAR PTR @Op14_138a$qnv                 ; 0x112e 9a +st3 -> (14,0x138a) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h ; 0x1133
        DB 08bh, 056h, 00eh, 066h, 02bh, 0d0h, 066h, 089h, 056h, 0dch, 0c4h, 05eh, 006h, 026h, 0f6h, 047h ; 0x1140
        DB 027h, 002h, 074h, 00bh, 08bh, 056h, 008h, 08bh, 046h, 006h, 005h, 00bh, 000h, 0ebh, 004h, 033h ; 0x1150
        DB 0d2h, 033h, 0c0h, 052h, 050h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 066h, 0ffh, 076h, 0dch, 066h ; 0x1160
        DB 0ffh, 076h, 0e0h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h ; 0x1170
        CALL    FAR PTR @Op14_2499$qnv                 ; 0x117f 9a +st3 -> (14,0x2499) EMITTED
        DB 083h, 0c4h, 018h, 016h, 08dh, 046h, 0b8h, 050h, 066h, 0ffh, 076h, 0dch ; 0x1184
        DB 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h          ; 0x1190
        CALL    FAR PTR @Op14_5b92$qnv                 ; 0x1196 9a +st3 -> (14,0x5b92) EMITTED
        DB 083h, 0c4h, 00ch, 088h, 046h                ; 0x119b
        DB 0fdh, 080h, 07eh, 0fdh, 000h, 075h, 00eh, 0c4h, 05eh, 0e4h, 066h, 026h, 08bh, 047h, 021h, 066h ; 0x11a0
        DB 03bh, 046h, 0c8h, 074h, 030h, 066h, 0c7h, 046h, 0bch, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h ; 0x11b0
        DB 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 03bh, 046h, 0f8h, 07dh, 006h, 066h ; 0x11c0
        DB 08bh, 046h, 0f8h, 0ebh, 00ch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h ; 0x11d0
        DB 021h, 066h, 089h, 046h, 0c0h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 017h, 0c4h, 05eh, 006h ; 0x11e0
        DB 066h, 026h, 02bh, 047h, 00fh, 066h, 089h, 046h, 0c4h, 066h, 083h, 07eh, 0b8h, 000h, 07ch, 013h ; 0x11f0
        DB 016h, 08dh, 046h, 0b8h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 091h, 055h ; 0x1200; e8 -> 0x67a1 cross-cell
        DB 083h, 0c4h, 008h, 0e9h, 083h, 001h, 0c4h, 05eh, 0e4h, 066h, 026h, 083h, 07fh, 010h, 000h, 074h ; 0x1210
        DB 00dh, 0c4h, 05eh, 0e4h, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00eh, 0ffh, 076h ; 0x1220
        DB 0e6h, 0ffh, 076h, 0e4h                      ; 0x1230
        CALL    FAR PTR @Op14_0c92$qnv                 ; 0x1234 9a +st3 -> (14,0x0c92) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0e6h, 089h    ; 0x1239
        DB 046h, 0e4h, 066h, 08bh, 046h, 0e0h, 066h, 029h, 046h, 0e8h, 08bh, 046h, 0e0h, 001h, 046h, 00ah ; 0x1240; e8 -> 0x58d7 cross-cell
        DB 0c4h, 05eh, 00ah, 026h, 080h, 03fh, 000h, 075h, 003h, 0e9h, 049h, 001h, 06ah, 00dh, 0ffh, 076h ; 0x1250
        DB 00ch, 0ffh, 076h, 00ah                      ; 0x1260
        CALL    FAR PTR @Op1_14f8$qnv                  ; 0x1264 9a +st3 -> (1,0x14f8) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0dah, 089h    ; 0x1269
        DB 046h, 0d8h, 00bh, 0c2h, 075h, 00ah, 066h, 08bh, 046h, 0e8h, 066h, 089h, 046h, 0e0h, 0ebh, 01ah ; 0x1270; e8 -> 0x-641e cross-cell
        DB 08bh, 046h, 0d8h, 033h, 0d2h, 02bh, 046h, 00ah, 083h, 0dah, 000h, 066h, 0c1h, 0e0h, 010h, 066h ; 0x1280
        DB 00fh, 0ach, 0d0h, 010h, 066h, 040h, 066h, 089h, 046h, 0e0h, 0c4h, 05eh, 0e4h, 066h, 026h, 08bh ; 0x1290
        DB 047h, 021h, 066h, 089h, 046h, 0c8h, 066h, 0ffh, 076h, 0e0h, 016h, 08dh, 046h, 0cch, 050h, 016h ; 0x12a0
        DB 08dh, 046h, 0d0h, 050h, 0ffh, 076h, 01ch, 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h ; 0x12b0
        DB 066h, 0ffh, 076h, 01eh                      ; 0x12c0
        CALL    FAR PTR @Op7_0a34$qnv                  ; 0x12c4 9a +st3 -> (7,0x0a34) EMITTED
        DB 083h, 0c4h, 018h, 089h, 056h, 0d6h, 089h    ; 0x12c9
        DB 046h, 0d4h, 0c4h, 05eh, 006h, 026h, 0f6h, 047h, 027h, 002h, 074h, 00bh, 08bh, 056h, 008h, 08bh ; 0x12d0
        DB 046h, 006h, 005h, 00bh, 000h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 052h, 050h, 0ffh, 076h, 0d6h ; 0x12e0
        DB 0ffh, 076h, 0d4h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 0e0h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x12f0
        DB 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h          ; 0x1300
        CALL    FAR PTR @Op14_2499$qnv                 ; 0x1306 9a +st3 -> (14,0x2499) EMITTED
        DB 083h, 0c4h, 018h, 016h, 08dh                ; 0x130b
        DB 046h, 0b8h, 050h, 066h, 06ah, 000h, 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h ; 0x1310
        CALL    FAR PTR @Op14_5b92$qnv                 ; 0x131c 9a +st3 -> (14,0x5b92) EMITTED
        DB 083h, 0c4h, 00ch, 088h, 046h, 0fdh, 080h, 07eh, 0fdh, 000h, 075h, 00eh, 0c4h, 05eh, 0e4h ; 0x1321
        DB 066h, 026h, 08bh, 047h, 021h, 066h, 03bh, 046h, 0c8h, 074h, 030h, 066h, 0c7h, 046h, 0bch, 000h ; 0x1330
        DB 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h ; 0x1340
        DB 03bh, 046h, 0f8h, 07dh, 006h, 066h, 08bh, 046h, 0f8h, 0ebh, 00ch, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x1350
        DB 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 089h, 046h, 0c0h, 0c4h, 05eh, 006h, 066h, 026h ; 0x1360
        DB 08bh, 047h, 017h, 0c4h, 05eh, 006h, 066h, 026h, 02bh, 047h, 00fh, 066h, 089h, 046h, 0c4h, 066h ; 0x1370
        DB 083h, 07eh, 0b8h, 000h, 07ch, 013h, 016h, 08dh, 046h, 0b8h, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1380
        DB 006h, 090h, 00eh, 0e8h, 00bh, 054h, 083h, 0c4h, 008h, 066h, 08bh, 046h, 0e0h, 066h, 03bh, 046h ; 0x1390; e8 -> 0x67a1 cross-cell
        DB 0e8h, 00fh, 08ch, 071h, 0feh, 066h, 08bh, 046h, 0f4h, 066h, 03bh, 046h, 00eh, 07ch, 008h, 066h ; 0x13a0; e8 -> 0x-604e cross-cell
        DB 08bh, 046h, 0ech, 066h, 001h, 046h, 0f4h, 066h, 08bh, 046h, 0f0h, 066h, 03bh, 046h, 00eh, 07ch ; 0x13b0
        DB 008h, 066h, 08bh, 046h, 0ech, 066h, 001h, 046h, 0f0h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h ; 0x13c0
        DB 057h, 066h, 03bh, 046h, 0f4h, 075h, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh, 066h ; 0x13d0
        DB 03bh, 046h, 0f0h, 074h, 016h, 066h, 0ffh, 076h, 0f0h, 066h, 0ffh, 076h, 0f4h, 0ffh, 076h, 008h ; 0x13e0
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0cbh, 00eh, 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 0f8h, 0ffh ; 0x13f0; e8 -> 0x22c3 cross-cell
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0d3h, 053h, 083h, 0c4h, 008h, 08dh, 066h, 0feh ; 0x1400; e8 -> 0x67dd cross-cell
        DB 01fh, 05dh, 04dh, 0cbh ; 0x1410
@Op13_1414$qnv LABEL BYTE                        ; = 0x1414 (XL0715 mint)
        DD      FAR PTR @Op13_6929$qnv                  ; 0x1414 +st3 -> (13,0x6929) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h ; 0x1418
        DB 000h, 000h ; 0x1420
@Op13_1422$qnv LABEL BYTE                        ; = 0x1422 (XL0715 mint)
        DD      FAR PTR @Op13_6929$qnv                  ; 0x1422 +st3 -> (13,0x6929) EMITTED
        DB 08fh, 040h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1426
@Op13_1430$qnv LABEL BYTE                        ; = 0x1430 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h ; 0x1430
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h ; 0x1440; st5@0x1444 (13,0x1414) RAW/DEBT
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh          ; 0x1450; st5@0x1454 (13,0x1422) RAW/DEBT

; DEBT rows:
;   0x1414 st3 -> (13,0x6929)
;   0x1422 st3 -> (13,0x6929)
;   0x1444 st5 -> (13,0x1414)
;   0x1454 st5 -> (13,0x1422)

SEG13C  ENDS
        END
