; U4561C39.ASM - UNLOCK.EXE ord-13 cell [0x1456,0x1c39) (2019 B of 27621; seg 13 gid 0x1060, actor_manager (records)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 27,621; fixup TABLES DIFFER (541/541 records, identical soffset sets; 20 far-call targets shifted per binary: H -> 0x18e5, 0x447d, 0x18e5, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x18e5, 0x1938, 0x18e5, 0x18e5, 0x1938, 0x24b9, 0x4557, U -> 0x189d, 0x438d, 0x189d, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x189d, 0x18f0, 0x189d, 0x189d, 0x18f0, 0x2475, 0x4467); data differs at 18 B in 9 clusters of the per-binary DGROUP-immediate class (
;         [0x07cc,0x07ce) [0x40fe,0x4100) [0x4129,0x412b) [0x4192,0x4194)
;         [0x457c,0x457e) [0x4d2e,0x4d30) [0x4d88,0x4d8a) [0x4df2,0x4df4)
;         [0x4e43,0x4e45)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 93 fns (1E-class) 19,282 B + 34 runs 8,339 B = 27,621 checksum-true (both binaries, identical span tables); 541 fixups by-tgt 1:131 10:2 11:1 13:76 14:205 15:17 19:7 20:2 22:1 3:1 31:13 35:7 37:11 40:24 7:39 8:4; by-stype st2 16 / st3 495 / st5 30; 453 far-call sites.
; zone md5 fec6edba73f39c6d139a5091999e150b fixups 40 span 2019 B
; DEBT CLASSES: st3 -> (1,*) CRT x125, (10,*) x2, (11,*) x1, (14,*) x203, (15,*) x16, (19,*) x7, (20,*) x2, (22,*) x1, (3,*) x1, (31,*) x13, (35,*) x7, (37,*) x11, (40,*) x24, (7,*) x36, (8,*) x4 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; standing @Op13_* scaffolds (x4, mid-fn) STAY - landed-provider debt (the W-6 @Op36_*/@Op37_* class)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x30 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG13C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PA4A pad (now SEG12C only) and before the SEG14C cells; DEF ordinal 13 by first appearance); WORD SEGDEF at the 0x1456 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op14_0bad$qnv:FAR
        EXTRN   @Op14_0d30$qnv:FAR
        EXTRN   @Op14_0de7$qnv:FAR
        EXTRN   @Op14_10a6$qnv:FAR
        EXTRN   @Op14_138a$qnv:FAR
        EXTRN   @Op14_141c$qnv:FAR
        EXTRN   @Op14_14ba$qnv:FAR
        EXTRN   @Op14_18e0$qnv:FAR
        EXTRN   @Op14_1930$qnv:FAR
        EXTRN   @Op14_1980$qnv:FAR
        EXTRN   @Op14_46d1$qnv:FAR
        EXTRN   @Op14_5b92$qnv:FAR
        EXTRN   @Op15_0ab5$qnv:FAR
        EXTRN   @Op15_0aeb$qnv:FAR
        EXTRN   @Op15_0c1c$qnv:FAR
        EXTRN   @Op15_0c53$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op37_147c$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op40_030b$qnv:FAR
        EXTRN   @Op7_081d$qnv:FAR
        EXTRN   @Op13_0000$qnv:FAR
        EXTRN   @Op13_6929$qnv:FAR

        PUBLIC  @Op13_15fa$qnv
        PUBLIC  @Op13_1608$qnv
        PUBLIC  @Op13_1616$qnv
        PUBLIC  @Op13_1bed$qnv
SEG13C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG13C

FN1456:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1456
        DB 0b8h, 02eh, 000h                            ; 0x1460
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1463 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x1468
        DB      0ffh, 0ffh              ; 0x1469 +st2 -> (13,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op13_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x146b
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x146e 9a +st3 -> (40,0x0000) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x1473; e8 -> 0x163c intra-cell
        DB 0bah, 001h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 003h, 0e9h, 0c7h, 000h, 066h, 08bh, 046h, 00eh ; 0x1480
        DB 066h, 03bh, 046h, 00ah, 075h, 011h, 0b0h, 001h, 08bh, 056h, 0d8h, 036h, 089h, 016h, 014h, 000h ; 0x1490
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 066h ; 0x14a0
        DB 06ah, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0a1h, 028h, 083h, 0c4h, 010h ; 0x14b0; e8 -> 0x3d5e cross-cell
        DB 089h, 056h, 0d6h, 089h, 046h, 0d4h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 0c4h, 05eh, 0d4h, 026h ; 0x14c0
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 0e9h, 09bh, 000h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 0c4h ; 0x14d0
        DB 05eh, 0d4h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 010h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h ; 0x14e0
        DB 0d2h, 0ffh, 076h, 0d0h                      ; 0x14f0
        CALL    FAR PTR @Op15_0ab5$qnv                 ; 0x14f4 9a +st3 -> (15,0x0ab5) EMITTED
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 064h    ; 0x14f9
        DB 066h, 08bh, 046h, 0d4h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah ; 0x1500
        DB 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah    ; 0x1510
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x1517 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h                      ; 0x151c
        DB 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e4h, 00eh, 000h, 06ah, 003h ; 0x1520
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h ; 0x1530
        DB 0c4h, 006h, 0c7h, 046h, 0e4h, 006h, 000h, 0ebh, 000h, 06ah, 005h ; 0x1540
        CALL    FAR PTR @Op37_147c$qnv                 ; 0x154b 9a +st3 -> (37,0x147c) EMITTED
        DB 083h, 0c4h, 002h, 0b0h, 000h, 08bh, 056h, 0d8h, 036h, 089h, 016h, 014h, 000h, 08dh, 066h, 0feh ; 0x1550
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 0c4h, 05eh, 0d4h, 026h, 0c4h, 01fh ; 0x1560
        DB 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 004h, 089h, 056h, 0d2h, 089h, 046h, 0d0h, 066h, 083h, 07eh ; 0x1570
        DB 0d0h, 000h, 00fh, 085h, 053h, 0ffh, 066h, 08bh, 046h, 0d4h, 066h, 089h, 046h, 0f6h, 066h, 083h ; 0x1580
        DB 07eh, 0f6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x1590
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x159d 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h ; 0x15a2
        DB 046h, 0e4h, 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 0f6h, 026h ; 0x15b0
        DB 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e4h, 016h, 000h, 0ebh, 000h, 08ah ; 0x15c0
        DB 046h, 012h, 050h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x15d0
        DB 006h, 090h, 00eh, 0e8h, 09ah, 001h, 083h, 0c4h, 00eh, 0b0h, 001h, 08bh, 056h, 0d8h, 036h, 089h ; 0x15e0; e8 -> 0x1780 intra-cell
        DB 016h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x15f0
@Op13_15fa$qnv LABEL BYTE                        ; = 0x15fa (XL0715 mint)
        DD      FAR PTR @Op13_6929$qnv                  ; 0x15fa +st3 -> (13,0x6929) EMITTED
        DB 08fh, 040h ; 0x15fe
        DB 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1600
@Op13_1608$qnv LABEL BYTE                        ; = 0x1608 (XL0715 mint)
        DD      FAR PTR @Op13_6929$qnv                  ; 0x1608 +st3 -> (13,0x6929) EMITTED
        DB 08fh, 040h, 0f6h, 0ffh ; 0x160c
        DB 000h, 000h, 000h, 000h, 000h, 000h ; 0x1610
@Op13_1616$qnv LABEL BYTE                        ; = 0x1616 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0d8h, 0ffh, 000h, 000h, 005h, 000h ; 0x1616
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h ; 0x1620; st5@0x162a (13,0x15fa) RAW/DEBT
        DB 000h, 000h, 0ffh, 0ffh, 016h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x1630; st5@0x163a (13,0x1608) RAW/DEBT
FN163c:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x163c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h ; 0x1640
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1649 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x164e
        DB      0ffh, 0ffh              ; 0x164f +st2 -> (13,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op13_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x1651
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x1654 9a +st3 -> (40,0x0000) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 040h, 066h    ; 0x1659
        DB 050h, 066h, 0ffh, 076h, 00ah, 066h, 06ah, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x1660
        DB 0e8h, 0ebh, 026h, 083h, 0c4h, 010h, 089h, 056h, 0d6h, 089h, 046h, 0d4h, 0ffh, 076h, 0d6h, 0ffh ; 0x1670; e8 -> 0x3d5e cross-cell
        DB 076h, 0d4h, 0c4h, 05eh, 0d4h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 089h ; 0x1680
        DB 056h, 0d2h, 089h, 046h, 0d0h, 00bh, 0c2h, 00fh, 084h, 08bh, 000h, 0ffh, 076h, 0d6h, 0ffh, 076h ; 0x1690
        DB 0d4h, 0c4h, 05eh, 0d4h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 010h, 083h, 0c4h, 004h, 052h, 050h ; 0x16a0
        DB 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h          ; 0x16b0
        CALL    FAR PTR @Op15_0aeb$qnv                 ; 0x16b6 9a +st3 -> (15,0x0aeb) EMITTED
        DB 083h, 0c4h, 008h, 00ah, 0c0h                ; 0x16bb
        DB 075h, 064h, 066h, 08bh, 046h, 0d4h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h ; 0x16c0
        DB 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x16d0
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x16d9 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h                                  ; 0x16de
        DB 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e4h, 00eh, 000h ; 0x16e0
        DB 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x16f0
        DB 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e4h, 006h, 000h, 0ebh, 000h, 06ah, 005h ; 0x1700
        CALL    FAR PTR @Op37_147c$qnv                 ; 0x170d 9a +st3 -> (37,0x147c) EMITTED
        DB 083h, 0c4h, 002h, 0b0h, 000h, 08bh, 056h, 0d8h, 036h, 089h, 016h, 014h, 000h, 08dh ; 0x1712
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 066h, 08bh, 046h, 0d4h, 066h, 089h, 046h, 0f6h, 066h, 083h ; 0x1720
        DB 07eh, 0f6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x1730
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x173d 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h ; 0x1742
        DB 046h, 0e4h, 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 0f6h, 026h ; 0x1750
        DB 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e4h, 016h, 000h, 0ebh, 000h, 0b0h ; 0x1760
        DB 001h, 08bh, 056h, 0d8h, 036h, 089h, 016h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1770
FN1780:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 05eh, 000h ; 0x1780
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x178d 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 016h, 08dh, 046h, 0fah, 050h, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h ; 0x1792
        DB 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x17a0
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x17a8 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh                            ; 0x17ad
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0fah, 000h, 07fh, 02ah, 0c4h, 05eh, 0f6h ; 0x17b0
        DB 066h, 026h, 083h, 07fh, 00ch, 000h, 074h, 00dh, 0c4h, 05eh, 0f6h, 026h, 08bh, 057h, 00eh, 026h ; 0x17c0
        DB 08bh, 047h, 00ch, 0ebh, 00eh, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x17d0
        CALL    FAR PTR @Op14_0d30$qnv                 ; 0x17db 9a +st3 -> (14,0x0d30) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0c2h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h ; 0x17e0
        DB 0f5h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 089h, 046h ; 0x17f0
        DB 0f0h, 016h, 08dh, 046h, 00eh, 050h, 016h, 08dh, 046h, 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1800
        DB 006h, 090h, 00eh, 0e8h, 0d5h, 04eh, 083h, 0c4h, 00ch, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x1810; e8 -> 0x66eb cross-cell
        CALL    FAR PTR @Op14_0bad$qnv                 ; 0x181f 9a +st3 -> (14,0x0bad) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0ech, 089h, 046h, 0eah, 0ffh, 076h, 0ech ; 0x1824
        DB 0ffh, 076h, 0eah                            ; 0x1830
        CALL    FAR PTR @Op14_138a$qnv                 ; 0x1833 9a +st3 -> (14,0x138a) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h ; 0x1838
        DB 010h, 083h, 0c4h, 004h, 066h, 08bh, 056h, 00ah, 066h, 02bh, 0d0h, 066h, 089h, 056h, 0e6h, 0c4h ; 0x1840
        DB 05eh, 0eah, 066h, 026h, 08bh, 047h, 01dh, 066h, 089h, 046h, 0e2h, 0ffh, 076h, 0ech, 0ffh, 076h ; 0x1850
        DB 0eah                                        ; 0x1860
        CALL    FAR PTR @Op14_141c$qnv                 ; 0x1861 9a +st3 -> (14,0x141c) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0e0h, 089h, 046h, 0deh, 066h ; 0x1866
        DB 08bh, 046h, 00eh, 066h, 02bh, 046h, 00ah, 066h, 050h, 066h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h ; 0x1870
        DB 0ffh, 076h, 0f6h                            ; 0x1880
        CALL    FAR PTR @Op14_46d1$qnv                 ; 0x1883 9a +st3 -> (14,0x46d1) EMITTED
        DB 083h, 0c4h, 00ch, 066h, 083h, 07eh, 0e6h, 000h ; 0x1888
        DB 075h, 028h, 066h, 08bh, 046h, 00eh, 066h, 02bh, 046h, 00ah, 066h, 03bh, 046h, 0e2h, 07ch, 01ah ; 0x1890
        DB 066h, 08bh, 046h, 0deh, 066h, 089h, 046h, 0b8h, 066h, 0c7h, 046h, 0bch, 000h, 000h, 000h, 000h ; 0x18a0
        DB 066h, 08bh, 046h, 0f0h, 066h, 089h, 046h, 0c0h, 0ebh, 062h, 016h, 08dh, 046h, 0b8h, 050h, 066h ; 0x18b0
        DB 0ffh, 076h, 0e6h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah ; 0x18c0
        CALL    FAR PTR @Op14_5b92$qnv                 ; 0x18c9 9a +st3 -> (14,0x5b92) EMITTED
        DB 083h, 0c4h                                  ; 0x18ce
        DB 00ch, 088h, 046h, 0efh, 080h, 07eh, 0efh, 000h, 075h, 012h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x18d0
        DB 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 03bh, 046h, 0f0h, 074h, 030h, 066h, 0c7h, 046h, 0bch ; 0x18e0
        DB 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h ; 0x18f0
        DB 066h, 03bh, 046h, 0f0h, 07dh, 006h, 066h, 08bh, 046h, 0f0h, 0ebh, 00ch, 0c4h, 05eh, 006h, 026h ; 0x1900
        DB 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 089h, 046h, 0c0h, 0c4h, 05eh, 006h, 066h ; 0x1910
        DB 026h, 08bh, 047h, 017h, 0c4h, 05eh, 006h, 066h, 026h, 02bh, 047h, 00fh, 066h, 089h, 046h, 0c4h ; 0x1920
        DB 066h, 083h, 07eh, 0b8h, 000h, 07ch, 013h, 016h, 08dh, 046h, 0b8h, 050h, 0ffh, 076h, 008h, 0ffh ; 0x1930
        DB 076h, 006h, 090h, 00eh, 0e8h, 05ah, 04eh, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x1940; e8 -> 0x67a1 cross-cell
        DB 006h, 066h, 026h, 083h, 07fh, 01dh, 000h, 00fh, 085h, 011h, 001h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x1950
        DB 077h, 008h, 026h, 0ffh, 077h, 006h          ; 0x1960
        CALL    FAR PTR @Op14_0de7$qnv                 ; 0x1966 9a +st3 -> (14,0x0de7) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h                ; 0x196b
        DB 0ceh, 089h, 046h, 0cch, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch ; 0x1970
        CALL    FAR PTR @Op14_0de7$qnv                 ; 0x197a 9a +st3 -> (14,0x0de7) EMITTED
        DB 083h                                        ; 0x197f
        DB 0c4h, 004h, 00bh, 0c2h, 00fh, 085h, 0e2h, 000h, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch ; 0x1980
        CALL    FAR PTR @Op14_10a6$qnv                 ; 0x198e 9a +st3 -> (14,0x10a6) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0ceh, 089h, 046h, 0cch, 066h, 0b8h, 0f0h, 0d8h ; 0x1993
        DB 0ffh, 0ffh, 066h, 089h, 046h, 0a4h, 066h, 089h, 046h, 0a0h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh ; 0x19a0
        DB 066h, 089h, 046h, 0ach, 066h, 089h, 046h, 0a8h, 066h, 0c7h, 046h, 0b0h, 0f0h, 0d8h, 0ffh, 0ffh ; 0x19b0
        DB 066h, 0c7h, 046h, 0b4h, 0f0h, 0d8h, 0ffh, 0ffh, 06ah, 001h, 016h, 08dh, 046h, 0a0h, 050h, 0ffh ; 0x19c0
        DB 076h, 0ceh, 0ffh, 076h, 0cch                ; 0x19d0
        CALL    FAR PTR @Op14_1980$qnv                 ; 0x19d5 9a +st3 -> (14,0x1980) EMITTED
        DB 083h, 0c4h, 00ah, 066h, 081h, 07eh          ; 0x19da
        DB 0a0h, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 012h, 066h, 0ffh, 076h, 0a0h, 0ffh, 076h, 0ceh, 0ffh, 076h ; 0x19e0
        DB 0cch                                        ; 0x19f0
        CALL    FAR PTR @Op14_18e0$qnv                 ; 0x19f1 9a +st3 -> (14,0x18e0) EMITTED
        DB 083h, 0c4h, 008h, 066h, 081h, 07eh, 0a4h, 0f0h, 0d8h, 0ffh ; 0x19f6
        DB 0ffh, 074h, 012h, 066h, 0ffh, 076h, 0a4h, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch ; 0x1a00
        CALL    FAR PTR @Op14_1930$qnv                 ; 0x1a0d 9a +st3 -> (14,0x1930) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch ; 0x1a12
        CALL    FAR PTR @Op14_10a6$qnv                 ; 0x1a1b 9a +st3 -> (14,0x10a6) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0ceh, 089h, 046h, 0cch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h ; 0x1a20
        DB 04bh, 066h, 089h, 046h, 0c8h, 0c4h, 05eh, 0cch, 066h, 08bh, 046h, 0c8h, 066h, 026h, 089h, 047h ; 0x1a30
        DB 02dh, 066h, 06ah, 000h, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x1a40
        DB 04dh, 026h, 0ffh, 077h, 04bh                ; 0x1a50
        CALL    FAR PTR @Op7_081d$qnv                  ; 0x1a55 9a +st3 -> (7,0x081d) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h          ; 0x1a5a
        DB 026h, 0c4h, 05fh, 04bh, 026h, 081h, 067h, 032h, 0ffh, 0feh, 0ebh, 04fh, 066h, 083h, 07eh, 00ah ; 0x1a60
        DB 000h, 075h, 048h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 04bh, 066h, 026h, 083h, 07fh, 040h, 000h ; 0x1a70
        DB 075h, 039h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x1a80
        DB 008h, 026h, 0ffh, 077h, 006h                ; 0x1a90
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x1a95 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0f8h          ; 0x1a9a
        DB 089h, 046h, 0f6h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 04bh, 066h, 089h, 046h, 0dah, 0c4h ; 0x1aa0
        DB 05eh, 0f6h, 066h, 08bh, 046h, 0dah, 066h, 026h, 089h, 047h, 02dh, 0c4h, 05eh, 006h, 066h, 026h ; 0x1ab0
        DB 08bh, 047h, 057h, 066h, 089h, 046h, 0d6h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh, 066h ; 0x1ac0
        DB 089h, 046h, 0d2h, 066h, 08bh, 046h, 0d6h, 066h, 03bh, 046h, 00eh, 07eh, 00eh, 066h, 08bh, 046h ; 0x1ad0
        DB 00eh, 066h, 02bh, 046h, 00ah, 066h, 029h, 046h, 0d6h, 0ebh, 012h, 066h, 08bh, 046h, 0d6h, 066h ; 0x1ae0
        DB 03bh, 046h, 00ah, 07eh, 008h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0d6h, 066h, 08bh, 046h ; 0x1af0
        DB 0d2h, 066h, 03bh, 046h, 00eh, 07eh, 00eh, 066h, 08bh, 046h, 00eh, 066h, 02bh, 046h, 00ah, 066h ; 0x1b00
        DB 029h, 046h, 0d2h, 0ebh, 012h, 066h, 08bh, 046h, 0d2h, 066h, 03bh, 046h, 00ah, 07eh, 008h, 066h ; 0x1b10
        DB 08bh, 046h, 00ah, 066h, 089h, 046h, 0d2h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 057h, 066h ; 0x1b20
        DB 03bh, 046h, 0d6h, 075h, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 05bh, 066h, 03bh, 046h ; 0x1b30
        DB 0d2h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0d1h, 0c4h, 05eh, 006h ; 0x1b40
        DB 066h, 08bh, 046h, 0d6h, 066h, 026h, 089h, 047h, 057h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0d2h ; 0x1b50
        DB 066h, 026h, 089h, 047h, 05bh, 080h, 07eh, 0d1h, 000h, 074h, 050h, 080h, 07eh, 012h, 000h, 075h ; 0x1b60
        DB 04ah, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 05bh, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h ; 0x1b70
        DB 057h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 089h, 000h, 026h, 0ffh, 0b7h, 087h, 000h ; 0x1b80
        CALL    FAR PTR @Op15_0c1c$qnv                 ; 0x1b8e 9a +st3 -> (15,0x0c1c) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 05bh, 0c4h, 05eh ; 0x1b93
        DB 006h, 066h, 026h, 0ffh, 077h, 057h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 089h, 000h, 026h, 0ffh ; 0x1ba0
        DB 0b7h, 087h, 000h                            ; 0x1bb0
        CALL    FAR PTR @Op15_0c53$qnv                 ; 0x1bb3 9a +st3 -> (15,0x0c53) EMITTED
        DB 083h, 0c4h, 00ch, 080h, 07eh, 0f5h, 000h, 074h ; 0x1bb8
        DB 004h, 066h, 0ffh, 04eh, 00ah, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh ; 0x1bc0
        DB 076h, 00ah, 066h, 0ffh, 076h, 00ah, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x1bd0
        DB 0e8h, 0ach, 0f3h, 083h, 0c4h, 01ch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1be0; e8 -> 0x0f8f cross-cell
FN1bed:
@Op13_1bed$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x1bed
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1bf0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1bf9 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh                                  ; 0x1bfe
        DB 046h, 012h, 050h, 016h, 08dh, 046h, 00eh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x1c00
        DB 0e8h, 0d8h, 04ah, 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 068h, 0ffh ; 0x1c10; e8 -> 0x66eb cross-cell
        DB 0f3h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x1c20; e8 -> 0x1dbd cross-cell
        DB 08bh, 001h, 083h, 0c4h, 012h, 01fh, 05dh, 04dh, 0cbh ; 0x1c30

; DEBT rows:
;   0x1469 st2 -> (13,0x0000)
;   0x146c st5 -> (13,0x1430)
;   0x15fa st3 -> (13,0x6929)
;   0x1608 st3 -> (13,0x6929)
;   0x162a st5 -> (13,0x15fa)
;   0x163a st5 -> (13,0x1608)
;   0x164f st2 -> (13,0x0000)
;   0x1652 st5 -> (13,0x1616)

SEG13C  ENDS
        END
