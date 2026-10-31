; U9CF1E00.ASM - UNLOCK.EXE ord-11 cell [0x19cf,0x1e00) (1073 B of 7680; seg 11 gid 0x1050, census (prefs band)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 7,680; fixup TABLES DIFFER (221/221 records, identical soffset sets; 27 far-call targets shifted per binary: H -> 0x2a0f, 0x2a0f, 0x2a0f, 0x2a0f, 0x20ba, 0x20ba, 0x20ba, 0x20ba, 0x1784, 0x17cb, 0x1784, 0x17cb, 0x3e52, 0x1784, 0x3e52, 0x17cb, 0x1784, 0x3e52, 0x17cb, 0x1784, 0x3e52, 0x17cb, 0x1784, 0x3e52, 0x17cb, 0x32e6, 0x3404, U -> 0x2994, 0x2994, 0x2994, 0x2994, 0x21e2, 0x21e2, 0x21e2, 0x21e2, 0x173c, 0x1783, 0x173c, 0x1783, 0x3d62, 0x173c, 0x3d62, 0x1783, 0x173c, 0x3d62, 0x1783, 0x173c, 0x3d62, 0x1783, 0x173c, 0x3d62, 0x1783, 0x3253, 0x3371); data differs at 66 B in 21 clusters of the per-binary DGROUP-immediate class (
;         [0x138d,0x138f) [0x1399,0x139b) [0x13b3,0x13b5) [0x13fe,0x1400)
;         [0x140b,0x140d) [0x1440,0x1442) [0x144e,0x1450) [0x1479,0x147f)
;         [0x148d,0x148f) [0x1618,0x161a) [0x1631,0x1633) [0x16da,0x16dc)
;         [0x19f0,0x1a05) [0x1a25,0x1a32) [0x1a3d,0x1a3f) [0x1b03,0x1b05)
;         [0x1c6a,0x1c70) [0x1ca8,0x1cae) [0x1ce6,0x1cec) [0x1d1b,0x1d21)
;         [0x1d82,0x1d88)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 55 fns (1E-class) 5,710 B + 10 runs 1,970 B = 7,680 checksum-true (both binaries, identical span tables); 221 fixups by-tgt 1:66 11:50 12:3 22:6 28:35 31:11 35:12 36:2 37:5 5:29 IMP:2; by-stype st2 4 / st3 217; 149 far-call sites.; 2 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 fcf5761548f8cd93828b51fd58ca7b17 fixups 25 span 1073 B
; DEBT CLASSES: st3 -> (1,*) CRT x66, (12,*) x3, (22,*) x6, (28,*) x2, (31,*) x11, (35,*) x12, (36,*) x2, (37,*) x5, (5,*) x29, (IMP,*) x2 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op11_* set); IMP:x2 -> @OpIMP umbrellas (IMPORT#2 band, 1 modref, landed, no IMPORT.LIB rows); ; 11 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG11C group in both EXE RSPs target-offset order (this chain slots after the SEG10C cells and before the shrunk S43PA4A pad (now SEG12C only; ticket 001-exe-w7, the PA4A head+tail shrinks); DEF ordinal 11 by first appearance); BYTE SEGDEF at the 0x19cf start; mints 3 (the EXT43 @Op11_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_32f7$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op22_0185$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op22_0740$qnv:FAR
        EXTRN   @Op22_0e38$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR
        EXTRN   @Op11_19ba$qnv:FAR

        PUBLIC  @Op11_1b2c$qnv
        PUBLIC  @Op11_1d9c$qnv
        PUBLIC  @Op11_1dc7$qnv
        PUBLIC  @Op11_19cf$qnv
        PUBLIC  @Op11_1a11$qnv
        PUBLIC  @Op11_1ac5$qnv
        PUBLIC  @Op11_1ada$qnv

SEG11C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG11C

FN19cf:
@Op11_19cf$qnv:
        DB 08ch                                        ; ; 0x19cf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x19d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x19db 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 068h, 0f4h, 001h, 000h, 000h          ; ; 0x19e0
        CALL    FAR PTR @Op22_03dd$qnv                 ; ; 0x19e6 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 089h, 016h                ; ; 0x19eb
        DB 0b4h, 059h, 0a3h, 0b2h, 059h, 066h, 083h, 03eh, 0b2h, 059h, 000h, 074h, 010h, 0ffh, 036h, 0b4h ; ; 0x19f0
        DB 059h, 0ffh, 036h, 0b2h, 059h                ; ; 0x1a00
        CALL    FAR PTR @Op22_0740$qnv                 ; ; 0x1a05 9a +st3 -> (22,0x0740) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh          ; ; 0x1a0a
        DB 0cbh                                        ; ; 0x1a10
FN1a11:
@Op11_1a11$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1a11
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1a1d 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 0b2h, 059h, 000h, 074h, 019h, 0ffh, 036h, 0b4h, 059h, 0ffh, 036h ; ; 0x1a22
        DB 0b2h, 059h                                  ; ; 0x1a30
        CALL    FAR PTR @Op37_0ddd$qnv                 ; ; 0x1a32 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0c7h, 006h, 0b2h, 059h, 000h ; ; 0x1a37
        DB 000h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh    ; ; 0x1a40
FN1a47:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; ; 0x1a47
        DB 0d8h, 033h, 0c0h                            ; ; 0x1a50
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1a53 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; ; 0x1a58
FN1a5c:
        DB 08ch, 0d0h, 090h, 045h                      ; ; 0x1a5c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1a60
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1a68 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh                            ; ; 0x1a6d
        DB 0cbh                                        ; ; 0x1a70
FN1a71:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1a71
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1a7d 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; ; 0x1a82
FN1a86:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; ; 0x1a86
        DB 033h, 0c0h                                  ; ; 0x1a90
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1a92 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; ; 0x1a97
FN1a9b:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; ; 0x1a9b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; ; 0x1aa0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1aa7 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; ; 0x1aac
FN1ab0:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1ab0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1abc 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; ; 0x1ac1
FN1ac5:
@Op11_1ac5$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; ; 0x1ac5
        DB 0c0h                                        ; ; 0x1ad0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1ad1 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; ; 0x1ad6
FN1ada:
@Op11_1ada$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; ; 0x1ada
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 000h, 001h    ; ; 0x1ae0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1ae7 9a +st3 -> (1,0x41cb) EMITTED
        DB 080h, 07eh, 006h, 000h                      ; ; 0x1aec
        DB 075h, 02fh, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h ; ; 0x1af0
        DB 010h, 01eh, 068h, 05ch, 00bh, 016h, 08dh, 086h, 0feh, 0feh, 050h ; ; 0x1b00
        CALL    FAR PTR @Op1_32f7$qnv                  ; ; 0x1b0b 9a +st3 -> (1,0x32f7) EMITTED
        DB 083h, 0c4h, 012h, 016h, 08dh, 086h, 0feh, 0feh, 050h ; ; 0x1b10
        CALL    FAR PTR @Op22_0e38$qnv                 ; ; 0x1b19 9a +st3 -> (22,0x0e38) EMITTED
        DB 083h, 0c4h                                  ; ; 0x1b1e
        DB 004h, 08ah, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 000h ; ; 0x1b20
FN1b2c:
@Op11_1b2c$qnv:                          ; = FN1B2C (the SEG11C wiring public)
        DB 08ch, 0d0h, 090h, 045h                      ; ; 0x1b2c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 020h, 000h ; ; 0x1b30
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1b39 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h                                  ; ; 0x1b3e
        DB 08bh, 046h, 016h, 099h, 02bh, 0c2h, 0d1h, 0f8h, 089h, 046h, 0e6h, 0c7h, 046h, 0e8h, 000h, 000h ; ; 0x1b40; e8 -> 0x1b50 intra-cell
        DB 0c4h, 05eh, 012h, 026h, 0c7h, 007h, 0ffh, 07fh, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 083h ; ; 0x1b50
        DB 03fh, 00ah, 075h, 033h, 08dh, 046h, 0deh, 016h, 050h, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 005h ; ; 0x1b60
        DB 002h, 000h, 026h, 0ffh, 077h, 002h, 050h, 0b9h, 008h, 000h ; ; 0x1b70
        CALL    FAR PTR @Op1_480f$qnv                  ; ; 0x1b7a 9a +st3 -> (1,0x480f) EMITTED
        DB 016h                                        ; ; 0x1b7f
        DB 08dh, 046h, 0deh, 050h, 066h, 0ffh, 076h, 00eh, 0ffh, 05eh, 00ah, 083h, 0c4h, 008h, 05fh, 05eh ; ; 0x1b80
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 002h, 026h, 08bh ; ; 0x1b90
        DB 017h, 083h, 0c2h, 00ah, 089h, 046h, 0fch, 089h, 056h, 0fah, 0c4h, 05eh, 0fah, 026h, 08bh, 007h ; ; 0x1ba0
        DB 089h, 046h, 0deh, 083h, 046h, 0fah, 002h, 0e9h, 0b0h, 001h, 08bh, 046h, 0e8h, 003h, 0c0h, 08bh ; ; 0x1bb0; e8 -> 0x-243e cross-cell
        DB 056h, 014h, 08bh, 05eh, 012h, 003h, 0d8h, 089h, 056h, 0f8h, 089h, 05eh, 0f6h, 083h, 07eh, 0e8h ; ; 0x1bc0; e8 -> 0x8fd2 cross-cell
        DB 000h, 074h, 004h, 033h, 0c0h, 0ebh, 003h, 08bh, 046h, 0e6h, 089h, 046h, 0e8h, 08bh, 046h, 0e8h ; ; 0x1bd0; e8 -> 0x626a cross-cell; e8 -> 0x-241b cross-cell
        DB 003h, 0c0h, 08bh, 056h, 014h, 08bh, 05eh, 012h, 003h, 0d8h, 089h, 056h, 0f4h, 08bh, 0c2h, 089h ; ; 0x1be0
        DB 05eh, 0f2h, 08bh, 0d3h, 089h, 046h, 0f0h, 089h, 056h, 0eeh, 08bh, 046h, 0e6h, 003h, 0c0h, 08bh ; ; 0x1bf0
        DB 056h, 0f4h, 08bh, 05eh, 0f2h, 003h, 0d8h, 089h, 056h, 0ech, 089h, 05eh, 0eah, 0c4h, 05eh, 0fah ; ; 0x1c00
        DB 026h, 08bh, 037h, 0c4h, 05eh, 0f6h, 026h, 08bh, 03fh, 03bh, 0f7h, 075h, 026h, 083h, 046h, 0fah ; ; 0x1c10
        DB 002h, 083h, 046h, 0f6h, 002h, 081h, 0feh, 0ffh, 07fh, 075h, 016h, 08bh, 046h, 0f2h, 03bh, 046h ; ; 0x1c20
        DB 0eah, 072h, 003h, 0e9h, 048h, 001h, 0c4h, 05eh, 0f2h, 026h, 0c7h, 007h, 0ffh, 07fh, 0e9h, 083h ; ; 0x1c30
        DB 000h, 0ebh, 07eh, 03bh, 0f7h, 07dh, 03eh, 08bh, 046h, 0f2h, 03bh, 046h, 0eah, 072h, 003h, 0e9h ; ; 0x1c40
        DB 02ch, 001h, 0c4h, 05eh, 0f2h, 026h, 089h, 037h, 083h, 046h, 0f2h, 002h, 083h, 046h, 0fah, 002h ; ; 0x1c50
        DB 081h, 0feh, 0ffh, 07fh, 075h, 01dh, 06ah, 000h, 01eh, 068h, 08bh, 00bh, 01eh, 068h, 080h, 00bh ; ; 0x1c60
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; ; 0x1c70 9a ff ff 00 00 - st3 -> (11,0x19ba) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 00ah, 0b0h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; ; 0x1c75
        DB 05dh, 04dh, 0cbh, 0ebh, 03ch, 08bh, 046h, 0f2h, 03bh, 046h, 0eah, 072h, 003h, 0e9h, 0eeh, 000h ; ; 0x1c80
        DB 0c4h, 05eh, 0f2h, 026h, 089h, 03fh, 083h, 046h, 0f2h, 002h, 083h, 046h, 0f6h, 002h, 081h, 0ffh ; ; 0x1c90
        DB 0ffh, 07fh, 075h, 01dh, 06ah, 000h, 01eh, 068h, 0a5h, 00bh, 01eh, 068h, 09ah, 00bh ; ; 0x1ca0
        DB      09ah,0ffh,0ffh,000h,000h   ; ; 0x1cae 9a ff ff 00 00 - ParkFix-005 (row restored; park-all dropped it in-boot)
        DB 083h, 0c4h, 00ah, 0b0h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; ; 0x1cb3
        DB 0cbh, 0e9h, 049h, 0ffh, 0c4h, 05eh, 0fah, 026h, 08bh, 007h, 089h, 046h, 0e2h, 083h, 046h, 0fah ; ; 0x1cc0
        DB 002h, 081h, 07eh, 0e2h, 0ffh, 07fh, 075h, 029h, 0c4h, 05eh, 0eeh, 026h, 081h, 03fh, 0ffh, 07fh ; ; 0x1cd0
        DB 074h, 01dh, 06ah, 000h, 01eh, 068h, 0bfh, 00bh, 01eh, 068h, 0b4h, 00bh ; ; 0x1ce0
        DB      09ah,0ffh,0ffh,000h,000h   ; ; 0x1cec 9a ff ff 00 00 - ParkFix-005 (row restored; park-all dropped it in-boot)
        DB 083h, 0c4h, 00ah, 0b0h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ebh ; ; 0x1cf1
        DB 072h, 0ebh, 04fh, 0c4h, 05eh, 0eeh, 026h, 08bh, 007h, 089h, 046h, 0e4h, 083h, 046h, 0eeh, 002h ; ; 0x1d00
        DB 081h, 07eh, 0e4h, 0ffh, 07fh, 075h, 01dh, 06ah, 000h, 01eh, 068h, 0d9h, 00bh, 01eh, 068h, 0ceh ; ; 0x1d10
        DB 00bh                                        ; ; 0x1d20
        DB      09ah,0ffh,0ffh,000h,000h   ; ; 0x1d21 9a ff ff 00 00 - ParkFix-005 (row restored; park-all dropped it in-boot)
        DB 083h, 0c4h, 00ah, 0b0h, 000h, 05fh, 05eh, 08dh, 066h, 0feh ; ; 0x1d26
        DB 01fh, 05dh, 04dh, 0cbh, 016h, 08dh, 046h, 0deh, 050h, 066h, 0ffh, 076h, 00eh, 0ffh, 05eh, 00ah ; ; 0x1d30
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 00bh, 0b0h, 001h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; ; 0x1d40
        DB 04dh, 0cbh, 0c4h, 05eh, 0eeh, 083h, 046h, 0eeh, 002h, 026h, 08bh, 007h, 089h, 046h, 0e0h, 03dh ; ; 0x1d50
        DB 0ffh, 07fh, 075h, 09fh, 08bh, 046h, 0e2h, 089h, 046h, 0deh, 081h, 07eh, 0deh, 0ffh, 07fh, 00fh ; ; 0x1d60
        DB 085h, 047h, 0feh, 0b0h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 06ah, 000h ; ; 0x1d70
        DB 01eh, 068h, 0f8h, 00bh, 01eh, 068h, 0e8h, 00bh ; ; 0x1d80; e8 -> 0x-486c cross-cell
        DB      09ah,0ffh,0ffh,000h,000h   ; ; 0x1d88 9a ff ff 00 00 - ParkFix-005 (row restored; park-all dropped it in-boot)
        DB 083h, 0c4h, 00ah                            ; ; 0x1d8d
        DB 0b0h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 000h ; ; 0x1d90
FN1d9c:
@Op11_1d9c$qnv:                          ; = FN1D9C (the SEG11C wiring public)
        DB 08ch, 0d0h, 090h, 045h                      ; ; 0x1d9c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1da0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1da8 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h                            ; ; 0x1dad
        DB 026h, 08bh, 007h, 0c4h, 05eh, 00ah, 026h, 03bh, 007h, 074h, 006h, 0b0h, 000h, 01fh, 05dh, 04dh ; ; 0x1db0
        DB 0cbh, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh    ; ; 0x1dc0
FN1dc7:
@Op11_1dc7$qnv:                          ; = FN1DC7 (the SEG11C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; ; 0x1dc7
        DB 0d8h, 033h, 0c0h                            ; ; 0x1dd0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1dd3 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; ; 0x1dd8
        CALL    FAR PTR @Op22_0185$qnv                 ; ; 0x1dde 9a +st3 -> (22,0x0185) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 00ah, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 026h ; ; 0x1de3
        DB 083h, 03fh, 000h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; ; 0x1df0

SEG11C  ENDS
        END
