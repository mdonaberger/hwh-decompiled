; U0000613.ASM - UNLOCK.EXE ord-4 cell [0x0000,0x0613) (1555 B of 7998; seg 4 gid 0x1018, census).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 7,998; fixup TABLES DIFFER (258/258 records, identical soffset sets; 3 far-call targets shifted per binary: H -> 0x18e5, 0x18e5, 0x18e5, U -> 0x189d, 0x189d, 0x189d); data differs at 424 B in 123 clusters of the per-binary DGROUP-immediate class (
;         [0x002b,0x002d) [0x003a,0x0040) [0x0049,0x0055) [0x0065,0x0074)
;         [0x00b0,0x00b9) [0x00c6,0x00cf) [0x0116,0x0120) [0x012e,0x0130)
;         [0x014c,0x014e) [0x0168,0x016a) [0x01a3,0x01bc) [0x01fd,0x0205)
;         [0x0255,0x025d) [0x0267,0x02b2) [0x02df,0x02e7) [0x0301,0x0303)
;         [0x030c,0x030e) [0x0317,0x0319) [0x0322,0x0324) [0x032d,0x032f)
;         [0x034d,0x034f) [0x0358,0x035a) [0x0363,0x0365) [0x036e,0x0370)
;         [0x037c,0x0384) [0x038c,0x038e) [0x0397,0x0399) [0x03a1,0x03af)
;         [0x03b7,0x03b9) [0x03c2,0x03c4) [0x03d4,0x03d6) [0x03f3,0x03f5)
;         [0x03fe,0x0400) [0x041a,0x0428) [0x045f,0x04b6) [0x0650,0x0652)
;         [0x0711,0x0713) [0x0759,0x075b) [0x077b,0x077d) [0x078d,0x078f)
;         [0x07ae,0x07b0) [0x07de,0x07e4) [0x0807,0x080d) [0x08ad,0x08af)
;         [0x091d,0x091f) [0x0929,0x092b) [0x0955,0x0957) [0x09af,0x09b1)
;         [0x0a7e,0x0a80) [0x0ab6,0x0abc) [0x0b58,0x0b5a) [0x0b97,0x0b99)
;         [0x0c23,0x0c25) [0x0c2d,0x0c2f) [0x0c48,0x0c4a) [0x0c52,0x0c54)
;         [0x0e42,0x0e44) [0x0e5d,0x0e5f) [0x0e7b,0x0e7d) [0x0eab,0x0ead)
;         [0x0ef2,0x0ef4) [0x0fa2,0x0fa8) [0x10b3,0x10b5) [0x121e,0x1220)
;         [0x12da,0x12dc) [0x13f8,0x13fa) [0x18ad,0x18af) [0x18c7,0x18c9)
;         [0x18d6,0x18d8) [0x18e5,0x18e7) [0x18f3,0x18f5) [0x1915,0x1917)
;         [0x1931,0x1933) [0x1941,0x1943) [0x194f,0x1951) [0x195c,0x1963)
;         [0x1971,0x1977) [0x19a5,0x19ab) [0x19be,0x19c4) [0x19dc,0x19de)
;         [0x19fb,0x19fd) [0x1a05,0x1a0c) [0x1a1a,0x1a20) [0x1a40,0x1a46)
;         [0x1a6a,0x1a6c) [0x1a74,0x1a76) [0x1a7e,0x1a85) [0x1a93,0x1a99)
;         [0x1ab9,0x1abf) [0x1ad7,0x1ad9) [0x1ae5,0x1ae7) [0x1af7,0x1af9)
;         [0x1b01,0x1b03) [0x1b0b,0x1b0d) [0x1b15,0x1b1c) [0x1b2d,0x1b2f)
;         [0x1b3b,0x1b3d) [0x1b49,0x1b4f) [0x1b70,0x1b72) [0x1b7f,0x1b84)
;         [0x1b90,0x1b95) [0x1bad,0x1bba) [0x1bc5,0x1bdb) [0x1be6,0x1be8)
;         [0x1c03,0x1c09) [0x1c13,0x1c19) [0x1c3e,0x1c44) [0x1c64,0x1c66)
;         [0x1c97,0x1c9d) [0x1cc9,0x1ccf) [0x1d0c,0x1d12) [0x1d3d,0x1d43)
;         [0x1d7b,0x1d81) [0x1dad,0x1dba) [0x1dd4,0x1ddc) [0x1e16,0x1e18)
;         [0x1e42,0x1e48) [0x1e82,0x1e88) [0x1ead,0x1eb3) [0x1eca,0x1ed2)
;         [0x1ee1,0x1ee3) [0x1efe,0x1f06) [0x1f28,0x1f33)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 73 fns (1E-class) 7,168 B + 10 runs 830 B = 7,998 checksum-true (both binaries, identical span tables); 258 fixups by-tgt 1:94 11:2 17:3 19:8 20:17 21:22 22:6 25:7 29:2 3:9 30:7 32:11 35:3 36:2 37:3 4:8 8:1 IMP:53; by-stype st3 258; 258 far-call sites.; 53 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 63db329939edeb032b6d8e1f40d26eec fixups 38 span 1555 B
; DEBT CLASSES: st3 -> (1,*) CRT x94, (11,*) x2, (17,*) x3, (19,*) x8, (20,*) x17, (21,*) x22, (22,*) x6, (25,*) x7, (29,*) x2, (3,*) x9, (30,*) x7, (32,*) x11, (35,*) x3, (36,*) x2, (37,*) x3, (8,*) x1, (IMP,*) x53 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op4_* set); IMP:x53 -> @OpIMP umbrellas (IMPORT#0/#1/#2/#3 band, 4 modref, landed, no IMPORT.LIB rows); ; 8 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w9): TASM /ml /t; SEG04C group in both EXE RSPs target-offset order (this chain slots between the SEG03C cells and the shrunk S43PA2B pad (now SEG05C only; ticket 001-exe-w9, the PA2B head shrink); DEF ordinal 4 by first appearance); WORD SEGDEF at the 0x0000 start; mints 2 (the EXT43 @Op4_* scaffolds RETIRE - real providers land; + the @Op4_0000 offset-0 FP base, 052 Â§3.3 / readout 054).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w9, org run 20261024-1400, lane ExeW9. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_12cc$qnv:FAR
        EXTRN   @Op1_1410$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @OpIMP_0000$qnv:FAR
        EXTRN   @OpIMP_0001$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR
        EXTRN   COMMDLGEXTENDEDERROR:FAR

        PUBLIC  @Op4_0000$qnv
        PUBLIC  @Op4_03df$qnv

SEG04C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG04C

FN0000:
@Op4_0000$qnv:                          ; = FN0000 (the SEG04C offset-0 FP base, 052 Â§3.3 / readout 054)
; FIERQQ re-homed to the frame-0 ABSOLUTE public 01632h (readout 091):
; the segment-relative (4,0) form overflowed TLINK's fixup x438 (boot 8);
; fp_sidecar.py synthesizes the S1FPINI2-shape absolute PUBDEF at window.
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x0012
        CALL    FAR PTR COMMDLGEXTENDEDERROR     ; 0x0013 9a +st3 -> COMMDLG.26 E2-REBIND (step 2a; was the @OpIMP park)
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 033h, 0f6h ; 0x0018
        DB 0ebh, 001h, 046h, 08bh, 0deh, 0c1h, 0e3h, 003h, 066h, 08bh, 087h, 058h, 004h, 066h, 03bh, 046h ; 0x0020
        DB 0fah, 074h, 00fh, 08bh, 0deh, 0c1h, 0e3h, 003h, 08bh, 087h, 05ch, 004h, 00bh, 087h, 05eh, 004h ; 0x0030
        DB 075h, 0e0h, 08bh, 0deh, 0c1h, 0e3h, 003h, 08bh, 087h, 05ch, 004h, 00bh, 087h, 05eh, 004h, 074h ; 0x0040
        DB 02ah, 01eh, 068h, 030h, 034h, 066h, 06ah, 000h ; 0x0050
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0058 9a +st3 -> IMPORT#3:50 EMITTED
        DB 089h, 046h, 0f8h                            ; 0x005d
        DB 0ffh, 076h, 0f8h, 01eh, 068h, 0e9h, 007h, 08bh, 0deh, 0c1h, 0e3h, 003h, 0ffh, 0b7h, 05eh, 004h ; 0x0060
        DB 0ffh, 0b7h, 05ch, 004h, 06ah, 030h          ; 0x0070
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0076 9a +st3 -> IMPORT#3:1 EMITTED
        DB 08bh, 056h, 0fch, 08bh, 046h                ; 0x007b
        DB 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0080
FN0089:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0089
        DB 01eh, 08eh, 0d8h, 0b8h, 054h, 000h          ; 0x0090
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0096 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 066h, 0c7h, 046h, 0fah                ; 0x009b
        DB 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0eah, 000h, 000h, 000h, 000h, 033h, 0f6h, 083h, 03eh ; 0x00a0
        DB 050h, 004h, 000h, 074h, 00fh, 0ffh, 036h, 050h, 004h ; 0x00b0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x00b9 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h                                  ; 0x00be
        DB 0fch, 089h, 046h, 0fah, 083h, 03eh, 052h, 004h, 000h, 074h, 049h, 0ffh, 036h, 052h, 004h ; 0x00c0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x00cf 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 08bh, 046h, 0f8h ; 0x00d4
        DB 08bh, 056h, 0f6h, 026h, 003h, 057h, 002h, 089h, 046h, 0f4h, 089h, 056h, 0f2h, 0c4h, 05eh, 0f6h ; 0x00e0
        DB 08bh, 046h, 0f8h, 08bh, 056h, 0f6h, 026h, 003h, 017h, 089h, 046h, 0f0h, 089h, 056h, 0eeh, 0c4h ; 0x00f0
        DB 05eh, 0f6h, 08bh, 046h, 0f8h, 08bh, 056h, 0f6h, 026h, 003h, 057h, 004h, 089h, 046h, 0ech, 089h ; 0x0100
        DB 056h, 0eah, 0ebh, 067h, 01eh, 068h, 04ch, 008h, 01eh, 068h, 054h, 008h, 01eh, 068h, 05bh, 008h ; 0x0110
        DB 016h, 08dh, 046h, 0aah, 050h, 06ah, 040h    ; 0x0120
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0127 9a +st3 -> IMPORT#2:58 EMITTED
        DB 01eh, 068h, 05ch, 008h                      ; 0x012c
        DB 016h, 08dh, 046h, 0aah, 050h                ; 0x0130
        CALL    FAR PTR @Op1_12cc$qnv                  ; 0x0135 9a +st3 -> (1,0x12cc) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0f4h          ; 0x013a
        DB 089h, 046h, 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 074h, 015h, 01eh, 068h, 05eh, 008h, 066h, 06ah ; 0x0140
        DB 000h                                        ; 0x0150
        CALL    FAR PTR @Op1_12cc$qnv                  ; 0x0151 9a +st3 -> (1,0x12cc) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 066h ; 0x0156
        DB 083h, 07eh, 0eeh, 000h, 074h, 015h, 01eh, 068h, 060h, 008h, 066h, 06ah, 000h ; 0x0160
        CALL    FAR PTR @Op1_12cc$qnv                  ; 0x016d 9a +st3 -> (1,0x12cc) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0ech, 089h, 046h, 0eah, 066h, 083h, 07eh, 0eah, 000h ; 0x0172
        DB 074h, 01fh, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0ffh, 076h ; 0x0180
        DB 0ech, 0ffh, 076h, 0eah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0190
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x019a 9a +st3 -> IMPORT#1:153 EMITTED
        DB 08bh                                        ; 0x019f
        DB 0f0h, 083h, 03eh, 050h, 004h, 000h, 074h, 009h, 0ffh, 036h, 050h, 004h ; 0x01a0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x01ac 9a +st3 -> IMPORT#2:19 EMITTED
        DB 083h, 03eh, 052h, 004h, 000h, 074h, 009h, 0ffh, 036h, 052h, 004h ; 0x01b1
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x01bc 9a +st3 -> IMPORT#2:19 EMITTED
        DB 08bh, 0c6h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x01c1
FN01cb:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x01cb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 036h, 000h ; 0x01d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x01d8 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 034h, 06ah                            ; 0x01dd
        DB 000h, 016h, 08dh, 046h, 0c8h, 050h          ; 0x01e0
        CALL    FAR PTR @Op1_1410$qnv                  ; 0x01e6 9a +st3 -> (1,0x1410) EMITTED
        DB 083h, 0c4h, 008h, 066h, 0c7h                ; 0x01eb
        DB 046h, 0c8h, 034h, 000h, 000h, 000h, 08bh, 046h, 006h, 089h, 046h, 0cch, 0a1h, 050h, 004h, 089h ; 0x01f0
        DB 046h, 0ceh, 0a1h, 052h, 004h, 089h, 046h, 0d0h, 066h, 0c7h, 046h, 0d4h, 004h, 001h, 004h, 000h ; 0x0200
        DB 0c4h, 05eh, 008h, 026h, 08bh, 047h, 002h, 089h, 046h, 0d8h, 0c4h, 05eh, 008h, 026h, 08bh, 047h ; 0x0210
        DB 004h, 089h, 046h, 0dah, 0c4h, 05eh, 008h, 026h, 08bh, 047h, 002h, 089h, 046h, 0dch, 0c4h, 05eh ; 0x0220
        DB 008h, 026h, 08bh, 047h, 004h, 089h, 046h, 0deh, 083h, 07eh, 0deh, 000h, 077h, 005h, 0c7h, 046h ; 0x0230
        DB 0deh, 0ffh, 0ffh, 016h, 08dh, 046h, 0c8h, 050h ; 0x0240
        CALL    FAR PTR @OpIMP_0000$qnv                ; 0x0248 9a +st3 -> IMPORT#0:20 EMITTED
        DB 00bh, 0c0h, 074h                            ; 0x024d
        DB 06bh, 08bh, 046h, 0ceh, 0a3h, 050h, 004h, 08bh, 046h, 0d0h, 0a3h, 052h, 004h, 0f6h, 046h, 0d4h ; 0x0250
        DB 002h, 074h, 00eh, 08bh, 046h, 0d8h, 0a3h, 054h, 004h, 08bh, 046h, 0dah, 0a3h, 056h, 004h, 0ebh ; 0x0260
        DB 00ch, 0c7h, 006h, 054h, 004h, 001h, 000h, 0c7h, 006h, 056h, 004h, 00fh, 027h, 083h, 03eh, 054h ; 0x0270
        DB 004h, 001h, 07dh, 006h, 0c7h, 006h, 054h, 004h, 001h, 000h, 083h, 03eh, 056h, 004h, 001h, 07dh ; 0x0280
        DB 006h, 0c7h, 006h, 056h, 004h, 001h, 000h, 0a1h, 054h, 004h, 03bh, 006h, 056h, 004h, 07eh, 012h ; 0x0290
        DB 0a1h, 054h, 004h, 089h, 046h, 0fch, 0a1h, 056h, 004h, 0a3h, 054h, 004h, 08bh, 046h, 0fch, 0a3h ; 0x02a0
        DB 056h, 004h, 08bh, 046h, 0d2h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 00eh, 0e8h, 040h, 0fdh ; 0x02b0; e8 -> 0x0000 intra-cell
        DB 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x02c0
FN02c9:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x02c9
        DB 01eh, 08eh, 0d8h, 0b8h, 002h, 000h          ; 0x02d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x02d6 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c7h, 006h, 07eh                ; 0x02db
        DB 047h, 000h, 000h, 0c7h, 006h, 080h, 047h, 000h, 000h, 00eh, 0e8h, 09ch, 0fdh, 08bh, 0f0h, 00bh ; 0x02e0; e8 -> 0x0089 intra-cell
        DB 0f6h, 00fh, 084h, 0e1h, 000h, 056h, 06ah, 026h ; 0x02f0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x02f8 9a +st3 -> IMPORT#1:80 EMITTED
        DB 025h, 001h, 000h                            ; 0x02fd
        DB 0a3h, 074h, 047h, 056h, 06ah, 058h          ; 0x0300
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0306 9a +st3 -> IMPORT#1:80 EMITTED
        DB 0a3h, 086h, 047h, 056h, 06ah                ; 0x030b
        DB 05ah                                        ; 0x0310
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0311 9a +st3 -> IMPORT#1:80 EMITTED
        DB 0a3h, 088h, 047h, 056h, 06ah, 008h          ; 0x0316
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x031c 9a +st3 -> IMPORT#1:80 EMITTED
        DB 0a3h, 08ah, 047h, 056h, 06ah, 00ah          ; 0x0321
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0327 9a +st3 -> IMPORT#1:80 EMITTED
        DB 0a3h, 08ch, 047h, 056h                      ; 0x032c
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0330 9a +st3 -> IMPORT#1:68 EMITTED
        DB 06ah, 000h                                  ; 0x0335
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0337 9a +st3 -> IMPORT#3:66 EMITTED
        DB 08bh, 0f0h, 00bh, 0f6h                      ; 0x033c
        DB 00fh, 084h, 092h, 000h, 056h, 06ah, 058h    ; 0x0340
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0347 9a +st3 -> IMPORT#1:80 EMITTED
        DB 0a3h, 082h, 047h, 056h                      ; 0x034c
        DB 06ah, 05ah                                  ; 0x0350
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0352 9a +st3 -> IMPORT#1:80 EMITTED
        DB 0a3h, 084h, 047h, 056h, 06ah, 008h          ; 0x0357
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x035d 9a +st3 -> IMPORT#1:80 EMITTED
        DB 0a3h, 08eh, 047h, 056h, 06ah, 00ah          ; 0x0362
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0368 9a +st3 -> IMPORT#1:80 EMITTED
        DB 0a3h, 090h, 047h                            ; 0x036d
        DB 06ah, 000h, 056h                            ; 0x0370
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0373 9a +st3 -> IMPORT#3:68 EMITTED
        DB 066h, 00fh, 0bfh, 006h, 08ah, 047h, 066h, 00fh ; 0x0378
        DB 0bfh, 016h, 082h, 047h, 066h, 00fh, 0afh, 0c2h, 066h, 00fh, 0bfh, 01eh, 086h, 047h, 066h, 099h ; 0x0380
        DB 066h, 0f7h, 0fbh, 08bh, 0f8h, 039h, 03eh, 07eh, 047h, 075h, 004h, 033h, 0ffh, 0ebh, 004h, 089h ; 0x0390
        DB 03eh, 07eh, 047h, 066h, 00fh, 0bfh, 006h, 08ch, 047h, 066h, 00fh, 0bfh, 016h, 084h, 047h, 066h ; 0x03a0
        DB 00fh, 0afh, 0c2h, 066h, 00fh, 0bfh, 01eh, 088h, 047h, 066h, 099h, 066h, 0f7h, 0fbh, 089h, 046h ; 0x03b0
        DB 0fch, 0a1h, 080h, 047h, 03bh, 046h, 0fch, 075h, 007h, 0c7h, 046h, 0fch, 000h, 000h, 0ebh, 006h ; 0x03c0
        DB 08bh, 046h, 0fch, 0a3h, 080h, 047h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x03d0
FN03df:
@Op4_03df$qnv:                          ; = FN03DF (the SEG04C wiring public)
        DB 08ch                                        ; 0x03df
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 036h, 000h ; 0x03e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x03ec 9a +st3 -> (1,0x41cb) EMITTED
        DB 01eh, 068h, 030h, 034h, 066h, 06ah, 000h    ; 0x03f1
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x03f8 9a +st3 -> IMPORT#3:50 EMITTED
        DB 0a3h, 096h, 047h                            ; 0x03fd
        DB 06ah, 034h, 06ah, 000h, 016h, 08dh, 046h, 0c8h, 050h ; 0x0400
        CALL    FAR PTR @Op1_1410$qnv                  ; 0x0409 9a +st3 -> (1,0x1410) EMITTED
        DB 083h, 0c4h                                  ; 0x040e
        DB 008h, 066h, 0c7h, 046h, 0c8h, 034h, 000h, 000h, 000h, 0a1h, 096h, 047h, 089h, 046h, 0cch, 0a1h ; 0x0410
        DB 050h, 004h, 089h, 046h, 0ceh, 0a1h, 052h, 004h, 089h, 046h, 0d0h, 066h, 0c7h, 046h, 0d4h, 040h ; 0x0420
        DB 000h, 000h, 000h, 0c7h, 046h, 0d8h, 001h, 000h, 0c7h, 046h, 0dah, 00fh, 027h, 0c7h, 046h, 0dch ; 0x0430
        DB 001h, 000h, 0c7h, 046h, 0deh, 0feh, 0ffh, 016h, 08dh, 046h, 0c8h, 050h ; 0x0440
        CALL    FAR PTR @OpIMP_0000$qnv                ; 0x044c 9a +st3 -> IMPORT#0:20 EMITTED
        DB 00bh, 0c0h, 074h, 073h, 0f6h, 046h, 0d4h, 002h, 074h, 00eh, 08bh, 046h, 0d8h, 0a3h, 054h ; 0x0451
        DB 004h, 08bh, 046h, 0dah, 0a3h, 056h, 004h, 0ebh, 00ch, 0c7h, 006h, 054h, 004h, 001h, 000h, 0c7h ; 0x0460
        DB 006h, 056h, 004h, 00fh, 027h, 083h, 03eh, 054h, 004h, 001h, 07dh, 006h, 0c7h, 006h, 054h, 004h ; 0x0470
        DB 001h, 000h, 083h, 03eh, 056h, 004h, 001h, 07dh, 006h, 0c7h, 006h, 056h, 004h, 001h, 000h, 0a1h ; 0x0480
        DB 054h, 004h, 03bh, 006h, 056h, 004h, 07eh, 012h, 0a1h, 054h, 004h, 089h, 046h, 0fch, 0a1h, 056h ; 0x0490
        DB 004h, 0a3h, 054h, 004h, 0a1h, 054h, 004h, 0a3h, 056h, 004h, 08bh, 046h, 0ceh, 0a3h, 050h, 004h ; 0x04a0
        DB 08bh, 046h, 0d0h, 0a3h, 052h, 004h, 00eh, 0e8h, 00fh, 0feh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x04b0; e8 -> 0x02c9 intra-cell
        DB 0cbh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 00eh, 0e8h, 034h, 0fbh, 08dh, 066h, 0feh, 01fh ; 0x04c0; e8 -> 0x0000 intra-cell
        DB 05dh, 04dh, 0cbh                            ; 0x04d0
FN04d3:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x04d3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x04e0 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 06ah, 05ah                ; 0x04e5
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x04ea 9a +st3 -> IMPORT#1:80 EMITTED
        DB 089h                                        ; 0x04ef
        DB 046h, 0fah, 066h, 00fh, 0bfh, 046h, 0fah, 066h, 00fh, 0bfh, 056h, 008h, 066h, 00fh, 0afh, 0c2h ; 0x04f0
        DB 066h, 0bbh, 048h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 089h, 046h, 0fch, 033h, 0c0h ; 0x0500
        DB 02bh, 046h, 0fch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0510
FN051a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x051a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0520
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0526 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 056h, 012h, 0c4h, 05eh                ; 0x052b
        DB 006h, 066h, 026h, 0c7h, 007h, 028h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah ; 0x0530
        DB 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00eh, 066h, 026h, 089h, 047h ; 0x0540
        DB 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 00ch, 001h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x0550
        DB 00eh, 008h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 010h, 000h, 000h, 000h, 000h, 0c4h ; 0x0560
        DB 05eh, 006h, 066h, 026h, 0c7h, 047h, 014h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h ; 0x0570
        DB 0c7h, 047h, 018h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 01ch, 000h ; 0x0580
        DB 000h, 000h, 000h, 066h, 00fh, 0bfh, 0c2h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 020h, 066h ; 0x0590
        DB 00fh, 0bfh, 0c2h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 024h, 01fh, 05dh, 04dh, 0cbh ; 0x05a0
FN05af:
        DB 08ch                                        ; 0x05af
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x05b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x05bc 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 002h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x05c1
        DB 006h, 00eh, 0e8h, 045h, 0ffh, 083h, 0c4h, 00eh, 0c6h, 046h, 0fdh, 000h, 0c6h, 046h, 0fch, 000h ; 0x05d0; e8 -> 0x051a intra-cell
        DB 0c6h, 046h, 0fbh, 000h, 0c6h, 046h, 0fah, 000h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0fah, 066h ; 0x05e0
        DB 026h, 089h, 047h, 028h, 0c6h, 046h, 0fch, 0ffh, 0c6h, 046h, 0fbh, 0ffh, 0c6h, 046h, 0fah, 0ffh ; 0x05f0
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 047h, 02ch, 08dh, 066h, 0feh, 01fh ; 0x0600
        DB 05dh, 04dh, 0cbh                            ; 0x0610

SEG04C  ENDS
        END
