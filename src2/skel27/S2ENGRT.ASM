; S2ENGRT.ASM - MAIN16 seg-2 (ord 2) DB-verbatim cell [0x0b88,0x0d71) = 489 B.
; Ticket 003-seg2-lane, run 20261023-2028, loop session 28.
; Method = the ord-56 twin law (T00E8A2D, 2026-10-22): target
; bytes verbatim, labels at exact offsets, far calls mnemonic
; (9a + 4 linker-supplied operand bytes, T0000E8-boot-proven),
; in-segment non-add OFFSET sites as DW OFFSET; DGROUP-IMM /
; st2-add / st5 PTR32 sites ride raw + tagged DEBT (G2 cutover).
; PROVIDERS (EXTRN demands):
; MINTS 092-mintall16 (fn=0, data=2; the 114-name carrier-vacate mint, iso-true):
;   @strlen2$qnc@0x0 (iso-true 0002:0b88)
;   @RecRead$qnusust1ululululul@0x56 (iso-true 0002:0bde)
        EXTRN   @Op1_4106$qnv:FAR
; PUBLICS (entry names + cross-ordinal/cross-cell demands):
        PUBLIC  @Op2_0b88$qnv,@Op2_0bb3$qnv,@Op2_0bde$qnv,@Op2_0cc9$qnv
        PUBLIC  @Op2_0d05$qnv,@Op2_0d38$qnv
; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG02C SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG02C
        PUBLIC  @strlen2$qnc
        PUBLIC  @RecRead$qnusust1ululululul
; G2 RECORD DEBTS (raw bytes match the target image;
; records bind at the G2 cutover per the ord-56 twin law):
; DEBT 0x0b89 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0bb4 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0bdf f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0c28 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0c5c f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0c97 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0cca f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0d06 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0d39 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
@Op2_0b88$qnv:
@strlen2$qnc:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0b88
        CALL    FAR PTR @Op1_4106$qnv
        DB      0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h; 0x0b99
        DB      0FFh,05Fh,01Ch,083h,0C4h,004h,01Fh,05Dh,04Dh,0CBh; 0x0ba9
@Op2_0bb3$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0bb3
        CALL    FAR PTR @Op1_4106$qnv
        DB      0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h; 0x0bc4
        DB      0FFh,05Fh,020h,083h,0C4h,004h,01Fh,05Dh,04Dh,0CBh; 0x0bd4
@Op2_0bde$qnv:
@RecRead$qnusust1ululululul:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0bde
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,01Eh,0FFh,076h,01Ch,0FFh,076h,01Ah,0FFh,076h,018h,0FFh,076h,016h; 0x0bef
        DB      066h,0FFh,076h,012h,066h,0FFh,076h,00Eh,0FFh,076h,00Ch,0FFh,076h,00Ah,0C4h,05Eh; 0x0bff
        DB      006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,05Fh; 0x0c0f
        DB      024h,083h,0C4h,01Ch,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh; 0x0c1f
        DB      08Eh,0D8h,033h,0C0h; 0x0c2f
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,00Eh,066h,0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h; 0x0c38
        DB      0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,05Fh,028h,083h,0C4h,00Ch,099h,01Fh; 0x0c48
        DB      05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0c58
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,00Eh,0C4h,05Eh,00Ah,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0FFh; 0x0c6c
        DB      076h,008h,0FFh,076h,006h,0C4h,01Eh,010h,04Fh,026h,0FFh,05Fh,02Ch,083h,0C4h,00Ch; 0x0c7c
        DB      08Bh,056h,008h,08Bh,046h,006h,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh; 0x0c8c
        DB      0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0c9c
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,00Eh,066h,0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h; 0x0ca7
        DB      0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,05Fh,030h,083h,0C4h,00Ch,01Fh,05Dh; 0x0cb7
        DB      04Dh,0CBh; 0x0cc7
@Op2_0cc9$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0cc9
        CALL    FAR PTR @Op1_4106$qnv
        DB      08Ah,046h,014h,050h,0FFh,076h,012h,0FFh,076h,010h,0FFh,076h,00Eh,066h,0FFh,076h; 0x0cda
        DB      00Ah,0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh; 0x0cea
        DB      026h,0FFh,05Fh,034h,083h,0C4h,010h,01Fh,05Dh,04Dh,0CBh; 0x0cfa
@Op2_0d05$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0d05
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,00Eh,066h,0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h; 0x0d16
        DB      0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,05Fh,048h,083h,0C4h,00Ch,01Fh,05Dh; 0x0d26
        DB      04Dh,0CBh; 0x0d36
@Op2_0d38$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0d38
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,012h,066h,0FFh,076h,00Eh,0FFh,076h,00Ch,0FFh,076h,00Ah,0C4h,05Eh; 0x0d49
        DB      006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,05Fh; 0x0d59
        DB      04Ch,083h,0C4h,010h,01Fh,05Dh,04Dh,0CBh; 0x0d69

SEG02C ENDS
        END
