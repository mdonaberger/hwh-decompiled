; S2HEAD.ASM - MAIN16 seg-2 (ord 2) DB-verbatim cell [0x0000,0x01c9) = 457 B.
; Ticket 003-seg2-lane, run 20261023-2028, loop session 28.
; Method = the ord-56 twin law (T00E8A2D, 2026-10-22): target
; bytes verbatim, labels at exact offsets, far calls mnemonic
; (9a + 4 linker-supplied operand bytes, T0000E8-boot-proven),
; in-segment non-add OFFSET sites as DW OFFSET; DGROUP-IMM /
; st2-add / st5 PTR32 sites ride raw + tagged DEBT (G2 cutover).
; PROVIDERS (EXTRN demands):
        EXTRN   @Op1_4106$qnv:FAR
; PUBLICS (entry names + cross-ordinal/cross-cell demands):
        PUBLIC  @Op2_0000$qnv,@Op2_011e$qnv
; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG02C SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG02C
; G2 RECORD DEBTS (raw bytes match the target image;
; records bind at the G2 cutover per the ord-56 twin law):
; DEBT 0x0001 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x011f f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
@Op2_0000$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,00Ch,000h; 0x0000
        CALL    FAR PTR @Op1_4106$qnv
        DB      056h,057h,08Bh,076h,006h,08Bh,07Eh,018h,056h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh; 0x0012
        DB      008h,002h,083h,0C4h,002h,089h,056h,0F4h,089h,046h,0F2h,0C4h,05Eh,0F2h,026h,039h; 0x0022
        DB      077h,010h,00Fh,085h,09Fh,000h,083h,07Eh,01Ah,000h,075h,024h,083h,0FFh,003h,074h; 0x0032
        DB      005h,083h,0FFh,004h,075h,01Ah,057h,066h,0FFh,076h,014h,0C4h,05Eh,0F2h,026h,0FFh; 0x0042
        DB      077h,008h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,02Ch,001h,083h,0C4h,008h,0EBh,03Eh; 0x0052
        DB      016h,08Dh,046h,0F6h,050h,016h,08Dh,046h,0FAh,050h,0C4h,05Eh,0F2h,026h,0FFh,077h; 0x0062
        DB      008h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,030h,001h,083h,0C4h,00Ah,066h,06Ah,001h; 0x0072
        DB      066h,0FFh,076h,00Ch,066h,0FFh,076h,0FAh,0C4h,05Eh,0F2h,026h,0FFh,077h,006h,026h; 0x0082
        DB      0FFh,077h,004h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,05Fh,048h,083h,0C4h,010h,016h,08Dh; 0x0092
        DB      046h,0F6h,050h,016h,08Dh,046h,0FAh,050h,0C4h,05Eh,0F2h,026h,0FFh,077h,008h,0C4h; 0x00a2
        DB      01Eh,00Ch,04Fh,026h,0FFh,09Fh,030h,001h,083h,0C4h,00Ah,066h,06Ah,001h,06Ah,001h; 0x00b2
        DB      06Ah,001h,066h,0FFh,076h,0F6h,056h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,02Ch,002h; 0x00c2
        DB      083h,0C4h,00Eh,0EBh,03Eh,016h,08Dh,046h,0F6h,050h,016h,08Dh,046h,0FAh,050h,0C4h; 0x00d2
        DB      05Eh,0F2h,026h,0FFh,077h,008h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,030h,001h,083h; 0x00e2
        DB      0C4h,00Ah,066h,06Ah,001h,066h,0FFh,076h,0F6h,066h,0FFh,076h,00Ch,0C4h,05Eh,0F2h; 0x00f2
        DB      026h,0FFh,077h,006h,026h,0FFh,077h,004h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,05Fh,048h; 0x0102
        DB      083h,0C4h,010h,05Fh,05Eh,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x0112
@Op2_011e$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,004h,000h; 0x011e
        CALL    FAR PTR @Op1_4106$qnv
        DB      0FFh,076h,006h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,0E8h,000h,083h,0C4h,002h,089h; 0x0130
        DB      056h,0FCh,089h,046h,0FAh,066h,083h,07Eh,018h,0FFh,075h,026h,0C4h,05Eh,0FAh,026h; 0x0140
        DB      083h,07Fh,010h,0FFh,074h,01Ch,066h,0FFh,076h,010h,066h,06Ah,000h,0C4h,05Eh,0FAh; 0x0150
        DB      026h,0FFh,077h,010h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,01Ch,002h,083h,0C4h,00Ah; 0x0160
        DB      0EBh,050h,0C4h,05Eh,0FAh,026h,083h,07Fh,012h,000h,07Ch,01Eh,066h,06Ah,001h,06Ah; 0x0170
        DB      001h,06Ah,001h,066h,0FFh,076h,014h,0C4h,05Eh,0FAh,026h,0FFh,077h,012h,0C4h,01Eh; 0x0180
        DB      00Ch,04Fh,026h,0FFh,09Fh,02Ch,002h,083h,0C4h,00Eh,0C4h,05Eh,0FAh,026h,083h,07Fh; 0x0190
        DB      010h,000h,07Ch,01Eh,066h,06Ah,001h,06Ah,001h,06Ah,001h,066h,0FFh,076h,010h,0C4h; 0x01a0
        DB      05Eh,0FAh,026h,0FFh,077h,010h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,02Ch,002h,083h; 0x01b0
        DB      0C4h,00Eh,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x01c0

SEG02C ENDS
        END
