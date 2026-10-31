; S2APIC.ASM - MAIN16 seg-2 (ord 2) DB-verbatim cell [0x03c3,0x0548) = 389 B.
; Ticket 003-seg2-lane, run 20261023-2028, loop session 28.
; Method = the ord-56 twin law (T00E8A2D, 2026-10-22): target
; bytes verbatim, labels at exact offsets, far calls mnemonic
; (9a + 4 linker-supplied operand bytes, T0000E8-boot-proven),
; in-segment non-add OFFSET sites as DW OFFSET; DGROUP-IMM /
; st2-add / st5 PTR32 sites ride raw + tagged DEBT (G2 cutover).
; PROVIDERS (EXTRN demands):
        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
; PUBLICS (entry names + cross-ordinal/cross-cell demands):
        PUBLIC  @Op2_03c3$qnv,@Op2_046d$qnv
; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG02C SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG02C
; G2 RECORD DEBTS (raw bytes match the target image;
; records bind at the G2 cutover per the ord-56 twin law):
; DEBT 0x03c4 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x03f6 f1=02h f2=04h op=00 00 -> (2,0x1d9d) ADD_DEBT
; DEBT 0x046e f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0498 f1=02h f2=04h op=00 00 -> (2,0x1d9d) ADD_DEBT
@Op2_03c3$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x03c3
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,083h,07Eh,006h,000h,075h,014h,06Ah,014h; 0x03d4
        CALL    FAR PTR @Op1_402a$qnv
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,074h,06Eh,0C4h,05Eh,006h; 0x03e2
        DB      026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,0A5h,01Dh,0C4h,05Eh,006h,026h,0C7h; 0x03f2
        DB      047h,00Eh,000h,000h,0C4h,05Eh,006h,0B8h,0FFh,0FFh,026h,089h,047h,012h,0C4h,05Eh; 0x0402
        DB      006h,026h,089h,047h,010h,0C4h,05Eh,006h,066h,08Bh,046h,00Ah,066h,026h,089h,047h; 0x0412
        DB      004h,0C4h,05Eh,006h,026h,0FFh,077h,006h,026h,0FFh,077h,004h,0C4h,01Eh,00Ch,04Fh; 0x0422
        DB      026h,0FFh,05Fh,078h,083h,0C4h,004h,0C4h,05Eh,006h,026h,089h,047h,008h,0C4h,05Eh; 0x0432
        DB      006h,026h,0FFh,077h,008h,0C4h,01Eh,010h,04Fh,026h,0FFh,05Fh,010h,083h,0C4h,002h; 0x0442
        DB      0C4h,05Eh,006h,026h,089h,057h,00Ch,026h,089h,047h,00Ah,066h,036h,0FFh,006h,010h; 0x0452
        DB      000h,08Bh,056h,008h,08Bh,046h,006h,01Fh,05Dh,04Dh,0CBh; 0x0462
@Op2_046d$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x046d
        CALL    FAR PTR @Op1_4106$qnv
        DB      056h,08Bh,076h,00Ah,066h,036h,0FFh,00Eh,010h,000h,066h,083h,07Eh,006h,000h,00Fh; 0x047e
        DB      084h,0B2h,000h,0C4h,05Eh,006h,026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,0A5h; 0x048e
        DB      01Dh,0C4h,05Eh,006h,026h,083h,07Fh,008h,0FFh,074h,02Bh,0C4h,05Eh,006h,026h,0FFh; 0x049e
        DB      077h,006h,026h,0FFh,077h,004h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,05Fh,008h,083h,0C4h; 0x04ae
        DB      004h,0C4h,05Eh,006h,026h,0FFh,077h,008h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,0E0h; 0x04be
        DB      000h,083h,0C4h,002h,0EBh,021h,0C4h,05Eh,006h,066h,026h,083h,07Fh,00Ah,000h,074h; 0x04ce
        DB      016h,0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh; 0x04de
        DB      026h,0FFh,05Fh,004h,083h,0C4h,004h,0C4h,05Eh,006h,026h,083h,07Fh,010h,0FFh,074h; 0x04ee
        DB      013h,0C4h,05Eh,006h,026h,0FFh,077h,010h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,000h; 0x04fe
        DB      002h,083h,0C4h,002h,0C4h,05Eh,006h,026h,083h,07Fh,012h,0FFh,074h,013h,0C4h,05Eh; 0x050e
        DB      006h,026h,0FFh,077h,012h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,000h,002h,083h,0C4h; 0x051e
        DB      002h,0F7h,0C6h,001h,000h,074h,00Eh,0FFh,076h,008h,0FFh,076h,006h; 0x052e
        CALL    FAR PTR @Op1_3f8a$qnv
        DB      083h,0C4h,004h,05Eh,01Fh,05Dh,04Dh,0CBh; 0x0540

SEG02C ENDS
        END
