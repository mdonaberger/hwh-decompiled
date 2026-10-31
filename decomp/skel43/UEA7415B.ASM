; UEA7415B.ASM - UNLOCK.EXE ord-13 cell [0x3ea7,0x415b) (692 B of 27621; seg 13 gid 0x1060, actor_manager (records)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 27,621; fixup TABLES DIFFER (541/541 records, identical soffset sets; 20 far-call targets shifted per binary: H -> 0x18e5, 0x447d, 0x18e5, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x18e5, 0x1938, 0x18e5, 0x18e5, 0x1938, 0x24b9, 0x4557, U -> 0x189d, 0x438d, 0x189d, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x189d, 0x18f0, 0x189d, 0x189d, 0x18f0, 0x2475, 0x4467); data differs at 18 B in 9 clusters of the per-binary DGROUP-immediate class (
;         [0x07cc,0x07ce) [0x40fe,0x4100) [0x4129,0x412b) [0x4192,0x4194)
;         [0x457c,0x457e) [0x4d2e,0x4d30) [0x4d88,0x4d8a) [0x4df2,0x4df4)
;         [0x4e43,0x4e45)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 93 fns (1E-class) 19,282 B + 34 runs 8,339 B = 27,621 checksum-true (both binaries, identical span tables); 541 fixups by-tgt 1:131 10:2 11:1 13:76 14:205 15:17 19:7 20:2 22:1 3:1 31:13 35:7 37:11 40:24 7:39 8:4; by-stype st2 16 / st3 495 / st5 30; 453 far-call sites.
; zone md5 f1a76721fc88a2e50197815f784f2dee fixups 23 span 692 B
; DEBT CLASSES: st3 -> (1,*) CRT x125, (10,*) x2, (11,*) x1, (14,*) x203, (15,*) x16, (19,*) x7, (20,*) x2, (22,*) x1, (3,*) x1, (31,*) x13, (35,*) x7, (37,*) x11, (40,*) x24, (7,*) x36, (8,*) x4 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; standing @Op13_* scaffolds (x4, mid-fn) STAY - landed-provider debt (the W-6 @Op36_*/@Op37_* class)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x30 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG13C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PA4A pad (now SEG12C only) and before the SEG14C cells; DEF ordinal 13 by first appearance); BYTE SEGDEF at the 0x3ea7 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op14_14ba$qnv:FAR
        EXTRN   @Op14_1f3a$qnv:FAR
        EXTRN   @Op14_2187$qnv:FAR
        EXTRN   @Op14_580c$qnv:FAR
        EXTRN   @Op14_5af6$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op37_0fe6$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op40_030b$qnv:FAR
        EXTRN   @Op7_094a$qnv:FAR
        EXTRN   @Op7_0ed2$qnv:FAR
        EXTRN   @Op7_1b58$qnv:FAR
        EXTRN   @Op7_1df3$qnv:FAR
        EXTRN   @Op8_1343$qnv:FAR
        EXTRN   @Op8_13ee$qnv:FAR
        EXTRN   @Op13_0000$qnv:FAR
        EXTRN   @Op13_6929$qnv:FAR

        PUBLIC  @Op13_4116$qnv
        PUBLIC  @Op13_4137$qnv
        PUBLIC  @Op13_4145$qnv
SEG13C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG13C

FN3ea7:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x3ea7
        DB 0d8h, 0b8h, 036h, 000h                      ; 0x3eb0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3eb4 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x3eb9
        DB      0ffh, 0ffh              ; 0x3eba +st2 -> (13,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op13_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x3ebc
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x3ebf 9a +st3 -> (40,0x0000) EMITTED
        DB 016h, 08dh, 046h, 00eh, 050h, 016h, 08dh, 046h, 00ah, 050h, 0ffh, 076h ; 0x3ec4
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 012h, 028h, 083h, 0c4h, 00ch, 066h, 08bh, 046h, 00eh ; 0x3ed0; e8 -> 0x66eb cross-cell
        DB 066h, 02bh, 046h, 00ah, 075h, 00eh, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh ; 0x3ee0
        DB 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 08bh, 000h, 000h, 074h, 04eh ; 0x3ef0
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 08bh, 000h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh ; 0x3f00
        DB 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x3f10
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x3f1c 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h ; 0x3f21
        DB 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h ; 0x3f30; e8 -> 0x3f41 intra-cell
        DB 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 0c4h, 05eh ; 0x3f40; e8 -> 0x3f52 intra-cell
        DB 006h, 066h, 026h, 083h, 0bfh, 08fh, 000h, 000h, 074h, 015h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h ; 0x3f50
        DB 091h, 000h, 026h, 0ffh, 0b7h, 08fh, 000h    ; 0x3f60
        CALL    FAR PTR @Op7_094a$qnv                  ; 0x3f67 9a +st3 -> (7,0x094a) EMITTED
        DB 083h, 0c4h, 004h, 066h                      ; 0x3f6c
        DB 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh ; 0x3f70
        DB 077h, 006h                                  ; 0x3f80
        CALL    FAR PTR @Op14_580c$qnv                 ; 0x3f82 9a +st3 -> (14,0x580c) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 089h, 097h ; 0x3f87
        DB 08dh, 000h, 026h, 089h, 087h, 08bh, 000h, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 00ah ; 0x3f90
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x3fa0
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x3fab 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0dah, 089h, 046h, 0d8h, 0c4h, 05eh, 0d8h, 066h, 026h, 08bh, 047h ; 0x3fb0
        DB 02dh, 066h, 089h, 046h, 0d4h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h ; 0x3fc0
        CALL    FAR PTR @Op7_0ed2$qnv                  ; 0x3fcb 9a +st3 -> (7,0x0ed2) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0d2h, 089h, 046h, 0d0h, 066h, 08bh, 046h, 00eh, 066h, 02bh, 046h ; 0x3fd0
        DB 0d0h, 066h, 050h, 066h, 08bh, 046h, 00ah, 066h, 02bh, 046h, 0d0h, 066h, 050h, 0ffh, 076h, 0d6h ; 0x3fe0
        DB 0ffh, 076h, 0d4h                            ; 0x3ff0
        CALL    FAR PTR @Op7_1b58$qnv                  ; 0x3ff3 9a +st3 -> (7,0x1b58) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 089h ; 0x3ff8
        DB 097h, 091h, 000h, 026h, 089h, 087h, 08fh, 000h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h ; 0x4000
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 08dh, 000h, 026h, 0ffh, 0b7h, 08bh, 000h ; 0x4010
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x401d 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0dah, 089h, 046h, 0d8h, 0ffh, 076h, 0dah, 0ffh, 076h ; 0x4022
        DB 0d8h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 091h, 000h, 026h, 0ffh, 0b7h, 08fh, 000h ; 0x4030
        CALL    FAR PTR @Op7_1df3$qnv                  ; 0x403e 9a +st3 -> (7,0x1df3) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 091h, 000h, 026h, 0ffh ; 0x4043
        DB 0b7h, 08fh, 000h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h ; 0x4050
        CALL    FAR PTR @Op14_5af6$qnv                 ; 0x4059 9a +st3 -> (14,0x5af6) EMITTED
        DB 083h, 0c4h                                  ; 0x405e
        DB 008h, 080h, 07eh, 012h, 000h, 074h, 017h, 06ah, 000h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h ; 0x4060
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 005h, 0d7h, 083h, 0c4h, 00eh, 066h, 08bh ; 0x4070; e8 -> 0x1780 cross-cell
        DB 046h, 00eh, 066h, 02bh, 046h, 00ah, 066h, 050h, 066h, 06ah, 000h, 0ffh, 076h, 0dah, 0ffh, 076h ; 0x4080
        DB 0d8h                                        ; 0x4090
        CALL    FAR PTR @Op14_2187$qnv                 ; 0x4091 9a +st3 -> (14,0x2187) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 056h, 0ceh, 089h, 046h, 0cch, 066h ; 0x4096
        DB 08bh, 046h, 0cch, 066h, 040h, 066h, 050h    ; 0x40a0
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x40a7 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 089h                      ; 0x40ac
        DB 056h, 0cah, 089h, 046h, 0c8h, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h ; 0x40b0
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x40bb 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 066h, 08bh, 046h, 00eh, 066h, 02bh, 046h, 00ah, 066h, 050h, 066h, 06ah, 000h ; 0x40c0
        DB 0c4h, 05eh, 0c8h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h ; 0x40d0
        CALL    FAR PTR @Op14_1f3a$qnv                 ; 0x40e0 9a +st3 -> (14,0x1f3a) EMITTED
        DB 083h, 0c4h, 010h, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h ; 0x40e5
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x40ee 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h, 01eh, 068h, 016h, 04eh ; 0x40f3
        CALL    FAR PTR @Op8_13ee$qnv                  ; 0x4100 9a +st3 -> (8,0x13ee) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh ; 0x4105
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x4110
FN4116:
@Op13_4116$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x4116
        DB 033h, 0c0h                                  ; 0x4120
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4122 9a +st3 -> (1,0x41cb) EMITTED
        DB 01eh, 068h, 016h, 04eh                      ; 0x4127
        CALL    FAR PTR @Op8_1343$qnv                  ; 0x412b 9a +st3 -> (8,0x1343) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x4130
@Op13_4137$qnv LABEL BYTE                        ; = 0x4137 (XL0715 mint)
        DD      FAR PTR @Op13_6929$qnv                  ; 0x4137 +st3 -> (13,0x6929) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h ; 0x413b
        DB 000h, 000h, 000h, 000h, 000h ; 0x4140
@Op13_4145$qnv LABEL BYTE                        ; = 0x4145 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h ; 0x4145
        DB 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x4150; st5@0x4159 (13,0x4137) RAW/DEBT

; DEBT rows:
;   0x3eba st2 -> (13,0x0000)
;   0x3ebd st5 -> (13,0x3e91)
;   0x4137 st3 -> (13,0x6929)
;   0x4159 st5 -> (13,0x4137)

SEG13C  ENDS
        END
