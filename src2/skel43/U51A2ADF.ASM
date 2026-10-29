; U51A2ADF.ASM - UNLOCK.EXE ord-13 cell [0x251a,0x2adf) (1477 B of 27621; seg 13 gid 0x1060, actor_manager (records)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 27,621; fixup TABLES DIFFER (541/541 records, identical soffset sets; 20 far-call targets shifted per binary: H -> 0x18e5, 0x447d, 0x18e5, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x18e5, 0x1938, 0x18e5, 0x18e5, 0x1938, 0x24b9, 0x4557, U -> 0x189d, 0x438d, 0x189d, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x189d, 0x18f0, 0x189d, 0x189d, 0x18f0, 0x2475, 0x4467); data differs at 18 B in 9 clusters of the per-binary DGROUP-immediate class (
;         [0x07cc,0x07ce) [0x40fe,0x4100) [0x4129,0x412b) [0x4192,0x4194)
;         [0x457c,0x457e) [0x4d2e,0x4d30) [0x4d88,0x4d8a) [0x4df2,0x4df4)
;         [0x4e43,0x4e45)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 93 fns (1E-class) 19,282 B + 34 runs 8,339 B = 27,621 checksum-true (both binaries, identical span tables); 541 fixups by-tgt 1:131 10:2 11:1 13:76 14:205 15:17 19:7 20:2 22:1 3:1 31:13 35:7 37:11 40:24 7:39 8:4; by-stype st2 16 / st3 495 / st5 30; 453 far-call sites.
; zone md5 4f81626d0690276390dea4b385af0213 fixups 39 span 1477 B
; DEBT CLASSES: st3 -> (1,*) CRT x125, (10,*) x2, (11,*) x1, (14,*) x203, (15,*) x16, (19,*) x7, (20,*) x2, (22,*) x1, (3,*) x1, (31,*) x13, (35,*) x7, (37,*) x11, (40,*) x24, (7,*) x36, (8,*) x4 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; standing @Op13_* scaffolds (x4, mid-fn) STAY - landed-provider debt (the W-6 @Op36_*/@Op37_* class)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x30 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG13C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PA4A pad (now SEG12C only) and before the SEG14C cells; DEF ordinal 13 by first appearance); WORD SEGDEF at the 0x251a start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op14_0bad$qnv:FAR
        EXTRN   @Op14_0bf7$qnv:FAR
        EXTRN   @Op14_0c92$qnv:FAR
        EXTRN   @Op14_0d30$qnv:FAR
        EXTRN   @Op14_138a$qnv:FAR
        EXTRN   @Op14_14ba$qnv:FAR
        EXTRN   @Op14_15f6$qnv:FAR
        EXTRN   @Op14_5dec$qnv:FAR
        EXTRN   @Op15_0a59$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op40_030b$qnv:FAR
        EXTRN   @Op13_0000$qnv:FAR
        EXTRN   @Op13_6944$qnv:FAR

        PUBLIC  @Op13_26d5$qnv
        PUBLIC  @Op13_26e3$qnv
        PUBLIC  @Op13_26f9$qnv
        PUBLIC  @Op13_2781$qnv
        PUBLIC  @Op13_2834$qnv
        PUBLIC  @Op13_2a45$qnv
SEG13C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG13C

FN251a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x251a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02ah, 000h    ; 0x2520
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2527 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x252c
        DB      0ffh, 0ffh              ; 0x252d +st2 -> (13,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op13_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh ; 0x252f
        DB 0ffh, 0ffh                                  ; 0x2530; st5@0x2530 (13,0x2504) RAW/DEBT
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x2532 9a +st3 -> (40,0x0000) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 066h ; 0x2537
        DB 06ah, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 011h, 018h, 083h, 0c4h, 010h ; 0x2540; e8 -> 0x3d5e cross-cell
        DB 089h, 056h, 0dah, 089h, 046h, 0d8h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0c4h, 05eh, 0d8h, 026h ; 0x2550
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 0ebh, 037h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0c4h, 05eh ; 0x2560
        DB 0d8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 010h, 083h, 0c4h, 004h, 052h, 050h, 08ah, 046h, 012h ; 0x2570
        DB 050h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h    ; 0x2580
        CALL    FAR PTR @Op15_0a59$qnv                 ; 0x2587 9a +st3 -> (15,0x0a59) EMITTED
        DB 083h, 0c4h, 00ah, 0ffh                      ; 0x258c
        DB 076h, 0dah, 0ffh, 076h, 0d8h, 0c4h, 05eh, 0d8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 008h, 083h ; 0x2590
        DB 0c4h, 004h, 089h, 056h, 0d6h, 089h, 046h, 0d4h, 066h, 083h, 07eh, 0d4h, 000h, 075h, 0b9h, 066h ; 0x25a0
        DB 08bh, 046h, 0d8h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h ; 0x25b0
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah          ; 0x25c0
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x25c6 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh                ; 0x25cb
        DB 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh ; 0x25d0; e8 -> 0x25eb intra-cell
        DB 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h ; 0x25e0
        DB 006h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh ; 0x25f0; e8 -> 0x25fc intra-cell
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x2600
FN2606:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x2606
        DB 033h, 0c0h                                  ; 0x2610
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2612 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 00ah ; 0x2617
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x2620
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x262b 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 01fh, 05dh, 04dh, 0cbh    ; 0x2630
FN2637:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x2637
        DB 0d8h, 0b8h, 004h, 000h                      ; 0x2640
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2644 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h    ; 0x2649
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0afh, 0ffh, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x2650; e8 -> 0x2606 intra-cell
        DB 00bh, 0c2h, 074h, 017h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x2660
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x266a 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h                                        ; 0x266f
        DB 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 08dh ; 0x2670
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x2680
FN2686:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x2686
        DB 0b8h, 004h, 000h                            ; 0x2690
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2693 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x2698
        DB 076h, 006h, 00eh, 0e8h, 091h, 0ffh, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh ; 0x26a0; e8 -> 0x2637 intra-cell
        DB 0c2h, 074h, 017h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x26b0
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x26b9 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h                                  ; 0x26be
        DB 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 08dh, 066h ; 0x26c0
        DB 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x26d0
@Op13_26d5$qnv LABEL BYTE                        ; = 0x26d5 (XL0715 mint)
        DD      FAR PTR @Op13_6944$qnv                  ; 0x26d5 +st3 -> (13,0x6944) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h ; 0x26d9
        DB 000h, 000h, 000h ; 0x26e0
@Op13_26e3$qnv LABEL BYTE                        ; = 0x26e3 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x26e3
        DB 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x26f0; st5@0x26f7 (13,0x26d5) RAW/DEBT
FN26f9:
@Op13_26f9$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x26f9
        DB 01eh, 08eh, 0d8h, 0b8h, 026h, 000h          ; 0x2700
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2706 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x270b
        DB      0ffh, 0ffh              ; 0x270c +st2 -> (13,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op13_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh ; 0x270e
        DB 0ffh                                        ; 0x2710
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x2711 9a +st3 -> (40,0x0000) EMITTED
        DB 06ah, 025h                                  ; 0x2716
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x2718 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h                            ; 0x271d
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 036h, 0c7h, 046h, 0e8h, 00eh, 000h, 066h ; 0x2720; e8 -> 0x273d intra-cell
        DB 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh ; 0x2730
        DB 077h, 006h, 06ah, 002h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x2740
        CALL    FAR PTR @Op14_5dec$qnv                 ; 0x274a 9a +st3 -> (14,0x5dec) EMITTED
        DB 083h                                        ; 0x274f
        DB 0c4h, 012h, 066h, 036h, 083h, 02eh, 010h, 000h, 003h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h ; 0x2750; e8 -> 0x2764 intra-cell
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0dah, 089h, 046h, 0d8h, 08bh, 056h, 0dah, 08bh ; 0x2760
        DB 046h, 0d8h, 08bh, 05eh, 0dch, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x2770
        DB 0cbh                                        ; 0x2780
FN2781:
@Op13_2781$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x2781
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x278e 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 083h, 0feh, 001h, 074h, 055h, 06ah, 000h, 066h, 06ah ; 0x2793
        DB 000h, 066h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x27a0
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x27af 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0fch, 089h, 046h, 0fah, 083h, 0feh, 004h ; 0x27b4
        DB 074h, 02dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x27c0
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x27c8 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x27cd
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 083h, 0feh, 003h, 074h, 014h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x27d0
        DB 0fah                                        ; 0x27e0
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x27e1 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ebh ; 0x27e6
        DB 00ch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 006h, 066h, 089h, 046h, 0fah, 066h, 0c7h, 046h ; 0x27f0
        DB 0f6h, 000h, 000h, 000h, 000h, 0ebh, 018h, 066h, 0ffh, 046h, 0f6h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x2800
        DB 0fah                                        ; 0x2810
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x2811 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x2816
        DB 083h, 07eh, 0fah, 000h, 075h, 0e1h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 05eh, 08dh, 066h, 0feh ; 0x2820
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x2830
FN2834:
@Op13_2834$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 018h ; 0x2834
        DB 000h                                        ; 0x2840
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2841 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 004h, 0ffh, 075h ; 0x2846
        DB 00ch, 033h, 0d2h, 033h, 0c0h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0f6h, 066h ; 0x2850
        DB 06ah, 000h, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 01fh, 0c4h, 05eh, 006h, 066h, 026h ; 0x2860
        DB 02bh, 047h, 00bh, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x2870
        CALL    FAR PTR @Op14_15f6$qnv                 ; 0x2880 9a +st3 -> (14,0x15f6) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh ; 0x2885
        DB 006h, 026h, 08bh, 047h, 023h, 0c4h, 05eh, 006h, 026h, 02bh, 047h, 01fh, 066h, 098h, 066h, 089h ; 0x2890
        DB 046h, 0f6h, 0e9h, 0d6h, 000h, 046h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 00ch, 000h, 074h ; 0x28a0
        DB 00dh, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch, 0ebh, 00eh, 0ffh, 076h ; 0x28b0
        DB 0fch, 0ffh, 076h, 0fah                      ; 0x28c0
        CALL    FAR PTR @Op14_0d30$qnv                 ; 0x28c4 9a +st3 -> (14,0x0d30) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 01eh    ; 0x28c9
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah          ; 0x28d0
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x28d6 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h                ; 0x28db
        DB 0ech, 089h, 046h, 0eah, 0c4h, 05eh, 0eah, 066h, 026h, 08bh, 047h, 025h, 0ebh, 003h, 066h, 033h ; 0x28e0
        DB 0c0h, 0c4h, 05eh, 0fah, 066h, 026h, 003h, 047h, 021h, 066h, 050h, 0c4h, 05eh, 0fah, 066h, 026h ; 0x28f0
        DB 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h ; 0x2900
        DB 010h, 0ebh, 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x2910
        CALL    FAR PTR @Op14_0c92$qnv                 ; 0x2919 9a +st3 -> (14,0x0c92) EMITTED
        DB 083h, 0c4h                                  ; 0x291e
        DB 004h, 00bh, 0c2h, 075h, 01eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x2920
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x292b 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0e8h, 089h, 046h, 0e6h, 0c4h, 05eh, 0e6h, 066h, 026h, 08bh, 047h ; 0x2930; e8 -> 0x6fc1 cross-cell
        DB 029h, 0ebh, 003h, 066h, 033h, 0c0h, 066h, 05ah, 066h, 003h, 0d0h, 066h, 029h, 056h, 0f6h, 0c4h ; 0x2940
        DB 05eh, 0fah, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0fah, 026h, 08bh, 057h ; 0x2950
        DB 012h, 026h, 08bh, 047h, 010h, 0ebh, 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x2960
        CALL    FAR PTR @Op14_0c92$qnv                 ; 0x296d 9a +st3 -> (14,0x0c92) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h ; 0x2972
        DB 00fh, 084h, 0adh, 000h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 00ch, 000h, 074h, 00dh, 0c4h ; 0x2980
        DB 05eh, 0fah, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch, 0ebh, 00eh, 0ffh, 076h, 0fch, 0ffh ; 0x2990
        DB 076h, 0fah                                  ; 0x29a0
        CALL    FAR PTR @Op14_0d30$qnv                 ; 0x29a2 9a +st3 -> (14,0x0d30) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 01eh, 0ffh, 076h ; 0x29a7
        DB 0fch, 0ffh, 076h, 0fah                      ; 0x29b0
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x29b4 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0f4h, 089h    ; 0x29b9
        DB 046h, 0f2h, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 047h, 025h, 0ebh, 003h, 066h, 033h, 0c0h, 0c4h ; 0x29c0
        DB 05eh, 0fah, 066h, 026h, 003h, 047h, 021h, 066h, 050h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh ; 0x29d0
        DB 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh ; 0x29e0
        DB 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah    ; 0x29f0
        CALL    FAR PTR @Op14_0c92$qnv                 ; 0x29f7 9a +st3 -> (14,0x0c92) EMITTED
        DB 083h, 0c4h, 004h, 00bh                      ; 0x29fc
        DB 0c2h, 075h, 01eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x2a00
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x2a09 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h                                  ; 0x2a0e
        DB 004h, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 0c4h, 05eh, 0eeh, 066h, 026h, 08bh, 047h, 029h, 0ebh ; 0x2a10
        DB 003h, 066h, 033h, 0c0h, 066h, 05ah, 066h, 003h, 0d0h, 066h, 03bh, 056h, 0f6h, 00fh, 08eh, 074h ; 0x2a20
        DB 0feh, 00bh, 0f6h, 07eh, 004h, 08bh, 0c6h, 0ebh, 003h, 0b8h, 001h, 000h, 099h, 05eh, 08dh, 066h ; 0x2a30
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x2a40
FN2a45:
@Op13_2a45$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x2a45
        DB 004h, 000h                                  ; 0x2a50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2a52 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 004h, 0ffh, 075h ; 0x2a57
        DB 002h, 0ebh, 014h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 01fh, 000h, 075h, 015h, 0c4h, 05eh, 006h ; 0x2a60
        DB 026h, 083h, 07fh, 023h, 000h, 075h, 00bh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x2a70
        DB 04dh, 0cbh, 066h, 06ah, 000h, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 01fh, 0c4h, 05eh ; 0x2a80
        DB 006h, 066h, 026h, 02bh, 047h, 00bh, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h ; 0x2a90
        DB 0ffh, 077h, 006h                            ; 0x2aa0
        CALL    FAR PTR @Op14_15f6$qnv                 ; 0x2aa3 9a +st3 -> (14,0x15f6) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 056h, 0fch, 089h, 046h ; 0x2aa8
        DB 0fah, 08bh, 046h, 0fah, 00bh, 046h, 0fch, 074h, 010h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x2ab0
        CALL    FAR PTR @Op14_138a$qnv                 ; 0x2abf 9a +st3 -> (14,0x138a) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 00fh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h ; 0x2ac4
        DB 026h, 08bh, 057h, 01fh, 026h, 08bh, 047h, 01dh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2ad0

; DEBT rows:
;   0x252d st2 -> (13,0x0000)
;   0x2530 st5 -> (13,0x2504)
;   0x26d5 st3 -> (13,0x6944)
;   0x26f7 st5 -> (13,0x26d5)
;   0x270c st2 -> (13,0x0000)
;   0x270f st5 -> (13,0x26e3)

SEG13C  ENDS
        END
