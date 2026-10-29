; U000050F.ASM - UNLOCK.EXE ord-22 cell [0x0000,0x050f) (1295 B of 4842; seg 22 gid 0x10a8, census (walk)).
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
; zone md5 c22876520559d904fff75626e5424c93 fixups 47 span 1295 B
; DEBT CLASSES: st3 -> (1,*) CRT x83, (11,*) x2, (12,*) x3, (17,*) x2, (21,*) x1, (23,*) x1, (25,*) x7, (37,*) x24, (8,*) x13, (IMP,*) x16 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op22_* set); IMP:x16 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; 4 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG22C group in both EXE RSPs target-offset order (this chain slots between the S43PB2E pad (SEG21C) and the S43PB2F pad (SEG23C..SEG25C; ticket 001-exe-w7, the S43PB2B split); DEF ordinal 22 by first appearance); WORD SEGDEF at the 0x0000 start; mints 4 (the EXT43 @Op22_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op17_0d2e$qnv:FAR
        EXTRN   @Op1_14b6$qnv:FAR
        EXTRN   @Op1_153a$qnv:FAR
        EXTRN   @Op1_156c$qnv:FAR
        EXTRN   @Op1_15dc$qnv:FAR
        EXTRN   @Op1_1c76$qnv:FAR
        EXTRN   @Op1_1e7c$qnv:FAR
        EXTRN   @Op1_392a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op37_03cc$qnv:FAR
        EXTRN   @Op37_0d03$qnv:FAR
        EXTRN   @Op37_0d25$qnv:FAR
        EXTRN   @Op37_0d60$qnv:FAR
        EXTRN   @Op37_0da4$qnv:FAR
        EXTRN   @Op37_0e6c$qnv:FAR
        EXTRN   @Op8_01fd$qnv:FAR
        EXTRN   @Op8_022a$qnv:FAR
        EXTRN   GETMODULEFILENAME:FAR
        EXTRN   GETTEMPFILENAME:FAR

        PUBLIC  @Op22_004f$qnv
        PUBLIC  @Op22_021a$qnv
        PUBLIC  @Op22_03b1$qnv
        PUBLIC  @Op22_03dd$qnv, @Op22_037b$qnv, @Op22_02f2$qnv
        PUBLIC  @Op22_0080$qnv
        PUBLIC  @Op22_014e$qnv
        PUBLIC  @Op22_0185$qnv
        PUBLIC  @Op22_04ae$qnv

SEG22C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG22C

FN0000:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000c 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0011
FN0015:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0015
        DB 0c0h                                        ; 0x0020
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0021 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 056h, 00ah, 00bh, 0d2h, 07eh, 01ch, 08bh, 0dah, 08eh ; 0x0026
        DB 046h, 008h, 003h, 05eh, 006h, 026h, 08ah, 047h, 0ffh, 098h, 03dh, 05ch, 000h, 075h, 00ah, 04ah ; 0x0030
        DB 0c4h, 05eh, 006h, 003h, 0dah, 026h, 0c6h, 007h, 000h, 08bh, 0c2h, 01fh, 05dh, 04dh, 0cbh ; 0x0040
FN004f:
@Op22_004f$qnv:                          ; = FN004F (the SEG22C wiring public)
        DB 08ch                                        ; 0x004f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0050
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x005b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x0060
        CALL    FAR PTR @Op1_15dc$qnv                  ; 0x0066 9a +st3 -> (1,0x15dc) EMITTED
        DB 083h, 0c4h, 004h, 050h, 0ffh                ; 0x006b
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 09ch, 0ffh, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x0070; e8 -> 0x0015 intra-cell
FN0080:
@Op22_0080$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0080
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x008d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 00eh, 0e8h, 069h, 0ffh, 0ffh, 076h, 006h, 01eh, 068h, 0c1h, 00eh, 068h, 000h ; 0x0092; e8 -> 0x0000 intra-cell
        DB 001h                                        ; 0x00a0
        CALL    FAR PTR GETMODULEFILENAME                ; 0x00a1 9a +st3 -> IMPORT#2:49 EMITTED
        DB 08bh, 0f0h, 0ebh, 001h, 04eh, 00bh, 0f6h, 07eh, 00ah, 08ah ; 0x00a6
        DB 084h, 0c0h, 00eh, 098h, 03dh, 05ch, 000h, 075h, 0f1h, 0c6h, 084h, 0c1h, 00eh, 000h, 0a0h, 0c2h ; 0x00b0
        DB 00eh, 098h, 03dh, 03ah, 000h, 075h, 01eh, 0a0h, 0c1h, 00eh, 098h, 050h ; 0x00c0
        CALL    FAR PTR @Op1_392a$qnv                  ; 0x00cc 9a +st3 -> (1,0x392a) EMITTED
        DB 083h, 0c4h, 002h, 005h, 0c0h, 0ffh, 089h, 046h, 0fch, 0ffh, 076h, 0fch ; 0x00d1
        CALL    FAR PTR @Op1_1c76$qnv                  ; 0x00dd 9a +st3 -> (1,0x1c76) EMITTED
        DB 083h, 0c4h, 002h, 01eh, 068h, 0c1h, 00eh    ; 0x00e2
        CALL    FAR PTR @Op1_1e7c$qnv                  ; 0x00e9 9a +st3 -> (1,0x1e7c) EMITTED
        DB 083h, 0c4h                                  ; 0x00ee
        DB 004h, 06ah, 000h, 01eh, 068h, 0c6h, 011h, 06ah, 07bh, 01eh, 068h, 0c2h, 00fh ; 0x00f0
        CALL    FAR PTR GETTEMPFILENAME                ; 0x00fd 9a +st3 -> IMPORT#2:97 EMITTED
        DB 01eh, 068h, 0c2h, 00fh                      ; 0x0102
        CALL    FAR PTR @Op1_15dc$qnv                  ; 0x0106 9a +st3 -> (1,0x15dc) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0f0h                ; 0x010b
        DB 0ebh, 001h, 04eh, 00bh, 0f6h, 07eh, 00ah, 08ah, 084h, 0c2h, 00fh, 098h, 03dh, 05ch, 000h, 075h ; 0x0110
        DB 0f1h, 0c6h, 084h, 0c2h, 00fh, 000h, 01eh, 068h, 0c1h, 00eh, 00eh, 0e8h, 021h, 0ffh, 083h, 0c4h ; 0x0120; e8 -> 0x004f intra-cell
        DB 004h, 01eh, 068h, 0c1h, 00eh, 01eh, 068h, 0c3h, 010h ; 0x0130
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x0139 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h                                  ; 0x013e
        DB 008h                                        ; 0x0140
        CALL    FAR PTR @Op17_0d2e$qnv                 ; 0x0141 9a +st3 -> (17,0x0d2e) EMITTED
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0146
FN014e:
@Op22_014e$qnv:
        DB 08ch, 0d0h                                  ; 0x014e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0150
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x015a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh                                        ; 0x015f
        DB 076h, 00ah, 0ffh, 076h, 008h, 01eh, 068h, 0a0h, 00eh ; 0x0160
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x0169 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h                                  ; 0x016e
        DB 008h, 01eh, 068h, 0cah, 011h, 01eh, 068h, 0a0h, 00eh ; 0x0170
        CALL    FAR PTR @Op1_14b6$qnv                  ; 0x0179 9a +st3 -> (1,0x14b6) EMITTED
        DB 083h, 0c4h                                  ; 0x017e
        DB 008h, 01fh, 05dh, 04dh, 0cbh                ; 0x0180
FN0185:
@Op22_0185$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0185
        DB 0c0h                                        ; 0x0190
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0191 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 0ebh, 025h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0196
        DB 006h, 01eh, 08bh, 0c6h, 0c1h, 0e0h, 008h, 005h, 050h, 063h, 050h ; 0x01a0
        CALL    FAR PTR @Op1_153a$qnv                  ; 0x01ab 9a +st3 -> (1,0x153a) EMITTED
        DB 083h, 0c4h, 008h, 00bh, 0c0h, 075h, 008h, 08dh, 044h, 008h, 05eh, 01fh, 05dh, 04dh, 0cbh, 046h ; 0x01b0
        DB 03bh, 036h, 0c4h, 011h, 07ch, 0d5h, 083h, 03eh, 0c4h, 011h, 005h, 07dh, 028h, 0ffh, 076h, 008h ; 0x01c0
        DB 0ffh, 076h, 006h, 0a1h, 0c4h, 011h, 0c1h, 0e0h, 008h, 005h, 050h, 063h, 01eh, 050h ; 0x01d0
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x01de 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 0a1h, 0c4h, 011h, 0ffh, 006h, 0c4h, 011h, 005h, 008h, 000h ; 0x01e3
        DB 05eh, 01fh, 05dh, 04dh, 0cbh, 01eh, 068h, 0ceh, 011h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x01f0
        CALL    FAR PTR @Op1_153a$qnv                  ; 0x01ff 9a +st3 -> (1,0x153a) EMITTED
        DB 083h, 0c4h, 008h, 00bh, 0c0h, 075h, 008h, 0b8h, 002h, 000h, 05eh, 01fh ; 0x0204
        DB 05dh, 04dh, 0cbh, 033h, 0c0h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0210
FN021a:
@Op22_021a$qnv:                          ; = FN021A (the SEG22C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x021a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0220
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0226 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 08bh                ; 0x022b
        DB 0deh, 04bh, 083h, 0fbh, 006h, 077h, 079h, 003h, 0dbh, 02eh, 0ffh, 0a7h, 0e3h, 002h, 0c4h, 05eh ; 0x0230
        DB 008h, 026h, 0c6h, 007h, 000h, 0b0h, 001h, 05eh, 01fh, 05dh, 04dh, 0cbh, 01eh, 068h, 0cfh, 011h ; 0x0240
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h          ; 0x0250
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x0256 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 0b0h, 001h                ; 0x025b
        DB 05eh, 01fh, 05dh, 04dh, 0cbh, 01eh, 068h, 0c1h, 00eh, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x0260
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x026f 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 0b0h, 001h, 05eh, 01fh, 05dh, 04dh, 0cbh, 01eh, 068h ; 0x0274
        DB 0c2h, 00fh, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x0280
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x0288 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x028d
        DB 0b0h, 001h, 05eh, 01fh, 05dh, 04dh, 0cbh, 01eh, 068h, 0c3h, 010h, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x0290
        DB 008h                                        ; 0x02a0
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x02a1 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 0b0h, 001h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x02a6
        DB 083h, 0eeh, 008h, 00bh, 0f6h, 07ch, 025h, 03bh, 036h, 0c4h, 011h, 07dh, 01fh, 01eh, 08bh, 0c6h ; 0x02b0
        DB 0c1h, 0e0h, 008h, 005h, 050h, 063h, 050h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x02c0
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x02cd 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 0b0h, 001h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 05eh, 01fh ; 0x02d2
        DB 05dh, 04dh, 0cbh, 03eh, 002h, 04ch, 002h, 065h, 002h, 065h, 002h, 065h, 002h, 07eh, 002h, 097h ; 0x02e0
        DB 002h, 000h                                  ; 0x02f0
FN02f2:
@Op22_02f2$qnv:                         ; mint @ 0x02f2 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h    ; 0x02f2 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x02ff 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h ; 0x0304
        DB 00bh, 0f6h, 07ch, 048h, 083h, 0feh, 014h, 07dh, 043h, 08bh, 0deh, 0c1h, 0e3h, 002h, 08bh, 087h ; 0x0310
        DB 052h, 068h, 00bh, 087h, 054h, 068h, 075h, 021h, 066h, 0ffh, 076h, 008h ; 0x0320
        CALL    FAR PTR @Op37_0d03$qnv                 ; 0x032c 9a +st3 -> (37,0x0d03) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 08bh, 0deh, 0c1h, 0e3h, 002h, 089h ; 0x0331
        DB 097h, 054h, 068h, 089h, 087h, 052h, 068h, 0ebh, 011h, 056h, 01eh, 068h, 0e9h, 011h, 01eh, 068h ; 0x0340
        DB 0d0h, 011h                                  ; 0x0350
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x0352 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 0ebh, 011h, 056h, 01eh, 068h, 00dh ; 0x0357
        DB 012h, 01eh, 068h, 0f3h, 011h                ; 0x0360
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x0365 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 056h, 0fch          ; 0x036a
        DB 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0370
FN037b:
@Op22_037b$qnv:                         ; mint @ 0x037b (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h    ; 0x037b (XL1628)
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0380
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0387 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 04eh, 006h, 00bh                      ; 0x038c
        DB 0c9h, 07ch, 016h, 083h, 0f9h, 014h, 07dh, 011h, 08bh, 0d9h, 0c1h, 0e3h, 002h, 08bh, 097h, 054h ; 0x0390
        DB 068h, 08bh, 087h, 052h, 068h, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh ; 0x03a0
        DB 0cbh                                        ; 0x03b0
FN03b1:
@Op22_03b1$qnv:                          ; = FN03B1 (the SEG22C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x03b1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x03bd 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x03c2
        CALL    FAR PTR @Op37_0e6c$qnv                 ; 0x03cc 9a +st3 -> (37,0x0e6c) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x03d1
        CALL    FAR PTR @Op8_01fd$qnv                  ; 0x03d4 9a +st3 -> (8,0x01fd) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x03d9
FN03dd:
@Op22_03dd$qnv:                          ; = FN03DD (the SEG22C wiring public)
        DB 08ch, 0d0h, 090h                            ; 0x03dd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x03e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x03ea 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h                                        ; 0x03ef
        DB 0ffh, 076h, 006h                            ; 0x03f0
        CALL    FAR PTR @Op37_0d03$qnv                 ; 0x03f3 9a +st3 -> (37,0x0d03) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h ; 0x03f8
        DB 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 01dh ; 0x0400
        CALL    FAR PTR @Op37_03cc$qnv                 ; 0x0408 9a +st3 -> (37,0x03cc) EMITTED
        DB 066h, 0c1h, 0e0h                            ; 0x040d
        DB 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 03dh, 000h, 071h, 002h, 000h, 07eh, 007h, 0c6h, 006h ; 0x0410
        DB 050h, 068h, 000h, 0ebh, 03dh, 066h, 083h, 07eh, 0fah, 000h, 075h, 036h, 016h, 08dh, 046h, 0f8h ; 0x0420
        DB 050h, 066h, 0ffh, 076h, 006h                ; 0x0430
        CALL    FAR PTR @Op37_0da4$qnv                 ; 0x0435 9a +st3 -> (37,0x0da4) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0fch          ; 0x043a
        DB 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0440
        CALL    FAR PTR @Op8_022a$qnv                  ; 0x0449 9a +st3 -> (8,0x022a) EMITTED
        DB 083h, 0c4h                                  ; 0x044e
        DB 004h, 080h, 03eh, 050h, 068h, 000h, 075h, 005h, 0c6h, 006h, 050h, 068h, 001h ; 0x0450
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x045d 9a ff ff 00 00 - st3 -> (22,0x110e) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0462
FN046f:
        DB 08ch                                        ; 0x046f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0470
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x047c 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 006h                      ; 0x0481
        CALL    FAR PTR @Op37_0d60$qnv                 ; 0x0485 9a +st3 -> (37,0x0d60) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch          ; 0x048a
        DB 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0490
        CALL    FAR PTR @Op8_022a$qnv                  ; 0x0499 9a +st3 -> (8,0x022a) EMITTED
        DB 083h, 0c4h                                  ; 0x049e
        DB 004h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x04a0
FN04ae:
@Op22_04ae$qnv:
        DB 08ch, 0d0h                                  ; 0x04ae
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x04b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x04bb 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 006h                      ; 0x04c0
        CALL    FAR PTR @Op37_0d25$qnv                 ; 0x04c4 9a +st3 -> (37,0x0d25) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h    ; 0x04c9
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 01bh ; 0x04d0
        CALL    FAR PTR @Op37_03cc$qnv                 ; 0x04d9 9a +st3 -> (37,0x03cc) EMITTED
        DB 066h, 0c1h                                  ; 0x04de
        DB 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 03dh, 000h, 071h, 002h, 000h, 07eh, 005h, 0c6h ; 0x04e0
        DB 006h, 050h, 068h, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x04f0
        CALL    FAR PTR @Op8_022a$qnv                  ; 0x04fa 9a +st3 -> (8,0x022a) EMITTED
        DB 083h                                        ; 0x04ff
        DB 0c4h, 004h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0500

SEG22C  ENDS
        END
