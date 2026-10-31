; U70A3EA7.ASM - UNLOCK.EXE ord-13 cell [0x370a,0x3ea7) (1949 B of 27621; seg 13 gid 0x1060, actor_manager (records)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 27,621; fixup TABLES DIFFER (541/541 records, identical soffset sets; 20 far-call targets shifted per binary: H -> 0x18e5, 0x447d, 0x18e5, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x18e5, 0x1938, 0x18e5, 0x18e5, 0x1938, 0x24b9, 0x4557, U -> 0x189d, 0x438d, 0x189d, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x189d, 0x18f0, 0x189d, 0x189d, 0x18f0, 0x2475, 0x4467); data differs at 18 B in 9 clusters of the per-binary DGROUP-immediate class (
;         [0x07cc,0x07ce) [0x40fe,0x4100) [0x4129,0x412b) [0x4192,0x4194)
;         [0x457c,0x457e) [0x4d2e,0x4d30) [0x4d88,0x4d8a) [0x4df2,0x4df4)
;         [0x4e43,0x4e45)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 93 fns (1E-class) 19,282 B + 34 runs 8,339 B = 27,621 checksum-true (both binaries, identical span tables); 541 fixups by-tgt 1:131 10:2 11:1 13:76 14:205 15:17 19:7 20:2 22:1 3:1 31:13 35:7 37:11 40:24 7:39 8:4; by-stype st2 16 / st3 495 / st5 30; 453 far-call sites.
; zone md5 f211e350a316d8552998a80830ece357 fixups 41 span 1949 B
; DEBT CLASSES: st3 -> (1,*) CRT x125, (10,*) x2, (11,*) x1, (14,*) x203, (15,*) x16, (19,*) x7, (20,*) x2, (22,*) x1, (3,*) x1, (31,*) x13, (35,*) x7, (37,*) x11, (40,*) x24, (7,*) x36, (8,*) x4 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; standing @Op13_* scaffolds (x4, mid-fn) STAY - landed-provider debt (the W-6 @Op36_*/@Op37_* class)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x30 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG13C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PA4A pad (now SEG12C only) and before the SEG14C cells; DEF ordinal 13 by first appearance); WORD SEGDEF at the 0x370a start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op14_0bad$qnv:FAR
        EXTRN   @Op14_138a$qnv:FAR
        EXTRN   @Op14_14ba$qnv:FAR
        EXTRN   @Op14_2499$qnv:FAR
        EXTRN   @Op14_5b92$qnv:FAR
        EXTRN   @Op15_0092$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op40_030b$qnv:FAR
        EXTRN   @Op7_064d$qnv:FAR
        EXTRN   @Op7_0ed2$qnv:FAR
        EXTRN   @Op7_1ee7$qnv:FAR
        EXTRN   @Op13_0000$qnv:FAR
        EXTRN   @Op13_690f$qnv:FAR
        EXTRN   @Op13_6962$qnv:FAR

        PUBLIC  @Op13_370a$qnv
        PUBLIC  @Op13_39c9$qnv
        PUBLIC  @Op13_3be2$qnv
        PUBLIC  @Op13_3bf0$qnv
        PUBLIC  @Op13_3bfe$qnv
        PUBLIC  @Op13_3c24$qnv
        PUBLIC  @Op13_3d3a$qnv
        PUBLIC  @Op13_3d48$qnv
        PUBLIC  @Op13_3d5e$qnv
        PUBLIC  @Op13_3de1$qnv
        PUBLIC  @Op13_3e03$qnv
        PUBLIC  @Op13_3e56$qnv
        PUBLIC  @Op13_3e83$qnv
        PUBLIC  @Op13_3e91$qnv
SEG13C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG13C

FN370a:
@Op13_370a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x370a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 052h, 000h    ; 0x3710
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3717 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x371c
        DB      0ffh, 0ffh              ; 0x371d +st2 -> (13,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op13_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh ; 0x371f
        DB 0ffh, 0ffh                                  ; 0x3720; st5@0x3720 (13,0x36f4) RAW/DEBT
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x3722 9a +st3 -> (40,0x0000) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h ; 0x3727
        DB 08bh, 047h, 021h, 066h, 089h, 046h, 0d8h, 066h, 083h, 07eh, 00eh, 0ffh, 075h, 03dh, 0c4h, 05eh ; 0x3730
        DB 006h, 066h, 026h, 08bh, 047h, 05bh, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 057h, 07eh, 01fh ; 0x3740
        DB 06ah, 001h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 05bh, 0c4h, 05eh, 006h, 066h, 026h, 0ffh ; 0x3750
        DB 077h, 057h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 014h, 0e0h, 083h, 0c4h, 00eh, 0c4h ; 0x3760; e8 -> 0x1780 cross-cell
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 057h, 066h, 089h, 046h, 00eh, 066h, 083h, 07eh, 00eh, 000h ; 0x3770
        DB 07dh, 008h, 066h, 0c7h, 046h, 00eh, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x3780
        DB 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh, 046h, 00eh, 07dh, 010h, 0c4h, 05eh, 006h, 026h ; 0x3790
        DB 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 089h, 046h, 00eh, 0c4h, 05eh, 006h, 066h ; 0x37a0
        DB 026h, 08bh, 047h, 057h, 066h, 089h, 046h, 0d2h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh ; 0x37b0
        DB 066h, 089h, 046h, 0ceh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 057h, 066h, 03bh, 046h, 00eh ; 0x37c0
        DB 07dh, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh, 066h, 03bh, 046h, 00eh, 07eh, 025h ; 0x37d0
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 057h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 05bh ; 0x37e0
        DB 074h, 013h, 066h, 06ah, 000h, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x37f0; e8 -> 0x22c3 cross-cell
        DB 0c1h, 0eah, 083h, 0c4h, 00ch, 06ah, 059h    ; 0x3800
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x3807 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h                      ; 0x380c
        DB 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 027h, 0c7h, 046h, 0e8h, 00eh, 000h, 0ffh, 076h ; 0x3810; e8 -> 0x382c intra-cell
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x3820
        CALL    FAR PTR @Op7_064d$qnv                  ; 0x382a 9a +st3 -> (7,0x064d) EMITTED
        DB 083h                                        ; 0x382f
        DB 0c4h, 008h, 066h, 036h, 083h, 02eh, 010h, 000h, 002h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h ; 0x3830; e8 -> 0x3844 intra-cell
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0cch, 089h, 046h, 0cah, 066h, 0ffh, 076h, 00eh ; 0x3840
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0ddh, 0edh, 083h, 0c4h, 008h, 089h, 056h, 0c8h ; 0x3850; e8 -> 0x2637 cross-cell
        DB 089h, 046h, 0c6h, 0c6h, 046h, 0c5h, 0fah, 0c4h, 05eh, 0c6h, 066h, 026h, 08bh, 047h, 021h, 066h ; 0x3860
        DB 089h, 046h, 0c0h, 0ffh, 076h, 0c8h, 0ffh, 076h, 0c6h ; 0x3870
        CALL    FAR PTR @Op14_138a$qnv                 ; 0x3879 9a +st3 -> (14,0x138a) EMITTED
        DB 066h, 0c1h                                  ; 0x387e
        DB 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 08bh, 056h, 00eh, 066h, 02bh ; 0x3880
        DB 0d0h, 066h, 089h, 056h, 0bch, 0c4h, 05eh, 006h, 026h, 0f6h, 047h, 027h, 002h, 074h, 00bh, 08bh ; 0x3890
        DB 056h, 008h, 08bh, 046h, 006h, 005h, 00bh, 000h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 052h, 050h ; 0x38a0
        DB 0ffh, 076h, 0cch, 0ffh, 076h, 0cah, 066h, 0ffh, 076h, 0bch, 066h, 06ah, 001h, 016h, 08dh, 046h ; 0x38b0
        DB 0c5h, 050h, 0ffh, 076h, 0c8h, 0ffh, 076h, 0c6h ; 0x38c0
        CALL    FAR PTR @Op14_2499$qnv                 ; 0x38c8 9a +st3 -> (14,0x2499) EMITTED
        DB 083h, 0c4h, 018h                            ; 0x38cd
        DB 016h, 08dh, 046h, 0ach, 050h, 066h, 0ffh, 076h, 0bch, 0ffh, 076h, 0c8h, 0ffh, 076h, 0c6h ; 0x38d0
        CALL    FAR PTR @Op14_5b92$qnv                 ; 0x38df 9a +st3 -> (14,0x5b92) EMITTED
        DB 083h, 0c4h, 00ch, 088h, 046h, 0d7h, 080h, 07eh, 0d7h, 000h, 075h, 00eh ; 0x38e4
        DB 0c4h, 05eh, 0c6h, 066h, 026h, 08bh, 047h, 021h, 066h, 03bh, 046h, 0c0h, 074h, 030h, 066h, 0c7h ; 0x38f0
        DB 046h, 0b0h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh ; 0x3900
        DB 047h, 021h, 066h, 03bh, 046h, 0d8h, 07dh, 006h, 066h, 08bh, 046h, 0d8h, 0ebh, 00ch, 0c4h, 05eh ; 0x3910
        DB 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 089h, 046h, 0b4h, 0c4h, 05eh ; 0x3920
        DB 006h, 066h, 026h, 08bh, 047h, 017h, 0c4h, 05eh, 006h, 066h, 026h, 02bh, 047h, 00fh, 066h, 089h ; 0x3930
        DB 046h, 0b8h, 066h, 083h, 07eh, 0ach, 000h, 07ch, 013h, 016h, 08dh, 046h, 0ach, 050h, 0ffh, 076h ; 0x3940
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 048h, 02eh, 083h, 0c4h, 008h, 066h, 08bh, 046h, 0d2h ; 0x3950; e8 -> 0x67a1 cross-cell
        DB 066h, 03bh, 046h, 00eh, 07ch, 004h, 066h, 0ffh, 046h, 0d2h, 066h, 08bh, 046h, 0ceh, 066h, 03bh ; 0x3960
        DB 046h, 00eh, 07ch, 004h, 066h, 0ffh, 046h, 0ceh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 057h ; 0x3970
        DB 066h, 03bh, 046h, 0d2h, 075h, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh, 066h, 03bh ; 0x3980
        DB 046h, 0ceh, 074h, 015h, 066h, 0ffh, 076h, 0ceh, 066h, 0ffh, 076h, 0d2h, 0ffh, 076h, 008h, 0ffh ; 0x3990
        DB 076h, 006h, 00eh, 0e8h, 01dh, 0e9h, 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h ; 0x39a0; e8 -> 0x22c3 cross-cell
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 025h, 02eh, 083h, 0c4h, 008h, 08bh, 046h, 0dch, 036h, 0a3h ; 0x39b0; e8 -> 0x67dd cross-cell
        DB 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x39c0
FN39c9:
@Op13_39c9$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x39c9
        DB 01eh, 08eh, 0d8h, 0b8h, 032h, 000h          ; 0x39d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x39d6 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h                ; 0x39db
        DB 089h, 046h, 0fah, 066h, 083h, 07eh, 00eh, 0ffh, 075h, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x39e0
        DB 047h, 057h, 066h, 048h, 066h, 089h, 046h, 00eh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h ; 0x39f0
        DB 026h, 08bh, 047h, 021h, 066h, 089h, 046h, 0f6h, 06ah, 000h, 016h, 08dh, 046h, 0f2h, 050h, 066h ; 0x3a00
        DB 0ffh, 076h, 00eh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x3a10
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x3a1e 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 0c4h, 05eh, 0eeh, 066h ; 0x3a23
        DB 026h, 08bh, 047h, 02dh, 066h, 089h, 046h, 0eah, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah ; 0x3a30
        CALL    FAR PTR @Op7_0ed2$qnv                  ; 0x3a3e 9a +st3 -> (7,0x0ed2) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h ; 0x3a43
        DB 08bh, 056h, 00eh, 066h, 02bh, 0d0h, 066h, 089h, 056h, 0f2h, 0ebh, 018h, 0c4h, 05eh, 0eah, 066h ; 0x3a50
        DB 026h, 08bh, 047h, 040h, 066h, 029h, 046h, 0f2h, 0c4h, 05eh, 0eah, 066h, 026h, 08bh, 047h, 008h ; 0x3a60
        DB 066h, 089h, 046h, 0eah, 0c4h, 05eh, 0eah, 066h, 026h, 08bh, 047h, 040h, 066h, 03bh, 046h, 0f2h ; 0x3a70
        DB 07eh, 0dah, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah ; 0x3a80
        CALL    FAR PTR @Op7_1ee7$qnv                  ; 0x3a88 9a +st3 -> (7,0x1ee7) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x3a8d
        DB 0c4h, 05eh, 0eah, 026h, 0c6h, 047h, 058h, 000h, 0c4h, 05eh, 0eah, 066h, 026h, 083h, 07fh, 016h ; 0x3a90
        DB 000h, 075h, 008h, 0c4h, 05eh, 0eeh, 026h, 0c6h, 047h, 03dh, 000h, 0c4h, 05eh, 006h, 026h, 0f6h ; 0x3aa0
        DB 047h, 027h, 002h, 00fh, 084h, 001h, 001h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh ; 0x3ab0
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x3abd 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0e6h, 089h, 046h, 0e4h, 0c4h, 05eh, 0e4h, 066h, 026h ; 0x3ac2
        DB 08bh, 047h, 021h, 066h, 089h, 046h, 0e0h, 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h ; 0x3ad0
        CALL    FAR PTR @Op14_138a$qnv                 ; 0x3add 9a +st3 -> (14,0x138a) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 08bh ; 0x3ae2
        DB 056h, 00eh, 066h, 02bh, 0d0h, 066h, 089h, 056h, 0dch, 0c4h, 05eh, 0eeh, 066h, 026h, 0c7h, 047h ; 0x3af0
        DB 03eh, 000h, 000h, 000h, 000h, 08bh, 046h, 006h, 005h, 00bh, 000h, 0ffh, 076h, 008h, 050h, 066h ; 0x3b00
        DB 06ah, 000h, 066h, 0ffh, 076h, 0dch, 066h, 06ah, 000h, 066h, 06ah, 000h, 0ffh, 076h, 0e6h, 0ffh ; 0x3b10
        DB 076h, 0e4h                                  ; 0x3b20
        CALL    FAR PTR @Op14_2499$qnv                 ; 0x3b22 9a +st3 -> (14,0x2499) EMITTED
        DB 083h, 0c4h, 018h, 016h, 08dh, 046h, 0cch, 050h, 066h ; 0x3b27
        DB 0ffh, 076h, 0dch, 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h ; 0x3b30
        CALL    FAR PTR @Op14_5b92$qnv                 ; 0x3b39 9a +st3 -> (14,0x5b92) EMITTED
        DB 083h, 0c4h                                  ; 0x3b3e
        DB 00ch, 088h, 046h, 0e9h, 080h, 07eh, 0e9h, 000h, 075h, 00eh, 0c4h, 05eh, 0e4h, 066h, 026h, 08bh ; 0x3b40
        DB 047h, 021h, 066h, 03bh, 046h, 0e0h, 074h, 030h, 066h, 0c7h, 046h, 0d0h, 000h, 000h, 000h, 000h ; 0x3b50
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 03bh, 046h, 0f6h ; 0x3b60
        DB 07dh, 006h, 066h, 08bh, 046h, 0f6h, 0ebh, 00ch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h ; 0x3b70
        DB 026h, 08bh, 047h, 021h, 066h, 089h, 046h, 0d4h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 017h ; 0x3b80
        DB 0c4h, 05eh, 006h, 066h, 026h, 02bh, 047h, 00fh, 066h, 089h, 046h, 0d8h, 066h, 083h, 07eh, 0cch ; 0x3b90
        DB 000h, 07ch, 013h, 016h, 08dh, 046h, 0cch, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x3ba0
        DB 0e8h, 0eeh, 02bh, 083h, 0c4h, 008h, 0ebh, 011h, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x3bb0; e8 -> 0x67a1 cross-cell
        DB 006h, 090h, 00eh, 0e8h, 0dbh, 02bh, 083h, 0c4h, 008h, 066h, 0ffh, 076h, 0f6h, 0ffh, 076h, 008h ; 0x3bc0; e8 -> 0x67a1 cross-cell
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 005h, 02ch, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x3bd0; e8 -> 0x67dd cross-cell
        DB 04dh, 0cbh ; 0x3be0
@Op13_3be2$qnv LABEL BYTE                        ; = 0x3be2 (XL0715 mint)
        DD      FAR PTR @Op13_6962$qnv                  ; 0x3be2 +st3 -> (13,0x6962) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3be6
@Op13_3bf0$qnv LABEL BYTE                        ; = 0x3bf0 (XL0715 mint)
        DD      FAR PTR @Op13_6962$qnv                  ; 0x3bf0 +st3 -> (13,0x6962) EMITTED
        DB 08fh, 040h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3bf4
@Op13_3bfe$qnv LABEL BYTE                        ; = 0x3bfe (XL0715 mint)
        DB 000h, 000h ; 0x3bfe
        DB 000h, 000h, 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x3c00
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h, 005h, 000h ; 0x3c10; st5@0x3c12 (13,0x3be2) RAW/DEBT
        DB 000h, 000h, 0ffh, 0ffh                      ; 0x3c20; st5@0x3c22 (13,0x3bf0) RAW/DEBT
FN3c24:
@Op13_3c24$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh ; 0x3c24
        DB 000h                                        ; 0x3c30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3c31 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x3c36
        DB      0ffh, 0ffh              ; 0x3c37 +st2 -> (13,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op13_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x3c39
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x3c3c 9a +st3 -> (40,0x0000) EMITTED
        DB 06ah, 027h                                  ; 0x3c41
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x3c43 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h ; 0x3c48
        DB 0fah, 00bh, 0c2h, 074h, 037h, 0c7h, 046h, 0e4h, 00eh, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h ; 0x3c50
        DB 00ah, 066h, 0ffh, 076h, 00eh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x3c60
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah          ; 0x3c70
        CALL    FAR PTR @Op15_0092$qnv                 ; 0x3c76 9a +st3 -> (15,0x0092) EMITTED
        DB 083h, 0c4h, 014h, 066h, 036h                ; 0x3c7b
        DB 083h, 02eh, 010h, 000h, 003h, 0c7h, 046h, 0e4h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh ; 0x3c80
        DB 046h, 0fah, 089h, 056h, 0d6h, 089h, 046h, 0d4h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 0c4h, 05eh ; 0x3c90
        DB 0d4h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 089h, 056h, 0d2h, 089h, 046h ; 0x3ca0
        DB 0d0h, 066h, 083h, 07eh, 0d0h, 000h, 074h, 024h, 066h, 083h, 07eh, 012h, 000h, 074h, 01dh, 0ffh ; 0x3cb0
        DB 076h, 0d6h, 0ffh, 076h, 0d4h, 0c4h, 05eh, 0d4h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 010h, 083h ; 0x3cc0
        DB 0c4h, 004h, 0c4h, 05eh, 012h, 026h, 089h, 057h, 002h, 026h, 089h, 007h, 066h, 08bh, 046h, 0d4h ; 0x3cd0
        DB 066h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f8h ; 0x3ce0
        DB 0ffh, 076h, 0f6h                            ; 0x3cf0
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x3cf3 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h ; 0x3cf8
        DB 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e4h, 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0f8h, 0ffh ; 0x3d00
        DB 076h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h ; 0x3d10
        DB 0e4h, 016h, 000h, 0ebh, 000h, 08bh, 056h, 0d2h, 08bh, 046h, 0d0h, 08bh, 05eh, 0d8h, 036h, 089h ; 0x3d20
        DB 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3d30
@Op13_3d3a$qnv LABEL BYTE                        ; = 0x3d3a (XL0715 mint)
        DD      FAR PTR @Op13_6962$qnv                  ; 0x3d3a +st3 -> (13,0x6962) EMITTED
        DB 087h, 020h ; 0x3d3e
        DB 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3d40
@Op13_3d48$qnv LABEL BYTE                        ; = 0x3d48 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h ; 0x3d48
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x3d50; st5@0x3d5c (13,0x3d3a) RAW/DEBT
FN3d5e:
@Op13_3d5e$qnv:
        DB 08ch, 0d0h                                  ; 0x3d5e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h, 000h ; 0x3d60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3d6b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x3d70
        DB      0ffh, 0ffh              ; 0x3d71 +st2 -> (13,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op13_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x3d73
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x3d76 9a +st3 -> (40,0x0000) EMITTED
        DB 06ah, 027h                                  ; 0x3d7b
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x3d7d 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 03dh, 0c7h ; 0x3d82
        DB 046h, 0e8h, 00eh, 000h, 066h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah ; 0x3d90; e8 -> 0x3da2 intra-cell
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x3da0
        DB 0fah                                        ; 0x3db0
        CALL    FAR PTR @Op15_0092$qnv                 ; 0x3db1 9a +st3 -> (15,0x0092) EMITTED
        DB 083h, 0c4h, 014h, 036h, 083h, 02eh, 010h, 000h, 003h, 036h ; 0x3db6
        DB 083h, 01eh, 012h, 000h, 000h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh ; 0x3dc0; e8 -> 0x3dd0 intra-cell
        DB 046h, 0fah, 08bh, 05eh, 0dch, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x3dd0
        DB 0cbh                                        ; 0x3de0
FN3de1:
@Op13_3de1$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x3de1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3ded 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 087h, 087h, 000h, 01fh ; 0x3df2
        DB 05dh, 04dh, 0cbh                            ; 0x3e00
FN3e03:
@Op13_3e03$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x3e03
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3e10 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h ; 0x3e15
        DB 021h, 066h, 089h, 046h, 0fah, 06ah, 001h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh ; 0x3e20
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 06dh, 000h, 083h, 0c4h, 00eh, 066h, 0ffh, 076h ; 0x3e30; e8 -> 0x3ea7 cross-cell
        DB 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 091h, 029h, 083h, 0c4h, 008h, 08dh ; 0x3e40; e8 -> 0x67dd cross-cell
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x3e50
FN3e56:
@Op13_3e56$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x3e56
        DB 033h, 0c0h                                  ; 0x3e60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3e62 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h ; 0x3e67
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 02bh, 000h, 083h, 0c4h, 00eh, 01fh ; 0x3e70; e8 -> 0x3ea7 cross-cell
        DB 05dh, 04dh, 0cbh ; 0x3e80
@Op13_3e83$qnv LABEL BYTE                        ; = 0x3e83 (XL0715 mint)
        DD      FAR PTR @Op13_690f$qnv                  ; 0x3e83 +st3 -> (13,0x690f) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x3e87
        DB 000h ; 0x3e90
@Op13_3e91$qnv LABEL BYTE                        ; = 0x3e91 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h ; 0x3e91
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh    ; 0x3ea0; st5@0x3ea5 (13,0x3e83) RAW/DEBT

; DEBT rows:
;   0x371d st2 -> (13,0x0000)
;   0x3720 st5 -> (13,0x36f4)
;   0x3be2 st3 -> (13,0x6962)
;   0x3bf0 st3 -> (13,0x6962)
;   0x3c12 st5 -> (13,0x3be2)
;   0x3c22 st5 -> (13,0x3bf0)
;   0x3c37 st2 -> (13,0x0000)
;   0x3c3a st5 -> (13,0x3bfe)
;   0x3d3a st3 -> (13,0x6962)
;   0x3d5c st5 -> (13,0x3d3a)
;   0x3d71 st2 -> (13,0x0000)
;   0x3d74 st5 -> (13,0x3d48)
;   0x3e83 st3 -> (13,0x690f)
;   0x3ea5 st5 -> (13,0x3e83)

SEG13C  ENDS
        END
