; S2AP88C.ASM - MAIN16 seg-2 (ord 2) DB-verbatim cell [0x10f9,0x11d5) = 220 B.
; Ticket 003-seg2-lane, run 20261023-2028, loop session 28.
; Method = the ord-56 twin law (T00E8A2D, 2026-10-22): target
; bytes verbatim, labels at exact offsets, far calls mnemonic
; (9a + 4 linker-supplied operand bytes, T0000E8-boot-proven),
; in-segment non-add OFFSET sites as DW OFFSET; DGROUP-IMM /
; st2-add / st5 PTR32 sites ride raw + tagged DEBT (G2 cutover).
; PROVIDERS (EXTRN demands):
; MINTS 092-mintall16 (fn=1, data=1; the 114-name carrier-vacate mint, iso-true):
;   @Op2_10f9$qnvt1ul@0x0 (iso-true 0002:10f9)
;   @RecFind$qnususululul@0x6c (iso-true 0002:1165)
        EXTRN   @Op1_4106$qnv:FAR
; PUBLICS (entry names + cross-ordinal/cross-cell demands):
        PUBLIC  @Op2_10f9$qnv,@Op2_112f$qnv,@Op2_1165$qnv,@Op2_119e$qnv
; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG02C SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG02C
        PUBLIC  @Op2_10f9$qnvt1ul
        PUBLIC  @RecFind$qnususululul
; G2 RECORD DEBTS (raw bytes match the target image;
; records bind at the G2 cutover per the ord-56 twin law):
; DEBT 0x10fa f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x1130 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x1166 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x119f f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
@Op2_10f9$qnv:
@Op2_10f9$qnvt1ul:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x10f9
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,00Eh,0FFh,076h,00Ch,0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h; 0x110a
        DB      00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,09Fh,088h,000h,083h,0C4h; 0x111a
        DB      00Ch,01Fh,05Dh,04Dh,0CBh; 0x112a
@Op2_112f$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x112f
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,00Eh,0FFh,076h,00Ch,0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h; 0x1140
        DB      00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,09Fh,08Ch,000h,083h,0C4h; 0x1150
        DB      00Ch,01Fh,05Dh,04Dh,0CBh; 0x1160
@Op2_1165$qnv:
@RecFind$qnususululul:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1165
        CALL    FAR PTR @Op1_4106$qnv
        DB      0FFh,076h,014h,0FFh,076h,012h,0FFh,076h,00Eh,066h,0FFh,076h,00Ah,0C4h,05Eh,006h; 0x1176
        DB      026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,09Fh,090h; 0x1186
        DB      000h,083h,0C4h,00Eh,01Fh,05Dh,04Dh,0CBh; 0x1196
@Op2_119e$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x119e
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,012h,066h,0FFh,076h,00Eh,0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh; 0x11af
        DB      077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,09Fh,094h,000h,083h; 0x11bf
        DB      0C4h,00Eh,01Fh,05Dh,04Dh,0CBh; 0x11cf

SEG02C ENDS
        END
