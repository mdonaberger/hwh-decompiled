; UB641D71.ASM - UNLOCK.EXE ord-21 cell [0x1b64,0x1d71) (525 B of 7537; seg 21 gid 0x10a0, census).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 7,537; fixup TABLES DIFFER (314/314 records, identical soffset sets; 2 far-call targets shifted per binary: H -> 0x5f30, 0x0d8b, U -> 0x5e40, 0x0d82); data differs at 436 B in 93 clusters of the per-binary DGROUP-immediate class (
;         [0x0108,0x010e) [0x013e,0x0144) [0x0153,0x0159) [0x0168,0x016e)
;         [0x018d,0x018f) [0x019d,0x019f) [0x01a7,0x01a9) [0x01b5,0x01b7)
;         [0x01e2,0x01e4) [0x01f4,0x01f6) [0x0238,0x0245) [0x02b6,0x02b8)
;         [0x02ee,0x02f0) [0x0308,0x030a) [0x0322,0x0324) [0x0343,0x0345)
;         [0x0353,0x0355) [0x0366,0x0368) [0x038b,0x039c) [0x0419,0x0427)
;         [0x0518,0x051a) [0x0541,0x0547) [0x0592,0x0594) [0x05bc,0x05be)
;         [0x0622,0x0624) [0x063e,0x0640) [0x06d1,0x06d7) [0x06f0,0x06fa)
;         [0x0745,0x075a) [0x0764,0x076e) [0x077b,0x0785) [0x0792,0x079c)
;         [0x07a9,0x07b4) [0x07d6,0x07e7) [0x0834,0x0836) [0x0f94,0x0fa2)
;         [0x0feb,0x0ff1) [0x100b,0x1011) [0x1020,0x1022) [0x1098,0x10a4)
;         [0x10ed,0x10ef) [0x113c,0x1141) [0x11a6,0x11ac) [0x11c0,0x11c2)
;         [0x11cc,0x11d6) [0x1219,0x122a) [0x1237,0x1239) [0x1254,0x125d)
;         [0x1266,0x126b) [0x1540,0x1545) [0x154d,0x1557) [0x1567,0x1569)
;         [0x1575,0x157d) [0x1588,0x158a) [0x1596,0x159e) [0x15c3,0x15cd)
;         [0x15f1,0x15fb) [0x1626,0x1630) [0x165b,0x1665) [0x1689,0x1693)
;         [0x16b7,0x16c1) [0x16e2,0x16ec) [0x170d,0x1717) [0x1761,0x1763)
;         [0x1770,0x177a) [0x179f,0x17a9) [0x17d0,0x17da) [0x1801,0x180b)
;         [0x182c,0x1836) [0x185b,0x1865) [0x188a,0x1894) [0x18cd,0x18d7)
;         [0x18fe,0x1908) [0x1932,0x193c) [0x1963,0x196d) [0x19a1,0x19ab)
;         [0x19d3,0x19dd) [0x1a05,0x1a0f) [0x1a37,0x1a41) [0x1a69,0x1a73)
;         [0x1aa1,0x1aab) [0x1ad8,0x1ae2) [0x1b12,0x1b1c) [0x1b4c,0x1b56)
;         [0x1b83,0x1b8d) [0x1bba,0x1bc4) [0x1c64,0x1c6e) [0x1c96,0x1ca0)
;         [0x1cc8,0x1cd2) [0x1cf5,0x1d06) [0x1d12,0x1d18) [0x1d23,0x1d25)
;         [0x1d44,0x1d4e)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 97 fns (1E-class) 6,633 B + 9 runs 904 B = 7,537 checksum-true (both binaries, identical span tables); 314 fixups by-tgt 1:102 10:4 11:3 16:2 17:4 18:71 19:4 20:10 21:33 23:4 25:5 26:2 29:10 31:3 33:2 36:7 37:1 38:6 4:5 40:3 5:1 IMP:32; by-stype st2 9 / st3 268 / st5 37; 191 far-call sites.; 32 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 5db5c0d073513b33d782d8120e26ad52 fixups 14 span 525 B
; DEBT CLASSES: st3 -> (1,*) CRT x102, (10,*) x3, (11,*) x3, (16,*) x2, (17,*) x4, (18,*) x3, (19,*) x4, (20,*) x10, (23,*) x4, (25,*) x5, (29,*) x10, (31,*) x3, (33,*) x2, (36,*) x7, (37,*) x1, (38,*) x6, (4,*) x5, (40,*) x3, (5,*) x1, (IMP,*) x2 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op21_* set); IMP:x32 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; 11 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x37 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w9): TASM /ml /t; SEG21C group in both EXE RSPs target-offset order (this chain slots exactly where the S43PB2E pad was - between the SEG20C cells and the SEG22C cells; ticket 001-exe-w9, the S43PB2E retirement - SEG21C was its only coverage; DEF ordinal 21 by first appearance); WORD SEGDEF at the 0x1b64 start; mints 6 (the EXT43 @Op21_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w9, org run 20261024-1400, lane ExeW9. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op10_14cc$qnv:FAR
        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op29_0cc1$qnv:FAR
        EXTRN   @Op33_0a30$qnv:FAR

        PUBLIC  @Op21_1b9b$qnv
        PUBLIC  @Op21_1bf7$qnv
        PUBLIC  @Op21_1c3d$qnv
        PUBLIC  @Op21_1c7d$qnv
        PUBLIC  @Op21_1caf$qnv
        PUBLIC  @Op21_1d2d$qnv, @Op21_1d5c$qnv
        PUBLIC  @Op21_1bd2$qnv
        PUBLIC  @Op21_1ce1$qnv

SEG21C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG21C

FN1b64:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1b64
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b70 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x1b75 9a +st3 -> (29,0x0cc1) EMITTED
        DB 0ffh, 076h, 00ah, 066h, 0ffh, 076h          ; 0x1b7a
        DB 006h, 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh ; 0x1b80
        DB 026h, 0ffh, 05fh, 070h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x1b90
FN1b9b:
@Op21_1b9b$qnv:                          ; = FN1B9B (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x1b9b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1ba0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1ba7 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x1bac 9a +st3 -> (29,0x0cc1) EMITTED
        DB 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h, 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h ; 0x1bb1
        DB 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 074h, 083h, 0c4h, 00ah, 01fh, 05dh ; 0x1bc0
        DB 04dh, 0cbh                                  ; 0x1bd0
FN1bd2:
@Op21_1bd2$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1bd2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1bde 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 066h, 068h, 053h, 054h, 052h, 020h, 00eh, 0e8h, 092h, 0feh ; 0x1be3; e8 -> 0x1a82 cross-cell
        DB 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh    ; 0x1bf0
FN1bf7:
@Op21_1bf7$qnv:                          ; = FN1BF7 (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1bf7
        DB 0d8h, 0b8h, 004h, 000h                      ; 0x1c00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c04 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ah, 066h, 068h, 053h, 054h    ; 0x1c09
        DB 052h, 023h, 00eh, 0e8h, 06ch, 0feh, 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh ; 0x1c10; e8 -> 0x1a82 cross-cell
        DB 076h, 00ch, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1c20
        CALL    FAR PTR @Op33_0a30$qnv                 ; 0x1c2e 9a +st3 -> (33,0x0a30) EMITTED
        DB 083h, 0c4h, 00ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1c33
FN1c3d:
@Op21_1c3d$qnv:                          ; = FN1C3D (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h                            ; 0x1c3d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1c40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c49 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh                                  ; 0x1c4e
        DB 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x1c50
        DB 076h, 006h, 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h ; 0x1c60
        DB 01fh, 026h, 0ffh, 09fh, 094h, 000h, 083h, 0c4h, 014h, 01fh, 05dh, 04dh, 0cbh ; 0x1c70
FN1c7d:
@Op21_1c7d$qnv:                          ; = FN1C7D (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h                            ; 0x1c7d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1c80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c89 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h                                  ; 0x1c8e
        DB 008h, 0ffh, 076h, 006h, 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h ; 0x1c90
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 098h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x1ca0
FN1caf:
@Op21_1caf$qnv:                          ; = FN1CAF (the SEG21C wiring public)
        DB 08ch                                        ; 0x1caf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1cb0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1cbb 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh ; 0x1cc0
        DB 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 09ch, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh ; 0x1cd0
        DB 0cbh                                        ; 0x1ce0
FN1ce1:
@Op21_1ce1$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1ce1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1ced 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 04ch, 063h, 000h, 074h, 02fh, 0ffh, 036h, 04eh, 063h, 0ffh, 036h ; 0x1cf2
        DB 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 02ch, 083h, 0c4h, 004h ; 0x1d00
        DB 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h ; 0x1d10
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x1d18 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x1d1d
        DB 066h, 0c7h, 006h, 04ch, 063h, 000h, 000h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x1d20
FN1d2d:
@Op21_1d2d$qnv:                          ; = FN1D2D (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h                            ; 0x1d2d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1d30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1d39 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah, 046h                                  ; 0x1d3e
        DB 006h, 050h, 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h ; 0x1d40
        DB 01fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh    ; 0x01ec (XL1628)
@Op21_1d5c$qnv:                         ; mint @ 0x1d5c (XL1628 provider round)
        DB 004h, 000h, 010h, 020h    ; 0x01f8 (XL1628)
        DB 00ah, 000h    ; 0x01fc (XL1628)
        DD      FAR PTR @Op10_14cc$qnv        ; 0x1d62 DD +st3 (XL1628 X-plane)
        DB 043h, 04dh, 061h, 063h, 052h, 04dh, 067h, 072h, 020h, 02ah    ; 0x0202 (XL1628)
        DB 000h                                        ; 0x1d70

; DEBT rows:
;   0x1d62 st3 -> (10,0x14cc)

SEG21C  ENDS
        END
