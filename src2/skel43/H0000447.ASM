; H0000447.ASM - HH16.EXE ord-12 cell [0x0000,0x0447) (1095 B of 6693; seg 12 gid 0x1058, census).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 6,693; fixup TABLES DIFFER (194/194 records, identical soffset sets; 37 far-call targets shifted per binary: H -> 0x6056, 0x2bb0, 0x2c0c, 0x5f6a, 0x61bd, 0x5f6a, 0x6306, 0x2d55, 0x2bb0, 0x2c0c, 0x47e9, 0x47e9, 0x5f6a, 0x2d55, 0x2bb0, 0x2c0c, 0x2d55, 0x5f6a, 0x2a0f, 0x1784, 0x17cb, 0x2bb0, 0x2bb0, 0x2be1, 0x2be1, 0x3e52, 0x3e52, 0x1491, 0x1784, 0x17cb, 0x1491, 0x14ca, 0x1491, 0x14ca, 0x17cb, 0x2d55, 0x2d55, U -> 0x5f66, 0x2b35, 0x2b91, 0x5e7a, 0x60cd, 0x5e7a, 0x6216, 0x2cda, 0x2b35, 0x2b91, 0x46f9, 0x46f9, 0x5e7a, 0x2cda, 0x2b35, 0x2b91, 0x2cda, 0x5e7a, 0x2994, 0x173c, 0x1783, 0x2b35, 0x2b35, 0x2b66, 0x2b66, 0x3d62, 0x3d62, 0x144d, 0x173c, 0x1783, 0x144d, 0x1486, 0x144d, 0x1486, 0x1783, 0x2cda, 0x2cda); data differs at 200 B in 49 clusters of the per-binary DGROUP-immediate class (
;         [0x0013,0x001c) [0x0024,0x0026) [0x003e,0x0040) [0x004a,0x0051)
;         [0x0092,0x009c) [0x00bd,0x00c6) [0x00cf,0x00d9) [0x00fb,0x0104)
;         [0x0117,0x0121) [0x0151,0x015b) [0x0187,0x0191) [0x01b7,0x01c1)
;         [0x01e3,0x01ed) [0x0218,0x022b) [0x0235,0x023f) [0x026e,0x027e)
;         [0x0296,0x0298) [0x02b0,0x02ba) [0x02e2,0x02ec) [0x0314,0x031e)
;         [0x0349,0x0353) [0x0386,0x0390) [0x03b3,0x03be) [0x0463,0x0465)
;         [0x049b,0x049d) [0x050c,0x0512) [0x0569,0x056f) [0x05ea,0x05ec)
;         [0x06fc,0x06fe) [0x0769,0x076f) [0x08aa,0x08ac) [0x0960,0x0966)
;         [0x0aa1,0x0aa3) [0x0b58,0x0b5a) [0x0b7e,0x0b84) [0x0ce4,0x0cf2)
;         [0x0d03,0x0d09) [0x0e07,0x0e0d) [0x0f0b,0x0f0d) [0x0f20,0x0f22)
;         [0x0f5f,0x0f61) [0x1069,0x106f) [0x10e3,0x10e9) [0x10f5,0x10fb)
;         [0x1304,0x130a) [0x14f7,0x14fd) [0x151c,0x1522) [0x1678,0x167a)
;         [0x1691,0x1693)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 37 fns (1E-class) 4,945 B + 3 runs 1,748 B = 6,693 checksum-true (both binaries, identical span tables); 194 fixups by-tgt 1:50 10:2 12:17 17:2 18:1 19:2 20:10 21:5 29:1 30:14 31:32 33:1 35:5 36:20 38:12 5:8 8:12; by-stype st3 194; 194 far-call sites.
; zone md5 79ffdcb9908938fdf18e5b07c4f56a4e fixups 27 span 1095 B
; DEBT CLASSES: st3 -> (1,*) CRT x50, (10,*) x2, (17,*) x2, (18,*) x1, (19,*) x2, (20,*) x10, (21,*) x5, (29,*) x1, (30,*) x14, (31,*) x32, (33,*) x1, (35,*) x5, (36,*) x20, (38,*) x12, (5,*) x8, (8,*) x12 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op12_* set); IMP: none; ; 17 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG12C group in both EXE RSPs target-offset order (this chain slots between the SEG11C cells and the SEG13C cells; DEF ordinal 12 by first appearance; the S43PA4A pad retires - SEG12C was its only coverage); WORD SEGDEF at the 0x0000 start; mints 4 (the EXT43 @Op12_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op17_00f6$qnv:FAR
        EXTRN   @Op17_0127$qnv:FAR
        EXTRN   @Op18_00f0$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op31_6056$qnv:FAR
        EXTRN   @Op12_0447$qnv:FAR

        PUBLIC  @Op12_02fb$qnv
        PUBLIC  @Op12_0331$qnv
        PUBLIC  @Op12_036f$qnv
        PUBLIC  @Op12_03a0$qnv
        PUBLIC  @Op12_0056$qnv
        PUBLIC  @Op12_00aa$qnv
        PUBLIC  @Op12_00e8$qnv
        PUBLIC  @Op12_0134$qnv
        PUBLIC  @Op12_016e$qnv
        PUBLIC  @Op12_01a0$qnv
        PUBLIC  @Op12_01d0$qnv
        PUBLIC  @Op12_01fc$qnv
        PUBLIC  @Op12_025b$qnv
        PUBLIC  @Op12_0283$qnv

SEG12C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG12C

FN0000:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0xc 9a +st3 -> (1,0x41cb) EMITTED
        DB 080h, 03eh, 014h, 013h, 000h, 074h, 00fh, 0c6h, 006h, 014h, 013h, 000h ; ; 0x11
        CALL    FAR PTR @Op17_00f6$qnv                 ; ; 0x1d 9a +st3 -> (17,0x00f6) EMITTED
        DB 0c6h, 006h, 013h, 013h, 001h, 01fh, 05dh, 04dh, 0cbh ; ; 0x22
FN002b:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; ; 0x2b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; ; 0x30
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x37 9a +st3 -> (1,0x41cb) EMITTED
        DB 080h, 03eh, 012h, 013h                      ; ; 0x3c
        DB 000h, 074h, 00fh                            ; ; 0x40
        CALL    FAR PTR @Op17_0127$qnv                 ; ; 0x43 9a +st3 -> (17,0x0127) EMITTED
        DB 0c6h, 006h, 012h, 013h, 000h, 0c6h, 006h, 013h ; ; 0x48
        DB 013h, 000h, 01fh, 05dh, 04dh, 0cbh          ; ; 0x50
FN0056:
@Op12_0056$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; ; 0x56
        DB 033h, 0c0h                                  ; ; 0x60
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x62 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; ; 0x67
        DB 0ffh, 076h, 006h                            ; ; 0x70
        CALL    FAR PTR @Op18_00f0$qnv                 ; ; 0x73 9a +st3 -> (18,0x00f0) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; ; 0x78
FN007f:
        DB 08ch                                        ; ; 0x7f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x80
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x8b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 036h, 052h, 063h, 0ffh, 036h, 050h, 063h, 0c4h, 01eh, 050h, 063h, 026h, 0c4h, 05fh, 001h ; ; 0x90
        DB 026h, 0ffh, 01fh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; ; 0xa0
FN00aa:
@Op12_00aa$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; ; 0xaa
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; ; 0xb0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0xb6 9a +st3 -> (1,0x41cb) EMITTED
        DB 080h, 03eh, 012h, 013h, 000h                ; ; 0xbb
        DB 075h, 022h, 080h, 03eh, 013h, 013h, 000h, 075h, 01bh, 066h, 0ffh, 076h, 006h, 0ffh, 036h, 052h ; ; 0xc0
        DB 063h, 0ffh, 036h, 050h, 063h, 0c4h, 01eh, 050h, 063h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh ; ; 0xd0
        DB 004h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; ; 0xe0
FN00e8:
@Op12_00e8$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; ; 0xe8
        DB 08eh, 0d8h, 033h, 0c0h                      ; ; 0xf0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0xf4 9a +st3 -> (1,0x41cb) EMITTED
        DB 080h, 03eh, 012h, 013h, 000h, 075h, 02ch    ; ; 0xf9
        DB 080h, 03eh, 013h, 013h, 000h, 075h, 025h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h ; ; 0x100
        DB 00ah, 066h, 0ffh, 076h, 006h, 0ffh, 036h, 052h, 063h, 0ffh, 036h, 050h, 063h, 0c4h, 01eh, 050h ; ; 0x110
        DB 063h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 010h, 00eh, 0e8h, 0d0h, 0feh ; ; 0x120; e8 -> 0x0000 intra-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; ; 0x130
FN0134:
@Op12_0134$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x134
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x140 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah, 046h, 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh ; ; 0x145
        DB 036h, 052h, 063h, 0ffh, 036h, 050h, 063h, 0c4h, 01eh, 050h, 063h, 026h, 0c4h, 05fh, 001h, 026h ; ; 0x150
        DB 0ffh, 05fh, 00ch, 083h, 0c4h, 00ah, 00eh, 0e8h, 096h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0x160; e8 -> 0x0000 intra-cell
FN016e:
@Op12_016e$qnv:
        DB 08ch, 0d0h                                  ; ; 0x16e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x170
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x17a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh                                        ; ; 0x17f
        DB 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 052h, 063h, 0ffh, 036h, 050h, 063h, 0c4h, 01eh, 050h ; ; 0x180
        DB 063h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 01ch, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; ; 0x190
FN01a0:
@Op12_01a0$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1ac 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah, 046h, 006h, 050h, 0ffh, 036h, 052h, 063h, 0ffh, 036h, 050h, 063h, 0c4h, 01eh, 050h ; ; 0x1b1
        DB 063h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 010h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; ; 0x1c0
FN01d0:
@Op12_01d0$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1dc 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 036h, 052h, 063h, 0ffh, 036h, 050h, 063h, 0c4h, 01eh, 050h, 063h, 026h, 0c4h, 05fh ; ; 0x1e1
        DB 001h, 026h, 0ffh, 05fh, 014h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; ; 0x1f0
FN01fc:
@Op12_01fc$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; ; 0x1fc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; ; 0x200
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x209 9a +st3 -> (1,0x41cb) EMITTED
        DB 00eh, 0e8h                                  ; ; 0x20e; e8 -> 0x0000 intra-cell
        DB 0eeh, 0fdh, 00eh, 0e8h, 015h, 0feh, 080h, 03eh, 013h, 013h, 000h, 074h, 014h, 06ah, 002h, 0ffh ; ; 0x210; e8 -> 0x002b intra-cell
        DB 036h, 0d8h, 062h, 0ffh, 036h, 0d6h, 062h, 0c4h, 01eh, 0d6h, 062h, 026h, 0c4h, 05fh, 001h, 0ebh ; ; 0x220
        DB 012h, 06ah, 000h, 0ffh, 036h, 052h, 063h, 0ffh, 036h, 050h, 063h, 0c4h, 01eh, 050h, 063h, 026h ; ; 0x230
        DB 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 020h, 083h, 0c4h, 006h, 088h, 046h, 0fdh, 00eh, 0e8h, 0afh ; ; 0x240; e8 -> 0x0000 intra-cell
        DB 0fdh, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0x250
FN025b:
@Op12_025b$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; ; 0x25b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; ; 0x260
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x267 9a +st3 -> (1,0x41cb) EMITTED
        DB 080h, 03eh, 012h, 013h                      ; ; 0x26c
        DB 000h, 074h, 007h, 0c6h, 006h, 012h, 013h, 000h, 0ebh, 005h, 0c6h, 006h, 014h, 013h, 001h, 01fh ; ; 0x270
        DB 05dh, 04dh, 0cbh                            ; ; 0x280
FN0283:
@Op12_0283$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x283
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x28f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 006h, 012h, 013h, 001h, 01fh, 05dh, 04dh, 0cbh ; ; 0x294
FN029d:
        DB 08ch, 0d0h, 090h                            ; ; 0x29d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x2a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x2a9 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 036h                                  ; ; 0x2ae
        DB 052h, 063h, 0ffh, 036h, 050h, 063h, 0c4h, 01eh, 050h, 063h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh ; ; 0x2b0
        DB 05fh, 024h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; ; 0x2c0
FN02c9:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; ; 0x2c9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; ; 0x2d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x2d5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; ; 0x2da
        DB 0ffh, 036h, 052h, 063h, 0ffh, 036h, 050h, 063h, 0c4h, 01eh, 050h, 063h, 026h, 0c4h, 05fh, 001h ; ; 0x2e0
        DB 026h, 0ffh, 05fh, 018h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; ; 0x2f0
FN02fb:
@Op12_02fb$qnv:                          ; = FN02FB (the SEG12C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; ; 0x2fb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; ; 0x300
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x307 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh                      ; ; 0x30c
        DB 076h, 006h, 0ffh, 036h, 052h, 063h, 0ffh, 036h, 050h, 063h, 0c4h, 01eh, 050h, 063h, 026h, 0c4h ; ; 0x310
        DB 05fh, 001h, 026h, 0ffh, 05fh, 048h, 083h, 0c4h, 008h, 00eh, 0e8h, 0d3h, 0fch, 01fh, 05dh, 04dh ; ; 0x320; e8 -> 0x0000 intra-cell
        DB 0cbh                                        ; ; 0x330
FN0331:
@Op12_0331$qnv:                          ; = FN0331 (the SEG12C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; ; 0x331
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x33e 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 006h, 0ffh, 036h, 052h, 063h, 0ffh, 036h, 050h, 063h, 0c4h ; ; 0x343
        DB 01eh, 050h, 063h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 04ch, 083h, 0c4h, 008h, 088h, 046h ; ; 0x350
        DB 0fdh, 00eh, 0e8h, 09bh, 0fch, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0x360; e8 -> 0x0000 intra-cell
FN036f:
@Op12_036f$qnv:                          ; = FN036F (the SEG12C wiring public)
        DB 08ch                                        ; ; 0x36f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x370
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x37b 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 006h, 0ffh, 036h, 052h, 063h, 0ffh, 036h, 050h, 063h, 0c4h, 01eh, 050h, 063h ; ; 0x380
        DB 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 050h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 000h ; ; 0x390
FN03a0:
@Op12_03a0$qnv:                          ; = FN03A0 (the SEG12C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; ; 0x3a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x3ad 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a1h, 016h, 013h, 089h, 046h, 0fch, 08bh, 046h, 006h, 0a3h, 016h, 013h, 08bh, 046h ; ; 0x3b2
        DB 0fch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0x3c0
FN03c8:
@Op12_03c8$qnv LABEL BYTE
        PUBLIC @Op12_03c8$qnv
        DB 08ch    ; 0x03c8 (mint @Op12_03c8$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh    ; 0x03c9
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; ; 0x3d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x3d5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh          ; ; 0x3da
        DB 047h, 00ch, 066h, 089h, 046h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; ; 0x3e0
        CALL    FAR PTR @Op31_6056$qnv                 ; ; 0x3ec 9a +st3 -> (31,0x6056) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 0c4h, 05eh, 006h, 026h, 0ffh ; ; 0x3f1
        DB 077h, 016h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 0fah, 026h, 0ffh, 037h ; ; 0x400
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; ; 0x40e 9a ff ff 00 00 - st3 -> (12,0x0447) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 00ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0x413
FN041d:
@Op12_041d$qnv LABEL BYTE
        PUBLIC @Op12_041d$qnv
        DB 08ch    ; 0x041d (mint @Op12_041d$qnv)
        DB 0d0h, 090h    ; 0x041e
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x420
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x429 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h                                  ; ; 0x42e
        DB 06ah, 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; ; 0x430
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; ; 0x43b 9a ff ff 00 00 - st3 -> (12,0x0447) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh    ; ; 0x440

SEG12C  ENDS
        END
