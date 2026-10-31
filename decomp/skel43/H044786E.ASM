; H044786E.ASM - HH16.EXE ord-12 cell [0x0447,0x086e) (1063 B of 6693; seg 12 gid 0x1058, census).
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
; zone md5 5da4512a7b2320d4b49a4052a558f09f fixups 40 span 1063 B
; DEBT CLASSES: st3 -> (1,*) CRT x50, (10,*) x2, (17,*) x2, (18,*) x1, (19,*) x2, (20,*) x10, (21,*) x5, (29,*) x1, (30,*) x14, (31,*) x32, (33,*) x1, (35,*) x5, (36,*) x20, (38,*) x12, (5,*) x8, (8,*) x12 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op12_* set); IMP: none; ; 17 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG12C group in both EXE RSPs target-offset order (this chain slots between the SEG11C cells and the SEG13C cells; DEF ordinal 12 by first appearance; the S43PA4A pad retires - SEG12C was its only coverage); BYTE SEGDEF at the 0x0447 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op1_4a6b$qnv:FAR
        EXTRN   @Op30_01d3$qnv:FAR
        EXTRN   @Op30_02ec$qnv:FAR
        EXTRN   @Op30_061e$qnv:FAR
        EXTRN   @Op30_06d3$qnv:FAR
        EXTRN   @Op31_2bb0$qnv:FAR
        EXTRN   @Op31_2c0c$qnv:FAR
        EXTRN   @Op31_2d55$qnv:FAR
        EXTRN   @Op31_47e9$qnv:FAR
        EXTRN   @Op31_5f6a$qnv:FAR
        EXTRN   @Op31_61bd$qnv:FAR
        EXTRN   @Op31_6306$qnv:FAR
        EXTRN   @Op36_0f10$qnv:FAR
        EXTRN   @Op8_00d0$qnv:FAR
        EXTRN   @Op8_0105$qnv:FAR
        EXTRN   @Op8_0131$qnv:FAR
        EXTRN   @Op12_0ccc$qnv:FAR
        EXTRN   @Op12_0e8a$qnv:FAR

        PUBLIC  @Op12_0447$qnv
        PUBLIC  @Op12_06bc$qnv
SEG12C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG12C

FN0447:
@Op12_0447$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; ; 0x447
        DB 0d8h, 0b8h, 050h, 000h                      ; ; 0x450
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x454 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 008h, 08bh, 07eh    ; ; 0x459
        DB 00ah, 066h, 0a1h, 018h, 013h, 066h, 089h, 046h, 0f2h, 0c7h, 046h, 0e0h, 000h, 000h, 016h, 08dh ; ; 0x460
        DB 046h, 0d4h, 050h                            ; ; 0x470
        CALL    FAR PTR @Op31_2bb0$qnv                 ; ; 0x473 9a +st3 -> (31,0x2bb0) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0aeh, 050h ; ; 0x478
        CALL    FAR PTR @Op1_4a6b$qnv                  ; ; 0x480 9a +st3 -> (1,0x4a6b) EMITTED
        DB 050h, 016h, 08dh, 046h, 0aeh, 050h          ; ; 0x485
        CALL    FAR PTR @Op8_00d0$qnv                  ; ; 0x48b 9a +st3 -> (8,0x00d0) EMITTED
        DB 083h, 0c4h, 006h, 00ah, 0c0h, 00fh, 085h, 0c0h, 001h, 066h, 0a1h, 0eah, 062h, 066h, 089h, 046h ; ; 0x490
        DB 0fah, 0ffh, 076h, 006h, 016h, 08dh, 046h, 0d4h, 050h ; ; 0x4a0
        CALL    FAR PTR @Op31_2c0c$qnv                 ; ; 0x4a9 9a +st3 -> (31,0x2c0c) EMITTED
        DB 083h, 0c4h                                  ; ; 0x4ae
        DB 006h, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 00bh, 0ffh, 075h, 02fh, 016h, 08dh, 046h, 0f6h, 050h ; ; 0x4b0
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 066h, 0ffh, 076h, 0f2h ; ; 0x4c0
        DB 066h, 06ah, 000h, 066h, 06ah, 000h, 016h, 08dh, 046h, 0fah, 050h, 056h ; ; 0x4d0
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; ; 0x4dc 9a ff ff 00 00 - st3 -> (12,0x0e8a) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 01eh, 0c6h, 046h, 0d3h, 001h, 0ebh, 075h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh ; ; 0x4e1
        DB 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 016h, 08dh, 046h, 0fah, 050h ; ; 0x4f0
        DB 057h, 056h                                  ; ; 0x500
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; ; 0x502 9a ff ff 00 00 - st3 -> (12,0x0ccc) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 014h, 0ffh, 036h, 01ch, 063h, 0ffh, 036h ; ; 0x507
        DB 01ah, 063h, 057h                            ; ; 0x510
        CALL    FAR PTR @Op30_061e$qnv                 ; ; 0x513 9a +st3 -> (30,0x061e) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0ech, 089h, 046h ; ; 0x518
        DB 0eah, 08dh, 046h, 0e2h, 016h, 050h, 0c4h, 05eh, 0eah, 026h, 0c4h, 05fh, 002h, 026h, 08bh, 007h ; ; 0x520
        DB 005h, 002h, 000h, 026h, 0ffh, 077h, 002h, 050h, 0b9h, 008h, 000h ; ; 0x530
        CALL    FAR PTR @Op1_480f$qnv                  ; ; 0x53b 9a +st3 -> (1,0x480f) EMITTED
        DB 016h, 08dh, 046h, 0e2h, 050h, 066h, 0ffh, 076h, 0fah ; ; 0x540
        CALL    FAR PTR @Op36_0f10$qnv                 ; ; 0x549 9a +st3 -> (36,0x0f10) EMITTED
        DB 083h, 0c4h                                  ; ; 0x54e
        DB 008h, 00ah, 0c0h, 074h, 006h, 0c6h, 046h, 0d3h, 000h, 0ebh, 004h, 0c6h, 046h, 0d3h, 001h, 080h ; ; 0x550
        DB 07eh, 0d3h, 000h, 00fh, 084h, 0f2h, 000h, 0ffh, 036h, 01ch, 063h, 0ffh, 036h, 01ah, 063h, 056h ; ; 0x560
        CALL    FAR PTR @Op30_061e$qnv                 ; ; 0x570 9a +st3 -> (30,0x061e) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0ech, 089h, 046h, 0eah, 08dh, 046h ; ; 0x575
        DB 0e2h, 016h, 050h, 0c4h, 05eh, 0eah, 026h, 0c4h, 05fh, 002h, 026h, 08bh, 007h, 005h, 002h, 000h ; ; 0x580
        DB 026h, 0ffh, 077h, 002h, 050h, 0b9h, 008h, 000h ; ; 0x590
        CALL    FAR PTR @Op1_480f$qnv                  ; ; 0x598 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 0eeh                            ; ; 0x59d
        DB 066h, 026h, 08bh, 047h, 00ch, 066h, 0bbh, 002h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh ; ; 0x5a0
        DB 08bh, 056h, 0fah, 02bh, 0d0h, 089h, 056h, 0fah, 0c4h, 05eh, 0eeh, 066h, 026h, 08bh, 047h, 010h ; ; 0x5b0
        DB 066h, 0bbh, 002h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 08bh, 056h, 0fch, 02bh, 0d0h ; ; 0x5c0
        DB 089h, 056h, 0fch, 016h, 08dh, 046h, 0e2h, 050h, 066h, 0ffh, 076h, 0fah ; ; 0x5d0
        CALL    FAR PTR @Op36_0f10$qnv                 ; ; 0x5dc 9a +st3 -> (36,0x0f10) EMITTED
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 071h, 083h, 03eh, 05eh, 02bh, 000h, 075h, 01fh, 066h ; ; 0x5e1
        DB 0ffh, 076h, 0f6h, 0c4h, 05eh, 0eeh, 026h, 0ffh, 037h ; ; 0x5f0
        CALL    FAR PTR @Op31_5f6a$qnv                 ; ; 0x5f9 9a +st3 -> (31,0x5f6a) EMITTED
        DB 083h, 0c4h                                  ; ; 0x5fe
        DB 006h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08bh, 047h, 008h, 089h, 046h, 0e0h, 0ebh, 04bh, 0ffh, 076h ; ; 0x600
        DB 006h, 066h, 0ffh, 076h, 0f6h                ; ; 0x610
        CALL    FAR PTR @Op31_61bd$qnv                 ; ; 0x615 9a +st3 -> (31,0x61bd) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0deh          ; ; 0x61a
        DB 089h, 046h, 0dch, 066h, 083h, 07eh, 0dch, 000h, 075h, 01fh, 066h, 0ffh, 076h, 0f6h, 0c4h, 05eh ; ; 0x620
        DB 0eeh, 026h, 0ffh, 037h                      ; ; 0x630
        CALL    FAR PTR @Op31_5f6a$qnv                 ; ; 0x634 9a +st3 -> (31,0x5f6a) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 0d8h, 08eh, 0c2h    ; ; 0x639
        DB 026h, 08bh, 047h, 008h, 089h, 046h, 0e0h, 0ebh, 010h, 06ah, 001h, 0ffh, 076h, 0deh, 0ffh, 076h ; ; 0x640
        DB 0dch                                        ; ; 0x650
        CALL    FAR PTR @Op31_6306$qnv                 ; ; 0x651 9a +st3 -> (31,0x6306) EMITTED
        DB 083h, 0c4h, 006h, 016h, 08dh, 046h, 0aeh, 050h ; ; 0x656
        CALL    FAR PTR @Op8_0105$qnv                  ; ; 0x65e 9a +st3 -> (8,0x0105) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0d4h, 050h ; ; 0x663
        CALL    FAR PTR @Op31_2d55$qnv                 ; ; 0x66b 9a +st3 -> (31,0x2d55) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0aeh, 050h ; ; 0x670
        CALL    FAR PTR @Op8_0131$qnv                  ; ; 0x678 9a +st3 -> (8,0x0131) EMITTED
        DB 083h, 0c4h, 004h                            ; ; 0x67d
        DB 08bh, 046h, 0e0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0x680
FN068c:
@Op12_068c$qnv LABEL BYTE
        PUBLIC @Op12_068c$qnv
        DB 08ch    ; 0x068c (mint @Op12_068c$qnv)
        DB 0d0h, 090h, 045h    ; 0x068d
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x690
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x698 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 06ah                            ; ; 0x69d
        DB 000h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; ; 0x6a0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; ; 0x6b0 9a ff ff 00 00 - st3 -> (12,0x06bc) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 00eh, 01fh, 05dh, 04dh, 0cbh    ; ; 0x6b5
FN06bc:
@Op12_06bc$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; ; 0x6bc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 04ch, 000h ; ; 0x6c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x6c9 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h                                  ; ; 0x6ce
        DB 08bh, 076h, 006h, 08bh, 07eh, 00ah, 0c7h, 046h, 0fch, 000h, 000h, 083h, 07eh, 00ch, 000h, 075h ; ; 0x6d0
        DB 015h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 057h, 0ffh, 076h, 008h, 056h, 00eh, 0e8h, 057h, 0fdh ; ; 0x6e0; e8 -> 0x0447 intra-cell
        DB 083h, 0c4h, 00ah, 0e9h, 06ch, 001h, 0c6h, 046h, 0d7h, 001h, 066h, 0a1h, 0eah, 062h, 066h, 089h ; ; 0x6f0
        DB 046h, 0e8h, 016h, 08dh, 046h, 0d8h, 050h    ; ; 0x700; e8 -> 0x-6be6 cross-cell
        CALL    FAR PTR @Op31_2bb0$qnv                 ; ; 0x707 9a +st3 -> (31,0x2bb0) EMITTED
        DB 083h, 0c4h, 004h, 016h                      ; ; 0x70c
        DB 08dh, 046h, 0b2h, 050h                      ; ; 0x710
        CALL    FAR PTR @Op1_4a6b$qnv                  ; ; 0x714 9a +st3 -> (1,0x4a6b) EMITTED
        DB 050h, 016h, 08dh, 046h, 0b2h, 050h          ; ; 0x719
        CALL    FAR PTR @Op8_00d0$qnv                  ; ; 0x71f 9a +st3 -> (8,0x00d0) EMITTED
        DB 083h, 0c4h, 006h, 00ah, 0c0h, 00fh, 085h, 00eh, 001h, 056h, 016h, 08dh ; ; 0x724
        DB 046h, 0d8h, 050h                            ; ; 0x730
        CALL    FAR PTR @Op31_2c0c$qnv                 ; ; 0x733 9a +st3 -> (31,0x2c0c) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0f6h, 089h, 046h ; ; 0x738
        DB 0f4h, 016h, 08dh, 046h, 0e4h, 050h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 0f6h, 0ffh ; ; 0x740
        DB 076h, 0f4h, 016h, 08dh, 046h, 0e8h, 050h, 057h, 0ffh, 076h, 008h ; ; 0x750; e8 -> 0x5ea8 cross-cell
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; ; 0x75b 9a ff ff 00 00 - st3 -> (12,0x0ccc) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 014h, 00bh, 0ffh, 074h, 04fh, 0ffh, 036h, 01ch, 063h, 0ffh, 036h, 01ah, 063h, 057h ; ; 0x760
        CALL    FAR PTR @Op30_061e$qnv                 ; ; 0x770 9a +st3 -> (30,0x061e) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0fah, 089h, 046h, 0f8h, 08dh, 046h ; ; 0x775
        DB 0ech, 016h, 050h, 0c4h, 05eh, 0f8h, 026h, 0c4h, 05fh, 002h, 026h, 08bh, 007h, 005h, 002h, 000h ; ; 0x780
        DB 026h, 0ffh, 077h, 002h, 050h, 0b9h, 008h, 000h ; ; 0x790
        CALL    FAR PTR @Op1_480f$qnv                  ; ; 0x798 9a +st3 -> (1,0x480f) EMITTED
        DB 016h, 08dh, 046h                            ; ; 0x79d
        DB 0ech, 050h, 066h, 0ffh, 076h, 0e8h          ; ; 0x7a0; e8 -> 0x0742 intra-cell
        CALL    FAR PTR @Op36_0f10$qnv                 ; ; 0x7a6 9a +st3 -> (36,0x0f10) EMITTED
        DB 083h, 0c4h, 008h, 00ah, 0c0h                ; ; 0x7ab
        DB 074h, 004h, 0c6h, 046h, 0d7h, 000h, 080h, 07eh, 0d7h, 000h, 074h, 071h, 0ffh, 076h, 00ch ; ; 0x7b0
        CALL    FAR PTR @Op30_01d3$qnv                 ; ; 0x7bf 9a +st3 -> (30,0x01d3) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0e2h, 089h, 046h, 0e0h, 066h, 0ffh, 076h ; ; 0x7c4
        DB 0e8h, 0ffh, 076h, 0e2h, 0ffh, 076h, 0e0h    ; ; 0x7d0; e8 -> 0x7ed2 cross-cell
        CALL    FAR PTR @Op30_02ec$qnv                 ; ; 0x7d7 9a +st3 -> (30,0x02ec) EMITTED
        DB 083h, 0c4h, 008h, 089h                      ; ; 0x7dc
        DB 056h, 0fah, 089h, 046h, 0f8h, 066h, 083h, 07eh, 0f8h, 000h, 074h, 01ah, 0c4h, 05eh, 0f8h, 026h ; ; 0x7e0
        DB 0ffh, 037h, 056h                            ; ; 0x7f0
        CALL    FAR PTR @Op31_47e9$qnv                 ; ; 0x7f3 9a +st3 -> (31,0x47e9) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0f8h, 026h, 08bh ; ; 0x7f8
        DB 007h, 089h, 046h, 0fch, 0ebh, 027h, 083h, 07eh, 00eh, 000h, 074h, 014h, 08bh, 046h, 00eh, 089h ; ; 0x800
        DB 046h, 0fch, 0ffh, 076h, 0fch, 056h          ; ; 0x810
        CALL    FAR PTR @Op31_47e9$qnv                 ; ; 0x816 9a +st3 -> (31,0x47e9) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 00dh                ; ; 0x81b
        DB 066h, 0ffh, 076h, 0e4h, 056h                ; ; 0x820
        CALL    FAR PTR @Op31_5f6a$qnv                 ; ; 0x825 9a +st3 -> (31,0x5f6a) EMITTED
        DB 083h, 0c4h, 006h, 0ffh, 076h, 0e2h          ; ; 0x82a
        DB 0ffh, 076h, 0e0h                            ; ; 0x830
        CALL    FAR PTR @Op30_06d3$qnv                 ; ; 0x833 9a +st3 -> (30,0x06d3) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0b2h, 050h ; ; 0x838
        CALL    FAR PTR @Op8_0105$qnv                  ; ; 0x840 9a +st3 -> (8,0x0105) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0d8h, 050h ; ; 0x845
        CALL    FAR PTR @Op31_2d55$qnv                 ; ; 0x84d 9a +st3 -> (31,0x2d55) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0b2h, 050h ; ; 0x852
        CALL    FAR PTR @Op8_0131$qnv                  ; ; 0x85a 9a +st3 -> (8,0x0131) EMITTED
        DB 083h                                        ; ; 0x85f
        DB 0c4h, 004h, 08bh, 046h, 0fch, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0x860

SEG12C  ENDS
        END
