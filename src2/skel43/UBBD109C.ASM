; UBBD109C.ASM - UNLOCK.EXE ord-34 cell [0x0bbd,0x109c) (1247 B of 11849; seg 34 gid 0x1108, census).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 11,849; fixup TABLES DIFFER (229/229 records, identical soffset sets; 6 far-call targets shifted per binary: H -> 0x2a0f, 0x1688, 0x370a, 0x2a0f, 0x1688, 0x370a, U -> 0x2994, 0x1644, 0x3677, 0x2994, 0x1644, 0x3677); data differs at 144 B in 63 clusters of the per-binary DGROUP-immediate class (
;         [0x0085,0x0087) [0x00ca,0x00db) [0x0981,0x0983) [0x0998,0x099e)
;         [0x0be3,0x0bed) [0x0c0f,0x0c11) [0x0c43,0x0c45) [0x0c51,0x0c5c)
;         [0x0c93,0x0c95) [0x0cae,0x0cb0) [0x0f2d,0x0f33) [0x0f5f,0x0f61)
;         [0x0f9b,0x0f9d) [0x0fea,0x0fec) [0x1012,0x1014) [0x1022,0x1024)
;         [0x109b,0x109d) [0x11fc,0x11fe) [0x1238,0x123a) [0x12a5,0x12a7)
;         [0x1354,0x1356) [0x13bb,0x13bd) [0x143a,0x143c) [0x145e,0x1460)
;         [0x1476,0x1478) [0x1481,0x1483) [0x14f0,0x14f2) [0x151f,0x1521)
;         [0x1592,0x1594) [0x159d,0x159f) [0x160c,0x160e) [0x163b,0x163d)
;         [0x16d0,0x16d2) [0x16db,0x16dd) [0x174a,0x174c) [0x1779,0x177b)
;         [0x1878,0x187a) [0x1883,0x1885) [0x18db,0x18dd) [0x190a,0x190c)
;         [0x19a4,0x19a6) [0x19af,0x19b1) [0x1a07,0x1a09) [0x1a36,0x1a38)
;         [0x1aea,0x1aec) [0x1af5,0x1af7) [0x1b64,0x1b66) [0x1b93,0x1b95)
;         [0x1c5c,0x1c5e) [0x1c67,0x1c69) [0x1cd6,0x1cd8) [0x1d05,0x1d07)
;         [0x1d85,0x1d87) [0x1d95,0x1d97) [0x1dac,0x1db2) [0x1e4c,0x1e4e)
;         [0x1ebd,0x1ebf) [0x1ef9,0x1efb) [0x2182,0x2184) [0x2194,0x21a6)
;         [0x271b,0x271d) [0x28ce,0x28d0) [0x2992,0x2994)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 35 fns (1E-class) 6,643 B + 10 runs 5,206 B = 11,849 checksum-true (both binaries, identical span tables); 229 fixups by-tgt 1:48 11:2 17:11 19:2 20:6 21:7 22:4 25:18 29:2 31:6 34:2 37:3 4:1 IMP:117; by-stype st2 2 / st3 225 / st5 2; 225 far-call sites.; 117 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 4bb674c7953d85c88867883303e39484 fixups 27 span 1247 B
; DEBT CLASSES: st3 -> (1,*) CRT x48, (11,*) x2, (17,*) x11, (19,*) x2, (20,*) x6, (21,*) x7, (22,*) x4, (25,*) x16, (29,*) x2, (31,*) x6, (37,*) x3, (4,*) x1, (IMP,*) x117 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no own publics this round); IMP:x117 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x2 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG34C group in both EXE RSPs target-offset order (this chain slots between the split PB3B pads (S43PB3C = SEG33C, S43PB3D = SEG35C; ticket 001-exe-w8, the S43PB3B split); DEF ordinal 34 by first appearance); BYTE SEGDEF at the 0x0bbd start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).
; DEAD-TILE SPLIT: this cell ENDS at a split-law point (the oversized fn continues in the next cell at 0x109c; the split law: ticket 001-exe-w8, the 250-line kit hard-assert vs the oversized fns).

        .286

        EXTRN   @Op1_1410$qnv:FAR
        EXTRN   @Op1_156c$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_1241$qnv:FAR
        EXTRN   @Op22_060b$qnv:FAR
        EXTRN   @OpIMP_0001$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

SEG34C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG34C

FN0bbd:
        DB 08ch, 0d0h, 090h                            ; 0x0bbd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 0f0h, 000h ; 0x0bc0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0bca 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x0bcf
        DB 057h, 033h, 0f6h, 0c7h, 046h, 0eeh, 000h, 000h, 0c7h, 046h, 0ech, 000h, 000h, 0c6h, 046h, 0e7h ; 0x0bd0
        DB 000h, 066h, 0a1h, 008h, 02ch, 066h, 089h, 046h, 0dah, 083h, 03eh, 0f0h, 02bh, 000h, 075h, 068h ; 0x0be0
        DB 0c7h, 086h, 058h, 0ffh, 008h, 000h, 0c7h, 086h, 05ch, 0ffh, 0ffh, 0ffh, 0c7h, 086h, 05ah, 0ffh ; 0x0bf0; st2@0x0bfa (34,0x0000) RAW/DEBT
        DB 0ffh, 0ffh, 0c7h, 086h, 05eh, 0ffh, 000h, 000h, 0c7h, 086h, 060h, 0ffh, 004h, 000h, 0a1h, 004h ; 0x0c00; st5@0x0c00 (34,0x020c) RAW/DEBT
        DB 02dh, 089h, 086h, 062h, 0ffh, 0c7h, 086h, 064h, 0ffh, 000h, 000h, 06ah, 000h, 066h, 068h, 000h ; 0x0c10
        DB 07fh, 000h, 000h                            ; 0x0c20
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0c23 9a +st3 -> IMPORT#3:173 EMITTED
        DB 089h, 086h, 066h, 0ffh, 0c7h, 086h, 068h, 0ffh ; 0x0c28
        DB 006h, 000h, 066h, 0c7h, 086h, 06ah, 0ffh, 000h, 000h, 000h, 000h, 08ch, 09eh, 070h, 0ffh, 0c7h ; 0x0c30
        DB 086h, 06eh, 0ffh, 0f2h, 02bh, 016h, 08dh, 086h, 058h, 0ffh, 050h ; 0x0c40
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0c4b 9a +st3 -> IMPORT#3:57 EMITTED
        DB 0a3h, 0f0h, 02bh                            ; 0x0c50
        CALL    FAR PTR @Op21_1241$qnv                 ; 0x0c53 9a +st3 -> (21,0x1241) EMITTED
        DB 083h, 03eh, 0f0h, 02bh, 000h, 00fh, 084h, 09ch ; 0x0c58
        DB 012h, 06ah, 032h, 06ah, 000h, 016h, 08dh, 086h, 072h, 0ffh, 050h ; 0x0c60
        CALL    FAR PTR @Op1_1410$qnv                  ; 0x0c6b 9a +st3 -> (1,0x1410) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 086h, 072h, 0ffh, 0f4h, 0ffh, 0c7h, 086h, 074h, 0ffh, 000h, 000h, 0c7h ; 0x0c70
        DB 086h, 07ah, 0ffh, 0bch, 002h, 0c6h, 046h, 080h, 004h, 0c6h, 046h, 082h, 002h, 0c6h, 046h, 083h ; 0x0c80
        DB 022h, 01eh, 068h, 032h, 02ch, 016h, 08dh, 046h, 084h, 050h ; 0x0c90
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x0c9a 9a +st3 -> (1,0x156c) EMITTED
        DB 083h                                        ; 0x0c9f
        DB 0c4h, 008h, 016h, 08dh, 086h, 072h, 0ffh, 050h ; 0x0ca0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0ca8 9a +st3 -> IMPORT#1:57 EMITTED
        DB 0a3h, 006h, 02ch                            ; 0x0cad
        CALL    FAR PTR @Op21_1241$qnv                 ; 0x0cb0 9a +st3 -> (21,0x1241) EMITTED
        DB 050h, 016h, 08dh, 046h, 0dah, 050h          ; 0x0cb5
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0cbb 9a +st3 -> IMPORT#3:28 EMITTED
        CALL    FAR PTR @Op21_1241$qnv                 ; 0x0cc0 9a +st3 -> (21,0x1241) EMITTED
        DB 050h                                        ; 0x0cc5
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0cc6 9a +st3 -> IMPORT#3:157 EMITTED
        DB 00bh, 0c0h, 074h, 005h, 0b8h                ; 0x0ccb
        DB 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0e6h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 00ch ; 0x0cd0
        DB 026h, 08bh, 047h, 00ah, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 089h, 047h, 00eh, 0c4h ; 0x0ce0
        DB 05eh, 006h, 026h, 0c4h, 05fh, 00ch, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x0cf0
        DB 008h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 00ch, 026h, 08bh, 047h, 00eh ; 0x0d00
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 00ch, 026h, 02bh, 047h, 00ah, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0d10
        DB 05fh, 008h, 026h, 089h, 047h, 012h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 00ch, 026h, 08bh, 047h ; 0x0d20
        DB 00ch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 00ch, 026h, 02bh, 047h, 008h, 0c4h, 05eh, 006h, 026h ; 0x0d30
        DB 0c4h, 05fh, 008h, 026h, 089h, 047h, 014h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 014h, 0ffh, 075h ; 0x0d40
        DB 032h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 083h, 07fh, 00eh, 0ffh, 075h, 014h, 0c4h ; 0x0d50
        DB 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 077h, 012h, 00eh, 0e8h, 072h, 0f3h, 083h, 0c4h ; 0x0d60; e8 -> 0x00e0 cross-cell
        DB 002h, 0ebh, 00bh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 08bh, 047h, 00eh, 089h, 046h ; 0x0d70
        DB 0f6h, 0ebh, 00dh, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 014h, 003h, 046h, 0dah, 089h, 046h, 0f6h ; 0x0d80
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 016h, 0ffh, 075h, 032h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x0d90
        DB 008h, 026h, 083h, 07fh, 010h, 0ffh, 075h, 014h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h ; 0x0da0
        DB 0ffh, 077h, 014h, 00eh, 0e8h, 04dh, 0f3h, 083h, 0c4h, 002h, 0ebh, 00bh, 0c4h, 05eh, 006h, 026h ; 0x0db0; e8 -> 0x0104 cross-cell
        DB 0c4h, 05fh, 008h, 026h, 08bh, 047h, 010h, 089h, 046h, 0f4h, 0ebh, 00dh, 0c4h, 05eh, 006h, 026h ; 0x0dc0
        DB 08bh, 047h, 016h, 003h, 046h, 0dch, 089h, 046h, 0f4h, 066h, 0c7h, 046h, 0f8h, 080h, 000h, 000h ; 0x0dd0
        DB 082h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 00ch, 026h, 083h, 07fh, 016h, 000h, 074h, 008h, 066h ; 0x0de0
        DB 081h, 04eh, 0f8h, 000h, 000h, 0c0h, 000h, 06ah, 007h ; 0x0df0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0df9 9a +st3 -> IMPORT#3:179 EMITTED
        DB 005h, 004h                                  ; 0x0dfe
        DB 000h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 01ch, 06ah, 008h ; 0x0e00
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0e0a 9a +st3 -> IMPORT#3:179 EMITTED
        DB 005h                                        ; 0x0e0f
        DB 004h, 000h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 01eh, 0c4h, 05eh, 006h, 08bh, 046h, 0f6h, 026h ; 0x0e10
        DB 02bh, 047h, 01ch, 048h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 014h, 0c4h, 05eh, 006h, 08bh, 046h ; 0x0e20
        DB 0f4h, 026h, 02bh, 047h, 01eh, 048h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 016h, 0c4h, 05eh, 006h ; 0x0e30
        DB 026h, 0c4h, 05fh, 008h, 026h, 08bh, 047h, 012h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 01ch, 003h ; 0x0e40
        DB 0d2h, 003h, 0c2h, 040h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 018h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0e50
        DB 05fh, 008h, 026h, 08bh, 047h, 014h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 01eh, 003h, 0d2h, 003h ; 0x0e60
        DB 0c2h, 040h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 01ah, 066h, 0f7h, 046h, 0f8h, 000h, 000h, 0c0h ; 0x0e70
        DB 000h, 074h, 00eh, 06ah, 004h                ; 0x0e80
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0e85 9a +st3 -> IMPORT#3:179 EMITTED
        DB 0c4h, 05eh, 006h, 026h, 001h, 047h          ; 0x0e8a
        DB 01ah                                        ; 0x0e90
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0e91 9a +st3 -> IMPORT#3:286 EMITTED
        DB 050h, 016h, 08dh, 046h, 0d2h, 050h          ; 0x0e96
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0e9c 9a +st3 -> IMPORT#3:32 EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 014h, 0c4h, 05eh, 006h, 026h, 003h, 047h, 018h, 089h ; 0x0ea1
        DB 046h, 0ceh, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 016h, 0c4h, 05eh, 006h, 026h, 003h, 047h, 01ah ; 0x0eb0
        DB 089h, 046h, 0d0h, 08bh, 046h, 0d0h, 03bh, 046h, 0d8h, 07eh, 00dh, 0c4h, 05eh, 006h, 08bh, 046h ; 0x0ec0
        DB 0d0h, 02bh, 046h, 0d8h, 026h, 029h, 047h, 016h, 08bh, 046h, 0ceh, 03bh, 046h, 0d6h, 07eh, 00dh ; 0x0ed0
        DB 0c4h, 05eh, 006h, 08bh, 046h, 0ceh, 02bh, 046h, 0d6h, 026h, 029h, 047h, 014h, 0c4h, 05eh, 006h ; 0x0ee0
        DB 026h, 08bh, 047h, 014h, 089h, 046h, 0ceh, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 016h, 089h, 046h ; 0x0ef0
        DB 0d0h, 08bh, 046h, 0d0h, 03bh, 046h, 0d4h, 07dh, 00dh, 0c4h, 05eh, 006h, 08bh, 046h, 0d4h, 02bh ; 0x0f00
        DB 046h, 0d0h, 026h, 001h, 047h, 016h, 08bh, 046h, 0ceh, 03bh, 046h, 0d2h, 07dh, 00dh, 0c4h, 05eh ; 0x0f10
        DB 006h, 08bh, 046h, 0d2h, 02bh, 046h, 0ceh, 026h, 001h, 047h, 014h, 01eh, 068h, 038h, 02ch, 01eh ; 0x0f20
        DB 068h, 03fh, 02ch, 066h, 068h, 000h, 000h, 000h, 080h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h ; 0x0f30
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 018h, 0c4h, 05eh ; 0x0f40
        DB 006h, 026h, 0ffh, 077h, 01ah                ; 0x0f50
        CALL    FAR PTR @Op21_1241$qnv                 ; 0x0f55 9a +st3 -> (21,0x1241) EMITTED
        DB 050h, 06ah, 000h, 0ffh, 036h, 004h          ; 0x0f5a
        DB 02dh, 066h, 06ah, 000h                      ; 0x0f60
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0f64 9a +st3 -> IMPORT#3:41 EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h    ; 0x0f69
        DB 026h, 089h, 047h, 002h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 077h, 002h, 06ah ; 0x0f70
        DB 005h                                        ; 0x0f80
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0f81 9a +st3 -> IMPORT#3:42 EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 077h ; 0x0f86
        DB 002h                                        ; 0x0f90
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0f91 9a +st3 -> IMPORT#3:124 EMITTED
        DB 066h, 06ah, 001h, 01eh, 068h, 0f2h, 02bh, 0c4h, 05eh, 006h ; 0x0f96
        DB 026h, 08bh, 047h, 00ch, 005h, 018h, 000h, 026h, 0ffh, 077h, 00eh, 050h, 0c4h, 05eh, 006h, 026h ; 0x0fa0
        DB 0c4h, 05fh, 00ch, 026h, 0ffh, 077h, 016h, 00eh, 0e8h, 0e3h, 0f0h, 083h, 0c4h, 006h, 052h, 050h ; 0x0fb0; e8 -> 0x009e cross-cell
        DB 066h, 0ffh, 076h, 0f8h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x0fc0
        DB 077h, 016h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01ah ; 0x0fd0
        CALL    FAR PTR @Op21_1241$qnv                 ; 0x0fe0 9a +st3 -> (21,0x1241) EMITTED
        DB 050h, 06ah, 000h, 0ffh, 036h, 004h, 02dh, 066h, 06ah, 000h ; 0x0fe5
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0fef 9a +st3 -> IMPORT#3:452 EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 089h, 007h, 089h, 046h ; 0x0ff4
        DB 0eeh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 083h, 03fh, 000h, 074h, 035h, 08bh, 046h ; 0x1000
        DB 0eeh, 0a3h, 0eeh, 02bh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 037h, 06ah, 030h ; 0x1010
        DB 0ffh, 036h, 006h, 02ch, 066h, 06ah, 000h    ; 0x1020
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1027 9a +st3 -> IMPORT#3:111 EMITTED
        DB 0c4h, 05eh, 006h, 026h                      ; 0x102c
        DB 0c4h, 05fh, 008h, 026h, 0ffh, 037h, 06ah, 000h, 066h, 0ffh, 076h, 006h ; 0x1030
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x103c 9a +st3 -> IMPORT#3:136 EMITTED
        DB 0ebh, 00bh, 0b0h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh ; 0x1041
        DB 006h, 066h, 026h, 08bh, 047h, 010h, 066h, 089h, 046h, 0e8h, 0c7h, 046h, 0fch, 000h, 000h, 0e9h ; 0x1050; e8 -> 0x5723 cross-cell
        DB 0f3h, 00ch, 066h, 08bh, 046h, 0e8h, 066h, 089h, 046h, 0f0h, 0c4h, 05eh, 0f0h, 026h, 08bh, 007h ; 0x1060; e8 -> 0x-6632 cross-cell
        DB 005h, 002h, 000h, 001h, 046h, 0e8h, 066h, 06ah, 016h ; 0x1070; e8 -> 0x7ade cross-cell
        CALL    FAR PTR @Op22_060b$qnv                 ; 0x1079 9a +st3 -> (22,0x060b) EMITTED
        DB 083h, 0c4h                                  ; 0x107e
        DB 004h, 0c4h, 05eh, 0f0h, 026h, 089h, 057h, 006h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 0f0h, 066h ; 0x1080
        DB 026h, 083h, 07fh, 004h, 000h, 075h, 00bh, 06ah, 000h, 01eh, 068h, 040h ; 0x1090

; DEBT rows:
;   0x0bfa st2 -> (34,0x0000)
;   0x0c00 st5 -> (34,0x020c)

SEG34C  ENDS
        END
