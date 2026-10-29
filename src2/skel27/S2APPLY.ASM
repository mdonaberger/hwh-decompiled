; S2APPLY.ASM - MAIN16 seg-2 (ord 2) DB-verbatim cell [0x0d71,0x0ef8) = 391 B.
; Ticket 003-seg2-lane, run 20261023-2028, loop session 28.
; Method = the ord-56 twin law (T00E8A2D, 2026-10-22): target
; bytes verbatim, labels at exact offsets, far calls mnemonic
; (9a + 4 linker-supplied operand bytes, T0000E8-boot-proven),
; in-segment non-add OFFSET sites as DW OFFSET; DGROUP-IMM /
; st2-add / st5 PTR32 sites ride raw + tagged DEBT (G2 cutover).
; PROVIDERS (EXTRN demands):
; MINTS 092-mintall16 (fn=0, data=1; the 114-name carrier-vacate mint, iso-true):
;   @RecSeek$qnvt1t1usus@0x150 (iso-true 0002:0ec1)
        EXTRN   @Op1_4106$qnv:FAR
; PUBLICS (entry names + cross-ordinal/cross-cell demands):
        PUBLIC  @Op2_0d71$qnv,@Op2_0dba$qnv,@Op2_0e2f$qnv,@Op2_0ec1$qnv
; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG02C SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG02C
        PUBLIC  @RecSeek$qnvt1t1usus
; G2 RECORD DEBTS (raw bytes match the target image;
; records bind at the G2 cutover per the ord-56 twin law):
; DEBT 0x0d72 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0dbb f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0df4 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0e30 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0e68 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0e93 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0ec2 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
@Op2_0d71$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0d71
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,01Eh,0FFh,076h,01Ch,0FFh,076h,01Ah,0FFh,076h,018h,0FFh,076h,016h; 0x0d82
        DB      066h,0FFh,076h,012h,066h,0FFh,076h,00Eh,0FFh,076h,00Ch,0FFh,076h,00Ah,0C4h,05Eh; 0x0d92
        DB      006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,05Fh; 0x0da2
        DB      038h,083h,0C4h,01Ch,01Fh,05Dh,04Dh,0CBh; 0x0db2
@Op2_0dba$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0dba
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,012h,066h,0FFh,076h,00Eh,0FFh,076h,00Ch,0FFh,076h,00Ah,0C4h,05Eh; 0x0dcb
        DB      006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,05Fh; 0x0ddb
        DB      03Ch,083h,0C4h,010h,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh; 0x0deb
        DB      08Eh,0D8h,033h,0C0h; 0x0dfb
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,014h,066h,0FFh,076h,010h,0FFh,076h,00Eh,0FFh,076h,00Ch,0FFh,076h; 0x0e04
        DB      00Ah,0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh; 0x0e14
        DB      026h,0FFh,05Fh,040h,083h,0C4h,012h,01Fh,05Dh,04Dh,0CBh; 0x0e24
@Op2_0e2f$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0e2f
        CALL    FAR PTR @Op1_4106$qnv
        DB      0FFh,076h,012h,0FFh,076h,010h,0FFh,076h,00Eh,066h,0FFh,076h,00Ah,0C4h,05Eh,006h; 0x0e40
        DB      026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,05Fh,044h; 0x0e50
        DB      083h,0C4h,00Eh,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh; 0x0e60
        DB      0D8h,033h,0C0h; 0x0e70
        CALL    FAR PTR @Op1_4106$qnv
        DB      0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h; 0x0e78
        DB      0FFh,05Fh,050h,083h,0C4h,004h,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh; 0x0e88
        DB      0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0e98
        CALL    FAR PTR @Op1_4106$qnv
        DB      08Ah,046h,00Ah,050h,0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h; 0x0ea3
        DB      01Eh,010h,04Fh,026h,0FFh,05Fh,054h,083h,0C4h,006h,01Fh,05Dh,04Dh,0CBh; 0x0eb3
@Op2_0ec1$qnv:
@RecSeek$qnvt1t1usus:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0ec1
        CALL    FAR PTR @Op1_4106$qnv
        DB      0FFh,076h,010h,0FFh,076h,00Eh,0FFh,076h,00Ch,0FFh,076h,00Ah,0C4h,05Eh,006h,026h; 0x0ed2
        DB      0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,05Fh,058h,083h; 0x0ee2
        DB      0C4h,00Ch,01Fh,05Dh,04Dh,0CBh; 0x0ef2

SEG02C ENDS
        END
