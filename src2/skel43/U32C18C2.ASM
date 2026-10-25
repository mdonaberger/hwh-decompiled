; U32C18C2.ASM - UNLOCK.EXE ord-19 cell [0x132c,0x18c2) (1430 B of 6795; seg 19 gid 0x1090, census band).
; NEAR TWIN (measured this session): fixup tables identical (79/79); data differs at TWO per-binary immediate sites ([0x089d,0x089f) H=28 13 U=1c 0c; [0x08c5,0x08c7) same pair) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 22 fns (1E-class) 4,130 B + 7 runs 2,665 B = 6,795 checksum-true (both binaries, identical span tables); 79 fixups by-tgt 1:46 15:6 19:6 20:9 40:2 7:10; by-stype st3 73 / st2 2 / st5 4; 71 far-call sites.
; zone md5 d0ab03c6e95f29b696652e742627253a fixups 14 span 1430 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41b4 NEW EXT43 scaffold mint); (15*)(20*)(7*)(40*) neighbor providers (@Op20_* x6 NEW EXT43 scaffold mints); st2 (19,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG19C group in both EXE RSPs target-offset order (splits S43PB2H around the band); WORD SEGDEF at the 0x132c start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 004-exe-opens, org run 20261024-0109, lane ExeOpens. PARKED UNWIRED.

        .286

        EXTRN   @Op15_0a0e$qnv:FAR
        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_41b4$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op1_4831$qnv:FAR
        EXTRN   @Op20_1a01$qnv:FAR
        EXTRN   @Op20_1a6e$qnv:FAR
        EXTRN   @Op7_0a34$qnv:FAR
        EXTRN   @Op7_1e95$qnv:FAR

SEG19C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG19C

        DB 0dah, 040h, 050h                            ; 0x132c
        CALL    FAR PTR @Op1_41b4$qnv                  ; 0x132f 9a +st3 -> (1,0x41b4) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0e0h, 089h, 046h, 0deh, 066h, 083h, 07eh ; 0x1334
        DB 0cah, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 003h, 08bh, 046h, 0cah, 06bh, 0c0h, 022h, 050h ; 0x1340
        CALL    FAR PTR @Op1_41b4$qnv                  ; 0x1350 9a +st3 -> (1,0x41b4) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0c8h, 089h, 046h, 0c6h, 066h, 083h ; 0x1355
        DB 07eh, 0cah, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 003h, 08bh, 046h, 0cah, 0c1h, 0e0h, 002h ; 0x1360
        DB 050h                                        ; 0x1370
        CALL    FAR PTR @Op1_41b4$qnv                  ; 0x1371 9a +st3 -> (1,0x41b4) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0c4h, 089h, 046h, 0c2h, 0c4h ; 0x1376
        DB 05eh, 00eh, 066h, 026h, 08bh, 047h, 00ch, 066h, 089h, 046h, 0beh, 0ebh, 00ch, 0c4h, 05eh, 0beh ; 0x1380
        DB 066h, 026h, 08bh, 047h, 00ch, 066h, 089h, 046h, 0beh, 066h, 083h, 07eh, 0beh, 000h, 074h, 00ah ; 0x1390
        DB 0c4h, 05eh, 0beh, 026h, 083h, 07fh, 010h, 001h, 074h, 0e3h, 066h, 083h, 07eh, 0beh, 000h, 074h ; 0x13a0
        DB 01ah, 08dh, 086h, 06ch, 0ffh, 016h, 050h, 08bh, 046h, 0beh, 005h, 01ah, 000h, 0ffh, 076h, 0c0h ; 0x13b0
        DB 050h, 0b9h, 022h, 000h                      ; 0x13c0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x13c4 9a +st3 -> (1,0x480f) EMITTED
        DB 0ebh, 05fh, 0c7h, 086h, 06ch, 0ffh, 000h    ; 0x13c9
        DB 000h, 0c7h, 086h, 06eh, 0ffh, 000h, 000h, 0c7h, 086h, 070h, 0ffh, 000h, 000h, 0c7h, 086h, 072h ; 0x13d0
        DB 0ffh, 0ffh, 0ffh, 0c7h, 086h, 074h, 0ffh, 0ffh, 0ffh, 0c7h, 086h, 076h, 0ffh, 0ffh, 0ffh, 0c7h ; 0x13e0
        DB 086h, 078h, 0ffh, 000h, 000h, 0c7h, 086h, 07ah, 0ffh, 009h, 000h, 0c7h, 086h, 07ch, 0ffh, 000h ; 0x13f0
        DB 000h, 0c7h, 086h, 07eh, 0ffh, 000h, 000h, 0c7h, 046h, 080h, 000h, 000h, 0c7h, 046h, 082h, 000h ; 0x1400
        DB 000h, 0c7h, 046h, 088h, 0ffh, 0ffh, 0c7h, 046h, 08ch, 001h, 000h, 0c7h, 046h, 086h, 0ffh, 0ffh ; 0x1410
        DB 0c7h, 046h, 08ah, 001h, 000h, 0c7h, 046h, 084h, 000h, 000h, 081h, 066h, 084h, 0ffh, 0feh, 066h ; 0x1420
        DB 0ffh, 076h, 0cah, 0ffh, 076h, 0c4h, 0ffh, 076h, 0c2h, 0ffh, 076h, 0c8h, 0ffh, 076h, 0c6h, 0ffh ; 0x1430
        DB 076h, 0e0h, 0ffh, 076h, 0deh, 08dh, 086h, 06ch, 0ffh, 08ch, 0d2h, 0b9h, 022h, 000h ; 0x1440
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x144e 9a +st3 -> (1,0x4831) EMITTED
        DB 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 03eh, 026h, 0ffh, 077h, 03ch ; 0x1453
        CALL    FAR PTR @Op15_0a0e$qnv                 ; 0x145e 9a +st3 -> (15,0x0a0e) EMITTED
        DB 083h, 0c4h, 036h, 066h, 0c7h, 046h, 0bah, 000h, 000h, 000h, 000h, 066h, 0c7h ; 0x1463
        DB 046h, 0b6h, 000h, 000h, 000h, 000h, 066h, 083h, 07eh, 0cah, 000h, 075h, 026h, 066h, 0c7h, 046h ; 0x1470
        DB 0cah, 001h, 000h, 000h, 000h, 08dh, 0b6h, 06ch, 0ffh, 08ch, 0d0h, 0c4h, 07eh, 0c6h, 01eh, 08eh ; 0x1480
        DB 0d8h, 0fch, 0b9h, 011h, 000h, 0f3h, 0a5h, 01fh, 0c4h, 05eh, 0c2h, 066h, 08bh, 046h, 0dah, 066h ; 0x1490
        DB 026h, 089h, 007h, 066h, 0ffh, 076h, 0dah, 016h, 08dh, 046h, 0b6h, 050h, 016h, 08dh, 046h, 0bah ; 0x14a0
        DB 050h, 0ffh, 076h, 0c4h, 0ffh, 076h, 0c2h, 0ffh, 076h, 0c8h, 0ffh, 076h, 0c6h, 066h, 0ffh, 076h ; 0x14b0
        DB 0cah                                        ; 0x14c0
        CALL    FAR PTR @Op7_0a34$qnv                  ; 0x14c1 9a +st3 -> (7,0x0a34) EMITTED
        DB 083h, 0c4h, 018h, 089h, 056h, 0d8h, 089h, 046h, 0d6h, 0ffh ; 0x14c6
        DB 076h, 0d8h, 0ffh, 076h, 0d6h, 066h, 0ffh, 076h, 0dah, 0ffh, 076h, 0e0h, 0ffh, 076h, 0deh, 0ffh ; 0x14d0
        DB 076h, 010h, 0ffh, 076h, 00eh                ; 0x14e0
        CALL    FAR PTR @Op7_1e95$qnv                  ; 0x14e5 9a +st3 -> (7,0x1e95) EMITTED
        DB 083h, 0c4h, 010h, 0ffh, 076h, 0c8h          ; 0x14ea
        DB 0ffh, 076h, 0c6h                            ; 0x14f0
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x14f3 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0c4h, 0ffh, 076h ; 0x14f8
        DB 0c2h                                        ; 0x1500
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x1501 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 00eh, 026h, 0f6h, 047h, 033h ; 0x1506
        DB 001h, 074h, 026h, 066h, 08bh, 046h, 0d6h, 066h, 089h, 046h, 0cah, 0ebh, 015h, 0c4h, 05eh, 0cah ; 0x1510
        DB 026h, 081h, 077h, 032h, 000h, 001h, 0c4h, 05eh, 0cah, 066h, 026h, 08bh, 047h, 008h, 066h, 089h ; 0x1520
        DB 046h, 0cah, 066h, 083h, 07eh, 0cah, 000h, 075h, 0e4h, 08bh, 046h, 0a2h, 089h, 046h, 0d0h, 08dh ; 0x1530
        DB 076h, 0a2h, 08ch, 0d0h, 08dh, 07eh, 08eh, 016h, 007h, 01eh, 08eh, 0d8h, 0fch, 0b9h, 00ah, 000h ; 0x1540
        DB 0f3h, 0a5h, 01fh, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0dah, 066h, 026h, 089h, 047h, 002h, 0c4h ; 0x1550
        DB 05eh, 006h, 066h, 08bh, 046h, 0dah, 066h, 026h, 089h, 047h, 006h, 016h, 08dh, 046h, 08eh, 050h ; 0x1560
        DB 08ah, 046h, 022h, 050h, 066h, 0ffh, 076h, 0dah, 0ffh, 076h, 0e0h, 0ffh, 076h, 0deh, 08bh, 046h ; 0x1570
        DB 0d6h, 005h, 050h, 000h, 0ffh, 076h, 0d8h, 050h, 0c4h, 05eh, 0d6h, 066h, 026h, 0ffh, 077h, 040h ; 0x1580
        DB 0ffh, 076h, 0d8h, 0ffh, 076h, 0d6h, 016h, 08dh, 046h, 0ceh, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1590
        DB 006h, 00eh, 0e8h, 0a9h, 0fah, 083h, 0c4h, 022h, 066h, 08bh, 046h, 08eh, 066h, 089h, 046h, 0a2h ; 0x15a0; e8 -> 0x104e cross-cell
        DB 066h, 08bh, 046h, 012h, 066h, 029h, 046h, 01eh, 066h, 08bh, 046h, 012h, 066h, 029h, 046h, 0eah ; 0x15b0
        DB 066h, 08bh, 046h, 012h, 066h, 029h, 046h, 0e6h, 08bh, 046h, 012h, 001h, 046h, 01ah, 0c4h, 05eh ; 0x15c0
        DB 00eh, 026h, 0f6h, 047h, 033h, 001h, 074h, 026h, 066h, 08bh, 046h, 0d6h, 066h, 089h, 046h, 0cah ; 0x15d0
        DB 0ebh, 015h, 0c4h, 05eh, 0cah, 026h, 081h, 077h, 032h, 000h, 001h, 0c4h, 05eh, 0cah, 066h, 026h ; 0x15e0
        DB 08bh, 047h, 008h, 066h, 089h, 046h, 0cah, 066h, 083h, 07eh, 0cah, 000h, 075h, 0e4h, 0c4h, 05eh ; 0x15f0
        DB 006h, 026h, 083h, 03fh, 000h, 075h, 029h, 066h, 083h, 07eh, 0eah, 000h, 075h, 015h, 08dh, 076h ; 0x1600
        DB 0a2h, 08ch, 0d0h, 0c4h, 07eh, 006h, 083h, 0c7h, 00eh, 01eh, 08eh, 0d8h, 0fch, 0b9h, 00ah, 000h ; 0x1610
        DB 0f3h, 0a5h, 01fh, 066h, 083h, 07eh, 0e6h, 000h, 075h, 006h, 0e9h, 0aah, 001h, 0e9h, 001h, 002h ; 0x1620
        DB 0e9h, 0dah, 001h, 0e9h, 0ceh, 001h, 0c4h, 05eh, 006h, 026h, 083h, 03fh, 002h, 00fh, 085h, 0f1h ; 0x1630
        DB 000h, 08bh, 05eh, 012h, 08eh, 046h, 01ch, 003h, 05eh, 01ah, 026h, 08ah, 047h, 0ffh, 098h, 03dh ; 0x1640
        DB 00dh, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0e1h, 066h, 08bh ; 0x1650
        DB 046h, 012h, 066h, 089h, 046h, 0e2h, 0c4h, 05eh, 00eh, 026h, 0f6h, 047h, 033h, 001h, 074h, 033h ; 0x1660
        DB 0c4h, 05eh, 00eh, 026h, 0f6h, 047h, 032h, 010h, 075h, 029h, 08bh, 046h, 0a2h, 089h, 046h, 0dah ; 0x1670
        DB 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 006h, 089h, 046h, 0deh, 08bh, 046h, 0aah, 089h, 046h, 0d8h ; 0x1680
        DB 08bh, 046h, 0b2h, 089h, 046h, 0dch, 016h, 08dh, 046h, 0d8h, 050h ; 0x1690
        CALL    FAR PTR @Op20_1a6e$qnv                 ; 0x169b 9a +st3 -> (20,0x1a6e) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0e2h, 0ffh, 076h, 01ch, 0ffh, 076h, 01ah, 08bh, 046h, 00eh, 005h ; 0x16a0
        DB 01ah, 000h, 0ffh, 076h, 010h, 050h, 0ffh, 076h, 0aeh, 0ffh, 076h, 0a2h, 00eh, 0e8h, 0a7h, 0f0h ; 0x16b0; e8 -> 0x0767 cross-cell
        DB 083h, 0c4h, 00eh, 066h, 098h, 066h, 089h, 046h, 0a2h, 0c4h, 05eh, 00eh, 026h, 0f6h, 047h, 033h ; 0x16c0
        DB 001h, 074h, 05ch, 0c4h, 05eh, 00eh, 026h, 0f6h, 047h, 032h, 010h, 075h, 052h, 080h, 07eh, 0e1h ; 0x16d0
        DB 000h, 074h, 005h, 0b8h, 008h, 000h, 0ebh, 002h, 033h, 0c0h, 003h, 046h, 0a2h, 089h, 046h, 0dah ; 0x16e0
        DB 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 006h, 089h, 046h, 0deh, 08bh, 046h, 0aah, 089h, 046h, 0d8h ; 0x16f0
        DB 08bh, 046h, 0b2h, 089h, 046h, 0dch, 08dh, 046h, 0d2h, 016h, 050h, 08bh, 046h, 00eh, 005h, 020h ; 0x1700
        DB 000h, 0ffh, 076h, 010h, 050h, 0b9h, 006h, 000h ; 0x1710
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x1718 9a +st3 -> (1,0x480f) EMITTED
        DB 016h, 08dh, 046h                            ; 0x171d
        DB 0d2h, 050h, 016h, 08dh, 046h, 0d8h, 050h    ; 0x1720
        CALL    FAR PTR @Op20_1a01$qnv                 ; 0x1727 9a +st3 -> (20,0x1a01) EMITTED
        DB 083h, 0c4h, 008h, 0e9h                      ; 0x172c
        DB 0bch, 000h, 0c4h, 05eh, 006h, 026h, 083h, 03fh, 000h, 00fh, 085h, 0b1h, 000h, 066h, 083h, 07eh ; 0x1730
        DB 0eah, 000h, 07eh, 014h, 066h, 08bh, 046h, 0eah, 066h, 03bh, 046h, 012h, 07dh, 00ah, 066h, 08bh ; 0x1740
        DB 046h, 0eah, 066h, 089h, 046h, 0e2h, 0ebh, 023h, 066h, 083h, 07eh, 0e6h, 000h, 07eh, 014h, 066h ; 0x1750
        DB 08bh, 046h, 0e6h, 066h, 03bh, 046h, 012h, 07dh, 00ah, 066h, 08bh, 046h, 0e6h, 066h, 089h, 046h ; 0x1760
        DB 0e2h, 0ebh, 008h, 066h, 08bh, 046h, 012h, 066h, 089h, 046h, 0e2h, 016h, 08dh, 046h, 0eeh, 050h ; 0x1770
        DB 066h, 0ffh, 076h, 0e2h, 0ffh, 076h, 01ch, 0ffh, 076h, 01ah, 08bh, 046h, 00eh, 005h, 01ah, 000h ; 0x1780
        DB 0ffh, 076h, 010h, 050h, 00eh, 0e8h, 08ah, 0eeh, 083h, 0c4h, 010h, 066h, 00fh, 0bfh, 046h, 0eeh ; 0x1790; e8 -> 0x0622 cross-cell
        DB 066h, 001h, 046h, 0a2h, 066h, 08bh, 046h, 0e2h, 066h, 029h, 046h, 0eah, 066h, 08bh, 046h, 0e2h ; 0x17a0
        DB 066h, 029h, 046h, 0e6h, 066h, 083h, 07eh, 0eah, 000h, 075h, 015h, 08dh, 076h, 0a2h, 08ch, 0d0h ; 0x17b0
        DB 0c4h, 07eh, 006h, 083h, 0c7h, 00eh, 01eh, 08eh, 0d8h, 0fch, 0b9h, 00ah, 000h, 0f3h, 0a5h, 01fh ; 0x17c0
        DB 066h, 083h, 07eh, 0e6h, 000h, 075h, 017h, 08dh, 076h, 0a2h, 08ch, 0d0h, 0c4h, 07eh, 006h, 083h ; 0x17d0
        DB 0c7h, 022h, 01eh, 08eh, 0d8h, 0fch, 0b9h, 00ah, 000h, 0f3h, 0a5h, 01fh, 0ebh, 043h, 066h, 08bh ; 0x17e0
        DB 046h, 0e2h, 066h, 029h, 046h, 012h, 066h, 08bh, 046h, 0e2h, 066h, 029h, 046h, 01eh, 08bh, 046h ; 0x17f0
        DB 0e2h, 001h, 046h, 01ah, 066h, 083h, 07eh, 012h, 000h, 00fh, 08fh, 029h, 0feh, 066h, 083h, 07eh ; 0x1800
        DB 01eh, 000h, 07fh, 002h, 0ebh, 01bh, 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 047h, 008h, 066h, 089h ; 0x1810
        DB 046h, 00eh, 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 047h, 040h, 066h, 089h, 046h, 012h, 0e9h, 059h ; 0x1820
        DB 0fah, 066h, 083h, 07eh, 024h, 000h, 074h, 012h, 08dh, 076h, 0a2h, 08ch, 0d0h, 0c4h, 07eh, 024h ; 0x1830
        DB 01eh, 08eh, 0d8h, 0fch, 0b9h, 00ah, 000h, 0f3h, 0a5h, 01fh, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x1840
        DB 05dh, 04dh, 0cbh                            ; 0x1850
FN1853:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 046h, 000h ; 0x1853
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1860 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 046h, 0f8h, 050h ; 0x1865
        DB 00eh, 0e8h, 08ch, 0e7h, 083h, 0c4h, 008h, 0c7h, 046h, 0b8h, 002h, 000h, 066h, 06ah, 000h, 08ah ; 0x1870; e8 -> 0x0000 cross-cell
        DB 046h, 022h, 050h, 066h, 0ffh, 076h, 01eh, 0ffh, 076h, 01ch, 0ffh, 076h, 01ah, 0ffh, 076h, 018h ; 0x1880
        DB 0ffh, 076h, 016h, 066h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x1890
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0b8h, 050h, 00eh, 0e8h, 0a2h, 0f7h, 083h, 0c4h, 022h, 016h ; 0x18a0; e8 -> 0x104e cross-cell
        DB 08dh, 046h, 0f8h, 050h, 00eh, 0e8h, 082h, 0e7h, 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x18b0; e8 -> 0x003a cross-cell
        DB 04dh, 0cbh                                  ; 0x18c0

SEG19C  ENDS
        END
