; S2RELAY.ASM - MAIN16 seg-2 (ord 2) DB-verbatim cell [0x1509,0x1ba7) = 1694 B.
; Ticket 003-seg2-lane, run 20261023-2028, loop session 28.
; Method = the ord-56 twin law (T00E8A2D, 2026-10-22): target
; bytes verbatim, labels at exact offsets, far calls mnemonic
; (9a + 4 linker-supplied operand bytes, T0000E8-boot-proven),
; in-segment non-add OFFSET sites as DB 0FFh,0FFh + parked
; SELF2_DEBT (the FOLD law, boot-proven 00:24: offset-0 DW OFFSET
; folds to 00 00 with no FIXUPP; non-zero renders value + record);
; DGROUP-IMM / st2-add / st5 PTR32 sites ride raw + tagged DEBT (G2
; cutover).
; PROVIDERS (EXTRN demands):
        EXTRN   @Op1_0f26$qnv:FAR
        EXTRN   @Op1_0f52$qnv:FAR
        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_3fa4$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op1_47c9$qnv:FAR
        EXTRN   @Op2_0000$qnv:FAR
        EXTRN   @Op2_1c6b$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
; PUBLICS (entry names + cross-ordinal/cross-cell demands):
        PUBLIC  @Op2_1509$qnv,@Op2_158f$qnv,@Op2_1632$qnv,@Op2_1793$qnv, _O2_1793
        PUBLIC  @Op2_17d2$qnv,@Op2_17f2$qnv,@Op2_18d8$qnv,@Op2_18ed$qnv, _O2_17d2, _O2_17f2, _O2_18d8, _O2_18ed, _O2_1902, _O2_1919, _O2_1954, _O2_1b92
        PUBLIC  @Op2_1902$qnv,@Op2_1919$qnv,@Op2_1930$qnv,@Op2_193e$qnv
        PUBLIC  @Op2_1954$qnv,@Op2_19c8$qnv,@Op2_19d6$qnv,@Op2_19ec$qnv
        PUBLIC  @Op2_1b92$qnv
; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG02C SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG02C
; G2 RECORD DEBTS (raw bytes match the target image;
; records bind at the G2 cutover per the ord-56 twin law):
; DEBT 0x150a f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x153c f1=02h f2=04h op=00 00 -> (2,0x1d4a) ADD_DEBT
; DEBT 0x1590 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x15b8 f1=02h f2=04h op=00 00 -> (2,0x1d4a) ADD_DEBT
; DEBT 0x1633 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x1794 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x17d3 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x17f3 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x18d9 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x18ee f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x1903 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x191a f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x1952 f1=05h f2=00h op=ff ff b8 ff -> (2,0x1930) PTR32_DEBT
; DEBT 0x1955 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x1967 f1=02h f2=00h op=ff ff -> (2,0x0000) SELF2_DEBT
; DEBT 0x196a f1=05h f2=00h op=ff ff 9a ff -> (2,0x193e) PTR32_DEBT
; DEBT 0x19ea f1=05h f2=00h op=ff ff b8 ff -> (2,0x19c8) PTR32_DEBT
; DEBT 0x19ed f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x1a00 f1=02h f2=00h op=ff ff -> (2,0x0000) SELF2_DEBT
; DEBT 0x1a03 f1=05h f2=00h op=ff ff 9a ff -> (2,0x19d6) PTR32_DEBT
; DEBT 0x1b93 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
@Op2_1509$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1509
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,083h,07Eh,006h,000h,075h,014h,06Ah,018h; 0x151a
        CALL    FAR PTR @Op1_402a$qnv
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,074h,04Ah,0C4h,05Eh,006h; 0x1528
        DB      026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,052h,01Dh,0C4h,05Eh,006h,066h,08Bh; 0x1538
        DB      046h,00Ah,066h,026h,089h,047h,004h,0C4h,05Eh,006h,066h,026h,0C7h,047h,008h,000h; 0x1548
        DB      000h,000h,000h,0C4h,05Eh,006h,066h,026h,0C7h,047h,010h,000h,000h,000h,000h,0C4h; 0x1558
        DB      05Eh,006h,066h,026h,0C7h,047h,014h,000h,000h,000h,000h,0C4h,05Eh,006h,066h,026h; 0x1568
        DB      0C7h,047h,00Ch,000h,000h,000h,000h,066h,036h,0FFh,006h,010h,000h,08Bh,056h,008h; 0x1578
        DB      08Bh,046h,006h,01Fh,05Dh,04Dh,0CBh; 0x1588
@Op2_158f$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x158f
        CALL    FAR PTR @Op1_4106$qnv
        DB      056h,08Bh,076h,00Ah,066h,036h,0FFh,00Eh,010h,000h,066h,083h,07Eh,006h,000h,074h; 0x15a0
        DB      07Ch,0C4h,05Eh,006h,026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,052h,01Dh,0C4h; 0x15b0
        DB      05Eh,006h,066h,026h,083h,07Fh,008h,000h,074h,013h,0C4h,05Eh,006h,026h,0FFh,077h; 0x15c0
        DB      00Ah,026h,0FFh,077h,008h; 0x15d0
        CALL    FAR PTR @Op1_3fa4$qnv
        DB      083h,0C4h,004h,0C4h,05Eh,006h,066h,026h,083h,07Fh,010h,000h,074h,013h,0C4h,05Eh; 0x15da
        DB      006h,026h,0FFh,077h,012h,026h,0FFh,077h,010h; 0x15ea
        CALL    FAR PTR @Op1_3fa4$qnv
        DB      083h,0C4h,004h,0C4h,05Eh,006h,066h,026h,083h,07Fh,014h,000h,074h,013h,0C4h,05Eh; 0x15f8
        DB      006h,026h,0FFh,077h,016h,026h,0FFh,077h,014h; 0x1608
        CALL    FAR PTR @Op1_3fa4$qnv
        DB      083h,0C4h,004h,0F7h,0C6h,001h,000h,074h,00Eh,0FFh,076h,008h,0FFh,076h,006h; 0x1616
        CALL    FAR PTR @Op1_3f8a$qnv
        DB      083h,0C4h,004h,05Eh,01Fh,05Dh,04Dh,0CBh; 0x162a
@Op2_1632$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,004h,000h; 0x1632
        CALL    FAR PTR @Op1_4106$qnv
        DB      056h,0C4h,05Eh,006h,066h,026h,083h,07Fh,008h,000h,074h,013h,0C4h,05Eh,006h,026h; 0x1644
        DB      0FFh,077h,00Ah,026h,0FFh,077h,008h; 0x1654
        CALL    FAR PTR @Op1_3fa4$qnv
        DB      083h,0C4h,004h,0C4h,05Eh,006h,066h,026h,083h,07Fh,010h,000h,074h,013h,0C4h,05Eh; 0x1660
        DB      006h,026h,0FFh,077h,012h,026h,0FFh,077h,010h; 0x1670
        CALL    FAR PTR @Op1_3fa4$qnv
        DB      083h,0C4h,004h,0C4h,05Eh,006h,066h,026h,083h,07Fh,014h,000h,074h,013h,0C4h,05Eh; 0x167e
        DB      006h,026h,0FFh,077h,016h,026h,0FFh,077h,014h; 0x168e
        CALL    FAR PTR @Op1_3fa4$qnv
        DB      083h,0C4h,004h,0FFh,076h,00Ch,0FFh,076h,00Ah; 0x169c
        CALL    FAR PTR @Op1_0f52$qnv
        DB      083h,0C4h,004h,040h,050h; 0x16aa
        CALL    FAR PTR @Op1_4080$qnv
        DB      083h,0C4h,002h,0C4h,05Eh,006h,026h,089h,057h,00Ah,026h,089h,047h,008h,0FFh,076h; 0x16b4
        DB      00Ch,0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h,00Ah,026h,0FFh,077h,008h; 0x16c4
        CALL    FAR PTR @Op1_0f26$qnv
        DB      083h,0C4h,008h,066h,083h,07Eh,016h,000h,00Fh,08Eh,09Bh,000h,08Bh,046h,016h,06Bh; 0x16d8
        DB      0C0h,022h,050h; 0x16e8
        CALL    FAR PTR @Op1_4080$qnv
        DB      083h,0C4h,002h,0C4h,05Eh,006h,026h,089h,057h,012h,026h,089h,047h,010h,08Bh,046h; 0x16f0
        DB      016h,0C1h,0E0h,002h,050h; 0x1700
        CALL    FAR PTR @Op1_4080$qnv
        DB      083h,0C4h,002h,0C4h,05Eh,006h,026h,089h,057h,016h,026h,089h,047h,014h,066h,0C7h; 0x170a
        DB      046h,0FAh,000h,000h,000h,000h,0EBh,053h,0C4h,05Eh,006h,026h,08Bh,047h,010h,08Bh; 0x171a
        DB      056h,0FAh,06Bh,0D2h,022h,003h,0C2h,026h,0FFh,077h,012h,050h,08Bh,046h,0FAh,06Bh; 0x172a
        DB      0C0h,022h,08Bh,056h,00Eh,003h,0D0h,0FFh,076h,010h,052h,0B9h,022h,000h; 0x173a
        CALL    FAR PTR @Op1_47c9$qnv
        DB      0C4h,05Eh,006h,026h,0C4h,05Fh,014h,08Bh,046h,0FAh,0C1h,0E0h,002h,003h,0D8h,08Bh; 0x174d
        DB      046h,0FAh,0C1h,0E0h,002h,006h,0C4h,076h,012h,003h,0F0h,066h,026h,08Bh,004h,007h; 0x175d
        DB      066h,026h,089h,007h,066h,0FFh,046h,0FAh,066h,08Bh,046h,0FAh,066h,03Bh,046h,016h; 0x176d
        DB      07Ch,0A3h,0C4h,05Eh,006h,066h,08Bh,046h,016h,066h,026h,089h,047h,00Ch,05Eh,08Dh; 0x177d
        DB      066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x178d
@Op2_1793$qnv:
_O2_1793:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1793
        CALL    FAR PTR @Op1_4106$qnv
        DB      0C4h,05Eh,006h,066h,026h,083h,07Fh,008h,000h,074h,01Bh,0C4h,05Eh,006h,026h,0FFh; 0x17a4
        DB      077h,00Ah,026h,0FFh,077h,008h; 0x17b4
        CALL    FAR PTR @Op1_0f52$qnv
        DB      083h,0C4h,004h,033h,0D2h,01Fh,05Dh,04Dh,0CBh,0EBh,004h,033h,0D2h,033h,0C0h,01Fh; 0x17bf
        DB      05Dh,04Dh,0CBh; 0x17cf
@Op2_17d2$qnv:
_O2_17d2:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x17d2
        CALL    FAR PTR @Op1_4106$qnv
        DB      0C4h,05Eh,006h,026h,08Bh,057h,00Eh,026h,08Bh,047h,00Ch,01Fh,05Dh,04Dh,0CBh; 0x17e3
@Op2_17f2$qnv:
_O2_17f2:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,008h,000h; 0x17f2
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,083h,07Eh,02Ch,000h,074h,03Bh,0C4h,05Eh,006h,066h,026h,083h,07Fh,008h,000h; 0x1804
        DB      074h,029h,0C4h,05Eh,006h,066h,026h,08Bh,047h,008h,066h,089h,046h,0F6h,0C4h,05Eh; 0x1814
        DB      0F6h,026h,08Ah,007h,0C4h,05Eh,02Ch,026h,088h,007h,0FFh,046h,02Ch,0C4h,05Eh,0F6h; 0x1824
        DB      0FFh,046h,0F6h,026h,080h,03Fh,000h,075h,0E5h,0EBh,007h,0C4h,05Eh,02Ch,026h,0C6h; 0x1834
        DB      007h,000h,066h,083h,07Eh,030h,000h,074h,043h,066h,0C7h,046h,0FAh,000h,000h,000h; 0x1844
        DB      000h,0EBh,02Fh,08Bh,046h,0FAh,06Bh,0C0h,022h,08Bh,056h,030h,003h,0D0h,0FFh,076h; 0x1854
        DB      032h,052h,0C4h,05Eh,006h,026h,08Bh,047h,010h,08Bh,056h,0FAh,06Bh,0D2h,022h,003h; 0x1864
        DB      0C2h,026h,0FFh,077h,012h,050h,0B9h,022h,000h; 0x1874
        CALL    FAR PTR @Op1_47c9$qnv
        DB      066h,0FFh,046h,0FAh,066h,08Bh,046h,0FAh,066h,03Bh,046h,038h,07Ch,0C7h,066h,083h; 0x1882
        DB      07Eh,034h,000h,074h,03Ah,066h,0C7h,046h,0FAh,000h,000h,000h,000h,0EBh,026h,0C4h; 0x1892
        DB      05Eh,006h,026h,0C4h,05Fh,014h,08Bh,046h,0FAh,0C1h,0E0h,002h,003h,0D8h,066h,026h; 0x18a2
        DB      08Bh,007h,08Bh,056h,0FAh,0C1h,0E2h,002h,0C4h,05Eh,034h,003h,0DAh,066h,026h,089h; 0x18b2
        DB      007h,066h,0FFh,046h,0FAh,066h,08Bh,046h,0FAh,066h,03Bh,046h,038h,07Ch,0D0h,08Dh; 0x18c2
        DB      066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x18d2
@Op2_18d8$qnv:
_O2_18d8:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x18d8
        CALL    FAR PTR @Op1_4106$qnv
        DB      01Fh,05Dh,04Dh,0CBh; 0x18e9
@Op2_18ed$qnv:
_O2_18ed:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x18ed
        CALL    FAR PTR @Op1_4106$qnv
        DB      01Fh,05Dh,04Dh,0CBh; 0x18fe
@Op2_1902$qnv:
_O2_1902:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1902
        CALL    FAR PTR @Op1_4106$qnv
        DB      0B0h,001h,01Fh,05Dh,04Dh,0CBh; 0x1913
@Op2_1919$qnv:
_O2_1919:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1919
        CALL    FAR PTR @Op1_4106$qnv
        DB      0B0h,001h,01Fh,05Dh,04Dh,0CBh; 0x192a
@Op2_1930$qnv:
        DD      @Op2_1c6b$qnv
        DB      08Fh,040h,0FAh,0FFh,000h,000h,000h,000h,000h,000h; 0x1934
@Op2_193e$qnv:
        DB      4 dup(000h)             ; 0x193e zero run
        DB      0DCh,0FFh,000h,000h,005h,000h,000h,000h,0FFh,0FFh,006h,000h,005h,000h,000h,000h; 0x1942
        DB      0FFh,0FFh; 0x1952
@Op2_1954$qnv:
_O2_1954:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,022h,000h; 0x1954
        CALL    FAR PTR @Op1_4106$qnv
        DB      0B8h; 0x1966
        DB      0FFh,0FFh                           ; 0x1967 | st2@ (2,0x0000) SELF2_DEBT (parked; DW OFFSET @Op2_0000$qnv folds to 00 00)
        DB      0BBh,0FFh,0FFh; 0x1969
        CALL    FAR PTR @Op55_0000$qnv
        DB      066h,08Bh,046h,006h,066h,089h,046h,0FAh,066h,083h,07Eh,0FAh,000h,074h,03Ah,06Ah; 0x1971
        DB      000h,0FFh,076h,0FCh,0FFh,076h,0FAh; 0x1981
        CALL    FAR PTR @Op55_030b$qnv
        DB      083h,0C4h,006h,066h,00Fh,0B7h,0C0h,066h,036h,001h,006h,010h,000h,0C7h,046h,0E8h; 0x198d
        DB      00Eh,000h,06Ah,003h,0FFh,076h,0FCh,0FFh,076h,0FAh,0C4h,05Eh,0FAh,026h,0C4h,01Fh; 0x199d
        DB      026h,0FFh,01Fh,083h,0C4h,006h,0C7h,046h,0E8h,006h,000h,0EBh,000h,08Bh,046h,0DCh; 0x19ad
        DB      036h,0A3h,014h,000h,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x19bd
@Op2_19c8$qnv:
        DD      @Op2_1c6b$qnv
        DB      087h,020h,0FAh,0FFh,000h,000h,000h,000h,000h,000h; 0x19cc
@Op2_19d6$qnv:
        DB      4 dup(000h)             ; 0x19d6 zero run
        DB      0DCh,0FFh,000h,000h,005h,000h,000h,000h,0FFh,0FFh,006h,000h,005h,000h,000h,000h; 0x19da
        DB      0FFh,0FFh; 0x19ea
@Op2_19ec$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,022h,000h; 0x19ec
        CALL    FAR PTR @Op1_4106$qnv
        DB      056h,0B8h; 0x19fe
        DB      0FFh,0FFh                           ; 0x1a00 | st2@ (2,0x0000) SELF2_DEBT (parked; DW OFFSET @Op2_0000$qnv folds to 00 00)
        DB      0BBh,0FFh,0FFh; 0x1a02
        CALL    FAR PTR @Op55_0000$qnv
        DB      066h,083h,07Eh,00Ah,000h,075h,042h,06Ah,018h; 0x1a0a
        CALL    FAR PTR @Op1_402a$qnv
        DB      083h,0C4h,002h,089h,056h,0FCh,089h,046h,0FAh,00Bh,0C2h,074h,022h,0C7h,046h,0E8h; 0x1a18
        DB      00Eh,000h,066h,06Ah,000h,0FFh,076h,0FCh,0FFh,076h,0FAh,00Eh,0E8h,0D2h,0FAh,083h; 0x1a28
        DB      0C4h,008h,066h,036h,0FFh,00Eh,010h,000h,0C7h,046h,0E8h,006h,000h,0EBh,000h,08Bh; 0x1a38
        DB      056h,0FCh,08Bh,046h,0FAh,089h,056h,00Ch,089h,046h,00Ah,0C4h,05Eh,006h,066h,026h; 0x1a48
        DB      083h,07Fh,008h,000h,074h,046h,0C4h,05Eh,006h,026h,0FFh,077h,00Ah,026h,0FFh,077h; 0x1a58
        DB      008h; 0x1a68
        CALL    FAR PTR @Op1_0f52$qnv
        DB      083h,0C4h,004h,040h,050h; 0x1a6e
        CALL    FAR PTR @Op1_4080$qnv
        DB      083h,0C4h,002h,0C4h,05Eh,00Ah,026h,089h,057h,00Ah,026h,089h,047h,008h,0C4h,05Eh; 0x1a78
        DB      006h,026h,0FFh,077h,00Ah,026h,0FFh,077h,008h,0C4h,05Eh,00Ah,026h,0FFh,077h,00Ah; 0x1a88
        DB      026h,0FFh,077h,008h; 0x1a98
        CALL    FAR PTR @Op1_0f26$qnv
        DB      083h,0C4h,008h,0C4h,05Eh,006h,066h,026h,08Bh,047h,00Ch,0C4h,05Eh,00Ah,066h,026h; 0x1aa1
        DB      089h,047h,00Ch,0C4h,05Eh,006h,066h,026h,083h,07Fh,00Ch,000h,00Fh,08Eh,0A3h,000h; 0x1ab1
        DB      0C4h,05Eh,006h,026h,08Bh,047h,00Ch,06Bh,0C0h,022h,050h; 0x1ac1
        CALL    FAR PTR @Op1_4080$qnv
        DB      083h,0C4h,002h,0C4h,05Eh,00Ah,026h,089h,057h,012h,026h,089h,047h,010h,0C4h,05Eh; 0x1ad1
        DB      006h,026h,08Bh,047h,00Ch,0C1h,0E0h,002h,050h; 0x1ae1
        CALL    FAR PTR @Op1_4080$qnv
        DB      083h,0C4h,002h,0C4h,05Eh,00Ah,026h,089h,057h,016h,026h,089h,047h,014h,033h,0F6h; 0x1aef
        DB      0EBh,053h,0C4h,05Eh,00Ah,026h,08Bh,047h,010h,08Bh,0D6h,06Bh,0D2h,022h,003h,0C2h; 0x1aff
        DB      026h,0FFh,077h,012h,050h,0C4h,05Eh,006h,026h,08Bh,047h,010h,08Bh,0D6h,06Bh,0D2h; 0x1b0f
        DB      022h,003h,0C2h,026h,0FFh,077h,012h,050h,0B9h,022h,000h; 0x1b1f
        CALL    FAR PTR @Op1_47c9$qnv
        DB      0C4h,05Eh,006h,026h,0C4h,05Fh,014h,08Bh,0C6h,0C1h,0E0h,002h,003h,0D8h,066h,026h; 0x1b2f
        DB      08Bh,007h,0C4h,05Eh,00Ah,026h,0C4h,05Fh,014h,08Bh,0D6h,0C1h,0E2h,002h,003h,0DAh; 0x1b3f
        DB      066h,026h,089h,007h,046h,066h,00Fh,0BFh,0C6h,0C4h,05Eh,006h,066h,026h,03Bh,047h; 0x1b4f
        DB      00Ch,07Ch,09Fh,0EBh,018h,0C4h,05Eh,006h,066h,026h,0C7h,047h,010h,000h,000h,000h; 0x1b5f
        DB      000h,0C4h,05Eh,006h,066h,026h,0C7h,047h,014h,000h,000h,000h,000h,08Bh,056h,00Ch; 0x1b6f
        DB      08Bh,046h,00Ah,08Bh,05Eh,0DCh,036h,089h,01Eh,014h,000h,05Eh,08Dh,066h,0FEh,01Fh; 0x1b7f
        DB      05Dh,04Dh,0CBh; 0x1b8f
@Op2_1b92$qnv:
_O2_1b92:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1b92
        CALL    FAR PTR @Op1_4106$qnv
        DB      01Fh,05Dh,04Dh,0CBh; 0x1ba3

SEG02C ENDS
        END
