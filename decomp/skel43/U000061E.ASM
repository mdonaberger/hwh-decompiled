; U000061E.ASM - UNLOCK.EXE ord-30 cell [0x0000,0x061e) (1566 B of 2451; seg 30 gid 0x10e8, census).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 2,451; fixup TABLES DIFFER (85/85 records, identical soffset sets; 2 far-call targets shifted per binary: H -> 0x6111, 0x6056, U -> 0x6021, 0x5f66); data differs at 82 B in 23 clusters of the per-binary DGROUP-immediate class (
;         [0x0069,0x006b) [0x00a1,0x00a7) [0x0166,0x016c) [0x01e9,0x01eb)
;         [0x0219,0x021f) [0x024c,0x0252) [0x0284,0x028a) [0x02b4,0x02ba)
;         [0x030b,0x0311) [0x03e3,0x03e9) [0x04d4,0x04da) [0x0565,0x0567)
;         [0x0595,0x0597) [0x0641,0x0647) [0x0690,0x0696) [0x0703,0x0709)
;         [0x0781,0x0787) [0x07b7,0x07bd) [0x07c7,0x07c9) [0x07e6,0x07ec)
;         [0x0816,0x081c) [0x0928,0x092e) [0x0956,0x095c)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 17 fns (1E-class) 2,344 B + 3 runs 107 B = 2,451 checksum-true (both binaries, identical span tables); 85 fixups by-tgt 1:23 11:13 21:6 22:4 25:3 31:2 37:10 38:4 4:3 IMP:17; by-stype st3 68 / st5 17; 68 far-call sites.; 17 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 2373c2f35cfb68124721ae01eeb91f76 fixups 56 span 1566 B
; DEBT CLASSES: st3 -> (1,*) CRT x23, (11,*) x13, (21,*) x6, (22,*) x4, (25,*) x3, (31,*) x2, (37,*) x10, (38,*) x4, (4,*) x3 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no own publics this round); IMP:x17 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x17 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG30C group in both EXE RSPs target-offset order (this chain slots between the SEG29C cells and the S43PB3A pad (SEG31C); DEF ordinal 30 by first appearance); WORD SEGDEF at the 0x0000 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

FP      MACRO   s1,b1,b2,b3,b4,b5,b6
        DB      b1
        IFNB    <b2>
        DB      b2
        ENDIF
        IFNB    <b3>
        DB      b3
        ENDIF
        IFNB    <b4>
        DB      b4
        ENDIF
        IFNB    <b5>
        DB      b5
        ENDIF
        IFNB    <b6>
        DB      b6
        ENDIF
        ENDM
        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op1_0f43$qnv:FAR
        EXTRN   @Op1_10ce$qnv:FAR
        EXTRN   @Op1_11dd$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op21_15b0$qnv:FAR
        EXTRN   @Op21_1745$qnv:FAR
        EXTRN   @Op22_060b$qnv:FAR
        EXTRN   @Op22_06fa$qnv:FAR
        EXTRN   @Op22_0fff$qnv:FAR
        EXTRN   @Op25_142d$qnv:FAR
        EXTRN   @Op25_1450$qnv:FAR
        EXTRN   @Op38_05bb$qnv:FAR
        EXTRN   @Op4_14d8$qnv:FAR
        EXTRN   @Op6_0000$qnv:FAR
        EXTRN   @Op5_0000$qnv:FAR

        PUBLIC  @Op30_0053$qnv
        PUBLIC  @Op30_01d3$qnv
        PUBLIC  @Op30_02ec$qnv
        PUBLIC  @Op30_03c4$qnv

SEG30C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG30C

FN0000:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 006h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 005h, 006h, 000h, 066h, 00fh ; 0x0012
        DB 0b7h, 0c0h, 066h, 089h, 046h, 0f6h, 066h, 0ffh, 076h, 0f6h ; 0x0020
        CALL    FAR PTR @Op22_060b$qnv                 ; 0x002a 9a +st3 -> (22,0x060b) EMITTED
        DB 083h                                        ; 0x002f
        DB 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 006h, 0c4h ; 0x0030
        DB 05eh, 0fah, 026h, 089h, 037h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh ; 0x0040
        DB 05dh, 04dh, 0cbh                            ; 0x0050
FN0053:
@Op30_0053$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 016h, 000h ; 0x0053
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0061 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 0ffh, 036h, 062h, 008h          ; 0x0065
        CALL    FAR PTR @Op21_1745$qnv                 ; 0x006b 9a +st3 -> (21,0x1745) EMITTED
        DB 083h, 0c4h, 002h, 066h, 0c7h, 046h, 0f2h, 000h, 000h, 000h, 000h, 0ffh, 076h, 006h, 066h, 068h ; 0x0070
        DB 073h, 070h, 074h, 023h                      ; 0x0080
        CALL    FAR PTR @Op4_14d8$qnv                  ; 0x0084 9a +st3 -> (4,0x14d8) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h    ; 0x0089
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 019h ; 0x0090
        CALL    FAR PTR @Op21_15b0$qnv                 ; 0x0099 9a +st3 -> (21,0x15b0) EMITTED
        DB 050h, 01eh                                  ; 0x009e
        DB 068h, 067h, 022h, 01eh, 068h, 05ah, 022h    ; 0x00a0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x00a7 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 0e9h                      ; 0x00ac
        DB 012h, 001h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x00b0
        CALL    FAR PTR @Op22_06fa$qnv            ; 0x00b9 9a +st3 -> (22,0x06fa) X2942
        DB 083h, 0c4h, 004h                            ; 0x00bd
        DB 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 08ah, 007h, 098h, 089h, 046h, 0ech, 0ffh, 076h, 0ech ; 0x00c0
        DB 00eh, 0e8h, 02ch, 0ffh, 083h, 0c4h, 002h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 066h, 083h, 07eh ; 0x00d0; e8 -> 0x0000 intra-cell
        DB 0f2h, 000h, 00fh, 084h, 0d0h, 000h, 033h, 0ffh, 0ebh, 01eh, 066h, 06ah, 015h ; 0x00e0
        CALL    FAR PTR @Op22_060b$qnv                 ; 0x00ed 9a +st3 -> (22,0x060b) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0dfh, 0c1h, 0e3h, 002h, 0c4h, 076h, 0f2h, 003h, 0f3h, 026h ; 0x00f2
        DB 089h, 054h, 004h, 026h, 089h, 044h, 002h, 047h, 03bh, 07eh, 0ech, 07ch, 0ddh, 0c4h, 05eh, 0fah ; 0x0100
        DB 026h, 08bh, 047h, 002h, 026h, 08bh, 017h, 083h, 0c2h, 002h, 089h, 046h, 0eah, 089h, 056h, 0e8h ; 0x0110; e8 -> 0x0055 intra-cell
        DB 033h, 0ffh, 0e9h, 08ah, 000h, 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 0f2h, 003h, 0d8h, 026h ; 0x0120
        DB 08bh, 047h, 004h, 026h, 08bh, 057h, 002h, 089h, 046h, 0f0h, 089h, 056h, 0eeh, 0c4h, 05eh, 0e8h ; 0x0130; e8 -> 0x0068 intra-cell
        DB 026h, 0ffh, 037h, 066h, 068h, 073h, 070h, 06fh, 074h ; 0x0140
        CALL    FAR PTR @Op4_14d8$qnv                  ; 0x0149 9a +st3 -> (4,0x14d8) EMITTED
        DB 083h, 0c4h                                  ; 0x014e
        DB 006h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 075h, 018h ; 0x0150
        CALL    FAR PTR @Op21_15b0$qnv                 ; 0x015e 9a +st3 -> (21,0x15b0) EMITTED
        DB 050h, 01eh, 068h, 092h, 022h, 01eh, 068h, 076h, 022h ; 0x0163
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x016c 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 0ebh, 034h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x0171
        CALL    FAR PTR @Op25_142d$qnv                 ; 0x017c 9a +st3 -> (25,0x142d) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x0181
        CALL    FAR PTR @Op21_15b0$qnv                 ; 0x0184 9a +st3 -> (21,0x15b0) EMITTED
        DB 050h                                        ; 0x0189
        CALL    FAR PTR @Op22_0fff$qnv            ; 0x018b 9a +st3 -> (22,0x0fff) X2942
        DB 083h                                        ; 0x018f
        DB 0c4h, 002h, 0c4h, 05eh, 0eeh, 066h, 08bh, 046h, 0f6h, 066h, 026h, 089h, 047h, 002h, 0c4h, 05eh ; 0x0190
        DB 0e8h, 026h, 08bh, 007h, 0c4h, 05eh, 0eeh, 026h, 089h, 007h, 083h, 046h, 0e8h, 002h, 047h, 03bh ; 0x01a0; e8 -> 0x-7337 cross-cell; e8 -> 0x48b1 cross-cell
        DB 07eh, 0ech, 00fh, 08ch, 06fh, 0ffh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x01b0
        CALL    FAR PTR @Op25_1450$qnv                 ; 0x01bc 9a +st3 -> (25,0x1450) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 056h, 0f4h, 08bh, 046h, 0f2h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x01c1
        DB 05dh, 04dh, 0cbh                            ; 0x01d0
FN01d3:
@Op30_01d3$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; 0x01d3
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01e1 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 0ffh, 036h, 062h, 008h          ; 0x01e5
        CALL    FAR PTR @Op21_1745$qnv                 ; 0x01eb 9a +st3 -> (21,0x1745) EMITTED
        DB 083h, 0c4h, 002h, 0ffh, 076h, 006h, 066h, 068h, 073h, 070h, 074h, 023h ; 0x01f0
        CALL    FAR PTR @Op4_14d8$qnv                  ; 0x01fc 9a +st3 -> (4,0x14d8) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h ; 0x0201
        DB 016h                                        ; 0x0210
        CALL    FAR PTR @Op21_15b0$qnv                 ; 0x0211 9a +st3 -> (21,0x15b0) EMITTED
        DB 050h, 01eh, 068h, 0b9h, 022h, 01eh, 068h, 0a1h, 022h ; 0x0216
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x021f 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 08ah, 007h ; 0x0224
        DB 098h, 08bh, 0f8h, 057h, 00eh, 0e8h, 0c8h, 0fdh, 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h ; 0x0230; e8 -> 0x0000 intra-cell
        DB 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 075h, 014h, 06ah, 000h, 01eh, 068h, 0e2h, 022h, 01eh, 068h ; 0x0240
        DB 0c7h, 022h                                  ; 0x0250
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x0252 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 0ebh, 073h, 0c4h, 05eh, 0fah, 026h ; 0x0257
        DB 08bh, 047h, 002h, 026h, 08bh, 017h, 083h, 0c2h, 002h, 089h, 046h, 0f0h, 089h, 056h, 0eeh, 08bh ; 0x0260
        DB 046h, 0f8h, 08bh, 056h, 0f6h, 083h, 0c2h, 002h, 089h, 046h, 0f4h, 089h, 056h, 0f2h, 033h, 0f6h ; 0x0270
        DB 0ebh, 049h, 0ffh, 036h, 004h, 05ah, 0ffh, 036h, 002h, 05ah, 0c4h, 05eh, 0eeh, 026h, 0ffh, 037h ; 0x0280
        DB 090h, 00eh, 0e8h, 089h, 003h, 083h, 0c4h, 006h, 0c4h, 05eh, 0f2h, 026h, 089h, 057h, 002h, 026h ; 0x0290; e8 -> 0x061e cross-cell
        DB 089h, 007h, 0c4h, 05eh, 0f2h, 066h, 026h, 083h, 03fh, 000h, 075h, 016h, 0c4h, 05eh, 0eeh, 026h ; 0x02a0
        DB 0ffh, 037h, 01eh, 068h, 00dh, 023h, 01eh, 068h, 0f0h, 022h ; 0x02b0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x02ba 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h                                        ; 0x02bf
        DB 0c4h, 00ah, 083h, 046h, 0eeh, 002h, 083h, 046h, 0f2h, 004h, 046h, 03bh, 0f7h, 07ch, 0b3h, 0ffh ; 0x02c0
        DB 076h, 0fch, 0ffh, 076h, 0fah                ; 0x02d0
        CALL    FAR PTR @Op25_1450$qnv                 ; 0x02d5 9a +st3 -> (25,0x1450) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 056h, 0f8h          ; 0x02da
        DB 08bh, 046h, 0f6h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x02e0
FN02ec:
@Op30_02ec$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x02ec
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x02f0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02fa 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h                                  ; 0x02fe
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 012h, 06ah, 000h, 01eh, 068h, 02dh, 023h, 01eh, 068h, 01bh ; 0x0300
        DB 023h                                        ; 0x0310
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x0311 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 033h, 0f6h, 08bh, 046h, 008h, 08bh, 056h ; 0x0316
        DB 006h, 083h, 0c2h, 002h, 089h, 046h, 0fch, 089h, 056h, 0fah, 0ebh, 025h, 0c4h, 05eh, 0fah, 026h ; 0x0320
        DB 0c4h, 01fh, 026h, 0ffh, 077h, 004h, 026h, 0ffh, 077h, 002h, 066h, 0ffh, 076h, 00ah ; 0x0330
        CALL    FAR PTR @Op38_05bb$qnv            ; 0x033f 9a +st3 -> (38,0x05bb) X2942
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 002h, 0ebh, 045h, 046h, 083h, 046h, 0fah ; 0x0343
        DB 004h, 0c4h, 05eh, 006h, 026h, 039h, 037h, 07fh, 0d3h, 033h, 0ffh, 0ebh, 055h, 0ffh, 04eh, 00ah ; 0x0350
        DB 033h, 0f6h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 002h, 089h, 046h, 0fch, 089h, 056h ; 0x0360
        DB 0fah, 0ebh, 036h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 077h, 004h, 026h, 0ffh, 077h ; 0x0370
        DB 002h, 066h, 0ffh, 076h, 00ah                ; 0x0380
        CALL    FAR PTR @Op38_05bb$qnv            ; 0x0386 9a +st3 -> (38,0x05bb) X2942
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 074h          ; 0x038a
        DB 013h, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 002h, 026h, 08bh, 007h, 05fh, 05eh, 08dh, 066h, 0feh ; 0x0390
        DB 01fh, 05dh, 04dh, 0cbh, 046h, 083h, 046h, 0fah, 004h, 0c4h, 05eh, 006h, 026h, 039h, 037h, 07fh ; 0x03a0
        DB 0c2h, 047h, 083h, 0ffh, 005h, 07ch, 0a6h, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh ; 0x03b0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x03c0
FN03c4:
@Op30_03c4$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x03c4
        DB 000h                                        ; 0x03d0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03d2 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 066h, 083h, 07eh, 006h, 000h, 075h, 012h, 06ah ; 0x03d6
        DB 000h, 01eh, 068h, 04ah, 023h, 01eh, 068h, 038h, 023h ; 0x03e0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x03e9 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h                                  ; 0x03ee
        DB 00ah, 033h, 0f6h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 002h, 089h, 046h, 0fch, 089h ; 0x03f0
        DB 056h, 0fah, 0ebh, 032h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 083h, 07fh, 00eh, 000h, 074h ; 0x0400
        DB 020h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 077h, 004h, 026h, 0ffh, 077h, 002h, 066h ; 0x0410
        DB 0ffh, 076h, 00ah                            ; 0x0420
        CALL    FAR PTR @Op38_05bb$qnv            ; 0x0424 9a +st3 -> (38,0x05bb) X2942
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 002h, 0ebh ; 0x0428
        DB 052h, 046h, 083h, 046h, 0fah, 004h, 0c4h, 05eh, 006h, 026h, 039h, 037h, 07fh, 0c6h, 033h, 0ffh ; 0x0430
        DB 0ebh, 062h, 0ffh, 04eh, 00ah, 033h, 0f6h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 002h ; 0x0440
        DB 089h, 046h, 0fch, 089h, 056h, 0fah, 0ebh, 043h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 083h ; 0x0450
        DB 07fh, 00eh, 000h, 074h, 031h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 077h, 004h, 026h ; 0x0460
        DB 0ffh, 077h, 002h, 066h, 0ffh, 076h, 00ah    ; 0x0470
        CALL    FAR PTR @Op38_05bb$qnv            ; 0x0478 9a +st3 -> (38,0x05bb) X2942
        DB 083h, 0c4h, 008h, 00ah                      ; 0x047c
        DB 0c0h, 074h, 013h, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 002h, 026h, 08bh, 007h, 05fh, 05eh, 08dh ; 0x0480
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 046h, 083h, 046h, 0fah, 004h, 0c4h, 05eh, 006h, 026h, 039h ; 0x0490
        DB 037h, 07fh, 0b5h, 047h, 083h, 0ffh, 005h, 07ch, 099h, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 08dh ; 0x04a0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x04b0
FN04b6:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x04b6
        DB 0b8h, 028h, 000h                            ; 0x04c0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x04c4 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 066h, 083h, 07eh, 006h, 000h, 075h, 012h ; 0x04c8
        DB 06ah, 000h, 01eh, 068h, 067h, 023h, 01eh, 068h, 055h, 023h ; 0x04d0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x04da 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h                                        ; 0x04df
        DB 0c4h, 00ah, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0fch, 0fdh ; 0x04e0; e8 -> 0x02ec intra-cell
        DB 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 00fh, 085h ; 0x04f0
        DB 00eh, 001h, 066h, 0c7h, 046h, 0eah, 067h, 002h, 000h, 000h, 033h, 0f6h, 08bh, 046h, 008h, 08bh ; 0x0500
        DB 056h, 006h, 083h, 0c2h, 002h, 089h, 046h, 0f8h, 089h, 056h, 0f6h, 0e9h, 0e8h, 000h, 08dh, 046h ; 0x0510; e8 -> 0x-6de1 cross-cell
        DB 0e2h, 016h, 050h, 0c4h, 05eh, 0f6h, 026h, 0c4h, 01fh, 026h, 0c4h, 05fh, 002h, 026h, 08bh, 007h ; 0x0520
        DB 005h, 002h, 000h, 026h, 0ffh, 077h, 002h, 050h, 0b9h, 008h, 000h ; 0x0530
        CALL    FAR PTR @Op1_480f$qnv             ; 0x053c 9a +st3 -> (1,0x480f) X2942
        DB 08bh, 046h, 0e8h, 02bh, 046h, 0e4h, 099h, 02bh, 0c2h, 0d1h, 0f8h, 003h, 046h, 0e4h, 089h, 046h ; 0x0540; e8 -> 0x4b70 cross-cell
        DB 0f4h, 08bh, 046h, 0e6h, 02bh, 046h, 0e2h, 099h, 02bh, 0c2h, 0d1h, 0f8h, 003h, 046h, 0e2h, 089h ; 0x0550
        DB 046h, 0f2h                             ; 0x0560
        FP @Op5_0000$qnv 09bh, 0d9h, 006h, 079h, 023h  ; 0x0562 05 07 -> FP-HINT (054)
        DB 083h, 0ech, 008h                       ; 0x0567
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0cch   ; 0x056a 05 07 -> FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh               ; 0x056e 05 07 -> FP-HINT (054)
        DB 08bh, 046h, 00ch, 02bh, 046h, 0f4h, 089h, 046h, 0e0h  ; 0x0570
        FP @Op5_0000$qnv 09bh, 0dfh, 046h, 0e0h   ; 0x0579 05 07 -> FP-HINT (054)
        DB 083h, 0ech, 008h                       ; 0x057d
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0c4h   ; 0x0580 05 07 -> FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh               ; 0x0584 05 07 -> FP-HINT (054)
        CALL    FAR PTR @Op1_0f43$qnv             ; 0x0587 9a +st3 -> (1,0x0f43) X2942
        DB 083h, 0c4h, 010h                       ; 0x058b
        FP @Op5_0000$qnv 09bh, 0dbh, 07eh, 0d6h   ; 0x058e 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 006h, 079h, 023h  ; 0x0592 05 07 -> FP-HINT (054)
        DB 083h, 0ech, 008h                       ; 0x0597
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0cch   ; 0x059a 05 07 -> FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh               ; 0x059e 05 07 -> FP-HINT (054)
        DB 08bh, 046h, 00ah, 02bh, 046h, 0f2h, 089h, 046h, 0e0h  ; 0x05a0
        FP @Op5_0000$qnv 09bh, 0dfh, 046h, 0e0h   ; 0x05a9 05 07 -> FP-HINT (054)
        DB 083h, 0ech, 008h                       ; 0x05ad
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0c4h   ; 0x05b0 05 07 -> FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh               ; 0x05b4 05 07 -> FP-HINT (054)
        CALL    FAR PTR @Op1_0f43$qnv             ; 0x05b7 9a +st3 -> (1,0x0f43) X2942
        DB 083h, 0c4h, 010h                       ; 0x05bb
        FP @Op5_0000$qnv 09bh, 0dbh, 06eh, 0d6h   ; 0x05be 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0deh, 0c1h         ; 0x05c2 05 07 -> FP-HINT (054)
        DB 083h, 0ech, 008h                       ; 0x05c5
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0cch   ; 0x05c8 05 07 -> FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh               ; 0x05cc 05 07 -> FP-HINT (054)
        CALL    FAR PTR @Op1_10ce$qnv             ; 0x05cf 9a +st3 -> (1,0x10ce) X2942
        DB 083h, 0c4h, 008h                            ; 0x05d3
        CALL    FAR PTR @Op1_11dd$qnv             ; 0x05d7 9a +st3 -> (1,0x11dd) X2942
        DB 066h, 0c1h, 0e0h, 010h, 066h                ; 0x05db
        DB 00fh, 0ach, 0d0h, 010h, 066h, 089h, 046h, 0eeh, 066h, 03bh, 046h, 0eah, 07dh, 013h, 066h, 08bh ; 0x05e0
        DB 046h, 0eeh, 066h, 089h, 046h, 0eah, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h ; 0x05f0
        DB 0fah, 046h, 083h, 046h, 0f6h, 004h, 0c4h, 05eh, 006h, 026h, 039h, 037h, 00fh, 08fh, 00eh, 0ffh ; 0x0600
        DB 0c4h, 05eh, 0fah, 026h, 08bh, 007h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0610

; DEBT rows:
;   0x0562 st5 -> IMPORT#2:0
;   0x056a st5 -> IMPORT#2:0
;   0x056e st5 -> IMPORT#3:0
;   0x0579 st5 -> IMPORT#2:0
;   0x0580 st5 -> IMPORT#2:0
;   0x0584 st5 -> IMPORT#3:0
;   0x058e st5 -> IMPORT#2:0
;   0x0592 st5 -> IMPORT#2:0
;   0x059a st5 -> IMPORT#2:0
;   0x059e st5 -> IMPORT#3:0
;   0x05a9 st5 -> IMPORT#2:0
;   0x05b0 st5 -> IMPORT#2:0
;   0x05b4 st5 -> IMPORT#3:0
;   0x05be st5 -> IMPORT#2:0
;   0x05c2 st5 -> IMPORT#2:0
;   0x05c8 st5 -> IMPORT#2:0
;   0x05cc st5 -> IMPORT#3:0

SEG30C  ENDS
        END
