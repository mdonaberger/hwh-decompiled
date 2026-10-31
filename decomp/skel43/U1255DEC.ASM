; U1255DEC.ASM - UNLOCK.EXE ord-14 cell [0x5125,0x5dec) (3271 B of 26256; seg 14 gid 0x1068, census band).
; NEAR TWIN (measured this session): fixup tables identical (272/272); data differs at SEVEN per-binary immediate sites (14 B in 7 clusters of 2 B: [0x19c7,0x19c9) H=44 61 U=2c 58; [0x65e0,0x65e2) H=48 61 U=30 58; [0x65e4,0x65e6) same pair; [0x65ee,0x65f0) H=50 61 U=38 58; [0x65f2,0x65f4) H=4c 61 U=34 58; [0x65f7,0x65f9) H=54 61 U=3c 58; [0x6600,0x6602) H=58 61 U=40 58) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 57 fns (1E-class) 11,715 B + 36 runs 14,541 B = 26,256 checksum-true (both binaries, identical span tables); 272 fixups by-tgt 1:90 13:15 16:6 25:7 28:24 7:36 d:18 e:72 f:4; by-stype st2 19 / st3 216 / st5 37; 182 far-call sites.
; zone md5 eb96e7449c4d2a4d2d9e1919f4734192 fixups 30 span 3271 B
; DEBT CLASSES: st3 -> (13,{690f,6944,69cb,6a59}) + (22,03b1) neighbor providers (NEW EXT43 scaffold mints); (7,*)(15,*)(19,*)(22,03dd)(37,0ddd)(37,103c)(40,*)(1,*) real providers (landed); st2 (14,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C group in both EXE RSPs target-offset order (the S43PA4 split: SEG11C..SEG13C cushions S43PA4A slot between the SEG10C/SEG14C bands); BYTE SEGDEF at the 0x5125 start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w2, org run 20261024-0252, lane ExeW2. PARKED UNWIRED.

        .286

        EXTRN   @Op19_19b1$qnv:FAR
        EXTRN   @Op19_1a2e$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op37_103c$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op40_030b$qnv:FAR
        EXTRN   @Op7_0ed2$qnv:FAR
        EXTRN   @Op13_690f$qnv:FAR
        EXTRN   @Op14_0000$qnv:FAR
        EXTRN   @Op14_660a$qnv:FAR

        PUBLIC  @Op14_5125$qnv
        PUBLIC  @Op14_531c$qnv
        PUBLIC  @Op14_5496$qnv
        PUBLIC  @Op14_5568$qnv
        PUBLIC  @Op14_5576$qnv
        PUBLIC  @Op14_57ca$qnv
        PUBLIC  @Op14_57d8$qnv
        PUBLIC  @Op14_57e6$qnv
        PUBLIC  @Op14_580c$qnv
        PUBLIC  @Op14_5af6$qnv
        PUBLIC  @Op14_5b92$qnv
SEG14C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG14C

FN5125:
@Op14_5125$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x5125
        DB 028h, 000h                                  ; 0x5130
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5132 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0f2h, 0c4h ; 0x5137
        DB 05eh, 0f2h, 026h, 08bh, 007h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f2h, 026h, 08bh, 047h, 004h, 089h ; 0x5140
        DB 046h, 0f8h, 0c4h, 05eh, 0f2h, 026h, 08bh, 047h, 008h, 089h, 046h, 0fah, 0c4h, 05eh, 0f2h, 026h ; 0x5150
        DB 08bh, 047h, 00ch, 089h, 046h, 0fch, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h, 046h, 0dah ; 0x5160
        DB 066h, 089h, 046h, 0d6h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h, 046h, 0e2h, 066h, 089h ; 0x5170
        DB 046h, 0deh, 066h, 0c7h, 046h, 0e6h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 0c7h, 046h, 0eah, 0f0h, 0d8h ; 0x5180
        DB 0ffh, 0ffh, 06ah, 001h, 016h, 08dh, 046h, 0d6h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x5190
        DB 0e8h, 0ddh, 0c7h, 083h, 0c4h, 00ah, 066h, 081h, 07eh, 0deh, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 006h ; 0x51a0; e8 -> 0x1980 cross-cell
        DB 08bh, 046h, 0deh, 001h, 046h, 0f8h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 00ch, 000h, 074h ; 0x51b0
        DB 00dh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch, 0ebh, 00dh, 0ffh, 076h ; 0x51c0
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 058h, 0bbh, 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 010h, 066h ; 0x51d0; e8 -> 0x0d30 cross-cell
        DB 081h, 07eh, 0e6h, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 006h, 08bh, 046h, 0e6h, 001h, 046h, 0f8h, 066h ; 0x51e0
        DB 081h, 07eh, 0e2h, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 006h, 08bh, 046h, 0e2h, 029h, 046h, 0fch, 0ffh ; 0x51f0
        DB 076h, 018h, 0ffh, 076h, 016h, 066h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0c4h, 05eh, 006h ; 0x5200
        DB 066h, 026h, 0ffh, 077h, 01dh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 043h, 000h, 074h, 010h ; 0x5210
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 043h, 026h, 08bh, 057h, 002h, 026h, 08bh, 007h, 0ebh, 004h ; 0x5220
        DB 033h, 0d2h, 033h, 0c0h, 052h, 050h, 08bh, 046h, 006h, 005h, 035h, 000h, 0ffh, 076h, 008h, 050h ; 0x5230
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 040h, 0c1h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh ; 0x5240; e8 -> 0x138a cross-cell
        DB 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02fh, 026h ; 0x5250
        DB 0ffh, 077h, 02dh                            ; 0x5260
        CALL    FAR PTR @Op7_0ed2$qnv                  ; 0x5263 9a +st3 -> (7,0x0ed2) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h ; 0x5268
        DB 010h, 083h, 0c4h, 004h, 066h, 05ah, 066h, 02bh, 0d0h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 02dh ; 0x5270
        DB 066h, 026h, 08bh, 047h, 040h, 066h, 02bh, 0c2h, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x5280
        DB 02fh, 026h, 0ffh, 077h, 02dh, 016h, 08dh, 046h, 0f6h, 050h ; 0x5290
        CALL    FAR PTR @Op19_19b1$qnv                 ; 0x529a 9a +st3 -> (19,0x19b1) EMITTED
        DB 083h                                        ; 0x529f
        DB 0c4h, 024h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 070h, 0c1h, 083h, 0c4h, 004h, 089h ; 0x52a0; e8 -> 0x141c cross-cell
        DB 056h, 0f0h, 089h, 046h, 0eeh, 0c4h, 05eh, 016h, 066h, 08bh, 046h, 0eeh, 066h, 026h, 001h, 047h ; 0x52b0
        DB 004h, 0c4h, 05eh, 016h, 066h, 08bh, 046h, 0eeh, 066h, 026h, 001h, 047h, 008h, 0c4h, 05eh, 016h ; 0x52c0
        DB 066h, 08bh, 046h, 0eeh, 066h, 026h, 001h, 047h, 00ch, 0c4h, 05eh, 016h, 066h, 08bh, 046h, 0eeh ; 0x52d0
        DB 066h, 026h, 001h, 047h, 010h, 0c4h, 05eh, 016h, 066h, 08bh, 046h, 0eeh, 066h, 026h, 001h, 047h ; 0x52e0
        DB 018h, 0c4h, 05eh, 016h, 066h, 08bh, 046h, 0eeh, 066h, 026h, 001h, 047h, 01ch, 0c4h, 05eh, 016h ; 0x52f0
        DB 066h, 08bh, 046h, 0eeh, 066h, 026h, 001h, 047h, 020h, 0c4h, 05eh, 016h, 066h, 08bh, 046h, 0eeh ; 0x5300
        DB 066h, 026h, 001h, 047h, 024h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5310
FN531c:
@Op14_531c$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x531c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 024h, 000h ; 0x5320
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5329 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0b8h                                  ; 0x532e
        DB 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h, 046h, 0deh, 066h, 089h, 046h, 0dah, 066h, 0b8h, 0f0h, 0d8h ; 0x5330
        DB 0ffh, 0ffh, 066h, 089h, 046h, 0e6h, 066h, 089h, 046h, 0e2h, 066h, 0c7h, 046h, 0eah, 0f0h, 0d8h ; 0x5340
        DB 0ffh, 0ffh, 066h, 0c7h, 046h, 0eeh, 0f0h, 0d8h, 0ffh, 0ffh, 06ah, 001h, 016h, 08dh, 046h, 0dah ; 0x5350
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 015h, 0c6h, 083h, 0c4h, 00ah, 066h, 08bh ; 0x5360; e8 -> 0x1980 cross-cell
        DB 046h, 00ah, 066h, 089h, 046h, 0f2h, 0c4h, 05eh, 0f2h, 026h, 08bh, 007h, 089h, 046h, 0f6h, 0c4h ; 0x5370
        DB 05eh, 0f2h, 026h, 08bh, 047h, 004h, 089h, 046h, 0f8h, 0c4h, 05eh, 0f2h, 026h, 08bh, 047h, 008h ; 0x5380
        DB 089h, 046h, 0fah, 0c4h, 05eh, 0f2h, 026h, 08bh, 047h, 00ch, 089h, 046h, 0fch, 066h, 081h, 07eh ; 0x5390
        DB 0e2h, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 006h, 08bh, 046h, 0e2h, 001h, 046h, 0f8h, 0c4h, 05eh, 006h ; 0x53a0
        DB 066h, 026h, 083h, 07fh, 00ch, 000h, 074h, 00dh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 00eh, 026h ; 0x53b0
        DB 08bh, 047h, 00ch, 0ebh, 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 061h, 0b9h, 083h ; 0x53c0; e8 -> 0x0d30 cross-cell
        DB 0c4h, 004h, 00bh, 0c2h, 075h, 010h, 066h, 081h, 07eh, 0eah, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 006h ; 0x53d0
        DB 08bh, 046h, 0eah, 001h, 046h, 0f8h, 066h, 081h, 07eh, 0e6h, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 006h ; 0x53e0
        DB 08bh, 046h, 0e6h, 029h, 046h, 0fch, 066h, 0ffh, 076h, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 0ffh ; 0x53f0
        DB 077h, 01dh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 043h, 000h, 074h, 010h, 0c4h, 05eh, 006h ; 0x5400
        DB 026h, 0c4h, 05fh, 043h, 026h, 08bh, 057h, 002h, 026h, 08bh, 007h, 0ebh, 004h, 033h, 0d2h, 033h ; 0x5410
        DB 0c0h, 052h, 050h, 08bh, 046h, 006h, 005h, 035h, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 008h ; 0x5420
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 053h, 0bfh, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h ; 0x5430; e8 -> 0x138a cross-cell
        DB 083h, 0c4h, 004h, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02fh, 026h, 0ffh, 077h, 02dh ; 0x5440
        CALL    FAR PTR @Op7_0ed2$qnv                  ; 0x5450 9a +st3 -> (7,0x0ed2) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h ; 0x5455
        DB 004h, 066h, 05ah, 066h, 02bh, 0d0h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 02dh, 066h, 026h, 08bh ; 0x5460
        DB 047h, 040h, 066h, 02bh, 0c2h, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02fh, 026h, 0ffh ; 0x5470
        DB 077h, 02dh, 016h, 08dh, 046h, 0f6h, 050h    ; 0x5480
        CALL    FAR PTR @Op19_1a2e$qnv                 ; 0x5487 9a +st3 -> (19,0x1a2e) EMITTED
        DB 083h, 0c4h, 01ch, 08dh                      ; 0x548c
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x5490
FN5496:
@Op14_5496$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x5496
        DB 0b8h, 00ch, 000h                            ; 0x54a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x54a3 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 010h ; 0x54a8
        DB 000h, 074h, 00dh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00dh ; 0x54b0
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c8h, 0b7h, 083h, 0c4h, 004h, 089h, 056h, 0fch ; 0x54c0; e8 -> 0x0c92 cross-cell
        DB 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x54d0
        DB 0cbh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0fch, 0b8h, 083h, 0c4h, 004h, 089h, 056h ; 0x54e0; e8 -> 0x0de7 cross-cell
        DB 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 075h, 007h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x54f0
        DB 04dh, 0cbh, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0f2h, 0ebh, 025h, 0c4h, 05eh, 0f2h, 066h ; 0x5500
        DB 026h, 08bh, 047h, 014h, 066h, 089h, 046h, 0f2h, 0ebh, 00ch, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh ; 0x5510
        DB 047h, 010h, 066h, 089h, 046h, 0f2h, 0c4h, 05eh, 0f2h, 066h, 026h, 083h, 07fh, 010h, 000h, 075h ; 0x5520
        DB 0e9h, 0c4h, 05eh, 0f2h, 026h, 0c4h, 05fh, 014h, 026h, 080h, 07fh, 018h, 000h, 075h, 0cdh, 06ah ; 0x5530
        DB 000h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 00eh, 0e8h, 0f5h ; 0x5540; e8 -> 0x0a46 cross-cell
        DB 0b4h, 083h, 0c4h, 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0dfh, 0bch, 083h, 0c4h ; 0x5550; e8 -> 0x123d cross-cell
        DB 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5560
@Op14_5568$qnv LABEL BYTE                        ; = 0x5568 (XL0715 mint)
        DD      FAR PTR @Op13_690f$qnv                  ; 0x5568 +st3 -> (13,0x690f) EMITTED
        DB 08fh, 040h, 0fah, 0ffh ; 0x556c
        DB 000h, 000h, 000h, 000h, 000h, 000h ; 0x5570
@Op14_5576$qnv LABEL BYTE                        ; = 0x5576 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h ; 0x5576
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x5580; st5@0x558a (14,0x5568) RAW/DEBT
FN558c:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x558c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 04eh, 000h ; 0x5590
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5599 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x559e
        DB      0ffh, 0ffh              ; 0x559f +st2 -> (14,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op14_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x55a1
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x55a4 9a +st3 -> (40,0x0000) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh    ; 0x55a9
        DB 010h, 000h, 074h, 00dh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh ; 0x55b0
        DB 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c7h, 0b6h, 083h, 0c4h, 004h, 00bh, 0c2h ; 0x55c0; e8 -> 0x0c92 cross-cell
        DB 074h, 003h, 0e9h, 0b5h, 000h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0d8h, 0ebh, 00ch, 0c4h ; 0x55d0
        DB 05eh, 0d8h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0d8h, 0c4h, 05eh, 0d8h, 066h, 026h ; 0x55e0
        DB 083h, 07fh, 008h, 000h, 074h, 00eh, 0c4h, 05eh, 0d8h, 026h, 0c4h, 05fh, 008h, 026h, 080h, 07fh ; 0x55f0
        DB 018h, 000h, 075h, 0dbh, 0c4h, 05eh, 0d8h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0d4h ; 0x5600
        DB 0c4h, 05eh, 0d4h, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0d4h, 026h, 08bh ; 0x5610
        DB 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00dh, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 00eh, 0e8h ; 0x5620; e8 -> 0x0c92 cross-cell
        DB 060h, 0b6h, 083h, 0c4h, 004h, 089h, 056h, 0d2h, 089h, 046h, 0d0h, 066h, 083h, 07eh, 0d0h, 000h ; 0x5630
        DB 075h, 056h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 00eh, 0e8h, 061h, 0b5h, 083h, 0c4h, 004h, 052h ; 0x5640; e8 -> 0x0bad cross-cell
        DB 050h, 00eh, 0e8h, 041h, 0feh, 083h, 0c4h, 004h, 0c4h, 05eh, 0d4h, 066h, 026h, 083h, 07fh, 010h ; 0x5650; e8 -> 0x5496 intra-cell
        DB 000h, 074h, 00dh, 0c4h, 05eh, 0d4h, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00dh ; 0x5660
        DB 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 00eh, 0e8h, 018h, 0b6h, 083h, 0c4h, 004h, 089h, 056h, 0d2h ; 0x5670; e8 -> 0x0c92 cross-cell
        DB 089h, 046h, 0d0h, 066h, 083h, 07eh, 0d0h, 000h, 075h, 00eh, 08bh, 046h, 0dch, 036h, 0a3h, 014h ; 0x5680
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h ; 0x5690
        DB 046h, 0b4h, 066h, 089h, 046h, 0b0h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h, 046h, 0bch ; 0x56a0
        DB 066h, 089h, 046h, 0b8h, 066h, 0c7h, 046h, 0c0h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 0c7h, 046h, 0c4h ; 0x56b0
        DB 0f0h, 0d8h, 0ffh, 0ffh, 06ah, 001h, 016h, 08dh, 046h, 0b0h, 050h, 0ffh, 076h, 0d2h, 0ffh, 076h ; 0x56c0
        DB 0d0h, 00eh, 0e8h, 0abh, 0c2h, 083h, 0c4h, 00ah, 0c4h, 05eh, 0d0h, 066h, 026h, 08bh, 047h, 021h ; 0x56d0; e8 -> 0x1980 cross-cell
        DB 066h, 089h, 046h, 0cch, 066h, 081h, 07eh, 0b0h, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 008h, 066h, 08bh ; 0x56e0
        DB 046h, 0b0h, 066h, 029h, 046h, 0cch, 066h, 081h, 07eh, 0b4h, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 008h ; 0x56f0
        DB 066h, 08bh, 046h, 0b4h, 066h, 029h, 046h, 0cch, 066h, 0ffh, 076h, 0cch, 0ffh, 076h, 0d2h, 0ffh ; 0x5700
        DB 076h, 0d0h, 00eh, 0e8h, 002h, 0c1h, 083h, 0c4h, 008h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah ; 0x5710; e8 -> 0x1818 cross-cell
        DB 000h, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 00eh, 0e8h, 08fh, 0bdh, 083h, 0c4h, 00eh, 089h, 056h ; 0x5720; e8 -> 0x14ba cross-cell
        DB 0cah, 089h, 046h, 0c8h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h ; 0x5730
        DB 008h, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h, 00eh, 0e8h, 0fbh, 0b2h, 083h, 0c4h, 00ah, 0ffh, 076h ; 0x5740; e8 -> 0x0a46 cross-cell
        DB 0d2h, 0ffh, 076h, 0d0h, 00eh, 0e8h, 0e5h, 0bah, 083h, 0c4h, 004h, 066h, 08bh, 046h, 0d0h, 066h ; 0x5750; e8 -> 0x123d cross-cell
        DB 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh ; 0x5760
        DB 076h, 0fah                                  ; 0x5770
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x5772 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h ; 0x5777
        DB 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x5780; e8 -> 0x5797 intra-cell
        DB 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h ; 0x5790; e8 -> 0x57a8 intra-cell
        DB 006h, 000h, 0ebh, 000h, 0c4h, 05eh, 0d4h, 066h, 026h, 083h, 07fh, 019h, 004h, 07ch, 00dh, 0ffh ; 0x57a0
        DB 076h, 0d6h, 0ffh, 076h, 0d4h, 00eh, 0e8h, 0d7h, 0aah, 083h, 0c4h, 004h, 08bh, 046h, 0dch, 036h ; 0x57b0; e8 -> 0x0290 cross-cell
        DB 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x57c0
@Op14_57ca$qnv LABEL BYTE                        ; = 0x57ca (XL0715 mint)
        DD      FAR PTR @Op13_690f$qnv                  ; 0x57ca +st3 -> (13,0x690f) EMITTED
        DB 087h, 020h ; 0x57ce
        DB 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x57d0
@Op14_57d8$qnv LABEL BYTE                        ; = 0x57d8 (XL0715 mint)
        DD      FAR PTR @Op14_660a$qnv                  ; 0x57d8 +st3 -> (14,0x660a) EMITTED
        DB 087h, 020h, 0f6h, 0ffh ; 0x57dc
        DB 000h, 000h, 000h, 000h, 000h, 000h ; 0x57e0
@Op14_57e6$qnv LABEL BYTE                        ; = 0x57e6 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0d8h, 0ffh, 000h, 000h, 005h, 000h ; 0x57e6
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x57f0; st5@0x57fa (14,0x57ca) RAW/DEBT
        DB 000h, 000h, 0ffh, 0ffh, 016h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x5800; st5@0x580a (14,0x57d8) RAW/DEBT
FN580c:
@Op14_580c$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x580c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 03eh, 000h ; 0x5810
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5819 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x581e
        DB      0ffh, 0ffh              ; 0x581f +st2 -> (14,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op14_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x5821
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x5824 9a +st3 -> (40,0x0000) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h    ; 0x5829
        DB 01dh, 066h, 03bh, 046h, 00ah, 07ch, 007h, 066h, 083h, 07eh, 00eh, 000h, 07dh, 013h, 033h, 0d2h ; 0x5830
        DB 033h, 0c0h, 08bh, 05eh, 0d8h, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x5840
        DB 0cbh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh, 046h, 00eh, 07dh, 00ch, 0c4h ; 0x5850
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 089h, 046h, 00eh, 06ah, 047h ; 0x5860
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x586d 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 020h, 0c7h ; 0x5872
        DB 046h, 0e4h, 00eh, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 072h, 0a7h, 083h, 0c4h ; 0x5880; e8 -> 0x0000 cross-cell
        DB 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 002h, 0c7h, 046h, 0e4h, 006h, 000h, 0ebh, 000h, 08bh ; 0x5890
        DB 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0d6h, 089h, 046h, 0d4h, 066h, 08bh, 046h, 00eh, 066h ; 0x58a0
        DB 02bh, 046h, 00ah, 0c4h, 05eh, 0d4h, 066h, 026h, 089h, 047h, 01dh, 0c4h, 05eh, 006h, 066h, 026h ; 0x58b0
        DB 083h, 07fh, 031h, 000h, 00fh, 084h, 0c7h, 000h, 06ah, 018h ; 0x58c0
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x58ca 9a +st3 -> (1,0x415e) EMITTED
        DB 083h                                        ; 0x58cf
        DB 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 00fh, 084h, 082h, 000h, 0c7h, 046h ; 0x58d0
        DB 0e4h, 01eh, 000h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0d0h, 066h, 083h, 07eh, 0d0h, 000h ; 0x58e0
        DB 074h, 008h, 08bh, 056h, 0d2h, 08bh, 046h, 0d0h, 0ebh, 010h, 06ah, 018h ; 0x58f0
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x58fc 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0d2h, 089h, 046h, 0d0h, 00bh, 0c2h, 074h, 045h, 0c4h, 05eh ; 0x5901
        DB 0d0h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 0d0h, 066h ; 0x5910
        DB 026h, 089h, 007h, 0c4h, 05eh, 0d0h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 026h, 089h, 047h ; 0x5920
        DB 00ch, 0c4h, 05eh, 0d0h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 0d0h, 066h, 026h, 0c7h, 047h ; 0x5930
        DB 010h, 0f0h, 0d8h, 0ffh, 0ffh, 0c4h, 05eh, 0d0h, 066h, 026h, 0c7h, 047h, 014h, 0f0h, 0d8h, 0ffh ; 0x5940
        DB 0ffh, 0ebh, 000h, 08bh, 056h, 0d2h, 08bh, 046h, 0d0h, 0c7h, 046h, 0e4h, 016h, 000h, 0ebh, 000h ; 0x5950
        DB 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 0c4h, 05eh, 0d4h, 026h, 089h, 057h, 033h, 026h, 089h, 047h ; 0x5960
        DB 031h, 0c4h, 05eh, 0d4h, 026h, 0ffh, 077h, 033h, 026h, 0ffh, 077h, 031h, 0c4h, 05eh, 006h, 026h ; 0x5970
        DB 0ffh, 077h, 033h, 026h, 0ffh, 077h, 031h, 0b9h, 018h, 000h ; 0x5980
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x598a 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h                                        ; 0x598f
        DB 05eh, 006h, 026h, 08ah, 047h, 018h, 0c4h, 05eh, 0d4h, 026h, 088h, 047h, 018h, 0c4h, 05eh, 006h ; 0x5990
        DB 066h, 026h, 083h, 07fh, 014h, 000h, 075h, 04eh, 0c4h, 05eh, 0d4h, 066h, 026h, 0ffh, 077h, 01dh ; 0x59a0
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x59b0 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0d4h, 026h, 089h, 057h, 045h, 026h ; 0x59b5
        DB 089h, 047h, 043h, 0c4h, 05eh, 0d4h, 066h, 026h, 0ffh, 077h, 01dh, 0c4h, 05eh, 0d4h, 026h, 0c4h ; 0x59c0
        DB 05fh, 043h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 043h ; 0x59d0
        DB 026h, 08bh, 007h, 003h, 046h, 00ah, 026h, 0ffh, 077h, 002h, 050h ; 0x59e0
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x59eb 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 0e9h, 0ebh, 000h, 066h, 0c7h, 046h, 0cch, 000h, 000h, 000h, 000h, 0c4h, 05eh ; 0x59f0
        DB 006h, 066h, 026h, 08bh, 047h, 014h, 066h, 089h, 046h, 0c8h, 066h, 0c7h, 046h, 0c0h, 000h, 000h ; 0x5a00
        DB 000h, 000h, 0ebh, 018h, 0c4h, 05eh, 0c8h, 066h, 026h, 08bh, 047h, 01dh, 066h, 001h, 046h, 0cch ; 0x5a10
        DB 0c4h, 05eh, 0c8h, 066h, 026h, 08bh, 047h, 010h, 066h, 089h, 046h, 0c8h, 0c4h, 05eh, 0c8h, 066h ; 0x5a20
        DB 026h, 08bh, 047h, 01dh, 066h, 003h, 046h, 0cch, 066h, 03bh, 046h, 00ah, 07ch, 0d6h, 0e9h, 094h ; 0x5a30
        DB 000h, 066h, 08bh, 046h, 00eh, 066h, 02bh, 046h, 0cch, 066h, 050h, 066h, 08bh, 046h, 00ah, 066h ; 0x5a40
        DB 02bh, 046h, 0cch, 066h, 050h, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h, 00eh, 0e8h, 0adh, 0fdh, 083h ; 0x5a50; e8 -> 0x580c intra-cell
        DB 0c4h, 00ch, 089h, 056h, 0c6h, 089h, 046h, 0c4h, 0c4h, 05eh, 0c4h, 066h, 08bh, 046h, 0d4h, 066h ; 0x5a60
        DB 026h, 089h, 047h, 008h, 0c4h, 05eh, 0d4h, 066h, 026h, 083h, 07fh, 014h, 000h, 075h, 00eh, 0c4h ; 0x5a70
        DB 05eh, 0d4h, 066h, 08bh, 046h, 0c4h, 066h, 026h, 089h, 047h, 014h, 0ebh, 018h, 0c4h, 05eh, 0c0h ; 0x5a80
        DB 066h, 08bh, 046h, 0c4h, 066h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 0c4h, 066h, 08bh, 046h, 0c0h ; 0x5a90
        DB 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 0d4h, 066h, 026h, 0ffh, 047h, 019h, 066h, 08bh, 046h ; 0x5aa0
        DB 0c4h, 066h, 089h, 046h, 0c0h, 0c4h, 05eh, 0c8h, 066h, 026h, 08bh, 047h, 01dh, 066h, 001h, 046h ; 0x5ab0
        DB 0cch, 066h, 08bh, 046h, 0cch, 066h, 089h, 046h, 00ah, 0c4h, 05eh, 0c8h, 066h, 026h, 08bh, 047h ; 0x5ac0
        DB 010h, 066h, 089h, 046h, 0c8h, 066h, 08bh, 046h, 0cch, 066h, 03bh, 046h, 00eh, 00fh, 08ch, 060h ; 0x5ad0
        DB 0ffh, 08bh, 056h, 0d6h, 08bh, 046h, 0d4h, 08bh, 05eh, 0d8h, 036h, 089h, 01eh, 014h, 000h, 08dh ; 0x5ae0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x5af0
FN5af6:
@Op14_5af6$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x5af6
        DB 0b8h, 00ch, 000h                            ; 0x5b00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5b03 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h ; 0x5b08
        DB 066h, 0c7h, 046h, 0f6h, 000h, 000h, 000h, 000h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0f2h ; 0x5b10
        DB 0ebh, 062h, 0ebh, 018h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 040h, 066h, 001h, 046h, 0f6h ; 0x5b20
        DB 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 00ah, 0c4h, 05eh, 00ah, 066h ; 0x5b30
        DB 026h, 083h, 07fh, 008h, 000h, 074h, 012h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 040h, 066h ; 0x5b40
        DB 003h, 046h, 0f6h, 066h, 03bh, 046h, 0fah, 07eh, 0cbh, 0c4h, 05eh, 0f2h, 066h, 08bh, 046h, 00ah ; 0x5b50
        DB 066h, 026h, 089h, 047h, 02dh, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 047h, 01dh, 066h, 001h, 046h ; 0x5b60
        DB 0fah, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 00eh, 0e8h, 07ch, 0b0h, 083h, 0c4h, 004h, 089h, 056h ; 0x5b70; e8 -> 0x0bf7 cross-cell
        DB 0f4h, 089h, 046h, 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 075h, 097h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x5b80
        DB 04dh, 0cbh                                  ; 0x5b90
FN5b92:
@Op14_5b92$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 028h, 000h ; 0x5b92
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5b9f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 00eh, 066h, 0b8h, 080h, 01ah, 006h, 000h, 066h, 026h, 089h ; 0x5ba4
        DB 047h, 008h, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 00eh, 066h, 026h, 089h ; 0x5bb0
        DB 007h, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x5bc0
        DB 00eh, 0e8h, 0e6h, 0b8h, 083h, 0c4h, 00eh, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c6h, 046h, 0f9h ; 0x5bd0; e8 -> 0x14ba cross-cell
        DB 000h, 0c6h, 046h, 0f3h, 000h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h, 046h, 0dah, 066h ; 0x5be0
        DB 089h, 046h, 0d6h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h, 046h, 0e2h, 066h, 089h, 046h ; 0x5bf0
        DB 0deh, 066h, 0c7h, 046h, 0e6h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 0c7h, 046h, 0eah, 0f0h, 0d8h, 0ffh ; 0x5c00
        DB 0ffh, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 00ch, 000h, 074h, 00dh, 0c4h, 05eh, 0fah, 026h ; 0x5c10
        DB 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch, 0ebh, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh ; 0x5c20
        DB 0e8h, 0fdh, 0b0h, 083h, 0c4h, 004h, 00bh, 0c2h, 074h, 02bh, 0c4h, 05eh, 0fah, 066h, 026h, 083h ; 0x5c30; e8 -> 0x0d30 cross-cell
        DB 07fh, 00ch, 000h, 074h, 00dh, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch ; 0x5c40
        DB 0ebh, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0d4h, 0b0h, 083h, 0c4h, 004h, 089h ; 0x5c50; e8 -> 0x0d30 cross-cell
        DB 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0adh, 0b7h, 083h ; 0x5c60; e8 -> 0x141c cross-cell
        DB 0c4h, 004h, 089h, 056h, 0f6h, 089h, 046h, 0f4h, 066h, 083h, 07eh, 0fah, 000h, 074h, 014h, 06ah ; 0x5c70
        DB 001h, 016h, 08dh, 046h, 0d6h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0f0h, 0bch ; 0x5c80; e8 -> 0x1980 cross-cell
        DB 083h, 0c4h, 00ah, 0e9h, 032h, 001h, 066h, 081h, 07eh, 0deh, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 006h ; 0x5c90
        DB 066h, 08bh, 046h, 0deh, 0ebh, 003h, 066h, 033h, 0c0h, 066h, 089h, 046h, 0eeh, 0c4h, 05eh, 0fah ; 0x5ca0
        DB 066h, 026h, 083h, 07fh, 00ch, 000h, 074h, 00dh, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 00eh, 026h ; 0x5cb0
        DB 08bh, 047h, 00ch, 0ebh, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 061h, 0b0h, 083h ; 0x5cc0; e8 -> 0x0d30 cross-cell
        DB 0c4h, 004h, 00bh, 0c2h, 075h, 017h, 066h, 081h, 07eh, 0e6h, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 006h ; 0x5cd0
        DB 066h, 08bh, 046h, 0e6h, 0ebh, 003h, 066h, 033h, 0c0h, 066h, 001h, 046h, 0eeh, 0c4h, 05eh, 0fah ; 0x5ce0
        DB 066h, 026h, 08bh, 047h, 03eh, 0c4h, 05eh, 00eh, 066h, 026h, 03bh, 047h, 004h, 07dh, 029h, 080h ; 0x5cf0
        DB 07eh, 0f9h, 000h, 075h, 00fh, 0c4h, 05eh, 00eh, 066h, 08bh, 046h, 0f4h, 066h, 026h, 089h, 007h ; 0x5d00
        DB 0c6h, 046h, 0f9h, 001h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 03eh, 066h, 003h, 046h, 0eeh ; 0x5d10
        DB 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h, 004h, 080h, 07eh, 0f9h, 000h, 074h, 035h, 0c4h, 05eh ; 0x5d20
        DB 0fah, 066h, 026h, 083h, 07fh, 010h, 000h, 075h, 010h, 066h, 081h, 07eh, 0dah, 0f0h, 0d8h, 0ffh ; 0x5d30
        DB 0ffh, 074h, 006h, 066h, 08bh, 046h, 0dah, 0ebh, 003h, 066h, 033h, 0c0h, 0c4h, 05eh, 0fah, 066h ; 0x5d40
        DB 026h, 08bh, 057h, 021h, 066h, 003h, 056h, 0f4h, 066h, 003h, 0c2h, 0c4h, 05eh, 00eh, 066h, 026h ; 0x5d50
        DB 089h, 047h, 008h, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 042h, 000h, 074h, 018h, 0c6h, 046h, 0f3h ; 0x5d60
        DB 001h, 0c4h, 05eh, 00eh, 066h, 026h, 0c7h, 047h, 004h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 0fah ; 0x5d70
        DB 026h, 0c6h, 047h, 042h, 000h, 0c4h, 05eh, 0fah, 066h, 026h, 0c7h, 047h, 03eh, 080h, 01ah, 006h ; 0x5d80
        DB 000h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 021h, 066h, 001h, 046h, 0f4h, 0c4h, 05eh, 0fah ; 0x5d90
        DB 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 012h, 026h ; 0x5da0
        DB 08bh, 047h, 010h, 0ebh, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0d3h, 0aeh, 083h ; 0x5db0; e8 -> 0x0c92 cross-cell
        DB 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 00fh, 085h, 0c5h ; 0x5dc0
        DB 0feh, 080h, 07eh, 0f9h, 000h, 075h, 00bh, 0c4h, 05eh, 00eh, 066h, 026h, 0c7h, 007h, 0ffh, 0ffh ; 0x5dd0
        DB 0ffh, 0ffh, 08ah, 046h, 0f3h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5de0

; DEBT rows:
;   0x5568 st3 -> (13,0x690f)
;   0x558a st5 -> (14,0x5568)
;   0x559f st2 -> (14,0x0000)
;   0x55a2 st5 -> (14,0x5576)
;   0x57ca st3 -> (13,0x690f)
;   0x57d8 st3 -> (14,0x660a)
;   0x57fa st5 -> (14,0x57ca)
;   0x580a st5 -> (14,0x57d8)
;   0x581f st2 -> (14,0x0000)
;   0x5822 st5 -> (14,0x57e6)

SEG14C  ENDS
        END
