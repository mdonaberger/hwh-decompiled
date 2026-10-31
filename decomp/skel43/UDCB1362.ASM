; UDCB1362.ASM - UNLOCK.EXE ord-12 cell [0x0dcb,0x1362) (1431 B of 6693; seg 12 gid 0x1058, census).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 6,693; fixup TABLES DIFFER (194/194 records, identical soffset sets; 37 far-call targets shifted per binary: H -> 0x6056, 0x2bb0, 0x2c0c, 0x5f6a, 0x61bd, 0x5f6a, 0x6306, 0x2d55, 0x2bb0, 0x2c0c, 0x47e9, 0x47e9, 0x5f6a, 0x2d55, 0x2bb0, 0x2c0c, 0x2d55, 0x5f6a, 0x2a0f, 0x1784, 0x17cb, 0x2bb0, 0x2bb0, 0x2be1, 0x2be1, 0x3e52, 0x3e52, 0x1491, 0x1784, 0x17cb, 0x1491, 0x14ca, 0x1491, 0x14ca, 0x17cb, 0x2d55, 0x2d55, U -> 0x5f66, 0x2b35, 0x2b91, 0x5e7a, 0x60cd, 0x5e7a, 0x6216, 0x2cda, 0x2b35, 0x2b91, 0x46f9, 0x46f9, 0x5e7a, 0x2cda, 0x2b35, 0x2b91, 0x2cda, 0x5e7a, 0x2994, 0x173c, 0x1783, 0x2b35, 0x2b35, 0x2b66, 0x2b66, 0x3d62, 0x3d62, 0x144d, 0x173c, 0x1783, 0x144d, 0x1486, 0x144d, 0x1486, 0x1783, 0x2cda, 0x2cda); data differs at 200 B in 49 clusters of the per-binary DGROUP-immediate class (
;         [0x0013,0x001c) [0x0024,0x0026) [0x003e,0x0040) [0x004a,0x0051)
;         [0x0092,0x009c) [0x00bd,0x00c6) [0x00cf,0x00d9) [0x00fb,0x0104)
;         [0x0117,0x0121) [0x0151,0x015b) [0x0187,0x0191) [0x01b7,0x01c1)
;         [0x01e3,0x01ed) [0x0218,0x022b) [0x0235,0x023f) [0x026e,0x027e)
;         [0x0296,0x0298) [0x02b0,0x02ba) [0x02e2,0x02ec) [0x0314,0x031e)
;         [0x0349,0x0353) [0x0386,0x0390) [0x03b3,0x03be) [0x0463,0x0465)
;         [0x049b,0x049d) [0x050c,0x0512) [0x0569,0x056f) [0x05ea,0x05ec)
;         [0x06fc,0x06fe) [0x0769,0x076f) [0x08aa,0x08ac) [0x0960,0x0966)
;         [0x0aa1,0x0aa3) [0x0b58,0x0b5a) [0x0b7e,0x0b84) [0x0ce4,0x0cf2)
;         [0x0d03,0x0d09) [0x0e07,0x0e0d) [0x0f0b,0x0f0d) [0x0f20,0x0f22)
;         [0x0f5f,0x0f61) [0x1069,0x106f) [0x10e3,0x10e9) [0x10f5,0x10fb)
;         [0x1304,0x130a) [0x14f7,0x14fd) [0x151c,0x1522) [0x1678,0x167a)
;         [0x1691,0x1693)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 37 fns (1E-class) 4,945 B + 3 runs 1,748 B = 6,693 checksum-true (both binaries, identical span tables); 194 fixups by-tgt 1:50 10:2 12:17 17:2 18:1 19:2 20:10 21:5 29:1 30:14 31:32 33:1 35:5 36:20 38:12 5:8 8:12; by-stype st3 194; 194 far-call sites.
; zone md5 04203161eea4d75721541abc626b9ff2 fixups 41 span 1431 B
; DEBT CLASSES: st3 -> (1,*) CRT x50, (10,*) x2, (17,*) x2, (18,*) x1, (19,*) x2, (20,*) x10, (21,*) x5, (29,*) x1, (30,*) x14, (31,*) x32, (33,*) x1, (35,*) x5, (36,*) x20, (38,*) x12, (5,*) x8, (8,*) x12 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op12_* set); IMP: none; ; 17 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG12C group in both EXE RSPs target-offset order (this chain slots between the SEG11C cells and the SEG13C cells; DEF ordinal 12 by first appearance; the S43PA4A pad retires - SEG12C was its only coverage); BYTE SEGDEF at the 0x0dcb start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).
; DEAD-TILE SPLIT: this cell ENDS at a split-law point (the oversized fn continues in the next cell at 0x1362; the split law: ticket 001-exe-w8, the 250-line kit hard-assert vs the oversized fns).

        .286

        EXTRN   @Op10_1e29$qnv:FAR
        EXTRN   @Op19_0000$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op1_4831$qnv:FAR
        EXTRN   @Op1_4a6b$qnv:FAR
        EXTRN   @Op20_0b82$qnv:FAR
        EXTRN   @Op20_0ee5$qnv:FAR
        EXTRN   @Op20_0f34$qnv:FAR
        EXTRN   @Op20_1019$qnv:FAR
        EXTRN   @Op20_1679$qnv:FAR
        EXTRN   @Op20_1696$qnv:FAR
        EXTRN   @Op21_0025$qnv:FAR
        EXTRN   @Op29_0cc1$qnv:FAR
        EXTRN   @Op30_061e$qnv:FAR
        EXTRN   @Op31_144d$qnv:FAR
        EXTRN   @Op31_2b35$qnv:FAR
        EXTRN   @Op31_2b66$qnv:FAR
        EXTRN   @Op31_3d62$qnv:FAR
        EXTRN   @Op33_003d$qnv:FAR
        EXTRN   @Op35_173c$qnv:FAR
        EXTRN   @Op35_1783$qnv:FAR
        EXTRN   @Op36_0cfe$qnv:FAR
        EXTRN   @Op36_0f5b$qnv:FAR
        EXTRN   @Op38_0000$qnv:FAR
        EXTRN   @Op38_0060$qnv:FAR
        EXTRN   @Op38_0432$qnv:FAR
        EXTRN   @Op5_10b0$qnv:FAR
        EXTRN   @Op8_00d0$qnv:FAR
        EXTRN   @Op8_022a$qnv:FAR

        PUBLIC  @Op12_0dcb$qnv
        PUBLIC  @Op12_0e8a$qnv
        PUBLIC  @Op12_0ed7$qnv
        PUBLIC  @Op12_0f43$qnv
SEG12C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG12C

FN0dcb:
@Op12_0dcb$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x0dcb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h ; 0x0dd0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0dd8 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh                            ; 0x0ddd
        DB 006h, 000h, 074h, 021h                      ; 0x0de0
        CALL    FAR PTR @Op38_0000$qnv                 ; 0x0de4 9a +st3 -> (38,0x0000) EMITTED
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0ffh    ; 0x0de9
        DB 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x0df0
        CALL    FAR PTR @Op38_0432$qnv                 ; 0x0dfb 9a +st3 -> (38,0x0432) EMITTED
        DB 083h, 0c4h, 008h, 0ebh, 025h, 0ffh, 036h, 004h, 05ah, 0ffh, 036h, 002h, 05ah, 0ffh, 076h, 00ah ; 0x0e00
        CALL    FAR PTR @Op30_061e$qnv                 ; 0x0e10 9a +st3 -> (30,0x061e) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh ; 0x0e15
        DB 0fah, 066h, 026h, 08bh, 047h, 002h, 066h, 089h, 046h, 0f6h, 0ffh, 076h, 02ah, 0ffh, 076h, 028h ; 0x0e20
        DB 06ah, 000h, 0ffh, 076h, 026h, 0ffh, 076h, 024h, 0ffh, 076h, 022h, 0ffh, 076h, 020h, 066h, 0ffh ; 0x0e30
        DB 076h, 01ch, 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0ffh, 076h ; 0x0e40
        DB 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x0e50
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x0e61 9a ff ff 00 00 - st3 -> (12,0x0f43) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 026h, 088h, 046h, 0f5h, 066h, 083h, 07eh, 006h, 000h ; 0x0e65
        DB 074h, 00eh, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x0e70
        CALL    FAR PTR @Op38_0060$qnv                 ; 0x0e78 9a +st3 -> (38,0x0060) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x0e7d
        DB 08ah, 046h, 0f5h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0e80
FN0e8a:
@Op12_0e8a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x0e8a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0e90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e96 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 022h, 0ffh, 076h                ; 0x0e9b
        DB 020h, 0ffh, 076h, 01eh, 0ffh, 076h, 01ch, 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 066h, 0ffh, 076h ; 0x0ea0
        DB 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0eb0
        DB 0ffh, 076h, 008h, 066h, 06ah, 000h, 0ffh, 076h, 006h, 066h, 06ah, 000h, 00eh, 0e8h, 0fbh, 0feh ; 0x0ec0; e8 -> 0x0dcb intra-cell
        DB 083h, 0c4h, 026h, 01fh, 05dh, 04dh, 0cbh    ; 0x0ed0
FN0ed7:
@Op12_0ed7$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0ed7
        DB 0d8h, 0b8h, 004h, 000h                      ; 0x0ee0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ee4 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0ebh, 042h, 016h, 08dh, 046h    ; 0x0ee9
        DB 0fah, 050h                                  ; 0x0ef0
        CALL    FAR PTR @Op35_173c$qnv                 ; 0x0ef2 9a +st3 -> (35,0x173c) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 046h, 0fch, 02bh, 046h, 008h ; 0x0ef7
        DB 08bh, 0f0h, 08bh, 0c6h, 099h, 033h, 0c2h, 02bh, 0c2h, 03bh, 006h, 00ah, 00ch, 07dh, 015h, 08bh ; 0x0f00
        DB 046h, 0fah, 02bh, 046h, 006h, 08bh, 0f8h, 08bh, 0c7h, 099h, 033h, 0c2h, 02bh, 0c2h, 03bh, 006h ; 0x0f10
        DB 00ah, 00ch, 07ch, 00bh, 0b0h, 001h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0f20
        CALL    FAR PTR @Op35_1783$qnv                 ; 0x0f2f 9a +st3 -> (35,0x1783) EMITTED
        DB 00ah, 0c0h, 075h, 0b5h, 0b0h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x0f34
        DB 05dh, 04dh, 0cbh                            ; 0x0f40
FN0f43:
@Op12_0f43$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 001h ; 0x0f43
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f50 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 022h, 08bh, 07eh, 024h, 066h, 0a1h, 018h ; 0x0f55
        DB 00ch, 066h, 089h, 046h, 0a6h, 00bh, 0f6h, 075h, 009h, 00bh, 0ffh, 075h, 005h, 0b8h, 001h, 000h ; 0x0f60
        DB 0ebh, 002h, 033h, 0c0h, 088h, 046h, 08bh, 0c6h, 046h, 08ah, 000h, 0c6h, 046h, 089h, 000h, 0c6h ; 0x0f70
        DB 046h, 088h, 000h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 002h, 0c4h, 05eh, 01eh, 026h, 08bh, 057h ; 0x0f80
        DB 016h, 003h, 0d6h, 02bh, 0c2h, 089h, 046h, 086h, 08bh, 046h, 086h, 099h, 033h, 0c2h, 02bh, 0c2h ; 0x0f90
        DB 089h, 046h, 0b0h, 0c4h, 05eh, 01eh, 026h, 08bh, 047h, 014h, 003h, 0c7h, 0c4h, 05eh, 00eh, 026h ; 0x0fa0
        DB 08bh, 017h, 02bh, 0d0h, 089h, 056h, 084h, 08bh, 046h, 084h, 099h, 033h, 0c2h, 02bh, 0c2h, 089h ; 0x0fb0
        DB 046h, 0aeh, 089h, 076h, 0ach, 089h, 07eh, 0aah, 016h, 08dh, 046h, 090h, 050h ; 0x0fc0
        CALL    FAR PTR @Op20_1019$qnv                 ; 0x0fcd 9a +st3 -> (20,0x1019) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 086h, 00ah, 0ffh, 050h ; 0x0fd2
        CALL    FAR PTR @Op20_1679$qnv                 ; 0x0fdb 9a +st3 -> (20,0x1679) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 086h, 0fch, 0feh, 050h ; 0x0fe0
        CALL    FAR PTR @Op20_1679$qnv                 ; 0x0fe9 9a +st3 -> (20,0x1679) EMITTED
        DB 083h, 0c4h                                  ; 0x0fee
        DB 004h, 066h, 0c7h, 046h, 08ch, 000h, 000h, 000h, 000h, 016h, 08dh, 046h, 09eh, 050h ; 0x0ff0
        CALL    FAR PTR @Op31_2b35$qnv                 ; 0x0ffe 9a +st3 -> (31,0x2b35) EMITTED
        DB 083h, 0c4h, 004h, 066h, 083h, 07eh, 012h, 000h, 074h, 00dh, 016h, 08dh, 046h ; 0x1003
        DB 096h, 050h                                  ; 0x1010
        CALL    FAR PTR @Op31_2b35$qnv                 ; 0x1012 9a +st3 -> (31,0x2b35) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 086h, 018h, 0ffh, 050h ; 0x1017
        CALL    FAR PTR @Op1_4a6b$qnv                  ; 0x1020 9a +st3 -> (1,0x4a6b) EMITTED
        DB 050h, 016h, 08dh, 086h, 018h, 0ffh, 050h    ; 0x1025
        CALL    FAR PTR @Op8_00d0$qnv                  ; 0x102c 9a +st3 -> (8,0x00d0) EMITTED
        DB 083h, 0c4h, 006h, 00ah, 0c0h, 00fh, 085h, 08fh, 006h, 0ffh, 076h, 020h, 0ffh, 076h, 01eh ; 0x1031
        DB 016h, 08dh, 046h, 09eh, 050h                ; 0x1040
        CALL    FAR PTR @Op31_2b66$qnv                 ; 0x1045 9a +st3 -> (31,0x2b66) EMITTED
        DB 083h, 0c4h, 008h, 066h, 083h, 07eh          ; 0x104a
        DB 012h, 000h, 074h, 013h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 016h, 08dh, 046h, 096h, 050h ; 0x1050
        CALL    FAR PTR @Op31_2b66$qnv                 ; 0x105f 9a +st3 -> (31,0x2b66) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h, 016h ; 0x1064
        DB 08dh, 046h, 090h, 050h                      ; 0x1070
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x1074 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh    ; 0x1079
        DB 076h, 006h, 016h, 08dh, 086h, 00ah, 0ffh, 050h ; 0x1080
        CALL    FAR PTR @Op20_1696$qnv                 ; 0x1088 9a +st3 -> (20,0x1696) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x108d
        DB 016h, 08dh, 086h, 0fch, 0feh, 050h          ; 0x1090
        CALL    FAR PTR @Op21_0025$qnv                 ; 0x1096 9a +st3 -> (21,0x0025) EMITTED
        DB 083h, 0c4h, 004h, 0c7h, 046h                ; 0x109b
        DB 0c8h, 000h, 000h, 0c7h, 046h, 0c6h, 000h, 000h, 0c4h, 05eh, 01eh, 026h, 08bh, 047h, 010h, 003h ; 0x10a0
        DB 0c0h, 089h, 046h, 0cch, 0c4h, 05eh, 01eh, 026h, 08bh, 047h, 00ch, 003h, 0c0h, 089h, 046h, 0cah ; 0x10b0
        DB 066h, 083h, 07eh, 012h, 000h, 074h, 01ah, 0c4h, 05eh, 012h, 026h, 08bh, 047h, 010h, 003h, 046h ; 0x10c0
        DB 0cch, 089h, 046h, 0cch, 0c4h, 05eh, 012h, 026h, 08bh, 047h, 00ch, 003h, 046h, 0cah, 089h, 046h ; 0x10d0
        DB 0cah, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h ; 0x10e0
        CALL    FAR PTR @Op20_0f34$qnv                 ; 0x10e9 9a +st3 -> (20,0x0f34) EMITTED
        DB 083h, 0c4h                                  ; 0x10ee
        DB 004h, 052h, 050h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h ; 0x10f0
        CALL    FAR PTR @Op20_0ee5$qnv                 ; 0x10fb 9a +st3 -> (20,0x0ee5) EMITTED
        DB 083h, 0c4h, 004h, 050h, 08dh, 046h, 0c6h, 08ch, 0d2h, 0b9h, 008h, 000h ; 0x1100
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x110c 9a +st3 -> (1,0x4831) EMITTED
        CALL    FAR PTR @Op20_0b82$qnv                 ; 0x1111 9a +st3 -> (20,0x0b82) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 08eh, 089h, 046h, 08ch, 0ffh ; 0x1116
        DB 076h, 08eh, 0ffh, 076h, 08ch                ; 0x1120
        CALL    FAR PTR @Op8_022a$qnv                  ; 0x1125 9a +st3 -> (8,0x022a) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 046h, 0beh          ; 0x112a
        DB 016h, 050h, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 005h, 002h, 000h, 026h, 0ffh, 077h, 002h, 050h ; 0x1130
        DB 0b9h, 008h, 000h                            ; 0x1140
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x1143 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 00eh, 08bh, 0c6h, 026h, 02bh, 047h ; 0x1148
        DB 002h, 029h, 046h, 0c0h, 0c4h, 05eh, 01eh, 026h, 08bh, 047h, 010h, 0c4h, 05eh, 00eh, 08bh, 0d6h ; 0x1150
        DB 026h, 02bh, 057h, 002h, 003h, 0c2h, 08bh, 056h, 0c4h, 02bh, 0d0h, 089h, 056h, 0c4h, 0c4h, 05eh ; 0x1160
        DB 00eh, 08bh, 0c7h, 026h, 02bh, 007h, 029h, 046h, 0beh, 0c4h, 05eh, 01eh, 026h, 08bh, 047h, 00ch ; 0x1170
        DB 0c4h, 05eh, 00eh, 08bh, 0d7h, 026h, 02bh, 017h, 003h, 0c2h, 08bh, 056h, 0c2h, 02bh, 0d0h, 089h ; 0x1180
        DB 056h, 0c2h, 0c4h, 05eh, 01eh, 026h, 08bh, 047h, 014h, 0f7h, 0d8h, 050h, 0c4h, 05eh, 01eh, 026h ; 0x1190
        DB 08bh, 047h, 016h, 0f7h, 0d8h, 050h, 016h, 08dh, 046h, 0beh, 050h ; 0x11a0
        CALL    FAR PTR @Op33_003d$qnv                 ; 0x11ab 9a +st3 -> (33,0x003d) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 046h, 0c4h, 0ffh, 046h, 0c2h, 0c4h, 05eh, 00eh, 066h, 026h, 0ffh, 037h ; 0x11b0
        DB 016h, 08dh, 046h, 0beh, 050h                ; 0x11c0
        CALL    FAR PTR @Op36_0f5b$qnv                 ; 0x11c5 9a +st3 -> (36,0x0f5b) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh          ; 0x11ca
        DB 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 089h, 046h, 0b6h, 066h, 089h, 046h, 0bah, 033h, 0c0h ; 0x11d0
        DB 089h, 046h, 0f6h, 089h, 046h, 0f8h, 08bh, 046h, 020h, 08bh, 056h, 01eh, 083h, 0c2h, 00ch, 089h ; 0x11e0
        DB 046h, 082h, 089h, 056h, 080h, 0c4h, 05eh, 080h, 026h, 08bh, 047h, 004h, 089h, 046h, 0fch, 0c4h ; 0x11f0
        DB 05eh, 080h, 026h, 08bh, 007h, 089h, 046h, 0fah, 066h, 083h, 07eh, 012h, 000h, 074h, 02eh, 033h ; 0x1200
        DB 0c0h, 089h, 046h, 0d6h, 089h, 046h, 0d8h, 08bh, 046h, 014h, 08bh, 056h, 012h, 083h, 0c2h, 00ch ; 0x1210
        DB 089h, 086h, 07eh, 0ffh, 089h, 096h, 07ch, 0ffh, 0c4h, 09eh, 07ch, 0ffh, 026h, 08bh, 047h, 004h ; 0x1220
        DB 089h, 046h, 0dch, 0c4h, 09eh, 07ch, 0ffh, 026h, 08bh, 007h, 089h, 046h, 0dah, 00bh, 0f6h, 075h ; 0x1230
        DB 004h, 00bh, 0ffh, 074h, 019h, 016h, 08dh, 046h, 0eeh, 050h, 066h, 0ffh, 076h, 0aah, 0ffh, 076h ; 0x1240
        DB 020h, 0ffh, 076h, 01eh                      ; 0x1250
        CALL    FAR PTR @Op31_3d62$qnv                 ; 0x1254 9a +st3 -> (31,0x3d62) EMITTED
        DB 083h, 0c4h, 00ch, 0ebh, 038h, 08bh, 046h    ; 0x1259
        DB 0f6h, 089h, 046h, 0eeh, 08bh, 046h, 0f8h, 089h, 046h, 0f0h, 08bh, 046h, 0fah, 089h, 046h, 0f2h ; 0x1260
        DB 08bh, 046h, 0fch, 089h, 046h, 0f4h, 066h, 08bh, 046h, 0bah, 066h, 0c1h, 0f8h, 010h, 02bh, 046h ; 0x1270
        DB 0aeh, 050h, 08bh, 046h, 0bah, 02bh, 046h, 0b0h, 050h, 016h, 08dh, 046h, 0eeh, 050h ; 0x1280
        CALL    FAR PTR @Op36_0cfe$qnv                 ; 0x128e 9a +st3 -> (36,0x0cfe) EMITTED
        DB 083h, 0c4h, 008h, 066h, 083h, 07eh, 012h, 000h, 074h, 017h, 016h, 08dh, 046h ; 0x1293
        DB 0ceh, 050h, 066h, 0ffh, 076h, 01ah, 0ffh, 076h, 014h, 0ffh, 076h, 012h ; 0x12a0
        CALL    FAR PTR @Op31_3d62$qnv                 ; 0x12ac 9a +st3 -> (31,0x3d62) EMITTED
        DB 083h, 0c4h, 00ch, 08bh, 046h, 0eeh, 089h, 046h, 0deh, 08bh, 046h, 0f0h, 089h, 046h, 0e0h ; 0x12b1
        DB 08bh, 046h, 0f2h, 089h, 046h, 0e2h, 08bh, 046h, 0f4h, 089h, 046h, 0e4h, 066h, 08bh, 046h, 0bah ; 0x12c0
        DB 066h, 089h, 046h, 0b2h, 08bh, 046h, 0eeh, 089h, 046h, 0e6h, 08bh, 046h, 0f0h, 089h, 046h, 0e8h ; 0x12d0; e8 -> 0x596d cross-cell
        DB 08bh, 046h, 0f2h, 089h, 046h, 0eah, 08bh, 046h, 0f4h, 089h, 046h, 0ech ; 0x12e0
        CALL    FAR PTR @Op5_10b0$qnv                  ; 0x12ec 9a +st3 -> (5,0x10b0) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 076h, 020h, 0ffh ; 0x12f1
        DB 076h, 01eh, 0ffh, 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h ; 0x1300
        CALL    FAR PTR @Op31_144d$qnv                 ; 0x130a 9a +st3 -> (31,0x144d) EMITTED
        DB 083h                                        ; 0x130f
        DB 0c4h, 010h, 06ah, 007h                      ; 0x1310
        CALL    FAR PTR @Op10_1e29$qnv                 ; 0x1314 9a +st3 -> (10,0x1e29) EMITTED
        DB 083h, 0c4h, 002h, 0e9h, 07ah, 003h          ; 0x1319
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x131f 9a +st3 -> (29,0x0cc1) EMITTED
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh          ; 0x1324
        CALL    FAR PTR @Op35_173c$qnv                 ; 0x132a 9a +st3 -> (35,0x173c) EMITTED
        DB 083h                                        ; 0x132f
        DB 0c4h, 004h, 0c4h, 05eh, 00eh, 066h, 026h, 0ffh, 037h, 016h, 08dh, 046h, 0beh, 050h ; 0x1330
        CALL    FAR PTR @Op36_0f5b$qnv                 ; 0x133e 9a +st3 -> (36,0x0f5b) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0bch, 089h, 046h, 0bah, 066h, 083h, 07eh, 012h ; 0x1343
        DB 000h, 074h, 038h                            ; 0x1350
        CALL    FAR PTR @Op35_1783$qnv                 ; 0x1353 9a +st3 -> (35,0x1783) EMITTED
        DB 00ah, 0c0h, 074h, 02bh, 0c4h, 05eh, 00eh, 066h ; 0x1358
        DB 026h, 0ffh                                  ; 0x1360

SEG12C  ENDS
        END
