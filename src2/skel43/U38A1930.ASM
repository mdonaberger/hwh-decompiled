; U38A1930.ASM - UNLOCK.EXE ord-14 cell [0x138a,0x1930) (1446 B of 26256; seg 14 gid 0x1068, census band).
; NEAR TWIN (measured this session): fixup tables identical (272/272); data differs at SEVEN per-binary immediate sites (14 B in 7 clusters of 2 B: [0x19c7,0x19c9) H=44 61 U=2c 58; [0x65e0,0x65e2) H=48 61 U=30 58; [0x65e4,0x65e6) same pair; [0x65ee,0x65f0) H=50 61 U=38 58; [0x65f2,0x65f4) H=4c 61 U=34 58; [0x65f7,0x65f9) H=54 61 U=3c 58; [0x6600,0x6602) H=58 61 U=40 58) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 57 fns (1E-class) 11,715 B + 36 runs 14,541 B = 26,256 checksum-true (both binaries, identical span tables); 272 fixups by-tgt 1:90 13:15 16:6 25:7 28:24 7:36 d:18 e:72 f:4; by-stype st2 19 / st3 216 / st5 37; 182 far-call sites.
; zone md5 e3927bb7703758492cd28965b02866f3 fixups 8 span 1446 B
; DEBT CLASSES: st3 -> (13,{690f,6944,69cb,6a59}) + (22,03b1) neighbor providers (NEW EXT43 scaffold mints); (7,*)(15,*)(19,*)(22,03dd)(37,0ddd)(37,103c)(40,*)(1,*) real providers (landed); st2 (14,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C group in both EXE RSPs target-offset order (the S43PA4 split: SEG11C..SEG13C cushions S43PA4A slot between the SEG10C/SEG14C bands); WORD SEGDEF at the 0x138a start; mints 2.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w2, org run 20261024-0252, lane ExeW2. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR

        PUBLIC  @Op14_138a$qnv
        PUBLIC  @Op14_141c$qnv
        PUBLIC  @Op14_14ba$qnv
        PUBLIC  @Op14_15f6$qnv
        PUBLIC  @Op14_18e0$qnv

SEG14C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG14C

FN138a:
@Op14_138a$qnv:                          ; = FN138A (the SEG14C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x138a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h    ; 0x1390
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1397 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h                      ; 0x139c
        DB 026h, 083h, 07fh, 008h, 000h, 074h, 01dh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh ; 0x13a0
        DB 077h, 008h, 00eh, 0e8h, 0d4h, 0ffh, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h ; 0x13b0; e8 -> 0x138a intra-cell
        DB 0c4h, 004h, 0ebh, 003h, 066h, 033h, 0c0h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h ; 0x13c0
        DB 083h, 07fh, 008h, 000h, 074h, 039h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 08bh, 047h ; 0x13d0
        DB 016h, 026h, 08bh, 057h, 014h, 089h, 046h, 0f8h, 089h, 056h, 0f6h, 0ebh, 018h, 0c4h, 05eh, 0f6h ; 0x13e0
        DB 066h, 026h, 08bh, 047h, 01dh, 066h, 001h, 046h, 0fah, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h ; 0x13f0
        DB 010h, 066h, 089h, 046h, 0f6h, 066h, 08bh, 046h, 0f6h, 066h, 03bh, 046h, 006h, 075h, 0deh, 08bh ; 0x1400
        DB 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1410
FN141c:
@Op14_141c$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x141c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x1420
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1429 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh                                  ; 0x142e
        DB 006h, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 029h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah ; 0x1430
        DB 026h, 0ffh, 077h, 008h, 00eh, 0e8h, 0d4h, 0ffh, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h ; 0x1440; e8 -> 0x141c intra-cell
        DB 010h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 066h, 026h, 003h, 047h, 025h ; 0x1450
        DB 0ebh, 003h, 066h, 033h, 0c0h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh ; 0x1460
        DB 008h, 000h, 074h, 039h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 08bh, 047h, 016h, 026h ; 0x1470
        DB 08bh, 057h, 014h, 089h, 046h, 0f8h, 089h, 056h, 0f6h, 0ebh, 018h, 0c4h, 05eh, 0f6h, 066h, 026h ; 0x1480
        DB 08bh, 047h, 021h, 066h, 001h, 046h, 0fah, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 010h, 066h ; 0x1490
        DB 089h, 046h, 0f6h, 066h, 08bh, 046h, 0f6h, 066h, 03bh, 046h, 006h, 075h, 0deh, 08bh, 056h, 0fch ; 0x14a0
        DB 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x14b0
FN14ba:
@Op14_14ba$qnv:                          ; = FN14BA (the SEG14C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x14ba
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h    ; 0x14c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x14c7 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h                      ; 0x14cc
        DB 026h, 08bh, 047h, 01dh, 066h, 03bh, 046h, 00ah, 07dh, 00bh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h ; 0x14d0
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 014h, 000h, 075h, 01fh ; 0x14e0
        DB 066h, 083h, 07eh, 00eh, 000h, 074h, 00bh, 0c4h, 05eh, 00eh, 066h, 08bh, 046h, 00ah, 066h, 026h ; 0x14f0
        DB 089h, 007h, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h ; 0x1500
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 014h, 066h, 089h, 046h, 0fah, 066h, 0c7h, 046h, 0f6h, 000h ; 0x1510
        DB 000h, 000h, 000h, 0ebh, 018h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 01dh, 066h, 001h, 046h ; 0x1520
        DB 0f6h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 010h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh ; 0x1530
        DB 0fah, 000h, 074h, 012h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 01dh, 066h, 003h, 046h, 0f6h ; 0x1540
        DB 066h, 03bh, 046h, 00ah, 07ch, 0cfh, 080h, 07eh, 012h, 000h, 075h, 072h, 0c4h, 05eh, 0fah, 066h ; 0x1550
        DB 026h, 08bh, 047h, 01dh, 066h, 003h, 046h, 0f6h, 066h, 03bh, 046h, 00ah, 075h, 060h, 0c4h, 05eh ; 0x1560
        DB 0fah, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 012h ; 0x1570
        DB 026h, 08bh, 047h, 010h, 0ebh, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 002h, 0f7h ; 0x1580; e8 -> 0x0c92 cross-cell
        DB 083h, 0c4h, 004h, 00bh, 0c2h, 074h, 037h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 01dh, 066h ; 0x1590
        DB 001h, 046h, 0f6h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh ; 0x15a0
        DB 0fah, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x15b0
        DB 0fah, 00eh, 0e8h, 0cdh, 0f6h, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 08ah, 046h ; 0x15c0; e8 -> 0x0c92 cross-cell
        DB 012h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 08bh, 046h, 00ah, 066h, 02bh, 046h, 0f6h ; 0x15d0
        DB 066h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0ceh, 0feh, 083h, 0c4h, 00eh, 08dh ; 0x15e0; e8 -> 0x14ba intra-cell
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x15f0
FN15f6:
@Op14_15f6$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x15f6
        DB 0b8h, 024h, 000h                            ; 0x1600
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1603 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 014h ; 0x1608
        DB 000h, 00fh, 085h, 009h, 001h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 03bh, 046h ; 0x1610
        DB 00ah, 00fh, 08fh, 091h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh ; 0x1620
        DB 0c4h, 05eh, 006h, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00dh, 0ffh, 076h, 008h ; 0x1630
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 04bh, 0f6h, 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 068h, 066h, 0b8h ; 0x1640; e8 -> 0x0c92 cross-cell
        DB 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h, 046h, 0deh, 066h, 089h, 046h, 0dah, 066h, 0b8h, 0f0h, 0d8h ; 0x1650
        DB 0ffh, 0ffh, 066h, 089h, 046h, 0e6h, 066h, 089h, 046h, 0e2h, 066h, 0c7h, 046h, 0eah, 0f0h, 0d8h ; 0x1660
        DB 0ffh, 0ffh, 066h, 0c7h, 046h, 0eeh, 0f0h, 0d8h, 0ffh, 0ffh, 06ah, 001h, 016h, 08dh, 046h, 0dah ; 0x1670
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0f4h, 002h, 083h, 0c4h, 00ah, 066h ; 0x1680; e8 -> 0x1980 cross-cell
        DB 081h, 07eh, 0deh, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 01dh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h ; 0x1690
        DB 021h, 066h, 003h, 046h, 0deh, 066h, 03bh, 046h, 00ah, 07fh, 00bh, 033h, 0d2h, 033h, 0c0h, 08dh ; 0x16a0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 066h, 083h, 07eh, 00eh, 000h, 074h, 054h, 0c4h, 05eh, 006h ; 0x16b0
        DB 066h, 026h, 083h, 07fh, 00ch, 000h, 074h, 00dh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 00eh, 026h ; 0x16c0
        DB 08bh, 047h, 00ch, 0ebh, 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 051h, 0f6h, 083h ; 0x16d0; e8 -> 0x0d30 cross-cell
        DB 0c4h, 004h, 00bh, 0c2h, 075h, 01dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0bdh, 0f4h ; 0x16e0; e8 -> 0x0bad cross-cell
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h ; 0x16f0
        DB 025h, 0ebh, 003h, 066h, 033h, 0c0h, 066h, 003h, 046h, 00ah, 0c4h, 05eh, 00eh, 066h, 026h, 089h ; 0x1700
        DB 007h, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh ; 0x1710
        DB 006h, 066h, 026h, 08bh, 047h, 014h, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x1720
        DB 047h, 025h, 066h, 089h, 046h, 0f2h, 0ebh, 043h, 0c4h, 05eh, 0f6h, 066h, 026h, 083h, 07fh, 010h ; 0x1730
        DB 000h, 074h, 00dh, 0c4h, 05eh, 0f6h, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00dh ; 0x1740
        DB 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 00eh, 0e8h, 038h, 0f5h, 083h, 0c4h, 004h, 00bh, 0c2h, 075h ; 0x1750; e8 -> 0x0c92 cross-cell
        DB 002h, 0ebh, 031h, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 021h, 066h, 001h, 046h, 0f2h, 0c4h ; 0x1760
        DB 05eh, 0f6h, 066h, 026h, 08bh, 047h, 010h, 066h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h ; 0x1770
        DB 074h, 012h, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 021h, 066h, 003h, 046h, 0f2h, 066h, 03bh ; 0x1780
        DB 046h, 00ah, 07eh, 0a4h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 08bh, 046h, 00ah, 066h, 02bh ; 0x1790
        DB 046h, 0f2h, 066h, 050h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 00eh, 0e8h, 048h, 0feh, 083h, 0c4h ; 0x17a0; e8 -> 0x15f6 intra-cell
        DB 00ch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x17b0
FN17b8:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x17b8
        DB 08eh, 0d8h, 0b8h, 008h, 000h                ; 0x17c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x17c5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h          ; 0x17ca
        DB 00ah, 066h, 026h, 02bh, 047h, 01dh, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h ; 0x17d0
        DB 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0f6h ; 0x17e0
        DB 0ebh, 018h, 0c4h, 05eh, 0f6h, 066h, 08bh, 046h, 0fah, 066h, 026h, 001h, 047h, 01dh, 0c4h, 05eh ; 0x17f0
        DB 0f6h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 075h ; 0x1800
        DB 0e1h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1810
FN1818:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1818
        DB 08eh, 0d8h, 0b8h, 008h, 000h                ; 0x1820
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1825 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h          ; 0x182a
        DB 00ah, 066h, 026h, 02bh, 047h, 021h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h ; 0x1830
        DB 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0f6h ; 0x1840
        DB 0ebh, 018h, 0c4h, 05eh, 0f6h, 066h, 08bh, 046h, 0fah, 066h, 026h, 001h, 047h, 021h, 0c4h, 05eh ; 0x1850
        DB 0f6h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 075h ; 0x1860
        DB 0e1h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1870
FN1878:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1878
        DB 08eh, 0d8h, 0b8h, 008h, 000h                ; 0x1880
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1885 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h          ; 0x188a
        DB 00ah, 066h, 026h, 02bh, 047h, 021h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h ; 0x1890
        DB 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 042h, 001h ; 0x18a0
        DB 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0f6h, 0ebh, 018h, 0c4h, 05eh, 0f6h, 066h, 08bh, 046h ; 0x18b0
        DB 0fah, 066h, 026h, 001h, 047h, 021h, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h ; 0x18c0
        DB 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 075h, 0e1h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x18d0
FN18e0:
@Op14_18e0$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x18e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x18ed 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 02bh, 047h, 025h, 066h, 089h ; 0x18f2
        DB 046h, 0fah, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 025h, 0c4h, 05eh ; 0x1900
        DB 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 003h, 046h, 0fah, 066h, 050h, 0ffh, 076h, 008h, 0ffh ; 0x1910
        DB 076h, 006h, 00eh, 0e8h, 0f2h, 0feh, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1920; e8 -> 0x1818 intra-cell

SEG14C  ENDS
        END
