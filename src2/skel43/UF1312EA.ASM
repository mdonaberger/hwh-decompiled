; UF1312EA.ASM - UNLOCK.EXE ord-22 cell [0x0f13,0x12ea) (983 B of 4842; seg 22 gid 0x10a8, census (walk)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 4,842; fixup TABLES DIFFER (156/156 records, identical soffset sets; 1 far-call targets shifted per binary: H -> 0x0d1a, U -> 0x0d11); data differs at 112 B in 38 clusters of the per-binary DGROUP-immediate class (
;         [0x009c,0x009e) [0x00b1,0x00b3) [0x00bb,0x00ca) [0x00e7,0x00e9)
;         [0x00f5,0x0106) [0x0119,0x011b) [0x0123,0x012a) [0x0133,0x0139)
;         [0x0167,0x0169) [0x0173,0x0179) [0x01a8,0x01aa) [0x01c2,0x01ca)
;         [0x01d4,0x01dc) [0x01e7,0x01ed) [0x01f7,0x01f9) [0x024e,0x0250)
;         [0x0267,0x0269) [0x0280,0x0282) [0x0299,0x029b) [0x02b9,0x02bb)
;         [0x02c4,0x02c6) [0x0320,0x0326) [0x0341,0x0352) [0x035f,0x0365)
;         [0x039f,0x03a5) [0x0420,0x0422) [0x0453,0x045c) [0x04f1,0x04f3)
;         [0x09d7,0x09d9) [0x0a53,0x0a5c) [0x0a75,0x0a77) [0x0c8b,0x0c8d)
;         [0x0cba,0x0cbc) [0x0ff3,0x0ff5) [0x105d,0x105f) [0x10b8,0x10ba)
;         [0x1140,0x1142) [0x1155,0x1157)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 65 fns (1E-class) 4,137 B + 12 runs 705 B = 4,842 checksum-true (both binaries, identical span tables); 156 fixups by-tgt 1:83 11:2 12:3 17:2 21:1 22:4 23:1 25:7 37:24 8:13 IMP:16; by-stype st3 156; 156 far-call sites.; 16 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 78c8968f90ef10b04bbb8f7a959bb019 fixups 20 span 983 B
; DEBT CLASSES: st3 -> (1,*) CRT x83, (11,*) x2, (12,*) x3, (17,*) x2, (21,*) x1, (23,*) x1, (25,*) x7, (37,*) x24, (8,*) x13, (IMP,*) x16 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op22_* set); IMP:x16 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; 4 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG22C group in both EXE RSPs target-offset order (this chain slots between the S43PB2E pad (SEG21C) and the S43PB2F pad (SEG23C..SEG25C; ticket 001-exe-w7, the S43PB2B split); DEF ordinal 22 by first appearance); BYTE SEGDEF at the 0x0f13 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        PUBLIC  @Op22_110e$qnv
        PUBLIC  @Op22_0fff$qnv
        PUBLIC  @Op22_10c5$qnv
        PUBLIC  @Op22_112c$qnv

        EXTRN   @Op1_3a5a$qnv:FAR
        EXTRN   @Op1_3a71$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_1bf7$qnv:FAR
        EXTRN   @Op25_0cbc$qnv:FAR
        EXTRN   @Op25_0d2e$qnv:FAR
        EXTRN   @Op37_1498$qnv:FAR
        EXTRN   @Op8_0323$qnv:FAR
        EXTRN   GETTICKCOUNT:FAR

SEG22C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG22C

FN0f13:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0f13
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f1f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 066h, 068h, 053h ; 0x0f24
        DB 054h, 052h, 020h, 00eh, 0e8h, 06dh, 0ffh, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x0f30; e8 -> 0x0ea4 cross-cell
FN0f3e:
        DB 08ch, 0d0h                                  ; 0x0f3e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0f40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f4a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh                                        ; 0x0f4f
        DB 076h, 00ah, 0ffh, 076h, 008h, 08bh, 046h, 006h, 0f7h, 0d8h, 050h, 066h, 068h, 045h, 072h, 04dh ; 0x0f50
        DB 073h, 00eh, 0e8h, 03fh, 0ffh, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x0f60; e8 -> 0x0ea4 cross-cell
FN0f6c:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x0f6c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0f70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f79 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh                                  ; 0x0f7e
        DB 046h, 0fah, 050h, 016h, 08dh, 046h, 0fch, 050h, 066h, 0ffh, 076h, 006h ; 0x0f80
        CALL    FAR PTR @Op8_0323$qnv                  ; 0x0f8c 9a +st3 -> (8,0x0323) EMITTED
        DB 083h, 0c4h, 00ch, 0ffh, 076h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0f91
        CALL    FAR PTR @Op21_1bf7$qnv                 ; 0x0fa0 9a +st3 -> (21,0x1bf7) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0fa5
FN0faf:
        DB 08ch                                        ; 0x0faf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 000h, 001h ; 0x0fb0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0fbc 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 00bh, 0b0h, 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0fc1
        DB 0cbh, 0ebh, 025h, 016h, 08dh, 086h, 0feh, 0feh, 050h, 066h, 0ffh, 076h, 006h, 00eh, 0e8h, 08bh ; 0x0fd0; e8 -> 0x0f6c intra-cell
        DB 0ffh, 083h, 0c4h, 008h, 016h, 08dh, 086h, 0feh, 0feh, 050h, 00eh, 0e8h, 002h, 0feh, 083h, 0c4h ; 0x0fe0; e8 -> 0x0df0 cross-cell
        DB 004h, 0c6h, 006h, 0a2h, 068h, 001h, 0b0h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0ff0
FN0fff:
@Op22_0fff$qnv:
        DB 08ch                                        ; 0x0fff
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 000h, 003h ; 0x1000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x100c 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 00bh, 0f6h, 075h, 00dh, 0b0h, 001h, 05eh, 08dh, 066h, 0feh, 01fh ; 0x1011
        DB 05dh, 04dh, 0cbh, 0e9h, 097h, 000h, 016h, 08dh, 086h, 0feh, 0feh, 050h, 068h, 0c8h, 000h, 00eh ; 0x1020
        DB 0e8h, 0e0h, 0feh, 083h, 0c4h, 006h, 016h, 08dh, 086h, 0feh, 0fdh, 050h, 056h, 00eh, 0e8h, 0fdh ; 0x1030; e8 -> 0x0f13 intra-cell; e8 -> 0x0f3e intra-cell
        DB 0feh, 083h, 0c4h, 006h, 00ah, 0c0h, 075h, 04dh, 016h, 08dh, 086h, 0feh, 0fdh, 050h, 06ah, 000h ; 0x1040
        DB 00eh, 0e8h, 0eah, 0feh, 083h, 0c4h, 006h, 00ah, 0c0h, 075h, 012h, 01eh, 068h, 01dh, 012h, 016h ; 0x1050; e8 -> 0x0f3e intra-cell
        DB 08dh, 086h, 0feh, 0fdh, 050h                ; 0x1060
        CALL    FAR PTR @Op25_0d2e$qnv                 ; 0x1065 9a +st3 -> (25,0x0d2e) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 086h          ; 0x106a
        DB 0feh, 0fch, 050h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h ; 0x1070
        CALL    FAR PTR @Op37_1498$qnv                 ; 0x1079 9a +st3 -> (37,0x1498) EMITTED
        DB 083h, 0c4h                                  ; 0x107e
        DB 008h, 016h, 08dh, 086h, 0feh, 0fch, 050h, 016h, 08dh, 086h, 0feh, 0fdh, 050h ; 0x1080
        CALL    FAR PTR @Op25_0cbc$qnv                 ; 0x108d 9a +st3 -> (25,0x0cbc) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 086h, 0feh, 0fdh, 050h, 016h, 08dh, 086h, 0feh, 0feh ; 0x1092
        DB 050h                                        ; 0x10a0
        CALL    FAR PTR @Op25_0cbc$qnv                 ; 0x10a1 9a +st3 -> (25,0x0cbc) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 086h, 0feh, 0feh, 050h, 00eh ; 0x10a6
        DB 0e8h, 03dh, 0fdh, 083h, 0c4h, 004h, 0c6h, 006h, 0a2h, 068h, 001h, 0b0h, 000h, 05eh, 08dh, 066h ; 0x10b0; e8 -> 0x0df0 cross-cell
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x10c0
FN10c5:
@Op22_10c5$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x10c5
        DB 0c0h                                        ; 0x10d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x10d1 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 01ch, 000h, 074h, 02ah ; 0x10d6
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 01fh, 000h, 075h, 010h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x10e0
        DB 077h, 01dh, 00eh, 0e8h, 009h, 0ffh, 083h, 0c4h, 002h, 0ebh, 00fh, 0c4h, 05eh, 006h, 066h, 026h ; 0x10f0; e8 -> 0x0fff intra-cell
        DB 0ffh, 077h, 01fh, 00eh, 0e8h, 0a8h, 0feh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x1100; e8 -> 0x0faf intra-cell
FN110e:
@Op22_110e$qnv:                         ; mint @ 0x110e (XL1628 provider round)
        DB 08ch, 0d0h    ; 0x01fb (XL1628)
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1110
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x111a 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah                                        ; 0x111f
        DB 094h, 00eh, 0e8h, 0dah, 0feh, 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh ; 0x1120; e8 -> 0x0fff intra-cell
FN112c:
@Op22_112c$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x112c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1130
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1139 9a +st3 -> (1,0x41cb) EMITTED
        DB 080h, 03eh                                  ; 0x113e
        DB 01ch, 012h, 000h, 075h, 013h                ; 0x1140
        CALL    FAR PTR GETTICKCOUNT                ; 0x1145 9a +st3 -> IMPORT#3:13 EMITTED
        DB 050h                                        ; 0x114a
        CALL    FAR PTR @Op1_3a5a$qnv                  ; 0x114b 9a +st3 -> (1,0x3a5a) EMITTED
        DB 083h, 0c4h, 002h, 0c6h, 006h, 01ch, 012h, 001h ; 0x1150
        CALL    FAR PTR @Op1_3a71$qnv                  ; 0x1158 9a +st3 -> (1,0x3a71) EMITTED
        DB 089h, 046h, 0fch                            ; 0x115d
        DB 066h, 00fh, 0b7h, 046h, 0fch, 066h, 00fh, 0b7h, 056h, 006h, 066h, 00fh, 0afh, 0c2h, 066h, 0c1h ; 0x1160
        DB 0e8h, 00fh, 089h, 046h, 0fah, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1170; e8 -> 0x-657e cross-cell
FN117f:
        DB 08ch                                        ; 0x117f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x1180
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x118c 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 083h, 03fh ; 0x1191
        DB 000h, 075h, 008h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 0ebh, 025h, 0c4h, 05eh, 006h, 066h, 026h ; 0x11a0
        DB 08bh, 007h, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 0c4h, 01fh, 066h, 026h, 08bh, 007h ; 0x11b0
        DB 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 066h, 026h, 089h, 007h, 0c4h, 05eh, 0f6h, 026h, 0c4h, 01fh ; 0x11c0
        DB 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 007h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0fah, 066h ; 0x11d0
        DB 026h, 089h, 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x11e0
FN11ea:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x11ea
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h    ; 0x11f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x11f7 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah                      ; 0x11fc
        DB 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h, 020h, 066h ; 0x1200
        DB 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 0b9h, 001h, 000h, 0ebh, 00fh, 0c4h, 05eh, 0fah, 026h ; 0x1210
        DB 0c4h, 01fh, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 041h, 03bh, 0ceh, 07eh, 0edh, 08bh ; 0x1220
        DB 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1230
FN123d:
        DB 08ch, 0d0h, 090h                            ; 0x123d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x1240
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x124a 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x124f
        DB 08bh, 076h, 00ah, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h ; 0x1250
        DB 083h, 03fh, 000h, 074h, 077h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0f6h ; 0x1260
        DB 0b9h, 001h, 000h, 0ebh, 00fh, 0c4h, 05eh, 0f6h, 026h, 0c4h, 01fh, 066h, 026h, 08bh, 007h, 066h ; 0x1270
        DB 089h, 046h, 0f6h, 041h, 08dh, 044h, 0ffh, 03bh, 0c1h, 07dh, 0eah, 0c4h, 05eh, 0f6h, 026h, 0c4h ; 0x1280
        DB 01fh, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 03bh, 046h ; 0x1290
        DB 0f6h, 075h, 00dh, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 007h, 000h, 000h, 000h, 000h, 0ebh, 02ch ; 0x12a0
        DB 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 066h, 026h, 08bh, 007h, 0c4h, 05eh, 0f6h, 026h, 0c4h, 01fh ; 0x12b0
        DB 066h, 026h, 089h, 007h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 007h, 066h, 03bh, 046h, 0fah, 075h ; 0x12c0
        DB 00bh, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0f6h, 066h, 026h, 089h, 007h, 08bh, 056h, 0fch, 08bh ; 0x12d0
        DB 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x12e0

SEG22C  ENDS
        END
