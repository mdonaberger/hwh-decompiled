; S1TIMEB.ASM - MAIN16.DLL ord-1 (CRT spine _TEXT) seg1-spine cell [0x54f0,0x6005) (2837 B of 24,581).
; Manifest: src2/target/seg1-spine-manifest.json lane s1-exit-signal/s1-time (lane 13), ticket 003-s1-exit-time, org run 20261023-1902.
; Target pinned iso_extract/MAIN16.DLL md5 e37efffc89caeb8ea4f185b397b7acb7.
; DB-verbatim from the target image (house pattern: S1CTYPE.ASM rows,
; T00E8A2D 0FFh literal form). ASCII-only. SINGLE-BINARY (MAIN16.DLL only).
; WORD SEGDEF (0x54f0 even; the TLINK pad law - chain arrives even, no pad).
;
; FN SEAMS:
;   lane 13 FUN_1000_54f0 localtime core [0x54f0,0x573f)
;   lane 13 FUN_1000_573f gmtime (tz offset apply) [0x573f,0x57ca)
;   lane 13 FUN_1000_57ca mktime [0x57ca,0x59ca)
;   lane 13 FUN_1000_59ca day-conversion wrapper [0x59ca,0x5a0e)
;   lane 13 FUN_1000_5a0e days-since-epoch conversion (leap) [0x5a0e,0x5d1c)
;   lane 13 FUN_1000_5d1c tzset (TZ parse) [0x5d1c,0x5f1b)
;   lane 13 FUN_1000_5f1b DST rule check [0x5f1b,0x6005) = segment end 0x6005
;
; FIXUPS (in-band target records):
;   none (pure tile).
; LAWS: L8 (0e e8 near-call rows are the SHIPPED image's own resolved
;   rewrites; verbatim, rel16 self-resolves at the final layout); L9 (only
;   st3 POINTER conversions image-safe; non-st3 sites image-verbatim);
;   R5 n/a. DGROUP displacement literals are link-resolved bytes of the
;   CLOSED ord-57 corridor - verbatim, no records.
;
; Gate: obj_gate ASM-mode GATED 0 vs iso_extract/MAIN16.DLL ord-1
;   [0x54f0,0x6005).  Compile: TASM /ml /t (S27CUT.BAT lane line).
; WIRING (CEO applies): lane-13 chain position per readout
;   003-s1-exit-time.md; members butt unpadded (h_ldiv 0x3283-odd law).

        .286

        PUBLIC  @Op1_5d1c$qnv
_TEXT   SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

F54F0_LOCALTIME:
        DB 045h,055h,08bh,0ech,083h,0ech,002h,056h,057h,083h,07eh,008h,000h,07fh,012h,07ch ; 0x54f0
        DB 006h,083h,07eh,006h,000h,073h,00ah,0c7h,046h,008h,000h,000h,0c7h,046h,006h,000h ; 0x5500
        DB 000h,06ah,000h,06ah,03ch,0ffh,076h,008h,0ffh,076h,006h,0e8h,074h,0ddh,0a3h,07ch ; 0x5510
        DB 051h,06ah,000h,06ah,03ch,0ffh,076h,008h,0ffh,076h,006h,0e8h,055h,0ddh,089h,056h ; 0x5520
        DB 008h,089h,046h,006h,06ah,000h,06ah,03ch,052h,050h,0e8h,055h,0ddh,0a3h,07eh,051h ; 0x5530
        DB 06ah,000h,06ah,03ch,0ffh,076h,008h,0ffh,076h,006h,0e8h,036h,0ddh,089h,056h,008h ; 0x5540
        DB 089h,046h,006h,06ah,000h,068h,0f8h,088h,052h,050h,0e8h,026h,0ddh,08bh,0d0h,0c1h ; 0x5550
        DB 0e0h,002h,0a3h,086h,051h,083h,006h,086h,051h,046h,08bh,0c2h,069h,0c0h,0b5h,005h ; 0x5560
        DB 089h,046h,0feh,06ah,000h,068h,0f8h,088h,0ffh,076h,008h,0ffh,076h,006h,0e8h,011h ; 0x5570
        DB 0ddh,089h,056h,008h,089h,046h,006h,0b9h,038h,022h,0f6h,006h,086h,051h,003h,075h ; 0x5580
        DB 003h,083h,0c1h,018h,08bh,0c1h,099h,03bh,056h,008h,07ch,007h,07fh,01fh,03bh,046h ; 0x5590
        DB 006h,077h,01ah,08bh,0c1h,0bbh,018h,000h,099h,0f7h,0fbh,001h,046h,0feh,0ffh,006h ; 0x55a0
        DB 086h,051h,08bh,0c1h,099h,029h,046h,006h,019h,056h,008h,0ebh,0cah,083h,07eh,00ah ; 0x55b0
        DB 000h,074h,043h,083h,03eh,090h,04eh,000h,074h,03ch,06ah,000h,06ah,018h,0ffh,076h ; 0x55c0
        DB 008h,0ffh,076h,006h,0e8h,0bbh,0dch,050h,06ah,000h,06ah,018h,0ffh,076h,008h,0ffh ; 0x55d0
        DB 076h,006h,0e8h,09eh,0dch,050h,06ah,000h,0a1h,086h,051h,005h,0bah,0ffh,050h,0e8h ; 0x55e0
        DB 029h,009h,00bh,0c0h,074h,010h,083h,046h,006h,001h,083h,056h,008h,000h,0c7h,006h ; 0x55f0
        DB 08ch,051h,001h,000h,0ebh,006h,0c7h,006h,08ch,051h,000h,000h,06ah,000h,06ah,018h ; 0x5600
        DB 0ffh,076h,008h,0ffh,076h,006h,0e8h,079h,0dch,0a3h,080h,051h,06ah,000h,06ah,018h ; 0x5610
        DB 0ffh,076h,008h,0ffh,076h,006h,0e8h,05ah,0dch,089h,056h,008h,089h,046h,006h,0a3h ; 0x5620
        DB 08ah,051h,005h,004h,000h,001h,046h,0feh,08bh,046h,0feh,0bbh,007h,000h,033h,0d2h ; 0x5630
        DB 0f7h,0f3h,089h,016h,088h,051h,083h,046h,006h,001h,083h,056h,008h,000h,0f6h,006h ; 0x5640
        DB 086h,051h,003h,075h,032h,083h,07eh,008h,000h,07ch,012h,07fh,006h,083h,07eh,006h ; 0x5650
        DB 03ch,076h,00ah,083h,06eh,006h,001h,083h,05eh,008h,000h,0ebh,01ah,083h,07eh,008h ; 0x5660
        DB 000h,075h,014h,083h,07eh,006h,03ch,075h,00eh,0c7h,006h,084h,051h,001h,000h,0c7h ; 0x5670
        DB 006h,082h,051h,01dh,000h,0ebh,038h,0c7h,006h,084h,051h,000h,000h,0ebh,014h,08bh ; 0x5680
        DB 01eh,084h,051h,08ah,087h,03ah,04dh,098h,099h,029h,046h,006h,019h,056h,008h,0ffh ; 0x5690
        DB 006h,084h,051h,08bh,01eh,084h,051h,08ah,087h,03ah,04dh,098h,099h,03bh,056h,008h ; 0x56a0
        DB 07ch,0ddh,075h,005h,03bh,046h,006h,072h,0d6h,08bh,046h,006h,0a3h,082h,051h,08ch ; 0x56b0
        DB 0dah,0b8h,07ch,051h,05fh,05eh,0c9h,04dh,0cbh,045h,055h,08bh,0ech,056h,057h,0c4h ; 0x56c0
        DB 05eh,00ah,026h,08bh,047h,00ah,005h,06ch,007h,050h,026h,0ffh,037h,026h,0ffh,077h ; 0x56d0
        DB 002h,026h,0ffh,077h,004h,026h,0ffh,077h,006h,026h,08bh,05fh,008h,0c1h,0e3h,002h ; 0x56e0
        DB 0ffh,0b7h,0d4h,04ch,0ffh,0b7h,0d2h,04ch,08bh,05eh,00ah,026h,08bh,05fh,00ch,0c1h ; 0x56f0
        DB 0e3h,002h,0ffh,0b7h,09ch,04ch,0ffh,0b7h,09ah,04ch,01eh,068h,03fh,04eh,0ffh,076h ; 0x5700
        DB 008h,0ffh,076h,006h,090h,00eh,0e8h,0c6h,0d4h,083h,0c4h,01ah,05fh,05eh,05dh,04dh ; 0x5710
        DB 0cbh,045h,055h,08bh,0ech,056h,057h,06ah,000h,0c4h,05eh,006h,026h,0ffh,077h,002h ; 0x5720
        DB 026h,0ffh,037h,00eh,0e8h,0b9h,0fdh,083h,0c4h,006h,05fh,05eh,05dh,04dh,0cbh ; 0x5730
F573F_GMTIME:
        DB 045h,055h,08bh,0ech,083h,0ech,004h,056h,057h,090h,00eh,0e8h,0cfh,005h,0c4h,05eh ; 0x573f
        DB 006h,026h,08bh,057h,002h,026h,08bh,007h,02bh,006h,08ch,04eh,01bh,016h,08eh,04eh ; 0x574f
        DB 089h,056h,0feh,089h,046h,0fch,06ah,001h,0ffh,076h,0feh,050h,00eh,0e8h,081h,0fdh ; 0x575f
        DB 083h,0c4h,006h,05fh,05eh,0c9h,04dh,0cbh,045h,055h,08bh,0ech,056h,057h,0ffh,076h ; 0x576f
        DB 008h,0ffh,076h,006h,01eh,068h,062h,051h,00eh,0e8h,03eh,0ffh,083h,0c4h,008h,08bh ; 0x577f
        DB 0d0h,08bh,0dah,0c6h,087h,062h,051h,00ah,042h,08bh,0dah,0c6h,087h,062h,051h,000h ; 0x578f
        DB 08ch,0dah,0b8h,062h,051h,05fh,05eh,05dh,04dh,0cbh,045h,055h,08bh,0ech,056h,057h ; 0x579f
        DB 0ffh,076h,008h,0ffh,076h,006h,00eh,0e8h,086h,0ffh,083h,0c4h,004h,052h,050h,00eh ; 0x57af
        DB 0e8h,0b5h,0ffh,083h,0c4h,004h,05fh,05eh,05dh,04dh,0cbh ; 0x57bf
F57CA_MKTIME:
        DB 055h,08bh,0ech,083h,0ech,00ah,056h,057h,083h,07eh,004h,046h,07ch,007h,081h,07eh ; 0x57ca
        DB 004h,08ah,000h,07eh,009h,0bah,0ffh,0ffh,0b8h,0ffh,0ffh,0e9h,07ah,001h,08bh,046h ; 0x57da
        DB 00eh,0bbh,03ch,000h,099h,0f7h,0fbh,001h,046h,00ch,08bh,046h,00eh,099h,0f7h,0fbh ; 0x57ea
        DB 089h,056h,00eh,08bh,046h,00ch,099h,0f7h,0fbh,001h,046h,00ah,08bh,046h,00ch,099h ; 0x57fa
        DB 0f7h,0fbh,089h,056h,00ch,08bh,046h,00ah,0bbh,018h,000h,099h,0f7h,0fbh,001h,046h ; 0x580a
        DB 008h,08bh,046h,00ah,099h,0f7h,0fbh,089h,056h,00ah,0ebh,026h,0f6h,046h,004h,003h ; 0x581a
        DB 075h,012h,083h,07eh,006h,001h,075h,00ch,083h,07eh,008h,01ch,07eh,036h,083h,06eh ; 0x582a
        DB 008h,01dh,0ebh,00bh,08bh,05eh,006h,08ah,087h,03ah,04dh,098h,029h,046h,008h,0ffh ; 0x583a
        DB 046h,006h,08bh,046h,006h,0bbh,00ch,000h,099h,0f7h,0fbh,001h,046h,004h,08bh,046h ; 0x584a
        DB 006h,099h,0f7h,0fbh,089h,056h,006h,08bh,05eh,006h,08ah,087h,03ah,04dh,098h,03bh ; 0x585a
        DB 046h,008h,07eh,0b8h,083h,06eh,004h,046h,08bh,046h,004h,005h,002h,000h,0bbh,004h ; 0x586a
        DB 000h,099h,0f7h,0fbh,089h,046h,0feh,08bh,046h,004h,005h,046h,000h,0a8h,003h,075h ; 0x587a
        DB 009h,083h,07eh,006h,002h,07dh,003h,0ffh,04eh,0feh,08bh,046h,004h,099h,050h,052h ; 0x588a
        DB 033h,0d2h,0b8h,06dh,001h,059h,05bh,0e8h,08dh,0dah,050h,08bh,046h,0feh,052h,099h ; 0x589a
        DB 05bh,059h,003h,0c8h,013h,0dah,08bh,076h,006h,003h,0f6h,08bh,084h,046h,04dh,099h ; 0x58aa
        DB 003h,0c8h,013h,0dah,08bh,046h,008h,099h,003h,0c8h,013h,0dah,089h,05eh,0fch,089h ; 0x58ba
        DB 04eh,0fah,08bh,04eh,0fch,08bh,05eh,0fah,0bah,001h,000h,0b8h,080h,051h,0e8h,056h ; 0x58ca
        DB 0dah,050h,08bh,046h,00ah,052h,099h,050h,052h,033h,0d2h,0b8h,010h,00eh,059h,05bh ; 0x58da
        DB 0e8h,044h,0dah,05bh,059h,003h,0c8h,013h,0dah,08bh,046h,00ch,099h,051h,053h,050h ; 0x58ea
        DB 052h,033h,0d2h,0b8h,03ch,000h,059h,05bh,0e8h,02ch,0dah,05bh,059h,003h,0c8h,013h ; 0x58fa
        DB 0dah,08bh,046h,00eh,099h,003h,0c8h,013h,0dah,003h,00eh,08ch,04eh,013h,01eh,08eh ; 0x590a
        DB 04eh,089h,05eh,0f8h,089h,04eh,0f6h,083h,03eh,090h,04eh,000h,074h,01eh,0ffh,076h ; 0x591a
        DB 00ah,0ffh,076h,008h,08bh,046h,006h,040h,050h,0ffh,076h,004h,0e8h,0e2h,005h,00bh ; 0x592a
        DB 0c0h,074h,009h,081h,06eh,0f6h,010h,00eh,083h,05eh,0f8h,000h,083h,07eh,0f8h,000h ; 0x593a
        DB 07ch,010h,07fh,006h,083h,07eh,0f6h,000h,076h,008h,08bh,056h,0f8h,08bh,046h,0f6h ; 0x594a
        DB 0ebh,006h,0bah,0ffh,0ffh,0b8h,0ffh,0ffh,05fh,05eh,0c9h,0c3h,045h,055h,08bh,0ech ; 0x595a
        DB 083h,0ech,004h,056h,057h,0c4h,05eh,006h,026h,0ffh,037h,026h,0ffh,077h,002h,026h ; 0x596a
        DB 0ffh,077h,004h,026h,08bh,047h,006h,048h,050h,026h,0ffh,077h,008h,026h,0ffh,077h ; 0x597a
        DB 00ah,0e8h,03ch,0feh,083h,0c4h,00ch,089h,056h,0feh,089h,046h,0fch,083h,07eh,0feh ; 0x598a
        DB 0ffh,075h,006h,083h,07eh,0fch,0ffh,074h,01ch,016h,08dh,046h,0fch,050h,00eh,0e8h ; 0x599a
        DB 093h,0fdh,083h,0c4h,004h,0ffh,076h,008h,0ffh,076h,006h,01eh,068h,07ch,051h,0b9h ; 0x59aa
        DB 012h,000h,0e8h,04dh,0eeh,08bh,056h,0feh,08bh,046h,0fch,05fh,05eh,0c9h,04dh,0cbh ; 0x59ba
F59CA_DAYCONV:
        DB 045h,055h,08bh,0ech,056h,057h,0ffh,076h,00ch,0ffh,076h,00ah,0ffh,076h,008h,0ffh ; 0x59ca
        DB 076h,006h,090h,00eh,0e8h,02dh,000h,083h,0c4h,008h,05fh,05eh,05dh,04dh,0cbh,045h ; 0x59da
        DB 055h,08bh,0ech,056h,057h,0ffh,076h,010h,0ffh,076h,00eh,0ffh,076h,00ch,0ffh,076h ; 0x59ea
        DB 00ah,0ffh,076h,008h,0ffh,076h,006h,090h,00eh,0e8h,033h,001h,083h,0c4h,00ch,05fh ; 0x59fa
        DB 05eh,05dh,04dh,0cbh ; 0x5a0a
F5A0E_DAYSEPOCH:
        DB 045h,055h,08bh,0ech,083h,0ech,008h,056h,057h,090h,00eh,0e8h,000h,003h,08bh,016h ; 0x5a0e
        DB 08eh,04eh,0a1h,08ch,04eh,005h,000h,0a6h,081h,0d2h,0ceh,012h,089h,056h,0feh,089h ; 0x5a1e
        DB 046h,0fch,0c4h,05eh,006h,026h,08bh,007h,005h,044h,0f8h,089h,046h,0fah,0c1h,0f8h ; 0x5a2e
        DB 002h,099h,050h,052h,0bah,086h,007h,0b8h,080h,01fh,059h,05bh,0e8h,0e4h,0d8h,001h ; 0x5a3e
        DB 046h,0fch,011h,056h,0feh,08bh,046h,0fah,025h,003h,000h,099h,050h,052h,0bah,0e1h ; 0x5a4e
        DB 001h,0b8h,080h,033h,059h,05bh,0e8h,0cah,0d8h,001h,046h,0fch,011h,056h,0feh,0f6h ; 0x5a5e
        DB 046h,0fah,003h,074h,009h,081h,046h,0fch,080h,051h,083h,056h,0feh,001h,033h,0c9h ; 0x5a6e
        DB 0c4h,05eh,006h,026h,08ah,047h,003h,098h,048h,089h,046h,0fah,0ebh,00dh,0ffh,04eh ; 0x5a7e
        DB 0fah,08bh,05eh,0fah,08ah,087h,05eh,04eh,098h,003h,0c8h,083h,07eh,0fah,000h,07fh ; 0x5a8e
        DB 0edh,0c4h,05eh,006h,026h,08ah,047h,002h,098h,048h,003h,0c8h,026h,080h,07fh,003h ; 0x5a9e
        DB 002h,07eh,007h,026h,0f6h,007h,003h,075h,001h,041h,08bh,0c1h,06bh,0c0h,018h,0c4h ; 0x5aae
        DB 05eh,00ah,026h,08ah,057h,001h,0b6h,000h,003h,0c2h,089h,046h,0f8h,083h,03eh,090h ; 0x5abe
        DB 04eh,000h,074h,01eh,026h,08ah,047h,001h,0b4h,000h,050h,051h,06ah,000h,0c4h,05eh ; 0x5ace
        DB 006h,026h,08bh,007h,005h,04eh,0f8h,050h,0e8h,032h,004h,00bh,0c0h,074h,003h,0ffh ; 0x5ade
        DB 04eh,0f8h,08bh,046h,0f8h,099h,050h,052h,033h,0d2h,0b8h,010h,00eh,059h,05bh,0e8h ; 0x5aee
        DB 031h,0d8h,001h,046h,0fch,011h,056h,0feh,0c4h,05eh,00ah,026h,08ah,007h,0b4h,000h ; 0x5afe
        DB 033h,0c9h,033h,0d2h,050h,0b8h,03ch,000h,05bh,0e8h,017h,0d8h,0c4h,05eh,00ah,026h ; 0x5b0e
        DB 08ah,05fh,003h,0b7h,000h,003h,0c3h,083h,0d2h,000h,001h,046h,0fch,011h,056h,0feh ; 0x5b1e
        DB 08bh,056h,0feh,08bh,046h,0fch,05fh,05eh,0c9h,04dh,0cbh,045h,055h,08bh,0ech,056h ; 0x5b2e
        DB 057h,090h,00eh,0e8h,0d8h,001h,08bh,016h,08eh,04eh,0a1h,08ch,04eh,005h,000h,0a6h ; 0x5b3e
        DB 081h,0d2h,0ceh,012h,029h,046h,006h,019h,056h,008h,0c4h,05eh,00eh,026h,0c6h,047h ; 0x5b4e
        DB 002h,000h,06ah,000h,06ah,03ch,0ffh,076h,008h,0ffh,076h,006h,0e8h,025h,0d7h,0c4h ; 0x5b5e
        DB 05eh,00eh,026h,088h,047h,003h,06ah,000h,06ah,03ch,0ffh,076h,008h,0ffh,076h,006h ; 0x5b6e
        DB 0e8h,002h,0d7h,089h,056h,008h,089h,046h,006h,06ah,000h,06ah,03ch,052h,050h,0e8h ; 0x5b7e
        DB 002h,0d7h,0c4h,05eh,00eh,026h,088h,007h,06ah,000h,06ah,03ch,0ffh,076h,008h,0ffh ; 0x5b8e
        DB 076h,006h,0e8h,0e0h,0d6h,089h,056h,008h,089h,046h,006h,06ah,000h,068h,0f8h,088h ; 0x5b9e
        DB 052h,050h,0e8h,0d0h,0d6h,0c1h,0e0h,002h,005h,0bch,007h,0c4h,05eh,00ah,026h,089h ; 0x5bae
        DB 007h,06ah,000h,068h,0f8h,088h,0ffh,076h,008h,0ffh,076h,006h,0e8h,0c5h,0d6h,089h ; 0x5bbe
        DB 056h,008h,089h,046h,006h,083h,07eh,008h,000h,07ch,040h,075h,007h,081h,07eh,006h ; 0x5bce
        DB 050h,022h,072h,037h,081h,06eh,006h,050h,022h,083h,05eh,008h,000h,0c4h,05eh,00ah ; 0x5bde
        DB 026h,0ffh,007h,06ah,000h,068h,038h,022h,0ffh,076h,008h,0ffh,076h,006h,0e8h,084h ; 0x5bee
        DB 0d6h,0c4h,05eh,00ah,026h,001h,007h,06ah,000h,068h,038h,022h,0ffh,076h,008h,0ffh ; 0x5bfe
        DB 076h,006h,0e8h,07fh,0d6h,089h,056h,008h,089h,046h,006h,083h,03eh,090h,04eh,000h ; 0x5c0e
        DB 074h,037h,06ah,000h,06ah,018h,0ffh,076h,008h,0ffh,076h,006h,0e8h,065h,0d6h,050h ; 0x5c1e
        DB 06ah,000h,06ah,018h,0ffh,076h,008h,0ffh,076h,006h,0e8h,048h,0d6h,050h,06ah,000h ; 0x5c2e
        DB 0c4h,05eh,00ah,026h,08bh,007h,005h,04eh,0f8h,050h,0e8h,0d0h,002h,00bh,0c0h,074h ; 0x5c3e
        DB 008h,083h,046h,006h,001h,083h,056h,008h,000h,06ah,000h,06ah,018h,0ffh,076h,008h ; 0x5c4e
        DB 0ffh,076h,006h,0e8h,02eh,0d6h,0c4h,05eh,00eh,026h,088h,047h,001h,06ah,000h,06ah ; 0x5c5e
        DB 018h,0ffh,076h,008h,0ffh,076h,006h,0e8h,00bh,0d6h,089h,056h,008h,089h,046h,006h ; 0x5c6e
        DB 083h,046h,006h,001h,083h,056h,008h,000h,0c4h,05eh,00ah,026h,0f6h,007h,003h,075h ; 0x5c7e
        DB 033h,083h,07eh,008h,000h,07ch,012h,07fh,006h,083h,07eh,006h,03ch,076h,00ah,083h ; 0x5c8e
        DB 06eh,006h,001h,083h,05eh,008h,000h,0ebh,01bh,083h,07eh,008h,000h,075h,015h,083h ; 0x5c9e
        DB 07eh,006h,03ch,075h,00fh,0c4h,05eh,00ah,026h,0c6h,047h,003h,002h,026h,0c6h,047h ; 0x5cae
        DB 002h,01dh,0ebh,054h,0c4h,05eh,00ah,026h,0c6h,047h,003h,000h,0ebh,01dh,0c4h,05eh ; 0x5cbe
        DB 00ah,026h,08ah,047h,003h,098h,08bh,0d8h,08ah,087h,05eh,04eh,098h,099h,029h,046h ; 0x5cce
        DB 006h,019h,056h,008h,0c4h,05eh,00ah,026h,0feh,047h,003h,0c4h,05eh,00ah,026h,08ah ; 0x5cde
        DB 047h,003h,098h,08bh,0d8h,08ah,087h,05eh,04eh,098h,099h,03bh,056h,008h,07ch,0ceh ; 0x5cee
        DB 075h,005h,03bh,046h,006h,072h,0c7h,0c4h,05eh,00ah,026h,0feh,047h,003h,08bh,05eh ; 0x5cfe
        DB 00ah,08ah,046h,006h,026h,088h,047h,002h,05fh,05eh,05dh,04dh,0cbh,000h ; 0x5d0e
F5D1C_TZSET:
@Op1_5d1c$qnv:
        DB      045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 006h, 056h, 057h, 01Eh, 068h, 092h, 04Eh, 090h, 00Eh, 0E8h  ; 0x5d1c | 0x5d1c
        DB 0a2h,0ech,083h,0c4h,004h,089h,056h,0fch,089h,046h,0fah,00bh,0c2h,075h,003h,0e9h ; 0x5d2c
        DB 096h,000h,052h,0ffh,076h,0fah,090h,00eh,0e8h,00bh,0b2h,083h,0c4h,004h,03dh,004h ; 0x5d3c
        DB 000h,073h,003h,0e9h,082h,000h,0c4h,05eh,0fah,026h,08ah,007h,098h,08bh,0d8h,08ah ; 0x5d4c
        DB 087h,0c5h,048h,0b4h,000h,0a8h,00ch,074h,06fh,0c4h,05eh,0fah,026h,08ah,047h,001h ; 0x5d5c
        DB 098h,08bh,0d8h,08ah,087h,0c5h,048h,0b4h,000h,0a8h,00ch,074h,05bh,0c4h,05eh,0fah ; 0x5d6c
        DB 026h,08ah,047h,002h,098h,08bh,0d8h,08ah,087h,0c5h,048h,0b4h,000h,0a8h,00ch,074h ; 0x5d7c
        DB 047h,0c4h,05eh,0fah,026h,080h,07fh,003h,02dh,074h,015h,026h,080h,07fh,003h,02bh ; 0x5d8c
        DB 074h,00eh,026h,08ah,047h,003h,098h,08bh,0d8h,0f6h,087h,0c5h,048h,002h,074h,028h ; 0x5d9c
        DB 0c4h,05eh,0fah,026h,08ah,047h,003h,098h,08bh,0d8h,08ah,087h,0c5h,048h,0b4h,000h ; 0x5dac
        DB 0a8h,002h,075h,051h,0c4h,05eh,0fah,026h,08ah,047h,004h,098h,08bh,0d8h,08ah,087h ; 0x5dbc
        DB 0c5h,048h,0b4h,000h,0a8h,002h,075h,03dh,0c7h,006h,090h,04eh,001h,000h,0c7h,006h ; 0x5dcc
        DB 08eh,04eh,000h,000h,0c7h,006h,08ch,04eh,050h,046h,01eh,068h,095h,04eh,0ffh,036h ; 0x5ddc
        DB 086h,04eh,0ffh,036h,084h,04eh,090h,00eh,0e8h,02fh,0b1h,083h,0c4h,008h,01eh,068h ; 0x5dec
        DB 099h,04eh,0ffh,036h,08ah,04eh,0ffh,036h,088h,04eh,090h,00eh,0e8h,01bh,0b1h,083h ; 0x5dfc
        DB 0c4h,008h,0e9h,005h,001h,06ah,004h,06ah,000h,0ffh,036h,08ah,04eh,0ffh,036h,088h ; 0x5e0c
        DB 04eh,090h,00eh,0e8h,02ch,0b0h,083h,0c4h,008h,06ah,003h,0ffh,076h,0fch,0ffh,076h ; 0x5e1c
        DB 0fah,0ffh,036h,086h,04eh,0ffh,036h,084h,04eh,090h,00eh,0e8h,076h,0b1h,083h,0c4h ; 0x5e2c
        DB 00ah,0c4h,01eh,084h,04eh,026h,0c6h,047h,003h,000h,08bh,046h,0fah,005h,003h,000h ; 0x5e3c
        DB 0ffh,076h,0fch,050h,090h,00eh,0e8h,069h,0d7h,083h,0c4h,004h,050h,052h,033h,0d2h ; 0x5e4c
        DB 0b8h,010h,00eh,059h,05bh,0e8h,0cdh,0d4h,089h,016h,08eh,04eh,0a3h,08ch,04eh,0c7h ; 0x5e5c
        DB 006h,090h,04eh,000h,000h,0c7h,046h,0feh,003h,000h,0e9h,08eh,000h,0c4h,05eh,0fah ; 0x5e6c
        DB 003h,05eh,0feh,026h,08ah,007h,098h,08bh,0d8h,0f6h,087h,0c5h,048h,00ch,074h,078h ; 0x5e7c
        DB 08bh,046h,0fah,003h,046h,0feh,0ffh,076h,0fch,050h,090h,00eh,0e8h,0b7h,0b0h,083h ; 0x5e8c
        DB 0c4h,004h,03dh,003h,000h,072h,073h,08bh,05eh,0feh,08eh,046h,0fch,003h,05eh,0fah ; 0x5e9c
        DB 026h,08ah,047h,001h,098h,08bh,0d8h,08ah,087h,0c5h,048h,0b4h,000h,0a8h,00ch,074h ; 0x5eac
        DB 059h,08bh,05eh,0feh,08eh,046h,0fch,003h,05eh,0fah,026h,08ah,047h,002h,098h,08bh ; 0x5ebc
        DB 0d8h,08ah,087h,0c5h,048h,0b4h,000h,0a8h,00ch,074h,03fh,06ah,003h,08bh,046h,0fah ; 0x5ecc
        DB 003h,046h,0feh,0ffh,076h,0fch,050h,0ffh,036h,08ah,04eh,0ffh,036h,088h,04eh,090h ; 0x5edc
        DB 00eh,0e8h,0c0h,0b0h,083h,0c4h,00ah,0c4h,01eh,088h,04eh,026h,0c6h,047h,003h,000h ; 0x5eec
        DB 0c7h,006h,090h,04eh,001h,000h,0ebh,012h,0ffh,046h,0feh,0c4h,05eh,0fah,003h,05eh ; 0x5efc
        DB 0feh,026h,080h,03fh,000h,074h,003h,0e9h,063h,0ffh,05fh,05eh,0c9h,04dh,0cbh ; 0x5f0c
F5F1B_DSTRULE:
        DB 055h,08bh,0ech,083h,0ech,002h,056h,057h,083h,07eh,006h,000h,075h,033h,08bh,046h ; 0x5f1b
        DB 008h,089h,046h,0feh,083h,07eh,008h,03bh,072h,00dh,08bh,046h,004h,005h,046h,000h ; 0x5f2b
        DB 0a8h,003h,075h,003h,0ffh,04eh,0feh,0c7h,046h,006h,000h,000h,0ebh,003h,0ffh,046h ; 0x5f3b
        DB 006h,08bh,05eh,006h,003h,0dbh,08bh,087h,06ah,04eh,03bh,046h,0feh,076h,0efh,0ebh ; 0x5f4b
        DB 020h,08bh,05eh,006h,04bh,003h,0dbh,08bh,087h,06ah,04eh,001h,046h,008h,083h,07eh ; 0x5f5b
        DB 006h,003h,076h,00dh,08bh,046h,004h,005h,046h,000h,0a8h,003h,075h,003h,0ffh,046h ; 0x5f6b
        DB 008h,083h,07eh,006h,004h,072h,07bh,074h,008h,083h,07eh,006h,00ah,077h,073h,075h ; 0x5f7b
        DB 06ch,08bh,05eh,006h,0d1h,0e3h,083h,07eh,004h,010h,07eh,00fh,083h,07eh,006h,004h ; 0x5f8b
        DB 075h,009h,08bh,08fh,068h,04eh,083h,0c1h,007h,0ebh,004h,08bh,08fh,06ah,04eh,08bh ; 0x5f9b
        DB 05eh,004h,081h,0c3h,0b2h,007h,0f6h,0c3h,003h,074h,001h,049h,08bh,05eh,004h,043h ; 0x5fab
        DB 0d1h,0fbh,0d1h,0fbh,003h,0d9h,0b8h,06dh,001h,0f7h,066h,004h,003h,0c3h,005h,004h ; 0x5fbb
        DB 000h,033h,0d2h,0bbh,007h,000h,0f7h,0f3h,02bh,0cah,08bh,046h,008h,083h,07eh,006h ; 0x5fcb
        DB 004h,075h,00eh,03bh,0c1h,077h,016h,075h,019h,080h,07eh,00ah,002h,072h,013h,0ebh ; 0x5fdb
        DB 00ch,03bh,0c1h,072h,008h,075h,00bh,080h,07eh,00ah,001h,077h,005h,0b8h,001h,000h ; 0x5feb
        DB 0ebh,002h,033h,0c0h,05fh,05eh,0c9h,0c2h,008h,000h ; 0x5ffb

_TEXT   ENDS
        END
