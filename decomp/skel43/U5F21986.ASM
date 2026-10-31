; U5F21986.ASM - UNLOCK.EXE ord-17 cell [0x15f2,0x1986) (916 B of 7474; seg 17 gid 0x1080, window_manager (api-slot/popup registry)).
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
; zone md5 7566d3c02ed5519e5760ddc08bd8bd63 fixups 14 span 916 B
; DEBT CLASSES: st3 -> (1,*) CRT x102, (11,*) x5, (19,*) x2, (20,*) x1, (21,*) x4, (22,*) x1, (25,*) x11, (28,*) x2, (29,*) x5, (36,*) x3, (38,*) x1, (40,*) x5, (5,*) x1, (IMP,*) x4 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op17_* set); IMP:x4 -> @OpIMP umbrellas (IMPORT#2 band, 1 modref, landed, no IMPORT.LIB rows); ; 3 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x9 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w5): TASM /ml /t; SEG17C group in both EXE RSPs target-offset order (this chain slots between the shrunk S43PB2A pad (now SEG16C only) and the new S43PB2C pad (SEG18C); DEF ordinal 17 by first appearance); WORD SEGDEF at the 0x15f2 start; mints 0 (zero standing scaffolds - zero publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w5, org run 20261024-0800, lane ExeW5. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        PUBLIC  @Op17_15f2$qnv
        PUBLIC  @Op17_161c$qnv
        PUBLIC  @Op17_1674$qnv
        PUBLIC  @Op17_1762$qnv
        PUBLIC  @Op17_17bb$qnv
        PUBLIC  @Op17_1876$qnv
        PUBLIC  @Op17_18cf$qnv
        PUBLIC  @Op17_1928$qnv

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_02a4$qnv:FAR

SEG17C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG17C

FN15f2:
@Op17_15f2$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x15f2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x15fe 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 0ebh, 00ah, 056h          ; 0x1603
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x1609 9a ff ff 00 00 - st3 -> (17,0x1876) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h                                  ; 0x160e
        DB 002h, 046h, 083h, 0feh, 008h, 07ch, 0f1h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x1610
FN161c:
@Op17_161c$qnv:                         ; mint @ 0x161c (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h    ; 0x002a (XL1628)
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1620
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1628 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h                            ; 0x162d
        DB 006h, 00bh, 0f6h, 07ch, 03ah, 083h, 0feh, 008h, 07dh, 035h, 08bh, 0deh, 06bh, 0dbh, 007h, 08bh ; 0x1630
        DB 087h, 06eh, 059h, 00bh, 087h, 070h, 059h, 074h, 026h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 08bh ; 0x1640
        DB 0deh, 06bh, 0dbh, 007h, 0ffh, 0b7h, 070h, 059h, 0ffh, 0b7h, 06eh, 059h, 08bh, 0deh, 06bh, 0dbh ; 0x1650
        DB 007h, 0c4h, 09fh, 06eh, 059h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 05eh ; 0x1660
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1670
FN1674:
@Op17_1674$qnv:                         ; mint @ 0x1674 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0082 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1680 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 08bh, 0deh, 06bh, 0dbh, 007h, 0ffh, 0b7h ; 0x1685
        DB 070h, 059h, 0ffh, 0b7h, 06eh, 059h, 08bh, 0deh, 06bh, 0dbh, 007h, 0c4h, 09fh, 06eh, 059h, 026h ; 0x1690
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x16a0
FN16ae:
        DB 08ch, 0d0h                                  ; 0x16ae
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x16b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x16ba 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x16bf
        DB 08bh, 076h, 006h, 08bh, 0deh, 06bh, 0dbh, 007h, 080h, 0bfh, 073h, 059h, 000h, 075h, 034h, 08bh ; 0x16c0
        DB 0deh, 06bh, 0dbh, 007h, 0ffh, 0b7h, 070h, 059h, 0ffh, 0b7h, 06eh, 059h, 08bh, 0deh, 06bh, 0dbh ; 0x16d0
        DB 007h, 0c4h, 09fh, 06eh, 059h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 05ch, 083h, 0c4h, 004h, 08bh ; 0x16e0
        DB 0deh, 06bh, 0dbh, 007h, 0c6h, 087h, 073h, 059h, 001h, 06ah, 001h, 056h, 00eh, 0e8h, 017h, 0fah ; 0x16f0; e8 -> 0x1117 cross-cell
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x1700
FN1708:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1708
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x1710
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1714 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 08bh, 0deh, 06bh    ; 0x1719
        DB 0dbh, 007h, 080h, 0bfh, 073h, 059h, 000h, 074h, 034h, 08bh, 0deh, 06bh, 0dbh, 007h, 0ffh, 0b7h ; 0x1720
        DB 070h, 059h, 0ffh, 0b7h, 06eh, 059h, 08bh, 0deh, 06bh, 0dbh, 007h, 0c4h, 09fh, 06eh, 059h, 026h ; 0x1730
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 060h, 083h, 0c4h, 004h, 08bh, 0deh, 06bh, 0dbh, 007h, 0c6h, 087h ; 0x1740
        DB 073h, 059h, 000h, 06ah, 0ffh, 056h, 00eh, 0e8h, 0bdh, 0f9h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh ; 0x1750; e8 -> 0x1117 cross-cell
        DB 04dh, 0cbh                                  ; 0x1760
FN1762:
@Op17_1762$qnv:                         ; mint @ 0x1762 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0170 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x176e 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 00bh, 0f6h, 07ch, 03bh, 083h, 0feh, 008h, 07dh, 036h ; 0x1773
        DB 08bh, 0deh, 06bh, 0dbh, 007h, 08bh, 087h, 06eh, 059h, 00bh, 087h, 070h, 059h, 074h, 027h, 08bh ; 0x1780
        DB 0deh, 06bh, 0dbh, 007h, 0c6h, 087h, 074h, 059h, 001h, 08bh, 0deh, 06bh, 0dbh, 007h, 080h, 0bfh ; 0x1790
        DB 072h, 059h, 000h, 075h, 009h                ; 0x17a0
        CALL    FAR PTR @Op21_02a4$qnv                 ; 0x17a5 9a +st3 -> (21,0x02a4) EMITTED
        DB 00ah, 0c0h, 074h, 008h, 056h, 00eh          ; 0x17aa
        DB 0e8h, 0fbh, 0feh, 083h, 0c4h, 002h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x17b0; e8 -> 0x16ae intra-cell
FN17bb:
@Op17_17bb$qnv:                         ; mint @ 0x17bb (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h    ; 0x01c9 (XL1628)
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x17c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x17c7 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h                      ; 0x17cc
        DB 00bh, 0f6h, 07ch, 03bh, 083h, 0feh, 008h, 07dh, 036h, 08bh, 0deh, 06bh, 0dbh, 007h, 08bh, 087h ; 0x17d0
        DB 06eh, 059h, 00bh, 087h, 070h, 059h, 074h, 027h, 08bh, 0deh, 06bh, 0dbh, 007h, 0c6h, 087h, 074h ; 0x17e0
        DB 059h, 000h, 08bh, 0deh, 06bh, 0dbh, 007h, 080h, 0bfh, 072h, 059h, 000h, 075h, 009h ; 0x17f0
        CALL    FAR PTR @Op21_02a4$qnv                 ; 0x17fe 9a +st3 -> (21,0x02a4) EMITTED
        DB 00ah, 0c0h, 074h, 008h, 056h, 00eh, 0e8h, 0fch, 0feh, 083h, 0c4h, 002h, 05eh ; 0x1803; e8 -> 0x1708 intra-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1810
FN1814:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1814
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1820 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 00bh, 0f6h, 07ch, 044h, 083h, 0feh, 008h ; 0x1825
        DB 07dh, 03fh, 08bh, 0deh, 06bh, 0dbh, 007h, 08bh, 087h, 06eh, 059h, 00bh, 087h, 070h, 059h, 074h ; 0x1830
        DB 030h, 08bh, 0deh, 06bh, 0dbh, 007h, 080h, 0bfh, 072h, 059h, 000h, 075h, 024h, 08ah, 046h, 008h ; 0x1840
        DB 050h, 08bh, 0deh, 06bh, 0dbh, 007h, 0ffh, 0b7h, 070h, 059h, 0ffh, 0b7h, 06eh, 059h, 08bh, 0deh ; 0x1850
        DB 06bh, 0dbh, 007h, 0c4h, 09fh, 06eh, 059h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 064h, 083h, 0c4h ; 0x1860
        DB 006h, 05eh, 01fh, 05dh, 04dh, 0cbh          ; 0x1870
FN1876:
@Op17_1876$qnv:                         ; mint @ 0x1876 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h    ; 0x0284 (XL1628)
        DB 033h, 0c0h                                  ; 0x1880
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1882 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 00bh, 0f6h, 07ch, 03bh, 083h ; 0x1887
        DB 0feh, 008h, 07dh, 036h, 08bh, 0deh, 06bh, 0dbh, 007h, 08bh, 087h, 06eh, 059h, 00bh, 087h, 070h ; 0x1890
        DB 059h, 074h, 027h, 08bh, 0deh, 06bh, 0dbh, 007h, 080h, 0bfh, 072h, 059h, 000h, 075h, 01bh, 08bh ; 0x18a0
        DB 0deh, 06bh, 0dbh, 007h, 080h, 0bfh, 074h, 059h, 000h, 074h, 007h, 056h, 00eh, 0e8h, 0eeh, 0fdh ; 0x18b0; e8 -> 0x16ae intra-cell
        DB 0ebh, 005h, 056h, 00eh, 0e8h, 041h, 0feh, 083h, 0c4h, 002h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x18c0; e8 -> 0x1708 intra-cell
FN18cf:
@Op17_18cf$qnv:                         ; mint @ 0x18cf (XL1628 provider round)
        DB 08ch    ; 0x02dd (XL1628)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x18d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x18db 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 00bh, 0f6h, 07ch, 03bh, 083h, 0feh, 008h, 07dh, 036h, 08bh, 0deh, 06bh ; 0x18e0
        DB 0dbh, 007h, 08bh, 087h, 06eh, 059h, 00bh, 087h, 070h, 059h, 074h, 027h, 066h, 0ffh, 076h, 00ah ; 0x18f0
        DB 0ffh, 076h, 008h, 08bh, 0deh, 06bh, 0dbh, 007h, 0ffh, 0b7h, 070h, 059h, 0ffh, 0b7h, 06eh, 059h ; 0x1900
        DB 08bh, 0deh, 06bh, 0dbh, 007h, 0c4h, 09fh, 06eh, 059h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 00ch ; 0x1910
        DB 083h, 0c4h, 00ah, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x1920
FN1928:
@Op17_1928$qnv:                         ; mint @ 0x1928 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh    ; 0x0336 (XL1628)
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x1930
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1934 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 00bh, 0f6h, 07ch    ; 0x1939
        DB 03ch, 083h, 0feh, 008h, 07dh, 037h, 08bh, 0deh, 06bh, 0dbh, 007h, 08bh, 087h, 06eh, 059h, 00bh ; 0x1940
        DB 087h, 070h, 059h, 074h, 028h, 0ffh, 076h, 008h, 08bh, 0deh, 06bh, 0dbh, 007h, 0ffh, 0b7h, 070h ; 0x1950
        DB 059h, 0ffh, 0b7h, 06eh, 059h, 08bh, 0deh, 06bh, 0dbh, 007h, 0c4h, 09fh, 06eh, 059h, 026h, 0c4h ; 0x1960
        DB 01fh, 026h, 0ffh, 05fh, 010h, 083h, 0c4h, 006h, 05eh, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h ; 0x1970
        DB 0c0h, 05eh, 01fh, 05dh, 04dh, 0cbh          ; 0x1980

SEG17C  ENDS
        END
