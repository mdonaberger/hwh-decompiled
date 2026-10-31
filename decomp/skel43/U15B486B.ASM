; U15B486B.ASM - UNLOCK.EXE ord-13 cell [0x415b,0x486b) (1808 B of 27621; seg 13 gid 0x1060, actor_manager (records)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 27,621; fixup TABLES DIFFER (541/541 records, identical soffset sets; 20 far-call targets shifted per binary: H -> 0x18e5, 0x447d, 0x18e5, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x18e5, 0x1938, 0x18e5, 0x18e5, 0x1938, 0x24b9, 0x4557, U -> 0x189d, 0x438d, 0x189d, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x189d, 0x18f0, 0x189d, 0x189d, 0x18f0, 0x2475, 0x4467); data differs at 18 B in 9 clusters of the per-binary DGROUP-immediate class (
;         [0x07cc,0x07ce) [0x40fe,0x4100) [0x4129,0x412b) [0x4192,0x4194)
;         [0x457c,0x457e) [0x4d2e,0x4d30) [0x4d88,0x4d8a) [0x4df2,0x4df4)
;         [0x4e43,0x4e45)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 93 fns (1E-class) 19,282 B + 34 runs 8,339 B = 27,621 checksum-true (both binaries, identical span tables); 541 fixups by-tgt 1:131 10:2 11:1 13:76 14:205 15:17 19:7 20:2 22:1 3:1 31:13 35:7 37:11 40:24 7:39 8:4; by-stype st2 16 / st3 495 / st5 30; 453 far-call sites.
; zone md5 6b62aeb4839932cb5c88482aee05b4fb fixups 43 span 1808 B
; DEBT CLASSES: st3 -> (1,*) CRT x125, (10,*) x2, (11,*) x1, (14,*) x203, (15,*) x16, (19,*) x7, (20,*) x2, (22,*) x1, (3,*) x1, (31,*) x13, (35,*) x7, (37,*) x11, (40,*) x24, (7,*) x36, (8,*) x4 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; standing @Op13_* scaffolds (x4, mid-fn) STAY - landed-provider debt (the W-6 @Op36_*/@Op37_* class)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x30 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG13C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PA4A pad (now SEG12C only) and before the SEG14C cells; DEF ordinal 13 by first appearance); BYTE SEGDEF at the 0x415b start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op14_0bad$qnv:FAR
        EXTRN   @Op14_0bf7$qnv:FAR
        EXTRN   @Op14_0c92$qnv:FAR
        EXTRN   @Op14_138a$qnv:FAR
        EXTRN   @Op14_14ba$qnv:FAR
        EXTRN   @Op14_2499$qnv:FAR
        EXTRN   @Op14_580c$qnv:FAR
        EXTRN   @Op14_5af6$qnv:FAR
        EXTRN   @Op14_5b92$qnv:FAR
        EXTRN   @Op15_0b84$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR
        EXTRN   @Op37_0e6c$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op37_0fe6$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op40_030b$qnv:FAR
        EXTRN   @Op7_094a$qnv:FAR
        EXTRN   @Op7_1b58$qnv:FAR
        EXTRN   @Op7_1df3$qnv:FAR
        EXTRN   @Op8_1317$qnv:FAR
        EXTRN   @Op8_135f$qnv:FAR
        EXTRN   @Op13_0000$qnv:FAR
        EXTRN   @Op13_690f$qnv:FAR

        PUBLIC  @Op13_415b$qnv
        PUBLIC  @Op13_4633$qnv
        PUBLIC  @Op13_4641$qnv
        PUBLIC  @Op13_464f$qnv
        PUBLIC  @Op13_4675$qnv
        PUBLIC  @Op13_482a$qnv
        PUBLIC  @Op13_483f$qnv
        PUBLIC  @Op13_4856$qnv
SEG13C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG13C

FN415b:
@Op13_415b$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x415b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 060h, 000h ; 0x4160
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4168 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x416d
        DB      0ffh, 0ffh              ; 0x416e +st2 -> (13,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op13_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh                            ; 0x4170; st5@0x4171 (13,0x4145) RAW/DEBT
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x4173 9a +st3 -> (40,0x0000) EMITTED
        DB 016h, 08dh, 046h, 00eh, 050h, 016h, 08dh, 046h ; 0x4178
        DB 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 05eh, 025h, 083h, 0c4h, 00ch ; 0x4180; e8 -> 0x66eb cross-cell
        DB 01eh, 068h, 016h, 04eh                      ; 0x4190
        CALL    FAR PTR @Op8_1317$qnv                  ; 0x4194 9a +st3 -> (8,0x1317) EMITTED
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 084h    ; 0x4199
        DB 0d8h, 003h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 08bh, 000h, 000h, 00fh, 084h, 0cah, 003h ; 0x41a0
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 089h, 046h, 0d8h ; 0x41b0
        DB 06ah, 000h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x41c0
        DB 00eh, 0e8h, 0ach, 0d5h, 083h, 0c4h, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 08bh, 000h ; 0x41d0; e8 -> 0x1780 cross-cell
        DB 000h, 00fh, 084h, 092h, 003h, 066h, 0c7h, 046h, 0d0h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h ; 0x41e0
        DB 066h, 026h, 08bh, 047h, 057h, 066h, 089h, 046h, 0c8h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h ; 0x41f0
        DB 05bh, 066h, 089h, 046h, 0c4h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 057h, 066h, 03bh, 046h ; 0x4200
        DB 00ah, 07dh, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh, 066h, 03bh, 046h, 00ah, 07eh ; 0x4210
        DB 025h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 057h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h ; 0x4220
        DB 05bh, 074h, 013h, 066h, 06ah, 000h, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x4230
        DB 0e8h, 080h, 0e0h, 083h, 0c4h, 00ch, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 0c4h, 05eh ; 0x4240; e8 -> 0x22c3 cross-cell
        DB 006h, 026h, 0ffh, 0b7h, 08dh, 000h, 026h, 0ffh, 0b7h, 08bh, 000h ; 0x4250
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x425b 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0c0h, 089h, 046h, 0beh, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh ; 0x4260
        DB 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x4270
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x427d 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 052h, 050h                ; 0x4282
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x4287 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h                      ; 0x428c
        DB 056h, 0bch, 089h, 046h, 0bah, 0ffh, 076h, 0bch, 0ffh, 076h, 0bah ; 0x4290
        CALL    FAR PTR @Op14_138a$qnv                 ; 0x429b 9a +st3 -> (14,0x138a) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 08bh, 056h, 00ah ; 0x42a0
        DB 066h, 02bh, 0d0h, 066h, 089h, 056h, 0cch, 0e9h, 04dh, 002h, 0c4h, 05eh, 0bah, 066h, 026h, 08bh ; 0x42b0
        DB 047h, 021h, 066h, 089h, 046h, 0b6h, 0c4h, 05eh, 0beh, 066h, 026h, 08bh, 047h, 01dh, 066h, 003h ; 0x42c0
        DB 046h, 0d0h, 066h, 050h, 066h, 0ffh, 076h, 0d0h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 091h, 000h ; 0x42d0
        DB 026h, 0ffh, 0b7h, 08fh, 000h                ; 0x42e0
        CALL    FAR PTR @Op7_1b58$qnv                  ; 0x42e5 9a +st3 -> (7,0x1b58) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 056h, 0d6h          ; 0x42ea
        DB 089h, 046h, 0d4h, 08bh, 046h, 006h, 005h, 00bh, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 0d6h ; 0x42f0
        DB 0ffh, 076h, 0d4h, 066h, 0ffh, 076h, 0cch, 0c4h, 05eh, 0beh, 066h, 026h, 0ffh, 077h, 01dh, 0c4h ; 0x4300
        DB 05eh, 0beh, 026h, 0c4h, 05fh, 043h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 0ffh, 076h, 0bch ; 0x4310
        DB 0ffh, 076h, 0bah                            ; 0x4320
        CALL    FAR PTR @Op14_2499$qnv                 ; 0x4323 9a +st3 -> (14,0x2499) EMITTED
        DB 083h, 0c4h, 018h, 016h, 08dh, 046h, 09eh, 050h ; 0x4328
        DB 066h, 0ffh, 076h, 0cch, 0ffh, 076h, 0bch, 0ffh, 076h, 0bah ; 0x4330
        CALL    FAR PTR @Op14_5b92$qnv                 ; 0x433a 9a +st3 -> (14,0x5b92) EMITTED
        DB 083h                                        ; 0x433f
        DB 0c4h, 00ch, 088h, 046h, 0c3h, 080h, 07eh, 0c3h, 000h, 075h, 00eh, 0c4h, 05eh, 0bah, 066h, 026h ; 0x4340
        DB 08bh, 047h, 021h, 066h, 03bh, 046h, 0b6h, 074h, 030h, 066h, 0c7h, 046h, 0a2h, 000h, 000h, 000h ; 0x4350
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 03bh, 046h ; 0x4360
        DB 0d8h, 07dh, 006h, 066h, 08bh, 046h, 0d8h, 0ebh, 00ch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h ; 0x4370
        DB 066h, 026h, 08bh, 047h, 021h, 066h, 089h, 046h, 0a6h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h ; 0x4380
        DB 017h, 0c4h, 05eh, 006h, 066h, 026h, 02bh, 047h, 00fh, 066h, 089h, 046h, 0aah, 066h, 083h, 07eh ; 0x4390
        DB 09eh, 000h, 07ch, 013h, 016h, 08dh, 046h, 09eh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x43a0
        DB 00eh, 0e8h, 0edh, 023h, 083h, 0c4h, 008h, 0c4h, 05eh, 0beh, 066h, 026h, 08bh, 047h, 01dh, 066h ; 0x43b0; e8 -> 0x67a1 cross-cell
        DB 003h, 046h, 0d0h, 066h, 050h, 066h, 0ffh, 076h, 0d0h, 066h, 06ah, 0ffh, 0ffh, 076h, 008h, 0ffh ; 0x43c0
        DB 076h, 006h, 00eh, 0e8h, 088h, 0f9h, 083h, 0c4h, 010h, 089h, 056h, 0b4h, 089h, 046h, 0b2h, 0ffh ; 0x43d0; e8 -> 0x3d5e cross-cell
        DB 076h, 0b4h, 0ffh, 076h, 0b2h, 0c4h, 05eh, 0b2h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 0ebh ; 0x43e0
        DB 033h, 0ffh, 076h, 0b4h, 0ffh, 076h, 0b2h, 0c4h, 05eh, 0b2h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x43f0
        DB 010h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 0b0h, 0ffh, 076h, 0aeh ; 0x4400
        CALL    FAR PTR @Op15_0b84$qnv                 ; 0x440c 9a +st3 -> (15,0x0b84) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 0b4h, 0ffh, 076h, 0b2h, 0c4h, 05eh, 0b2h, 026h, 0c4h, 01fh ; 0x4411
        DB 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 004h, 089h, 056h, 0b0h, 089h, 046h, 0aeh, 066h, 083h, 07eh ; 0x4420
        DB 0aeh, 000h, 075h, 0bdh, 066h, 08bh, 046h, 0b2h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah ; 0x4430
        DB 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x4440
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x444b 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h ; 0x4450; e8 -> 0x4470 intra-cell
        DB 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh ; 0x4460
        DB 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 0c4h, 05eh, 0beh ; 0x4470; e8 -> 0x4481 intra-cell
        DB 066h, 026h, 08bh, 047h, 01dh, 066h, 001h, 046h, 0d0h, 0c4h, 05eh, 0beh, 066h, 026h, 08bh, 047h ; 0x4480
        DB 01dh, 066h, 001h, 046h, 0cch, 0c4h, 05eh, 0beh, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh ; 0x4490
        DB 0c4h, 05eh, 0beh, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00eh, 0ffh, 076h, 0c0h ; 0x44a0
        DB 0ffh, 076h, 0beh                            ; 0x44b0
        CALL    FAR PTR @Op14_0c92$qnv                 ; 0x44b3 9a +st3 -> (14,0x0c92) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 034h, 0c4h ; 0x44b8
        DB 05eh, 0bah, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0bah, 026h, 08bh, 057h ; 0x44c0
        DB 012h, 026h, 08bh, 047h, 010h, 0ebh, 00eh, 0ffh, 076h, 0bch, 0ffh, 076h, 0bah ; 0x44d0
        CALL    FAR PTR @Op14_0c92$qnv                 ; 0x44dd 9a +st3 -> (14,0x0c92) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0bch, 089h, 046h, 0bah, 066h, 0c7h, 046h, 0cch, 000h ; 0x44e2
        DB 000h, 000h, 000h, 0ffh, 076h, 0c0h, 0ffh, 076h, 0beh ; 0x44f0
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x44f9 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h                                  ; 0x44fe
        DB 004h, 089h, 056h, 0c0h, 089h, 046h, 0beh, 066h, 083h, 07eh, 0beh, 000h, 00fh, 085h, 0aah, 0fdh ; 0x4500
        DB 066h, 08bh, 046h, 0c8h, 066h, 03bh, 046h, 00ah, 07ch, 008h, 066h, 08bh, 046h, 0d0h, 066h, 001h ; 0x4510
        DB 046h, 0c8h, 066h, 08bh, 046h, 0c4h, 066h, 03bh, 046h, 00ah, 07ch, 008h, 066h, 08bh, 046h, 0d0h ; 0x4520
        DB 066h, 001h, 046h, 0c4h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 057h, 066h, 03bh, 046h, 0c8h ; 0x4530
        DB 075h, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh, 066h, 03bh, 046h, 0c4h, 074h, 015h ; 0x4540
        DB 066h, 0ffh, 076h, 0c4h, 066h, 0ffh, 076h, 0c8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x4550; e8 -> 0x22c3 cross-cell
        DB 061h, 0ddh, 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x4560
        DB 00eh, 0e8h, 069h, 022h, 083h, 0c4h, 008h, 0e9h, 0abh, 000h, 01eh, 068h, 016h, 04eh ; 0x4570; e8 -> 0x67dd cross-cell
        CALL    FAR PTR @Op8_135f$qnv                  ; 0x457e 9a +st3 -> (8,0x135f) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0dah, 089h, 046h, 0d8h, 066h, 083h, 07eh, 0d8h ; 0x4583
        DB 000h, 00fh, 084h, 090h, 000h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h ; 0x4590
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x459b 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 089h, 046h, 0d4h ; 0x45a0
        DB 066h, 08bh, 046h, 0d4h, 066h, 040h, 066h, 050h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h ; 0x45b0
        CALL    FAR PTR @Op37_0e6c$qnv                 ; 0x45be 9a +st3 -> (37,0x0e6c) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h ; 0x45c3
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x45cc 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0d8h, 026h, 0c4h, 01fh, 003h, 05eh, 0d4h, 026h, 0c6h, 007h ; 0x45d1
        DB 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh ; 0x45e0
        DB 076h, 00ah, 0c4h, 05eh, 0d8h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 0ffh, 076h, 008h, 0ffh ; 0x45f0
        DB 076h, 006h, 00eh, 0e8h, 089h, 0c9h, 083h, 0c4h, 01ch, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h ; 0x4600; e8 -> 0x0f8f cross-cell
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x460f 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h ; 0x4614
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x461d 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh ; 0x4622
        DB 05dh, 04dh, 0cbh ; 0x4630
@Op13_4633$qnv LABEL BYTE                        ; = 0x4633 (XL0715 mint)
        DD      FAR PTR @Op13_690f$qnv                  ; 0x4633 +st3 -> (13,0x690f) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x4637
        DB 000h ; 0x4640
@Op13_4641$qnv LABEL BYTE                        ; = 0x4641 (XL0715 mint)
        DD      FAR PTR @Op13_690f$qnv                  ; 0x4641 +st3 -> (13,0x690f) EMITTED
        DB 08fh, 040h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4645
@Op13_464f$qnv LABEL BYTE                        ; = 0x464f (XL0715 mint)
        DB 000h ; 0x464f
        DB 000h, 000h, 000h, 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h ; 0x4650
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h, 005h ; 0x4660; st5@0x4663 (13,0x4633) RAW/DEBT
        DB 000h, 000h, 000h, 0ffh, 0ffh                ; 0x4670; st5@0x4673 (13,0x4641) RAW/DEBT
FN4675:
@Op13_4675$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x4675
        DB 02ah, 000h                                  ; 0x4680
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4682 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x4687
        DB      0ffh, 0ffh              ; 0x4688 +st2 -> (13,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op13_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x468a
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x468d 9a +st3 -> (40,0x0000) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 08bh, 000h, 000h, 00fh, 084h, 07ch, 001h ; 0x4692
        DB 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 04dh, 026h, 0ffh, 077h, 04bh ; 0x46a0
        CALL    FAR PTR @Op7_094a$qnv                  ; 0x46ab 9a +st3 -> (7,0x094a) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 006h, 066h, 089h, 046h, 0fah, 066h ; 0x46b0
        DB 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x46c0
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x46ce 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h ; 0x46d3
        DB 0c7h, 046h, 0e4h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah ; 0x46e0
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e4h, 006h, 000h, 0ebh, 000h ; 0x46f0
        DB 0c4h, 05eh, 00ah, 066h, 026h, 083h, 0bfh, 08bh, 000h, 000h, 074h, 063h, 0c4h, 05eh, 00ah, 026h ; 0x4700
        DB 0ffh, 0b7h, 091h, 000h, 026h, 0ffh, 0b7h, 08fh, 000h ; 0x4710
        CALL    FAR PTR @Op7_094a$qnv                  ; 0x4719 9a +st3 -> (7,0x094a) EMITTED
        DB 083h, 0c4h                                  ; 0x471e
        DB 004h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 087h, 08bh, 000h, 066h, 089h, 046h, 0f6h, 066h, 083h ; 0x4720
        DB 07eh, 0f6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x4730
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x473d 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h ; 0x4742
        DB 046h, 0e4h, 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 0f6h, 026h ; 0x4750
        DB 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e4h, 016h, 000h, 0ebh, 000h, 0c4h ; 0x4760
        DB 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 0ffh, 077h, 01dh, 066h, 06ah, 000h, 0c4h, 05eh ; 0x4770
        DB 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x4780
        CALL    FAR PTR @Op14_580c$qnv                 ; 0x4789 9a +st3 -> (14,0x580c) EMITTED
        DB 083h, 0c4h                                  ; 0x478e
        DB 00ch, 0c4h, 05eh, 00ah, 026h, 089h, 057h, 008h, 026h, 089h, 047h, 006h, 0c4h, 05eh, 006h, 026h ; 0x4790
        DB 0c4h, 05fh, 006h, 066h, 026h, 0ffh, 077h, 01dh, 066h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x47a0
        DB 077h, 04dh, 026h, 0ffh, 077h, 04bh          ; 0x47b0
        CALL    FAR PTR @Op7_1b58$qnv                  ; 0x47b6 9a +st3 -> (7,0x1b58) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh                ; 0x47bb
        DB 00ah, 026h, 089h, 057h, 04dh, 026h, 089h, 047h, 04bh, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah ; 0x47c0
        DB 000h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x47d0
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x47dc 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0d6h, 089h, 046h, 0d4h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h ; 0x47e1
        DB 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 04dh, 026h, 0ffh, 077h, 04bh ; 0x47f0
        CALL    FAR PTR @Op7_1df3$qnv                  ; 0x47fb 9a +st3 -> (7,0x1df3) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 04dh, 026h, 0ffh, 077h, 04bh, 0ffh, 076h ; 0x4800
        DB 0d6h, 0ffh, 076h, 0d4h                      ; 0x4810
        CALL    FAR PTR @Op14_5af6$qnv                 ; 0x4814 9a +st3 -> (14,0x5af6) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 046h, 0d8h, 036h    ; 0x4819
        DB 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4820
FN482a:
@Op13_482a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x482a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x4830
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4836 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x483b
FN483f:
@Op13_483f$qnv:
        DB 08ch                                        ; 0x483f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x4840
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x484b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh          ; 0x4850
FN4856:
@Op13_4856$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x4856
        DB 033h, 0c0h                                  ; 0x4860
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4862 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x4867

; DEBT rows:
;   0x416e st2 -> (13,0x0000)
;   0x4171 st5 -> (13,0x4145)
;   0x4633 st3 -> (13,0x690f)
;   0x4641 st3 -> (13,0x690f)
;   0x4663 st5 -> (13,0x4633)
;   0x4673 st5 -> (13,0x4641)
;   0x4688 st2 -> (13,0x0000)
;   0x468b st5 -> (13,0x464f)

SEG13C  ENDS
        END
