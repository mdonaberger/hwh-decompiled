; U78F1C51.ASM - UNLOCK.EXE ord-4 cell [0x178f,0x1c51) (1218 B of 7998; seg 4 gid 0x1018, census).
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
; zone md5 2dff352e635d6007e5bf9dd9b4cca763 fixups 38 span 1218 B
; DEBT CLASSES: st3 -> (1,*) CRT x94, (11,*) x2, (17,*) x3, (19,*) x8, (20,*) x17, (21,*) x22, (22,*) x6, (25,*) x7, (29,*) x2, (3,*) x9, (30,*) x7, (32,*) x11, (35,*) x3, (36,*) x2, (37,*) x3, (8,*) x1, (IMP,*) x53 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op4_* set); IMP:x53 -> @OpIMP umbrellas (IMPORT#0/#1/#2/#3 band, 4 modref, landed, no IMPORT.LIB rows); ; 8 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w9): TASM /ml /t; SEG04C group in both EXE RSPs target-offset order (this chain slots between the SEG03C cells and the shrunk S43PA2B pad (now SEG05C only; ticket 001-exe-w9, the PA2B head shrink); DEF ordinal 4 by first appearance); BYTE SEGDEF at the 0x178f start; mints 1 (the EXT43 @Op4_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w9, org run 20261024-1400, lane ExeW9. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op17_063e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op22_04ae$qnv:FAR
        EXTRN   @Op22_054e$qnv:FAR
        EXTRN   @Op22_060b$qnv:FAR
        EXTRN   @Op22_06c8$qnv:FAR
        EXTRN   @Op32_0021$qnv:FAR
        EXTRN   @Op32_0088$qnv:FAR
        EXTRN   @Op32_00f1$qnv:FAR
        EXTRN   @Op32_01ec$qnv:FAR
        EXTRN   @Op32_02b6$qnv:FAR
        EXTRN   @Op32_0324$qnv:FAR
        EXTRN   @Op35_189d$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR

        PUBLIC  @Op4_1888$qnv
        PUBLIC  @Op4_1b5d$qnv
        PUBLIC  @Op4_1b99$qnv
        PUBLIC  @Op4_1bf0$qnv

SEG04C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG04C

FN178f:
@Op4_178f$qnv LABEL BYTE
        PUBLIC @Op4_178f$qnv
        DB 08ch    ; 0x178f (mint @Op4_178f$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1790
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x179b 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 083h, 0c0h, 010h, 066h, 050h ; 0x17a0
        CALL    FAR PTR @Op22_054e$qnv                 ; 0x17aa 9a +st3 -> (22,0x054e) EMITTED
        DB 083h                                        ; 0x17af
        DB 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh          ; 0x17b0
FN17b6:
@Op4_17b6$qnv LABEL BYTE
        PUBLIC @Op4_17b6$qnv
        DB 08ch    ; 0x17b6 (mint @Op4_17b6$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h    ; 0x17b7
        DB 033h, 0c0h                                  ; 0x17c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x17c2 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 083h, 0c0h, 010h, 066h ; 0x17c7
        DB 050h                                        ; 0x17d0
        CALL    FAR PTR @Op22_060b$qnv                 ; 0x17d1 9a +st3 -> (22,0x060b) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x17d6
FN17dd:
@Op4_17dd$qnv LABEL BYTE
        PUBLIC @Op4_17dd$qnv
        DB 08ch    ; 0x17dd (mint @Op4_17dd$qnv)
        DB 0d0h, 090h    ; 0x17de
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x17e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x17e9 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h                                  ; 0x17ee
        DB 008h, 0ffh, 076h, 006h                      ; 0x17f0
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x17f4 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x17f9
FN1800:
@Op4_1800$qnv LABEL BYTE
        PUBLIC @Op4_1800$qnv
        DB 08ch    ; 0x1800 (mint @Op4_1800$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1801
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x180c 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 006h                      ; 0x1811
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x1815 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh          ; 0x181a
        DB 0cbh                                        ; 0x1820
FN1821:
@Op4_1821$qnv LABEL BYTE
        PUBLIC @Op4_1821$qnv
        DB 08ch    ; 0x1821 (mint @Op4_1821$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1822
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x182d 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 006h                      ; 0x1832
        CALL    FAR PTR @Op22_04ae$qnv                 ; 0x1836 9a +st3 -> (22,0x04ae) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh                ; 0x183b
        DB 04dh, 0cbh                                  ; 0x1840
FN1842:
@Op4_1842$qnv LABEL BYTE
        PUBLIC @Op4_1842$qnv
        DB 08ch    ; 0x1842 (mint @Op4_1842$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1843
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x184e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x1853
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x1859 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h                                  ; 0x185e
        DB 004h, 01fh, 05dh, 04dh, 0cbh                ; 0x1860
FN1865:
@Op4_1865$qnv LABEL BYTE
        PUBLIC @Op4_1865$qnv
        DB 08ch    ; 0x1865 (mint @Op4_1865$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h    ; 0x1866
        DB 0c0h                                        ; 0x1870
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1871 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x1876
        CALL    FAR PTR @Op22_06c8$qnv                 ; 0x187c 9a +st3 -> (22,0x06c8) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x1881
FN1888:
@Op4_1888$qnv:                          ; = FN1888 (the SEG04C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1888
        DB 08eh, 0d8h, 0b8h, 00ch, 000h                ; 0x1890
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1895 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x189a
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x189b 9a +st3 -> (35,0x189d) EMITTED
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 02bh, 006h, 02ch, 04dh, 066h ; 0x18a0
        DB 083h, 0f8h, 000h, 07dh, 008h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 066h, 08bh, 046h ; 0x18b0
        DB 0fah, 066h, 083h, 0c0h, 078h, 066h, 0a3h, 02ch, 04dh, 033h, 0f6h, 0e9h, 0aah, 000h, 08bh, 0deh ; 0x18c0
        DB 0c1h, 0e3h, 003h, 066h, 083h, 0bfh, 0dch, 04ch, 000h, 00fh, 084h, 09ah, 000h, 08bh, 0deh, 0c1h ; 0x18d0
        DB 0e3h, 003h, 066h, 08bh, 087h, 0dch, 04ch, 066h, 02bh, 046h, 0fah, 066h, 083h, 0f8h, 000h, 07dh ; 0x18e0
        DB 056h, 0c4h, 01eh, 0d8h, 04ch, 026h, 0c4h, 01fh, 08bh, 0c6h, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h ; 0x18f0
        DB 08bh, 047h, 006h, 026h, 08bh, 057h, 004h, 089h, 046h, 0f4h, 089h, 056h, 0f2h, 08bh, 0deh, 0c1h ; 0x1900
        DB 0e3h, 003h, 066h, 08bh, 087h, 0dch, 04ch, 066h, 089h, 046h, 0f6h, 0ffh, 076h, 0f4h, 0ffh, 076h ; 0x1910
        DB 0f2h                                        ; 0x1920
        CALL    FAR PTR @Op17_063e$qnv                 ; 0x1921 9a +st3 -> (17,0x063e) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0deh, 0c1h, 0e3h, 003h, 066h, 08bh ; 0x1926
        DB 087h, 0dch, 04ch, 066h, 03bh, 046h, 0f6h, 075h, 00eh, 08bh, 0deh, 0c1h, 0e3h, 003h, 066h, 0c7h ; 0x1930
        DB 087h, 0dch, 04ch, 000h, 000h, 000h, 000h, 08bh, 0deh, 0c1h, 0e3h, 003h, 066h, 083h, 0bfh, 0dch ; 0x1940
        DB 04ch, 000h, 074h, 023h, 08bh, 0deh, 0c1h, 0e3h, 003h, 066h, 08bh, 087h, 0dch, 04ch, 066h, 02bh ; 0x1950
        DB 006h, 02ch, 04dh, 066h, 083h, 0f8h, 000h, 07dh, 00eh, 08bh, 0deh, 0c1h, 0e3h, 003h, 066h, 08bh ; 0x1960
        DB 087h, 0dch, 04ch, 066h, 0a3h, 02ch, 04dh, 046h, 083h, 0feh, 00ah, 00fh, 08ch, 04fh, 0ffh, 05eh ; 0x1970
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x1980
FN1987:
@Op4_1987$qnv LABEL BYTE
        PUBLIC @Op4_1987$qnv
        DB 08ch    ; 0x1987 (mint @Op4_1987$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh    ; 0x1988
        DB 0d8h, 033h, 0c0h                            ; 0x1990
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1993 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 006h, 0ffh, 076h, 00ah ; 0x1998
        DB 0ffh, 076h, 008h, 0ffh, 036h, 0dah, 04ch, 0ffh, 036h, 0d8h, 04ch ; 0x19a0
        CALL    FAR PTR @Op32_00f1$qnv                 ; 0x19ab 9a +st3 -> (32,0x00f1) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0f0h, 083h, 0feh, 00ah, 07ch, 012h, 06ah, 000h, 01eh, 068h, 0c5h, 008h ; 0x19b0
        DB 01eh, 068h, 0b2h, 008h                      ; 0x19c0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x19c4 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 00bh, 0f6h, 07ch, 050h    ; 0x19c9
        DB 066h, 00fh, 0bfh, 0c7h, 08bh, 0deh, 0c1h, 0e3h, 003h, 066h, 089h, 087h, 0e0h, 04ch ; 0x19d0
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x19de 9a +st3 -> (35,0x189d) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 00fh, 0bfh, 0d7h ; 0x19e3
        DB 066h, 003h, 0c2h, 08bh, 0deh, 0c1h, 0e3h, 003h, 066h, 089h, 087h, 0dch, 04ch, 08bh, 0deh, 0c1h ; 0x19f0
        DB 0e3h, 003h, 066h, 08bh, 087h, 0dch, 04ch, 066h, 02bh, 006h, 02ch, 04dh, 066h, 083h, 0f8h, 000h ; 0x1a00
        DB 07dh, 00eh, 08bh, 0deh, 0c1h, 0e3h, 003h, 066h, 08bh, 087h, 0dch, 04ch, 066h, 0a3h, 02ch, 04dh ; 0x1a10
        DB 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh          ; 0x1a20
FN1a26:
@Op4_1a26$qnv LABEL BYTE
        PUBLIC @Op4_1a26$qnv
        DB 08ch    ; 0x1a26 (mint @Op4_1a26$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h    ; 0x1a27
        DB 033h, 0c0h                                  ; 0x1a30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1a32 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h ; 0x1a37
        DB 0dah, 04ch, 0ffh, 036h, 0d8h, 04ch          ; 0x1a40
        CALL    FAR PTR @Op32_0088$qnv                 ; 0x1a46 9a +st3 -> (32,0x0088) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0f0h                ; 0x1a4b
        DB 00bh, 0f6h, 07ch, 045h                      ; 0x1a50
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x1a54 9a +st3 -> (35,0x189d) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach    ; 0x1a59
        DB 0d0h, 010h, 08bh, 0deh, 0c1h, 0e3h, 003h, 066h, 003h, 087h, 0e0h, 04ch, 08bh, 0deh, 0c1h, 0e3h ; 0x1a60
        DB 003h, 066h, 089h, 087h, 0dch, 04ch, 08bh, 0deh, 0c1h, 0e3h, 003h, 066h, 08bh, 087h, 0dch, 04ch ; 0x1a70
        DB 066h, 02bh, 006h, 02ch, 04dh, 066h, 083h, 0f8h, 000h, 07dh, 00eh, 08bh, 0deh, 0c1h, 0e3h, 003h ; 0x1a80
        DB 066h, 08bh, 087h, 0dch, 04ch, 066h, 0a3h, 02ch, 04dh, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x1a90
FN1a9e:
@Op4_1a9e$qnv LABEL BYTE
        PUBLIC @Op4_1a9e$qnv
        DB 08ch    ; 0x1a9e (mint @Op4_1a9e$qnv)
        DB 0d0h    ; 0x1a9f
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1aa0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1aaa 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x1aaf
        DB 057h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 0dah, 04ch, 0ffh, 036h, 0d8h, 04ch ; 0x1ab0
        CALL    FAR PTR @Op32_0088$qnv                 ; 0x1abf 9a +st3 -> (32,0x0088) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0f8h, 00bh, 0ffh, 00fh, 08ch, 088h, 000h, 08bh ; 0x1ac4
        DB 0dfh, 0c1h, 0e3h, 003h, 066h, 0c7h, 087h, 0e0h, 04ch, 000h, 000h, 000h, 000h, 08bh, 0dfh, 0c1h ; 0x1ad0
        DB 0e3h, 003h, 066h, 0c7h, 087h, 0dch, 04ch, 000h, 000h, 000h, 000h, 08bh, 0f7h, 0ebh, 029h, 08bh ; 0x1ae0
        DB 0deh, 0c1h, 0e3h, 003h, 066h, 08bh, 087h, 0e8h, 04ch, 08bh, 0deh, 0c1h, 0e3h, 003h, 066h, 089h ; 0x1af0; e8 -> 0x-59ba cross-cell
        DB 087h, 0e0h, 04ch, 08bh, 0deh, 0c1h, 0e3h, 003h, 066h, 08bh, 087h, 0e4h, 04ch, 08bh, 0deh, 0c1h ; 0x1b00
        DB 0e3h, 003h, 066h, 089h, 087h, 0dch, 04ch, 046h, 0c4h, 01eh, 0d8h, 04ch, 026h, 0c4h, 01fh, 026h ; 0x1b10
        DB 039h, 077h, 002h, 07fh, 0cah, 08bh, 0deh, 0c1h, 0e3h, 003h, 066h, 0c7h, 087h, 0e0h, 04ch, 000h ; 0x1b20
        DB 000h, 000h, 000h, 08bh, 0deh, 0c1h, 0e3h, 003h, 066h, 0c7h, 087h, 0dch, 04ch, 000h, 000h, 000h ; 0x1b30
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 0dah, 04ch, 0ffh, 036h, 0d8h, 04ch ; 0x1b40
        CALL    FAR PTR @Op32_01ec$qnv                 ; 0x1b4f 9a +st3 -> (32,0x01ec) EMITTED
        DB 083h, 0c4h, 008h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x1b54
FN1b5d:
@Op4_1b5d$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x1b5d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1b60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b69 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 006h                                  ; 0x1b6e
        DB 0d1h, 059h, 001h, 06ah, 009h                ; 0x1b70
        CALL    FAR PTR @Op32_0021$qnv                 ; 0x1b75 9a +st3 -> (32,0x0021) EMITTED
        DB 083h, 0c4h, 002h, 089h, 016h, 0dah          ; 0x1b7a
        DB 04ch, 0a3h, 0d8h, 04ch, 06ah, 00fh          ; 0x1b80
        CALL    FAR PTR @Op32_0021$qnv                 ; 0x1b86 9a +st3 -> (32,0x0021) EMITTED
        DB 083h, 0c4h, 002h, 089h, 016h                ; 0x1b8b
        DB 0d6h, 04ch, 0a3h, 0d4h, 04ch, 01fh, 05dh, 04dh, 0cbh ; 0x1b90
FN1b99:
@Op4_1b99$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1b99
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x1ba0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1ba5 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 0d8h, 04ch, 000h          ; 0x1baa
        DB 074h, 019h, 0ffh, 036h, 0dah, 04ch, 0ffh, 036h, 0d8h, 04ch ; 0x1bb0
        CALL    FAR PTR @Op32_0324$qnv                 ; 0x1bba 9a +st3 -> (32,0x0324) EMITTED
        DB 083h                                        ; 0x1bbf
        DB 0c4h, 004h, 066h, 0c7h, 006h, 0d8h, 04ch, 000h, 000h, 000h, 000h, 066h, 083h, 03eh, 0d4h, 04ch ; 0x1bc0
        DB 000h, 074h, 019h, 0ffh, 036h, 0d6h, 04ch, 0ffh, 036h, 0d4h, 04ch ; 0x1bd0
        CALL    FAR PTR @Op32_0324$qnv                 ; 0x1bdb 9a +st3 -> (32,0x0324) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0c7h, 006h, 0d4h, 04ch, 000h, 000h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x1be0
FN1bf0:
@Op4_1bf0$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1bf0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1bfc 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 036h, 0d6h, 04ch, 0ffh, 036h, 0d4h, 04ch ; 0x1c01
        CALL    FAR PTR @Op32_02b6$qnv                 ; 0x1c09 9a +st3 -> (32,0x02b6) EMITTED
        DB 083h, 0c4h                                  ; 0x1c0e
        DB 004h, 0ffh, 036h, 0dah, 04ch, 0ffh, 036h, 0d8h, 04ch ; 0x1c10
        CALL    FAR PTR @Op32_02b6$qnv                 ; 0x1c19 9a +st3 -> (32,0x02b6) EMITTED
        DB 083h, 0c4h                                  ; 0x1c1e
        DB 004h, 01fh, 05dh, 04dh, 0cbh                ; 0x1c20
FN1c25:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x1c25
        DB 0c0h                                        ; 0x1c30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c31 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 0d6h, 04ch ; 0x1c36
        DB 0ffh, 036h, 0d4h, 04ch                      ; 0x1c40
        CALL    FAR PTR @Op32_00f1$qnv                 ; 0x1c44 9a +st3 -> (32,0x00f1) EMITTED
        DB 083h, 0c4h, 008h, 040h, 01fh, 05dh, 04dh    ; 0x1c49
        DB 0cbh                                        ; 0x1c50

SEG04C  ENDS
        END
