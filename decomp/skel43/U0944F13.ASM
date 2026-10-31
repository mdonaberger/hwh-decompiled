; U0944F13.ASM - UNLOCK.EXE ord-22 cell [0x0944,0x0f13) (1487 B of 4842; seg 22 gid 0x10a8, census (walk)).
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
; zone md5 8a2d08509b2e2ca1f37435d840d4f79a fixups 42 span 1487 B
; DEBT CLASSES: st3 -> (1,*) CRT x83, (11,*) x2, (12,*) x3, (17,*) x2, (21,*) x1, (23,*) x1, (25,*) x7, (37,*) x24, (8,*) x13, (IMP,*) x16 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op22_* set); IMP:x16 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; 4 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG22C group in both EXE RSPs target-offset order (this chain slots between the S43PB2E pad (SEG21C) and the S43PB2F pad (SEG23C..SEG25C; ticket 001-exe-w7, the S43PB2B split); DEF ordinal 22 by first appearance); WORD SEGDEF at the 0x0944 start; mints 1 (the EXT43 @Op22_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op17_03cc$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op25_0e35$qnv:FAR
        EXTRN   @Op25_0ede$qnv:FAR
        EXTRN   @Op25_1302$qnv:FAR
        EXTRN   @Op37_103c$qnv:FAR
        EXTRN   APPENDMENU:FAR
        EXTRN   CHECKMENUITEM:FAR
        EXTRN   CREATEMENU:FAR
        EXTRN   ENABLEMENUITEM:FAR
        EXTRN   GETMENUITEMCOUNT:FAR
        EXTRN   GETSUBMENU:FAR
        EXTRN   INSERTMENU:FAR
        EXTRN   MESSAGEBOX:FAR

        PUBLIC  @Op22_0c53$qnv, @Op22_0c2b$qnv, @Op22_0c03$qnv, @Op22_0bb3$qnv, @Op22_0ac1$qnv
        PUBLIC  @Op22_0944$qnv
        PUBLIC  @Op22_0afe$qnv
        PUBLIC  @Op22_0b85$qnv
        PUBLIC  @Op22_0bdb$qnv
        PUBLIC  @Op22_0e38$qnv

SEG22C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG22C

FN0944:
@Op22_0944$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x0944
        DB 000h                                        ; 0x0950
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0951 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 0b9h, 001h ; 0x0956
        DB 000h, 0bbh, 088h, 009h, 066h, 02eh, 08bh, 007h, 066h, 03bh, 046h, 0fah, 074h, 007h, 083h, 0c3h ; 0x0960
        DB 004h, 0e2h, 0f1h, 0ebh, 008h, 003h, 0c9h, 003h, 0d9h, 02eh, 0ffh, 067h, 002h, 0ebh, 000h, 0b0h ; 0x0970
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 000h, 000h, 000h, 000h, 07dh, 009h ; 0x0980
FN098e:
        DB 08ch, 0d0h                                  ; 0x098e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x0990
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x099b 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 056h                ; 0x09a0
        CALL    FAR PTR GETMENUITEMCOUNT                ; 0x09a5 9a +st3 -> IMPORT#3:263 EMITTED
        DB 040h, 089h, 046h, 0fch, 066h, 00fh          ; 0x09aa
        DB 0bfh, 046h, 008h, 066h, 06bh, 0c0h, 064h, 066h, 00fh, 0bfh, 056h, 0fch, 066h, 003h, 0c2h, 066h ; 0x09b0
        DB 089h, 046h, 0f8h, 0c4h, 05eh, 00ah, 026h, 08ah, 007h, 098h, 03dh, 02dh, 000h, 075h, 00ch, 056h ; 0x09c0
        DB 068h, 000h, 008h, 06ah, 000h, 01eh, 068h, 01ah, 012h, 0ebh, 00ch, 056h, 06ah, 000h, 0ffh, 076h ; 0x09d0
        DB 0f8h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah    ; 0x09e0
        CALL    FAR PTR APPENDMENU                ; 0x09e7 9a +st3 -> IMPORT#3:411 EMITTED
        DB 08bh, 056h, 0fah, 08bh                      ; 0x09ec
        DB 046h, 0f8h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x09f0
FN09fa:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x09fa
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h    ; 0x0a00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a07 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h                      ; 0x0a0c
        DB 006h, 033h, 0ffh, 08bh, 046h, 008h, 03dh, 02ch, 001h, 074h, 01fh, 07fh, 00ch, 03dh, 081h, 000h ; 0x0a10
        DB 074h, 00eh, 03dh, 082h, 000h, 074h, 00eh, 0ebh, 040h, 03dh, 02dh, 001h, 074h, 023h, 0ebh, 039h ; 0x0a20
        DB 056h, 06ah, 000h, 0ebh, 013h, 056h, 06ah, 001h, 0ebh, 00eh, 056h ; 0x0a30
        CALL    FAR PTR GETMENUITEMCOUNT                ; 0x0a3b 9a +st3 -> IMPORT#3:263 EMITTED
        DB 048h, 089h, 046h, 0fch, 056h, 0ffh, 076h, 0fch ; 0x0a40
        CALL    FAR PTR GETSUBMENU                ; 0x0a48 9a +st3 -> IMPORT#3:159 EMITTED
        DB 08bh, 0f8h, 0ebh                            ; 0x0a4d
        DB 039h, 083h, 03eh, 01eh, 02bh, 000h, 074h, 00fh, 056h, 0a1h, 01eh, 02bh, 005h, 03ah, 0ffh, 050h ; 0x0a50
        CALL    FAR PTR GETSUBMENU                ; 0x0a60 9a +st3 -> IMPORT#3:159 EMITTED
        DB 08bh, 0f8h, 0ebh, 021h, 081h, 07eh, 008h, 0c8h, 000h, 07ch, 018h ; 0x0a65
        DB 08bh, 046h, 008h, 03bh, 006h, 018h, 012h, 07fh, 00fh, 056h, 08bh, 046h, 008h, 005h, 03ah, 0ffh ; 0x0a70
        DB 050h                                        ; 0x0a80
        CALL    FAR PTR GETSUBMENU                ; 0x0a81 9a +st3 -> IMPORT#3:159 EMITTED
        DB 08bh, 0f8h, 0ebh, 000h, 08bh, 0c7h, 05fh, 05eh, 08dh, 066h ; 0x0a86
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x0a90
FN0a95:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x0a95
        DB 002h, 000h                                  ; 0x0aa0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0aa2 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 006h, 00eh, 0e8h, 049h ; 0x0aa7; e8 -> 0x09fa intra-cell
        DB 0ffh, 083h, 0c4h, 004h, 089h, 046h, 0fch, 08bh, 046h, 0fch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0ab0
        DB 0cbh                                        ; 0x0ac0
FN0ac1:
@Op22_0ac1$qnv:                         ; mint @ 0x0ac1 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x017d (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0acd 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0b4h ; 0x0ad2; e8 -> 0x0a95 intra-cell
        DB 0ffh, 083h, 0c4h, 006h, 08bh, 0f0h, 00bh, 0f6h, 074h, 00ah, 056h ; 0x0ae0
        CALL    FAR PTR GETMENUITEMCOUNT                ; 0x0aeb 9a +st3 -> IMPORT#3:263 EMITTED
        DB 08bh, 0f8h, 0ebh, 002h, 033h, 0ffh, 08bh, 0c7h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0af0
FN0afe:
@Op22_0afe$qnv:
        DB 08ch, 0d0h                                  ; 0x0afe
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0b00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b0b 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 00ah, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 075h, 0ffh ; 0x0b10; e8 -> 0x0a95 intra-cell
        DB 083h, 0c4h, 006h, 08bh, 0f8h, 00bh, 0ffh, 074h, 017h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 056h ; 0x0b20
        DB 057h, 00eh, 0e8h, 059h, 0feh, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ebh, 008h ; 0x0b30; e8 -> 0x098e intra-cell
        DB 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05fh, 05eh ; 0x0b40
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0b50
FN0b57:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0b57
        DB 0d8h, 033h, 0c0h                            ; 0x0b60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b63 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 0ffh, 076h, 00ah, 080h, 07eh ; 0x0b68
        DB 00eh, 000h, 074h, 004h, 033h, 0c0h, 0ebh, 003h, 0b8h, 001h, 000h, 050h ; 0x0b70
        CALL    FAR PTR ENABLEMENUITEM                ; 0x0b7c 9a +st3 -> IMPORT#3:155 EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0b81
FN0b85:
@Op22_0b85$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0b85
        DB 0c0h                                        ; 0x0b90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b91 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 0ffh, 076h, 00ah, 080h, 07eh, 00eh, 000h ; 0x0b96
        DB 074h, 005h, 0b8h, 008h, 000h, 0ebh, 002h, 033h, 0c0h, 050h ; 0x0ba0
        CALL    FAR PTR CHECKMENUITEM                ; 0x0baa 9a +st3 -> IMPORT#3:154 EMITTED
        DB 01fh                                        ; 0x0baf
        DB 05dh, 04dh, 0cbh                            ; 0x0bb0
FN0bb3:
@Op22_0bb3$qnv:                         ; mint @ 0x0bb3 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x026f (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0bbf 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0bc4
        DB 00eh, 0e8h, 083h, 0ffh, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x0bd0; e8 -> 0x0b57 intra-cell
FN0bdb:
@Op22_0bdb$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x0bdb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0be0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0be7 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 066h, 0ffh                      ; 0x0bec
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 05bh, 0ffh, 083h, 0c4h, 00ah, 01fh ; 0x0bf0; e8 -> 0x0b57 intra-cell
        DB 05dh, 04dh, 0cbh                            ; 0x0c00
FN0c03:
@Op22_0c03$qnv:                         ; mint @ 0x0c03 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x02bf (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c0f 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0c14
        DB 00eh, 0e8h, 061h, 0ffh, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x0c20; e8 -> 0x0b85 intra-cell
FN0c2b:
@Op22_0c2b$qnv:                         ; mint @ 0x0c2b (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h    ; 0x02e7 (XL1628)
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0c30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c37 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 066h, 0ffh                      ; 0x0c3c
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 039h, 0ffh, 083h, 0c4h, 00ah, 01fh ; 0x0c40; e8 -> 0x0b85 intra-cell
        DB 05dh, 04dh, 0cbh                            ; 0x0c50
FN0c53:
@Op22_0c53$qnv:                          ; = FN0C53 (the SEG22C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0c53
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c5f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x0c64
        CALL    FAR PTR @Op17_03cc$qnv                 ; 0x0c6a 9a +st3 -> (17,0x03cc) EMITTED
        DB 083h                                        ; 0x0c6f
        DB 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh          ; 0x0c70
FN0c76:
@Op22_0c76$qnv LABEL BYTE
        PUBLIC @Op22_0c76$qnv
        DB 08ch    ; 0x0c76 (mint @Op22_0c76$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h    ; 0x0c77
        DB 0b8h, 002h, 000h                            ; 0x0c80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c83 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0ffh, 006h, 018h, 012h                ; 0x0c88
        CALL    FAR PTR CREATEMENU                ; 0x0c8d 9a +st3 -> IMPORT#3:151 EMITTED
        DB 089h, 046h, 0fch, 0ffh, 076h, 006h          ; 0x0c92
        CALL    FAR PTR GETMENUITEMCOUNT                ; 0x0c98 9a +st3 -> IMPORT#3:263 EMITTED
        DB 048h, 08bh, 0f0h                            ; 0x0c9d
        DB 00bh, 0f6h, 07eh, 015h, 0ffh, 076h, 006h, 056h, 068h, 010h, 004h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x0ca0
        DB 00ch, 0ffh, 076h, 00ah                      ; 0x0cb0
        CALL    FAR PTR INSERTMENU                ; 0x0cb4 9a +st3 -> IMPORT#3:410 EMITTED
        DB 0a1h, 018h, 012h, 05eh, 08dh, 066h, 0feh    ; 0x0cb9
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0cc0
FN0cc4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h ; 0x0cc4
        DB 001h                                        ; 0x0cd0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0cd1 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 006h, 033h, 0f6h, 08bh, 0c7h, 03dh ; 0x0cd6
        DB 0c9h, 000h, 074h, 00ch, 03dh, 0cah, 000h, 074h, 009h, 03dh, 0cbh, 000h, 074h, 009h, 0ebh, 00dh ; 0x0ce0
        DB 0ebh, 00bh, 083h, 0ceh, 001h, 0ebh, 006h, 081h, 0ceh, 001h, 001h, 0ebh, 000h, 08bh, 046h, 008h ; 0x0cf0
        DB 00bh, 0c0h, 074h, 01ch, 03dh, 001h, 000h, 074h, 007h, 03dh, 002h, 000h, 074h, 00dh, 0ebh, 015h ; 0x0d00
        DB 081h, 0ffh, 0c9h, 000h, 074h, 003h, 083h, 0ceh, 020h, 0ebh, 00ah, 083h, 0ceh, 030h, 0ebh, 005h ; 0x0d10
        DB 083h, 0ceh, 010h, 0ebh, 000h, 06ah, 000h, 016h, 08dh, 086h, 0fch, 0feh, 050h, 0ffh, 076h, 00ch ; 0x0d20
        DB 0ffh, 076h, 00ah                            ; 0x0d30
        CALL    FAR PTR @Op25_0e35$qnv                 ; 0x0d33 9a +st3 -> (25,0x0e35) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 066h, 06ah, 000h ; 0x0d38
        DB 056h                                        ; 0x0d40
        CALL    FAR PTR MESSAGEBOX                ; 0x0d41 9a +st3 -> IMPORT#3:1 EMITTED
        DB 089h, 046h, 0fch, 083h, 07eh, 0fch, 001h, 075h, 005h, 0b8h ; 0x0d46
        DB 001h, 000h, 0ebh, 003h, 0b8h, 002h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0d50
FN0d60:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0d60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d6c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 068h, 0c9h, 000h, 00eh, 0e8h, 043h ; 0x0d71; e8 -> 0x0cc4 intra-cell
        DB 0ffh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x0d80
FN0d88:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0d88
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0d90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d94 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh    ; 0x0d99
        DB 076h, 006h, 068h, 0cah, 000h, 00eh, 0e8h, 01bh, 0ffh, 083h, 0c4h, 008h, 03dh, 001h, 000h, 075h ; 0x0da0; e8 -> 0x0cc4 intra-cell
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x0db0
FN0dbc:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x0dbc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0dc0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0dc8 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ah                            ; 0x0dcd
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 068h, 0cbh, 000h, 00eh, 0e8h, 0e7h, 0feh, 083h, 0c4h, 008h ; 0x0dd0; e8 -> 0x0cc4 intra-cell
        DB 03dh, 001h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x0de0
FN0df0:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0df0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0dfc 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 06ah, 000h, 00eh, 0e8h, 053h, 0ffh, 083h, 0c4h, 006h ; 0x0e01; e8 -> 0x0d60 intra-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0e10
FN0e14:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0e14
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e20 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 06ah, 002h, 00eh, 0e8h, 08bh ; 0x0e25; e8 -> 0x0dbc intra-cell
        DB 0ffh, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x0e30
FN0e38:
@Op22_0e38$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0e38
        DB 08eh, 0d8h, 0b8h, 000h, 001h                ; 0x0e40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e45 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 086h, 0feh, 0feh, 050h          ; 0x0e4a
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x0e50
        CALL    FAR PTR @Op25_0ede$qnv                 ; 0x0e56 9a +st3 -> (25,0x0ede) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h                ; 0x0e5b
        DB 00eh, 0e8h, 08ch, 0ffh, 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0e60; e8 -> 0x0df0 intra-cell
FN0e6e:
        DB 08ch, 0d0h                                  ; 0x0e6e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 000h, 001h ; 0x0e70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e7b 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 086h, 0feh, 0feh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0e80
        CALL    FAR PTR @Op25_0ede$qnv                 ; 0x0e8c 9a +st3 -> (25,0x0ede) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 00eh, 0e8h, 07ah, 0ffh, 083h, 0c4h, 004h, 08dh, 066h, 0feh ; 0x0e91; e8 -> 0x0e14 intra-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0ea0
FN0ea4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x0ea4
        DB 000h                                        ; 0x0eb0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0eb1 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h    ; 0x0eb6
        CALL    FAR PTR @Op25_1302$qnv                 ; 0x0ebd 9a +st3 -> (25,0x1302) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h ; 0x0ec2
        DB 074h, 031h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 08ah, 007h, 0b4h, 000h, 040h, 066h, 098h ; 0x0ed0
        DB 066h, 050h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 002h, 026h ; 0x0ee0
        DB 0ffh, 037h                                  ; 0x0ef0
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x0ef2 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 0b0h, 001h, 08dh, 066h, 0feh, 01fh ; 0x0ef7
        DB 05dh, 04dh, 0cbh, 0c4h, 05eh, 00ch, 026h, 0c6h, 007h, 000h, 0b0h, 000h, 08dh, 066h, 0feh, 01fh ; 0x0f00
        DB 05dh, 04dh, 0cbh                            ; 0x0f10

SEG22C  ENDS
        END
