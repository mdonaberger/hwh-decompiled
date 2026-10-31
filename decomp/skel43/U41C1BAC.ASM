; U41C1BAC.ASM - UNLOCK.EXE ord-26 cell [0x141c,0x1bac) (1936 B of 7084; seg 26 gid 0x10c8, census band).
; NEAR TWIN (measured this session): fixup tables identical (17/17); data differs at TWO per-binary immediate sites ([0x013c,0x013e) H=08 1f U=f4 17; [0x0160,0x0162) same pair) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 10 fns (1E-class) 5,562 B + 2 runs 1,522 B = 7,084 checksum-true (both binaries, identical span tables); 17 fixups by-tgt 1:10 37:2 IMP:5; by-stype st3 12 / st5 5; 12 far-call sites; IMP:5 = st5 DDEML imm-lits (parked RAW/DEBT, drags NO IMPORT.LIB rows).
; zone md5 3df9c13686f2e962f2e4cda4976cf934 fixups 2 span 1936 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold; (37,0x0e33) neighbor provider (already minted); st5 IMPORT#2:113 x5 DDEML imm-lits (target-true, parked per the import-debt convention; re-bind at the EXE import wiring window).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG26C group in both EXE RSPs target-offset order (splits S43PB2H around the band); WORD SEGDEF at the 0x141c start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 004-exe-opens, org run 20261024-0109, lane ExeOpens. PARKED UNWIRED.

        .286

        PUBLIC  @Op26_141c$qnv

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR

SEG26C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG26C

FN141c:
@Op26_141c$qnv:                         ; mint @ 0x141c (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h    ; 0x0000 (XL1628)
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x1420
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1429 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h                                  ; 0x142e
        DB 08bh, 07eh, 006h, 066h, 08bh, 046h, 00ch, 066h, 089h, 046h, 0f8h, 0b9h, 014h, 000h, 0bbh, 034h ; 0x1430
        DB 01bh, 066h, 02eh, 08bh, 007h, 066h, 03bh, 046h, 0f8h, 074h, 008h, 083h, 0c3h, 004h, 0e2h, 0f1h ; 0x1440
        DB 0e9h, 0d6h, 006h, 003h, 0c9h, 003h, 0d9h, 02eh, 0ffh, 067h, 028h, 00bh, 0ffh, 00fh, 084h, 0e0h ; 0x1450
        DB 001h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 066h, 026h, 08bh, 007h, 066h, 025h, 0ffh, 000h, 000h ; 0x1460
        DB 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 066h, 026h, 08bh, 017h, 066h ; 0x1470
        DB 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh ; 0x1480
        DB 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 066h, 026h, 08bh, 017h, 066h, 0c1h, 0fah, 010h, 066h ; 0x1490
        DB 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh, 008h ; 0x14a0
        DB 026h, 0c4h, 01fh, 066h, 026h, 08bh, 017h, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h ; 0x14b0
        DB 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 066h, 026h, 089h, 007h, 0c4h ; 0x14c0
        DB 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 004h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h ; 0x14d0
        DB 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh, 057h, 004h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h ; 0x14e0
        DB 00bh, 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 089h, 047h, 004h, 0c4h, 05eh, 008h, 026h ; 0x14f0
        DB 0c4h, 01fh, 026h, 08bh, 047h, 006h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 008h, 026h ; 0x1500
        DB 0c4h, 01fh, 026h, 08bh, 057h, 006h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h ; 0x1510
        DB 05eh, 008h, 026h, 0c4h, 01fh, 026h, 089h, 047h, 006h, 089h, 046h, 0fch, 033h, 0f6h, 0e9h, 009h ; 0x1520
        DB 001h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 08bh, 0c6h, 0c1h, 0e0h, 003h, 003h, 0d8h, 026h, 08bh ; 0x1530
        DB 047h, 008h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 08bh, 0d6h ; 0x1540
        DB 0c1h, 0e2h, 003h, 003h, 0dah, 026h, 08bh, 057h, 008h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h ; 0x1550
        DB 00bh, 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 08bh, 0d6h, 0c1h, 0e2h, 003h, 003h, 0dah, 026h ; 0x1560
        DB 089h, 047h, 008h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 08bh, 0c6h, 0c1h, 0e0h, 003h, 003h, 0d8h ; 0x1570
        DB 026h, 08bh, 047h, 00ah, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh ; 0x1580
        DB 08bh, 0d6h, 0c1h, 0e2h, 003h, 003h, 0dah, 026h, 08bh, 057h, 00ah, 0c1h, 0eah, 008h, 081h, 0e2h ; 0x1590
        DB 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 08bh, 0d6h, 0c1h, 0e2h, 003h, 003h ; 0x15a0
        DB 0dah, 026h, 089h, 047h, 00ah, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 08bh, 0c6h, 0c1h, 0e0h, 003h ; 0x15b0
        DB 003h, 0d8h, 026h, 08bh, 047h, 00ch, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 008h, 026h ; 0x15c0
        DB 0c4h, 01fh, 08bh, 0d6h, 0c1h, 0e2h, 003h, 003h, 0dah, 026h, 08bh, 057h, 00ch, 0c1h, 0eah, 008h ; 0x15d0
        DB 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 08bh, 0d6h, 0c1h, 0e2h ; 0x15e0
        DB 003h, 003h, 0dah, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 08bh, 0c6h, 0c1h ; 0x15f0
        DB 0e0h, 003h, 003h, 0d8h, 026h, 08bh, 047h, 00eh, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh ; 0x1600
        DB 008h, 026h, 0c4h, 01fh, 08bh, 0d6h, 0c1h, 0e2h, 003h, 003h, 0dah, 026h, 08bh, 057h, 00eh, 0c1h ; 0x1610
        DB 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 08bh, 0d6h ; 0x1620
        DB 0c1h, 0e2h, 003h, 003h, 0dah, 026h, 089h, 047h, 00eh, 046h, 03bh, 076h, 0fch, 00fh, 08eh, 0f0h ; 0x1630
        DB 0feh, 0b0h, 001h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 00bh, 0ffh, 00fh, 084h ; 0x1640
        DB 0b1h, 000h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 002h, 025h, 0ffh, 000h, 0c1h ; 0x1650
        DB 0e0h, 008h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh, 057h, 002h, 0c1h, 0fah, 008h, 081h ; 0x1660
        DB 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 089h, 047h, 002h, 0c4h ; 0x1670
        DB 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh, 007h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh ; 0x1680
        DB 008h, 026h, 0c4h, 01fh, 026h, 08bh, 017h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h ; 0x1690
        DB 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 089h, 007h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h ; 0x16a0
        DB 08bh, 047h, 006h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h ; 0x16b0
        DB 08bh, 057h, 006h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 008h, 026h ; 0x16c0
        DB 0c4h, 01fh, 026h, 089h, 047h, 006h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 004h ; 0x16d0
        DB 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh, 057h, 004h ; 0x16e0
        DB 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h ; 0x16f0
        DB 089h, 047h, 004h, 0b0h, 001h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 00bh, 0ffh ; 0x1700
        DB 00fh, 084h, 0deh, 000h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh, 007h, 025h, 0ffh, 000h ; 0x1710
        DB 0c1h, 0e0h, 008h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh, 017h, 0c1h, 0fah, 008h, 081h ; 0x1720
        DB 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 089h, 007h, 0c4h, 05eh ; 0x1730
        DB 008h, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 002h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh ; 0x1740
        DB 008h, 026h, 0c4h, 01fh, 026h, 08bh, 057h, 002h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh ; 0x1750
        DB 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 089h, 047h, 002h, 0c4h, 05eh, 008h, 026h, 0c4h ; 0x1760
        DB 01fh, 026h, 08bh, 047h, 004h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 008h, 026h, 0c4h ; 0x1770
        DB 01fh, 026h, 08bh, 057h, 004h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh ; 0x1780
        DB 008h, 026h, 0c4h, 01fh, 026h, 089h, 047h, 004h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh ; 0x1790
        DB 047h, 006h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh ; 0x17a0
        DB 057h, 006h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h ; 0x17b0
        DB 01fh, 026h, 089h, 047h, 006h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 00ch, 025h ; 0x17c0
        DB 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh, 057h, 00ch, 0c1h ; 0x17d0
        DB 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 089h ; 0x17e0
        DB 047h, 00ch, 0b0h, 001h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 00bh, 0ffh, 00fh ; 0x17f0
        DB 084h, 0beh, 000h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh, 007h, 025h, 0ffh, 000h, 0c1h ; 0x1800
        DB 0e0h, 008h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh, 017h, 0c1h, 0fah, 008h, 081h, 0e2h ; 0x1810
        DB 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 089h, 007h, 089h, 046h, 0fch ; 0x1820
        DB 033h, 0f6h, 0e9h, 085h, 000h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 08bh, 0c6h, 0c1h, 0e0h, 003h ; 0x1830
        DB 003h, 0d8h, 026h, 08bh, 047h, 004h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 008h, 026h ; 0x1840
        DB 0c4h, 01fh, 08bh, 0d6h, 0c1h, 0e2h, 003h, 003h, 0dah, 026h, 08bh, 057h, 004h, 0c1h, 0fah, 008h ; 0x1850
        DB 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 08bh, 0d6h, 0c1h, 0e2h ; 0x1860
        DB 003h, 003h, 0dah, 026h, 089h, 047h, 004h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 08bh, 0c6h, 0c1h ; 0x1870
        DB 0e0h, 003h, 003h, 0d8h, 026h, 08bh, 047h, 006h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh ; 0x1880
        DB 008h, 026h, 0c4h, 01fh, 08bh, 0d6h, 0c1h, 0e2h, 003h, 003h, 0dah, 026h, 08bh, 057h, 006h, 0c1h ; 0x1890
        DB 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 08bh, 0d6h ; 0x18a0
        DB 0c1h, 0e2h, 003h, 003h, 0dah, 026h, 089h, 047h, 006h, 046h, 03bh, 076h, 0fch, 00fh, 08ch, 074h ; 0x18b0
        DB 0ffh, 0b0h, 001h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 00bh, 0ffh, 074h, 02ah ; 0x18c0
        DB 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh, 007h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h ; 0x18d0
        DB 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh, 017h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh ; 0x18e0
        DB 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 089h, 007h, 0b0h, 001h, 05fh, 05eh, 08dh, 066h ; 0x18f0
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 00bh, 0ffh, 074h, 00dh, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 00eh ; 0x1900
        DB 0e8h, 079h, 0e7h, 083h, 0c4h, 004h, 0b0h, 001h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1910; e8 -> 0x008c cross-cell
        DB 0cbh, 00bh, 0ffh, 074h, 029h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08ah, 007h, 098h, 089h ; 0x1920
        DB 046h, 0fch, 066h, 00fh, 0bfh, 046h, 0fch, 066h, 050h, 0c4h, 05eh, 008h, 026h, 08bh, 007h, 005h ; 0x1930
        DB 002h, 000h, 026h, 0ffh, 077h, 002h, 050h, 00eh, 0e8h, 0b5h, 0e6h, 083h, 0c4h, 008h, 0b0h, 001h ; 0x1940; e8 -> 0x0000 cross-cell
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 00bh, 0ffh, 00fh, 084h, 051h, 001h, 0c4h ; 0x1950
        DB 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 002h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h ; 0x1960
        DB 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh, 057h, 002h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h ; 0x1970
        DB 00bh, 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 089h, 047h, 002h, 0c4h, 05eh, 008h, 026h ; 0x1980
        DB 0c4h, 01fh, 026h, 08bh, 047h, 006h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 008h, 026h ; 0x1990
        DB 0c4h, 01fh, 026h, 08bh, 057h, 006h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h ; 0x19a0
        DB 05eh, 008h, 026h, 0c4h, 01fh, 026h, 089h, 047h, 006h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h ; 0x19b0
        DB 08bh, 007h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh ; 0x19c0
        DB 017h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh ; 0x19d0
        DB 026h, 089h, 007h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 004h, 025h, 0ffh, 000h ; 0x19e0
        DB 0c1h, 0e0h, 008h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh, 057h, 004h, 0c1h, 0fah, 008h ; 0x19f0
        DB 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 089h, 047h, 004h ; 0x1a00
        DB 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 008h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h ; 0x1a10
        DB 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh, 057h, 008h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh ; 0x1a20
        DB 000h, 00bh, 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 089h, 047h, 008h, 0c4h, 05eh, 008h ; 0x1a30
        DB 026h, 0c4h, 01fh, 066h, 026h, 08bh, 047h, 00eh, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h ; 0x1a40
        DB 0e0h, 018h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 066h, 026h, 08bh, 057h, 00eh, 066h, 0c1h, 0fah ; 0x1a50
        DB 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h ; 0x1a60
        DB 05eh, 008h, 026h, 0c4h, 01fh, 066h, 026h, 08bh, 057h, 00eh, 066h, 0c1h, 0fah, 010h, 066h, 081h ; 0x1a70
        DB 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh, 008h, 026h ; 0x1a80
        DB 0c4h, 01fh, 066h, 026h, 08bh, 057h, 00eh, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h ; 0x1a90
        DB 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 066h, 026h, 089h, 047h, 00eh ; 0x1aa0
        DB 0b0h, 001h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 083h, 0ffh, 001h, 075h, 020h ; 0x1ab0
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h          ; 0x1ac0
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x1ac6 9a +st3 -> (37,0x0e33) EMITTED
        DB 083h, 0c4h, 004h, 050h, 0c4h                ; 0x1acb
        DB 05eh, 008h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 00eh, 0e8h, 002h, 0e7h, 083h, 0c4h, 006h ; 0x1ad0; e8 -> 0x01df cross-cell
        DB 0b0h, 001h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 00bh, 0ffh, 074h, 010h, 06ah ; 0x1ae0
        DB 001h, 057h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 00eh, 0e8h, 031h, 0e7h, 083h, 0c4h, 008h, 0b0h ; 0x1af0; e8 -> 0x022d cross-cell
        DB 001h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 00bh, 0ffh, 074h, 010h, 06ah, 001h ; 0x1b00
        DB 057h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 00eh, 0e8h, 0ffh, 0f4h, 083h, 0c4h, 008h, 0b0h, 001h ; 0x1b10; e8 -> 0x101a cross-cell
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 05fh, 05eh, 08dh, 066h, 0feh ; 0x1b20
        DB 01fh, 05dh, 04dh, 0cbh, 073h, 06eh, 064h, 020h, 053h, 054h, 052h, 023h, 048h, 06fh, 074h, 023h ; 0x1b30
        DB 073h, 070h, 074h, 023h, 049h, 06dh, 030h, 038h, 042h, 04dh, 041h, 041h, 042h, 04dh, 041h, 042h ; 0x1b40
        DB 042h, 04dh, 041h, 043h, 042h, 04dh, 041h, 044h, 057h, 049h, 04eh, 044h, 042h, 04dh, 041h, 045h ; 0x1b50
        DB 046h, 054h, 041h, 047h, 04dh, 043h, 04fh, 04eh, 054h, 045h, 058h, 054h, 042h, 04dh, 04fh, 056h ; 0x1b60
        DB 042h, 04ch, 054h, 064h, 06dh, 061h, 073h, 06bh, 073h, 06ch, 074h, 06eh, 073h, 070h, 06fh, 074h ; 0x1b70
        DB 063h, 06ch, 075h, 074h, 0ebh, 01ah, 0cch, 018h, 005h, 019h, 021h, 019h, 04ch, 016h, 04ch, 016h ; 0x1b80
        DB 04ch, 016h, 04ch, 016h, 04ch, 016h, 059h, 019h, 04ch, 016h, 0fdh, 017h, 00eh, 017h, 0bbh, 01ah ; 0x1b90
        DB 04ch, 016h, 00ah, 01bh, 04ch, 016h, 005h, 019h, 005h, 019h, 05bh, 014h ; 0x1ba0

SEG26C  ENDS
        END
