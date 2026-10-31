; U0000657.ASM - UNLOCK.EXE ord-25 cell [0x0000,0x0657) (1623 B of 7999; seg 25 gid 0x10c0, census).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 7,999; fixup TABLES DIFFER (228/228 records, identical soffset sets; 7 far-call targets shifted per binary: H -> 0x0bc6, 0x0974, 0x07ed, 0x3837, 0x18e5, 0x18e5, 0x18e5, U -> 0x0bbd, 0x092c, 0x07a5, 0x376f, 0x189d, 0x189d, 0x189d); data differs at 304 B in 101 clusters of the per-binary DGROUP-immediate class (
;         [0x01c5,0x01cb) [0x0218,0x021a) [0x0316,0x0318) [0x0349,0x034b)
;         [0x0363,0x0365) [0x03d9,0x03db) [0x043c,0x043e) [0x08c6,0x08c8)
;         [0x0910,0x0916) [0x0995,0x0997) [0x09ae,0x09b7) [0x09ef,0x09f1)
;         [0x0a2c,0x0a2e) [0x0a60,0x0a62) [0x0a97,0x0a99) [0x0ac1,0x0ac3)
;         [0x0aee,0x0af0) [0x0b25,0x0b2b) [0x0b59,0x0b5f) [0x0b84,0x0b8a)
;         [0x0bd2,0x0bd4) [0x0f46,0x0f58) [0x0f79,0x0f7b) [0x1037,0x1039)
;         [0x105a,0x1067) [0x108d,0x109c) [0x10a6,0x10ac) [0x10ca,0x10d0)
;         [0x10ee,0x10f4) [0x10fe,0x1104) [0x110e,0x1114) [0x111e,0x1124)
;         [0x1167,0x1174) [0x117f,0x1195) [0x11a0,0x11a2) [0x1212,0x1218)
;         [0x1277,0x1279) [0x128e,0x1290) [0x12b9,0x12bb) [0x1315,0x1317)
;         [0x135f,0x1361) [0x13a9,0x13ab) [0x13f6,0x13f8) [0x1488,0x148a)
;         [0x150a,0x150c) [0x151e,0x1520) [0x1533,0x153f) [0x156c,0x156e)
;         [0x159e,0x15b9) [0x15cb,0x15d0) [0x15eb,0x15f0) [0x1603,0x1608)
;         [0x1635,0x163a) [0x1648,0x1655) [0x1660,0x1676) [0x1681,0x168c)
;         [0x169d,0x16a3) [0x16ad,0x16b3) [0x16dc,0x16de) [0x16f0,0x16f2)
;         [0x170f,0x1711) [0x1733,0x1735) [0x1747,0x1749) [0x1768,0x176a)
;         [0x1784,0x1786) [0x1809,0x180b) [0x181e,0x1820) [0x1836,0x1838)
;         [0x184f,0x1851) [0x1879,0x187b) [0x1893,0x1895) [0x18ac,0x18ae)
;         [0x18c1,0x18c3) [0x18d9,0x18db) [0x18f2,0x18f4) [0x190c,0x190e)
;         [0x193f,0x1941) [0x195b,0x195d) [0x197c,0x1982) [0x19c7,0x19c9)
;         [0x1a01,0x1a03) [0x1bc7,0x1bc9) [0x1be4,0x1be6) [0x1bfd,0x1bff)
;         [0x1c25,0x1c27) [0x1c79,0x1c7b) [0x1caa,0x1cac) [0x1cc7,0x1cc9)
;         [0x1cee,0x1cf0) [0x1d3c,0x1d3e) [0x1d60,0x1d62) [0x1d93,0x1d95)
;         [0x1da9,0x1dab) [0x1dcc,0x1dce) [0x1ddf,0x1de1) [0x1df6,0x1df8)
;         [0x1e1a,0x1e1c) [0x1ee6,0x1ef3) [0x1efd,0x1f03) [0x1f0e,0x1f1b)
;         [0x1f26,0x1f33)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 74 fns (1E-class) 6,562 B + 20 runs 1,437 B = 7,999 checksum-true (both binaries, identical span tables); 228 fixups by-tgt 1:96 11:13 19:4 20:17 21:22 22:5 23:1 25:10 31:1 35:5 36:3 37:29 4:1 IMP:21; by-stype st2 1 / st3 223 / st5 4; 223 far-call sites.; 21 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 bca8f4563cf408ed60108f9c297adb98 fixups 35 span 1623 B
; DEBT CLASSES: st3 -> (1,*) CRT x96, (11,*) x13, (19,*) x4, (20,*) x17, (21,*) x22, (22,*) x5, (23,*) x1, (31,*) x1, (35,*) x5, (36,*) x3, (37,*) x29, (4,*) x1, (IMP,*) x18 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op25_* set); IMP:x21 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; 8 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x4 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG25C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PB2F pad (now SEG23C..SEG24C; ticket 001-exe-w8, the PB2F tail shrink) and before the SEG26C cells; DEF ordinal 25 by first appearance); WORD SEGDEF at the 0x0000 start; mints 6 (the EXT43 @Op25_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op19_0cdf$qnv:FAR
        EXTRN   @Op19_1922$qnv:FAR
        EXTRN   @Op1_1410$qnv:FAR
        EXTRN   @Op1_14b6$qnv:FAR
        EXTRN   @Op1_156c$qnv:FAR
        EXTRN   @Op1_15dc$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op22_054e$qnv:FAR
        EXTRN   @Op36_0f10$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   CREATEFONTINDIRECT:FAR
        EXTRN   CREATEWINDOW:FAR
        EXTRN   DESTROYWINDOW:FAR
        EXTRN   GETVIEWPORTORGEX:FAR
        EXTRN   GETWINDOWORGEX:FAR
        EXTRN   GETWINDOWWORD:FAR
        EXTRN   SENDMESSAGE:FAR
        EXTRN   SETWINDOWPLACEMENT:FAR

        PUBLIC  @Op25_02ec$qnv
        PUBLIC  @Op25_04d7$qnv
        PUBLIC  @Op25_053c$qnv
        PUBLIC  @Op25_0560$qnv
        PUBLIC  @Op25_0582$qnv
        PUBLIC  @Op25_05af$qnv, @Op25_0000$qnv
        PUBLIC  @Op25_0512$qnv

SEG25C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG25C

FN0000:
@Op25_0000$qnv:                         ; mint @ 0x0000 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 04eh, 000h    ; 0x0000 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 00eh, 0ffh, 076h, 012h, 0ffh, 076h, 010h ; 0x0012
        CALL    FAR PTR @Op1_15dc$qnv                  ; 0x001d 9a +st3 -> (1,0x15dc) EMITTED
        DB 083h, 0c4h, 004h, 089h, 046h, 0dah, 0bfh, 003h, 000h, 0c7h, 046h, 0e4h, 006h, 000h ; 0x0022
        DB 0c6h, 046h, 0ddh, 000h, 0c6h, 046h, 0dch, 000h, 0f7h, 0c6h, 010h, 000h, 074h, 008h, 0c6h, 046h ; 0x0030
        DB 0dch, 001h, 0c6h, 046h, 0ddh, 001h, 0c7h, 046h, 0b0h, 000h, 000h, 0c7h, 046h, 0b2h, 000h, 000h ; 0x0040
        DB 0c7h, 046h, 0b4h, 000h, 000h, 0c7h, 046h, 0b6h, 0ffh, 0ffh, 0c7h, 046h, 0b8h, 0ffh, 0ffh, 0c7h ; 0x0050
        DB 046h, 0bah, 0ffh, 0ffh, 0c7h, 046h, 0bch, 000h, 000h, 0c7h, 046h, 0beh, 009h, 000h, 0c7h, 046h ; 0x0060
        DB 0c0h, 000h, 000h, 0c7h, 046h, 0c2h, 000h, 000h, 0c7h, 046h, 0c4h, 000h, 000h, 0c7h, 046h, 0c6h ; 0x0070
        DB 000h, 000h, 0c7h, 046h, 0cch, 0ffh, 0ffh, 0c7h, 046h, 0d0h, 001h, 000h, 0c7h, 046h, 0cah, 0ffh ; 0x0080
        DB 0ffh, 0c7h, 046h, 0ceh, 001h, 000h, 0c7h, 046h, 0c8h, 000h, 000h, 0c7h, 046h, 0beh, 00ch, 000h ; 0x0090
        DB 0c7h, 046h, 0bch, 003h, 000h, 083h, 04eh, 0c8h, 001h, 083h, 04eh, 0c8h, 010h, 016h, 08dh, 046h ; 0x00a0
        DB 0d2h, 050h, 066h, 00fh, 0bfh, 046h, 0dah, 066h, 050h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 016h ; 0x00b0
        DB 08dh, 046h, 0b0h, 050h                      ; 0x00c0
        CALL    FAR PTR @Op19_0cdf$qnv                 ; 0x00c4 9a +st3 -> (19,0x0cdf) EMITTED
        DB 083h, 0c4h, 010h, 08bh, 046h, 0d4h, 003h    ; 0x00c9
        DB 046h, 0d6h, 089h, 046h, 0e0h, 08bh, 046h, 0d2h, 089h, 046h, 0e2h, 08bh, 046h, 0d8h, 02bh, 046h ; 0x00d0
        DB 0d4h, 089h, 046h, 0deh, 0f7h, 0c6h, 010h, 000h, 074h, 00ah, 033h, 0c0h, 089h, 046h, 0eeh, 089h ; 0x00e0
        DB 046h, 0f0h, 0ebh, 013h, 08dh, 046h, 0eeh, 016h, 050h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0b9h ; 0x00f0
        DB 008h, 000h                                  ; 0x0100
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0102 9a +st3 -> (1,0x480f) EMITTED
        DB 080h, 07eh, 0dch, 000h, 074h, 00ah, 08bh, 046h, 0eeh ; 0x0107
        DB 003h, 046h, 0e0h, 040h, 089h, 046h, 0f2h, 080h, 07eh, 0ddh, 000h, 074h, 00eh, 08bh, 046h, 0f0h ; 0x0110
        DB 003h, 0c7h, 003h, 046h, 0e2h, 003h, 046h, 0e4h, 089h, 046h, 0f4h, 08bh, 046h, 0eeh, 089h, 046h ; 0x0120
        DB 0f6h, 08bh, 046h, 0f0h, 089h, 046h, 0f8h, 08bh, 046h, 0f2h, 089h, 046h, 0fah, 08bh, 046h, 0f4h ; 0x0130
        DB 089h, 046h, 0fch, 0f7h, 0c6h, 010h, 000h, 074h, 029h, 0c4h, 05eh, 014h, 08bh, 046h, 0f6h, 026h ; 0x0140
        DB 089h, 007h, 0c4h, 05eh, 014h, 08bh, 046h, 0f8h, 026h, 089h, 047h, 002h, 0c4h, 05eh, 014h, 08bh ; 0x0150
        DB 046h, 0fah, 026h, 089h, 047h, 004h, 0c4h, 05eh, 014h, 08bh, 046h, 0fch, 026h, 089h, 047h, 006h ; 0x0160
        DB 0ebh, 061h, 08bh, 046h, 0eeh, 089h, 046h, 0e6h, 08bh, 046h, 0f0h, 089h, 046h, 0e8h, 08bh, 046h ; 0x0170; e8 -> 0x480b cross-cell
        DB 0f2h, 089h, 046h, 0eah, 08bh, 046h, 0f4h, 089h, 046h, 0ech, 001h, 07eh, 0e8h, 080h, 07eh, 0dch ; 0x0180; e8 -> 0x800f cross-cell
        DB 000h, 075h, 00ch, 08bh, 046h, 0eah, 02bh, 046h, 0e6h, 02bh, 046h, 0e0h, 089h, 046h, 0deh, 08bh ; 0x0190
        DB 046h, 0deh, 099h, 02bh, 0c2h, 0d1h, 0f8h, 001h, 046h, 0e6h, 06ah, 000h, 066h, 00fh, 0bfh, 046h ; 0x01a0
        DB 0dah, 066h, 050h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 016h, 08dh, 046h, 0b0h, 050h, 016h, 08dh ; 0x01b0
        DB 046h, 0e6h, 050h, 0ffh, 036h, 08eh, 00dh, 0ffh, 036h, 08ch, 00dh ; 0x01c0
        CALL    FAR PTR @Op19_1922$qnv                 ; 0x01cb 9a +st3 -> (19,0x1922) EMITTED
        DB 083h, 0c4h, 016h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x01d0
FN01dc:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x01dc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x01e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x01e9 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh                                  ; 0x01ee
        DB 076h, 00eh, 066h, 083h, 07eh, 010h, 000h, 074h, 05ah, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh ; 0x01f0
        DB 076h, 008h, 0ffh, 076h, 006h                ; 0x0200
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x0205 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 010h          ; 0x020a
        DB 026h, 080h, 03fh, 000h, 074h, 03bh, 01eh, 068h, 040h, 016h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0210
        CALL    FAR PTR @Op1_14b6$qnv                  ; 0x0220 9a +st3 -> (1,0x14b6) EMITTED
        DB 083h, 0c4h, 008h, 00bh, 0f6h, 075h, 025h, 016h, 08dh, 046h, 0f6h ; 0x0225
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 06ah, 011h, 066h, 0ffh, 076h, 020h, 0ffh, 076h, 01eh ; 0x0230
        DB 0ffh, 076h, 01ch, 0ffh, 05eh, 018h, 083h, 0c4h, 012h, 08bh, 046h, 0fch, 02bh, 046h, 0f8h, 08bh ; 0x0240
        DB 0f0h, 0ebh, 007h, 0c4h, 05eh, 010h, 026h, 0c6h, 007h, 000h, 0c4h, 05eh, 006h, 066h, 08bh, 046h ; 0x0250
        DB 018h, 066h, 026h, 089h, 087h, 00dh, 001h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 01ch, 066h, 026h ; 0x0260
        DB 089h, 087h, 011h, 001h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 020h, 066h, 026h, 089h, 087h, 015h ; 0x0270
        DB 001h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 014h, 066h, 026h, 089h, 087h, 008h, 001h, 0c4h, 05eh ; 0x0280
        DB 006h, 026h, 0c6h, 087h, 00ch, 001h, 001h, 08bh, 046h, 006h, 005h, 000h, 001h, 0ffh, 076h, 008h ; 0x0290
        DB 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0b9h, 008h, 000h ; 0x02a0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x02aa 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h                                        ; 0x02af
        DB 05eh, 006h, 026h, 08bh, 087h, 002h, 001h, 003h, 0c6h, 0c4h, 05eh, 006h, 026h, 089h, 087h, 006h ; 0x02b0
        DB 001h, 0ffh, 076h, 026h, 0ffh, 076h, 024h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0b9h, 008h, 000h ; 0x02c0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x02d0 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 087h, 006h, 001h, 0c4h, 05eh, 024h ; 0x02d5
        DB 026h, 089h, 047h, 002h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x02e0
FN02ec:
@Op25_02ec$qnv:                          ; = FN02EC (the SEG25C wiring public)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x02ec
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 042h, 000h ; 0x02f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x02f9 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h                                  ; 0x02fe
        DB 066h, 068h, 01bh, 001h, 000h, 000h          ; 0x0300
        CALL    FAR PTR @Op22_054e$qnv                 ; 0x0306 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h                ; 0x030b
        DB 0fch, 089h, 046h, 0fah, 083h, 03eh, 03eh, 016h, 000h, 075h, 04ah, 06ah, 032h, 06ah, 000h, 016h ; 0x0310
        DB 08dh, 046h, 0bch, 050h                      ; 0x0320
        CALL    FAR PTR @Op1_1410$qnv                  ; 0x0324 9a +st3 -> (1,0x1410) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0bch, 0f4h    ; 0x0329
        DB 0ffh, 0c7h, 046h, 0beh, 000h, 000h, 0c7h, 046h, 0c4h, 0bch, 002h, 0c6h, 046h, 0cah, 004h, 0c6h ; 0x0330
        DB 046h, 0cch, 002h, 0c6h, 046h, 0cdh, 022h, 01eh, 068h, 042h, 016h, 016h, 08dh, 046h, 0ceh, 050h ; 0x0340
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x0350 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0bch, 050h ; 0x0355
        CALL    FAR PTR CREATEFONTINDIRECT                ; 0x035d 9a +st3 -> IMPORT#1:57 EMITTED
        DB 0a3h, 03eh, 016h, 066h, 083h, 07eh, 0fah, 000h, 00fh, 084h, 05ah, 001h, 016h, 08dh ; 0x0362
        DB 046h, 0eeh, 050h, 066h, 0ffh, 076h, 01eh, 0ffh, 076h, 01ch, 0ffh, 076h, 01ah, 0ffh, 076h, 018h ; 0x0370
        DB 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh ; 0x0380
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h ; 0x0390; e8 -> 0x01dc intra-cell
        DB 03ah, 0feh, 083h, 0c4h, 022h, 08bh, 076h, 0f0h, 08bh, 07eh, 0eeh, 083h, 07eh, 026h, 000h, 074h ; 0x03a0
        DB 026h, 0ffh, 076h, 026h, 016h, 08dh, 046h, 0f6h, 050h ; 0x03b0
        CALL    FAR PTR GETVIEWPORTORGEX                ; 0x03b9 9a +st3 -> IMPORT#1:473 EMITTED
        DB 003h, 076h                                  ; 0x03be
        DB 0f6h, 003h, 07eh, 0f8h, 0ffh, 076h, 026h, 016h, 08dh, 046h, 0f6h, 050h ; 0x03c0
        CALL    FAR PTR GETWINDOWORGEX                ; 0x03cc 9a +st3 -> IMPORT#1:475 EMITTED
        DB 02bh, 076h, 0f6h, 02bh, 07eh, 0f8h, 01eh, 068h, 048h, 016h, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x03d1
        DB 00ch, 066h, 068h, 003h, 000h, 021h, 044h, 056h, 057h, 08bh, 046h, 0f4h, 02bh, 046h, 0f0h, 050h ; 0x03e0
        DB 068h, 0c8h, 000h, 0ffh, 076h, 024h, 0ffh, 076h, 010h, 0ffh, 076h, 022h, 066h, 06ah, 000h ; 0x03f0
        CALL    FAR PTR CREATEWINDOW                ; 0x03ff 9a +st3 -> IMPORT#3:41 EMITTED
        DB 0c4h, 05eh, 0fah, 026h, 089h, 087h, 019h, 001h, 0c4h, 05eh, 0fah, 026h ; 0x0404
        DB 083h, 0bfh, 019h, 001h, 000h, 075h, 019h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0410
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x041d 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0e9h, 098h, 000h ; 0x0422
        DB 0c4h, 05eh, 0fah, 026h, 0ffh, 0b7h, 019h, 001h, 06ah, 030h, 0ffh, 036h, 03eh, 016h, 066h, 06ah ; 0x0430
        DB 000h                                        ; 0x0440
        CALL    FAR PTR SENDMESSAGE                ; 0x0441 9a +st3 -> IMPORT#3:111 EMITTED
        DB 0c4h, 05eh, 0fah, 026h, 0ffh, 0b7h, 019h, 001h, 068h, 013h ; 0x0446
        DB 004h, 06ah, 000h, 08bh, 046h, 0f2h, 02bh, 046h, 0eeh, 066h, 098h, 066h, 083h, 0c0h, 0fah, 066h ; 0x0450
        DB 050h                                        ; 0x0460
        CALL    FAR PTR SENDMESSAGE                ; 0x0461 9a +st3 -> IMPORT#3:111 EMITTED
        DB 0c4h, 05eh, 0fah, 026h, 0ffh, 0b7h, 019h, 001h, 068h, 013h ; 0x0466
        DB 004h, 06ah, 0ffh, 08bh, 046h, 0f2h, 02bh, 046h, 0eeh, 066h, 098h, 066h, 050h ; 0x0470
        CALL    FAR PTR SENDMESSAGE                ; 0x047d 9a +st3 -> IMPORT#3:111 EMITTED
        DB 0c7h, 046h, 0d8h, 016h, 000h, 0c7h, 046h, 0dah, 000h, 000h, 0c7h, 046h, 0dch, 000h ; 0x0482
        DB 000h, 0c7h, 046h, 0e2h, 000h, 000h, 0c7h, 046h, 0e4h, 000h, 000h, 08bh, 046h, 0f0h, 089h, 046h ; 0x0490
        DB 0e6h, 08bh, 046h, 0eeh, 089h, 046h, 0e8h, 08bh, 046h, 0f4h, 089h, 046h, 0eah, 08bh, 046h, 0eeh ; 0x04a0; e8 -> 0x4b34 cross-cell
        DB 005h, 0c8h, 000h, 089h, 046h, 0ech, 0c4h, 05eh, 0fah, 026h, 0ffh, 0b7h, 019h, 001h, 016h, 08dh ; 0x04b0
        DB 046h, 0d8h, 050h                            ; 0x04c0
        CALL    FAR PTR SETWINDOWPLACEMENT                ; 0x04c3 9a +st3 -> IMPORT#3:371 EMITTED
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05fh, 05eh ; 0x04c8
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x04d0
FN04d7:
@Op25_04d7$qnv:                          ; = FN04D7 (the SEG25C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x04d7
        DB 0d8h, 033h, 0c0h                            ; 0x04e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x04e3 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 0bfh, 019h, 001h ; 0x04e8
        DB 000h, 074h, 00dh, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 019h, 001h ; 0x04f0
        CALL    FAR PTR DESTROYWINDOW                ; 0x04fb 9a +st3 -> IMPORT#3:53 EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x0500
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x0506 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh                ; 0x050b
        DB 04dh, 0cbh                                  ; 0x0510
FN0512:
@Op25_0512$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0512
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x051e 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 00ch, 0c4h, 05eh, 006h, 026h, 08bh, 087h ; 0x0523
        DB 019h, 001h, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x0530
FN053c:
@Op25_053c$qnv:                          ; = FN053C (the SEG25C wiring public)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x053c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0540
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0548 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h                            ; 0x054d
        DB 026h, 0ffh, 0b7h, 019h, 001h, 06ah, 0f4h    ; 0x0550
        CALL    FAR PTR GETWINDOWWORD                ; 0x0557 9a +st3 -> IMPORT#3:133 EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x055c
FN0560:
@Op25_0560$qnv:                          ; = FN0560 (the SEG25C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0560
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x056c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 097h, 00ah, 001h, 026h, 08bh, 087h, 008h, 001h, 01fh, 05dh ; 0x0571
        DB 04dh, 0cbh                                  ; 0x0580
FN0582:
@Op25_0582$qnv:                          ; = FN0582 (the SEG25C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0582
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x058e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 08bh, 046h, 006h, 005h, 000h, 001h, 0ffh ; 0x0593
        DB 076h, 008h, 050h, 0b9h, 008h, 000h          ; 0x05a0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x05a6 9a +st3 -> (1,0x480f) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x05ab
FN05af:
@Op25_05af$qnv:                          ; = FN05AF (the SEG25C wiring public)
        DB 08ch                                        ; 0x05af
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x05b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x05bb 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 00ch, 001h, 000h, 074h, 03ch, 0c4h, 05eh, 006h, 026h, 080h ; 0x05c0
        DB 03fh, 000h, 074h, 033h, 08bh, 046h, 006h, 005h, 000h, 001h, 0ffh, 076h, 008h, 050h, 0ffh, 076h ; 0x05d0
        DB 008h, 0ffh, 076h, 006h, 06ah, 021h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 0b7h, 015h, 001h, 0c4h ; 0x05e0
        DB 05eh, 006h, 026h, 0ffh, 0b7h, 013h, 001h, 026h, 0ffh, 0b7h, 011h, 001h, 0c4h, 05eh, 006h, 026h ; 0x05f0
        DB 0ffh, 09fh, 00dh, 001h, 083h, 0c4h, 012h, 01fh, 05dh, 04dh, 0cbh ; 0x0600
FN060b:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x060b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0610
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0617 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h                      ; 0x061c
        DB 080h, 0bfh, 00ch, 001h, 000h, 074h, 02ah, 0c4h, 05eh, 006h, 026h, 080h, 03fh, 000h, 074h, 021h ; 0x0620
        DB 08bh, 046h, 006h, 005h, 000h, 001h, 0ffh, 076h, 008h, 050h, 066h, 0ffh, 076h, 00ah ; 0x0630
        CALL    FAR PTR @Op36_0f10$qnv                 ; 0x063e 9a +st3 -> (36,0x0f10) EMITTED
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 007h, 0b8h, 001h, 000h, 01fh, 05dh, 04dh ; 0x0643
        DB 0cbh, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh    ; 0x0650

SEG25C  ENDS
        END
