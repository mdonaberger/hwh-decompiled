; UC511F3E.ASM - UNLOCK.EXE ord-4 cell [0x1c51,0x1f3e) (749 B of 7998; seg 4 gid 0x1018, census).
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
; zone md5 dfbcfcb884164d6da93035b463d2892c fixups 25 span 749 B
; DEBT CLASSES: st3 -> (1,*) CRT x94, (11,*) x2, (17,*) x3, (19,*) x8, (20,*) x17, (21,*) x22, (22,*) x6, (25,*) x7, (29,*) x2, (3,*) x9, (30,*) x7, (32,*) x11, (35,*) x3, (36,*) x2, (37,*) x3, (8,*) x1, (IMP,*) x53 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op4_* set); IMP:x53 -> @OpIMP umbrellas (IMPORT#0/#1/#2/#3 band, 4 modref, landed, no IMPORT.LIB rows); ; 8 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w9): TASM /ml /t; SEG04C group in both EXE RSPs target-offset order (this chain slots between the SEG03C cells and the shrunk S43PA2B pad (now SEG05C only; ticket 001-exe-w9, the PA2B head shrink); DEF ordinal 4 by first appearance); BYTE SEGDEF at the 0x1c51 start; mints 1 (the EXT43 @Op4_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w9, org run 20261024-1400, lane ExeW9. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op17_065d$qnv:FAR
        EXTRN   @Op19_0000$qnv:FAR
        EXTRN   @Op19_003a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op20_1060$qnv:FAR
        EXTRN   @Op21_0000$qnv:FAR
        EXTRN   @Op30_061e$qnv:FAR
        EXTRN   @Op36_0cc8$qnv:FAR

        PUBLIC  @Op4_1c51$qnv

SEG04C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG04C

FN1c51:
@Op4_1c51$qnv:                          ; = FN1C51 (the SEG04C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1c51
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c5d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 01eh, 0d4h, 04ch, 026h, 0c4h, 01fh, 08bh, 046h, 006h, 0c1h, 0e0h, 002h, 003h ; 0x1c62
        DB 0d8h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h ; 0x1c70
        CALL    FAR PTR @Op17_065d$qnv                 ; 0x1c78 9a +st3 -> (17,0x065d) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x1c7d
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1c80
FN1c84:
@Op4_1c84$qnv LABEL BYTE
        PUBLIC @Op4_1c84$qnv
        DB 08ch    ; 0x1c84 (mint @Op4_1c84$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1c85
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c90 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 036h, 004h, 05ah, 0ffh, 036h, 002h, 05ah, 0ffh, 076h, 006h ; 0x1c95
        CALL    FAR PTR @Op30_061e$qnv                 ; 0x1ca0 9a +st3 -> (30,0x061e) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 05eh, 008h, 08eh, 0c2h, 093h, 026h, 089h ; 0x1ca5
        DB 047h, 010h, 01fh, 05dh, 04dh, 0cbh          ; 0x1cb0
FN1cb6:
@Op4_1cb6$qnv LABEL BYTE
        PUBLIC @Op4_1cb6$qnv
        DB 08ch    ; 0x1cb6 (mint @Op4_1cb6$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h    ; 0x1cb7
        DB 033h, 0c0h                                  ; 0x1cc0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1cc2 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 036h, 004h, 05ah, 0ffh, 036h, 002h, 05ah, 0ffh ; 0x1cc7
        DB 076h, 006h                                  ; 0x1cd0
        CALL    FAR PTR @Op30_061e$qnv                 ; 0x1cd2 9a +st3 -> (30,0x061e) EMITTED
        DB 083h, 0c4h, 006h, 066h, 08bh, 05eh, 008h, 08eh, 0c2h ; 0x1cd7
        DB 066h, 093h, 066h, 026h, 089h, 047h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x1ce0
FN1ceb:
@Op4_1ceb$qnv LABEL BYTE
        PUBLIC @Op4_1ceb$qnv
        DB 08ch    ; 0x1ceb (mint @Op4_1ceb$qnv)
        DB 0d0h, 090h, 045h, 055h    ; 0x1cec
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1cf0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1cf7 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ah, 0ffh                      ; 0x1cfc
        DB 076h, 008h, 00eh, 0e8h, 01fh, 0ffh, 083h, 0c4h, 004h, 050h, 0ffh, 036h, 004h, 05ah, 0ffh, 036h ; 0x1d00; e8 -> 0x1c25 cross-cell
        DB 002h, 05ah, 0ffh, 076h, 006h                ; 0x1d10
        CALL    FAR PTR @Op30_061e$qnv                 ; 0x1d15 9a +st3 -> (30,0x061e) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 0d8h, 08eh          ; 0x1d1a
        DB 0c2h, 058h, 026h, 089h, 047h, 00eh, 01fh, 05dh, 04dh, 0cbh ; 0x1d20
FN1d2a:
@Op4_1d2a$qnv LABEL BYTE
        PUBLIC @Op4_1d2a$qnv
        DB 08ch    ; 0x1d2a (mint @Op4_1d2a$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh    ; 0x1d2b
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1d30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1d36 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 036h, 004h, 05ah, 0ffh                ; 0x1d3b
        DB 036h, 002h, 05ah, 0ffh, 076h, 006h          ; 0x1d40
        CALL    FAR PTR @Op30_061e$qnv                 ; 0x1d46 9a +st3 -> (30,0x061e) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 0d8h                ; 0x1d4b
        DB 08eh, 0c2h, 026h, 08bh, 047h, 00eh, 01fh, 05dh, 04dh, 0cbh ; 0x1d50
FN1d5a:
@Op4_1d5a$qnv LABEL BYTE
        PUBLIC @Op4_1d5a$qnv
        DB 08ch    ; 0x1d5a (mint @Op4_1d5a$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh    ; 0x1d5b
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1d60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1d66 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ah, 0ffh, 076h                ; 0x1d6b
        DB 008h, 00eh, 0e8h, 0b0h, 0feh, 083h, 0c4h, 004h, 050h, 0ffh, 036h, 004h, 05ah, 0ffh, 036h, 002h ; 0x1d70; e8 -> 0x1c25 cross-cell
        DB 05ah, 0ffh, 076h, 006h                      ; 0x1d80
        CALL    FAR PTR @Op30_061e$qnv                 ; 0x1d84 9a +st3 -> (30,0x061e) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 0d8h, 08eh, 0c2h    ; 0x1d89
        DB 058h, 026h, 089h, 047h, 012h, 01fh, 05dh, 04dh, 0cbh ; 0x1d90
FN1d99:
@Op4_1d99$qnv LABEL BYTE
        PUBLIC @Op4_1d99$qnv
        DB 08ch    ; 0x1d99 (mint @Op4_1d99$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1d9a
        DB 01eh, 08eh, 0d8h, 0b8h, 008h, 000h          ; 0x1da0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1da6 9a +st3 -> (1,0x41cb) EMITTED
        DB 083h, 03eh, 006h, 05ah, 004h                ; 0x1dab
        DB 07dh, 074h, 0ffh, 036h, 004h, 05ah, 0ffh, 036h, 002h, 05ah, 0ffh, 076h, 006h ; 0x1db0
        CALL    FAR PTR @Op30_061e$qnv                 ; 0x1dbd 9a +st3 -> (30,0x061e) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c6h ; 0x1dc2
        DB 047h, 014h, 001h, 0a1h, 006h, 05ah, 0c1h, 0e0h, 003h, 005h, 008h, 05ah, 08ch, 05eh, 0f8h, 089h ; 0x1dd0
        DB 046h, 0f6h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 002h, 026h ; 0x1de0
        DB 08bh, 007h, 005h, 002h, 000h, 026h, 0ffh, 077h, 002h, 050h, 0b9h, 008h, 000h ; 0x1df0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x1dfd 9a +st3 -> (1,0x480f) EMITTED
        DB 06ah, 0feh, 06ah, 0feh, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x1e02
        CALL    FAR PTR @Op36_0cc8$qnv                 ; 0x1e0c 9a +st3 -> (36,0x0cc8) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 006h, 006h, 05ah, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x1e11
        CALL    FAR PTR @Op21_0000$qnv                 ; 0x1e1e 9a +st3 -> (21,0x0000) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1e23
FN1e2d:
@Op4_1e2d$qnv LABEL BYTE
        PUBLIC @Op4_1e2d$qnv
        DB 08ch    ; 0x1e2d (mint @Op4_1e2d$qnv)
        DB 0d0h, 090h    ; 0x1e2e
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 012h, 000h ; 0x1e30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1e3a 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x1e3f
        DB 0ffh, 036h, 004h, 05ah, 0ffh, 036h, 002h, 05ah, 0ffh, 076h, 006h ; 0x1e40
        CALL    FAR PTR @Op30_061e$qnv                 ; 0x1e4b 9a +st3 -> (30,0x061e) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c6h, 047h, 014h ; 0x1e50
        DB 000h, 08dh, 046h, 0f2h, 016h, 050h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 002h, 026h, 08bh, 007h ; 0x1e60
        DB 005h, 002h, 000h, 026h, 0ffh, 077h, 002h, 050h, 0b9h, 008h, 000h ; 0x1e70
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x1e7b 9a +st3 -> (1,0x480f) EMITTED
        DB 0ffh, 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h, 016h, 08dh, 046h, 0ech, 050h ; 0x1e80
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x1e8d 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 0feh, 06ah, 0feh, 016h, 08dh, 046h, 0f2h, 050h ; 0x1e92
        CALL    FAR PTR @Op36_0cc8$qnv                 ; 0x1e9e 9a +st3 -> (36,0x0cc8) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0f2h, 050h, 0ffh, 036h, 08eh, 00dh, 0ffh ; 0x1ea3
        DB 036h, 08ch, 00dh                            ; 0x1eb0
        CALL    FAR PTR @Op20_1060$qnv                 ; 0x1eb3 9a +st3 -> (20,0x1060) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0ech, 050h ; 0x1eb8
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x1ec0 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h, 0c7h, 006h, 006h, 05ah, 000h, 000h, 0c4h, 01eh ; 0x1ec5
        DB 002h, 05ah, 026h, 08bh, 007h, 048h, 08bh, 0f0h, 0ebh, 051h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h ; 0x1ed0
        DB 01eh, 002h, 05ah, 003h, 0d8h, 026h, 08bh, 047h, 004h, 026h, 08bh, 057h, 002h, 089h, 046h, 0fch ; 0x1ee0
        DB 089h, 056h, 0fah, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 014h, 000h, 074h, 02dh, 0a1h, 006h, 05ah ; 0x1ef0
        DB 0c1h, 0e0h, 003h, 005h, 008h, 05ah, 01eh, 050h, 01eh, 050h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh ; 0x1f00
        DB 002h, 026h, 08bh, 007h, 005h, 002h, 000h, 026h, 0ffh, 077h, 002h, 050h, 0b9h, 008h, 000h ; 0x1f10
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x1f1f 9a +st3 -> (1,0x480f) EMITTED
        DB 058h, 05ah, 0ffh, 006h, 006h, 05ah, 04eh, 00bh, 0f6h, 07ch, 007h, 083h ; 0x1f24
        DB 03eh, 006h, 05ah, 005h, 07ch, 0a4h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1f30

SEG04C  ENDS
        END
