; O3_0000.ASM - MAIN16.DLL ord-3 cell [0x0000,0x022d) = 557 B (seg 3 gid 0x1010, module_utility api band).
; Ticket 003-wave-w1a, run 20261023-2124, loop session 29, lane WaveW1a.
; Method = the S2*/O48* DB-verbatim law: target bytes verbatim,
; labels at exact offsets, cross-seg st3 far calls/pointers
; mnemonic where a measured provider public exists (L9: the
; target image keeps the ff ff 00 00 placeholders; T0000E8-
; boot-proven form), imports via IMPORT.LIB names, self non-add
; OFFSET sites as DB 0FFh,0FFh + parked SELF2_DEBT (DW OFFSET L0000
; FOLDS: TASM constant-folds same-segment offset-0 refs to 00 00
; with no FIXUPP - boot-proven 23:26); DGROUP-IMM / st2-add /
; st5 PTR32 / providerless st3 ride raw + tagged DEBT (G2 ledger).
; PROVIDERS (EXTRN demands):
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op1_48a6$qnv:FAR
        EXTRN   MESSAGEBOX:FAR
        EXTRN   @Op1_3fbe$qnv:FAR
        EXTRN   @Op55_006a$qnv:FAR
        EXTRN   @Op55_01c2$qnv:FAR
; PUBLICS (cross-ordinal inbound demand only):
        PUBLIC  @Op3_0187$qnv,@Op3_01e9$qnv
; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG03C SEGMENT WORD PUBLIC 'CODE'
; MINTS T9 (boot-33 tranche, lane Tq9): @Op3_0000$qnv
; (zero image bytes; header-list PUBLIC - the 028 sec-1 law).
        PUBLIC  @Op3_0000$qnv
        ASSUME  cs:SEG03C
; G2 RECORD DEBTS (raw bytes match the target image;
; records bind at the G2 cutover per the ord-56 twin law):
@Op3_0000$qnv  LABEL   BYTE
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x0000
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x000c st3@ (1,0x4106) EMITTED
        DB      090h,00Eh,0E8h,05Dh,000h ; 0x0011
        CALL    FAR PTR @Op1_48a6$qnv                       ; 0x0016 st3@ (1,0x48a6) EMITTED
        DB      01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x001b
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x002b st3@ (1,0x4106) EMITTED
        DB      01Eh,068h,08Ah,000h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,058h,005h,083h,0C4h,004h ; 0x0030
        CALL    FAR PTR @Op1_48a6$qnv                       ; 0x0040 st3@ (1,0x48a6) EMITTED
        DB      01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x0045
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0055 st3@ (1,0x4106) EMITTED
        DB      01Eh,068h,096h,000h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,058h,005h,083h,0C4h,004h ; 0x005a
        CALL    FAR PTR @Op1_48a6$qnv                       ; 0x006a st3@ (1,0x48a6) EMITTED
        DB      01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x006f
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x007f st3@ (1,0x4106) EMITTED
        DB      066h,083h,03Eh,014h,04Fh,000h,074h,05Dh,01Eh,068h,0B3h,000h,06Ah,036h,01Eh,068h ; 0x0084
        DB      0A1h,000h,0FFh,036h,016h,04Fh,0FFh,036h,014h,04Fh,0C4h,01Eh,00Ch,04Fh,026h,0FFh ; 0x0094
        DB      09Fh,0B0h,005h,083h,0C4h,00Eh,066h,0C7h,006h,014h,04Fh,000h,000h,000h,000h,06Ah ; 0x00a4
        DB      000h,01Eh,068h,0BAh,000h,01Eh,068h,0C9h,000h,06Ah,010h ; 0x00b4
        CALL    FAR PTR MESSAGEBOX                       ; 0x00bf st3@ (2,0x0001) IMPORT EMITTED
        DB      01Eh,068h,0EAh,000h,06Ah,040h,01Eh,068h,0D8h,000h,066h,068h,000h,008h,000h,000h ; 0x00c4
        DB      0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,0A8h,005h,083h,0C4h,00Eh,089h,016h,016h,04Fh ; 0x00d4
        DB      0A3h,014h,04Fh,0EBh,010h,01Eh,068h,0F1h,000h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh ; 0x00e4
        DB      058h,005h,083h,0C4h,004h,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh ; 0x00f4
        DB      01Eh,08Eh,0D8h,033h,0C0h ; 0x0104
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0109 st3@ (1,0x4106) EMITTED
        DB      066h,083h,03Eh,014h,04Fh,000h,074h,05Dh,01Eh,068h,02Ch,001h,06Ah,04Ah,01Eh,068h ; 0x010e
        DB      01Ah,001h,0FFh,036h,016h,04Fh,0FFh,036h,014h,04Fh,0C4h,01Eh,00Ch,04Fh,026h,0FFh ; 0x011e
        DB      09Fh,0B0h,005h,083h,0C4h,00Eh,066h,0C7h,006h,014h,04Fh,000h,000h,000h,000h,06Ah ; 0x012e
        DB      000h,01Eh,068h,033h,001h,01Eh,068h,042h,001h,06Ah,010h ; 0x013e
        CALL    FAR PTR MESSAGEBOX                       ; 0x0149 st3@ (2,0x0001) IMPORT EMITTED
        DB      01Eh,068h,063h,001h,06Ah,054h,01Eh,068h,051h,001h,066h,068h,000h,008h,000h,000h ; 0x014e
        DB      0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,0A8h,005h,083h,0C4h,00Eh,089h,016h,016h,04Fh ; 0x015e
        DB      0A3h,014h,04Fh,0EBh,010h,01Eh,068h,06Ah,001h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh ; 0x016e
        DB      058h,005h,083h,0C4h,004h,01Fh,05Dh,04Dh,0CBh ; 0x017e
@Op3_0187$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x0187
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0193 st3@ (1,0x4106) EMITTED
        DB 01eh, 068h, 0a5h, 001h, 06ah, 060h, 01eh, 068h, 093h, 001h, 066h, 068h, 000h, 008h, 000h, 000h; 0x0198
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0a8h, 005h, 083h, 0c4h, 00eh, 089h, 016h, 016h, 04fh; 0x01a8
        DB 0a3h, 014h, 04fh, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh                                ; 0x01b8 | st2@ (3,0x0000) 
        CALL   FAR PTR @Op1_3fbe$qnv                                                           ; 0x01c1 st3@ (1,0x3fbe) EMITTED
        DB 083h, 0c4h, 004h, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh                                ; 0x01c6 | st2@ (3,0x0000) 
        CALL   FAR PTR @Op55_01c2$qnv                                                          ; 0x01cf st3@ (55,0x1c2) EMITTED
        DB 083h, 0c4h, 004h, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh                                ; 0x01d4 | st2@ (3,0x0000) 
        CALL   FAR PTR @Op55_006a$qnv                                                          ; 0x01dd st3@ (55,0x6a) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh                                            ; 0x01e2
@Op3_01e9$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x01e9
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x01f5 st3@ (1,0x4106) EMITTED
        DB      066h,083h,03Eh,014h,04Fh,000h,074h,027h,01Eh,068h,0BEh,001h,06Ah,073h,01Eh,068h ; 0x01fa
        DB      0ACh,001h,0FFh,036h,016h,04Fh,0FFh,036h,014h,04Fh,0C4h,01Eh,00Ch,04Fh,026h,0FFh ; 0x020a
        DB      09Fh,0B0h,005h,083h,0C4h,00Eh,066h,0C7h,006h,014h,04Fh,000h,000h,000h,000h,01Fh ; 0x021a
        DB      05Dh,04Dh,0CBh ; 0x022a

SEG03C ENDS
        END
