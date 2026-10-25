; U0C968EC.ASM - UNLOCK.EXE ord-13 cell [0x60c9,0x68ec) (2083 B of 27621; seg 13 gid 0x1060, actor_manager (records)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 27,621; fixup TABLES DIFFER (541/541 records, identical soffset sets; 20 far-call targets shifted per binary: H -> 0x18e5, 0x447d, 0x18e5, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x18e5, 0x1938, 0x18e5, 0x18e5, 0x1938, 0x24b9, 0x4557, U -> 0x189d, 0x438d, 0x189d, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x189d, 0x18f0, 0x189d, 0x189d, 0x18f0, 0x2475, 0x4467); data differs at 18 B in 9 clusters of the per-binary DGROUP-immediate class (
;         [0x07cc,0x07ce) [0x40fe,0x4100) [0x4129,0x412b) [0x4192,0x4194)
;         [0x457c,0x457e) [0x4d2e,0x4d30) [0x4d88,0x4d8a) [0x4df2,0x4df4)
;         [0x4e43,0x4e45)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 93 fns (1E-class) 19,282 B + 34 runs 8,339 B = 27,621 checksum-true (both binaries, identical span tables); 541 fixups by-tgt 1:131 10:2 11:1 13:76 14:205 15:17 19:7 20:2 22:1 3:1 31:13 35:7 37:11 40:24 7:39 8:4; by-stype st2 16 / st3 495 / st5 30; 453 far-call sites.
; zone md5 cc6b353e6e5788cbaa04f79649a8ba45 fixups 25 span 2083 B
; DEBT CLASSES: st3 -> (1,*) CRT x125, (10,*) x2, (11,*) x1, (14,*) x203, (15,*) x16, (19,*) x7, (20,*) x2, (22,*) x1, (3,*) x1, (31,*) x13, (35,*) x7, (37,*) x11, (40,*) x24, (7,*) x36, (8,*) x4 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; standing @Op13_* scaffolds (x4, mid-fn) STAY - landed-provider debt (the W-6 @Op36_*/@Op37_* class)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x30 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG13C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PA4A pad (now SEG12C only) and before the SEG14C cells; DEF ordinal 13 by first appearance); BYTE SEGDEF at the 0x60c9 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op10_1e29$qnv:FAR
        EXTRN   @Op14_138a$qnv:FAR
        EXTRN   @Op14_14ba$qnv:FAR
        EXTRN   @Op14_15f6$qnv:FAR
        EXTRN   @Op14_5125$qnv:FAR
        EXTRN   @Op14_531c$qnv:FAR
        EXTRN   @Op15_0c1c$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op1_4831$qnv:FAR
        EXTRN   @Op31_2475$qnv:FAR
        EXTRN   @Op31_4467$qnv:FAR

SEG13C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG13C

FN60c9:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x60c9
        DB 01eh, 08eh, 0d8h, 0b8h, 018h, 000h          ; 0x60d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x60d6 9a +st3 -> (1,0x41cb) EMITTED
        DB 08dh, 046h, 0e6h, 016h, 050h                ; 0x60db
        DB 08bh, 046h, 006h, 005h, 00bh, 000h, 0ffh, 076h, 008h, 050h, 0b9h, 010h, 000h ; 0x60e0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x60ed 9a +st3 -> (1,0x480f) EMITTED
        DB 066h, 06ah, 000h, 066h, 00fh, 0bfh, 046h, 00ah, 0c4h, 05eh, 006h, 066h, 026h, 02bh ; 0x60f2
        DB 047h, 00bh, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x6100
        CALL    FAR PTR @Op14_15f6$qnv                 ; 0x610f 9a +st3 -> (14,0x15f6) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh ; 0x6114
        DB 0f6h, 000h, 075h, 014h, 0c4h, 05eh, 00eh, 026h, 0c6h, 007h, 001h, 0bah, 0ffh, 0ffh, 0b8h, 0ffh ; 0x6120
        DB 0ffh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 066h, 00fh, 0bfh, 046h, 00ah, 066h, 089h, 046h ; 0x6130
        DB 0e6h, 066h, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0e6h, 050h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x6140
        CALL    FAR PTR @Op14_531c$qnv                 ; 0x6150 9a +st3 -> (14,0x531c) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh ; 0x6155
        DB 0f6h, 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh, 046h, 0fah, 075h, 009h, 0c4h, 05eh, 00eh, 026h ; 0x6160
        DB 0c6h, 007h, 001h, 0ebh, 007h, 0c4h, 05eh, 00eh, 026h, 0c6h, 007h, 000h, 0ffh, 076h, 0f8h, 0ffh ; 0x6170
        DB 076h, 0f6h                                  ; 0x6180
        CALL    FAR PTR @Op14_138a$qnv                 ; 0x6182 9a +st3 -> (14,0x138a) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h ; 0x6187
        DB 083h, 0c4h, 004h, 066h, 001h, 046h, 0fah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh ; 0x6190
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x61a0
FN61a4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 050h ; 0x61a4
        DB 000h                                        ; 0x61b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x61b1 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 057h, 066h, 089h ; 0x61b6
        DB 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh, 066h, 089h, 046h, 0f6h, 0c4h, 05eh ; 0x61c0
        DB 006h, 026h, 08ah, 047h, 070h, 088h, 046h, 0f5h, 0c7h, 046h, 0e8h, 0ffh, 0feh, 0c7h, 046h, 0c6h ; 0x61d0; e8 -> 0x60dc intra-cell
        DB 000h, 001h, 06ah, 005h                      ; 0x61e0
        CALL    FAR PTR @Op10_1e29$qnv                 ; 0x61e4 9a +st3 -> (10,0x1e29) EMITTED
        DB 083h, 0c4h, 002h, 089h, 046h, 0f2h, 08ah    ; 0x61e9
        DB 046h, 012h, 03ah, 046h, 0f5h, 075h, 028h, 066h, 08bh, 046h, 00ah, 066h, 03bh, 046h, 0f6h, 07dh ; 0x61f0
        DB 01eh, 066h, 08bh, 046h, 00eh, 066h, 03bh, 046h, 0fah, 07eh, 014h, 066h, 08bh, 046h, 0f6h, 066h ; 0x6200
        DB 03bh, 046h, 0fah, 074h, 00ah, 066h, 08bh, 046h, 00eh, 066h, 03bh, 046h, 00ah, 075h, 05dh, 080h ; 0x6210
        DB 07eh, 0f5h, 000h, 074h, 027h, 066h, 08bh, 046h, 0f6h, 066h, 03bh, 046h, 0fah, 07eh, 01dh, 066h ; 0x6220
        DB 0ffh, 076h, 0f6h, 066h, 0ffh, 076h, 0fah, 068h, 000h, 004h, 016h, 08dh, 046h, 0d0h, 050h, 0ffh ; 0x6230
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0dfh, 0bbh, 083h, 0c4h, 012h, 080h, 07eh, 012h, 000h ; 0x6240; e8 -> 0x1e28 cross-cell
        DB 074h, 027h, 066h, 08bh, 046h, 00eh, 066h, 03bh, 046h, 00ah, 07eh, 01dh, 066h, 0ffh, 076h, 00eh ; 0x6250
        DB 066h, 0ffh, 076h, 00ah, 068h, 000h, 008h, 016h, 08dh, 046h, 0aeh, 050h, 0ffh, 076h, 008h, 0ffh ; 0x6260
        DB 076h, 006h, 00eh, 0e8h, 0b2h, 0bbh, 083h, 0c4h, 012h, 0e9h, 0a8h, 000h, 080h, 07eh, 012h, 000h ; 0x6270; e8 -> 0x1e28 cross-cell
        DB 00fh, 084h, 0a0h, 000h, 066h, 08bh, 046h, 0fah, 066h, 03bh, 046h, 00ah, 07dh, 01fh, 066h, 0ffh ; 0x6280
        DB 076h, 00ah, 066h, 0ffh, 076h, 0fah, 068h, 000h, 004h, 016h, 08dh, 046h, 0d0h, 050h, 0ffh, 076h ; 0x6290
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 080h, 0bbh, 083h, 0c4h, 012h, 0ebh, 027h, 066h, 08bh, 046h ; 0x62a0; e8 -> 0x1e28 cross-cell
        DB 0fah, 066h, 03bh, 046h, 00ah, 07eh, 01dh, 066h, 0ffh, 076h, 0fah, 066h, 0ffh, 076h, 00ah, 068h ; 0x62b0
        DB 000h, 008h, 016h, 08dh, 046h, 0aeh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 057h ; 0x62c0; e8 -> 0x1e28 cross-cell
        DB 0bbh, 083h, 0c4h, 012h, 066h, 08bh, 046h, 0f6h, 066h, 03bh, 046h, 00eh, 07eh, 01fh, 066h, 0ffh ; 0x62d0
        DB 076h, 0f6h, 066h, 0ffh, 076h, 00eh, 068h, 000h, 004h, 016h, 08dh, 046h, 0d0h, 050h, 0ffh, 076h ; 0x62e0
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 030h, 0bbh, 083h, 0c4h, 012h, 0ebh, 027h, 066h, 08bh, 046h ; 0x62f0; e8 -> 0x1e28 cross-cell
        DB 0f6h, 066h, 03bh, 046h, 00eh, 07dh, 01dh, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 0f6h, 068h ; 0x6300
        DB 000h, 008h, 016h, 08dh, 046h, 0aeh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 007h ; 0x6310; e8 -> 0x1e28 cross-cell
        DB 0bbh, 083h, 0c4h, 012h, 0ffh, 076h, 0f2h    ; 0x6320
        CALL    FAR PTR @Op10_1e29$qnv                 ; 0x6327 9a +st3 -> (10,0x1e29) EMITTED
        DB 083h, 0c4h, 002h, 08dh                      ; 0x632c
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x6330
FN6336:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x6336
        DB 033h, 0c0h                                  ; 0x6340
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x6342 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 073h, 000h, 075h ; 0x6347
        DB 012h, 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 07ah, 0c4h, 05eh, 006h, 026h, 0c6h ; 0x6350
        DB 047h, 073h, 001h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 07ah, 01fh, 05dh, 04dh, 0cbh ; 0x6360
FN636e:
        DB 08ch, 0d0h                                  ; 0x636e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x6370
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x637a 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah                                        ; 0x637f
        DB 056h, 006h, 08ah, 0c2h, 098h, 03dh, 020h, 000h, 074h, 015h, 08ah, 0c2h, 098h, 03dh, 009h, 000h ; 0x6380
        DB 074h, 00dh, 08ah, 0c2h, 098h, 03dh, 00dh, 000h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h ; 0x6390
        DB 0c0h, 01fh, 05dh, 04dh, 0cbh                ; 0x63a0
FN63a5:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x63a5
        DB 0c0h                                        ; 0x63b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x63b1 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah, 056h, 006h, 08ah, 0c2h, 098h, 03dh, 061h, 000h, 07ch ; 0x63b6
        DB 008h, 08ah, 0c2h, 098h, 03dh, 07ah, 000h, 07eh, 020h, 08ah, 0c2h, 098h, 03dh, 041h, 000h, 07ch ; 0x63c0
        DB 008h, 08ah, 0c2h, 098h, 03dh, 05ah, 000h, 07eh, 010h, 08ah, 0c2h, 098h, 03dh, 030h, 000h, 07ch ; 0x63d0
        DB 00dh, 08ah, 0c2h, 098h, 03dh, 039h, 000h, 07fh, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h ; 0x63e0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x63f0
FN63f4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x63f4
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x6400 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ebh, 004h, 066h, 0ffh, 04eh, 00ah, 066h, 083h, 07eh, 00ah, 000h ; 0x6405
        DB 07eh, 019h, 08bh, 05eh, 00ah, 08eh, 046h, 008h, 003h, 05eh, 006h, 026h, 08ah, 047h, 0ffh, 050h ; 0x6410
        DB 00eh, 0e8h, 04ah, 0ffh, 083h, 0c4h, 002h, 00ah, 0c0h, 075h, 0dch, 08bh, 056h, 00ch, 08bh, 046h ; 0x6420; e8 -> 0x636e intra-cell
        DB 00ah, 01fh, 05dh, 04dh, 0cbh                ; 0x6430
FN6435:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x6435
        DB 0c0h                                        ; 0x6440
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x6441 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ebh, 004h, 066h, 0ffh, 046h, 00eh, 066h, 08bh, 046h, 00eh ; 0x6446
        DB 066h, 03bh, 046h, 00ah, 07dh, 015h, 0c4h, 05eh, 006h, 003h, 05eh, 00eh, 026h, 08ah, 007h, 050h ; 0x6450
        DB 00eh, 0e8h, 00ah, 0ffh, 083h, 0c4h, 002h, 00ah, 0c0h, 075h, 0ddh, 08bh, 056h, 010h, 08bh, 046h ; 0x6460; e8 -> 0x636e intra-cell
        DB 00eh, 01fh, 05dh, 04dh, 0cbh                ; 0x6470
FN6475:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x6475
        DB 0c0h                                        ; 0x6480
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x6481 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ebh, 007h, 0c4h, 05eh, 00eh, 066h, 026h, 0ffh, 007h, 0c4h ; 0x6486
        DB 05eh, 00eh, 066h, 026h, 08bh, 007h, 0c4h, 05eh, 012h, 066h, 026h, 03bh, 007h, 07dh, 020h, 0c4h ; 0x6490
        DB 05eh, 00eh, 006h, 0c4h, 046h, 006h, 08ch, 0c2h, 007h, 026h, 003h, 007h, 08bh, 0d8h, 08eh, 0c2h ; 0x64a0
        DB 026h, 08ah, 007h, 050h, 00eh, 0e8h, 0edh, 0feh, 083h, 0c4h, 002h, 00ah, 0c0h, 074h, 0c9h, 0ebh ; 0x64b0; e8 -> 0x63a5 intra-cell
        DB 007h, 0c4h, 05eh, 012h, 066h, 026h, 0ffh, 00fh, 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 007h, 0c4h ; 0x64c0
        DB 05eh, 012h, 066h, 026h, 03bh, 007h, 07dh, 01ch, 0c4h, 05eh, 012h, 026h, 08bh, 01fh, 08eh, 046h ; 0x64d0
        DB 008h, 003h, 05eh, 006h, 026h, 08ah, 047h, 0ffh, 050h, 00eh, 0e8h, 0b8h, 0feh, 083h, 0c4h, 002h ; 0x64e0; e8 -> 0x63a5 intra-cell
        DB 00ah, 0c0h, 074h, 0cdh, 01fh, 05dh, 04dh, 0cbh ; 0x64f0
FN64f8:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x64f8
        DB 08eh, 0d8h, 0b8h, 034h, 000h                ; 0x6500
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x6505 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 016h, 08dh, 046h, 0fah          ; 0x650a
        DB 050h, 066h, 0ffh, 076h, 00eh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x6510
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x6520 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh ; 0x6525
        DB 0f6h, 066h, 026h, 083h, 07fh, 043h, 000h, 075h, 024h, 0c4h, 05eh, 012h, 066h, 026h, 0c7h, 007h ; 0x6530
        DB 000h, 000h, 000h, 000h, 0c4h, 05eh, 016h, 066h, 026h, 0c7h, 007h, 000h, 000h, 000h, 000h, 08dh ; 0x6540
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 0f6h ; 0x6550
        DB 026h, 0c4h, 05fh, 043h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0f2h, 066h, 083h, 07eh, 0fah ; 0x6560
        DB 000h, 07eh, 068h, 08bh, 05eh, 0fah, 08eh, 046h, 0f4h, 003h, 05eh, 0f2h, 026h, 08ah, 047h, 0ffh ; 0x6570
        DB 098h, 03dh, 0fah, 0ffh, 075h, 055h, 016h, 08dh, 046h, 0cah, 050h, 066h, 0ffh, 076h, 0fah, 066h ; 0x6580
        DB 0ffh, 076h, 0fah, 08bh, 046h, 006h, 005h, 00bh, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 0f8h ; 0x6590
        DB 0ffh, 076h, 0f6h                            ; 0x65a0
        CALL    FAR PTR @Op14_5125$qnv                 ; 0x65a3 9a +st3 -> (14,0x5125) EMITTED
        DB 083h, 0c4h, 014h, 066h, 08bh, 046h, 0cah, 066h ; 0x65a8
        DB 03bh, 046h, 00ah, 07eh, 026h, 066h, 08bh, 046h, 00eh, 066h, 048h, 0c4h, 05eh, 012h, 066h, 026h ; 0x65b0
        DB 089h, 007h, 0c4h, 05eh, 016h, 066h, 08bh, 046h, 00eh, 066h, 026h, 089h, 007h, 08dh, 066h, 0feh ; 0x65c0
        DB 01fh, 05dh, 04dh, 0cbh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 0f2h, 003h, 05eh ; 0x65d0
        DB 0fah, 026h, 08ah, 007h, 098h, 03dh, 0fah, 0ffh, 075h, 01ah, 0c4h, 05eh, 012h, 066h, 08bh, 046h ; 0x65e0
        DB 00eh, 066h, 026h, 089h, 007h, 066h, 08bh, 046h, 00eh, 066h, 040h, 0c4h, 05eh, 016h, 066h, 026h ; 0x65f0
        DB 089h, 007h, 0ebh, 07dh, 066h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 00eh, 0e8h ; 0x6600; e8 -> 0x63f4 intra-cell
        DB 0e2h, 0fdh, 083h, 0c4h, 008h, 0c4h, 05eh, 012h, 026h, 089h, 057h, 002h, 026h, 089h, 007h, 066h ; 0x6610
        DB 0ffh, 076h, 0fah, 0c4h, 05eh, 0f6h, 066h, 026h, 0ffh, 077h, 01dh, 0ffh, 076h, 0f4h, 0ffh, 076h ; 0x6620
        DB 0f2h, 00eh, 0e8h, 000h, 0feh, 083h, 0c4h, 00ch, 0c4h, 05eh, 016h, 026h, 089h, 057h, 002h, 026h ; 0x6630; e8 -> 0x6435 intra-cell
        DB 089h, 007h, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0c4h, 05eh ; 0x6640
        DB 0f6h, 066h, 026h, 0ffh, 077h, 01dh, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 00eh, 0e8h, 015h, 0feh ; 0x6650; e8 -> 0x6475 intra-cell
        DB 083h, 0c4h, 010h, 066h, 08bh, 046h, 00eh, 066h, 02bh, 046h, 0fah, 0c4h, 05eh, 012h, 066h, 026h ; 0x6660
        DB 001h, 007h, 066h, 08bh, 046h, 00eh, 066h, 02bh, 046h, 0fah, 0c4h, 05eh, 016h, 066h, 026h, 001h ; 0x6670
        DB 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x6680
FN6688:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x6688
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x6690
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x6694 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h    ; 0x6699
        DB 057h, 066h, 03bh, 046h, 00ah, 075h, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh, 066h ; 0x66a0
        DB 03bh, 046h, 00eh, 074h, 01dh, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h ; 0x66b0
        DB 026h, 0ffh, 0b7h, 089h, 000h, 026h, 0ffh, 0b7h, 087h, 000h ; 0x66c0
        CALL    FAR PTR @Op15_0c1c$qnv                 ; 0x66ca 9a +st3 -> (15,0x0c1c) EMITTED
        DB 083h                                        ; 0x66cf
        DB 0c4h, 00ch, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x66d0
        DB 00eh, 0e8h, 0dfh, 0bbh, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x66e0; e8 -> 0x22c3 cross-cell
FN66eb:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x66eb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x66f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x66f7 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 00ah, 066h                      ; 0x66fc
        DB 026h, 083h, 03fh, 0ffh, 075h, 028h, 0c4h, 05eh, 00eh, 066h, 026h, 083h, 03fh, 0ffh, 075h, 01eh ; 0x6700
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 057h, 0c4h, 05eh, 00ah, 066h, 026h, 089h, 007h, 0c4h ; 0x6710
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 007h, 0c4h, 05eh ; 0x6720
        DB 00eh, 066h, 026h, 083h, 03fh, 0ffh, 074h, 015h, 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 007h, 0c4h ; 0x6730
        DB 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 03bh, 047h, 01dh, 07eh, 013h, 0c4h, 05eh, 006h ; 0x6740
        DB 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 01dh, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 007h ; 0x6750
        DB 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 007h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h ; 0x6760
        DB 03bh, 047h, 01dh, 07eh, 013h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h ; 0x6770
        DB 01dh, 0c4h, 05eh, 00ah, 066h, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 066h, 026h, 083h, 03fh, 000h ; 0x6780
        DB 07dh, 00bh, 0c4h, 05eh, 00ah, 066h, 026h, 0c7h, 007h, 000h, 000h, 000h, 000h, 01fh, 05dh, 04dh ; 0x6790
        DB 0cbh                                        ; 0x67a0
FN67a1:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x67a1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x67ad 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 004h, 0ffh, 074h, 015h, 0ffh, 076h, 00ch, 0ffh ; 0x67b2
        DB 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 004h ; 0x67c0
        CALL    FAR PTR @Op31_2475$qnv                 ; 0x67c9 9a +st3 -> (31,0x2475) EMITTED
        DB 083h, 0c4h                                  ; 0x67ce
        DB 006h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 07eh, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x67d0
FN67dd:
        DB 08ch, 0d0h, 090h                            ; 0x67dd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 018h, 000h ; 0x67e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x67ea 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h                                        ; 0x67ef
        DB 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 03bh, 046h, 00ah, 00fh ; 0x67f0
        DB 084h, 0e2h, 000h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 004h, 0ffh, 00fh, 084h, 0d6h, 000h, 066h ; 0x6800
        DB 0c7h, 046h, 0eah, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 017h, 0c4h ; 0x6810
        DB 05eh, 006h, 066h, 026h, 02bh, 047h, 00fh, 066h, 089h, 046h, 0f2h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x6820
        DB 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 03bh, 046h, 00ah, 07dh, 02ch, 0c4h, 05eh, 006h ; 0x6830
        DB 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 089h, 046h, 0e6h, 066h, 08bh, 046h ; 0x6840
        DB 00ah, 066h, 089h, 046h, 0eeh, 016h, 08dh, 046h, 0e6h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x6850
        DB 00eh, 0e8h, 03dh, 0ffh, 083h, 0c4h, 008h, 0ebh, 018h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h ; 0x6860; e8 -> 0x67a1 intra-cell
        DB 0e6h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 089h, 046h ; 0x6870
        DB 0eeh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 089h, 046h ; 0x6880
        DB 0f6h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 017h, 0c4h, 05eh, 006h, 066h, 026h, 02bh, 047h ; 0x6890
        DB 00fh, 066h, 089h, 046h, 0fah, 08dh, 046h, 0f6h, 08ch, 0d2h, 0b9h, 008h, 000h ; 0x68a0
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x68ad 9a +st3 -> (1,0x4831) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 004h    ; 0x68b2
        CALL    FAR PTR @Op31_4467$qnv                 ; 0x68b9 9a +st3 -> (31,0x4467) EMITTED
        DB 083h, 0c4h                                  ; 0x68be
        DB 00ah, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 03bh, 046h ; 0x68c0
        DB 00ah, 07eh, 012h, 016h, 08dh, 046h, 0e6h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x68d0; e8 -> 0x67a1 intra-cell
        DB 0bfh, 0feh, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x68e0

SEG13C  ENDS
        END
