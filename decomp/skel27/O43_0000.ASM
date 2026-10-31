; O43_0000.ASM - MAIN16.DLL ord-43 cell [0x0000,0x0aca) = 2762 B (seg 43 gid 0x1150, scene_manager band).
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
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR
        EXTRN   @Op2_119e$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op51_1be4$qulnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op18_0039$qnv:FAR
        EXTRN   @Op18_0315$qnv:FAR
        EXTRN   @Op34_10a6$qnv:FAR
        EXTRN   @Op45_047c$qnv:FAR
        EXTRN   @Op45_0536$qnv:FAR
        EXTRN   @Op45_0961$qnv:FAR
        EXTRN   @Op45_0982$qnv:FAR
        EXTRN   @Op45_09a8$qnv:FAR
        EXTRN   @Op45_09ce$qnv:FAR
        EXTRN   @Op45_09f7$qnv:FAR
; PUBLICS (cross-ordinal inbound demand only):
        PUBLIC  @Op43_0362$qnv,@Op43_03c4$qnv,@Op43_045b$qnv,@Op43_04ed$qnv
        PUBLIC  @Op43_057f$qnv,@Op43_0611$qnv,@Op43_071a$qnv,@Op43_07bc$qnv
        PUBLIC  @Op43_08ce$qnv,@Op43_091e$qnv,@Op43_0994$qnv
; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG43C SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG43C
; MINTS T8 (boot-32 tranche, lane Tq8): @Op43_0000$qnv
; (zero image bytes; header-list PUBLIC - the 028 sec-1 law).
        PUBLIC  @Op43_0000$qnv
; G2 RECORD DEBTS (raw bytes match the target image;
; records bind at the G2 cutover per the ord-56 twin law):
@Op43_0000$qnv  LABEL   BYTE
        DB      0FFh,0FFh,000h,000h,004h,000h,0EEh,0FFh,000h,000h,000h,000h,000h,000h,0FFh,0FFh ; 0x0000 | st3@ (4,0x2908) PROV_DEBT
        DB      000h,000h,094h,000h,006h,000h,000h,000h,000h,000h,000h,000h,0FFh,0FFh,000h,000h ; 0x0010
        DB      0B4h,000h,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0D0h,0FFh ; 0x0020
        DB      000h,000h,005h,000h,000h,000h,0FFh,0FFh,006h,000h,005h,000h,004h,000h,0FFh,0FFh ; 0x0030
        DB      00Eh,000h,005h,000h,004h,000h,0FFh,0FFh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh ; 0x0040
        DB      08Eh,0D8h,0B8h,02Eh,000h ; 0x0050
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0055 st3@ (1,0x4106) EMITTED
        DB      0B8h ; 0x005a
        DB      0FFh,0FFh                           ; 0x005b | st2@ (43,0x0000) SELF2_DEBT (parked; DW OFFSET L0000 folds to 00 00)
        DB      0BBh,0FFh,0FFh ; 0x005d
        CALL    FAR PTR @Op55_0000$qnv                       ; 0x0060 st3@ (55,0x0000) EMITTED
        DB      0C7h,046h,0DCh,006h,000h,0FFh,076h,00Ch,0FFh,076h,00Ah,016h,08Dh,046h,0EEh,050h ; 0x0065
        CALL    FAR PTR @Op34_0fa8$qnv                       ; 0x0075 st3@ (34,0x0fa8) EMITTED
        DB      083h,0C4h,008h,0C7h,046h,0DCh,00Eh,000h,0FFh,076h,010h,0FFh,076h,00Eh,016h,08Dh ; 0x007a
        DB      046h,0EEh,050h ; 0x008a
        CALL    FAR PTR @Op34_1486$qnv                       ; 0x008d st3@ (34,0x1486) EMITTED
        DB      083h,0C4h,008h,052h,050h,0FFh,076h,008h,0FFh,076h,006h ; 0x0092
        CALL    FAR PTR @Op34_0fa8$qnv                       ; 0x009d st3@ (34,0x0fa8) EMITTED
        DB      083h,0C4h,008h,08Bh,056h,008h,08Bh,046h,006h,0C7h,046h,0DCh,016h,000h,052h,050h ; 0x00a2
        DB      06Ah,002h,016h,08Dh,046h,0EEh,050h ; 0x00b2
        CALL    FAR PTR @Op34_0f3c$qnv                       ; 0x00b9 st3@ (34,0x0f3c) EMITTED
        DB      083h,0C4h,006h,0C7h,046h,0DCh,00Eh,000h,083h,046h,0EAh,004h,083h,056h,0ECh,000h ; 0x00be
        DB      08Bh,046h,0D0h,036h,0A3h,014h,000h,058h,05Ah,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh ; 0x00ce
        DB      0FFh,0FFh,000h,000h,004h,000h,0EEh,0FFh,000h,000h,0FFh,0FFh,000h,000h,094h,000h ; 0x00de | st3@ (4,0x2908) PROV_DEBT
        DB      006h,000h,000h,000h,000h,000h,000h,000h,0FFh,0FFh,000h,000h,0B4h,000h,006h,000h ; 0x00ee
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0D0h,0FFh,000h,000h,005h,000h ; 0x00fe
        DB      000h,000h,0FFh,0FFh,006h,000h,005h,000h,004h,000h,0FFh,0FFh,0B8h,0FFh,0FFh,045h ; 0x010e
        DB      055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,02Eh,000h ; 0x011e
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0127 st3@ (1,0x4106) EMITTED
        DB      0B8h ; 0x012c
        DB      0FFh,0FFh                           ; 0x012d | st2@ (43,0x0000) SELF2_DEBT (parked; DW OFFSET L0000 folds to 00 00)
        DB      0BBh,0FFh,0FFh ; 0x012f
        CALL    FAR PTR @Op55_0000$qnv                       ; 0x0132 st3@ (55,0x0000) EMITTED
        DB      0C7h,046h,0DCh,006h,000h,0FFh,076h,010h,0FFh,076h,00Eh,0FFh,076h,00Ch,0FFh,076h ; 0x0137
        DB      00Ah,016h,08Dh,046h,0EEh,050h ; 0x0147
        CALL    FAR PTR @Op34_0e42$qnv                       ; 0x014d st3@ (34,0x0e42) EMITTED
        DB      083h,0C4h,008h,052h,050h,0FFh,076h,008h,0FFh,076h,006h,00Eh,0E8h,0E7h,0FEh,083h ; 0x0152
        DB      0C4h,00Ch,08Bh,056h,008h,08Bh,046h,006h,0C7h,046h,0DCh,00Eh,000h,052h,050h,06Ah ; 0x0162
        DB      002h,016h,08Dh,046h,0EEh,050h ; 0x0172
        CALL    FAR PTR @Op34_0f3c$qnv                       ; 0x0178 st3@ (34,0x0f3c) EMITTED
        DB      083h,0C4h,006h,0C7h,046h,0DCh,006h,000h,083h,046h,0EAh,004h,083h,056h,0ECh,000h ; 0x017d
        DB      08Bh,046h,0D0h,036h,0A3h,014h,000h,058h,05Ah,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh ; 0x018d
        DB      0FFh,0FFh,000h,000h,004h,000h,0EEh,0FFh,000h,000h,0FFh,0FFh,000h,000h,094h,000h ; 0x019d | st3@ (4,0x2908) PROV_DEBT
        DB      006h,000h,000h,000h,000h,000h,000h,000h,0FFh,0FFh,000h,000h,0B4h,000h,006h,000h ; 0x01ad
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0D0h,0FFh,000h,000h,005h,000h ; 0x01bd
        DB      000h,000h,0FFh,0FFh,006h,000h,005h,000h,004h,000h,0FFh,0FFh,0B8h,0FFh,0FFh,045h ; 0x01cd
        DB      055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,02Eh,000h ; 0x01dd
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x01e6 st3@ (1,0x4106) EMITTED
        DB      0B8h ; 0x01eb
        DB      0FFh,0FFh                           ; 0x01ec | st2@ (43,0x0000) SELF2_DEBT (parked; DW OFFSET L0000 folds to 00 00)
        DB      0BBh,0FFh,0FFh ; 0x01ee
        CALL    FAR PTR @Op55_0000$qnv                       ; 0x01f1 st3@ (55,0x0000) EMITTED
        DB      0C7h,046h,0DCh,006h,000h,0FFh,076h,010h,0FFh,076h,00Eh,016h,08Dh,046h,0EEh,050h ; 0x01f6
        CALL    FAR PTR @Op34_0e42$qnv                       ; 0x0206 st3@ (34,0x0e42) EMITTED
        DB      083h,0C4h,008h,052h,050h,0FFh,076h,00Ch,0FFh,076h,00Ah,0FFh,076h,008h,0FFh,076h ; 0x020b
        DB      006h,00Eh,0E8h,028h,0FEh,083h,0C4h,00Ch,08Bh,056h,008h,08Bh,046h,006h,0C7h,046h ; 0x021b
        DB      0DCh,00Eh,000h,052h,050h,06Ah,002h,016h,08Dh,046h,0EEh,050h ; 0x022b
        CALL    FAR PTR @Op34_0f3c$qnv                       ; 0x0237 st3@ (34,0x0f3c) EMITTED
        DB      083h,0C4h,006h,0C7h,046h,0DCh,006h,000h,083h,046h,0EAh,004h,083h,056h,0ECh,000h ; 0x023c
        DB      08Bh,046h,0D0h,036h,0A3h,014h,000h,058h,05Ah,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh ; 0x024c
        DB      0FFh,0FFh,000h,000h,08Fh,040h,0FAh,0FFh,000h,000h,000h,000h,000h,000h,000h,000h ; 0x025c | st3@ (8,0x1c0e) PROV_DEBT
        DB      000h,000h,0DCh,0FFh,000h,000h,005h,000h,000h,000h,0FFh,0FFh,006h,000h,005h,000h ; 0x026c
        DB      000h,000h,0FFh,0FFh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,02Eh ; 0x027c
        DB      000h ; 0x028c
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x028d st3@ (1,0x4106) EMITTED
        DB      0B8h ; 0x0292
        DB      0FFh,0FFh                           ; 0x0293 | st2@ (43,0x0000) SELF2_DEBT (parked; DW OFFSET L0000 folds to 00 00)
        DB      0BBh,0FFh,0FFh ; 0x0295
        CALL    FAR PTR @Op55_0000$qnv                       ; 0x0298 st3@ (55,0x0000) EMITTED
        DB      066h,06Ah,0FFh,066h,06Ah,000h,066h,06Ah,007h,0C4h,05Eh,006h,026h,0FFh,077h,068h ; 0x029d
        DB      026h,0FFh,077h,066h ; 0x02ad
        CALL    FAR PTR @Op2_119e$qnv                       ; 0x02b1 st3@ (2,0x119e) EMITTED
        DB      083h,0C4h,010h,089h,056h,0D6h,089h,046h,0D4h,0FFh,076h,0D6h,0FFh,076h,0D4h,0C4h ; 0x02b6
        DB      05Eh,0D4h,026h,0C4h,01Fh,026h,0FFh,05Fh,004h,083h,0C4h,004h,089h,056h,0D2h,089h ; 0x02c6
        DB      046h,0D0h,066h,083h,07Eh,0D0h,000h,074h,019h,0FFh,076h,0D6h,0FFh,076h,0D4h,0C4h ; 0x02d6
        DB      05Eh,0D4h,026h,0C4h,01Fh,026h,0FFh,05Fh,010h,083h,0C4h,004h,089h,056h,0DAh,089h ; 0x02e6
        DB      046h,0D8h,0C4h,05Eh,006h,08Bh,046h,0D8h,048h,026h,089h,047h,064h,066h,08Bh,046h ; 0x02f6
        DB      0D4h,066h,089h,046h,0FAh,066h,083h,07Eh,0FAh,000h,074h,03Ah,06Ah,000h,0FFh,076h ; 0x0306
        DB      0FCh,0FFh,076h,0FAh ; 0x0316
        CALL    FAR PTR @Op55_030b$qnv                       ; 0x031a st3@ (55,0x030b) EMITTED
        DB      083h,0C4h,006h,066h,00Fh,0B7h,0C0h,066h,036h,001h,006h,010h,000h,0C7h,046h,0E8h ; 0x031f
        DB      00Eh,000h,06Ah,003h,0FFh,076h,0FCh,0FFh,076h,0FAh,0C4h,05Eh,0FAh,026h,0C4h,01Fh ; 0x032f
        DB      026h,0FFh,01Fh,083h,0C4h,006h,0C7h,046h,0E8h,006h,000h,0EBh,000h,066h,0C7h,046h ; 0x033f
        DB      0D4h,000h,000h,000h,000h,08Bh,046h,0DCh,036h,0A3h,014h,000h,08Dh,066h,0FEh,01Fh ; 0x034f
        DB      05Dh,04Dh,0CBh ; 0x035f
@Op43_0362$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x0362
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x036e st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h              ; 0x0373
        CALL   FAR PTR @Op45_0961$qnv                                                          ; 0x037f st3@ (45,0x961) EMITTED
        DB 083h, 0c4h, 008h, 066h, 06ah, 007h, 0ffh, 076h, 008h, 0ffh, 076h, 006h              ; 0x0384
        CALL   FAR PTR @Op45_047c$qnv                                                          ; 0x0390 st3@ (45,0x47c) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x0395
        CALL   FAR PTR @Op45_0536$qnv                                                          ; 0x03a4 st3@ (45,0x536) EMITTED
        DB 083h, 0c4h, 008h, 080h, 07eh, 00eh, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah; 0x03a9
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh                    ; 0x03b9
@Op43_03c4$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,004h,000h ; 0x03c4
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x03d1 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh; 0x03d6
        DB 076h, 006h                                                                          ; 0x03e6
        CALL   FAR PTR @Op45_09ce$qnv                                                          ; 0x03e8 st3@ (45,0x9ce) EMITTED
        DB 083h, 0c4h, 00ch, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h; 0x03ed
        DB 000h, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x03fd
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h; 0x040d
        DB 000h, 083h, 0c4h, 00ch, 066h, 06ah, 003h, 0ffh, 076h, 008h, 0ffh, 076h, 006h        ; 0x041d
        CALL   FAR PTR @Op45_047c$qnv                                                          ; 0x042a st3@ (45,0x47c) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x042f
        CALL   FAR PTR @Op45_0536$qnv                                                          ; 0x043e st3@ (45,0x536) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x0443
        DB 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                      ; 0x0453
@Op43_045b$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,004h,000h ; 0x045b
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0468 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00eh, 056h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h; 0x046d
        DB 006h                                                                                ; 0x047d
        CALL   FAR PTR @Op45_0982$qnv                                                          ; 0x047e st3@ (45,0x982) EMITTED
        DB 083h, 0c4h, 00ah, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h; 0x0483
        DB 000h, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 056h, 0ffh, 076h, 00ch, 0ffh, 076h; 0x0493
        DB 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 066h; 0x04a3
        DB 06ah, 002h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                                      ; 0x04b3
        CALL   FAR PTR @Op45_047c$qnv                                                          ; 0x04bb st3@ (45,0x47c) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x04c0
        CALL   FAR PTR @Op45_0536$qnv                                                          ; 0x04cf st3@ (45,0x536) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x04d4
        DB 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                ; 0x04e4
@Op43_04ed$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,004h,000h ; 0x04ed
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x04fa st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00eh, 056h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h; 0x04ff
        DB 006h                                                                                ; 0x050f
        CALL   FAR PTR @Op45_09a8$qnv                                                          ; 0x0510 st3@ (45,0x9a8) EMITTED
        DB 083h, 0c4h, 00ah, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h; 0x0515
        DB 000h, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 056h, 0ffh, 076h, 00ch, 0ffh, 076h; 0x0525
        DB 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 066h; 0x0535
        DB 06ah, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                                      ; 0x0545
        CALL   FAR PTR @Op45_047c$qnv                                                          ; 0x054d st3@ (45,0x47c) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x0552
        CALL   FAR PTR @Op45_0536$qnv                                                          ; 0x0561 st3@ (45,0x536) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x0566
        DB 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                ; 0x0576
@Op43_057f$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,004h,000h ; 0x057f
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x058c st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00eh, 056h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h; 0x0591
        DB 006h                                                                                ; 0x05a1
        CALL   FAR PTR @Op45_09f7$qnv                                                          ; 0x05a2 st3@ (45,0x9f7) EMITTED
        DB 083h, 0c4h, 00ah, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h; 0x05a7
        DB 000h, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 056h, 0ffh, 076h, 00ch, 0ffh, 076h; 0x05b7
        DB 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 066h; 0x05c7
        DB 06ah, 013h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                                      ; 0x05d7
        CALL   FAR PTR @Op45_047c$qnv                                                          ; 0x05df st3@ (45,0x47c) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x05e4
        CALL   FAR PTR @Op45_0536$qnv                                                          ; 0x05f3 st3@ (45,0x536) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x05f8
        DB 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                ; 0x0608
@Op43_0611$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,014h,000h ; 0x0611
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x061e st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 08bh, 07eh, 00ah, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh; 0x0623
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 089h, 07eh, 0f8h, 0c4h; 0x0633
        DB 05eh, 0fah, 066h, 026h, 08bh, 047h, 064h, 066h, 089h, 046h, 0f4h, 0c4h, 05eh, 0f4h, 08bh, 046h; 0x0643
        DB 0f8h, 026h, 089h, 047h, 004h, 06ah, 000h, 0c4h, 05eh, 0f4h, 026h, 0ffh, 077h, 004h, 09ah, 0ffh; 0x0653
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 0f4h, 026h, 089h, 057h, 008h, 026h, 089h, 047h; 0x0663
        DB 006h, 089h, 07eh, 0f2h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x0673
        DB 0c4h, 004h, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 0c4h, 05eh, 0eeh, 08bh, 046h, 0f2h, 026h, 089h; 0x0683
        DB 047h, 004h, 06ah, 000h, 0c4h, 05eh, 0eeh, 026h, 0ffh, 077h, 004h, 09ah, 0ffh, 0ffh, 000h, 000h; 0x0693
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0eeh, 026h, 089h, 057h, 008h, 026h, 089h, 047h, 006h, 066h, 06ah; 0x06a3
        DB 012h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                                            ; 0x06b3
        CALL   FAR PTR @Op45_047c$qnv                                                          ; 0x06ba st3@ (45,0x47c) EMITTED
        DB 083h, 0c4h, 008h, 033h, 0f6h, 0ebh, 02fh, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0eah, 066h; 0x06bf
        DB 0ffh, 076h, 0eah, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h        ; 0x06cf
        CALL    FAR PTR @Op24_0ec1$qnv                       ; 0x06dc st3@ (24,0x0ec1) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                    ; 0x06e1
        CALL   FAR PTR @Op45_0536$qnv                                                          ; 0x06ec st3@ (45,0x536) EMITTED
        DB 083h, 0c4h, 008h, 046h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 00ch; 0x06f1
        DB 072h, 0c3h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h; 0x0701
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                ; 0x0711
@Op43_071a$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,004h,000h ; 0x071a
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0727 st3@ (1,0x4106) EMITTED
        DB 06ah, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h; 0x072c
        DB 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x073c
        DB 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch; 0x074c
        DB 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 06ah, 000h, 06ah, 000h, 09ah; 0x075c
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh; 0x076c | st3@ (12,0x0641) 
        DB 0e8h, 0e3h, 0fbh, 083h, 0c4h, 00ah, 066h, 06ah, 003h, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x077c
        CALL   FAR PTR @Op45_047c$qnv                                                          ; 0x078b st3@ (45,0x47c) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x0790
        CALL   FAR PTR @Op45_0536$qnv                                                          ; 0x079f st3@ (45,0x536) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x07a4
        DB 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                      ; 0x07b4
@Op43_07bc$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,010h,000h ; 0x07bc
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x07c9 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 03dh, 002h; 0x07ce
        DB 000h, 075h, 021h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0f6h, 0ffh, 076h, 0f8h, 0ffh, 076h; 0x07de
        DB 0f6h, 0c4h, 01eh, 04ch, 04fh, 026h, 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch, 09ah, 0ffh, 0ffh; 0x07ee
        DB 000h, 000h, 0ebh, 01fh, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0f2h, 0ffh, 076h, 0f4h, 0ffh; 0x07fe
        DB 076h, 0f2h, 0c4h, 01eh, 04ch, 04fh, 026h, 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch, 09ah, 0ffh; 0x080e
        DB 0ffh, 000h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h; 0x081e
        DB 089h, 046h, 0fah, 016h, 08dh, 046h, 0fah, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh; 0x082e
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 06ah, 001h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh; 0x083e
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah; 0x084e
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 0ffh, 076h, 00ch; 0x085e | st3@ (42,0x1db5) 
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x086e
        DB 008h, 06ah, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh; 0x087e
        DB 0e8h, 0d1h, 0fah, 083h, 0c4h, 00ah, 066h, 06ah, 003h, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x088e
        CALL   FAR PTR @Op45_047c$qnv                                                          ; 0x089d st3@ (45,0x47c) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x08a2
        CALL   FAR PTR @Op45_0536$qnv                                                          ; 0x08b1 st3@ (45,0x536) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x08b6
        DB 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                      ; 0x08c6
        PUBLIC  _O43_08ce                   ; T32MINT T2 re-home mint (readout 102): iso-true 43:0x08ce = base 0x0000 + idx 0x8ce (iso demand records 47:0x1141, 53:0x1c79)
_O43_08ce:
@Op43_08ce$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,006h,000h ; 0x08ce
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x08db st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00ah, 026h; 0x08e0
        DB 0ffh, 077h, 008h, 0a1h, 08ch, 02ch, 005h, 01ch, 000h, 0ffh, 036h, 08eh, 02ch, 050h  ; 0x08f0
        CALL   FAR PTR @Op34_10a6$qnv                                                          ; 0x08fe st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 046h, 00eh, 089h, 046h, 0f8h, 0c4h, 01eh, 08ch, 02ch, 08bh, 046h, 0f8h; 0x0903
        DB 026h, 089h, 047h, 02ch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                    ; 0x0913
@Op43_091e$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x091e
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x092a st3@ (1,0x4106) EMITTED
        DB      0C4h,05Eh,006h,026h,0C7h,047h,064h,000h,000h,01Fh,05Dh,04Dh,0CBh,0FFh,0FFh,000h ; 0x092f
        DB      000h,004h,000h,0EEh,0FFh,000h,000h,000h,000h,000h,000h,0FFh,0FFh,000h,000h,08Fh ; 0x093f
        DB      040h,0EAh,0FFh,000h,000h,000h,000h,000h,000h,0FFh,0FFh,000h,000h,087h,020h,0E6h ; 0x094f
        DB      0FFh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0C8h,0FFh,000h,000h,005h ; 0x095f
        DB      000h,000h,000h,0FFh,0FFh,006h,000h,005h,000h,000h,000h,0FFh,0FFh,00Eh,000h,005h ; 0x096f
        DB      000h,006h,000h,0FFh,0FFh,006h,000h,005h,000h,000h,000h,0FFh,0FFh,01Eh,000h,005h ; 0x097f
        DB      000h,006h,000h,0FFh,0FFh ; 0x098f
@Op43_0994$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,036h,000h ; 0x0994
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x09a1 st3@ (1,0x4106) EMITTED
        DB      0B8h ; 0x09a6
        DB      0FFh,0FFh                           ; 0x09a7 | st2@ (43,0x0000) SELF2_DEBT (parked; DW OFFSET L0000 folds to 00 00)
        DB      0BBh,0FFh,0FFh ; 0x09a9
        CALL    FAR PTR @Op55_0000$qnv                       ; 0x09ac st3@ (55,0x0000) EMITTED
        DB 0c7h, 046h, 0d4h, 006h, 000h, 016h, 08dh, 046h, 0eeh, 050h                          ; 0x09b1
        CALL   FAR PTR @Op18_0315$qnv                                                          ; 0x09bb st3@ (18,0x315) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 02ch, 066h, 089h, 046h, 0eah, 066h; 0x09c0
        DB 083h, 07eh, 0eah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah  ; 0x09d0
        CALL    FAR PTR @Op55_030b$qnv                       ; 0x09de st3@ (55,0x030b) EMITTED
        DB      083h,0C4h,006h,066h,00Fh,0B7h,0C0h,066h,036h,001h,006h,010h,000h,0C7h,046h,0D4h ; 0x09e3
        DB      016h,000h,06Ah,003h,0FFh,076h,0ECh,0FFh,076h,0EAh,0C4h,05Eh,0EAh,026h,0C4h,01Fh ; 0x09f3
        DB      026h,0FFh,01Fh,083h,0C4h,006h,0C7h,046h,0D4h,00Eh,000h,0EBh,000h,06Ah,068h ; 0x0a03
        CALL    FAR PTR @Op1_402a$qnv                       ; 0x0a12 st3@ (1,0x402a) EMITTED
        DB      083h,0C4h,002h,089h,056h,0E8h,089h,046h,0E6h,00Bh,0C2h,074h,02Ah,0C7h,046h,0D4h ; 0x0a17
        DB      026h,000h,016h,08Dh,046h,0EEh,050h,0FFh,036h,006h,021h,0FFh,076h,0E8h,0FFh,076h ; 0x0a27
        DB      0E6h,09Ah,0FFh,0FFh,000h,000h,083h,0C4h,00Ah,066h,036h,083h,02Eh,010h,000h,019h ; 0x0a37
        DB      0C7h,046h,0D4h,01Eh,000h,0EBh,000h,08Bh,056h,0E8h,08Bh,046h,0E6h,0C4h,05Eh,006h ; 0x0a47
        DB      026h,089h,057h,02Eh,026h,089h,047h,02Ch,0C4h,05Eh,006h,026h,0FFh,077h,02Eh,026h ; 0x0a57
        DB      0FFh,077h,02Ch,0C4h,05Eh,006h,026h,0C4h,05Fh,02Ch,026h,0C4h,01Fh,026h,0FFh,05Fh ; 0x0a67
        DB      034h,083h,0C4h,004h,066h,06Ah,0FFh,0C4h,05Eh,006h,026h,0FFh,077h,02Eh,026h,0FFh ; 0x0a77
        DB      077h,02Ch ; 0x0a87
        CALL    FAR PTR @Op51_1be4$qulnv                       ; 0x0a89 st3@ (51,0x1be4) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02eh, 026h, 0ffh, 077h, 02ch, 0c4h, 05eh; 0x0a8e
        DB 006h, 026h, 0c4h, 05fh, 02ch, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 004h, 06ah; 0x0a9e
        DB 002h, 016h, 08dh, 046h, 0eeh, 050h                                                  ; 0x0aae
        CALL   FAR PTR @Op18_0039$qnv                                                          ; 0x0ab4 st3@ (18,0x39) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 046h, 0c8h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh; 0x0ab9
        DB 0cbh                                                                                ; 0x0ac9

SEG43C ENDS
        END
