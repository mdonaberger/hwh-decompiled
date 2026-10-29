; UADF30B4.ASM - UNLOCK.EXE ord-13 cell [0x2adf,0x30b4) (1493 B of 27621; seg 13 gid 0x1060, actor_manager (records)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 27,621; fixup TABLES DIFFER (541/541 records, identical soffset sets; 20 far-call targets shifted per binary: H -> 0x18e5, 0x447d, 0x18e5, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x18e5, 0x1938, 0x18e5, 0x18e5, 0x1938, 0x24b9, 0x4557, U -> 0x189d, 0x438d, 0x189d, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x189d, 0x18f0, 0x189d, 0x189d, 0x18f0, 0x2475, 0x4467); data differs at 18 B in 9 clusters of the per-binary DGROUP-immediate class (
;         [0x07cc,0x07ce) [0x40fe,0x4100) [0x4129,0x412b) [0x4192,0x4194)
;         [0x457c,0x457e) [0x4d2e,0x4d30) [0x4d88,0x4d8a) [0x4df2,0x4df4)
;         [0x4e43,0x4e45)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 93 fns (1E-class) 19,282 B + 34 runs 8,339 B = 27,621 checksum-true (both binaries, identical span tables); 541 fixups by-tgt 1:131 10:2 11:1 13:76 14:205 15:17 19:7 20:2 22:1 3:1 31:13 35:7 37:11 40:24 7:39 8:4; by-stype st2 16 / st3 495 / st5 30; 453 far-call sites.
; zone md5 4529322e644af8b56723eb62e6f645a3 fixups 30 span 1493 B
; DEBT CLASSES: st3 -> (1,*) CRT x125, (10,*) x2, (11,*) x1, (14,*) x203, (15,*) x16, (19,*) x7, (20,*) x2, (22,*) x1, (3,*) x1, (31,*) x13, (35,*) x7, (37,*) x11, (40,*) x24, (7,*) x36, (8,*) x4 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; standing @Op13_* scaffolds (x4, mid-fn) STAY - landed-provider debt (the W-6 @Op36_*/@Op37_* class)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x30 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG13C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PA4A pad (now SEG12C only) and before the SEG14C cells; DEF ordinal 13 by first appearance); BYTE SEGDEF at the 0x2adf start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op14_0bad$qnv:FAR
        EXTRN   @Op14_0bf7$qnv:FAR
        EXTRN   @Op14_0c92$qnv:FAR
        EXTRN   @Op14_0d30$qnv:FAR
        EXTRN   @Op14_138a$qnv:FAR
        EXTRN   @Op14_141c$qnv:FAR
        EXTRN   @Op14_14ba$qnv:FAR
        EXTRN   @Op14_15f6$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op31_45ff$qnv:FAR
        EXTRN   @Op31_469d$qnv:FAR

        PUBLIC  @Op13_2adf$qnv
        PUBLIC  @Op13_2d4e$qnv
        PUBLIC  @Op13_2fcc$qnv
SEG13C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG13C

FN2adf:
@Op13_2adf$qnv:
        DB 08ch                                        ; 0x2adf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01ch, 000h ; 0x2ae0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2aec 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 004h, 0ffh, 075h, 002h, 0ebh, 014h, 0c4h, 05eh ; 0x2af1
        DB 006h, 026h, 083h, 07fh, 01fh, 000h, 075h, 021h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 023h, 000h ; 0x2b00
        DB 075h, 017h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 026h, 08bh, 057h, 01fh, 026h, 08bh, 047h ; 0x2b10
        DB 01dh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0f6h, 066h, 06ah, 000h, 0c4h, 05eh ; 0x2b20
        DB 006h, 066h, 026h, 00fh, 0bfh, 047h, 01fh, 0c4h, 05eh, 006h, 066h, 026h, 02bh, 047h, 00bh, 066h ; 0x2b30
        DB 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x2b40
        CALL    FAR PTR @Op14_15f6$qnv                 ; 0x2b4c 9a +st3 -> (14,0x15f6) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; 0x2b51
        DB 023h, 0c4h, 05eh, 006h, 026h, 02bh, 047h, 01fh, 066h, 098h, 066h, 089h, 046h, 0f6h, 0e9h, 0beh ; 0x2b60
        DB 000h, 046h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 00ch, 000h, 074h, 00dh, 0c4h, 05eh, 0fah ; 0x2b70
        DB 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch, 0ebh, 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x2b80
        CALL    FAR PTR @Op14_0d30$qnv                 ; 0x2b90 9a +st3 -> (14,0x0d30) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 01eh, 0ffh, 076h, 0fch, 0ffh ; 0x2b95
        DB 076h, 0fah                                  ; 0x2ba0
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x2ba2 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0e8h, 089h, 046h, 0e6h ; 0x2ba7; e8 -> 0x7238 cross-cell
        DB 0c4h, 05eh, 0e6h, 066h, 026h, 08bh, 047h, 025h, 0ebh, 003h, 066h, 033h, 0c0h, 0c4h, 05eh, 0fah ; 0x2bb0
        DB 066h, 026h, 003h, 047h, 021h, 066h, 050h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 010h, 000h ; 0x2bc0
        DB 074h, 00dh, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00eh, 0ffh ; 0x2bd0
        DB 076h, 0fch, 0ffh, 076h, 0fah                ; 0x2be0
        CALL    FAR PTR @Op14_0c92$qnv                 ; 0x2be5 9a +st3 -> (14,0x0c92) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0c2h, 075h          ; 0x2bea
        DB 01eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah    ; 0x2bf0
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x2bf7 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h                      ; 0x2bfc
        DB 056h, 0e4h, 089h, 046h, 0e2h, 0c4h, 05eh, 0e2h, 066h, 026h, 08bh, 047h, 029h, 0ebh, 003h, 066h ; 0x2c00
        DB 033h, 0c0h, 066h, 05ah, 066h, 003h, 0d0h, 066h, 029h, 056h, 0f6h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x2c10
        DB 0fah                                        ; 0x2c20
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x2c21 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x2c26
        DB 083h, 07eh, 0fah, 000h, 00fh, 084h, 0adh, 000h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 00ch ; 0x2c30
        DB 000h, 074h, 00dh, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch, 0ebh, 00eh ; 0x2c40
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah          ; 0x2c50
        CALL    FAR PTR @Op14_0d30$qnv                 ; 0x2c56 9a +st3 -> (14,0x0d30) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0c2h                ; 0x2c5b
        DB 075h, 01eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x2c60
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x2c68 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x2c6d
        DB 089h, 056h, 0f0h, 089h, 046h, 0eeh, 0c4h, 05eh, 0eeh, 066h, 026h, 08bh, 047h, 025h, 0ebh, 003h ; 0x2c70
        DB 066h, 033h, 0c0h, 0c4h, 05eh, 0fah, 066h, 026h, 003h, 047h, 021h, 066h, 050h, 0c4h, 05eh, 0fah ; 0x2c80
        DB 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 012h, 026h ; 0x2c90
        DB 08bh, 047h, 010h, 0ebh, 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x2ca0
        CALL    FAR PTR @Op14_0c92$qnv                 ; 0x2cab 9a +st3 -> (14,0x0c92) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 01eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x2cb0
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x2cbd 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0ech, 089h, 046h, 0eah, 0c4h, 05eh, 0eah, 066h, 026h ; 0x2cc2
        DB 08bh, 047h, 029h, 0ebh, 003h, 066h, 033h, 0c0h, 066h, 05ah, 066h, 003h, 0d0h, 066h, 03bh, 056h ; 0x2cd0
        DB 0f6h, 00fh, 08eh, 08ch, 0feh, 066h, 083h, 07eh, 0fah, 000h, 074h, 044h, 00bh, 0f6h, 07eh, 019h ; 0x2ce0
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah          ; 0x2cf0
        CALL    FAR PTR @Op14_138a$qnv                 ; 0x2cf6 9a +st3 -> (14,0x138a) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h                ; 0x2cfb
        DB 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 0ebh, 01fh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x2d00
        CALL    FAR PTR @Op14_138a$qnv                 ; 0x2d0f 9a +st3 -> (14,0x138a) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h ; 0x2d14
        DB 0c4h, 05eh, 0fah, 066h, 026h, 003h, 047h, 01dh, 066h, 048h, 066h, 089h, 046h, 0f2h, 0ebh, 010h ; 0x2d20
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 089h, 046h, 0f2h ; 0x2d30
        DB 08bh, 056h, 0f4h, 08bh, 046h, 0f2h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2d40
FN2d4e:
@Op13_2d4e$qnv:
        DB 08ch, 0d0h                                  ; 0x2d4e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01ch, 000h ; 0x2d50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2d5b 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 004h, 0ffh, 075h, 003h, 0e9h, 054h, 002h, 0c4h, 05eh ; 0x2d60
        DB 006h, 026h, 08bh, 047h, 01fh, 0c4h, 05eh, 006h, 026h, 03bh, 047h, 023h, 075h, 003h, 0e9h, 037h ; 0x2d70
        DB 002h, 033h, 0f6h, 066h, 06ah, 000h, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 01fh, 0c4h ; 0x2d80
        DB 05eh, 006h, 066h, 026h, 02bh, 047h, 00bh, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h ; 0x2d90
        DB 026h, 0ffh, 077h, 006h                      ; 0x2da0
        CALL    FAR PTR @Op14_15f6$qnv                 ; 0x2da4 9a +st3 -> (14,0x15f6) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 056h, 0fch, 089h    ; 0x2da9
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 003h, 0e9h, 006h, 002h, 0ffh, 076h, 0fch, 0ffh ; 0x2db0
        DB 076h, 0fah                                  ; 0x2dc0
        CALL    FAR PTR @Op14_138a$qnv                 ; 0x2dc2 9a +st3 -> (14,0x138a) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0f8h, 089h, 046h, 0f6h ; 0x2dc7
        DB 066h, 08bh, 046h, 00ah, 066h, 03bh, 046h, 0f6h, 07dh, 003h, 0e9h, 0e5h, 001h, 0c4h, 05eh, 006h ; 0x2dd0
        DB 026h, 08bh, 047h, 023h, 0c4h, 05eh, 006h, 026h, 02bh, 047h, 01fh, 066h, 098h, 066h, 089h, 046h ; 0x2de0
        DB 0f2h, 0e9h, 0dfh, 000h, 046h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 01dh, 066h, 003h, 046h ; 0x2df0
        DB 0f6h, 066h, 03bh, 046h, 00ah, 07eh, 003h, 0e9h, 0aeh, 001h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh ; 0x2e00
        DB 047h, 01dh, 066h, 001h, 046h, 0f6h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 00ch, 000h, 074h ; 0x2e10
        DB 00dh, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch, 0ebh, 00eh, 0ffh, 076h ; 0x2e20
        DB 0fch, 0ffh, 076h, 0fah                      ; 0x2e30
        CALL    FAR PTR @Op14_0d30$qnv                 ; 0x2e34 9a +st3 -> (14,0x0d30) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 01eh    ; 0x2e39
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah          ; 0x2e40
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x2e46 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h                ; 0x2e4b
        DB 0e8h, 089h, 046h, 0e6h, 0c4h, 05eh, 0e6h, 066h, 026h, 08bh, 047h, 025h, 0ebh, 003h, 066h, 033h ; 0x2e50; e8 -> 0x74dc cross-cell
        DB 0c0h, 0c4h, 05eh, 0fah, 066h, 026h, 003h, 047h, 021h, 066h, 050h, 0c4h, 05eh, 0fah, 066h, 026h ; 0x2e60
        DB 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h ; 0x2e70
        DB 010h, 0ebh, 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x2e80
        CALL    FAR PTR @Op14_0c92$qnv                 ; 0x2e89 9a +st3 -> (14,0x0c92) EMITTED
        DB 083h, 0c4h                                  ; 0x2e8e
        DB 004h, 00bh, 0c2h, 075h, 01eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x2e90
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x2e9b 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0e4h, 089h, 046h, 0e2h, 0c4h, 05eh, 0e2h, 066h, 026h, 08bh, 047h ; 0x2ea0
        DB 029h, 0ebh, 003h, 066h, 033h, 0c0h, 066h, 05ah, 066h, 003h, 0d0h, 066h, 029h, 056h, 0f2h, 0ffh ; 0x2eb0
        DB 076h, 0fch, 0ffh, 076h, 0fah                ; 0x2ec0
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x2ec5 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch          ; 0x2eca
        DB 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 00fh, 084h, 0adh, 000h, 0c4h, 05eh, 0fah, 066h ; 0x2ed0
        DB 026h, 083h, 07fh, 00ch, 000h, 074h, 00dh, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 00eh, 026h, 08bh ; 0x2ee0
        DB 047h, 00ch, 0ebh, 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x2ef0
        CALL    FAR PTR @Op14_0d30$qnv                 ; 0x2efa 9a +st3 -> (14,0x0d30) EMITTED
        DB 083h                                        ; 0x2eff
        DB 0c4h, 004h, 00bh, 0c2h, 075h, 01eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x2f00
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x2f0c 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 0c4h, 05eh, 0eeh, 066h, 026h, 08bh ; 0x2f11
        DB 047h, 025h, 0ebh, 003h, 066h, 033h, 0c0h, 0c4h, 05eh, 0fah, 066h, 026h, 003h, 047h, 021h, 066h ; 0x2f20
        DB 050h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0fah, 026h ; 0x2f30
        DB 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x2f40
        CALL    FAR PTR @Op14_0c92$qnv                 ; 0x2f4f 9a +st3 -> (14,0x0c92) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 01eh, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x2f54
        DB 0fah                                        ; 0x2f60
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x2f61 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0ech, 089h, 046h, 0eah, 0c4h ; 0x2f66
        DB 05eh, 0eah, 066h, 026h, 08bh, 047h, 029h, 0ebh, 003h, 066h, 033h, 0c0h, 066h, 05ah, 066h, 003h ; 0x2f70
        DB 0d0h, 066h, 03bh, 056h, 0f2h, 00fh, 08eh, 06bh, 0feh, 00bh, 0f6h, 075h, 016h, 0c4h, 05eh, 0fah ; 0x2f80
        DB 066h, 026h, 08bh, 047h, 01dh, 066h, 003h, 046h, 0f6h, 066h, 03bh, 046h, 00ah, 07eh, 004h, 0ebh ; 0x2f90
        DB 017h, 0ebh, 01fh, 00bh, 0f6h, 07eh, 01bh, 066h, 083h, 07eh, 0fah, 000h, 075h, 014h, 066h, 08bh ; 0x2fa0
        DB 046h, 00ah, 066h, 03bh, 046h, 0f6h, 075h, 00ah, 0b0h, 001h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x2fb0
        DB 04dh, 0cbh, 0b0h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2fc0
FN2fcc:
@Op13_2fcc$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x2fcc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; 0x2fd0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2fd9 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh                                  ; 0x2fde
        DB 006h, 026h, 083h, 07fh, 004h, 0ffh, 075h, 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 066h ; 0x2fe0
        DB 083h, 07eh, 00ah, 0ffh, 075h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 057h, 066h, 089h ; 0x2ff0
        DB 046h, 00ah, 066h, 083h, 07eh, 00ah, 000h, 07dh, 008h, 066h, 0c7h, 046h, 00ah, 000h, 000h, 000h ; 0x3000
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh, 046h ; 0x3010
        DB 00ah, 07dh, 010h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h ; 0x3020
        DB 089h, 046h, 00ah, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h ; 0x3030
        DB 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h    ; 0x3040
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x3047 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h                      ; 0x304c
        DB 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x3050
        CALL    FAR PTR @Op14_141c$qnv                 ; 0x305b 9a +st3 -> (14,0x141c) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 016h, 08dh, 046h, 0eeh, 050h, 016h, 08dh ; 0x3060
        DB 046h, 0f2h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 004h ; 0x3070
        CALL    FAR PTR @Op31_469d$qnv                 ; 0x307a 9a +st3 -> (31,0x469d) EMITTED
        DB 083h                                        ; 0x307f
        DB 0c4h, 00ah, 066h, 06ah, 001h, 066h, 0ffh, 076h, 0f6h, 066h, 0ffh, 076h, 0f2h, 0c4h, 05eh, 006h ; 0x3080
        DB 026h, 0ffh, 077h, 004h                      ; 0x3090
        CALL    FAR PTR @Op31_45ff$qnv                 ; 0x3094 9a +st3 -> (31,0x45ff) EMITTED
        DB 083h, 0c4h, 00eh, 066h, 06ah, 000h, 0ffh    ; 0x3099
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0f7h, 036h, 083h, 0c4h, 008h, 08dh, 066h, 0feh ; 0x30a0; e8 -> 0x67a1 cross-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x30b0

SEG13C  ENDS
        END
