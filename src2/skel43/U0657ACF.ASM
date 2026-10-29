; U0657ACF.ASM - UNLOCK.EXE ord-25 cell [0x0657,0x0acf) (1144 B of 7999; seg 25 gid 0x10c0, census).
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
; zone md5 8939e0dfca7965f0577d26145bf59e8f fixups 43 span 1144 B
; DEBT CLASSES: st3 -> (1,*) CRT x96, (11,*) x13, (19,*) x4, (20,*) x17, (21,*) x22, (22,*) x5, (23,*) x1, (31,*) x1, (35,*) x5, (36,*) x3, (37,*) x29, (4,*) x1, (IMP,*) x18 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op25_* set); IMP:x21 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; 8 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x4 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG25C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PB2F pad (now SEG23C..SEG24C; ticket 001-exe-w8, the PB2F tail shrink) and before the SEG26C cells; DEF ordinal 25 by first appearance); BYTE SEGDEF at the 0x0657 start; mints 3 (the EXT43 @Op25_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_129e$qnv:FAR
        EXTRN   @Op11_13d9$qnv:FAR
        EXTRN   @Op11_179c$qnv:FAR
        EXTRN   @Op11_17d7$qnv:FAR
        EXTRN   @Op11_1878$qnv:FAR
        EXTRN   @Op11_18b5$qnv:FAR
        EXTRN   @Op11_195c$qnv:FAR
        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op1_153a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_02a4$qnv:FAR
        EXTRN   @Op36_00d6$qnv:FAR
        EXTRN   ENABLEWINDOW:FAR
        EXTRN   SENDMESSAGE:FAR
        EXTRN   SHOWWINDOW:FAR

        PUBLIC  @Op25_06c3$qnv
        PUBLIC  @Op25_06eb$qnv
        PUBLIC  @Op25_097f$qnv, @Op25_0aa5$qnv, @Op25_0a6e$qnv, @Op25_09fd$qnv, @Op25_0929$qnv, @Op25_0779$qnv, @Op25_0724$qnv, @Op25_068d$qnv, @Op25_0657$qnv
        PUBLIC  @Op25_074e$qnv
        PUBLIC  @Op25_07e9$qnv
        PUBLIC  @Op25_082f$qnv
        PUBLIC  @Op25_085c$qnv
        PUBLIC  @Op25_099b$qnv
        PUBLIC  @Op25_09c3$qnv
        PUBLIC  @Op25_0a3a$qnv

SEG25C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG25C

FN0657:
@Op25_0657$qnv:                         ; mint @ 0x0657 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh    ; 0x0000 (XL1628)
        DB 0d8h, 033h, 0c0h                            ; 0x0660
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0663 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op21_02a4$qnv                 ; 0x0668 9a +st3 -> (21,0x02a4) EMITTED
        DB 00ah, 0c0h, 074h                            ; 0x066d
        DB 00fh, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 019h, 001h, 06ah, 004h ; 0x0670
        CALL    FAR PTR SHOWWINDOW                ; 0x067b 9a +st3 -> IMPORT#3:42 EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 00ch, 001h, 001h, 01fh, 05dh, 04dh, 0cbh ; 0x0680
FN068d:
@Op25_068d$qnv:                         ; mint @ 0x068d (XL1628 provider round)
        DB 08ch, 0d0h, 090h    ; 0x0036 (XL1628)
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0690
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0699 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op21_02a4$qnv                 ; 0x069e 9a +st3 -> (21,0x02a4) EMITTED
        DB 00ah, 0c0h, 074h, 00fh, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 019h, 001h, 06ah ; 0x06a3
        DB 000h                                        ; 0x06b0
        CALL    FAR PTR SHOWWINDOW                ; 0x06b1 9a +st3 -> IMPORT#3:42 EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 00ch, 001h, 000h, 01fh ; 0x06b6
        DB 05dh, 04dh, 0cbh                            ; 0x06c0
FN06c3:
@Op25_06c3$qnv:                          ; = FN06C3 (the SEG25C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x06c3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x06cf 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 019h, 001h, 08ah, 046h, 00ah, 0b4h ; 0x06d4
        DB 000h, 050h                                  ; 0x06e0
        CALL    FAR PTR ENABLEWINDOW                ; 0x06e2 9a +st3 -> IMPORT#3:34 EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x06e7
FN06eb:
@Op25_06eb$qnv:                          ; = FN06EB (the SEG25C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x06eb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x06f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x06f7 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h                      ; 0x06fc
        DB 080h, 0bfh, 00ch, 001h, 000h, 074h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 046h ; 0x0700; e8 -> 0x0657 intra-cell
        DB 0ffh, 0ebh, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 070h, 0ffh, 083h, 0c4h, 004h ; 0x0710; e8 -> 0x068d intra-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0720
FN0724:
@Op25_0724$qnv:                         ; mint @ 0x0724 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x00cd (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0730 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 019h, 001h, 068h, 006h, 004h ; 0x0735
        DB 06ah, 000h, 066h, 06ah, 000h                ; 0x0740
        CALL    FAR PTR SENDMESSAGE                ; 0x0745 9a +st3 -> IMPORT#3:111 EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x074a
FN074e:
@Op25_074e$qnv:
        DB 08ch, 0d0h                                  ; 0x074e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0750
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x075a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h                                        ; 0x075f
        DB 05eh, 006h, 026h, 0ffh, 0b7h, 019h, 001h, 068h, 003h, 004h, 06ah, 000h, 066h, 0ffh, 076h, 00ah ; 0x0760
        CALL    FAR PTR SENDMESSAGE                ; 0x0770 9a +st3 -> IMPORT#3:111 EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0775
FN0779:
@Op25_0779$qnv:                         ; mint @ 0x0779 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0122 (XL1628)
        DB 01eh, 08eh, 0d8h, 0b8h, 000h, 001h          ; 0x0780
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0786 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0ffh, 076h, 008h                ; 0x078b
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 08dh, 0ffh, 083h, 0c4h, 004h, 08bh, 0f8h, 0beh, 001h, 000h, 0ebh ; 0x0790; e8 -> 0x0724 intra-cell
        DB 039h, 016h, 08dh, 086h, 0feh, 0feh, 050h, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x07a0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x07ae 9a ff ff 00 00 - st3 -> (25,0x07e9) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 00ah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 086h, 0feh ; 0x07b3
        DB 0feh, 050h                                  ; 0x07c0
        CALL    FAR PTR @Op1_153a$qnv                  ; 0x07c2 9a +st3 -> (1,0x153a) EMITTED
        DB 083h, 0c4h, 008h, 00bh, 0c0h, 075h, 00bh, 08bh, 0c6h ; 0x07c7
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 046h, 03bh, 0f7h, 07eh, 0c3h, 033h, 0c0h ; 0x07d0
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x07e0
FN07e9:
@Op25_07e9$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x07e9
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x07f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x07f6 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh                ; 0x07fb
        DB 0b7h, 019h, 001h, 068h, 008h, 004h, 08bh, 046h, 00ah, 048h, 050h, 066h, 0ffh, 076h, 00ch ; 0x0800
        CALL    FAR PTR SENDMESSAGE                ; 0x080f 9a +st3 -> IMPORT#3:111 EMITTED
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 0ffh, 074h ; 0x0814
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0820
FN082f:
@Op25_082f$qnv:
        DB 08ch                                        ; 0x082f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0830
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x083b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 019h, 001h, 068h, 00eh, 004h, 08bh, 046h, 00ah, 048h, 050h ; 0x0840
        DB 066h, 06ah, 000h                            ; 0x0850
        CALL    FAR PTR SENDMESSAGE                ; 0x0853 9a +st3 -> IMPORT#3:111 EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0858
FN085c:
@Op25_085c$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x085c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0860
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0869 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh                                  ; 0x086e
        DB 006h, 026h, 0ffh, 0b7h, 019h, 001h, 068h, 007h, 004h, 06ah, 000h, 066h, 06ah, 000h ; 0x0870
        CALL    FAR PTR SENDMESSAGE                ; 0x087e 9a +st3 -> IMPORT#3:111 EMITTED
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 0ffh, 075h, 004h ; 0x0883
        DB 033h, 0c0h, 0ebh, 004h, 08bh, 046h, 0fah, 040h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 000h ; 0x0890
FN08a0:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02ah, 001h ; 0x08a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x08ad 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c7h, 046h, 0fch, 0ffh, 0ffh, 033h, 0f6h, 0c6h, 046h, 0fbh, 000h, 016h, 08dh ; 0x08b2
        DB 086h, 0d4h, 0feh, 050h, 01eh, 068h, 054h, 016h ; 0x08c0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x08c8 9a ff ff 00 00 - st3 -> (25,0x0ede) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 008h                            ; 0x08cd
        DB 016h, 08dh, 086h, 0f4h, 0feh, 050h, 016h, 08dh, 086h, 0d4h, 0feh, 050h, 066h, 06ah, 000h, 06ah ; 0x08d0
        DB 007h                                        ; 0x08e0
        CALL    FAR PTR @Op36_00d6$qnv                 ; 0x08e1 9a +st3 -> (36,0x00d6) EMITTED
        DB 083h, 0c4h, 00eh, 016h, 08dh, 046h, 0fbh, 050h, 016h, 08dh ; 0x08e6
        DB 046h, 0fch, 050h, 066h, 06ah, 001h, 066h, 06ah, 001h, 016h, 08dh, 086h, 0f4h, 0feh, 050h ; 0x08f0
        CALL    FAR PTR @Op11_129e$qnv                 ; 0x08ff 9a +st3 -> (11,0x129e) EMITTED
        DB 083h, 0c4h, 014h, 08bh, 0f0h, 00bh, 0f6h, 074h, 011h, 056h, 01eh, 068h ; 0x0904
        DB 081h, 016h, 01eh, 068h, 05eh, 016h          ; 0x0910
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x0916 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 046h                ; 0x091b
        DB 0fch, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0920
FN0929:
@Op25_0929$qnv:                         ; mint @ 0x0929 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x02d2 (XL1628)
        DB 01eh, 08eh, 0d8h, 0b8h, 002h, 001h          ; 0x0930
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0936 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 086h, 0fch, 0feh                ; 0x093b
        DB 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah    ; 0x0940
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0947 9a ff ff 00 00 - st3 -> (25,0x0ede) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 008h, 0ffh                      ; 0x094c
        DB 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 086h, 0fch, 0feh, 050h, 066h, 06ah, 000h, 06ah, 007h ; 0x0950
        CALL    FAR PTR @Op36_00d6$qnv                 ; 0x0960 9a +st3 -> (36,0x00d6) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 046h, 0fch, 083h, 07eh, 0fch, 000h, 075h ; 0x0965
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0970
FN097f:
@Op25_097f$qnv:                          ; = FN097F (the SEG25C wiring public)
        DB 08ch                                        ; 0x097f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0980
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x098b 9a +st3 -> (1,0x41cb) EMITTED
        DB 00eh, 0e8h, 00ch, 0ffh, 0a3h, 052h, 016h, 01fh, 05dh, 04dh, 0cbh ; 0x0990; e8 -> 0x08a0 intra-cell
FN099b:
@Op25_099b$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x099b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x09a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x09a7 9a +st3 -> (1,0x41cb) EMITTED
        DB 083h, 03eh, 052h, 016h                      ; 0x09ac
        DB 0ffh, 074h, 00ch, 0ffh, 036h, 052h, 016h    ; 0x09b0
        CALL    FAR PTR @Op11_13d9$qnv                 ; 0x09b7 9a +st3 -> (11,0x13d9) EMITTED
        DB 083h, 0c4h, 002h, 01fh                      ; 0x09bc
        DB 05dh, 04dh, 0cbh                            ; 0x09c0
FN09c3:
@Op25_09c3$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x09c3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x09cf 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 016h, 0ffh, 076h, 014h, 066h, 0ffh, 076h, 010h, 0ffh, 076h ; 0x09d4
        DB 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 052h ; 0x09e0
        DB 016h                                        ; 0x09f0
        CALL    FAR PTR @Op11_179c$qnv                 ; 0x09f1 9a +st3 -> (11,0x179c) EMITTED
        DB 083h, 0c4h, 014h, 01fh, 05dh, 04dh, 0cbh    ; 0x09f6
FN09fd:
@Op25_09fd$qnv:                         ; mint @ 0x09fd (XL1628 provider round)
        DB 08ch, 0d0h, 090h    ; 0x03a6 (XL1628)
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0a00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a09 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h                                  ; 0x0a0e
        DB 018h, 0ffh, 076h, 016h, 066h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x0a10
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 052h, 016h ; 0x0a20
        CALL    FAR PTR @Op11_1878$qnv                 ; 0x0a2e 9a +st3 -> (11,0x1878) EMITTED
        DB 083h, 0c4h, 016h, 01fh, 05dh, 04dh, 0cbh    ; 0x0a33
FN0a3a:
@Op25_0a3a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x0a3a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0a40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a46 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 010h, 0ffh                ; 0x0a4b
        DB 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h ; 0x0a50
        DB 052h, 016h                                  ; 0x0a60
        CALL    FAR PTR @Op11_17d7$qnv                 ; 0x0a62 9a +st3 -> (11,0x17d7) EMITTED
        DB 083h, 0c4h, 010h, 01fh, 05dh, 04dh, 0cbh    ; 0x0a67
FN0a6e:
@Op25_0a6e$qnv:                         ; mint @ 0x0a6e (XL1628 provider round)
        DB 08ch, 0d0h    ; 0x0417 (XL1628)
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0a70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a7a 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h                                        ; 0x0a7f
        DB 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh ; 0x0a80
        DB 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 052h, 016h ; 0x0a90
        CALL    FAR PTR @Op11_18b5$qnv                 ; 0x0a99 9a +st3 -> (11,0x18b5) EMITTED
        DB 083h, 0c4h                                  ; 0x0a9e
        DB 012h, 01fh, 05dh, 04dh, 0cbh                ; 0x0aa0
FN0aa5:
@Op25_0aa5$qnv:                         ; mint @ 0x0aa5 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h    ; 0x044e (XL1628)
        DB 0c0h                                        ; 0x0ab0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ab1 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh ; 0x0ab6
        DB 036h, 052h, 016h                            ; 0x0ac0
        CALL    FAR PTR @Op11_195c$qnv                 ; 0x0ac3 9a +st3 -> (11,0x195c) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x0ac8

SEG25C  ENDS
        END
