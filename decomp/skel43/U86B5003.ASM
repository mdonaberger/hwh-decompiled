; U86B5003.ASM - UNLOCK.EXE ord-13 cell [0x486b,0x5003) (1944 B of 27621; seg 13 gid 0x1060, actor_manager (records)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 27,621; fixup TABLES DIFFER (541/541 records, identical soffset sets; 20 far-call targets shifted per binary: H -> 0x18e5, 0x447d, 0x18e5, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x18e5, 0x1938, 0x18e5, 0x18e5, 0x1938, 0x24b9, 0x4557, U -> 0x189d, 0x438d, 0x189d, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x189d, 0x18f0, 0x189d, 0x189d, 0x18f0, 0x2475, 0x4467); data differs at 18 B in 9 clusters of the per-binary DGROUP-immediate class (
;         [0x07cc,0x07ce) [0x40fe,0x4100) [0x4129,0x412b) [0x4192,0x4194)
;         [0x457c,0x457e) [0x4d2e,0x4d30) [0x4d88,0x4d8a) [0x4df2,0x4df4)
;         [0x4e43,0x4e45)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 93 fns (1E-class) 19,282 B + 34 runs 8,339 B = 27,621 checksum-true (both binaries, identical span tables); 541 fixups by-tgt 1:131 10:2 11:1 13:76 14:205 15:17 19:7 20:2 22:1 3:1 31:13 35:7 37:11 40:24 7:39 8:4; by-stype st2 16 / st3 495 / st5 30; 453 far-call sites.
; zone md5 a64da5bba0c4d82709c5d54aebdc5dfb fixups 39 span 1944 B
; DEBT CLASSES: st3 -> (1,*) CRT x125, (10,*) x2, (11,*) x1, (14,*) x203, (15,*) x16, (19,*) x7, (20,*) x2, (22,*) x1, (3,*) x1, (31,*) x13, (35,*) x7, (37,*) x11, (40,*) x24, (7,*) x36, (8,*) x4 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; standing @Op13_* scaffolds (x4, mid-fn) STAY - landed-provider debt (the W-6 @Op36_*/@Op37_* class)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x30 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG13C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PA4A pad (now SEG12C only) and before the SEG14C cells; DEF ordinal 13 by first appearance); BYTE SEGDEF at the 0x486b start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op14_0bad$qnv:FAR
        EXTRN   @Op14_0c92$qnv:FAR
        EXTRN   @Op14_138a$qnv:FAR
        EXTRN   @Op14_141c$qnv:FAR
        EXTRN   @Op14_14ba$qnv:FAR
        EXTRN   @Op14_15f6$qnv:FAR
        EXTRN   @Op14_1980$qnv:FAR
        EXTRN   @Op14_2499$qnv:FAR
        EXTRN   @Op14_4e4e$qnv:FAR
        EXTRN   @Op15_0c8a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op1_4831$qnv:FAR
        EXTRN   @Op20_1a01$qnv:FAR
        EXTRN   @Op35_189d$qnv:FAR
        EXTRN   @Op35_18f0$qnv:FAR
        EXTRN   @Op3_2a91$qnv:FAR

        PUBLIC  @Op13_486b$qnv
        PUBLIC  @Op13_49b5$qnv
        PUBLIC  @Op13_4c63$qnv
        PUBLIC  @Op13_4e60$qnv
        PUBLIC  @Op13_4eb8$qnv
SEG13C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG13C

FN486b:
@Op13_486b$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x486b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x4870
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4878 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h                            ; 0x487d
        DB 026h, 0f6h, 047h, 027h, 002h, 00fh, 084h, 00dh, 001h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h ; 0x4880
        DB 00ch, 0c4h, 05eh, 00ah, 066h, 026h, 02bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h ; 0x4890
        DB 01bh, 00fh, 084h, 0f1h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h ; 0x48a0
        DB 021h, 066h, 089h, 046h, 0fah, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 0c4h, 05eh, 006h ; 0x48b0
        DB 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x48c0
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x48c8 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh                            ; 0x48cd
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x48d0
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x48dc 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 08bh, 046h, 006h, 005h, 00bh, 000h ; 0x48e1
        DB 0ffh, 076h, 008h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0b9h, 010h, 000h ; 0x48f0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x48fd 9a +st3 -> (1,0x480f) EMITTED
        DB 0ebh, 04ch, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h, 06ah, 000h, 066h, 06ah, 000h ; 0x4902
        DB 066h, 06ah, 000h, 066h, 06ah, 000h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x4910
        CALL    FAR PTR @Op14_2499$qnv                 ; 0x491c 9a +st3 -> (14,0x2499) EMITTED
        DB 083h, 0c4h, 018h, 0c4h, 05eh, 0f2h, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h ; 0x4921
        DB 05eh, 0f2h, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00eh, 0ffh, 076h, 0f4h, 0ffh ; 0x4930
        DB 076h, 0f2h                                  ; 0x4940
        CALL    FAR PTR @Op14_0c92$qnv                 ; 0x4942 9a +st3 -> (14,0x0c92) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0f4h, 089h, 046h, 0f2h ; 0x4947
        DB 066h, 083h, 07eh, 0f2h, 000h, 075h, 0adh, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch, 0c4h ; 0x4950
        DB 05eh, 00ah, 066h, 026h, 02bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 01bh, 066h ; 0x4960
        DB 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 05fh, 01eh, 083h, 0c4h ; 0x4970; e8 -> 0x67dd cross-cell
        DB 008h, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 012h, 01eh, 083h ; 0x4980; e8 -> 0x67a1 cross-cell
        DB 0c4h, 008h, 0ebh, 01ah, 0ebh, 018h, 08bh, 046h, 006h, 005h, 00bh, 000h, 0ffh, 076h, 008h, 050h ; 0x4990
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0b9h, 010h, 000h ; 0x49a0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x49a9 9a +st3 -> (1,0x480f) EMITTED
        DB 08dh, 066h                                  ; 0x49ae
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x49b0
FN49b5:
@Op13_49b5$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x49b5
        DB 038h, 000h                                  ; 0x49c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x49c2 9a +st3 -> (1,0x41cb) EMITTED
        DB 08dh, 046h, 0f6h, 016h, 050h, 0ffh, 076h, 00ch, 0ffh ; 0x49c7
        DB 076h, 00ah, 0b9h, 008h, 000h                ; 0x49d0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x49d5 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h          ; 0x49da
        DB 00fh, 089h, 046h, 0f8h, 066h, 083h, 07eh, 00eh, 000h, 074h, 046h, 0c4h, 05eh, 00eh, 026h, 08bh ; 0x49e0
        DB 007h, 0c4h, 05eh, 00ah, 026h, 03bh, 007h, 07eh, 008h, 0c4h, 05eh, 00eh, 026h, 08bh, 007h, 0ebh ; 0x49f0
        DB 006h, 0c4h, 05eh, 00ah, 026h, 08bh, 007h, 066h, 098h, 066h, 089h, 046h, 0f2h, 0c4h, 05eh, 00eh ; 0x4a00
        DB 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 004h, 07dh, 009h, 0c4h, 05eh, 00eh ; 0x4a10
        DB 026h, 08bh, 047h, 004h, 0ebh, 007h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 004h, 066h, 098h, 0ebh ; 0x4a20
        DB 015h, 0c4h, 05eh, 00ah, 066h, 026h, 00fh, 0bfh, 007h, 066h, 089h, 046h, 0f2h, 0c4h, 05eh, 00ah ; 0x4a30
        DB 066h, 026h, 00fh, 0bfh, 047h, 004h, 066h, 089h, 046h, 0eeh, 016h, 08dh, 046h, 0eah, 050h, 0c4h ; 0x4a40
        DB 05eh, 006h, 066h, 08bh, 046h, 0f2h, 066h, 026h, 02bh, 047h, 00bh, 066h, 050h, 0c4h, 05eh, 006h ; 0x4a50
        DB 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x4a60
        CALL    FAR PTR @Op14_15f6$qnv                 ; 0x4a68 9a +st3 -> (14,0x15f6) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x4a6d
        DB 089h, 056h, 0e8h, 089h, 046h, 0e6h, 066h, 083h, 07eh, 0e6h, 000h, 074h, 009h, 08bh, 046h, 0f2h ; 0x4a70; e8 -> 0x90fe cross-cell
        DB 02bh, 046h, 0eah, 089h, 046h, 0f6h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 01fh, 0c4h, 05eh, 00ah ; 0x4a80
        DB 026h, 03bh, 007h, 074h, 043h, 066h, 083h, 07eh, 0e6h, 000h, 074h, 019h, 0ffh, 076h, 0e8h, 0ffh ; 0x4a90; e8 -> 0xc1a0 cross-cell
        DB 076h, 0e6h                                  ; 0x4aa0
        CALL    FAR PTR @Op14_138a$qnv                 ; 0x4aa2 9a +st3 -> (14,0x138a) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h ; 0x4aa7
        DB 083h, 0c4h, 004h, 0ebh, 00ch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h ; 0x4ab0
        DB 01dh, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 089h, 000h, 026h, 0ffh, 0b7h, 087h, 000h ; 0x4ac0
        CALL    FAR PTR @Op15_0c8a$qnv                 ; 0x4ad0 9a +st3 -> (15,0x0c8a) EMITTED
        DB 083h, 0c4h, 008h, 066h, 00fh, 0bfh, 046h, 0fah, 066h, 03bh, 046h ; 0x4ad5
        DB 0eeh, 00fh, 08eh, 0f0h, 000h, 066h, 06ah, 000h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0eeh, 066h ; 0x4ae0
        DB 026h, 02bh, 047h, 00bh, 066h, 048h, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h ; 0x4af0
        DB 0ffh, 077h, 006h                            ; 0x4b00
        CALL    FAR PTR @Op14_15f6$qnv                 ; 0x4b03 9a +st3 -> (14,0x15f6) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 056h, 0e4h, 089h, 046h ; 0x4b08
        DB 0e2h, 066h, 083h, 07eh, 0e2h, 000h, 00fh, 084h, 0bbh, 000h, 0ffh, 076h, 0e4h, 0ffh, 076h, 0e2h ; 0x4b10
        CALL    FAR PTR @Op14_141c$qnv                 ; 0x4b20 9a +st3 -> (14,0x141c) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 003h, 047h, 00bh, 0c4h ; 0x4b25
        DB 05eh, 0e2h, 066h, 026h, 08bh, 057h, 021h, 003h, 0c2h, 066h, 098h, 066h, 089h, 046h, 0deh, 0c4h ; 0x4b30
        DB 05eh, 0e2h, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0e2h, 026h, 08bh, 057h ; 0x4b40
        DB 012h, 026h, 08bh, 047h, 010h, 0ebh, 00eh, 0ffh, 076h, 0e4h, 0ffh, 076h, 0e2h ; 0x4b50
        CALL    FAR PTR @Op14_0c92$qnv                 ; 0x4b5d 9a +st3 -> (14,0x0c92) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 054h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h ; 0x4b62
        DB 089h, 046h, 0cah, 066h, 089h, 046h, 0c6h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h, 046h ; 0x4b70
        DB 0d2h, 066h, 089h, 046h, 0ceh, 066h, 0c7h, 046h, 0d6h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 0c7h, 046h ; 0x4b80
        DB 0dah, 0f0h, 0d8h, 0ffh, 0ffh, 06ah, 001h, 016h, 08dh, 046h, 0c6h, 050h, 0ffh, 076h, 0e4h, 0ffh ; 0x4b90
        DB 076h, 0e2h                                  ; 0x4ba0
        CALL    FAR PTR @Op14_1980$qnv                 ; 0x4ba2 9a +st3 -> (14,0x1980) EMITTED
        DB 083h, 0c4h, 00ah, 066h, 081h, 07eh, 0cah, 0f0h, 0d8h ; 0x4ba7
        DB 0ffh, 0ffh, 074h, 009h, 066h, 00fh, 0bfh, 046h, 0cah, 066h, 001h, 046h, 0deh, 066h, 08bh, 046h ; 0x4bb0
        DB 0deh, 066h, 03bh, 046h, 0eeh, 07eh, 008h, 08bh, 046h, 0deh, 089h, 046h, 0fah, 0ebh, 006h, 08bh ; 0x4bc0
        DB 046h, 0eeh, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 04bh, 026h, 0f6h, 047h, 032h ; 0x4bd0
        DB 010h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 074h, 02eh, 08dh, 046h ; 0x4be0
        DB 0e0h, 016h, 050h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 04bh, 005h, 020h, 000h, 026h, 0ffh, 077h ; 0x4bf0
        DB 04dh, 050h, 0b9h, 006h, 000h                ; 0x4c00
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x4c05 9a +st3 -> (1,0x480f) EMITTED
        DB 016h, 08dh, 046h, 0e0h, 050h, 016h          ; 0x4c0a
        DB 08dh, 046h, 0f6h, 050h                      ; 0x4c10
        CALL    FAR PTR @Op20_1a01$qnv                 ; 0x4c14 9a +st3 -> (20,0x1a01) EMITTED
        DB 083h, 0c4h, 008h, 066h, 083h, 07eh, 0e6h    ; 0x4c19
        DB 000h, 074h, 021h, 08dh, 046h, 0f6h, 08ch, 0d2h, 0b9h, 008h, 000h ; 0x4c20
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x4c2b 9a +st3 -> (1,0x4831) EMITTED
        DB 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h ; 0x4c30; e8 -> 0xc33a cross-cell
        CALL    FAR PTR @Op14_4e4e$qnv                 ; 0x4c3c 9a +st3 -> (14,0x4e4e) EMITTED
        DB 083h, 0c4h, 010h, 08bh, 046h, 006h, 005h, 01fh, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h ; 0x4c41
        DB 00ch, 0ffh, 076h, 00ah, 0b9h, 008h, 000h    ; 0x4c50
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x4c57 9a +st3 -> (1,0x480f) EMITTED
        DB 08dh, 066h, 0feh, 01fh                      ; 0x4c5c
        DB 05dh, 04dh, 0cbh                            ; 0x4c60
FN4c63:
@Op13_4c63$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 018h, 000h ; 0x4c63
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4c70 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 00eh, 026h, 08bh, 007h, 089h, 046h, 0f6h, 0c4h, 05eh ; 0x4c75
        DB 00eh, 026h, 08bh, 047h, 008h, 089h, 046h, 0fah, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 004h, 089h ; 0x4c80
        DB 046h, 0f8h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 00ch, 089h, 046h, 0fch, 0c4h, 05eh, 006h, 026h ; 0x4c90
        DB 0f6h, 047h, 027h, 002h, 00fh, 084h, 01eh, 001h, 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 047h, 00ch ; 0x4ca0
        DB 0c4h, 05eh, 00eh, 066h, 026h, 02bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 01bh ; 0x4cb0
        DB 00fh, 084h, 002h, 001h                      ; 0x4cc0
        CALL    FAR PTR @Op3_2a91$qnv                  ; 0x4cc4 9a +st3 -> (3,0x2a91) EMITTED
        DB 00bh, 0c0h, 00fh, 085h, 0f7h, 000h, 0c4h    ; 0x4cc9
        DB 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 089h, 046h, 0eeh, 06ah ; 0x4cd0
        DB 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh ; 0x4ce0
        DB 077h, 006h                                  ; 0x4cf0
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x4cf2 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0ech, 089h, 046h, 0eah ; 0x4cf7
        DB 0ffh, 076h, 0ech, 0ffh, 076h, 0eah          ; 0x4d00
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x4d06 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h                ; 0x4d0b
        DB 0e8h, 089h, 046h, 0e6h, 08bh, 046h, 006h, 005h, 00bh, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h ; 0x4d10; e8 -> 0x939c cross-cell
        DB 010h, 0ffh, 076h, 00eh, 0b9h, 010h, 000h    ; 0x4d20
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x4d27 9a +st3 -> (1,0x480f) EMITTED
        DB 0c6h, 006h, 01ch, 00ch                      ; 0x4d2c
        DB 001h, 0ebh, 04ch, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h ; 0x4d30
        DB 06ah, 000h, 066h, 06ah, 000h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h ; 0x4d40; e8 -> 0xc449 cross-cell
        CALL    FAR PTR @Op14_2499$qnv                 ; 0x4d4b 9a +st3 -> (14,0x2499) EMITTED
        DB 083h, 0c4h, 018h, 0c4h, 05eh, 0e6h, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh ; 0x4d50
        DB 0e6h, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00eh, 0ffh, 076h, 0e8h, 0ffh, 076h ; 0x4d60; e8 -> 0xc46f cross-cell
        DB 0e6h                                        ; 0x4d70
        CALL    FAR PTR @Op14_0c92$qnv                 ; 0x4d71 9a +st3 -> (14,0x0c92) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0e8h, 089h, 046h, 0e6h, 066h ; 0x4d76; e8 -> 0x9407 cross-cell
        DB 083h, 07eh, 0e6h, 000h, 075h, 0adh, 0c6h, 006h, 01ch, 00ch, 000h, 0c4h, 05eh, 00eh, 066h, 026h ; 0x4d80
        DB 08bh, 047h, 00ch, 0c4h, 05eh, 00eh, 066h, 026h, 02bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h ; 0x4d90
        DB 089h, 047h, 01bh, 066h, 0ffh, 076h, 0eeh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x4da0; e8 -> 0x67dd cross-cell
        DB 02bh, 01ah, 083h, 0c4h, 008h, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x4db0
        DB 0e8h, 0deh, 019h, 083h, 0c4h, 008h, 066h, 06ah, 000h, 0c4h, 05eh, 00ah, 066h, 026h, 0ffh, 037h ; 0x4dc0; e8 -> 0x67a1 cross-cell
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x4dd0
        CALL    FAR PTR @Op14_15f6$qnv                 ; 0x4ddb 9a +st3 -> (14,0x15f6) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 074h, 065h ; 0x4de0
        DB 0c6h, 006h, 08ah, 00dh, 001h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x4df0
        CALL    FAR PTR @Op14_141c$qnv                 ; 0x4dfb 9a +st3 -> (14,0x141c) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 050h, 08dh, 046h ; 0x4e00
        DB 0f6h, 08ch, 0d2h, 0b9h, 008h, 000h          ; 0x4e10
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x4e16 9a +st3 -> (1,0x4831) EMITTED
        DB 0ffh, 076h, 014h, 0ffh, 076h                ; 0x4e1b
        DB 012h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h    ; 0x4e20
        CALL    FAR PTR @Op14_4e4e$qnv                 ; 0x4e27 9a +st3 -> (14,0x4e4e) EMITTED
        DB 066h, 0c1h, 0e0h, 010h                      ; 0x4e2c
        DB 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 010h, 066h, 05ah, 066h, 003h, 0d0h, 066h, 089h, 056h ; 0x4e30
        DB 0eeh, 0c6h, 006h, 08ah, 00dh, 000h, 08bh, 056h, 0f0h, 08bh, 046h, 0eeh, 08dh, 066h, 0feh, 01fh ; 0x4e40
        DB 05dh, 04dh, 0cbh, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4e50
FN4e60:
@Op13_4e60$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x4e60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4e6d 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 0fah, 050h, 0c4h, 05eh, 00ah, 066h, 026h, 0ffh, 037h, 0c4h, 05eh ; 0x4e72
        DB 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x4e80
        CALL    FAR PTR @Op14_15f6$qnv                 ; 0x4e89 9a +st3 -> (14,0x15f6) EMITTED
        DB 083h, 0c4h                                  ; 0x4e8e
        DB 00ch, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 00bh, 0c4h, 05eh ; 0x4e90
        DB 00ah, 066h, 08bh, 046h, 0fah, 066h, 026h, 029h, 007h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 07eh ; 0x4ea0
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4eb0
FN4eb8:
@Op13_4eb8$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x4eb8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x4ec0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4ec4 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 070h    ; 0x4ec9
        DB 000h, 074h, 059h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 057h, 0c4h, 05eh, 006h, 066h, 026h ; 0x4ed0
        DB 03bh, 047h, 05bh, 075h, 047h                ; 0x4ee0
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x4ee5 9a +st3 -> (35,0x189d) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh          ; 0x4eea
        DB 0ach, 0d0h, 010h, 0c4h, 05eh, 006h, 066h, 026h, 02bh, 047h, 074h, 066h, 050h ; 0x4ef0
        CALL    FAR PTR @Op35_18f0$qnv                 ; 0x4efd 9a +st3 -> (35,0x18f0) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 05ah, 066h, 03bh, 0d0h ; 0x4f02
        DB 07ch, 01ah, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x4f10
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0dah, 000h, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x4f20; e8 -> 0x5003 cross-cell
FN4f30:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 028h, 000h ; 0x4f30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4f3d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 070h, 000h, 00fh, 084h, 0ach, 000h, 0c4h, 05eh ; 0x4f42
        DB 006h, 066h, 026h, 08bh, 047h, 057h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 05bh, 00fh, 085h ; 0x4f50
        DB 098h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 07eh, 000h, 074h, 012h, 0ffh, 076h, 00ch, 0ffh ; 0x4f60
        DB 076h, 00ah, 08bh, 046h, 006h, 005h, 07fh, 000h, 0ffh, 076h, 008h, 050h, 0ebh, 06bh, 016h, 08dh ; 0x4f70
        DB 046h, 0d6h, 050h, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 06fh, 050h, 0c4h, 05eh, 006h, 066h, 026h ; 0x4f80
        DB 0ffh, 077h, 057h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 057h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x4f90
        DB 006h, 090h, 00eh, 0e8h, 096h, 00fh, 083h, 0c4h, 012h, 0c4h, 05eh, 00ah, 08bh, 046h, 0d6h, 026h ; 0x4fa0; e8 -> 0x5f3c cross-cell
        DB 089h, 047h, 002h, 0c4h, 05eh, 00ah, 08bh, 046h, 0d6h, 040h, 026h, 089h, 047h, 006h, 0c4h, 05eh ; 0x4fb0
        DB 00ah, 08bh, 046h, 0deh, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 08bh, 046h, 0e6h, 026h, 089h, 047h ; 0x4fc0
        DB 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 07eh, 001h, 08bh, 046h, 006h, 005h, 07fh, 000h, 0ffh ; 0x4fd0
        DB 076h, 008h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0b9h, 008h, 000h ; 0x4fe0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x4fec 9a +st3 -> (1,0x480f) EMITTED
        DB 0b0h, 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 08dh, 066h, 0feh, 01fh ; 0x4ff1
        DB 05dh, 04dh, 0cbh                            ; 0x5000

SEG13C  ENDS
        END
