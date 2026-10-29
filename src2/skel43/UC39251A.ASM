; UC39251A.ASM - UNLOCK.EXE ord-13 cell [0x1c39,0x251a) (2273 B of 27621; seg 13 gid 0x1060, actor_manager (records)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 27,621; fixup TABLES DIFFER (541/541 records, identical soffset sets; 20 far-call targets shifted per binary: H -> 0x18e5, 0x447d, 0x18e5, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x18e5, 0x1938, 0x18e5, 0x18e5, 0x1938, 0x24b9, 0x4557, U -> 0x189d, 0x438d, 0x189d, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x189d, 0x18f0, 0x189d, 0x189d, 0x18f0, 0x2475, 0x4467); data differs at 18 B in 9 clusters of the per-binary DGROUP-immediate class (
;         [0x07cc,0x07ce) [0x40fe,0x4100) [0x4129,0x412b) [0x4192,0x4194)
;         [0x457c,0x457e) [0x4d2e,0x4d30) [0x4d88,0x4d8a) [0x4df2,0x4df4)
;         [0x4e43,0x4e45)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 93 fns (1E-class) 19,282 B + 34 runs 8,339 B = 27,621 checksum-true (both binaries, identical span tables); 541 fixups by-tgt 1:131 10:2 11:1 13:76 14:205 15:17 19:7 20:2 22:1 3:1 31:13 35:7 37:11 40:24 7:39 8:4; by-stype st2 16 / st3 495 / st5 30; 453 far-call sites.
; zone md5 4811c7966ada6e00d8efde8871ef773a fixups 34 span 2273 B
; DEBT CLASSES: st3 -> (1,*) CRT x125, (10,*) x2, (11,*) x1, (14,*) x203, (15,*) x16, (19,*) x7, (20,*) x2, (22,*) x1, (3,*) x1, (31,*) x13, (35,*) x7, (37,*) x11, (40,*) x24, (7,*) x36, (8,*) x4 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; standing @Op13_* scaffolds (x4, mid-fn) STAY - landed-provider debt (the W-6 @Op36_*/@Op37_* class)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x30 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG13C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PA4A pad (now SEG12C only) and before the SEG14C cells; DEF ordinal 13 by first appearance); BYTE SEGDEF at the 0x1c39 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op14_0bad$qnv:FAR
        EXTRN   @Op14_0bf7$qnv:FAR
        EXTRN   @Op14_0c92$qnv:FAR
        EXTRN   @Op14_138a$qnv:FAR
        EXTRN   @Op14_14ba$qnv:FAR
        EXTRN   @Op14_2499$qnv:FAR
        EXTRN   @Op19_006b$qnv:FAR
        EXTRN   @Op19_01a8$qnv:FAR
        EXTRN   @Op19_02ed$qnv:FAR
        EXTRN   @Op19_04da$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op7_0be4$qnv:FAR
        EXTRN   @Op7_0ed2$qnv:FAR
        EXTRN   @Op7_0f3e$qnv:FAR
        EXTRN   @Op7_1f4f$qnv:FAR
        EXTRN   @Op13_6929$qnv:FAR

        PUBLIC  @Op13_1c39$qnv
        PUBLIC  @Op13_1dbd$qnv
        PUBLIC  @Op13_21f8$qnv
        PUBLIC  @Op13_2269$qnv
        PUBLIC  @Op13_22c3$qnv
        PUBLIC  @Op13_24f6$qnv
        PUBLIC  @Op13_2504$qnv
SEG13C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG13C

FN1c39:
@Op13_1c39$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1c39
        DB 01eh, 08eh, 0d8h, 0b8h, 054h, 000h          ; 0x1c40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c46 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c4h, 05eh, 006h                ; 0x1c4b
        DB 026h, 0f6h, 047h, 027h, 008h, 075h, 010h, 066h, 0c7h, 046h, 00eh, 000h, 000h, 000h, 000h, 066h ; 0x1c50
        DB 0c7h, 046h, 012h, 000h, 000h, 000h, 000h, 016h, 08dh, 046h, 012h, 050h, 016h, 08dh, 046h, 00eh ; 0x1c60
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 06fh, 04ah, 083h, 0c4h, 00ch, 066h ; 0x1c70; e8 -> 0x66eb cross-cell
        DB 08bh, 046h, 012h, 066h, 02bh, 046h, 00eh, 066h, 089h, 046h, 0fah, 06ah, 000h, 066h, 06ah, 000h ; 0x1c80
        DB 066h, 0ffh, 076h, 00eh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x1c90
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x1c9f 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h ; 0x1ca4
        DB 066h, 026h, 08bh, 047h, 02dh, 066h, 089h, 046h, 0f2h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x1cb0
        CALL    FAR PTR @Op7_0ed2$qnv                  ; 0x1cbf 9a +st3 -> (7,0x0ed2) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h ; 0x1cc4
        DB 066h, 08bh, 056h, 00eh, 066h, 02bh, 0d0h, 066h, 089h, 056h, 0eeh, 0ebh, 018h, 0c4h, 05eh, 0f2h ; 0x1cd0
        DB 066h, 026h, 08bh, 047h, 040h, 066h, 029h, 046h, 0eeh, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 047h ; 0x1ce0
        DB 008h, 066h, 089h, 046h, 0f2h, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 047h, 040h, 066h, 03bh, 046h ; 0x1cf0
        DB 0eeh, 07ch, 0dah, 016h, 08dh, 046h, 0aah, 050h, 016h, 08dh, 046h, 0cch, 050h ; 0x1d00
        CALL    FAR PTR @Op19_01a8$qnv                 ; 0x1d0d 9a +st3 -> (19,0x01a8) EMITTED
        DB 083h, 0c4h, 008h, 066h, 083h, 07eh, 0fah, 000h, 075h, 02dh, 08dh, 046h, 0cch, 016h ; 0x1d12
        DB 050h, 08bh, 046h, 0f2h, 005h, 01ah, 000h, 0ffh, 076h, 0f4h, 050h, 0b9h, 022h, 000h ; 0x1d20
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x1d2e 9a +st3 -> (1,0x480f) EMITTED
        DB 08dh, 076h, 0cch, 08ch, 0d0h, 08dh, 07eh, 0aah, 016h, 007h, 01eh, 08eh, 0d8h ; 0x1d33
        DB 0fch, 0b9h, 011h, 000h, 0f3h, 0a5h, 01fh, 0ebh, 03dh, 0ebh, 034h, 08bh, 046h, 0f2h, 005h, 01ah ; 0x1d40
        DB 000h, 0ffh, 076h, 0f4h, 050h, 016h, 08dh, 046h, 0aah, 050h, 016h, 08dh, 046h, 0cch, 050h ; 0x1d50
        CALL    FAR PTR @Op19_02ed$qnv                 ; 0x1d5f 9a +st3 -> (19,0x02ed) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 047h, 040h, 066h ; 0x1d64
        DB 029h, 046h, 0fah, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0f2h, 066h ; 0x1d70
        DB 083h, 07eh, 0fah, 000h, 07fh, 0c5h, 081h, 066h, 0e4h, 0ffh, 000h, 081h, 066h, 0c2h, 0ffh, 000h ; 0x1d80
        DB 08dh, 076h, 0cch, 08ch, 0d0h, 0c4h, 07eh, 00ah, 01eh, 08eh, 0d8h, 0fch, 0b9h, 011h, 000h, 0f3h ; 0x1d90
        DB 0a5h, 01fh, 016h, 08dh, 046h, 0aah, 050h, 016h, 08dh, 046h, 0cch, 050h ; 0x1da0
        CALL    FAR PTR @Op19_04da$qnv                 ; 0x1dac 9a +st3 -> (19,0x04da) EMITTED
        DB 083h, 0c4h, 008h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1db1
FN1dbd:
@Op13_1dbd$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x1dbd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1dc0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1dc9 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 0ffh                                  ; 0x1dce
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 04dh, 026h, 0ffh, 077h, 04bh ; 0x1dd0
        CALL    FAR PTR @Op7_1f4f$qnv                  ; 0x1ddb 9a +st3 -> (7,0x1f4f) EMITTED
        DB 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 0f6h, 047h, 027h, 008h, 075h, 018h, 066h, 0c7h, 046h ; 0x1de0
        DB 010h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h ; 0x1df0
        DB 01dh, 066h, 089h, 046h, 014h, 066h, 0ffh, 076h, 014h, 066h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x1e00
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 007h ; 0x1e10; e8 -> 0x1e28 intra-cell
        DB 000h, 083h, 0c4h, 012h, 01fh, 05dh, 04dh, 0cbh ; 0x1e20
FN1e28:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1e28
        DB 08eh, 0d8h, 0b8h, 028h, 000h                ; 0x1e30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1e35 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00eh, 016h, 08dh          ; 0x1e3a
        DB 046h, 014h, 050h, 016h, 08dh, 046h, 010h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x1e40
        DB 0e8h, 098h, 048h, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh ; 0x1e50; e8 -> 0x66eb cross-cell
        DB 047h, 021h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 014h, 066h, 02bh, 046h, 010h, 066h, 089h ; 0x1e60
        DB 046h, 0f6h, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 010h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x1e70
        DB 077h, 008h, 026h, 0ffh, 077h, 006h          ; 0x1e80
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x1e86 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h                ; 0x1e8b
        DB 0f4h, 089h, 046h, 0f2h, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 047h, 02dh, 066h, 089h, 046h, 0eeh ; 0x1e90
        DB 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh          ; 0x1ea0
        CALL    FAR PTR @Op7_0ed2$qnv                  ; 0x1ea6 9a +st3 -> (7,0x0ed2) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h                ; 0x1eab
        DB 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 08bh, 056h, 010h, 066h, 02bh, 0d0h, 066h, 089h ; 0x1eb0
        DB 056h, 0eah, 0ebh, 018h, 0c4h, 05eh, 0eeh, 066h, 026h, 08bh, 047h, 040h, 066h, 029h, 046h, 0eah ; 0x1ec0
        DB 0c4h, 05eh, 0eeh, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0eeh, 0c4h, 05eh, 0eeh, 066h ; 0x1ed0
        DB 026h, 083h, 07fh, 008h, 000h, 074h, 00eh, 0c4h, 05eh, 0eeh, 066h, 026h, 08bh, 047h, 040h, 066h ; 0x1ee0
        DB 03bh, 046h, 0eah, 07eh, 0cfh, 066h, 08bh, 046h, 0eah, 066h, 003h, 046h, 0f6h, 066h, 089h, 046h ; 0x1ef0
        DB 0e6h, 066h, 08bh, 046h, 0eeh, 066h, 089h, 046h, 0e2h, 066h, 083h, 07eh, 0eah, 000h, 075h, 023h ; 0x1f00
        DB 0c4h, 05eh, 0e2h, 066h, 026h, 083h, 07fh, 00ch, 000h, 074h, 018h, 0c4h, 05eh, 0e2h, 066h, 026h ; 0x1f10
        DB 08bh, 047h, 00ch, 066h, 089h, 046h, 0e2h, 0c4h, 05eh, 0e2h, 066h, 026h, 08bh, 047h, 040h, 066h ; 0x1f20
        DB 001h, 046h, 0e6h, 066h, 083h, 07eh, 0eah, 000h, 07eh, 018h, 066h, 0ffh, 076h, 0eah, 0ffh, 076h ; 0x1f30
        DB 0f0h, 0ffh, 076h, 0eeh                      ; 0x1f40
        CALL    FAR PTR @Op7_0be4$qnv                  ; 0x1f44 9a +st3 -> (7,0x0be4) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0f0h, 089h    ; 0x1f49
        DB 046h, 0eeh, 06ah, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 04dh, 026h, 0ffh, 077h, 04bh ; 0x1f50
        CALL    FAR PTR @Op7_1f4f$qnv                  ; 0x1f5f 9a +st3 -> (7,0x1f4f) EMITTED
        DB 083h, 0c4h, 006h, 0e9h, 09fh, 000h, 056h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x1f64
        DB 00ah, 08bh, 046h, 0eeh, 005h, 01ah, 000h, 0ffh, 076h, 0f0h, 050h ; 0x1f70
        CALL    FAR PTR @Op19_006b$qnv                 ; 0x1f7b 9a +st3 -> (19,0x006b) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 0eeh, 026h, 0c6h, 047h, 058h, 000h, 0c4h, 05eh, 0eeh, 066h, 026h ; 0x1f80
        DB 08bh, 047h, 012h, 066h, 089h, 046h, 0d6h, 0c4h, 05eh, 0eeh, 066h, 026h, 083h, 07fh, 016h, 000h ; 0x1f90
        DB 075h, 008h, 0c4h, 05eh, 0d6h, 026h, 0c6h, 047h, 03dh, 000h, 0ffh, 076h, 0d8h, 0ffh, 076h, 0d6h ; 0x1fa0
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x1fb0 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0d8h, 089h, 046h, 0d6h, 0ebh, 01ch ; 0x1fb5
        DB 0c4h, 05eh, 0d6h, 026h, 0c6h, 047h, 03dh, 000h, 0ffh, 076h, 0d8h, 0ffh, 076h, 0d6h ; 0x1fc0
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x1fce 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0d8h, 089h, 046h, 0d6h, 066h, 083h, 07eh, 0d6h ; 0x1fd3
        DB 000h, 074h, 00eh, 0c4h, 05eh, 0d6h, 066h, 026h, 08bh, 047h, 02dh, 066h, 03bh, 046h, 0eeh, 074h ; 0x1fe0
        DB 0cfh, 0c4h, 05eh, 0eeh, 066h, 026h, 08bh, 047h, 040h, 066h, 029h, 046h, 0f6h, 0c4h, 05eh, 0eeh ; 0x1ff0
        DB 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0eeh, 066h, 083h, 07eh, 0eeh, 000h, 074h, 010h ; 0x2000
        DB 0c4h, 05eh, 0eeh, 066h, 026h, 08bh, 047h, 040h, 066h, 03bh, 046h, 0f6h, 00fh, 08eh, 04ah, 0ffh ; 0x2010
        DB 066h, 083h, 07eh, 0eeh, 000h, 074h, 032h, 066h, 083h, 07eh, 0f6h, 000h, 07eh, 02bh, 066h, 0ffh ; 0x2020
        DB 076h, 0f6h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh ; 0x2030
        CALL    FAR PTR @Op7_0be4$qnv                  ; 0x2038 9a +st3 -> (7,0x0be4) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x203d
        DB 056h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 08bh, 046h, 0eeh, 005h, 01ah, 000h, 0ffh, 076h, 0f0h ; 0x2040
        DB 050h                                        ; 0x2050
        CALL    FAR PTR @Op19_006b$qnv                 ; 0x2051 9a +st3 -> (19,0x006b) EMITTED
        DB 083h, 0c4h, 00ah, 06ah, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x2056
        DB 077h, 04dh, 026h, 0ffh, 077h, 04bh          ; 0x2060
        CALL    FAR PTR @Op7_1f4f$qnv                  ; 0x2066 9a +st3 -> (7,0x1f4f) EMITTED
        DB 083h, 0c4h, 006h, 0ebh, 03fh                ; 0x206b
        DB 06ah, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 04dh, 026h, 0ffh, 077h, 04bh ; 0x2070
        CALL    FAR PTR @Op7_1f4f$qnv                  ; 0x207d 9a +st3 -> (7,0x1f4f) EMITTED
        DB 083h, 0c4h, 006h, 0ffh, 076h, 0e4h, 0ffh, 076h, 0e2h ; 0x2082
        CALL    FAR PTR @Op7_0f3e$qnv                  ; 0x208b 9a +st3 -> (7,0x0f3e) EMITTED
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 075h, 018h, 0c4h, 05eh, 0e2h, 066h, 026h, 08bh, 047h, 040h, 066h ; 0x2090
        DB 029h, 046h, 0e6h, 0c4h, 05eh, 0e2h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0e2h, 066h ; 0x20a0
        DB 083h, 07eh, 0e2h, 000h, 074h, 00eh, 0c4h, 05eh, 0e2h, 066h, 026h, 08bh, 047h, 040h, 066h, 03bh ; 0x20b0
        DB 046h, 0e6h, 07eh, 0ach, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x20c0
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x20ca 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h                                        ; 0x20cf
        DB 0c4h, 004h, 089h, 056h, 0e0h, 089h, 046h, 0deh, 0ffh, 076h, 0e0h, 0ffh, 076h, 0deh ; 0x20d0
        CALL    FAR PTR @Op14_138a$qnv                 ; 0x20de 9a +st3 -> (14,0x138a) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h ; 0x20e3
        DB 08bh, 056h, 010h, 066h, 02bh, 0d0h, 066h, 089h, 056h, 0dah, 06ah, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x20f0
        DB 0ffh, 077h, 04dh, 026h, 0ffh, 077h, 04bh    ; 0x2100
        CALL    FAR PTR @Op7_1f4f$qnv                  ; 0x2107 9a +st3 -> (7,0x1f4f) EMITTED
        DB 083h, 0c4h, 006h, 0c4h                      ; 0x210c
        DB 05eh, 006h, 026h, 0f6h, 047h, 027h, 002h, 00fh, 084h, 0b2h, 000h, 08bh, 046h, 006h, 005h, 00bh ; 0x2110
        DB 000h, 0ffh, 076h, 008h, 050h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 0dah, 066h, 06ah, 000h, 066h ; 0x2120
        DB 06ah, 000h, 0ffh, 076h, 0e0h, 0ffh, 076h, 0deh ; 0x2130
        CALL    FAR PTR @Op14_2499$qnv                 ; 0x2138 9a +st3 -> (14,0x2499) EMITTED
        DB 083h, 0c4h, 018h                            ; 0x213d
        DB 0c4h, 05eh, 0deh, 066h, 026h, 08bh, 047h, 01dh, 066h, 02bh, 046h, 0dah, 066h, 001h, 046h, 010h ; 0x2140
        DB 0ebh, 05ch, 0c4h, 05eh, 0deh, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0deh ; 0x2150
        DB 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00eh, 0ffh, 076h, 0e0h, 0ffh, 076h, 0deh ; 0x2160
        CALL    FAR PTR @Op14_0c92$qnv                 ; 0x2170 9a +st3 -> (14,0x0c92) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0e0h, 089h, 046h, 0deh, 08bh, 046h ; 0x2175
        DB 006h, 005h, 00bh, 000h, 0ffh, 076h, 008h, 050h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah ; 0x2180
        DB 000h, 066h, 06ah, 000h, 0ffh, 076h, 0e0h, 0ffh, 076h, 0deh ; 0x2190
        CALL    FAR PTR @Op14_2499$qnv                 ; 0x219a 9a +st3 -> (14,0x2499) EMITTED
        DB 083h                                        ; 0x219f
        DB 0c4h, 018h, 0c4h, 05eh, 0deh, 066h, 026h, 08bh, 047h, 01dh, 066h, 001h, 046h, 010h, 066h, 08bh ; 0x21a0
        DB 046h, 010h, 066h, 03bh, 046h, 014h, 07ch, 09ah, 06ah, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x21b0
        DB 04dh, 026h, 0ffh, 077h, 04bh                ; 0x21c0
        CALL    FAR PTR @Op7_1f4f$qnv                  ; 0x21c5 9a +st3 -> (7,0x1f4f) EMITTED
        DB 083h, 0c4h, 006h, 066h, 0ffh, 076h          ; 0x21ca
        DB 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 001h, 046h, 083h, 0c4h, 008h, 066h ; 0x21d0; e8 -> 0x67dd cross-cell
        DB 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0b4h, 045h, 083h, 0c4h, 008h ; 0x21e0; e8 -> 0x67a1 cross-cell
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x21f0
FN21f8:
@Op13_21f8$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x21f8
        DB 08eh, 0d8h, 0b8h, 022h, 000h                ; 0x2200
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2205 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 0ffh          ; 0x220a
        DB 076h, 010h, 066h, 0ffh, 076h, 00ch, 016h, 08dh, 046h, 0dch, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x2210
        DB 006h, 00eh, 0e8h, 014h, 0fah, 083h, 0c4h, 010h, 085h, 076h, 0f4h, 074h, 014h, 08bh, 0c6h, 0f7h ; 0x2220; e8 -> 0x1c39 intra-cell
        DB 0d0h, 089h, 046h, 0f4h, 066h, 0ffh, 076h, 010h, 066h, 0ffh, 076h, 00ch, 068h, 000h, 001h, 0ebh ; 0x2230
        DB 00eh, 089h, 076h, 0f4h, 066h, 0ffh, 076h, 010h, 066h, 0ffh, 076h, 00ch, 068h, 000h, 002h, 016h ; 0x2240
        DB 08dh, 046h, 0dch, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 05fh, 0fbh, 083h, 0c4h ; 0x2250; e8 -> 0x1dbd intra-cell
        DB 012h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2260
FN2269:
@Op13_2269$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x2269
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x2270
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2275 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 00ah, 000h, 074h          ; 0x227a
        DB 00fh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 057h, 0c4h, 05eh, 00ah, 066h, 026h, 089h, 007h ; 0x2280
        DB 066h, 083h, 07eh, 00eh, 000h, 074h, 00fh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh, 0c4h ; 0x2290
        DB 05eh, 00eh, 066h, 026h, 089h, 007h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 057h, 0c4h, 05eh ; 0x22a0
        DB 006h, 066h, 026h, 03bh, 047h, 05bh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh ; 0x22b0
        DB 05dh, 04dh, 0cbh                            ; 0x22c0
FN22c3:
@Op13_22c3$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; 0x22c3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x22d0 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 00eh, 050h, 016h, 08dh, 046h, 00ah, 050h, 0ffh ; 0x22d5
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 001h, 044h, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h ; 0x22e0; e8 -> 0x66eb cross-cell
        DB 066h, 026h, 08bh, 047h, 057h, 066h, 03bh, 046h, 00ah, 07dh, 048h, 0c4h, 05eh, 006h, 066h, 026h ; 0x22f0
        DB 08bh, 047h, 057h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 05bh, 07dh, 036h, 06ah, 000h, 0c4h ; 0x2300
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh, 066h, 03bh, 046h, 00ah, 07eh, 006h, 066h, 08bh, 046h ; 0x2310
        DB 00ah, 0ebh, 008h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh, 066h, 050h, 0c4h, 05eh, 006h ; 0x2320
        DB 066h, 026h, 0ffh, 077h, 057h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0dah, 001h ; 0x2330; e8 -> 0x251a cross-cell
        DB 083h, 0c4h, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh, 066h, 03bh, 046h, 00eh, 07eh ; 0x2340
        DB 048h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 057h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h ; 0x2350
        DB 05bh, 07dh, 036h, 06ah, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 05bh, 0c4h, 05eh, 006h ; 0x2360
        DB 066h, 026h, 08bh, 047h, 057h, 066h, 03bh, 046h, 00eh, 07eh, 00ah, 0c4h, 05eh, 006h, 066h, 026h ; 0x2370
        DB 08bh, 047h, 057h, 0ebh, 004h, 066h, 08bh, 046h, 00eh, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x2380
        DB 006h, 090h, 00eh, 0e8h, 084h, 001h, 083h, 0c4h, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h ; 0x2390; e8 -> 0x251a cross-cell
        DB 057h, 066h, 03bh, 046h, 00ah, 07eh, 03ch, 066h, 08bh, 046h, 00ah, 066h, 03bh, 046h, 00eh, 07dh ; 0x23a0
        DB 032h, 06ah, 001h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 057h, 066h, 03bh, 046h, 00eh, 07dh ; 0x23b0
        DB 00ah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 057h, 0ebh, 004h, 066h, 08bh, 046h, 00eh, 066h ; 0x23c0
        DB 050h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 03ah, 001h ; 0x23d0; e8 -> 0x251a cross-cell
        DB 083h, 0c4h, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh, 066h, 03bh, 046h, 00eh, 07dh ; 0x23e0
        DB 03ch, 066h, 08bh, 046h, 00ah, 066h, 03bh, 046h, 00eh, 07dh, 032h, 06ah, 001h, 066h, 0ffh, 076h ; 0x23f0
        DB 00eh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh, 066h, 03bh, 046h, 00ah, 07dh, 006h, 066h ; 0x2400
        DB 08bh, 046h, 00ah, 0ebh, 008h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh, 066h, 050h, 0ffh ; 0x2410
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0f0h, 000h, 083h, 0c4h, 00eh, 0c4h, 05eh, 006h ; 0x2420; e8 -> 0x251a cross-cell
        DB 026h, 08ah, 047h, 070h, 050h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x2430
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 05ch, 03dh, 083h, 0c4h, 00eh, 0c4h, 05eh, 006h, 066h, 08bh ; 0x2440; e8 -> 0x61a4 cross-cell
        DB 046h, 00ah, 066h, 026h, 089h, 047h, 057h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00eh, 066h, 026h ; 0x2450
        DB 089h, 047h, 05bh, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 07eh, 000h, 074h, 06ah, 0c4h, 05eh, 006h ; 0x2460
        DB 066h, 026h, 00fh, 0bfh, 047h, 07fh, 0c4h, 05eh, 006h, 066h, 026h, 02bh, 047h, 00bh, 066h, 089h ; 0x2470
        DB 046h, 0eeh, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 087h, 083h, 000h, 0c4h, 05eh, 006h, 066h ; 0x2480
        DB 026h, 02bh, 047h, 00bh, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 087h ; 0x2490
        DB 081h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 02bh, 047h, 00fh, 066h, 089h, 046h, 0f2h, 0c4h, 05eh ; 0x24a0
        DB 006h, 066h, 026h, 00fh, 0bfh, 087h, 085h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 02bh, 047h, 00fh ; 0x24b0
        DB 066h, 089h, 046h, 0fah, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x24c0
        DB 00eh, 0e8h, 0cdh, 042h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 057h, 0c4h ; 0x24d0; e8 -> 0x67a1 cross-cell
        DB 05eh, 006h, 066h, 026h, 089h, 047h, 05fh, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 07eh, 000h, 08dh ; 0x24e0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x24f0
@Op13_24f6$qnv LABEL BYTE                        ; = 0x24f6 (XL0715 mint)
        DD      FAR PTR @Op13_6929$qnv                  ; 0x24f6 +st3 -> (13,0x6929) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h ; 0x24fa
        DB 000h, 000h, 000h, 000h ; 0x2500
@Op13_2504$qnv LABEL BYTE                        ; = 0x2504 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x2504
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x2510; st5@0x2518 (13,0x24f6) RAW/DEBT

; DEBT rows:
;   0x24f6 st3 -> (13,0x6929)
;   0x2518 st5 -> (13,0x24f6)

SEG13C  ENDS
        END
