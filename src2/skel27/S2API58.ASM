; S2API58.ASM - MAIN16 seg-2 (ord 2) DB-verbatim cell [0x0ef8,0x10f9) = 513 B.
; Ticket 003-seg2-lane, run 20261023-2028, loop session 28.
; Method = the ord-56 twin law (T00E8A2D, 2026-10-22): target
; bytes verbatim, labels at exact offsets, far calls mnemonic
; (9a + 4 linker-supplied operand bytes, T0000E8-boot-proven),
; in-segment non-add OFFSET sites as DW OFFSET; DGROUP-IMM /
; st2-add / st5 PTR32 sites ride raw + tagged DEBT (G2 cutover).
; PROVIDERS (EXTRN demands):
; MINTS 092-mintall16 (fn=1, data=0; the 114-name carrier-vacate mint, iso-true):
;   @Op2_0ef8$qnvulul@0x0 (iso-true 0002:0ef8)
        EXTRN   @Op1_4106$qnv:FAR
; PUBLICS (entry names + cross-ordinal/cross-cell demands):
        PUBLIC  @Op2_0ef8$qnv,@Op2_0f5e$qnv,@Op2_100d$qnv,@Op2_103c$qnv
        PUBLIC  @Op2_109d$qnv
; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG02C SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG02C
        PUBLIC  @Op2_0ef8$qnvulul
; G2 RECORD DEBTS (raw bytes match the target image;
; records bind at the G2 cutover per the ord-56 twin law):
; DEBT 0x0ef9 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0f2c f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0f5f f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0f8d f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0fb8 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x0fe3 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x100e f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x103d f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x106c f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x109e f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x10ca f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
@Op2_0ef8$qnv:
@Op2_0ef8$qnvulul:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0ef8
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,00Eh,066h,0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h; 0x0f09
        DB      0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,05Fh,05Ch,083h,0C4h,00Ch,01Fh,05Dh; 0x0f19
        DB      04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0f29
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,00Eh,066h,0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h; 0x0f3c
        DB      0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,05Fh,060h,083h,0C4h,00Ch,01Fh,05Dh; 0x0f4c
        DB      04Dh,0CBh; 0x0f5c
@Op2_0f5e$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0f5e
        CALL    FAR PTR @Op1_4106$qnv
        DB      0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh; 0x0f6f
        DB      010h,04Fh,026h,0FFh,05Fh,064h,083h,0C4h,006h,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh; 0x0f7f
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0f8f
        CALL    FAR PTR @Op1_4106$qnv
        DB      0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h; 0x0f9d
        DB      0FFh,05Fh,068h,083h,0C4h,004h,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh; 0x0fad
        DB      0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0fbd
        CALL    FAR PTR @Op1_4106$qnv
        DB      0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h; 0x0fc8
        DB      0FFh,05Fh,06Ch,083h,0C4h,004h,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh; 0x0fd8
        DB      0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0fe8
        CALL    FAR PTR @Op1_4106$qnv
        DB      0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h; 0x0ff3
        DB      0FFh,05Fh,070h,083h,0C4h,004h,01Fh,05Dh,04Dh,0CBh; 0x1003
@Op2_100d$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x100d
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h; 0x101e
        DB      01Eh,010h,04Fh,026h,0FFh,05Fh,074h,083h,0C4h,008h,01Fh,05Dh,04Dh,0CBh; 0x102e
@Op2_103c$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x103c
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h; 0x104d
        DB      01Eh,010h,04Fh,026h,0FFh,05Fh,078h,083h,0C4h,008h,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh; 0x105d
        DB      0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x106d
        CALL    FAR PTR @Op1_4106$qnv
        DB      0FFh,076h,00Eh,066h,0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh; 0x107c
        DB      077h,00Ah,0C4h,01Eh,010h,04Fh,026h,0FFh,05Fh,07Ch,083h,0C4h,00Ah,01Fh,05Dh,04Dh; 0x108c
        DB      0CBh; 0x109c
@Op2_109d$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x109d
        CALL    FAR PTR @Op1_4106$qnv
        DB      0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h,01Eh,010h,04Fh,026h; 0x10ae
        DB      0FFh,09Fh,080h,000h,083h,0C4h,004h,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h; 0x10be
        DB      08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x10ce
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h,00Ch,026h,0FFh,077h,00Ah,0C4h; 0x10da
        DB      01Eh,010h,04Fh,026h,0FFh,09Fh,084h,000h,083h,0C4h,008h,01Fh,05Dh,04Dh,0CBh; 0x10ea

SEG02C ENDS
        END
