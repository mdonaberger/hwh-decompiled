; U0684D89.ASM - UNLOCK.EXE ord-13 cell [0x0684,0x0d89) (1797 B of 27621; seg 13 gid 0x1060, actor_manager (records)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 27,621; fixup TABLES DIFFER (541/541 records, identical soffset sets; 20 far-call targets shifted per binary: H -> 0x18e5, 0x447d, 0x18e5, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x18e5, 0x1938, 0x18e5, 0x18e5, 0x1938, 0x24b9, 0x4557, U -> 0x189d, 0x438d, 0x189d, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x189d, 0x18f0, 0x189d, 0x189d, 0x18f0, 0x2475, 0x4467); data differs at 18 B in 9 clusters of the per-binary DGROUP-immediate class (
;         [0x07cc,0x07ce) [0x40fe,0x4100) [0x4129,0x412b) [0x4192,0x4194)
;         [0x457c,0x457e) [0x4d2e,0x4d30) [0x4d88,0x4d8a) [0x4df2,0x4df4)
;         [0x4e43,0x4e45)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 93 fns (1E-class) 19,282 B + 34 runs 8,339 B = 27,621 checksum-true (both binaries, identical span tables); 541 fixups by-tgt 1:131 10:2 11:1 13:76 14:205 15:17 19:7 20:2 22:1 3:1 31:13 35:7 37:11 40:24 7:39 8:4; by-stype st2 16 / st3 495 / st5 30; 453 far-call sites.
; zone md5 0267f7467f0c326c8daa21dab127232f fixups 38 span 1797 B
; DEBT CLASSES: st3 -> (1,*) CRT x125, (10,*) x2, (11,*) x1, (14,*) x203, (15,*) x16, (19,*) x7, (20,*) x2, (22,*) x1, (3,*) x1, (31,*) x13, (35,*) x7, (37,*) x11, (40,*) x24, (7,*) x36, (8,*) x4 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; standing @Op13_* scaffolds (x4, mid-fn) STAY - landed-provider debt (the W-6 @Op36_*/@Op37_* class)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x30 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG13C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PA4A pad (now SEG12C only) and before the SEG14C cells; DEF ordinal 13 by first appearance); WORD SEGDEF at the 0x0684 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op14_0bad$qnv:FAR
        EXTRN   @Op14_0c92$qnv:FAR
        EXTRN   @Op14_0d30$qnv:FAR
        EXTRN   @Op14_0de7$qnv:FAR
        EXTRN   @Op14_138a$qnv:FAR
        EXTRN   @Op14_14ba$qnv:FAR
        EXTRN   @Op14_1980$qnv:FAR
        EXTRN   @Op14_1d72$qnv:FAR
        EXTRN   @Op14_2499$qnv:FAR
        EXTRN   @Op14_42cd$qnv:FAR
        EXTRN   @Op14_5496$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op7_0ed2$qnv:FAR

        PUBLIC  @Op13_0684$qnv
        PUBLIC  @Op13_0856$qnv
        PUBLIC  @Op13_0905$qnv
        PUBLIC  @Op13_0929$qnv
        PUBLIC  @Op13_0b02$qnv
        PUBLIC  @Op13_0bc7$qnv
        PUBLIC  @Op13_0caa$qnv
        PUBLIC  @Op13_0cc3$qnv
SEG13C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG13C

FN0684:
@Op13_0684$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01ah ; 0x0684
        DB 000h                                        ; 0x0690
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0691 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh ; 0x0696
        DB 047h, 021h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh ; 0x06a0
        DB 047h, 01dh, 066h, 03bh, 046h, 00ah, 07dh, 012h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h ; 0x06b0
        DB 026h, 08bh, 047h, 01dh, 066h, 089h, 046h, 00ah, 0ebh, 013h, 066h, 083h, 07eh, 00ah, 0ffh, 075h ; 0x06c0
        DB 00ch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 057h, 066h, 089h, 046h, 00ah, 06ah, 000h, 016h ; 0x06d0
        DB 08dh, 046h, 0f6h, 050h, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h ; 0x06e0
        DB 0ffh, 077h, 006h                            ; 0x06f0
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x06f3 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0f4h, 089h, 046h ; 0x06f8
        DB 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 00fh, 084h, 022h, 001h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x0700
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x0710 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h                ; 0x0715
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x071a 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h                                        ; 0x071f
        DB 0c4h, 004h, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x0720
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x072e 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0ech, 089h, 046h, 0eah, 0ffh, 076h, 0f0h, 0ffh ; 0x0733
        DB 076h, 0eeh                                  ; 0x0740
        CALL    FAR PTR @Op14_138a$qnv                 ; 0x0742 9a +st3 -> (14,0x138a) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0e8h, 089h, 046h, 0e6h ; 0x0747; e8 -> 0x4dd8 cross-cell
        DB 066h, 08bh, 046h, 00ah, 066h, 02bh, 046h, 0e6h, 066h, 050h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh ; 0x0750
        CALL    FAR PTR @Op14_42cd$qnv                 ; 0x0760 9a +st3 -> (14,0x42cd) EMITTED
        DB 083h, 0c4h, 008h, 066h, 08bh, 046h, 00ah, 066h, 02bh, 046h, 0e6h ; 0x0765
        DB 066h, 083h, 0f8h, 000h, 07eh, 029h, 066h, 08bh, 046h, 00ah, 066h, 02bh, 046h, 0e6h, 066h, 050h ; 0x0770
        DB 066h, 08bh, 046h, 00ah, 066h, 02bh, 046h, 0e6h, 066h, 048h, 066h, 050h, 016h, 08dh, 046h, 0e4h ; 0x0780
        DB 050h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh    ; 0x0790
        CALL    FAR PTR @Op14_1d72$qnv                 ; 0x0797 9a +st3 -> (14,0x1d72) EMITTED
        DB 083h, 0c4h, 010h, 066h                      ; 0x079c
        DB 08bh, 046h, 00ah, 066h, 02bh, 046h, 0e6h, 074h, 009h, 08ah, 046h, 0e4h, 098h, 03dh, 00dh, 000h ; 0x07a0
        DB 074h, 02ah, 08bh, 046h, 006h, 005h, 00bh, 000h, 0ffh, 076h, 008h, 050h, 066h, 06ah, 000h, 0c4h ; 0x07b0
        DB 05eh, 0eah, 066h, 026h, 0ffh, 077h, 01dh, 066h, 06ah, 001h, 01eh, 068h, 01dh, 00ch, 0ffh, 076h ; 0x07c0
        DB 0ech, 0ffh, 076h, 0eah                      ; 0x07d0
        CALL    FAR PTR @Op14_2499$qnv                 ; 0x07d4 9a +st3 -> (14,0x2499) EMITTED
        DB 083h, 0c4h, 018h, 08bh, 046h, 006h, 005h    ; 0x07d9
        DB 00bh, 000h, 0ffh, 076h, 008h, 050h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h ; 0x07e0
        DB 06ah, 000h, 0c4h, 05eh, 0eeh, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0eeh ; 0x07f0
        DB 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00eh, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh ; 0x0800
        CALL    FAR PTR @Op14_0c92$qnv                 ; 0x0810 9a +st3 -> (14,0x0c92) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h                ; 0x0815
        CALL    FAR PTR @Op14_0de7$qnv                 ; 0x081a 9a +st3 -> (14,0x0de7) EMITTED
        DB 083h                                        ; 0x081f
        DB 0c4h, 004h, 052h, 050h                      ; 0x0820
        CALL    FAR PTR @Op14_2499$qnv                 ; 0x0824 9a +st3 -> (14,0x2499) EMITTED
        DB 083h, 0c4h, 018h, 066h, 06ah, 000h, 0ffh    ; 0x0829
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 067h, 05fh, 083h, 0c4h, 008h, 066h, 0ffh, 076h ; 0x0830; e8 -> 0x67a1 cross-cell
        DB 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 091h, 05fh, 083h, 0c4h, 008h, 08dh ; 0x0840; e8 -> 0x67dd cross-cell
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x0850
FN0856:
@Op13_0856$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0856
        DB 0b8h, 00ch, 000h                            ; 0x0860
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0863 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h ; 0x0868
        DB 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x0870
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x087c 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h ; 0x0881
        DB 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0890
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x089e 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h                ; 0x08a3
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x08a8 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x08ad
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 066h, 026h, 083h, 07fh, 00ch, 000h, 074h ; 0x08b0
        DB 00dh, 0c4h, 05eh, 0f6h, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch, 0ebh, 00eh, 0ffh, 076h ; 0x08c0
        DB 0f8h, 0ffh, 076h, 0f6h                      ; 0x08d0
        CALL    FAR PTR @Op14_0d30$qnv                 ; 0x08d4 9a +st3 -> (14,0x0d30) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0f4h, 089h    ; 0x08d9
        DB 046h, 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 075h, 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x08e0
        DB 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h          ; 0x08f0
        CALL    FAR PTR @Op14_5496$qnv                 ; 0x08f6 9a +st3 -> (14,0x5496) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h                ; 0x08fb
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x0900
FN0905:
@Op13_0905$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0905
        DB 0c0h                                        ; 0x0910
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0911 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 026h, 08bh, 057h ; 0x0916
        DB 01fh, 026h, 08bh, 047h, 01dh, 01fh, 05dh, 04dh, 0cbh ; 0x0920
FN0929:
@Op13_0929$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0929
        DB 01eh, 08eh, 0d8h, 0b8h, 010h, 000h          ; 0x0930
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0936 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 012h, 050h                ; 0x093b
        DB 016h, 08dh, 046h, 00eh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 09bh, 05dh ; 0x0940; e8 -> 0x66eb cross-cell
        DB 083h, 0c4h, 00ch, 066h, 08bh, 046h, 00eh, 066h, 03bh, 046h, 012h, 07eh, 00bh, 033h, 0d2h, 033h ; 0x0950
        DB 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 066h, 083h, 07eh, 00ah, 000h, 074h, 030h, 066h ; 0x0960
        DB 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h ; 0x0970
        DB 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x0980
        CALL    FAR PTR @Op14_1d72$qnv                 ; 0x0988 9a +st3 -> (14,0x1d72) EMITTED
        DB 083h, 0c4h, 010h                            ; 0x098d
        DB 08bh, 046h, 012h, 02bh, 046h, 00eh, 0c4h, 05eh, 00ah, 003h, 0d8h, 026h, 0c6h, 007h, 000h, 066h ; 0x0990
        DB 083h, 07eh, 016h, 000h, 00fh, 084h, 047h, 001h, 066h, 083h, 07eh, 01ah, 000h, 00fh, 084h, 03eh ; 0x09a0
        DB 001h, 066h, 083h, 07eh, 01eh, 000h, 00fh, 08eh, 035h, 001h, 06ah, 000h, 066h, 06ah, 000h, 066h ; 0x09b0
        DB 0ffh, 076h, 00eh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x09c0
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x09ce 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah ; 0x09d3
        DB 000h, 075h, 003h, 0e9h, 009h, 001h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 02dh, 066h, 089h ; 0x09e0
        DB 046h, 0f6h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x09f0
        CALL    FAR PTR @Op7_0ed2$qnv                  ; 0x09f8 9a +st3 -> (7,0x0ed2) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x09fd
        DB 089h, 056h, 0f4h, 089h, 046h, 0f2h, 066h, 08bh, 046h, 012h, 066h, 02bh, 046h, 00eh, 066h, 089h ; 0x0a00
        DB 046h, 0eeh, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 08bh, 046h, 0f6h, 005h, 01ah, 000h, 0ffh, 076h ; 0x0a10
        DB 0f8h, 050h, 0b9h, 022h, 000h                ; 0x0a20
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0a25 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 0f6h, 066h, 026h, 08bh          ; 0x0a2a
        DB 047h, 040h, 066h, 08bh, 056h, 00eh, 066h, 02bh, 056h, 0f2h, 066h, 02bh, 0c2h, 0c4h, 05eh, 01ah ; 0x0a30
        DB 066h, 026h, 089h, 007h, 0c4h, 05eh, 0f6h, 066h, 026h, 083h, 07fh, 040h, 0ffh, 074h, 026h, 0c4h ; 0x0a40
        DB 05eh, 0f6h, 066h, 026h, 08bh, 047h, 040h, 066h, 029h, 046h, 0eeh, 066h, 083h, 07eh, 0eeh, 000h ; 0x0a50
        DB 07dh, 013h, 0c4h, 05eh, 01ah, 066h, 08bh, 046h, 0eeh, 066h, 026h, 001h, 007h, 066h, 0c7h, 046h ; 0x0a60
        DB 0eeh, 000h, 000h, 000h, 000h, 0ebh, 060h, 083h, 046h, 016h, 022h, 0ffh, 076h, 018h, 0ffh, 076h ; 0x0a70
        DB 016h, 08bh, 046h, 0f6h, 005h, 01ah, 000h, 0ffh, 076h, 0f8h, 050h, 0b9h, 022h, 000h ; 0x0a80
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0a8e 9a +st3 -> (1,0x480f) EMITTED
        DB 083h, 046h, 01ah, 004h, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 040h, 0c4h ; 0x0a93
        DB 05eh, 01ah, 066h, 026h, 089h, 007h, 0c4h, 05eh, 0f6h, 066h, 026h, 083h, 07fh, 040h, 0ffh, 074h ; 0x0aa0
        DB 026h, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 040h, 066h, 029h, 046h, 0eeh, 066h, 083h, 07eh ; 0x0ab0
        DB 0eeh, 000h, 07dh, 013h, 0c4h, 05eh, 01ah, 066h, 08bh, 046h, 0eeh, 066h, 026h, 001h, 007h, 066h ; 0x0ac0
        DB 0c7h, 046h, 0eeh, 000h, 000h, 000h, 000h, 066h, 0ffh, 04eh, 01eh, 074h, 012h, 0c4h, 05eh, 0f6h ; 0x0ad0
        DB 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0f6h, 066h, 083h, 0f8h, 000h, 075h, 088h, 08bh ; 0x0ae0
        DB 056h, 014h, 08bh, 046h, 012h, 02bh, 046h, 00eh, 01bh, 056h, 010h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0af0
        DB 04dh, 0cbh                                  ; 0x0b00
FN0b02:
@Op13_0b02$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x0b02
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b0f 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 00ah ; 0x0b14
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x0b20
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x0b2b 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h ; 0x0b30
        DB 02dh, 066h, 089h, 046h, 0f2h, 016h, 08dh, 046h, 00eh, 050h, 016h, 08dh, 046h, 00ah, 050h, 0ffh ; 0x0b40
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 091h, 05bh, 083h, 0c4h, 00ch, 0ffh, 076h, 0f4h ; 0x0b50; e8 -> 0x66eb cross-cell
        DB 0ffh, 076h, 0f2h                            ; 0x0b60
        CALL    FAR PTR @Op7_0ed2$qnv                  ; 0x0b63 9a +st3 -> (7,0x0ed2) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h ; 0x0b68
        DB 010h, 083h, 0c4h, 004h, 066h, 08bh, 056h, 00eh, 066h, 02bh, 0d0h, 066h, 089h, 056h, 0fah, 0ebh ; 0x0b70
        DB 02eh, 046h, 0c4h, 05eh, 0f2h, 066h, 026h, 083h, 07fh, 040h, 0ffh, 075h, 00ah, 066h, 0c7h, 046h ; 0x0b80
        DB 0fah, 000h, 000h, 000h, 000h, 0ebh, 00ch, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 047h, 040h, 066h ; 0x0b90
        DB 029h, 046h, 0fah, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0f2h, 066h ; 0x0ba0
        DB 083h, 07eh, 0f2h, 000h, 074h, 007h, 066h, 083h, 07eh, 0fah, 000h, 07fh, 0c4h, 08bh, 0c6h, 05eh ; 0x0bb0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0bc0
FN0bc7:
@Op13_0bc7$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0bc7
        DB 0d8h, 0b8h, 00ch, 000h                      ; 0x0bd0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0bd4 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 006h    ; 0x0bd9
        DB 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh, 046h, 00eh, 07ch, 007h, 066h, 083h, 07eh, 00eh, 0ffh ; 0x0be0
        DB 075h, 010h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 089h ; 0x0bf0
        DB 046h, 00eh, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 00eh, 0c4h, 05eh, 00ah, 026h, 0ffh ; 0x0c00
        DB 077h, 008h, 026h, 0ffh, 077h, 006h          ; 0x0c10
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x0c16 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h                ; 0x0c1b
        DB 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 02dh, 066h, 089h, 046h, 0f6h ; 0x0c20
        DB 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h          ; 0x0c30
        CALL    FAR PTR @Op7_0ed2$qnv                  ; 0x0c36 9a +st3 -> (7,0x0ed2) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h                ; 0x0c3b
        DB 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 08bh, 056h, 00eh, 066h, 02bh, 0d0h, 066h, 089h ; 0x0c40
        DB 056h, 0f2h, 0ebh, 018h, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 040h, 066h, 029h, 046h, 0f2h ; 0x0c50
        DB 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 066h ; 0x0c60
        DB 026h, 083h, 07fh, 040h, 0ffh, 074h, 00eh, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 040h, 066h ; 0x0c70
        DB 03bh, 046h, 0f2h, 07ch, 0cfh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h, 0f6h, 005h, 01ah ; 0x0c80
        DB 000h, 0ffh, 076h, 0f8h, 050h, 0b9h, 022h, 000h ; 0x0c90
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0c98 9a +st3 -> (1,0x480f) EMITTED
        DB 08bh, 056h, 008h                            ; 0x0c9d
        DB 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0ca0
FN0caa:
@Op13_0caa$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x0caa
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0cb0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0cb6 9a +st3 -> (1,0x41cb) EMITTED
        DB 033h, 0d2h, 033h, 0c0h, 01fh                ; 0x0cbb
        DB 05dh, 04dh, 0cbh                            ; 0x0cc0
FN0cc3:
@Op13_0cc3$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0cc3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0cd0 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00eh, 066h, 083h, 07eh, 00ah, 0ffh, 074h, 012h ; 0x0cd5
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh, 046h, 00ah ; 0x0ce0
        DB 07dh, 010h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 089h ; 0x0cf0
        DB 046h, 00ah, 083h, 0feh, 001h, 074h, 056h, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 00ah ; 0x0d00
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x0d10
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x0d1b 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0fch, 089h, 046h, 0fah, 083h, 0feh, 004h, 074h, 02dh, 0ffh, 076h ; 0x0d20
        DB 0fch, 0ffh, 076h, 0fah                      ; 0x0d30
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x0d34 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h    ; 0x0d39
        DB 046h, 0fah, 083h, 0feh, 003h, 074h, 014h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0d40
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x0d4d 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ebh, 00ch, 0c4h, 05eh, 006h ; 0x0d52
        DB 066h, 026h, 08bh, 047h, 006h, 066h, 089h, 046h, 0fah, 08ah, 046h, 014h, 050h, 0ffh, 076h, 012h ; 0x0d60
        DB 0ffh, 076h, 010h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0d70
        CALL    FAR PTR @Op14_1980$qnv                 ; 0x0d79 9a +st3 -> (14,0x1980) EMITTED
        DB 083h, 0c4h                                  ; 0x0d7e
        DB 00ah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0d80

SEG13C  ENDS
        END
