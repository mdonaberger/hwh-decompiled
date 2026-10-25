; S2APDSP.ASM - MAIN16 seg-2 (ord 2) DB-verbatim cell [0x0548,0x0823) = 731 B.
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
        EXTRN   @Op1_47eb$qnv:FAR
        EXTRN   @Op2_0000$qnv:FAR
; PUBLICS (entry names + cross-ordinal/cross-cell demands):
        PUBLIC  @Op2_0548$qnv
; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG02C SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG02C
; G2 RECORD DEBTS (raw bytes match the target image;
; records bind at the G2 cutover per the ord-56 twin law):
; DEBT 0x0549 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x059d f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0672 f1=02h f2=00h op=ff ff -> (2,0x0000) SELF2_DEBT
; DEBT 0x0675 f1=05h f2=00h op=ff ff c4 5e -> (2,0x11e) PTR32_DEBT
; DEBT 0x06f5 f1=02h f2=00h op=ff ff -> (2,0x0000) SELF2_DEBT
; DEBT 0x06f8 f1=05h f2=00h op=ff ff 6a 01 -> (2,0x0) PTR32_DEBT
; DEBT 0x0789 f1=02h f2=00h op=ff ff -> (2,0x0000) SELF2_DEBT
; DEBT 0x078c f1=05h f2=00h op=ff ff 6a 00 -> (2,0x0) PTR32_DEBT
@Op2_0548$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0548
        CALL    FAR PTR @Op1_4106$qnv
        DB      0C4h,05Eh,006h,026h,083h,07Fh,008h,0FFh,075h,01Ah,08Dh,046h,00Ah,08Ch,0D2h,0B9h; 0x0559
        DB      008h,000h; 0x0569
        CALL    FAR PTR @Op1_47eb$qnv
        DB      0FFh,076h,008h,0FFh,076h,006h,090h,00Eh,0E8h,021h,000h,0EBh,018h,08Dh,046h,00Ah; 0x0570
        DB      08Ch,0D2h,0B9h,008h,000h; 0x0580
        CALL    FAR PTR @Op1_47eb$qnv
        DB      0FFh,076h,008h,0FFh,076h,006h,090h,00Eh,0E8h,08Eh,002h,083h,0C4h,00Ch,01Fh,05Dh; 0x058a
        DB      04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,01Ch,000h; 0x059a
        CALL    FAR PTR @Op1_4106$qnv
        DB      056h,057h,08Bh,046h,010h,02Bh,046h,00Ch,08Bh,0F0h,08Bh,046h,00Eh,02Bh,046h,00Ah; 0x05ae
        DB      08Bh,0F8h,0C4h,05Eh,006h,026h,0F7h,047h,00Eh,000h,080h,074h,014h,06Ah,001h,0C4h; 0x05be
        DB      01Eh,00Ch,04Fh,026h,0FFh,09Fh,0F0h,001h,083h,0C4h,002h,089h,046h,0FCh,02Bh,076h; 0x05ce
        DB      0FCh,0C4h,05Eh,006h,026h,0F6h,047h,00Fh,040h,074h,014h,06Ah,000h,0C4h,01Eh,00Ch; 0x05de
        DB      04Fh,026h,0FFh,09Fh,0F0h,001h,083h,0C4h,002h,089h,046h,0FAh,02Bh,07Eh,0FAh,0C4h; 0x05ee
        DB      05Eh,006h,026h,08Bh,047h,00Eh,025h,0FFh,03Fh,050h,057h,056h,066h,06Ah,000h,01Eh; 0x05fe
        DB      068h,088h,000h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,048h,001h,083h,0C4h,00Eh,0C4h; 0x060e
        DB      05Eh,006h,026h,089h,047h,008h,0C4h,05Eh,006h,026h,083h,07Fh,008h,000h,00Fh,084h; 0x061e
        DB      0D2h,001h,0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,05Eh,006h; 0x062e
        DB      026h,0FFh,077h,008h,0C4h,01Eh,010h,04Fh,026h,0FFh,05Fh,00Ch,083h,0C4h,006h,0C4h; 0x063e
        DB      05Eh,006h,026h,0F7h,047h,00Eh,000h,0C0h,074h,032h,0FFh,076h,008h,0FFh,076h,006h; 0x064e
        DB      0C4h,05Eh,006h,026h,0FFh,077h,008h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,0E4h,000h; 0x065e
        DB      083h,0C4h,006h,068h; 0x066e
        DB      0FFh,0FFh                           ; 0x0672 | st2@ (2,0x0000) SELF2_DEBT (parked; DW OFFSET @Op2_0000$qnv folds to 00 00)
        DB      068h,0FFh,0FFh,0C4h,05Eh,006h,026h,0FFh,077h,008h,0C4h,01Eh,00Ch,04Fh,026h,0FFh; 0x0674
        DB      09Fh,020h,001h,083h,0C4h,006h,0FFh,076h,00Ah,0FFh,076h,00Ch,0C4h,05Eh,006h,026h; 0x0684
        DB      0FFh,077h,008h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,05Fh,004h,083h,0C4h,006h,0C4h,05Eh; 0x0694
        DB      006h,026h,089h,057h,006h,026h,089h,047h,004h,0C4h,05Eh,006h,026h,0FFh,077h,008h; 0x06a4
        DB      0C4h,01Eh,010h,04Fh,026h,0FFh,05Fh,010h,083h,0C4h,002h,0C4h,05Eh,006h,026h,089h; 0x06b4
        DB      057h,00Ch,026h,089h,047h,00Ah,0C4h,05Eh,006h,026h,0F7h,047h,00Eh,000h,080h,00Fh; 0x06c4
        DB      084h,088h,000h,08Bh,046h,00Ah,089h,046h,0F2h,08Bh,046h,00Ah,003h,0C7h,089h,046h; 0x06d4
        DB      0F6h,08Bh,046h,010h,02Bh,046h,0FCh,089h,046h,0F4h,08Bh,046h,010h,089h,046h,0F8h; 0x06e4
        DB      068h; 0x06f4
        DB      0FFh,0FFh                           ; 0x06f5 | st2@ (2,0x0000) SELF2_DEBT (parked; DW OFFSET @Op2_0000$qnv folds to 00 00)
        DB      068h,0FFh,0FFh,06Ah,001h,016h,08Dh,046h,0F2h,050h,0C4h,01Eh,00Ch,04Fh,026h,0FFh; 0x06f7
        DB      09Fh,0F4h,001h,083h,0C4h,00Ah,0C4h,05Eh,006h,026h,089h,047h,010h,0FFh,076h,008h; 0x0707
        DB      0FFh,076h,006h,0C4h,05Eh,006h,026h,0FFh,077h,010h,0C4h,01Eh,00Ch,04Fh,026h,0FFh; 0x0717
        DB      09Fh,004h,002h,083h,0C4h,006h,0C4h,05Eh,006h,026h,0FFh,077h,008h,016h,08Dh,046h; 0x0727
        DB      0E2h,050h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,008h,001h,083h,0C4h,006h,066h,0FFh; 0x0737
        DB      076h,0E2h,066h,06Ah,000h,0C4h,05Eh,006h,026h,0FFh,077h,010h,0C4h,01Eh,00Ch,04Fh; 0x0747
        DB      026h,0FFh,09Fh,01Ch,002h,083h,0C4h,00Ah,0C4h,05Eh,006h,026h,0F6h,047h,00Fh,040h; 0x0757
        DB      00Fh,084h,095h,000h,08Bh,046h,00Eh,02Bh,046h,0FAh,089h,046h,0EAh,08Bh,046h,00Eh; 0x0767
        DB      089h,046h,0EEh,08Bh,046h,00Ch,089h,046h,0ECh,08Bh,046h,00Ch,003h,0C6h,089h,046h; 0x0777
        DB      0F0h,068h; 0x0787
        DB      0FFh,0FFh                           ; 0x0789 | st2@ (2,0x0000) SELF2_DEBT (parked; DW OFFSET @Op2_0000$qnv folds to 00 00)
        DB      068h,0FFh,0FFh,06Ah,000h,016h,08Dh,046h,0EAh,050h,0C4h,01Eh,00Ch,04Fh,026h,0FFh; 0x078b
        DB      09Fh,0F4h,001h,083h,0C4h,00Ah,0C4h,05Eh,006h,026h,089h,047h,012h,0FFh,076h,008h; 0x079b
        DB      0FFh,076h,006h,0C4h,05Eh,006h,026h,0FFh,077h,012h,0C4h,01Eh,00Ch,04Fh,026h,0FFh; 0x07ab
        DB      09Fh,004h,002h,083h,0C4h,006h,08Bh,0C6h,0C1h,0E0h,002h,066h,098h,066h,050h,066h; 0x07bb
        DB      06Ah,000h,0C4h,05Eh,006h,026h,0FFh,077h,012h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh; 0x07cb
        DB      01Ch,002h,083h,0C4h,00Ah,08Bh,0C6h,099h,02Bh,0C2h,0D1h,0F8h,066h,098h,066h,050h; 0x07db
        DB      06Ah,004h,0C4h,05Eh,006h,026h,0FFh,077h,012h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh; 0x07eb
        DB      014h,002h,083h,0C4h,008h,0EBh,018h,0C4h,05Eh,006h,066h,026h,0C7h,047h,00Ah,000h; 0x07fb
        DB      000h,000h,000h,0C4h,05Eh,006h,066h,026h,0C7h,047h,004h,000h,000h,000h,000h,05Fh; 0x080b
        DB      05Eh,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x081b

SEG02C ENDS
        END
