; S2MVR82.ASM - MAIN16 seg-2 (ord 2) DB-verbatim cell [0x0823,0x0b88) = 869 B.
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
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op2_0000$qnv:FAR
; PUBLICS (entry names + cross-ordinal/cross-cell demands):
        PUBLIC  @Op2_0a43$qnv,@Op2_0ab9$qnv
; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG02C SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG02C
; G2 RECORD DEBTS (raw bytes match the target image;
; records bind at the G2 cutover per the ord-56 twin law):
; DEBT 0x0824 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0912 f1=02h f2=00h op=ff ff -> (2,0x0000) SELF2_DEBT
; DEBT 0x0915 f1=05h f2=00h op=ff ff 6a 01 -> (2,0x0) PTR32_DEBT
; DEBT 0x09c3 f1=02h f2=00h op=ff ff -> (2,0x0000) SELF2_DEBT
; DEBT 0x09c6 f1=05h f2=00h op=ff ff 6a 00 -> (2,0x0) PTR32_DEBT
; DEBT 0x0a44 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0aba f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0b2b f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0b5a f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,01Ch,000h; 0x0823
        CALL    FAR PTR @Op1_4106$qnv
        DB      056h,057h,08Bh,046h,010h,02Bh,046h,00Ch,08Bh,0F0h,08Bh,046h,00Eh,02Bh,046h,00Ah; 0x0835
        DB      08Bh,0F8h,0C4h,05Eh,006h,026h,0F7h,047h,00Eh,000h,080h,074h,014h,06Ah,001h,0C4h; 0x0845
        DB      01Eh,00Ch,04Fh,026h,0FFh,09Fh,0F0h,001h,083h,0C4h,002h,089h,046h,0FCh,02Bh,076h; 0x0855
        DB      0FCh,0C4h,05Eh,006h,026h,0F6h,047h,00Fh,040h,074h,014h,06Ah,000h,0C4h,01Eh,00Ch; 0x0865
        DB      04Fh,026h,0FFh,09Fh,0F0h,001h,083h,0C4h,002h,089h,046h,0FAh,02Bh,07Eh,0FAh,0FFh; 0x0875
        DB      076h,00Ah,0FFh,076h,00Ch,0C4h,05Eh,006h,026h,0FFh,077h,006h,026h,0FFh,077h,004h; 0x0885
        DB      0C4h,01Eh,00Ch,04Fh,026h,0FFh,05Fh,044h,083h,0C4h,008h,057h,056h,0C4h,05Eh,006h; 0x0895
        DB      026h,0FFh,077h,008h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,04Ch,001h,083h,0C4h,006h; 0x08a5
        DB      057h,056h,0C4h,05Eh,006h,026h,0FFh,077h,008h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh; 0x08b5
        DB      024h,001h,083h,0C4h,006h,0C4h,05Eh,006h,026h,0F7h,047h,00Eh,000h,080h,00Fh,084h; 0x08c5
        DB      0A5h,000h,0C4h,05Eh,006h,026h,083h,07Fh,010h,000h,07Ch,013h,0C4h,05Eh,006h,026h; 0x08d5
        DB      0FFh,077h,010h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,000h,002h,083h,0C4h,002h,08Bh; 0x08e5
        DB      046h,00Ah,089h,046h,0F2h,08Bh,046h,00Ah,003h,0C7h,089h,046h,0F6h,08Bh,046h,010h; 0x08f5
        DB      02Bh,046h,0FCh,089h,046h,0F4h,08Bh,046h,010h,089h,046h,0F8h,068h; 0x0905
        DB      0FFh,0FFh                           ; 0x0912 | st2@ (2,0x0000) SELF2_DEBT (parked; DW OFFSET @Op2_0000$qnv folds to 00 00)
        DB      068h,0FFh,0FFh,06Ah,001h,016h,08Dh,046h,0F2h,050h,0C4h,01Eh,00Ch,04Fh,026h,0FFh; 0x0914
        DB      09Fh,0F4h,001h,083h,0C4h,00Ah,0C4h,05Eh,006h,026h,089h,047h,010h,0FFh,076h,008h; 0x0924
        DB      0FFh,076h,006h,0C4h,05Eh,006h,026h,0FFh,077h,010h,0C4h,01Eh,00Ch,04Fh,026h,0FFh; 0x0934
        DB      09Fh,004h,002h,083h,0C4h,006h,0C4h,05Eh,006h,026h,0FFh,077h,008h,016h,08Dh,046h; 0x0944
        DB      0E2h,050h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,008h,001h,083h,0C4h,006h,066h,0FFh; 0x0954
        DB      076h,0E2h,066h,06Ah,000h,0C4h,05Eh,006h,026h,0FFh,077h,010h,0C4h,01Eh,00Ch,04Fh; 0x0964
        DB      026h,0FFh,09Fh,01Ch,002h,083h,0C4h,00Ah,0C4h,05Eh,006h,026h,0F6h,047h,00Fh,040h; 0x0974
        DB      00Fh,084h,0B2h,000h,0C4h,05Eh,006h,026h,083h,07Fh,012h,000h,07Ch,013h,0C4h,05Eh; 0x0984
        DB      006h,026h,0FFh,077h,012h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,000h,002h,083h,0C4h; 0x0994
        DB      002h,08Bh,046h,00Eh,02Bh,046h,0FAh,089h,046h,0EAh,08Bh,046h,00Eh,089h,046h,0EEh; 0x09a4
        DB      08Bh,046h,00Ch,089h,046h,0ECh,08Bh,046h,00Ch,003h,0C6h,089h,046h,0F0h,068h; 0x09b4
        DB      0FFh,0FFh                           ; 0x09c3 | st2@ (2,0x0000) SELF2_DEBT (parked; DW OFFSET @Op2_0000$qnv folds to 00 00)
        DB      068h,0FFh,0FFh,06Ah,000h,016h,08Dh,046h,0EAh,050h,0C4h,01Eh,00Ch,04Fh,026h,0FFh; 0x09c5
        DB      09Fh,0F4h,001h,083h,0C4h,00Ah,0C4h,05Eh,006h,026h,089h,047h,012h,0FFh,076h,008h; 0x09d5
        DB      0FFh,076h,006h,0C4h,05Eh,006h,026h,0FFh,077h,012h,0C4h,01Eh,00Ch,04Fh,026h,0FFh; 0x09e5
        DB      09Fh,004h,002h,083h,0C4h,006h,08Bh,0C6h,0C1h,0E0h,002h,066h,098h,066h,050h,066h; 0x09f5
        DB      06Ah,000h,0C4h,05Eh,006h,026h,0FFh,077h,012h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh; 0x0a05
        DB      01Ch,002h,083h,0C4h,00Ah,08Bh,0C6h,099h,02Bh,0C2h,0D1h,0F8h,066h,098h,066h,050h; 0x0a15
        DB      06Ah,004h,0C4h,05Eh,006h,026h,0FFh,077h,012h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh; 0x0a25
        DB      014h,002h,083h,0C4h,008h,05Fh,05Eh,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x0a35
@Op2_0a43$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0a43
        CALL    FAR PTR @Op1_4106$qnv
        DB      0C4h,05Eh,006h,026h,083h,07Fh,008h,0FFh,074h,057h,0C4h,05Eh,006h,026h,0FFh,077h; 0x0a54
        DB      008h,0C4h,05Eh,006h,026h,0FFh,077h,006h,026h,0FFh,077h,004h,0C4h,01Eh,00Ch,04Fh; 0x0a64
        DB      026h,0FFh,05Fh,034h,083h,0C4h,006h,0C4h,05Eh,006h,026h,083h,07Fh,012h,000h,07Ch; 0x0a74
        DB      013h,0C4h,05Eh,006h,026h,0FFh,077h,012h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,00Ch; 0x0a84
        DB      002h,083h,0C4h,002h,0C4h,05Eh,006h,026h,083h,07Fh,010h,000h,07Ch,013h,0C4h,05Eh; 0x0a94
        DB      006h,026h,0FFh,077h,010h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,00Ch,002h,083h,0C4h; 0x0aa4
        DB      002h,01Fh,05Dh,04Dh,0CBh; 0x0ab4
@Op2_0ab9$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0ab9
        CALL    FAR PTR @Op1_4106$qnv
        DB      0C4h,05Eh,006h,026h,083h,07Fh,008h,0FFh,074h,052h,06Ah,001h,0C4h,05Eh,006h,026h; 0x0aca
        DB      0FFh,077h,006h,026h,0FFh,077h,004h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,05Fh,034h,083h; 0x0ada
        DB      0C4h,006h,0C4h,05Eh,006h,026h,083h,07Fh,012h,000h,07Ch,013h,0C4h,05Eh,006h,026h; 0x0aea
        DB      0FFh,077h,012h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,010h,002h,083h,0C4h,002h,0C4h; 0x0afa
        DB      05Eh,006h,026h,083h,07Fh,010h,000h,07Ch,013h,0C4h,05Eh,006h,026h,0FFh,077h,010h; 0x0b0a
        DB      0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,010h,002h,083h,0C4h,002h,01Fh,05Dh,04Dh,0CBh; 0x0b1a
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0b2a
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h; 0x0b3b
        DB      01Eh,010h,04Fh,026h,0FFh,05Fh,014h,083h,0C4h,008h,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh; 0x0b4b
        DB      0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0b5b
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h; 0x0b6a
        DB      01Eh,010h,04Fh,026h,0FFh,05Fh,018h,083h,0C4h,008h,01Fh,05Dh,04Dh,0CBh; 0x0b7a

SEG02C ENDS
        END
