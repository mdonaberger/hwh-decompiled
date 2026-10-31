; S2FONT.ASM - MAIN16 seg-2 (ord 2) DB-verbatim cell [0x11d5,0x1509) = 820 B.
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
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op2_0000$qnv:FAR
        EXTRN   @Op2_1c54$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
; PUBLICS (entry names + cross-ordinal/cross-cell demands):
        PUBLIC  @Op2_11d5$qnv,@Op2_126f$qnv,@Op2_12cf$qnv,@Op2_12dd$qnv
        PUBLIC  @Op2_138c$qnv,@Op2_13b8$qnv,@Op2_13e4$qnv,@Op2_13f2$qnv
        PUBLIC  @Op2_14a1$qnv
; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG02C SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG02C
; G2 RECORD DEBTS (raw bytes match the target image;
; records bind at the G2 cutover per the ord-56 twin law):
; DEBT 0x11d6 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x1208 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x123c f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x1270 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x129c f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x12f1 f1=05h f2=00h op=ff ff b8 ff -> (2,0x12cf) PTR32_DEBT
; DEBT 0x12f4 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x1306 f1=02h f2=00h op=ff ff -> (2,0x0000) SELF2_DEBT
; DEBT 0x1309 f1=05h f2=00h op=ff ff 9a ff -> (2,0x12dd) PTR32_DEBT
; DEBT 0x138d f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x13b9 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x1406 f1=05h f2=00h op=ff ff b8 ff -> (2,0x13e4) PTR32_DEBT
; DEBT 0x1409 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x141b f1=02h f2=00h op=ff ff -> (2,0x0000) SELF2_DEBT
; DEBT 0x141e f1=05h f2=00h op=ff ff 9a ff -> (2,0x13f2) PTR32_DEBT
; DEBT 0x14a2 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x14da f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
@Op2_11d5$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x11d5
        CALL    FAR PTR @Op1_4106$qnv
        DB      0FFh,076h,00Ch,0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h; 0x11e6
        DB      00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,09Fh,098h,000h,083h,0C4h,008h,01Fh,05Dh,04Dh; 0x11f6
        DB      0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1206
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,00Eh,066h,0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h; 0x1218
        DB      0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,09Fh,09Ch,000h,083h,0C4h,00Ch,01Fh; 0x1228
        DB      05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1238
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,00Eh,066h,0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h; 0x124c
        DB      0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,09Fh,0A0h,000h,083h,0C4h,00Ch,01Fh; 0x125c
        DB      05Dh,04Dh,0CBh; 0x126c
@Op2_126f$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x126f
        CALL    FAR PTR @Op1_4106$qnv
        DB      0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h; 0x1280
        DB      0FFh,09Fh,0A4h,000h,083h,0C4h,004h,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h; 0x1290
        DB      08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x12a0
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,00Eh,066h,0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h; 0x12ac
        DB      0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,09Fh,0A8h,000h,083h,0C4h,00Ch,01Fh; 0x12bc
        DB      05Dh,04Dh,0CBh; 0x12cc
@Op2_12cf$qnv:
        DD      @Op2_1c54$qnv
        DB      087h,020h,0FAh,0FFh,000h,000h,000h,000h,000h,000h; 0x12d3
@Op2_12dd$qnv:
        DB      4 dup(000h)             ; 0x12dd zero run
        DB      0DCh,0FFh,000h,000h,005h,000h,000h,000h,0FFh,0FFh,006h,000h,005h,000h,000h,000h; 0x12e1
        DB      0FFh,0FFh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,026h,000h; 0x12f1
        CALL    FAR PTR @Op1_4106$qnv
        DB      0B8h; 0x1305
        DB      0FFh,0FFh                           ; 0x1306 | st2@ (2,0x0000) SELF2_DEBT (parked; DW OFFSET @Op2_0000$qnv folds to 00 00)
        DB      0BBh,0FFh,0FFh; 0x1308
        CALL    FAR PTR @Op55_0000$qnv
        DB      06Ah,014h; 0x1310
        CALL    FAR PTR @Op1_402a$qnv
        DB      083h,0C4h,002h,089h,056h,0FCh,089h,046h,0FAh,00Bh,0C2h,074h,025h,0C7h,046h,0E8h; 0x1317
        DB      00Eh,000h,068h,00Bh,080h,066h,06Ah,000h,0FFh,076h,0FCh,0FFh,076h,0FAh,00Eh,0E8h; 0x1327
        DB      04Bh,0EFh,083h,0C4h,00Ah,066h,036h,0FFh,00Eh,010h,000h,0C7h,046h,0E8h,006h,000h; 0x1337
        DB      0EBh,000h,08Bh,056h,0FCh,08Bh,046h,0FAh,089h,056h,0DAh,089h,046h,0D8h,0C4h,05Eh; 0x1347
        DB      0D8h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h,00Ch; 0x1357
        DB      026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,09Fh,0ACh,000h,083h,0C4h,008h; 0x1367
        DB      08Bh,056h,0DAh,08Bh,046h,0D8h,08Bh,05Eh,0DCh,036h,089h,01Eh,014h,000h,08Dh,066h; 0x1377
        DB      0FEh,01Fh,05Dh,04Dh,0CBh; 0x1387
@Op2_138c$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x138c
        CALL    FAR PTR @Op1_4106$qnv
        DB      0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h; 0x139d
        DB      0FFh,09Fh,0B0h,000h,083h,0C4h,004h,01Fh,05Dh,04Dh,0CBh; 0x13ad
@Op2_13b8$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x13b8
        CALL    FAR PTR @Op1_4106$qnv
        DB      0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h; 0x13c9
        DB      0FFh,09Fh,0B4h,000h,083h,0C4h,004h,01Fh,05Dh,04Dh,0CBh; 0x13d9
@Op2_13e4$qnv:
        DD      @Op2_1c54$qnv
        DB      087h,020h,0FAh,0FFh,000h,000h,000h,000h,000h,000h; 0x13e8
@Op2_13f2$qnv:
        DB      4 dup(000h)             ; 0x13f2 zero run
        DB      0DCh,0FFh,000h,000h,005h,000h,000h,000h,0FFh,0FFh,006h,000h,005h,000h,000h,000h; 0x13f6
        DB      0FFh,0FFh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,026h,000h; 0x1406
        CALL    FAR PTR @Op1_4106$qnv
        DB      0B8h; 0x141a
        DB      0FFh,0FFh                           ; 0x141b | st2@ (2,0x0000) SELF2_DEBT (parked; DW OFFSET @Op2_0000$qnv folds to 00 00)
        DB      0BBh,0FFh,0FFh; 0x141d
        CALL    FAR PTR @Op55_0000$qnv
        DB      06Ah,014h; 0x1425
        CALL    FAR PTR @Op1_402a$qnv
        DB      083h,0C4h,002h,089h,056h,0FCh,089h,046h,0FAh,00Bh,0C2h,074h,025h,0C7h,046h,0E8h; 0x142c
        DB      00Eh,000h,068h,00Bh,080h,066h,06Ah,000h,0FFh,076h,0FCh,0FFh,076h,0FAh,00Eh,0E8h; 0x143c
        DB      036h,0EEh,083h,0C4h,00Ah,066h,036h,0FFh,00Eh,010h,000h,0C7h,046h,0E8h,006h,000h; 0x144c
        DB      0EBh,000h,08Bh,056h,0FCh,08Bh,046h,0FAh,089h,056h,0DAh,089h,046h,0D8h,0C4h,05Eh; 0x145c
        DB      0D8h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h,00Ch; 0x146c
        DB      026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,09Fh,0B8h,000h,083h,0C4h,008h; 0x147c
        DB      08Bh,056h,0DAh,08Bh,046h,0D8h,08Bh,05Eh,0DCh,036h,089h,01Eh,014h,000h,08Dh,066h; 0x148c
        DB      0FEh,01Fh,05Dh,04Dh,0CBh; 0x149c
@Op2_14a1$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x14a1
        CALL    FAR PTR @Op1_4106$qnv
        DB      0FFh,076h,010h,0FFh,076h,00Eh,0FFh,076h,00Ch,0FFh,076h,00Ah,0C4h,05Eh,006h,026h; 0x14b2
        DB      0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,09Fh,0BCh,000h; 0x14c2
        DB      083h,0C4h,00Ch,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh; 0x14d2
        DB      0D8h,033h,0C0h; 0x14e2
        CALL    FAR PTR @Op1_4106$qnv
        DB      0FFh,076h,00Eh,0FFh,076h,00Ch,0FFh,076h,00Ah,0FFh,076h,008h,0FFh,076h,006h,0C4h; 0x14ea
        DB      01Eh,010h,04Fh,026h,0FFh,09Fh,0C0h,000h,083h,0C4h,00Ah,01Fh,05Dh,04Dh,0CBh; 0x14fa

SEG02C ENDS
        END
