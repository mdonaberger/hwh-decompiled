; U9861D32.ASM - UNLOCK.EXE ord-17 cell [0x1986,0x1d32) (940 B of 7474; seg 17 gid 0x1080, window_manager (api-slot/popup registry)).
; NEAR TWIN (re-measured this round, the exe_twin.py law): equal len 7,474; fixup tables IDENTICAL (174/174); data differs at 430 B in 130 clusters of the per-binary DGROUP-immediate class (
;         [0x0078,0x007a) [0x0084,0x0091) [0x009b,0x00a6) [0x00d3,0x00d5)
;         [0x00e9,0x00eb) [0x010a,0x0113) [0x011d,0x011f) [0x013a,0x013c)
;         [0x0146,0x0148) [0x01b6,0x01b8) [0x01c2,0x01c4) [0x01ed,0x01ef)
;         [0x01f9,0x01fb) [0x0224,0x0226) [0x023c,0x023e) [0x026a,0x026c)
;         [0x0282,0x0284) [0x02ab,0x02ad) [0x02bd,0x02bf) [0x02dd,0x02df)
;         [0x02fc,0x02fe) [0x031f,0x0321) [0x0335,0x0337) [0x035e,0x0360)
;         [0x0376,0x0378) [0x03a0,0x03a2) [0x03b6,0x03b8) [0x03e0,0x03f8)
;         [0x0408,0x040a) [0x0428,0x042a) [0x043a,0x043c) [0x0462,0x0464)
;         [0x0472,0x0474) [0x049a,0x049c) [0x04a9,0x04ab) [0x04c9,0x04cb)
;         [0x04dc,0x04de) [0x04fc,0x04fe) [0x0508,0x050a) [0x0525,0x0527)
;         [0x0538,0x053a) [0x0558,0x055a) [0x0568,0x056a) [0x058b,0x058d)
;         [0x059d,0x059f) [0x05c2,0x05c4) [0x05da,0x05dc) [0x05fa,0x05fc)
;         [0x060c,0x060e) [0x07c8,0x07ca) [0x07dd,0x07f3) [0x0805,0x0807)
;         [0x083c,0x0847) [0x0850,0x0852) [0x08e2,0x08e4) [0x0952,0x095d)
;         [0x0bbf,0x0bc5) [0x0c4d,0x0c4f) [0x0cc2,0x0cc4) [0x0cde,0x0ce0)
;         [0x0d41,0x0d43) [0x0d6e,0x0d74) [0x0e0d,0x0e13) [0x0e1e,0x0e24)
;         [0x0e2f,0x0e31) [0x0e76,0x0e7c) [0x0e89,0x0e8f) [0x0ee1,0x0ee7)
;         [0x0f0b,0x0f20) [0x0f4a,0x0f50) [0x0f59,0x0f5f) [0x0f8e,0x0f94)
;         [0x0fa1,0x0fa7) [0x0fd7,0x0fdd) [0x0fe6,0x0fec) [0x1030,0x1036)
;         [0x1045,0x104b) [0x108a,0x1090) [0x1099,0x109f) [0x10a8,0x10ae)
;         [0x10bf,0x10d2) [0x10fc,0x1102) [0x114e,0x1154) [0x115e,0x1160)
;         [0x116a,0x1175) [0x11a7,0x11af) [0x11b8,0x11ba) [0x1265,0x126b)
;         [0x1556,0x155c) [0x1565,0x156b) [0x1641,0x1647) [0x1656,0x1665)
;         [0x1690,0x169f) [0x16ca,0x16cc) [0x16d6,0x16e5) [0x16f6,0x16f8)
;         [0x1724,0x1726) [0x1730,0x173f) [0x1750,0x1752) [0x1787,0x178d)
;         [0x1796,0x1798) [0x17a0,0x17a2) [0x17e0,0x17e6) [0x17ef,0x17f1)
;         [0x17f9,0x17fb) [0x1839,0x183f) [0x1848,0x184a) [0x1858,0x1867)
;         [0x189b,0x18a1) [0x18aa,0x18ac) [0x18b6,0x18b8) [0x18f4,0x18fa)
;         [0x190a,0x1919) [0x194d,0x1953) [0x195f,0x196e) [0x19ab,0x19b1)
;         [0x19c2,0x19d1) [0x1a05,0x1a0b) [0x1a20,0x1a2f) [0x1a76,0x1a7c)
;         [0x1a89,0x1a98) [0x1acc,0x1ad2) [0x1adb,0x1aea) [0x1b27,0x1b2d)
;         [0x1b44,0x1b53) [0x1b87,0x1b8d) [0x1ba0,0x1baf) [0x1bdb,0x1be1)
;         [0x1bea,0x1bec) [0x1c00,0x1c0f)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 89 fns (1E-class) 7,035 B + 17 runs 439 B = 7,474 checksum-true (both binaries, identical span tables); 174 fixups by-tgt 1:102 11:9 17:20 19:2 20:1 21:4 22:1 25:13 28:3 29:5 36:3 38:1 40:5 5:1 IMP:4; by-stype st2 5 / st3 160 / st5 9; 150 far-call sites.; 4 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 10a204eaad42bd9ea55e65ea6cbb7ace fixups 15 span 940 B
; DEBT CLASSES: st3 -> (1,*) CRT x102, (11,*) x5, (19,*) x2, (20,*) x1, (21,*) x4, (22,*) x1, (25,*) x11, (28,*) x2, (29,*) x5, (36,*) x3, (38,*) x1, (40,*) x5, (5,*) x1, (IMP,*) x4 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op17_* set); IMP:x4 -> @OpIMP umbrellas (IMPORT#2 band, 1 modref, landed, no IMPORT.LIB rows); ; 3 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x9 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w5): TASM /ml /t; SEG17C group in both EXE RSPs target-offset order (this chain slots between the shrunk S43PB2A pad (now SEG16C only) and the new S43PB2C pad (SEG18C); DEF ordinal 17 by first appearance); WORD SEGDEF at the 0x1986 start; mints 0 (zero standing scaffolds - zero publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w5, org run 20261024-0800, lane ExeW5. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        PUBLIC  @Op17_1986$qnv
        PUBLIC  @Op17_19e0$qnv
        PUBLIC  @Op17_1a51$qnv
        PUBLIC  @Op17_1aa7$qnv
        PUBLIC  @Op17_1b02$qnv
        PUBLIC  @Op17_1b62$qnv
        PUBLIC  @Op17_1bbe$qnv
        PUBLIC  @Op17_1c77$qnv
        PUBLIC  @Op17_1c94$qnv
        PUBLIC  @Op17_1cb1$qnv
        PUBLIC  @Op17_1ccf$qnv
        PUBLIC  @Op17_1ce6$qnv

        EXTRN   @Op11_1148$qnv:FAR
        EXTRN   @Op11_1214$qnv:FAR
        EXTRN   @Op11_1260$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op28_0a68$qnv:FAR

SEG17C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG17C

FN1986:
@Op17_1986$qnv:                         ; mint @ 0x1986 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h    ; 0x0000 (XL1628)
        DB 033h, 0c0h                                  ; 0x1990
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1992 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 00bh, 0f6h, 07ch, 03ch, 083h ; 0x1997
        DB 0feh, 008h, 07dh, 037h, 08bh, 0deh, 06bh, 0dbh, 007h, 08bh, 087h, 06eh, 059h, 00bh, 087h, 070h ; 0x19a0
        DB 059h, 074h, 028h, 066h, 0ffh, 076h, 00ch, 066h, 0ffh, 076h, 008h, 08bh, 0deh, 06bh, 0dbh, 007h ; 0x19b0
        DB 0ffh, 0b7h, 070h, 059h, 0ffh, 0b7h, 06eh, 059h, 08bh, 0deh, 06bh, 0dbh, 007h, 0c4h, 09fh, 06eh ; 0x19c0
        DB 059h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 028h, 083h, 0c4h, 00ch, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x19d0
FN19e0:
@Op17_19e0$qnv:                         ; mint @ 0x19e0 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x005a (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x19ec 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 00bh, 0f6h, 07ch, 042h, 083h, 0feh, 008h, 07dh, 03dh, 08bh, 0deh ; 0x19f1
        DB 06bh, 0dbh, 007h, 08bh, 087h, 06eh, 059h, 00bh, 087h, 070h, 059h, 074h, 02eh, 0ffh, 076h, 00eh ; 0x1a00
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 08bh, 0deh, 06bh, 0dbh, 007h, 0ffh, 0b7h ; 0x1a10
        DB 070h, 059h, 0ffh, 0b7h, 06eh, 059h, 08bh, 0deh, 06bh, 0dbh, 007h, 0c4h, 09fh, 06eh, 059h, 026h ; 0x1a20
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 02ch, 083h, 0c4h, 00ch, 0ebh, 011h, 0c4h, 05eh, 00ch, 066h, 033h ; 0x1a30
        DB 0c0h, 066h, 026h, 089h, 007h, 0c4h, 05eh, 008h, 066h, 026h, 089h, 007h, 05eh, 01fh, 05dh, 04dh ; 0x1a40
        DB 0cbh                                        ; 0x1a50
FN1a51:
@Op17_1a51$qnv:                         ; mint @ 0x1a51 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x00cb (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1a5d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 00bh, 0f6h, 07ch, 038h, 083h, 0feh, 008h, 07dh, 033h, 08bh ; 0x1a62
        DB 0deh, 06bh, 0dbh, 007h, 08bh, 087h, 06eh, 059h, 00bh, 087h, 070h, 059h, 074h, 024h, 066h, 0ffh ; 0x1a70
        DB 076h, 008h, 08bh, 0deh, 06bh, 0dbh, 007h, 0ffh, 0b7h, 070h, 059h, 0ffh, 0b7h, 06eh, 059h, 08bh ; 0x1a80
        DB 0deh, 06bh, 0dbh, 007h, 0c4h, 09fh, 06eh, 059h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 038h, 083h ; 0x1a90
        DB 0c4h, 008h, 05eh, 01fh, 05dh, 04dh, 0cbh    ; 0x1aa0
FN1aa7:
@Op17_1aa7$qnv:                         ; mint @ 0x1aa7 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh    ; 0x0121 (XL1628)
        DB 0d8h, 033h, 0c0h                            ; 0x1ab0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1ab3 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 00bh, 0f6h, 07ch, 039h ; 0x1ab8
        DB 083h, 0feh, 008h, 07dh, 034h, 08bh, 0deh, 06bh, 0dbh, 007h, 08bh, 087h, 06eh, 059h, 00bh, 087h ; 0x1ac0
        DB 070h, 059h, 074h, 025h, 08bh, 0deh, 06bh, 0dbh, 007h, 0ffh, 0b7h, 070h, 059h, 0ffh, 0b7h, 06eh ; 0x1ad0
        DB 059h, 08bh, 0deh, 06bh, 0dbh, 007h, 0c4h, 09fh, 06eh, 059h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x1ae0
        DB 040h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 05eh, 01fh, 05dh ; 0x1af0
        DB 04dh, 0cbh                                  ; 0x1b00
FN1b02:
@Op17_1b02$qnv:                         ; mint @ 0x1b02 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x017c (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b0e 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 00bh, 0f6h, 07ch, 042h, 083h, 0feh, 008h, 07dh, 03dh ; 0x1b13
        DB 08bh, 0deh, 06bh, 0dbh, 007h, 08bh, 087h, 06eh, 059h, 00bh, 087h, 070h, 059h, 074h, 02eh, 066h ; 0x1b20
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 066h, 0ffh, 076h, 008h, 08bh, 0deh, 06bh ; 0x1b30
        DB 0dbh, 007h, 0ffh, 0b7h, 070h, 059h, 0ffh, 0b7h, 06eh, 059h, 08bh, 0deh, 06bh, 0dbh, 007h, 0c4h ; 0x1b40
        DB 09fh, 06eh, 059h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 01ch, 083h, 0c4h, 010h, 05eh, 01fh, 05dh ; 0x1b50
        DB 04dh, 0cbh                                  ; 0x1b60
FN1b62:
@Op17_1b62$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1b62
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b6e 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 00bh, 0f6h, 07ch, 03eh, 083h, 0feh, 008h, 07dh, 039h ; 0x1b73
        DB 08bh, 0deh, 06bh, 0dbh, 007h, 08bh, 087h, 06eh, 059h, 00bh, 087h, 070h, 059h, 074h, 02ah, 0ffh ; 0x1b80
        DB 076h, 00eh, 0ffh, 076h, 00ch, 066h, 0ffh, 076h, 008h, 08bh, 0deh, 06bh, 0dbh, 007h, 0ffh, 0b7h ; 0x1b90
        DB 070h, 059h, 0ffh, 0b7h, 06eh, 059h, 08bh, 0deh, 06bh, 0dbh, 007h, 0c4h, 09fh, 06eh, 059h, 026h ; 0x1ba0
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 020h, 083h, 0c4h, 00ch, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x1bb0
FN1bbe:
@Op17_1bbe$qnv:
        DB 08ch, 0d0h                                  ; 0x1bbe
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1bc0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1bca 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x1bcf
        DB 033h, 0f6h, 0ebh, 051h, 08bh, 0deh, 06bh, 0dbh, 007h, 08bh, 087h, 06eh, 059h, 00bh, 087h, 070h ; 0x1bd0
        DB 059h, 074h, 041h, 08bh, 0deh, 06bh, 0dbh, 007h, 080h, 0bfh, 072h, 059h, 000h, 074h, 035h, 066h ; 0x1be0
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 0deh, 06bh, 0dbh, 007h, 0ffh, 0b7h ; 0x1bf0
        DB 070h, 059h, 0ffh, 0b7h, 06eh, 059h, 08bh, 0deh, 06bh, 0dbh, 007h, 0c4h, 09fh, 06eh, 059h, 026h ; 0x1c00
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 074h, 083h, 0c4h, 00ch, 00ah, 0c0h, 074h, 007h, 0b0h, 001h, 05eh ; 0x1c10
        DB 01fh, 05dh, 04dh, 0cbh, 046h, 083h, 0feh, 008h, 07ch, 0aah, 0b0h, 000h, 05eh, 01fh, 05dh, 04dh ; 0x1c20
        DB 0cbh                                        ; 0x1c30
FN1c31:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1c31
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c3d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 0ebh, 00dh, 08ah, 046h, 006h, 050h, 056h, 00eh, 0e8h, 0c4h, 0fbh ; 0x1c42; e8 -> 0x1814 cross-cell
        DB 083h, 0c4h, 004h, 046h, 083h, 0feh, 008h, 07ch, 0eeh, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x1c50
FN1c5e:
        DB 08ch, 0d0h                                  ; 0x1c5e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1c60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c6a 9a +st3 -> (1,0x41cb) EMITTED
        DB 033h                                        ; 0x1c6f
        DB 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh    ; 0x02ea (XL1628)
@Op17_1c77$qnv:                         ; mint @ 0x1c77 (XL1628 provider round)
        DB 004h, 000h, 090h, 020h, 00ah, 000h    ; 0x02f1 (XL1628)
        DD      FAR PTR @Op17_1ce6$qnv        ; 0x1c7d DD +st3 (XL1628 X-plane)
        DB 043h, 04eh, 061h, 074h, 069h, 076h, 065h, 053h, 063h, 072h, 06fh, 06ch, 06ch, 042h, 061h    ; 0x02fb (XL1628)
        DB 072h, 020h, 02ah, 000h    ; 0x030a (XL1628)
@Op17_1c94$qnv:                         ; mint @ 0x1c94 (XL1628 provider round)
        DB 004h, 000h, 090h, 020h, 00ah, 000h    ; 0x030e (XL1628)
        DD      FAR PTR @Op11_1214$qnv        ; 0x1c9a DD +st3 (XL1628 X-plane)
        DB 043h, 043h    ; 0x0318 (XL1628)
        DB 075h, 073h, 074h, 06fh, 06dh, 053h, 063h, 072h, 06fh, 06ch, 06ch, 042h, 061h, 072h, 020h, 02ah ; 0x1ca0
        DB 000h    ; 0x032a (XL1628)
@Op17_1cb1$qnv:                         ; mint @ 0x1cb1 (XL1628 provider round)
        DB 004h, 000h, 090h, 020h, 00ah, 000h    ; 0x032b (XL1628)
        DD      FAR PTR @Op11_1148$qnv        ; 0x1cb7 DD +st3 (XL1628 X-plane)
        DB 043h, 047h, 065h, 06eh, 065h    ; 0x0335 (XL1628)
        DB 072h, 069h, 063h, 053h, 063h, 072h, 06fh, 06ch, 06ch, 042h, 061h, 072h, 020h, 02ah, 000h    ; 0x033a (XL1628)
@Op17_1ccf$qnv:                         ; mint @ 0x1ccf (XL1628 provider round)
        DB 004h    ; 0x0349 (XL1628)
        DB 000h, 010h, 020h, 00ah, 000h    ; 0x034a (XL1628)
        DD      FAR PTR @Op11_1260$qnv        ; 0x1cd5 DD +st3 (XL1628 X-plane)
        DB 043h, 053h, 063h, 072h, 06fh, 06ch, 06ch    ; 0x0353 (XL1628)
        DB 042h, 061h, 072h, 020h, 02ah, 000h    ; 0x035a (XL1628)
@Op17_1ce6$qnv:                         ; mint @ 0x1ce6 (XL1628 provider round)
        DB 02ah, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h    ; 0x0360 (XL1628)
        DB 038h, 000h, 044h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1cf0
        DB 002h, 000h, 002h, 000h    ; 0x037a (XL1628)
        DD      FAR PTR @Op28_0a68$qnv        ; 0x1d04 DD +st3 (XL1628 X-plane)
        DB 005h, 000h, 048h, 000h, 043h, 04eh, 061h, 074h    ; 0x0382 (XL1628)
        DB 069h, 076h, 065h, 053h, 063h, 072h, 06fh, 06ch, 06ch, 042h, 061h, 072h, 000h, 000h    ; 0x038a (XL1628)
        DD      FAR PTR @Op11_1260$qnv        ; 0x1d1e DD +st3 (XL1628 X-plane)
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h    ; 0x039c (XL1628)
        DB 000h, 000h                                  ; 0x1d30

; DEBT rows:
;   0x1c7d st3 -> (17,0x1ce6)
;   0x1c9a st3 -> (11,0x1214)
;   0x1cb7 st3 -> (11,0x1148)
;   0x1cd5 st3 -> (11,0x1260)
;   0x1d04 st3 -> (28,0x0a68)
;   0x1d1e st3 -> (11,0x1260)

SEG17C  ENDS
        END
