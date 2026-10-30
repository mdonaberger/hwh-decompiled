; U086EDCB.ASM - UNLOCK.EXE ord-12 cell [0x086e,0x0dcb) (1373 B of 6693; seg 12 gid 0x1058, census).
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
; zone md5 26d97249fb53eabf8586cac0fce59771 fixups 43 span 1373 B
; DEBT CLASSES: st3 -> (1,*) CRT x50, (10,*) x2, (17,*) x2, (18,*) x1, (19,*) x2, (20,*) x10, (21,*) x5, (29,*) x1, (30,*) x14, (31,*) x32, (33,*) x1, (35,*) x5, (36,*) x20, (38,*) x12, (5,*) x8, (8,*) x12 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op12_* set); IMP: none; ; 17 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG12C group in both EXE RSPs target-offset order (this chain slots between the SEG11C cells and the SEG13C cells; DEF ordinal 12 by first appearance; the S43PA4A pad retires - SEG12C was its only coverage); WORD SEGDEF at the 0x086e start; mints 1 (the EXT43 @Op12_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op1_4a6b$qnv:FAR
        EXTRN   @Op30_01d3$qnv:FAR
        EXTRN   @Op30_02ec$qnv:FAR
        EXTRN   @Op30_061e$qnv:FAR
        EXTRN   @Op30_06d3$qnv:FAR
        EXTRN   @Op31_2994$qnv:FAR
        EXTRN   @Op31_2b35$qnv:FAR
        EXTRN   @Op31_2b91$qnv:FAR
        EXTRN   @Op31_2cda$qnv:FAR
        EXTRN   @Op31_5e7a$qnv:FAR
        EXTRN   @Op36_0f10$qnv:FAR
        EXTRN   @Op36_0ff7$qnv:FAR
        EXTRN   @Op38_0060$qnv:FAR
        EXTRN   @Op5_08e4$qnv:FAR
        EXTRN   @Op5_0916$qnv:FAR
        EXTRN   @Op8_00d0$qnv:FAR
        EXTRN   @Op8_0105$qnv:FAR
        EXTRN   @Op8_0131$qnv:FAR
        EXTRN   @Op12_0dcb$qnv:FAR
        EXTRN   @Op12_0ed7$qnv:FAR
        EXTRN   @Op12_0f43$qnv:FAR
        EXTRN   @Op12_1781$qnv:FAR

        PUBLIC  @Op12_0a8d$qnv
        PUBLIC  @Op12_0afd$qnv
        PUBLIC  @Op12_0ccc$qnv

SEG12C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG12C

FN086e:
@Op12_086e$qnv LABEL BYTE
        PUBLIC @Op12_086e$qnv
        DB 08ch    ; 0x086e (mint @Op12_086e$qnv)
        DB 0d0h    ; 0x086f
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 050h, 000h ; 0x0870
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x087b 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 00ch, 033h, 0ffh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 014h, 026h, 08bh ; 0x0880
        DB 007h, 089h, 046h, 0f4h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 01ah, 089h, 046h, 0f2h, 0c4h, 05eh ; 0x0890
        DB 006h, 026h, 08bh, 047h, 018h, 089h, 046h, 0f0h, 066h, 0a1h, 0d2h, 059h, 066h, 089h, 046h, 0fah ; 0x08a0
        DB 066h, 0ffh, 076h, 0fah                      ; 0x08b0
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x08b5 9a ff ff 00 00 - st3 -> (12,0x0ed7) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 084h    ; 0x08b9
        DB 0c0h, 001h, 068h, 020h, 0feh, 068h, 080h, 0fdh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x08c0
        CALL    FAR PTR @Op5_08e4$qnv                  ; 0x08ce 9a +st3 -> (5,0x08e4) EMITTED
        DB 083h, 0c4h, 008h, 083h, 07eh, 00eh, 000h, 075h, 017h, 0ffh, 076h, 0f0h, 0ffh ; 0x08d3
        DB 076h, 0f2h, 056h, 0ffh, 076h, 00ah, 0ffh, 076h, 0f4h, 00eh, 0e8h, 05ah, 0fbh, 083h, 0c4h, 00ah ; 0x08e0; e8 -> 0x0447 cross-cell
        DB 0e9h, 08fh, 001h, 0c6h, 046h, 0d3h, 001h, 016h, 08dh, 046h, 0d4h, 050h ; 0x08f0
        CALL    FAR PTR @Op31_2b35$qnv                 ; 0x08fc 9a +st3 -> (31,0x2b35) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0aeh, 050h ; 0x0901
        CALL    FAR PTR @Op1_4a6b$qnv                  ; 0x0909 9a +st3 -> (1,0x4a6b) EMITTED
        DB 050h, 016h                                  ; 0x090e
        DB 08dh, 046h, 0aeh, 050h                      ; 0x0910
        CALL    FAR PTR @Op8_00d0$qnv                  ; 0x0914 9a +st3 -> (8,0x00d0) EMITTED
        DB 083h, 0c4h, 006h, 00ah, 0c0h, 00fh, 085h    ; 0x0919
        DB 039h, 001h, 0ffh, 076h, 0f4h, 016h, 08dh, 046h, 0d4h, 050h ; 0x0920
        CALL    FAR PTR @Op31_2b91$qnv                 ; 0x092a 9a +st3 -> (31,0x2b91) EMITTED
        DB 083h                                        ; 0x092f
        DB 0c4h, 006h, 089h, 056h, 0e2h, 089h, 046h, 0e0h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 0f0h ; 0x0930
        DB 0ffh, 076h, 0f2h, 0ffh, 076h, 0e2h, 0ffh, 076h, 0e0h, 016h, 08dh, 046h, 0fah, 050h, 056h, 0ffh ; 0x0940
        DB 076h, 00ah                                  ; 0x0950
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0952 9a ff ff 00 00 - st3 -> (12,0x0ccc) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 014h, 00bh, 0f6h, 074h, 04fh, 0ffh, 036h ; 0x0957
        DB 004h, 05ah, 0ffh, 036h, 002h, 05ah, 056h    ; 0x0960
        CALL    FAR PTR @Op30_061e$qnv                 ; 0x0967 9a +st3 -> (30,0x061e) EMITTED
        DB 083h, 0c4h, 006h, 089h                      ; 0x096c
        DB 056h, 0e6h, 089h, 046h, 0e4h, 08dh, 046h, 0e8h, 016h, 050h, 0c4h, 05eh, 0e4h, 026h, 0c4h, 05fh ; 0x0970; e8 -> 0x5990 cross-cell
        DB 002h, 026h, 08bh, 007h, 005h, 002h, 000h, 026h, 0ffh, 077h, 002h, 050h, 0b9h, 008h, 000h ; 0x0980
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x098f 9a +st3 -> (1,0x480f) EMITTED
        DB 016h, 08dh, 046h, 0e8h, 050h, 066h, 0ffh, 076h, 0fah ; 0x0994; e8 -> 0x6fea cross-cell
        CALL    FAR PTR @Op36_0f10$qnv                 ; 0x099d 9a +st3 -> (36,0x0f10) EMITTED
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 004h, 0c6h, 046h, 0d3h, 000h, 080h, 07eh, 0d3h ; 0x09a2
        DB 000h, 00fh, 084h, 0a4h, 000h, 0ffh, 076h, 00eh ; 0x09b0
        CALL    FAR PTR @Op30_01d3$qnv                 ; 0x09b8 9a +st3 -> (30,0x01d3) EMITTED
        DB 083h, 0c4h, 002h                            ; 0x09bd
        DB 089h, 056h, 0deh, 089h, 046h, 0dch, 016h, 08dh, 046h, 0f6h, 050h, 0c4h, 05eh, 0e0h, 066h, 026h ; 0x09c0
        DB 0ffh, 077h, 014h                            ; 0x09d0
        CALL    FAR PTR @Op36_0ff7$qnv                 ; 0x09d3 9a +st3 -> (36,0x0ff7) EMITTED
        DB 083h, 0c4h, 008h, 066h, 0ffh, 076h, 0fah, 0ffh ; 0x09d8
        DB 076h, 0deh, 0ffh, 076h, 0dch                ; 0x09e0
        CALL    FAR PTR @Op30_02ec$qnv                 ; 0x09e5 9a +st3 -> (30,0x02ec) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0e6h          ; 0x09ea
        DB 089h, 046h, 0e4h, 066h, 083h, 07eh, 0e4h, 000h, 074h, 01ch, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f8h ; 0x09f0
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x0a00
        CALL    FAR PTR @Op5_0916$qnv                  ; 0x0a06 9a +st3 -> (5,0x0916) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh                ; 0x0a0b
        DB 0e4h, 026h, 08bh, 03fh, 0ebh, 033h, 083h, 07eh, 010h, 000h, 074h, 019h, 0ffh, 076h, 0f0h, 0ffh ; 0x0a10
        DB 076h, 0f2h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0a20
        CALL    FAR PTR @Op5_0916$qnv                  ; 0x0a28 9a +st3 -> (5,0x0916) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x0a2d
        DB 08bh, 07eh, 010h, 0ebh, 014h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f8h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0a30
        DB 006h                                        ; 0x0a40
        CALL    FAR PTR @Op5_0916$qnv                  ; 0x0a41 9a +st3 -> (5,0x0916) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 0deh, 0ffh, 076h, 0dch ; 0x0a46
        CALL    FAR PTR @Op30_06d3$qnv                 ; 0x0a4f 9a +st3 -> (30,0x06d3) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 002h, 08bh, 0feh, 016h, 08dh, 046h, 0aeh, 050h ; 0x0a54
        CALL    FAR PTR @Op8_0105$qnv                  ; 0x0a60 9a +st3 -> (8,0x0105) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0d4h, 050h ; 0x0a65
        CALL    FAR PTR @Op31_2cda$qnv                 ; 0x0a6d 9a +st3 -> (31,0x2cda) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0aeh, 050h ; 0x0a72
        CALL    FAR PTR @Op8_0131$qnv                  ; 0x0a7a 9a +st3 -> (8,0x0131) EMITTED
        DB 083h                                        ; 0x0a7f
        DB 0c4h, 004h, 08bh, 0c7h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0a80
FN0a8d:
@Op12_0a8d$qnv:                          ; = FN0A8D (the SEG12C wiring public)
        DB 08ch, 0d0h, 090h                            ; 0x0a8d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0a90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a9a 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h                                        ; 0x0a9f
        DB 0a1h, 010h, 00ch, 066h, 089h, 046h, 0fah, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x0aa0
        DB 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 0fah, 066h, 06ah, 000h, 066h, 06ah, 000h, 0ffh, 076h, 008h ; 0x0ab0
        DB 0ffh, 076h, 006h                            ; 0x0ac0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0ac3 9a ff ff 00 00 - st3 -> (12,0x0afd) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 018h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0ac8
        DB 04dh, 0cbh                                  ; 0x0ad0
FN0ad2:
@Op12_0ad2$qnv LABEL BYTE
        PUBLIC @Op12_0ad2$qnv
        DB 08ch    ; 0x0ad2 (mint @Op12_0ad2$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0ad3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ade 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh ; 0x0ae3
        DB 076h, 006h, 00eh, 0e8h, 097h, 0ffh, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x0af0; e8 -> 0x0a8d intra-cell
FN0afd:
@Op12_0afd$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x0afd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01ch, 000h ; 0x0b00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b0a 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x0b0f
        DB 08bh, 076h, 01ch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 014h, 066h, 089h, 046h, 0ech, 0c4h ; 0x0b10
        DB 05eh, 006h, 026h, 08bh, 047h, 01ah, 089h, 046h, 0eah, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 018h ; 0x0b20
        DB 089h, 046h, 0e8h, 0c6h, 046h, 0e7h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 02ch, 000h, 074h ; 0x0b30; e8 -> 0x51fb cross-cell
        DB 00bh, 08bh, 056h, 008h, 08bh, 046h, 006h, 005h, 024h, 000h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h ; 0x0b40
        DB 089h, 056h, 0e4h, 089h, 046h, 0e2h, 066h, 0a1h, 0d2h, 059h, 066h, 089h, 046h, 0fah, 066h, 0ffh ; 0x0b50
        DB 076h, 0fah                                  ; 0x0b60
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x0b63 9a ff ff 00 00 - st3 -> (12,0x0ed7) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 084h, 001h, 001h ; 0x0b67
        DB 0b0h, 000h, 088h, 046h, 0f5h, 088h, 046h, 0f4h, 00bh, 0f6h, 074h, 038h, 0ffh, 036h, 004h, 05ah ; 0x0b70
        DB 0ffh, 036h, 002h, 05ah, 056h                ; 0x0b80
        CALL    FAR PTR @Op30_061e$qnv                 ; 0x0b85 9a +st3 -> (30,0x061e) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0f2h          ; 0x0b8a
        DB 089h, 046h, 0f0h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 002h, 026h, 08bh, 007h, 005h, 002h, 000h ; 0x0b90
        DB 026h, 0ffh, 077h, 002h, 050h, 066h, 0ffh, 076h, 0fah ; 0x0ba0
        CALL    FAR PTR @Op36_0f10$qnv                 ; 0x0ba9 9a +st3 -> (36,0x0f10) EMITTED
        DB 083h, 0c4h                                  ; 0x0bae
        DB 008h, 088h, 046h, 0f4h, 068h, 020h, 0feh, 068h, 080h, 0fdh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0bb0
        CALL    FAR PTR @Op5_08e4$qnv                  ; 0x0bc0 9a +st3 -> (5,0x08e4) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 0e8h ; 0x0bc5; e8 -> 0x82d1 cross-cell
        DB 0ffh, 076h, 0eah, 0ffh, 076h, 0eeh, 0ffh, 076h, 0ech, 066h, 0ffh, 076h, 012h, 0ffh, 076h, 010h ; 0x0bd0
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0fah, 050h, 0ffh, 076h ; 0x0be0
        DB 0e4h, 0ffh, 076h, 0e2h, 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h ; 0x0bf0
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x0bfe 9a ff ff 00 00 - st3 -> (12,0x0dcb) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 026h, 088h, 046h, 0e7h, 00bh, 0f6h, 074h, 021h, 0c4h, 05eh, 0f0h, 026h ; 0x0c02
        DB 0c4h, 05fh, 002h, 026h, 08bh, 007h, 005h, 002h, 000h, 026h, 0ffh, 077h, 002h, 050h, 066h, 0ffh ; 0x0c10
        DB 076h, 0fah                                  ; 0x0c20
        CALL    FAR PTR @Op36_0f10$qnv                 ; 0x0c22 9a +st3 -> (36,0x0f10) EMITTED
        DB 083h, 0c4h, 008h, 088h, 046h, 0f5h, 080h, 07eh, 0f5h ; 0x0c27
        DB 000h, 075h, 03eh, 080h, 07eh, 0f4h, 000h, 074h, 014h, 066h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 0ech ; 0x0c30
        DB 026h, 0ffh, 037h                            ; 0x0c40
        CALL    FAR PTR @Op31_5e7a$qnv                 ; 0x0c43 9a +st3 -> (31,0x5e7a) EMITTED
        DB 083h, 0c4h, 006h, 0ebh, 024h, 0c4h, 05eh, 0ech ; 0x0c48
        DB 08bh, 046h, 0f6h, 026h, 02bh, 047h, 014h, 050h, 0c4h, 05eh, 0ech, 08bh, 046h, 0f8h, 026h, 02bh ; 0x0c50
        DB 047h, 016h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0c60
        CALL    FAR PTR @Op5_0916$qnv                  ; 0x0c69 9a +st3 -> (5,0x0916) EMITTED
        DB 083h, 0c4h                                  ; 0x0c6e
        DB 008h, 08ah, 046h, 0e7h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0c70
FN0c7c:
@Op12_0c7c$qnv LABEL BYTE
        PUBLIC @Op12_0c7c$qnv
        DB 08ch    ; 0x0c7c (mint @Op12_0c7c$qnv)
        DB 0d0h, 090h, 045h    ; 0x0c7d
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0c80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c89 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h                                  ; 0x0c8e
        DB 00ah                                        ; 0x0c90
        CALL    FAR PTR @Op31_2994$qnv                 ; 0x0c91 9a +st3 -> (31,0x2994) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh ; 0x0c96
        DB 076h, 016h, 0ffh, 076h, 014h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh ; 0x0ca0
        DB 076h, 00ch, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x0cb0; e8 -> 0x0afd intra-cell
        DB 03bh, 0feh, 083h, 0c4h, 018h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0cc0
FN0ccc:
@Op12_0ccc$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x0ccc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h, 000h ; 0x0cd0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0cd9 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh                                  ; 0x0cde
        DB 076h, 008h, 066h, 0a1h, 014h, 00ch, 066h, 089h, 046h, 0deh, 0ffh, 036h, 004h, 05ah, 0ffh, 036h ; 0x0ce0
        DB 002h, 05ah, 056h                            ; 0x0cf0
        CALL    FAR PTR @Op30_061e$qnv                 ; 0x0cf3 9a +st3 -> (30,0x061e) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h ; 0x0cf8
        DB 0fah, 0ffh, 036h, 004h, 05ah, 0ffh, 036h, 002h, 05ah, 0ffh, 076h, 006h ; 0x0d00
        CALL    FAR PTR @Op30_061e$qnv                 ; 0x0d0c 9a +st3 -> (30,0x061e) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 08dh, 046h, 0eeh, 016h, 050h, 0c4h ; 0x0d11
        DB 05eh, 0fah, 026h, 0c4h, 05fh, 002h, 026h, 08bh, 007h, 005h, 002h, 000h, 026h, 0ffh, 077h, 002h ; 0x0d20
        DB 050h, 0b9h, 008h, 000h                      ; 0x0d30
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0d34 9a +st3 -> (1,0x480f) EMITTED
        DB 08dh, 046h, 0e6h, 016h, 050h, 0c4h, 05eh    ; 0x0d39
        DB 0f6h, 026h, 0c4h, 05fh, 002h, 026h, 08bh, 007h, 005h, 002h, 000h, 026h, 0ffh, 077h, 002h, 050h ; 0x0d40
        DB 0b9h, 008h, 000h                            ; 0x0d50
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0d53 9a +st3 -> (1,0x480f) EMITTED
        DB 016h, 08dh, 046h, 0e6h, 050h, 016h, 08dh, 046h ; 0x0d58
        DB 0eeh, 050h                                  ; 0x0d60
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x0d63 9a ff ff 00 00 - st3 -> (12,0x1781) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 008h, 089h, 056h, 0e4h, 089h, 046h, 0e2h ; 0x0d67
        DB 0ffh, 076h, 018h, 0ffh, 076h, 016h, 00bh, 0f6h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h ; 0x0d70
        DB 0c0h, 050h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 0ffh ; 0x0d80
        DB 076h, 0deh, 066h, 06ah, 000h, 066h, 06ah, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h, 06ah ; 0x0d90
        DB 000h, 0ffh, 076h, 0e4h, 0ffh, 076h, 0e2h    ; 0x0da0
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x0da8 9a ff ff 00 00 - st3 -> (12,0x0f43) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 026h, 088h                      ; 0x0dac
        DB 046h, 0ddh, 0ffh, 076h, 0e4h, 0ffh, 076h, 0e2h ; 0x0db0
        CALL    FAR PTR @Op38_0060$qnv                 ; 0x0db8 9a +st3 -> (38,0x0060) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x0dbd
        DB 08ah, 046h, 0ddh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0dc0

SEG12C  ENDS
        END
