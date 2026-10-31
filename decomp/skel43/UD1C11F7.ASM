; UD1C11F7.ASM - UNLOCK.EXE ord-4 cell [0x0d1c,0x11f7) (1243 B of 7998; seg 4 gid 0x1018, census).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 7,998; fixup TABLES DIFFER (258/258 records, identical soffset sets; 3 far-call targets shifted per binary: H -> 0x18e5, 0x18e5, 0x18e5, U -> 0x189d, 0x189d, 0x189d); data differs at 424 B in 123 clusters of the per-binary DGROUP-immediate class (
;         [0x002b,0x002d) [0x003a,0x0040) [0x0049,0x0055) [0x0065,0x0074)
;         [0x00b0,0x00b9) [0x00c6,0x00cf) [0x0116,0x0120) [0x012e,0x0130)
;         [0x014c,0x014e) [0x0168,0x016a) [0x01a3,0x01bc) [0x01fd,0x0205)
;         [0x0255,0x025d) [0x0267,0x02b2) [0x02df,0x02e7) [0x0301,0x0303)
;         [0x030c,0x030e) [0x0317,0x0319) [0x0322,0x0324) [0x032d,0x032f)
;         [0x034d,0x034f) [0x0358,0x035a) [0x0363,0x0365) [0x036e,0x0370)
;         [0x037c,0x0384) [0x038c,0x038e) [0x0397,0x0399) [0x03a1,0x03af)
;         [0x03b7,0x03b9) [0x03c2,0x03c4) [0x03d4,0x03d6) [0x03f3,0x03f5)
;         [0x03fe,0x0400) [0x041a,0x0428) [0x045f,0x04b6) [0x0650,0x0652)
;         [0x0711,0x0713) [0x0759,0x075b) [0x077b,0x077d) [0x078d,0x078f)
;         [0x07ae,0x07b0) [0x07de,0x07e4) [0x0807,0x080d) [0x08ad,0x08af)
;         [0x091d,0x091f) [0x0929,0x092b) [0x0955,0x0957) [0x09af,0x09b1)
;         [0x0a7e,0x0a80) [0x0ab6,0x0abc) [0x0b58,0x0b5a) [0x0b97,0x0b99)
;         [0x0c23,0x0c25) [0x0c2d,0x0c2f) [0x0c48,0x0c4a) [0x0c52,0x0c54)
;         [0x0e42,0x0e44) [0x0e5d,0x0e5f) [0x0e7b,0x0e7d) [0x0eab,0x0ead)
;         [0x0ef2,0x0ef4) [0x0fa2,0x0fa8) [0x10b3,0x10b5) [0x121e,0x1220)
;         [0x12da,0x12dc) [0x13f8,0x13fa) [0x18ad,0x18af) [0x18c7,0x18c9)
;         [0x18d6,0x18d8) [0x18e5,0x18e7) [0x18f3,0x18f5) [0x1915,0x1917)
;         [0x1931,0x1933) [0x1941,0x1943) [0x194f,0x1951) [0x195c,0x1963)
;         [0x1971,0x1977) [0x19a5,0x19ab) [0x19be,0x19c4) [0x19dc,0x19de)
;         [0x19fb,0x19fd) [0x1a05,0x1a0c) [0x1a1a,0x1a20) [0x1a40,0x1a46)
;         [0x1a6a,0x1a6c) [0x1a74,0x1a76) [0x1a7e,0x1a85) [0x1a93,0x1a99)
;         [0x1ab9,0x1abf) [0x1ad7,0x1ad9) [0x1ae5,0x1ae7) [0x1af7,0x1af9)
;         [0x1b01,0x1b03) [0x1b0b,0x1b0d) [0x1b15,0x1b1c) [0x1b2d,0x1b2f)
;         [0x1b3b,0x1b3d) [0x1b49,0x1b4f) [0x1b70,0x1b72) [0x1b7f,0x1b84)
;         [0x1b90,0x1b95) [0x1bad,0x1bba) [0x1bc5,0x1bdb) [0x1be6,0x1be8)
;         [0x1c03,0x1c09) [0x1c13,0x1c19) [0x1c3e,0x1c44) [0x1c64,0x1c66)
;         [0x1c97,0x1c9d) [0x1cc9,0x1ccf) [0x1d0c,0x1d12) [0x1d3d,0x1d43)
;         [0x1d7b,0x1d81) [0x1dad,0x1dba) [0x1dd4,0x1ddc) [0x1e16,0x1e18)
;         [0x1e42,0x1e48) [0x1e82,0x1e88) [0x1ead,0x1eb3) [0x1eca,0x1ed2)
;         [0x1ee1,0x1ee3) [0x1efe,0x1f06) [0x1f28,0x1f33)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 73 fns (1E-class) 7,168 B + 10 runs 830 B = 7,998 checksum-true (both binaries, identical span tables); 258 fixups by-tgt 1:94 11:2 17:3 19:8 20:17 21:22 22:6 25:7 29:2 3:9 30:7 32:11 35:3 36:2 37:3 4:8 8:1 IMP:53; by-stype st3 258; 258 far-call sites.; 53 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 dcfa9a097eb5187eee19aa6fb546a932 fixups 39 span 1243 B
; DEBT CLASSES: st3 -> (1,*) CRT x94, (11,*) x2, (17,*) x3, (19,*) x8, (20,*) x17, (21,*) x22, (22,*) x6, (25,*) x7, (29,*) x2, (3,*) x9, (30,*) x7, (32,*) x11, (35,*) x3, (36,*) x2, (37,*) x3, (8,*) x1, (IMP,*) x53 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op4_* set); IMP:x53 -> @OpIMP umbrellas (IMPORT#0/#1/#2/#3 band, 4 modref, landed, no IMPORT.LIB rows); ; 8 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w9): TASM /ml /t; SEG04C group in both EXE RSPs target-offset order (this chain slots between the SEG03C cells and the shrunk S43PA2B pad (now SEG05C only; ticket 001-exe-w9, the PA2B head shrink); DEF ordinal 4 by first appearance); WORD SEGDEF at the 0x0d1c start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w9, org run 20261024-1400, lane ExeW9. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op17_0a15$qnv:FAR
        EXTRN   @Op1_153a$qnv:FAR
        EXTRN   @Op1_156c$qnv:FAR
        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_15b0$qnv:FAR
        EXTRN   @Op21_15db$qnv:FAR
        EXTRN   @Op21_16a1$qnv:FAR
        EXTRN   @Op21_16cf$qnv:FAR
        EXTRN   @Op21_1745$qnv:FAR
        EXTRN   @Op21_197b$qnv:FAR
        EXTRN   @Op21_19ba$qnv:FAR
        EXTRN   @Op25_0ede$qnv:FAR
        EXTRN   @Op29_0cc1$qnv:FAR

        PUBLIC  @Op4_0e30$qnv
        PUBLIC  @Op4_0e48$qnv

SEG04C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG04C

FN0d1c:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x0d1c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0d20
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d29 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op21_16cf$qnv                 ; 0x0d2e 9a +st3 -> (21,0x16cf) EMITTED
        DB 089h, 046h, 0fch, 0ffh, 076h, 006h          ; 0x0d33
        CALL    FAR PTR @Op21_1745$qnv                 ; 0x0d39 9a +st3 -> (21,0x1745) EMITTED
        DB 083h, 0c4h                                  ; 0x0d3e
        DB 002h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 066h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x0d40
        DB 00ah, 0ffh, 076h, 008h                      ; 0x0d50
        CALL    FAR PTR @Op21_197b$qnv                 ; 0x0d54 9a +st3 -> (21,0x197b) EMITTED
        DB 083h, 0c4h, 00eh                            ; 0x0d59
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0d5c 9a ff ff 00 00 - st3 -> (4,0x0e16) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 089h, 046h, 0fah, 0ffh, 076h, 0fch          ; 0x0d61
        CALL    FAR PTR @Op21_1745$qnv                 ; 0x0d67 9a +st3 -> (21,0x1745) EMITTED
        DB 083h, 0c4h, 002h, 0ffh                      ; 0x0d6c
        DB 076h, 0fah                                  ; 0x0d70
        CALL    FAR PTR @Op21_15db$qnv                 ; 0x0d72 9a +st3 -> (21,0x15db) EMITTED
        DB 083h, 0c4h, 002h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0d77
        DB 0cbh                                        ; 0x0d80
FN0d81:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0d81
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d8d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x0d92
        CALL    FAR PTR @Op21_19ba$qnv                 ; 0x0d98 9a +st3 -> (21,0x19ba) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x0d9d
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0da0
FN0da4:
@Op4_0da4$qnv LABEL BYTE
        PUBLIC @Op4_0da4$qnv
        DB 08ch    ; 0x0da4 (mint @Op4_0da4$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 000h    ; 0x0da5
        DB 001h                                        ; 0x0db0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0db1 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 086h, 0feh, 0feh, 050h, 0ffh, 076h, 014h, 0ffh ; 0x0db6
        DB 076h, 012h                                  ; 0x0dc0
        CALL    FAR PTR @Op25_0ede$qnv                 ; 0x0dc2 9a +st3 -> (25,0x0ede) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 086h, 0feh, 0feh, 050h ; 0x0dc7
        DB 0ffh, 076h, 010h, 066h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0dd0
        DB 00eh, 0e8h, 038h, 0ffh, 083h, 0c4h, 010h    ; 0x0de0; e8 -> 0x0d1c intra-cell
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0de7 9a ff ff 00 00 - st3 -> (4,0x0e16) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 00bh, 0c0h, 075h, 01ah                      ; 0x0dec
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 00eh, 0e8h, 087h, 0ffh, 083h, 0c4h, 004h, 0ffh, 076h, 00ah ; 0x0df0; e8 -> 0x0d81 intra-cell
        DB 0ffh, 076h, 008h, 00eh, 0e8h, 0cfh, 0feh, 083h, 0c4h, 004h ; 0x0e00; e8 -> 0x0cd6 cross-cell
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0e0a 9a ff ff 00 00 - st3 -> (4,0x0e16) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 08dh                                        ; 0x0e0f
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x0e10
FN0e16:
@Op4_0e16$qnv LABEL BYTE
        PUBLIC @Op4_0e16$qnv
        DB 08ch    ; 0x0e16 (mint @Op4_0e16$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h    ; 0x0e17
        DB 033h, 0c0h                                  ; 0x0e20
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e22 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op21_15b0$qnv                 ; 0x0e27 9a +st3 -> (21,0x15b0) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0e2c
FN0e30:
@Op4_0e30$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0e30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e3c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a1h, 062h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x0e41
FN0e48:
@Op4_0e48$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0e48
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0e50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e54 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h, 006h, 0a3h, 062h, 008h, 01fh    ; 0x0e59
        DB 05dh, 04dh, 0cbh                            ; 0x0e60
FN0e63:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0e63
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e70 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 098h, 047h, 0ebh, 029h, 0ffh ; 0x0e75
        DB 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0e80
        CALL    FAR PTR @Op1_153a$qnv                  ; 0x0e8b 9a +st3 -> (1,0x153a) EMITTED
        DB 083h, 0c4h, 008h, 00bh, 0c0h, 075h, 00dh, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh ; 0x0e90
        DB 01fh, 05dh, 04dh, 0cbh, 083h, 046h, 0fah, 043h, 081h, 07eh, 0fah, 0d4h, 04ch, 072h, 0d0h, 033h ; 0x0ea0
        DB 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0eb0
FN0eba:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x0eba
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h    ; 0x0ec0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ec7 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh                      ; 0x0ecc
        DB 076h, 006h, 00eh, 0e8h, 08dh, 0ffh, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x0ed0; e8 -> 0x0e63 intra-cell
        DB 083h, 07eh, 0fah, 000h, 074h, 00ah, 0c4h, 05eh, 0fah, 026h, 0ffh, 047h, 041h, 0e9h, 081h, 000h ; 0x0ee0
        DB 01eh, 068h, 07ah, 008h, 00eh, 0e8h, 06bh, 0ffh, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h ; 0x0ef0; e8 -> 0x0e63 intra-cell
        DB 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 069h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h ; 0x0f00
        DB 0fch, 0ffh, 076h, 0fah                      ; 0x0f10
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x0f14 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 0fah, 026h    ; 0x0f19
        DB 0c7h, 047h, 041h, 001h, 000h                ; 0x0f20
        CALL    FAR PTR @Op21_16cf$qnv                 ; 0x0f25 9a +st3 -> (21,0x16cf) EMITTED
        DB 089h, 046h, 0f8h, 06ah, 001h, 06ah          ; 0x0f2a
        DB 002h, 0ffh, 076h, 008h, 0ffh, 076h, 006h    ; 0x0f30
        CALL    FAR PTR @Op17_0a15$qnv                 ; 0x0f37 9a +st3 -> (17,0x0a15) EMITTED
        DB 083h, 0c4h, 008h, 0c4h                      ; 0x0f3c
        DB 05eh, 0fah, 026h, 089h, 047h, 03fh, 0ffh, 076h, 0f8h ; 0x0f40
        CALL    FAR PTR @Op21_1745$qnv                 ; 0x0f49 9a +st3 -> (21,0x1745) EMITTED
        DB 083h, 0c4h                                  ; 0x0f4e
        DB 002h, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 03fh, 0ffh, 075h, 016h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x0f50
        DB 0fah                                        ; 0x0f60
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0f61 9a ff ff 00 00 - st3 -> (4,0x0f7e) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 004h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h ; 0x0f66
        DB 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0f70
FN0f7e:
        DB 08ch, 0d0h                                  ; 0x0f7e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0f80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f8a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h                                        ; 0x0f8f
        DB 05eh, 006h, 026h, 083h, 07fh, 041h, 000h, 07fh, 019h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 041h ; 0x0f90
        DB 01eh, 068h, 09dh, 008h, 01eh, 068h, 07bh, 008h ; 0x0fa0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x0fa8 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah                            ; 0x0fad
        DB 0ebh, 044h, 0c4h, 05eh, 006h, 026h, 0ffh, 04fh, 041h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 041h ; 0x0fb0
        DB 000h, 075h, 033h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 03fh, 0ffh, 074h, 022h ; 0x0fc0
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0fcd 9a +st3 -> (29,0x0cc1) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 03fh    ; 0x0fd2
        CALL    FAR PTR @Op21_16a1$qnv                 ; 0x0fd9 9a +st3 -> (21,0x16a1) EMITTED
        DB 083h, 0c4h                                  ; 0x0fde
        DB 002h                                        ; 0x0fe0
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0fe1 9a +st3 -> (29,0x0cc1) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 03fh, 0ffh, 0ffh, 0c4h ; 0x0fe6
        DB 05eh, 006h, 026h, 0c6h, 007h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x0ff0
FN0ffa:
@Op4_0ffa$qnv LABEL BYTE
        PUBLIC @Op4_0ffa$qnv
        DB 08ch    ; 0x0ffa (mint @Op4_0ffa$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh    ; 0x0ffb
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1006 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 056h                ; 0x100b
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 056h, 066h, 0ffh, 076h, 006h ; 0x1010
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x101e 9a ff ff 00 00 - st3 -> (4,0x102b) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 00eh, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x1023
FN102b:
@Op4_102b$qnv LABEL BYTE
        PUBLIC @Op4_102b$qnv
        DB 08ch    ; 0x102b (mint @Op4_102b$qnv)
        DB 0d0h, 090h, 045h, 055h    ; 0x102c
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; 0x1030
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1038 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh                            ; 0x103d
        DB 00eh, 000h, 075h, 01ah, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 06ah, 016h ; 0x1040
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x104e 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0ebh, 048h, 0ffh, 076h ; 0x1053
        DB 010h, 0ffh, 076h, 00eh, 00eh, 0e8h, 052h, 0feh, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h ; 0x1060; e8 -> 0x0eba intra-cell
        DB 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 00ah, 066h, 0c7h, 046h, 0f6h, 000h, 000h, 000h, 000h ; 0x1070
        DB 0ebh, 024h, 06ah, 016h                      ; 0x1080
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x1084 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h    ; 0x1089
        DB 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 075h, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh ; 0x1090
        DB 0e8h, 0dbh, 0feh, 083h, 0c4h, 004h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 078h, 08ch, 05eh, 0f4h ; 0x10a0; e8 -> 0x0f7e intra-cell
        DB 0c7h, 046h, 0f2h, 064h, 008h, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 047h, 004h, 066h, 089h, 046h ; 0x10b0
        DB 0eeh, 0c4h, 05eh, 0f2h, 066h, 08bh, 046h, 0f6h, 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 0eeh ; 0x10c0
        DB 066h, 08bh, 046h, 0f6h, 066h, 026h, 089h, 007h, 0c4h, 05eh, 0f6h, 066h, 08bh, 046h, 0f2h, 066h ; 0x10d0
        DB 026h, 089h, 007h, 0c4h, 05eh, 0f6h, 066h, 08bh, 046h, 0eeh, 066h, 026h, 089h, 047h, 004h, 0c4h ; 0x10e0
        DB 05eh, 0f6h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 0f6h, 066h, 08bh ; 0x10f0
        DB 046h, 006h, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 0f6h, 08bh, 046h, 00ah, 026h, 089h, 047h ; 0x1100
        DB 010h, 0c4h, 05eh, 0f6h, 08bh, 046h, 00ch, 026h, 089h, 047h, 012h, 0c4h, 05eh, 0f6h, 08bh, 046h ; 0x1110
        DB 012h, 026h, 089h, 047h, 014h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x1120
        DB 04dh, 0cbh                                  ; 0x1130
FN1132:
@Op4_1132$qnv LABEL BYTE
        PUBLIC @Op4_1132$qnv
        DB 08ch    ; 0x1132 (mint @Op4_1132$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h    ; 0x1133
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x113f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 0c4h ; 0x1144
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 066h, 08bh ; 0x1150
        DB 046h, 0fah, 066h, 026h, 089h, 007h, 0c4h, 05eh, 0fah, 066h, 08bh, 046h, 0f6h, 066h, 026h, 089h ; 0x1160
        DB 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 012h, 0c4h, 05eh, 006h ; 0x1170
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 00eh, 0e8h, 0f2h, 0fdh, 083h, 0c4h, 004h, 0ffh ; 0x1180; e8 -> 0x0f7e intra-cell
        DB 076h, 008h, 0ffh, 076h, 006h                ; 0x1190
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x1195 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh          ; 0x119a
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x11a0
FN11a4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x11a4
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x11b0 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 009h, 066h, 083h, 07eh, 00ah ; 0x11b5
        DB 000h, 075h, 002h, 0ebh, 026h, 066h, 083h, 07eh, 006h, 000h, 074h, 025h, 066h, 083h, 07eh, 00ah ; 0x11c0
        DB 000h, 074h, 01eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x11d0
        CALL    FAR PTR @Op1_153a$qnv                  ; 0x11df 9a +st3 -> (1,0x153a) EMITTED
        DB 083h, 0c4h, 008h, 00bh, 0c0h, 075h, 006h, 0b0h, 001h, 01fh, 05dh, 04dh ; 0x11e4
        DB 0cbh, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh    ; 0x11f0

SEG04C  ENDS
        END
