; UBD91173.ASM - UNLOCK.EXE ord-8 cell [0x0bd9,0x1173) (1434 B of 8151; seg 8 gid 0x1038, census band).
; NEAR TWIN (measured this session): fixup tables identical (235/235); data differs at 44 B in 16 clusters of the per-binary DGROUP-immediate class ([0x0048,0x004a) H=ea 11 U=d8 0a; [0x0079,0x0083); [0x009c,0x009e); [0x00bd,0x00c5); [0x00e9,0x00eb) H=f6 11 U=ea 0a; [0x00fd,0x00ff); [0x0118,0x011a); [0x0122,0x012d); [0x017c,0x0196); [0x01bd,0x01c3) H=1d 12 U=11 0b; [0x1497,0x1499) H=2e 57 U=16 4e; [0x14fb,0x14fd) H=26 12 U=1a 0b; [0x1506,0x1508); [0x1511,0x1513); [0x16b6,0x16b8); [0x1e0f,0x1e11)) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 69 fns (1E-class) 7,010 B + 14 runs 1,141 B = 8,151 checksum-true (both binaries, identical span tables); 235 fixups by-tgt 1:82 11:2 13:6 14:1 15:2 16:4 19:4 24:10 25:11 8:38 9:49 IMP:19 a:6 b:1; by-stype st2 1 / st3 234; 165 far-call sites.; 19 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 fb83019b02ceaf22319b94c3743dfeb5 fixups 45 span 1434 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41cb class, landed); (9,*)(10,*)(19,*) real providers (landed); (11,*)(17,*)(20,*)(21,*)(22,*)(25,*)(36,*)(37,*) neighbor providers (NEW EXT43 scaffold mints this round); IMP:19 -> @OpIMP umbrellas (landed, no IMPORT.LIB rows); THREE self far-calls ([0x015b]->(8,0x1d7), [0x041c]->(8,0x11d7), [0x0deb]->(8,0x11a4)) PARKED RAW - the TLINK same-seg far-call fold defeats EMITTED (renders 90 0e e8 rel16 + drops the record); st2 (8,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG08C group in both EXE RSPs target-offset order (S43PA3H/U RETIRED - the real cells take DEF ordinal 8 by first appearance); BYTE SEGDEF at the 0x0bd9 start; mints 3.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w3, org run 20261024-0401, lane ExeW3. WIRED-READY (parked pending the CEO's boot).

        .286

        EXTRN   @Op10_1547$qnv:FAR
        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op25_0d2e$qnv:FAR
        EXTRN   @Op36_0158$qnv:FAR
        EXTRN   @Op36_01fd$qnv:FAR
        EXTRN   @Op36_0256$qnv:FAR
        EXTRN   @Op36_027d$qnv:FAR
        EXTRN   @Op36_0312$qnv:FAR
        EXTRN   @Op36_03a2$qnv:FAR
        EXTRN   @Op36_03f2$qnv:FAR
        EXTRN   @Op36_0457$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op37_0fe6$qnv:FAR
        EXTRN   @Op37_1010$qnv:FAR
        EXTRN   @Op37_1027$qnv:FAR
        EXTRN   @Op9_00cb$qnv:FAR
        EXTRN   @Op10_1547$qnv:FAR
        EXTRN   @Op8_11a4$qnv:FAR
        EXTRN   @Op9_00cb$qnv:FAR

        PUBLIC  @Op8_0dd4$qnv
        PUBLIC  @Op8_0ea1$qnv
        PUBLIC  @Op8_0f03$qnv
        PUBLIC  @Op8_0bd9$qnv
        PUBLIC  @Op8_0c2a$qnv
        PUBLIC  @Op8_0c6e$qnv
        PUBLIC  @Op8_0cb2$qnv
        PUBLIC  @Op8_0d09$qnv
        PUBLIC  @Op8_0d49$qnv
        PUBLIC  @Op8_0d9a$qnv
        PUBLIC  @Op8_0e43$qnv
        PUBLIC  @Op8_0f3d$qnv
        PUBLIC  @Op8_0f68$qnv
        PUBLIC  @Op8_0f94$qnv
        PUBLIC  @Op8_0fbf$qnv
        PUBLIC  @Op8_109b$qnv
        PUBLIC  @Op8_10cb$qnv

SEG08C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG08C

FN0bd9:
@Op8_0bd9$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0bd9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0be0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0be5 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 083h          ; 0x0bea
        DB 07eh, 006h, 000h, 074h, 02eh, 066h, 036h, 0ffh, 00eh, 010h, 000h, 06ah, 000h, 0ffh, 076h, 008h ; 0x0bf0
        DB 0ffh, 076h, 006h                            ; 0x0c00
        CALL    FAR PTR @Op9_00cb$qnv                  ; 0x0c03 9a +st3 -> (9,0x00cb) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h ; 0x0c08
        DB 010h, 0ffh, 076h, 008h, 0ffh, 076h, 006h    ; 0x0c10
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x0c17 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h, 0ebh                      ; 0x0c1c
        DB 000h, 0ebh, 002h, 033h, 0c0h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0c20
@Op8_0c2a$qnv LABEL BYTE                        ; = 0x0c2a (XL0715 mint)
        DB 018h, 001h, 003h, 000h, 026h, 000h ; 0x0c2a
        DB 000h, 000h, 077h, 010h, 030h, 000h, 03ch, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0c30
        DB 000h, 000h, 000h, 000h, 004h, 000h, 004h, 000h ; 0x0c40
        DD      FAR PTR @Op9_00cb$qnv                  ; 0x0c48 +st3 -> (9,0x00cb) EMITTED
        DB 005h, 000h, 040h, 000h ; 0x0c4c
        DB 043h, 04dh, 061h, 063h, 052h, 046h, 069h, 06ch, 000h, 000h ; 0x0c50
        DD      FAR PTR @Op8_0c6e$qnv                  ; 0x0c5a +st3 -> (8,0x0c6e) EMITTED
        DB 000h, 000h ; 0x0c5e
        DB 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0c60
@Op8_0c6e$qnv LABEL BYTE                        ; = 0x0c6e (XL0715 mint)
        DB 00ch, 001h ; 0x0c6e
        DB 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h, 000h, 03ch, 000h, 000h, 000h, 000h, 000h ; 0x0c70
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h, 003h, 000h ; 0x0c80
        DD      FAR PTR @Op8_0cb2$qnv                  ; 0x0c8c +st3 -> (8,0x0cb2) EMITTED
        DB 005h, 000h, 040h, 000h, 043h, 044h, 061h, 074h, 061h, 046h, 069h, 06ch, 065h, 000h ; 0x0c90
        DD      FAR PTR @Op8_0d09$qnv                  ; 0x0c9e +st3 -> (8,0x0d09) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0ca2
        DB 000h, 000h                                  ; 0x0cb0
FN0cb2:
@Op8_0cb2$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0cb2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0cbe 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 083h, 07eh, 006h, 000h, 074h, 034h, 066h, 036h ; 0x0cc3
        DB 0ffh, 00eh, 010h, 000h, 066h, 036h, 0ffh, 00eh, 010h, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh ; 0x0cd0
        DB 076h, 006h                                  ; 0x0ce0
        CALL    FAR PTR @Op10_1547$qnv                 ; 0x0ce2 9a +st3 -> (10,0x1547) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 010h ; 0x0ce7
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x0cf0
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x0cf6 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 000h                ; 0x0cfb
        DB 0ebh, 002h, 033h, 0c0h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0d00
@Op8_0d09$qnv LABEL BYTE                        ; = 0x0d09 (XL0715 mint)
        DB 00ah, 001h, 003h, 000h, 026h, 000h, 000h ; 0x0d09
        DB 000h, 077h, 010h, 02ch, 000h, 038h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0d10
        DB 000h, 000h, 000h, 002h, 000h, 002h, 000h ; 0x0d20
        DD      FAR PTR @Op8_0d49$qnv                  ; 0x0d27 +st3 -> (8,0x0d49) EMITTED
        DB 005h, 000h, 03ch, 000h, 043h ; 0x0d2b
        DB 046h, 069h, 06ch, 065h, 000h ; 0x0d30
        DD      FAR PTR @Op8_0d9a$qnv                  ; 0x0d35 +st3 -> (8,0x0d9a) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h ; 0x0d39
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0d40
FN0d49:
@Op8_0d49$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0d49
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0d50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d55 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 083h          ; 0x0d5a
        DB 07eh, 006h, 000h, 074h, 02eh, 066h, 036h, 0ffh, 00eh, 010h, 000h, 06ah, 000h, 0ffh, 076h, 008h ; 0x0d60
        DB 0ffh, 076h, 006h                            ; 0x0d70
        CALL    FAR PTR @Op10_1547$qnv                 ; 0x0d73 9a +st3 -> (10,0x1547) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h ; 0x0d78
        DB 010h, 0ffh, 076h, 008h, 0ffh, 076h, 006h    ; 0x0d80
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x0d87 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h, 0ebh                      ; 0x0d8c
        DB 000h, 0ebh, 002h, 033h, 0c0h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0d90
@Op8_0d9a$qnv LABEL BYTE                        ; = 0x0d9a (XL0715 mint)
        DB 004h, 000h, 003h, 000h, 026h, 000h ; 0x0d9a
        DB 000h, 000h, 073h, 010h, 02eh, 000h, 032h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0da0
        DB 000h, 000h, 000h, 000h, 001h, 000h, 001h, 000h ; 0x0db0
        DD      FAR PTR @Op10_1547$qnv                  ; 0x0db8 +st3 -> (10,0x1547) EMITTED
        DB 005h, 000h, 036h, 000h ; 0x0dbc
        DB 043h, 04fh, 062h, 06ah, 065h, 063h, 074h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0dc0
        DB 000h, 000h, 000h, 000h                      ; 0x0dd0
FN0dd4:
@Op8_0dd4$qnv:                          ; = FN0DD4 (the SEG08C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0dd4
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0de0 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x0de5
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x0dec 9a ff ff 00 00 - st3 -> (8,0x11a4) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 00ah, 001h, 0ffh, 0ffh, 01fh, 05dh, 04dh ; 0x0df0
        DB 0cbh                                        ; 0x0e00
FN0e01:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0e01
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e0d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 010h, 08bh, 046h, 006h, 026h, 089h, 007h, 0c4h, 05eh, 010h, 066h, 08bh ; 0x0e12
        DB 046h, 008h, 066h, 026h, 089h, 047h, 002h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 08bh, 046h, 010h ; 0x0e20
        DB 005h, 006h, 000h, 0ffh, 076h, 012h, 050h    ; 0x0e30
        CALL    FAR PTR @Op25_0d2e$qnv                 ; 0x0e37 9a +st3 -> (25,0x0d2e) EMITTED
        DB 083h, 0c4h, 008h, 01fh                      ; 0x0e3c
        DB 05dh, 04dh, 0cbh                            ; 0x0e40
FN0e43:
@Op8_0e43$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 001h ; 0x0e43
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e50 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 086h, 0f6h, 0feh, 050h, 08bh, 046h, 006h, 005h, 006h ; 0x0e55
        DB 000h, 0ffh, 076h, 008h, 050h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 0b7h, 006h, 001h, 0c4h, 05eh ; 0x0e60
        DB 006h, 026h, 0ffh, 077h, 004h, 00eh, 0e8h, 088h, 0ffh, 083h, 0c4h, 00eh, 06ah, 000h, 066h, 0ffh ; 0x0e70; e8 -> 0x0e01 intra-cell
        DB 076h, 00eh, 066h, 0ffh, 076h, 00ah, 016h, 08dh, 086h, 0f6h, 0feh, 050h ; 0x0e80
        CALL    FAR PTR @Op36_0158$qnv                 ; 0x0e8c 9a +st3 -> (36,0x0158) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 046h, 0fch, 08bh, 046h, 0fch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0e91
        DB 0cbh                                        ; 0x0ea0
FN0ea1:
@Op8_0ea1$qnv:                          ; = FN0EA1 (the SEG08C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 001h ; 0x0ea1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0eae 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 086h, 0f6h, 0feh, 050h, 08bh, 046h, 006h, 005h, 006h, 000h, 0ffh ; 0x0eb3
        DB 076h, 008h, 050h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 0b7h, 006h, 001h, 0c4h, 05eh, 006h, 026h ; 0x0ec0
        DB 0ffh, 077h, 004h, 00eh, 0e8h, 02ah, 0ffh, 083h, 0c4h, 00eh, 08bh, 046h, 006h, 005h, 00ah, 001h ; 0x0ed0; e8 -> 0x0e01 intra-cell
        DB 0ffh, 076h, 008h, 050h, 08ah, 046h, 00ah, 050h, 016h, 08dh, 086h, 0f6h, 0feh, 050h ; 0x0ee0
        CALL    FAR PTR @Op36_01fd$qnv                 ; 0x0eee 9a +st3 -> (36,0x01fd) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 046h, 0fch, 08bh, 046h, 0fch, 08dh, 066h, 0feh, 01fh ; 0x0ef3
        DB 05dh, 04dh, 0cbh                            ; 0x0f00
FN0f03:
@Op8_0f03$qnv:                          ; = FN0F03 (the SEG08C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0f03
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f0f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 0bfh, 00ah, 001h, 0ffh, 074h, 01ah, 0c4h ; 0x0f14
        DB 05eh, 006h, 026h, 0ffh, 0b7h, 00ah, 001h    ; 0x0f20
        CALL    FAR PTR @Op36_0256$qnv                 ; 0x0f27 9a +st3 -> (36,0x0256) EMITTED
        DB 083h, 0c4h, 002h, 0c4h                      ; 0x0f2c
        DB 05eh, 006h, 026h, 0c7h, 087h, 00ah, 001h, 0ffh, 0ffh, 01fh, 05dh, 04dh, 0cbh ; 0x0f30
FN0f3d:
@Op8_0f3d$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x0f3d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0f40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f49 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h                                  ; 0x0f4e
        DB 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 00ah, 001h ; 0x0f50
        CALL    FAR PTR @Op36_027d$qnv                 ; 0x0f5c 9a +st3 -> (36,0x027d) EMITTED
        DB 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh    ; 0x0f61
FN0f68:
@Op8_0f68$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0f68
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0f70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f74 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 00eh    ; 0x0f79
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 00ah, 001h ; 0x0f80
        CALL    FAR PTR @Op36_0312$qnv                 ; 0x0f88 9a +st3 -> (36,0x0312) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x0f8d
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0f90
FN0f94:
@Op8_0f94$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0f94
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0fa0 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x0fa5
        DB 0b7h, 00ah, 001h                            ; 0x0fb0
        CALL    FAR PTR @Op36_03a2$qnv                 ; 0x0fb3 9a +st3 -> (36,0x03a2) EMITTED
        DB 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh    ; 0x0fb8
FN0fbf:
@Op8_0fbf$qnv:
        DB 08ch                                        ; 0x0fbf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0fc0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0fcc 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 016h, 08dh, 046h, 0fah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h ; 0x0fd1
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 020h, 083h, 0c4h, 008h, 08bh, 0f0h, 00bh, 0f6h, 074h, 00eh ; 0x0fe0
        DB 0c4h, 05eh, 00ah, 066h, 026h, 0c7h, 007h, 000h, 000h, 000h, 000h, 0e9h, 093h, 000h, 066h, 0ffh ; 0x0ff0
        DB 076h, 0fah                                  ; 0x1000
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x1002 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 00ah, 026h, 089h, 057h ; 0x1007
        DB 002h, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 066h, 026h, 083h, 03fh, 000h, 075h, 00bh, 0b8h, 094h ; 0x1010
        DB 0ffh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 06ah, 001h, 066h, 06ah, 000h, 0ffh, 076h ; 0x1020
        DB 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h ; 0x1030
        DB 00ah, 08bh, 0f0h, 00bh, 0f6h, 074h, 002h, 0ebh, 048h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 002h ; 0x1040
        DB 026h, 0ffh, 037h                            ; 0x1050
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x1053 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 00ah, 026h, 0c4h ; 0x1058
        DB 01fh, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 016h, 08dh, 046h, 0fah, 050h, 0c4h, 05eh, 006h ; 0x1060
        DB 026h, 0ffh, 0b7h, 00ah, 001h                ; 0x1070
        CALL    FAR PTR @Op36_03f2$qnv                 ; 0x1075 9a +st3 -> (36,0x03f2) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 0f0h, 0c4h          ; 0x107a
        DB 05eh, 00ah, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h ; 0x1080
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x1089 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h                                  ; 0x108e
        DB 004h, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1090
FN109b:
@Op8_109b$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x109b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x10a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x10a7 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh                      ; 0x10ac
        DB 076h, 00ah, 016h, 08dh, 046h, 00eh, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 00ah, 001h ; 0x10b0
        CALL    FAR PTR @Op36_03f2$qnv                 ; 0x10bf 9a +st3 -> (36,0x03f2) EMITTED
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh    ; 0x10c4
FN10cb:
@Op8_10cb$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x10cb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x10d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x10d8 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 06ah, 001h                            ; 0x10dd
        DB 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h ; 0x10e0
        DB 0ffh, 05fh, 024h, 083h, 0c4h, 00ah, 08bh, 0f0h, 00bh, 0f6h, 075h, 06dh, 0ffh, 076h, 00ch, 0ffh ; 0x10f0
        DB 076h, 00ah                                  ; 0x1100
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x1102 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h ; 0x1107
        DB 083h, 0c4h, 004h, 066h, 089h, 046h, 0fah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x1110
        CALL    FAR PTR @Op37_1010$qnv                 ; 0x111d 9a +st3 -> (37,0x1010) EMITTED
        DB 083h, 0c4h, 004h, 088h, 046h, 0f9h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x1122
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x112e 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h ; 0x1133
        DB 016h, 08dh, 046h, 0fah, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 00ah, 001h ; 0x1140
        CALL    FAR PTR @Op36_0457$qnv                 ; 0x114d 9a +st3 -> (36,0x0457) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 0f0h, 08ah, 046h, 0f9h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x1152
        DB 00ah                                        ; 0x1160
        CALL    FAR PTR @Op37_1027$qnv                 ; 0x1161 9a +st3 -> (37,0x1027) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh, 01fh ; 0x1166
        DB 05dh, 04dh, 0cbh                            ; 0x1170

; DEBT rows:
;   0x0c48 st3 -> (9,0x00cb)
;   0x0c5a st3 -> (8,0x0c6e)
;   0x0c8c st3 -> (8,0x0cb2)
;   0x0c9e st3 -> (8,0x0d09)
;   0x0d27 st3 -> (8,0x0d49)
;   0x0d35 st3 -> (8,0x0d9a)
;   0x0db8 st3 -> (10,0x1547)

SEG08C  ENDS
        END
