; U0979D1C.ASM - UNLOCK.EXE ord-4 cell [0x0979,0x0d1c) (931 B of 7998; seg 4 gid 0x1018, census).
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
; zone md5 aae32080eac1ea92024f0ea963ddf7b1 fixups 49 span 931 B
; DEBT CLASSES: st3 -> (1,*) CRT x94, (11,*) x2, (17,*) x3, (19,*) x8, (20,*) x17, (21,*) x22, (22,*) x6, (25,*) x7, (29,*) x2, (3,*) x9, (30,*) x7, (32,*) x11, (35,*) x3, (36,*) x2, (37,*) x3, (8,*) x1, (IMP,*) x53 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op4_* set); IMP:x53 -> @OpIMP umbrellas (IMPORT#0/#1/#2/#3 band, 4 modref, landed, no IMPORT.LIB rows); ; 8 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w9): TASM /ml /t; SEG04C group in both EXE RSPs target-offset order (this chain slots between the SEG03C cells and the shrunk S43PA2B pad (now SEG05C only; ticket 001-exe-w9, the PA2B head shrink); DEF ordinal 4 by first appearance); BYTE SEGDEF at the 0x0979 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w9, org run 20261024-1400, lane ExeW9. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).
; DEAD-TILE SPLIT: this cell STARTS at a split-law point (the oversized fn continues from 0x0979; DB-verbatim).

        .286

        EXTRN   @Op19_0000$qnv:FAR
        EXTRN   @Op19_003a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_4831$qnv:FAR
        EXTRN   @Op20_0b82$qnv:FAR
        EXTRN   @Op20_0be7$qnv:FAR
        EXTRN   @Op20_0c79$qnv:FAR
        EXTRN   @Op20_0c95$qnv:FAR
        EXTRN   @Op20_0cb1$qnv:FAR
        EXTRN   @Op20_0ced$qnv:FAR
        EXTRN   @Op20_0d75$qnv:FAR
        EXTRN   @Op20_0f34$qnv:FAR
        EXTRN   @Op20_19ce$qnv:FAR
        EXTRN   @Op21_15db$qnv:FAR
        EXTRN   @Op21_1609$qnv:FAR
        EXTRN   @Op21_16a1$qnv:FAR
        EXTRN   @Op21_1c7d$qnv:FAR
        EXTRN   @Op21_1caf$qnv:FAR
        EXTRN   @Op3_0d23$qnv:FAR
        EXTRN   @Op3_107a$qnv:FAR
        EXTRN   @Op3_2360$qnv:FAR
        EXTRN   @Op3_255c$qnv:FAR
        EXTRN   @Op3_2584$qnv:FAR
        EXTRN   @Op3_2a91$qnv:FAR
        EXTRN   @OpIMP_0001$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

SEG04C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG04C

        DB 000h, 000h                                  ; 0x0979
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x097b 9a +st3 -> IMPORT#3:173 EMITTED
        DB 050h                                        ; 0x0980
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0981 9a +st3 -> IMPORT#3:69 EMITTED
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eah ; 0x0986
        DB 050h, 0ffh, 05eh, 006h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x0990
        DB 033h, 0c0h, 088h, 046h, 0d3h, 0ffh, 076h, 0f8h ; 0x09a0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x09a8 9a +st3 -> IMPORT#3:69 EMITTED
        DB 080h, 03eh, 072h                            ; 0x09ad
        DB 047h, 000h, 074h, 07ah, 0ffh, 076h, 0dch, 0ffh, 076h, 0dah ; 0x09b0
        CALL    FAR PTR @Op20_0c95$qnv                 ; 0x09ba 9a +st3 -> (20,0x0c95) EMITTED
        DB 083h                                        ; 0x09bf
        DB 0c4h, 004h, 089h, 046h, 0f2h, 0ffh, 076h, 0dch, 0ffh, 076h, 0dah ; 0x09c0
        CALL    FAR PTR @Op20_0cb1$qnv                 ; 0x09cb 9a +st3 -> (20,0x0cb1) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x09d0
        CALL    FAR PTR @Op3_107a$qnv                  ; 0x09d3 9a +st3 -> (3,0x107a) EMITTED
        DB 089h, 046h, 0d6h, 0ffh, 076h, 0d6h, 0ffh, 076h ; 0x09d8
        DB 0f2h                                        ; 0x09e0
        CALL    FAR PTR @Op3_0d23$qnv                  ; 0x09e1 9a +st3 -> (3,0x0d23) EMITTED
        DB 083h, 0c4h, 004h, 089h, 046h, 0d8h, 0ffh, 076h, 0dch, 0ffh ; 0x09e6
        DB 076h, 0dah                                  ; 0x09f0
        CALL    FAR PTR @Op20_0ced$qnv                 ; 0x09f2 9a +st3 -> (20,0x0ced) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0f6h, 075h, 030h, 016h, 08dh ; 0x09f7
        DB 046h, 0c1h, 050h, 066h, 068h, 020h, 000h, 0cch, 000h, 016h, 08dh, 046h, 0c2h, 050h, 016h, 08dh ; 0x0a00
        DB 046h, 0c6h, 050h, 016h, 08dh, 046h, 0cah, 050h, 06ah, 000h, 06ah, 000h, 06ah, 001h, 0ffh, 076h ; 0x0a10
        DB 0d4h, 0ffh, 076h, 0d8h                      ; 0x0a20
        CALL    FAR PTR @Op3_2360$qnv                  ; 0x0a24 9a +st3 -> (3,0x2360) EMITTED
        DB 083h, 0c4h, 01eh, 08bh, 0f0h, 016h, 08dh    ; 0x0a29
        DB 046h, 0deh, 050h                            ; 0x0a30
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x0a33 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h, 066h, 083h, 07eh, 00ah, 000h ; 0x0a38
        DB 074h, 03ah, 06ah, 000h, 066h, 068h, 002h, 07fh, 000h, 000h ; 0x0a40
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0a4a 9a +st3 -> IMPORT#3:173 EMITTED
        DB 050h                                        ; 0x0a4f
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0a50 9a +st3 -> IMPORT#3:69 EMITTED
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eah, 050h ; 0x0a55
        DB 0ffh, 05eh, 00ah, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h ; 0x0a60
        DB 0c0h, 088h, 046h, 0d3h, 0ffh, 076h, 0f8h    ; 0x0a70
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0a77 9a +st3 -> IMPORT#3:69 EMITTED
        DB 080h, 03eh, 072h, 047h                      ; 0x0a7c
        DB 000h, 00fh, 084h, 0cbh, 000h, 00bh, 0f6h, 075h, 015h, 08ah, 046h, 0c1h, 050h, 0ffh, 076h, 0d4h ; 0x0a80
        CALL    FAR PTR @Op3_255c$qnv                  ; 0x0a90 9a +st3 -> (3,0x255c) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0f0h, 0c6h, 046h, 0d2h, 000h, 0ffh, 076h ; 0x0a95
        DB 0d8h                                        ; 0x0aa0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0aa1 9a +st3 -> IMPORT#1:69 EMITTED
        DB 0ffh, 076h, 0dch, 0ffh, 076h, 0dah          ; 0x0aa6
        CALL    FAR PTR @Op20_0be7$qnv                 ; 0x0aac 9a +st3 -> (20,0x0be7) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h ; 0x0ab1
        CALL    FAR PTR @Op20_0f34$qnv                 ; 0x0abc 9a +st3 -> (20,0x0f34) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 0f6h, 06ah, 00eh ; 0x0ac1
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0acb 9a +st3 -> IMPORT#1:80 EMITTED
        DB 050h, 0ffh, 076h, 0f6h, 06ah, 00ch          ; 0x0ad0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0ad6 9a +st3 -> IMPORT#1:80 EMITTED
        DB 08bh, 0d0h, 058h, 0f7h, 0eah                ; 0x0adb
        DB 050h, 08dh, 046h, 0eah, 08ch, 0d2h, 0b9h, 008h, 000h ; 0x0ae0
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x0ae9 9a +st3 -> (1,0x4831) EMITTED
        CALL    FAR PTR @Op20_0b82$qnv                 ; 0x0aee 9a +st3 -> (20,0x0b82) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0dch, 089h, 046h, 0dah, 066h, 083h, 07eh, 0dah ; 0x0af3
        DB 000h, 075h, 00ch, 0b8h, 0feh, 0ffh, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh ; 0x0b00
        DB 076h, 0dch, 0ffh, 076h, 0dah, 016h, 08dh, 046h, 0deh, 050h ; 0x0b10
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x0b1a 9a +st3 -> (19,0x0000) EMITTED
        DB 083h                                        ; 0x0b1f
        DB 0c4h, 008h, 016h, 08dh, 046h, 0eah, 050h    ; 0x0b20
        CALL    FAR PTR @Op20_19ce$qnv                 ; 0x0b27 9a +st3 -> (20,0x19ce) EMITTED
        DB 083h, 0c4h, 004h, 0ffh                      ; 0x0b2c
        DB 076h, 0dch, 0ffh, 076h, 0dah                ; 0x0b30
        CALL    FAR PTR @Op20_0c79$qnv                 ; 0x0b35 9a +st3 -> (20,0x0c79) EMITTED
        DB 083h, 0c4h, 004h, 089h, 046h, 0f4h          ; 0x0b3a
        DB 0ffh, 076h, 0f4h, 06ah, 00eh                ; 0x0b40
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0b45 9a +st3 -> IMPORT#1:87 EMITTED
        DB 050h                                        ; 0x0b4a
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0b4b 9a +st3 -> IMPORT#1:45 EMITTED
        DB 080h, 07eh, 0d3h, 000h, 075h, 011h, 03bh, 03eh, 056h, 004h, 07fh, 00bh ; 0x0b50
        CALL    FAR PTR @Op3_2a91$qnv                  ; 0x0b5c 9a +st3 -> (3,0x2a91) EMITTED
        DB 00bh, 0c0h, 00fh, 084h, 0b4h, 0fdh, 0ffh, 076h, 0d4h, 0ffh, 076h, 0fah, 0ffh, 076h, 0d8h ; 0x0b61
        CALL    FAR PTR @Op3_2584$qnv                  ; 0x0b70 9a +st3 -> (3,0x2584) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 0f0h, 016h, 08dh, 046h, 0deh, 050h ; 0x0b75
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x0b7f 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0dch, 0ffh, 076h, 0dah ; 0x0b84
        CALL    FAR PTR @Op20_0be7$qnv                 ; 0x0b8d 9a +st3 -> (20,0x0be7) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 036h, 096h, 047h, 0ffh, 076h, 0f6h ; 0x0b92
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0b9c 9a +st3 -> IMPORT#3:68 EMITTED
        DB 0ffh, 076h, 0fah                            ; 0x0ba1
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0ba4 9a +st3 -> IMPORT#1:68 EMITTED
        DB 016h, 08dh, 046h, 0e4h, 050h                ; 0x0ba9
        CALL    FAR PTR @Op20_0d75$qnv                 ; 0x0bae 9a +st3 -> (20,0x0d75) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0d6h          ; 0x0bb3
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0bb9 9a +st3 -> IMPORT#1:69 EMITTED
        DB 0ebh, 007h                                  ; 0x0bbe
        DB 0ebh, 005h, 0c7h, 046h, 0fch, 0ffh, 0ffh, 0ffh, 076h, 0f8h ; 0x0bc0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0bca 9a +st3 -> IMPORT#3:69 EMITTED
        DB 08bh                                        ; 0x0bcf
        DB 046h, 0fch, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0bd0
FN0bdb:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x0bdb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0be0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0be7 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0bec
FN0bf0:
@Op4_0bf0$qnv LABEL BYTE
        PUBLIC @Op4_0bf0$qnv
        DB 08ch    ; 0x0bf0 (mint @Op4_0bf0$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0bf1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0bfc 9a +st3 -> (1,0x41cb) EMITTED
        DB 00eh, 0e8h, 0c4h, 0f6h, 0c4h, 05eh, 006h, 026h, 0c7h, 007h, 048h, 000h, 0c4h, 05eh, 006h ; 0x0c01; e8 -> 0x02c9 cross-cell
        DB 026h, 0c7h, 047h, 002h, 048h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 004h, 000h, 000h, 066h ; 0x0c10
        DB 00fh, 0bfh, 006h, 08ch, 047h, 066h, 06bh, 0c0h, 048h, 066h, 00fh, 0bfh, 01eh, 088h, 047h, 066h ; 0x0c20
        DB 099h, 066h, 0f7h, 0fbh, 0c4h, 05eh, 006h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x0c30
        DB 047h, 006h, 000h, 000h, 066h, 00fh, 0bfh, 006h, 08ah, 047h, 066h, 06bh, 0c0h, 048h, 066h, 00fh ; 0x0c40
        DB 0bfh, 01eh, 086h, 047h, 066h, 099h, 066h, 0f7h, 0fbh, 0c4h, 05eh, 006h, 026h, 089h, 047h, 00ah ; 0x0c50
        DB 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh          ; 0x0c60
FN0c66:
@Op4_0c66$qnv LABEL BYTE
        PUBLIC @Op4_0c66$qnv
        DB 08ch    ; 0x0c66 (mint @Op4_0c66$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h    ; 0x0c67
        DB 033h, 0c0h                                  ; 0x0c70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c72 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 0d5h                                  ; 0x0c77
        CALL    FAR PTR @Op21_15db$qnv                 ; 0x0c79 9a +st3 -> (21,0x15db) EMITTED
        DB 083h, 0c4h                                  ; 0x0c7e
        DB 002h                                        ; 0x0c80
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0c81 9a ff ff 00 00 - st3 -> (4,0x0e16) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0c86
FN0c8a:
@Op4_0c8a$qnv LABEL BYTE
        PUBLIC @Op4_0c8a$qnv
        DB 08ch    ; 0x0c8a (mint @Op4_0c8a$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh    ; 0x0c8b
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0c90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c96 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah, 046h, 00ah, 050h, 0ffh                ; 0x0c9b
        DB 076h, 008h, 0ffh, 076h, 006h                ; 0x0ca0
        CALL    FAR PTR @Op21_1609$qnv                 ; 0x0ca5 9a +st3 -> (21,0x1609) EMITTED
        DB 083h, 0c4h, 006h, 01fh, 05dh, 04dh          ; 0x0caa
        DB 0cbh                                        ; 0x0cb0
FN0cb1:
@Op4_0cb1$qnv LABEL BYTE
        PUBLIC @Op4_0cb1$qnv
        DB 08ch    ; 0x0cb1 (mint @Op4_0cb1$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0cb2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0cbd 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h                            ; 0x0cc2
        CALL    FAR PTR @Op21_16a1$qnv                 ; 0x0cc5 9a +st3 -> (21,0x16a1) EMITTED
        DB 083h, 0c4h, 002h                            ; 0x0cca
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0ccd 9a ff ff 00 00 - st3 -> (4,0x0e16) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0cd2
FN0cd6:
@Op4_0cd6$qnv LABEL BYTE
        PUBLIC @Op4_0cd6$qnv
        DB 08ch    ; 0x0cd6 (mint @Op4_0cd6$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h    ; 0x0cd7
        DB 033h, 0c0h                                  ; 0x0ce0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ce2 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x0ce7
        CALL    FAR PTR @Op21_1c7d$qnv                 ; 0x0ced 9a +st3 -> (21,0x1c7d) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x0cf2
FN0cf9:
@Op4_0cf9$qnv LABEL BYTE
        PUBLIC @Op4_0cf9$qnv
        DB 08ch    ; 0x0cf9 (mint @Op4_0cf9$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0cfa
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0d00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d05 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x0d0a
        CALL    FAR PTR @Op21_1caf$qnv                 ; 0x0d10 9a +st3 -> (21,0x1caf) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x0d15

SEG04C  ENDS
        END
