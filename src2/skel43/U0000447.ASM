; U0000447.ASM - UNLOCK.EXE ord-12 cell [0x0000,0x0447) (1095 B of 6693; seg 12 gid 0x1058, census).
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
; zone md5 f1245feff14419492e1b9f062e4eb2fb fixups 27 span 1095 B
; DEBT CLASSES: st3 -> (1,*) CRT x50, (10,*) x2, (17,*) x2, (18,*) x1, (19,*) x2, (20,*) x10, (21,*) x5, (29,*) x1, (30,*) x14, (31,*) x32, (33,*) x1, (35,*) x5, (36,*) x20, (38,*) x12, (5,*) x8, (8,*) x12 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op12_* set); IMP: none; ; 17 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG12C group in both EXE RSPs target-offset order (this chain slots between the SEG11C cells and the SEG13C cells; DEF ordinal 12 by first appearance; the S43PA4A pad retires - SEG12C was its only coverage); WORD SEGDEF at the 0x0000 start; mints 4 (the EXT43 @Op12_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op17_00f6$qnv:FAR
        EXTRN   @Op17_0127$qnv:FAR
        EXTRN   @Op18_00f0$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op31_5f66$qnv:FAR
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
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000c 9a +st3 -> (1,0x41cb) EMITTED
        DB 080h, 03eh, 008h, 00ch, 000h, 074h, 00fh, 0c6h, 006h, 008h, 00ch, 000h ; 0x0011
        CALL    FAR PTR @Op17_00f6$qnv                 ; 0x001d 9a +st3 -> (17,0x00f6) EMITTED
        DB 0c6h, 006h, 007h, 00ch, 001h, 01fh, 05dh, 04dh, 0cbh ; 0x0022
FN002b:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x002b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0030
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0037 9a +st3 -> (1,0x41cb) EMITTED
        DB 080h, 03eh, 006h, 00ch                      ; 0x003c
        DB 000h, 074h, 00fh                            ; 0x0040
        CALL    FAR PTR @Op17_0127$qnv                 ; 0x0043 9a +st3 -> (17,0x0127) EMITTED
        DB 0c6h, 006h, 006h, 00ch, 000h, 0c6h, 006h, 007h ; 0x0048
        DB 00ch, 000h, 01fh, 05dh, 04dh, 0cbh          ; 0x0050
FN0056:
@Op12_0056$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0056
        DB 033h, 0c0h                                  ; 0x0060
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0062 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x0067
        DB 0ffh, 076h, 006h                            ; 0x0070
        CALL    FAR PTR @Op18_00f0$qnv                 ; 0x0073 9a +st3 -> (18,0x00f0) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x0078
FN007f:
        DB 08ch                                        ; 0x007f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0080
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x008b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 036h, 03ah, 05ah, 0ffh, 036h, 038h, 05ah, 0c4h, 01eh, 038h, 05ah, 026h, 0c4h, 05fh, 001h ; 0x0090
        DB 026h, 0ffh, 01fh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x00a0
FN00aa:
@Op12_00aa$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x00aa
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x00b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00b6 9a +st3 -> (1,0x41cb) EMITTED
        DB 080h, 03eh, 006h, 00ch, 000h                ; 0x00bb
        DB 075h, 022h, 080h, 03eh, 007h, 00ch, 000h, 075h, 01bh, 066h, 0ffh, 076h, 006h, 0ffh, 036h, 03ah ; 0x00c0
        DB 05ah, 0ffh, 036h, 038h, 05ah, 0c4h, 01eh, 038h, 05ah, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh ; 0x00d0
        DB 004h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x00e0
FN00e8:
@Op12_00e8$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x00e8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x00f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00f4 9a +st3 -> (1,0x41cb) EMITTED
        DB 080h, 03eh, 006h, 00ch, 000h, 075h, 02ch    ; 0x00f9
        DB 080h, 03eh, 007h, 00ch, 000h, 075h, 025h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h ; 0x0100
        DB 00ah, 066h, 0ffh, 076h, 006h, 0ffh, 036h, 03ah, 05ah, 0ffh, 036h, 038h, 05ah, 0c4h, 01eh, 038h ; 0x0110
        DB 05ah, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 010h, 00eh, 0e8h, 0d0h, 0feh ; 0x0120; e8 -> 0x0000 intra-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0130
FN0134:
@Op12_0134$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0134
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0140 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah, 046h, 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh ; 0x0145
        DB 036h, 03ah, 05ah, 0ffh, 036h, 038h, 05ah, 0c4h, 01eh, 038h, 05ah, 026h, 0c4h, 05fh, 001h, 026h ; 0x0150
        DB 0ffh, 05fh, 00ch, 083h, 0c4h, 00ah, 00eh, 0e8h, 096h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0160; e8 -> 0x0000 intra-cell
FN016e:
@Op12_016e$qnv:
        DB 08ch, 0d0h                                  ; 0x016e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0170
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x017a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh                                        ; 0x017f
        DB 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 03ah, 05ah, 0ffh, 036h, 038h, 05ah, 0c4h, 01eh, 038h ; 0x0180
        DB 05ah, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 01ch, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x0190
FN01a0:
@Op12_01a0$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x01a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x01ac 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah, 046h, 006h, 050h, 0ffh, 036h, 03ah, 05ah, 0ffh, 036h, 038h, 05ah, 0c4h, 01eh, 038h ; 0x01b1
        DB 05ah, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 010h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x01c0
FN01d0:
@Op12_01d0$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x01d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x01dc 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 036h, 03ah, 05ah, 0ffh, 036h, 038h, 05ah, 0c4h, 01eh, 038h, 05ah, 026h, 0c4h, 05fh ; 0x01e1
        DB 001h, 026h, 0ffh, 05fh, 014h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x01f0
FN01fc:
@Op12_01fc$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x01fc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0200
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0209 9a +st3 -> (1,0x41cb) EMITTED
        DB 00eh, 0e8h                                  ; 0x020e; e8 -> 0x0000 intra-cell
        DB 0eeh, 0fdh, 00eh, 0e8h, 015h, 0feh, 080h, 03eh, 007h, 00ch, 000h, 074h, 014h, 06ah, 002h, 0ffh ; 0x0210; e8 -> 0x002b intra-cell
        DB 036h, 0c0h, 059h, 0ffh, 036h, 0beh, 059h, 0c4h, 01eh, 0beh, 059h, 026h, 0c4h, 05fh, 001h, 0ebh ; 0x0220
        DB 012h, 06ah, 000h, 0ffh, 036h, 03ah, 05ah, 0ffh, 036h, 038h, 05ah, 0c4h, 01eh, 038h, 05ah, 026h ; 0x0230
        DB 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 020h, 083h, 0c4h, 006h, 088h, 046h, 0fdh, 00eh, 0e8h, 0afh ; 0x0240; e8 -> 0x0000 intra-cell
        DB 0fdh, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0250
FN025b:
@Op12_025b$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x025b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0260
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0267 9a +st3 -> (1,0x41cb) EMITTED
        DB 080h, 03eh, 006h, 00ch                      ; 0x026c
        DB 000h, 074h, 007h, 0c6h, 006h, 006h, 00ch, 000h, 0ebh, 005h, 0c6h, 006h, 008h, 00ch, 001h, 01fh ; 0x0270
        DB 05dh, 04dh, 0cbh                            ; 0x0280
FN0283:
@Op12_0283$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0283
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x028f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 006h, 006h, 00ch, 001h, 01fh, 05dh, 04dh, 0cbh ; 0x0294
FN029d:
        DB 08ch, 0d0h, 090h                            ; 0x029d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x02a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x02a9 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 036h                                  ; 0x02ae
        DB 03ah, 05ah, 0ffh, 036h, 038h, 05ah, 0c4h, 01eh, 038h, 05ah, 026h, 0c4h, 05fh, 001h, 026h, 0ffh ; 0x02b0
        DB 05fh, 024h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x02c0
FN02c9:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x02c9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x02d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x02d5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x02da
        DB 0ffh, 036h, 03ah, 05ah, 0ffh, 036h, 038h, 05ah, 0c4h, 01eh, 038h, 05ah, 026h, 0c4h, 05fh, 001h ; 0x02e0
        DB 026h, 0ffh, 05fh, 018h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x02f0
FN02fb:
@Op12_02fb$qnv:                          ; = FN02FB (the SEG12C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x02fb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0300
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0307 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh                      ; 0x030c
        DB 076h, 006h, 0ffh, 036h, 03ah, 05ah, 0ffh, 036h, 038h, 05ah, 0c4h, 01eh, 038h, 05ah, 026h, 0c4h ; 0x0310
        DB 05fh, 001h, 026h, 0ffh, 05fh, 048h, 083h, 0c4h, 008h, 00eh, 0e8h, 0d3h, 0fch, 01fh, 05dh, 04dh ; 0x0320; e8 -> 0x0000 intra-cell
        DB 0cbh                                        ; 0x0330
FN0331:
@Op12_0331$qnv:                          ; = FN0331 (the SEG12C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0331
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x033e 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 006h, 0ffh, 036h, 03ah, 05ah, 0ffh, 036h, 038h, 05ah, 0c4h ; 0x0343
        DB 01eh, 038h, 05ah, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 04ch, 083h, 0c4h, 008h, 088h, 046h ; 0x0350
        DB 0fdh, 00eh, 0e8h, 09bh, 0fch, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0360; e8 -> 0x0000 intra-cell
FN036f:
@Op12_036f$qnv:                          ; = FN036F (the SEG12C wiring public)
        DB 08ch                                        ; 0x036f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0370
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x037b 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 006h, 0ffh, 036h, 03ah, 05ah, 0ffh, 036h, 038h, 05ah, 0c4h, 01eh, 038h, 05ah ; 0x0380
        DB 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 050h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 000h ; 0x0390
FN03a0:
@Op12_03a0$qnv:                          ; = FN03A0 (the SEG12C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x03a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x03ad 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a1h, 00ah, 00ch, 089h, 046h, 0fch, 08bh, 046h, 006h, 0a3h, 00ah, 00ch, 08bh, 046h ; 0x03b2
        DB 0fch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x03c0
FN03c8:
@Op12_03c8$qnv LABEL BYTE
        PUBLIC @Op12_03c8$qnv
        DB 08ch    ; 0x03c8 (mint @Op12_03c8$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh    ; 0x03c9
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x03d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x03d5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh          ; 0x03da
        DB 047h, 00ch, 066h, 089h, 046h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x03e0
        CALL    FAR PTR @Op31_5f66$qnv                 ; 0x03ec 9a +st3 -> (31,0x5f66) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x03f1
        DB 077h, 016h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 0fah, 026h, 0ffh, 037h ; 0x0400
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x040f 9a ff ff 00 00 - st3 -> (12,0x0447) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 00ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0413
FN041d:
@Op12_041d$qnv LABEL BYTE
        PUBLIC @Op12_041d$qnv
        DB 08ch    ; 0x041d (mint @Op12_041d$qnv)
        DB 0d0h, 090h    ; 0x041e
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0420
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0429 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h                                  ; 0x042e
        DB 06ah, 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0430
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x043c 9a ff ff 00 00 - st3 -> (12,0x0447) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh    ; 0x0440

SEG12C  ENDS
        END
