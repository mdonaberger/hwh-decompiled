; U05E7B10.ASM - UNLOCK.EXE ord-17 cell [0x05e7,0x0b10) (1321 B of 7474; seg 17 gid 0x1080, window_manager (api-slot/popup registry)).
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
; zone md5 92b8a7cf36fa26c6820b619b6f695508 fixups 35 span 1321 B
; DEBT CLASSES: st3 -> (1,*) CRT x102, (11,*) x5, (19,*) x2, (20,*) x1, (21,*) x4, (22,*) x1, (25,*) x11, (28,*) x2, (29,*) x5, (36,*) x3, (38,*) x1, (40,*) x5, (5,*) x1, (IMP,*) x4 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op17_* set); IMP:x4 -> @OpIMP umbrellas (IMPORT#2 band, 1 modref, landed, no IMPORT.LIB rows); ; 3 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x9 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w5): TASM /ml /t; SEG17C group in both EXE RSPs target-offset order (this chain slots between the shrunk S43PB2A pad (now SEG16C only) and the new S43PB2C pad (SEG18C); DEF ordinal 17 by first appearance); BYTE SEGDEF at the 0x05e7 start; mints 2 (the EXT43 @Op17_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w5, org run 20261024-0800, lane ExeW5. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_1d9c$qnv:FAR
        EXTRN   @Op1_14b6$qnv:FAR
        EXTRN   @Op1_156c$qnv:FAR
        EXTRN   @Op1_15dc$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op1_4831$qnv:FAR
        EXTRN   @Op21_1609$qnv:FAR
        EXTRN   @Op21_163e$qnv:FAR
        EXTRN   @Op25_0ede$qnv:FAR
        EXTRN   @Op29_0cc1$qnv:FAR
        EXTRN   @Op36_00d6$qnv:FAR
        EXTRN   OPENFILE:FAR

        PUBLIC  @Op17_05e7$qnv
        PUBLIC  @Op17_0619$qnv
        PUBLIC  @Op17_063e$qnv
        PUBLIC  @Op17_065d$qnv
        PUBLIC  @Op17_067c$qnv
        PUBLIC  @Op17_06b7$qnv
        PUBLIC  @Op17_07a6$qnv
        PUBLIC  @Op17_09b9$qnv
        PUBLIC  @Op17_0a15$qnv
        PUBLIC  @Op17_0a79$qnv

SEG17C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG17C

FN05e7:
@Op17_05e7$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x05e7
        DB 0d8h, 033h, 0c0h                            ; 0x05f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x05f3 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 01eh, 02ch, 012h, 066h, 026h, 083h, 07fh ; 0x05f8
        DB 078h, 000h, 074h, 011h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 02ch, 012h, 026h, 0ffh ; 0x0600
        DB 05fh, 078h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x0610
FN0619:
@Op17_0619$qnv:                          ; = FN0619 (the SEG17C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0619
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0620
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0625 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 008h, 000h, 074h          ; 0x062a
        DB 009h, 0ffh, 076h, 006h, 0ffh, 05eh, 008h, 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh ; 0x0630
FN063e:
@Op17_063e$qnv:
        DB 08ch, 0d0h                                  ; 0x063e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0640
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x064a 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h                                        ; 0x064f
        DB 083h, 07eh, 006h, 000h, 074h, 003h, 0ffh, 05eh, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x0650
FN065d:
@Op17_065d$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x065d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0660
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0669 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h                                  ; 0x066e
        DB 07eh, 006h, 000h, 074h, 003h, 0ffh, 05eh, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x0670
FN067c:
@Op17_067c$qnv:                          ; = FN067C (the SEG17C wiring public)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x067c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0680
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0688 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh                            ; 0x068d
        DB 006h, 000h, 074h, 01fh, 0ffh, 076h, 01eh, 0ffh, 076h, 01ch, 066h, 0ffh, 076h, 018h, 066h, 0ffh ; 0x0690
        DB 076h, 014h, 066h, 0ffh, 076h, 010h, 066h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 05eh, 006h ; 0x06a0
        DB 083h, 0c4h, 016h, 01fh, 05dh, 04dh, 0cbh    ; 0x06b0
FN06b7:
@Op17_06b7$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x06b7
        DB 0d8h, 033h, 0c0h                            ; 0x06c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x06c3 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 027h, 066h ; 0x06c8
        DB 0ffh, 076h, 01ch, 08dh, 046h, 014h, 08ch, 0d2h, 0b9h, 008h, 000h ; 0x06d0
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x06db 9a +st3 -> (1,0x4831) EMITTED
        DB 08dh, 046h, 00ch, 08ch, 0d2h, 0b9h, 008h, 000h ; 0x06e0
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x06e8 9a +st3 -> (1,0x4831) EMITTED
        DB 0ffh, 076h, 00ah                            ; 0x06ed
        DB 0ffh, 05eh, 006h, 083h, 0c4h, 016h, 01fh, 05dh, 04dh, 0cbh ; 0x06f0
FN06fa:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x06fa
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0700
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0706 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h                ; 0x070b
        DB 074h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 05eh ; 0x0710
        DB 006h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x0720
FN0728:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0728
        DB 08eh, 0d8h, 0b8h, 002h, 000h                ; 0x0730
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0735 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c7h, 046h, 0fch, 000h, 000h, 066h          ; 0x073a
        DB 083h, 07eh, 00eh, 000h, 074h, 017h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x0740
        DB 076h, 006h, 0ffh, 05eh, 00eh, 083h, 0c4h, 008h, 0b4h, 000h, 089h, 046h, 0fch, 08ah, 046h, 0fch ; 0x0750
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0760
FN0767:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0767
        DB 0d8h, 0b8h, 002h, 000h                      ; 0x0770
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0774 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c7h, 046h, 0fch, 000h, 000h, 066h, 083h    ; 0x0779
        DB 07eh, 00eh, 000h, 074h, 017h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0780
        DB 006h, 0ffh, 05eh, 00eh, 083h, 0c4h, 008h, 0b4h, 000h, 089h, 046h, 0fch, 08ah, 046h, 0fch, 08dh ; 0x0790
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x07a0
FN07a6:
@Op17_07a6$qnv:                         ; mint @ 0x07a6 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h    ; 0x01bf (XL1628)
        DB 033h, 0c0h                                  ; 0x07b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x07b2 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 0ebh, 01fh, 0ffh, 076h, 008h, 0ffh ; 0x07b7
        DB 076h, 006h, 08bh, 0c6h, 06bh, 0c0h, 006h, 005h, 050h, 058h, 01eh, 050h ; 0x07c0
        CALL    FAR PTR @Op11_1d9c$qnv                 ; 0x07cc 9a +st3 -> (11,0x1d9c) EMITTED
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 002h, 0ebh, 034h, 046h, 03bh, 036h, 064h, 00ch, 07ch ; 0x07d1
        DB 0dbh, 083h, 03eh, 064h, 00ch, 014h, 07dh, 026h, 0a1h, 064h, 00ch, 06bh, 0c0h, 006h, 08ch, 0dah ; 0x07e0
        DB 005h, 050h, 058h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0b9h, 006h, 000h ; 0x07f0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x07fe 9a +st3 -> (1,0x480f) EMITTED
        DB 0ffh, 006h, 064h, 00ch, 0b0h, 001h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h ; 0x0803
        DB 05eh, 01fh, 05dh, 04dh, 0cbh                ; 0x0810
FN0815:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0815
        DB 0c0h                                        ; 0x0820
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0821 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h, 006h, 00bh, 0c0h, 074h, 01eh, 03dh, 001h, 000h ; 0x0826
        DB 074h, 010h, 03dh, 002h, 000h, 074h, 002h, 0ebh, 014h, 08ch, 0dah, 0b8h, 06eh, 00ch, 01fh, 05dh ; 0x0830
        DB 04dh, 0cbh, 08ch, 0dah, 0b8h, 072h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0ebh, 000h, 08ch, 0dah, 0b8h ; 0x0840
        DB 077h, 00ch, 01fh, 05dh, 04dh, 0cbh          ; 0x0850
FN0856:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0856
        DB 0b8h, 002h, 000h                            ; 0x0860
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0863 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0868
        CALL    FAR PTR @Op1_15dc$qnv                  ; 0x0870 9a +st3 -> (1,0x15dc) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0f0h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0875
        CALL    FAR PTR @Op1_15dc$qnv                  ; 0x0880 9a +st3 -> (1,0x15dc) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0f8h, 08bh, 0c6h, 003h, 0c7h, 089h, 046h ; 0x0885
        DB 0fch, 083h, 07eh, 0fch, 008h, 07eh, 010h, 0b8h, 008h, 000h, 02bh, 0c7h, 08bh, 0f0h, 0c4h, 05eh ; 0x0890
        DB 006h, 003h, 0deh, 026h, 0c6h, 007h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x08a0
        DB 0ffh, 076h, 006h                            ; 0x08b0
        CALL    FAR PTR @Op1_14b6$qnv                  ; 0x08b3 9a +st3 -> (1,0x14b6) EMITTED
        DB 083h, 0c4h, 008h, 05fh, 05eh, 08dh, 066h, 0feh ; 0x08b8
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x08c0
FN08c4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 040h ; 0x08c4
        DB 000h                                        ; 0x08d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x08d1 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ch, 00bh, 0f6h, 00fh, 08ch, 095h, 000h ; 0x08d6
        DB 03bh, 036h, 064h, 00ch, 00fh, 08dh, 08dh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh ; 0x08e0
        DB 046h, 0deh, 050h                            ; 0x08f0
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x08f3 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 066h, 083h, 07eh, 00eh, 000h ; 0x08f8
        DB 074h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0deh, 050h, 00eh, 0e8h, 045h ; 0x0900; e8 -> 0x0856 intra-cell
        DB 0ffh, 083h, 0c4h, 008h, 0ffh, 076h, 00ah, 00eh, 0e8h, 0fah, 0feh, 083h, 0c4h, 002h, 052h, 050h ; 0x0910; e8 -> 0x0815 intra-cell
        DB 016h, 08dh, 046h, 0deh, 050h                ; 0x0920
        CALL    FAR PTR @Op1_14b6$qnv                  ; 0x0925 9a +st3 -> (1,0x14b6) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h          ; 0x092a
        DB 0beh, 050h, 016h, 08dh, 046h, 0deh, 050h    ; 0x0930
        CALL    FAR PTR @Op25_0ede$qnv                 ; 0x0937 9a +st3 -> (25,0x0ede) EMITTED
        DB 083h, 0c4h, 008h, 0ffh                      ; 0x093c
        DB 076h, 014h, 0ffh, 076h, 012h, 016h, 08dh, 046h, 0beh, 050h, 08bh, 0deh, 06bh, 0dbh, 006h, 066h ; 0x0940
        DB 0ffh, 0b7h, 052h, 058h, 08bh, 0deh, 06bh, 0dbh, 006h, 0ffh, 0b7h, 050h, 058h ; 0x0950
        CALL    FAR PTR @Op36_00d6$qnv                 ; 0x095d 9a +st3 -> (36,0x00d6) EMITTED
        DB 083h, 0c4h, 00eh, 0c4h, 05eh, 016h, 026h, 089h, 007h, 0b0h, 001h, 05eh, 08dh, 066h ; 0x0962
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0970
FN097f:
        DB 08ch                                        ; 0x097f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0980
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x098c 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 0fch, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 06ah, 000h, 0ffh ; 0x0991
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 015h, 0ffh, 083h ; 0x09a0; e8 -> 0x08c4 intra-cell
        DB 0c4h, 014h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x09b0
FN09b9:
@Op17_09b9$qnv:                         ; mint @ 0x09b9 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x03d2 (XL1628)
        DB 01eh, 08eh, 0d8h, 0b8h, 002h, 000h          ; 0x09c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x09c6 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h                            ; 0x09cb
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x09ce 9a +st3 -> (29,0x0cc1) EMITTED
        DB 016h, 08dh, 046h, 0fch, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h, 06ah ; 0x09d3
        DB 000h, 056h, 06ah, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0d6h, 0feh, 083h, 0c4h ; 0x09e0; e8 -> 0x08c4 intra-cell
        DB 014h, 00ah, 0c0h, 075h, 007h, 0c7h, 046h, 0fch, 0d5h, 0ffh, 0ebh, 00eh, 083h, 07eh, 0fch, 000h ; 0x09f0
        DB 075h, 002h, 0ebh, 006h, 046h, 083h, 0feh, 014h, 07ch, 0c4h, 08bh, 046h, 0fch, 05eh, 08dh, 066h ; 0x0a00
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x0a10
FN0a15:
@Op17_0a15$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x0a15
        DB 006h, 001h                                  ; 0x0a20
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a22 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 033h, 0f6h, 0ebh, 021h          ; 0x0a27
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0a2d 9a +st3 -> (29,0x0cc1) EMITTED
        DB 08ah, 046h, 00ch, 050h, 016h, 08dh, 086h, 0f8h, 0feh, 050h ; 0x0a32
        CALL    FAR PTR @Op21_1609$qnv                 ; 0x0a3c 9a +st3 -> (21,0x1609) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 0f8h, 083h, 0ffh, 0ffh, 074h, 002h, 0ebh, 01ch, 046h, 016h, 08dh ; 0x0a41
        DB 086h, 0f8h, 0feh, 050h, 056h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x0a50; e8 -> 0x097f intra-cell
        DB 01dh, 0ffh, 083h, 0c4h, 00ch, 00ah, 0c0h, 075h, 0c4h ; 0x0a60
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0a69 9a +st3 -> (29,0x0cc1) EMITTED
        DB 08bh, 0c7h                                  ; 0x0a6e
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0a70
FN0a79:
@Op17_0a79$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0a79
        DB 01eh, 08eh, 0d8h, 0b8h, 006h, 001h          ; 0x0a80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a86 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 033h, 0f6h, 0ebh                ; 0x0a8b
        DB 01ch, 08ah, 046h, 00ch, 050h, 016h, 08dh, 086h, 0f8h, 0feh, 050h ; 0x0a90
        CALL    FAR PTR @Op21_163e$qnv                 ; 0x0a9b 9a +st3 -> (21,0x163e) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 0f8h, 083h, 0ffh, 0ffh, 074h, 002h, 0ebh, 01ch, 046h, 016h, 08dh, 086h ; 0x0aa0
        DB 0f8h, 0feh, 050h, 056h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0beh ; 0x0ab0; e8 -> 0x097f intra-cell
        DB 0feh, 083h, 0c4h, 00ch, 00ah, 0c0h, 075h, 0c9h, 08bh, 0c7h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x0ac0
        DB 05dh, 04dh, 0cbh                            ; 0x0ad0
FN0ad3:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 08ah, 000h ; 0x0ad3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ae0 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 086h, 074h, 0ffh ; 0x0ae5
        DB 050h, 068h, 000h, 040h                      ; 0x0af0
        CALL    FAR PTR OPENFILE                ; 0x0af4 9a +st3 -> IMPORT#2:74 EMITTED
        DB 089h, 046h, 0fch, 083h, 07eh, 0fch, 0ffh    ; 0x0af9
        DB 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0b00

SEG17C  ENDS
        END
