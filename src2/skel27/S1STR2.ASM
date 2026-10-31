; S1STR2.ASM - MAIN16.DLL ord-1 (CRT spine _TEXT) spine-lane cell [0x14b6,0x17a0) (746 B of 24,581).
; Manifest: src2/target/seg1-spine-manifest.json lane s1-string2 (session 24, accepted); target pinned
; iso_extract/MAIN16.DLL md5 e37efffc89caeb8ea4f185b397b7acb7. House pattern: src2/skel27/T7BAB9B.ASM.
; SINGLE-BINARY (MAIN16.DLL only). WORD SEGDEF (0x14b6 even; the TLINK pad law - chain arrives even, no pad).
; TILE: DB-verbatim, ZERO fixup sites, ZERO EXTRN, ZERO PUBLIC (manifest lane fixups 0). Pure bytes.
; FN SEAMS (offsets only, no labels - CEO adds @Op1_%04x$qnv PUBLICs at wiring if callers need them):
;   lane 6: head [0x14b6,0x14db) = 37 B tail of the lane-5 fn (pure bytes, the lane
;   cut); strcat..strstr cluster FUN_1000_14db at 0x14db; lane ends 0x17a0 (746 B).
; GATE: obj_gate.py --target iso_extract/MAIN16.DLL --ordinal 1 --asm src2/skel27/S1STR2.ASM=0x14b6-0x17a0
; MINTS 092-mintall16 (fn=2, data=0; the 114-name carrier-vacate mint, iso-true):
;   @Op1_14db$qnv@0x25 (iso-true 0001:14db)
;   @Op1_15d2$qnv@0x11c (iso-true 0001:15d2)

        .286

_TEXT   SEGMENT WORD PUBLIC 'CODE'
; MINTS T9 (boot-33 tranche, lane Tq9): @Op1_1786$qnv
; (zero image bytes; header-list PUBLIC - the 028 sec-1 law).
        PUBLIC  @Op1_1786$qnv
        ASSUME  cs:_TEXT
        PUBLIC  @Op1_14db$qnv
        PUBLIC  @Op1_15d2$qnv

        DB 05eh,0fch,08bh,046h,006h,026h,089h,007h,0c4h,05eh,0fch,08bh,056h,00ah,08bh,046h          ; 0x14b6
        DB 008h,026h,089h,057h,004h,026h,089h,047h,002h,0b8h,001h,000h,0ebh,002h,033h,0c0h          ; 0x14c6
        DB 05fh,05eh,0c9h,04dh,0cbh
@Op1_14db$qnv:
        DB 045h,055h,08bh,0ech,083h,0ech,00ch,056h,057h,08ch,05eh
        DB 0f8h,090h,00eh,0e8h,027h,0ech,08eh,0d8h,08ch,016h,078h,03fh,0a1h,05ah,03fh,00bh          ; 0x14e6
        DB 006h,05ch,03fh,075h,00bh,00eh,0e8h,0d8h,0fch,089h,016h,05ch,03fh,0a3h,05ah,03fh          ; 0x14f6
        DB 08bh,016h,05ch,03fh,0a1h,05ah,03fh,089h,056h,0f6h,089h,046h,0f4h,0ebh,074h,0c4h          ; 0x1506
        DB 05eh,0f4h,026h,08bh,007h,03bh,046h,006h,075h,065h,0c4h,05eh,0f4h,026h,08bh,057h          ; 0x1516
        DB 004h,026h,08bh,047h,002h,089h,056h,0feh,089h,046h,0fch,08bh,046h,0feh,089h,046h          ; 0x1526
        DB 0fah,075h,01fh,025h,000h,008h,075h,01ah,0c4h,05eh,0fch,026h,081h,07fh,016h,0edh          ; 0x1536
        DB 0feh,075h,00fh,08bh,056h,0feh,08bh,046h,0fch,089h,016h,07ch,03fh,0a3h,07ah,03fh          ; 0x1546
        DB 0ebh,06ch,00eh,0e8h,021h,0fdh,089h,056h,0feh,089h,046h,0fch,08bh,056h,0feh,08bh          ; 0x1556
        DB 046h,0fch,089h,016h,07ch,03fh,0a3h,07ah,03fh,0c4h,05eh,0f4h,08bh,056h,0feh,08bh          ; 0x1566
        DB 046h,0fch,026h,089h,057h,004h,026h,089h,047h,002h,08eh,05eh,0f8h,0ebh,042h,083h          ; 0x1576
        DB 046h,0f4h,006h,0a1h,076h,03fh,06bh,0c0h,006h,08bh,016h,05ah,03fh,003h,0d0h,03bh          ; 0x1586
        DB 056h,0f4h,076h,003h,0e9h,078h,0ffh,00eh,0e8h,0dch,0fch,089h,056h,0feh,089h,046h          ; 0x1596
        DB 0fch,08bh,056h,0feh,08bh,046h,0fch,089h,016h,07ch,03fh,0a3h,07ah,03fh,0ffh,076h          ; 0x15a6
        DB 0feh,0ffh,076h,0fch,0ffh,076h,006h,00eh,0e8h,000h,0feh,083h,0c4h,006h,08eh,05eh          ; 0x15b6
        DB 0f8h,08bh,056h,0feh,08bh,046h,0fch,05fh,05eh,0c9h,04dh,0cbh
@Op1_15d2$qnv:
        DB 056h,057h,08ch,016h
        DB 060h,03fh,0c7h,006h,05eh,03fh,010h,000h,08ch,016h,068h,03fh,0c7h,006h,066h,03fh          ; 0x15d6
        DB 016h,000h,08ch,016h,064h,03fh,0c7h,006h,062h,03fh,014h,000h,0c4h,01eh,05eh,03fh          ; 0x15e6
        DB 026h,0c7h,047h,002h,000h,000h,026h,0c7h,007h,000h,000h,0c4h,01eh,066h,03fh,026h          ; 0x15f6
        DB 08ch,05fh,002h,026h,0c7h,007h,020h,03eh,0c4h,01eh,062h,03fh,026h,0c7h,007h,0ffh          ; 0x1606
        DB 0ffh,036h,0c7h,006h,01ah,000h,0edh,0feh,08ch,0dah,0b8h,05eh,03fh,05fh,05eh,0cbh          ; 0x1616
        DB 056h,057h,0bah,005h,000h,0ebh,020h,08bh,0dah,003h,0dbh,0c7h,087h,0feh,043h,000h          ; 0x1626
        DB 000h,08bh,0dah,06bh,0dbh,014h,08bh,0cbh,0c6h,087h,018h,040h,0ffh,08bh,0c1h,005h          ; 0x1636
        DB 014h,040h,089h,087h,026h,040h,042h,03bh,016h,0fch,043h,072h,0dah,0a0h,018h,040h          ; 0x1646
        DB 098h,050h,090h,00eh,0e8h,095h,001h,059h,00bh,0c0h,075h,006h,081h,026h,016h,040h          ; 0x1656
        DB 0ffh,0fdh,068h,000h,002h,0f6h,006h,017h,040h,002h,074h,005h,0b8h,001h,000h,0ebh          ; 0x1666
        DB 002h,033h,0c0h,050h,06ah,000h,06ah,000h,01eh,068h,014h,040h,090h,00eh,0e8h,0edh          ; 0x1676
        DB 013h,083h,0c4h,00ch,0a0h,02ch,040h,098h,050h,090h,00eh,0e8h,05eh,001h,059h,00bh          ; 0x1686
        DB 0c0h,075h,006h,081h,026h,02ah,040h,0ffh,0fdh,068h,000h,002h,0f6h,006h,02bh,040h          ; 0x1696
        DB 002h,074h,005h,0b8h,002h,000h,0ebh,002h,033h,0c0h,050h,06ah,000h,06ah,000h,01eh          ; 0x16a6
        DB 068h,028h,040h,090h,00eh,0e8h,0b6h,013h,083h,0c4h,00ch,05fh,05eh,0c3h,056h,057h          ; 0x16b6
        DB 0f6h,006h,016h,040h,004h,074h,028h,01eh,068h,014h,040h,090h,00eh,0e8h,03eh,00bh          ; 0x16c6
        DB 083h,0c4h,004h,0ffh,036h,01eh,040h,0ffh,036h,01ch,040h,090h,00eh,0e8h,0cbh,02eh          ; 0x16d6
        DB 083h,0c4h,004h,0c7h,006h,014h,040h,000h,000h,0c7h,006h,01ah,040h,000h,000h,0f6h          ; 0x16e6
        DB 006h,02ah,040h,004h,074h,028h,01eh,068h,028h,040h,090h,00eh,0e8h,00fh,00bh,083h          ; 0x16f6
        DB 0c4h,004h,0ffh,036h,032h,040h,0ffh,036h,030h,040h,090h,00eh,0e8h,09ch,02eh,083h          ; 0x1706
        DB 0c4h,004h,0c7h,006h,028h,040h,000h,000h,0c7h,006h,02eh,040h,000h,000h,0f6h,006h          ; 0x1716
        DB 066h,040h,004h,074h,028h,01eh,068h,064h,040h,090h,00eh,0e8h,0e0h,00ah,083h,0c4h          ; 0x1726
        DB 004h,0ffh,036h,06eh,040h,0ffh,036h,06ch,040h,090h,00eh,0e8h,06dh,02eh,083h,0c4h          ; 0x1736
        DB 004h,0c7h,006h,064h,040h,000h,000h,0c7h,006h,06ah,040h,000h,000h,0f6h,006h,03eh          ; 0x1746
        DB 040h,004h,074h,028h,01eh,068h,03ch,040h,090h,00eh,0e8h,0b1h,00ah,083h,0c4h,004h          ; 0x1756
        DB 0ffh,036h,046h,040h,0ffh,036h,044h,040h,090h,00eh,0e8h,03eh,02eh,083h,0c4h,004h          ; 0x1766
        DB 0c7h,006h,03ch,040h,000h,000h,0c7h,006h,042h,040h,000h,000h,05fh,05eh,0c3h,000h          ; 0x1776
@Op1_1786$qnv  LABEL   BYTE
        DB 056h,057h,0bah,002h,000h,0ebh,00ah,08bh,0dah,003h,0dbh,083h,0bfh,0feh,043h,000h          ; 0x1786
        DB 042h,03bh,016h,0fch,043h,072h,0f0h,05fh,05eh,0cbh                                        ; 0x1796

_TEXT   ENDS
        END
