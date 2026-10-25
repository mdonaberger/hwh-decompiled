; S2OPMVE.ASM - MAIN16 seg-2 (ord 2) DB-verbatim cell [0x01c9,0x03c3) = 506 B.
; Ticket 003-seg2-lane, run 20261023-2028, loop session 28.
; Method = the ord-56 twin law (T00E8A2D, 2026-10-22): target
; bytes verbatim, labels at exact offsets, far calls mnemonic
; (9a + 4 linker-supplied operand bytes, T0000E8-boot-proven),
; in-segment non-add OFFSET sites as DW OFFSET; DGROUP-IMM /
; st2-add / st5 PTR32 sites ride raw + tagged DEBT (G2 cutover).
; PROVIDERS (EXTRN demands):
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op1_47eb$qnv:FAR
; PUBLICS (entry names + cross-ordinal/cross-cell demands):
        PUBLIC  @Op2_01c9$qnv,@Op2_0284$qnv,@Op2_0324$qnv
; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG02C SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG02C
; G2 RECORD DEBTS (raw bytes match the target image;
; records bind at the G2 cutover per the ord-56 twin law):
; DEBT 0x01ca f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0200 f1=02h f2=04h op=00 00 -> (2,0x1d9d) ADD_DEBT
; DEBT 0x0285 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x02bb f1=02h f2=04h op=00 00 -> (2,0x1d9d) ADD_DEBT
; DEBT 0x0325 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0357 f1=02h f2=04h op=00 00 -> (2,0x1d9d) ADD_DEBT
@Op2_01c9$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x01c9
        CALL    FAR PTR @Op1_4106$qnv
        DB      056h,08Bh,076h,016h,066h,083h,07Eh,006h,000h,075h,014h,06Ah,014h; 0x01da
        CALL    FAR PTR @Op1_402a$qnv
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,074h,07Ah,0C4h,05Eh,006h; 0x01ec
        DB      026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,0A5h,01Dh,0C4h,05Eh,006h,026h,089h; 0x01fc
        DB      077h,00Eh,0C4h,05Eh,006h,026h,0C7h,047h,008h,0FFh,0FFh,0C4h,05Eh,006h,0B8h,0FFh; 0x020c
        DB      0FFh,026h,089h,047h,012h,0C4h,05Eh,006h,026h,089h,047h,010h,0C4h,05Eh,006h,066h; 0x021c
        DB      026h,0C7h,047h,004h,000h,000h,000h,000h,08Bh,0C6h,025h,0FFh,03Fh,050h,066h,06Ah; 0x022c
        DB      000h,0FFh,076h,014h,0FFh,076h,012h,0C4h,01Eh,010h,04Fh,026h,0FFh,01Fh,083h,0C4h; 0x023c
        DB      00Ah,0C4h,05Eh,006h,026h,089h,057h,00Ch,026h,089h,047h,00Ah,08Dh,046h,00Ah,08Ch; 0x024c
        DB      0D2h,0B9h,008h,000h; 0x025c
        CALL    FAR PTR @Op1_47eb$qnv
        DB      0FFh,076h,008h,0FFh,076h,006h,090h,00Eh,0E8h,02Ch,003h,083h,0C4h,00Ch,066h,036h; 0x0265
        DB      0FFh,006h,010h,000h,08Bh,056h,008h,08Bh,046h,006h,05Eh,01Fh,05Dh,04Dh,0CBh; 0x0275
@Op2_0284$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0284
        CALL    FAR PTR @Op1_4106$qnv
        DB      056h,08Bh,076h,00Eh,066h,083h,07Eh,006h,000h,075h,014h,06Ah,014h; 0x0295
        CALL    FAR PTR @Op1_402a$qnv
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,074h,05Fh,0C4h,05Eh,006h; 0x02a7
        DB      026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,0A5h,01Dh,0C4h,05Eh,006h,026h,089h; 0x02b7
        DB      077h,00Eh,0C4h,05Eh,006h,026h,0C7h,047h,008h,0FFh,0FFh,0C4h,05Eh,006h,0B8h,0FFh; 0x02c7
        DB      0FFh,026h,089h,047h,012h,0C4h,05Eh,006h,026h,089h,047h,010h,0C4h,05Eh,006h,066h; 0x02d7
        DB      026h,0C7h,047h,004h,000h,000h,000h,000h,08Bh,0C6h,025h,0FFh,03Fh,050h,066h,06Ah; 0x02e7
        DB      000h,0FFh,076h,00Ch,0FFh,076h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,01Fh,083h,0C4h; 0x02f7
        DB      00Ah,0C4h,05Eh,006h,026h,089h,057h,00Ch,026h,089h,047h,00Ah,066h,036h,0FFh,006h; 0x0307
        DB      010h,000h,08Bh,056h,008h,08Bh,046h,006h,05Eh,01Fh,05Dh,04Dh,0CBh; 0x0317
@Op2_0324$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0324
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,083h,07Eh,006h,000h,075h,014h,06Ah,014h; 0x0335
        CALL    FAR PTR @Op1_402a$qnv
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,074h,063h,0C4h,05Eh,006h; 0x0343
        DB      026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,0A5h,01Dh,0C4h,05Eh,00Ah,026h,08Bh; 0x0353
        DB      047h,00Eh,0C4h,05Eh,006h,026h,089h,047h,00Eh,0C4h,05Eh,006h,026h,0C7h,047h,008h; 0x0363
        DB      0FFh,0FFh,0C4h,05Eh,006h,0B8h,0FFh,0FFh,026h,089h,047h,012h,0C4h,05Eh,006h,026h; 0x0373
        DB      089h,047h,010h,0C4h,05Eh,006h,066h,026h,0C7h,047h,004h,000h,000h,000h,000h,0C4h; 0x0383
        DB      05Eh,00Ah,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh; 0x0393
        DB      05Fh,008h,083h,0C4h,004h,0C4h,05Eh,006h,026h,089h,057h,00Ch,026h,089h,047h,00Ah; 0x03a3
        DB      066h,036h,0FFh,006h,010h,000h,08Bh,056h,008h,08Bh,046h,006h,01Fh,05Dh,04Dh,0CBh; 0x03b3

SEG02C ENDS
        END
