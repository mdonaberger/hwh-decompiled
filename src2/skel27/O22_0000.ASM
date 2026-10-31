; O22_0000.ASM - MAIN16.DLL ord-22 cell [0x0000,0x0ae5) = 2789 B (seg 22 gid 0x10a8, unlock_launcher walk band).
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
; MINTS 004-st3-mint (fn=7, data=1, record-demand asserted):
;   @Op22_0320$qnv@0x0320, @Op22_045e$qnv@0x045e, @Op22_0556$qnv@0x0556
;   @Op22_0660$qnv@0x0660, @Op22_06a7$qnv@0x06a7, @Op22_06cf$qnv@0x06cf
;   @Op22_08d8$qnv@0x08d8, @Op22_0a10$qnv@0x0a10

        EXTRN   @Op1_2c65$qnv:FAR
        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op2_1793$qnv:FAR
        EXTRN   @Op2_17d2$qnv:FAR
        EXTRN   @Op2_17f2$qnv:FAR
        EXTRN   @Op2_18d8$qnv:FAR
        EXTRN   @Op2_1902$qnv:FAR
        EXTRN   @Op2_1919$qnv:FAR
        EXTRN   @Op2_1954$qnv:FAR
        EXTRN   @Op2_1b92$qnv:FAR
        EXTRN   @Op2_1d86$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op54_0eeb$qnv:FAR
        EXTRN   @Op54_0f2e$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   _sprintf:FAR
        EXTRN   @Op9_09ac$qnv:FAR
        EXTRN   @Op9_0a26$qnv:FAR
        EXTRN   @Op9_0a50$qnv:FAR
        EXTRN   @Op9_0ab8$qnv:FAR
        EXTRN   @Op9_0b32$qnv:FAR
        EXTRN   @Op9_0c1a$qnv:FAR
; PUBLICS (cross-ordinal inbound demand only):
        PUBLIC  @Op22_025c$qnv,@Op22_06f4$qnv,@Op22_081e$qnv,@Op22_0a1c$qnv
        PUBLIC  @Op22_0a80$qnv
        PUBLIC  @Op22_0320$qnv, @Op22_045e$qnv, @Op22_0556$qnv, @Op22_0660$qnv
        PUBLIC  @Op22_06a7$qnv, @Op22_06cf$qnv, @Op22_08d8$qnv, @Op22_0a10$qnv
; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG22C SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG22C
; MINTS T8 (boot-32 tranche, lane Tq8): @Op22_0000$qnv, @Op22_09a8$qnv, @Op22_0ad9$qnv
; (zero image bytes; header-list PUBLIC - the 028 sec-1 law).
        PUBLIC  @Op22_0000$qnv, @Op22_09a8$qnv, @Op22_0ad9$qnv
; G2 RECORD DEBTS (raw bytes match the target image;
; records bind at the G2 cutover per the ord-56 twin law):
@Op22_0000$qnv  LABEL   BYTE
        DB      0FFh,0FFh,000h,000h,004h,000h,0EEh,0FFh,000h,000h,000h,000h,000h,000h,0FFh,0FFh ; 0x0000 | st3@ (4,0x2908) PROV_DEBT
        DB      000h,000h,094h,000h,006h,000h,000h,000h,000h,000h,000h,000h,0FFh,0FFh,000h,000h ; 0x0010
        DB      0B4h,000h,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0D0h,0FFh ; 0x0020
        DB      000h,000h,005h,000h,000h,000h,0FFh,0FFh,006h,000h,005h,000h,004h,000h,0FFh,0FFh ; 0x0030
        DB      00Eh,000h,005h,000h,004h,000h,0FFh,0FFh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh ; 0x0040
        DB      08Eh,0D8h,0B8h,02Eh,000h ; 0x0050
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0055 st3@ (1,0x4106) EMITTED
        DB      0B8h ; 0x005a
        DB      0FFh,0FFh                           ; 0x005b | st2@ (22,0x0000) SELF2_DEBT (parked; DW OFFSET L0000 folds to 00 00)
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
        DB      0FFh,0FFh                           ; 0x012d | st2@ (22,0x0000) SELF2_DEBT (parked; DW OFFSET L0000 folds to 00 00)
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
        DB      0FFh,0FFh                           ; 0x01ec | st2@ (22,0x0000) SELF2_DEBT (parked; DW OFFSET L0000 folds to 00 00)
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
@Op22_025c$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x025c
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0268 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h; 0x026d
        DB 041h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0b0h, 009h, 0c4h; 0x027d
        DB 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h, 047h, 018h, 00ch, 00ah, 06ah, 000h; 0x028d
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                           ; 0x029d
        CALL   FAR PTR @Op9_0a50$qnv                                                                    ; 0x02a3 st3@ (9,0xa50) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h     ; 0x02a8
        CALL    FAR PTR @Op1_3f8a$qnv                       ; 0x02b7 st3@ (1,0x3f8a) EMITTED
        DB      083h,0C4h,004h,05Eh,01Fh,05Dh,04Dh,0CBh,0FFh,0FFh,000h,000h,004h,000h,0EEh,0FFh ; 0x02bc
        DB      000h,000h,0FFh,0FFh,000h,000h,004h,000h,0DEh,0FFh,000h,000h,0FFh,0FFh,000h,000h ; 0x02cc
        DB      004h,000h,0CEh,0FFh,000h,000h,000h,000h,000h,000h,0FFh,0FFh,000h,000h,094h,000h ; 0x02dc
        DB      006h,000h,000h,000h,000h,000h,000h,000h,0FFh,0FFh,000h,000h,0B4h,000h,006h,000h ; 0x02ec
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0B0h,0FFh,000h,000h,005h,000h ; 0x02fc
        DB      000h,000h,0FFh,0FFh,006h,000h,005h,000h,00Ch,000h,0FFh,0FFh,00Eh,000h,005h,000h ; 0x030c
        DB      00ch,000h,0ffh,0ffh                                                                     ; 0x031c
@Op22_0320$qnv:
        DB      0b8h,0ffh,0ffh,045h,055h,08bh,0ech,01eh,08eh,0d8h,0b8h,04eh                             ; 0x0320
        DB      000h ; 0x032c
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x032d st3@ (1,0x4106) EMITTED
        DB      0B8h ; 0x0332
        DB      0FFh,0FFh                           ; 0x0333 | st2@ (22,0x0000) SELF2_DEBT (parked; DW OFFSET L0000 folds to 00 00)
        DB      0BBh,0FFh,0FFh ; 0x0335
        CALL    FAR PTR @Op55_0000$qnv                       ; 0x0338 st3@ (55,0x0000) EMITTED
        DB      0C7h,046h,0BCh,006h,000h,08Bh,046h,00Ah,005h,02Ch,000h,0FFh,076h,00Ch,050h,016h ; 0x033d
        DB      01Eh,0C4h,05Eh,00Ah,026h,080h,07Fh,04Ch,000h,074h,005h,0B8h,048h,01Bh,0EBh,003h ; 0x034d
        DB      0B8h,063h,01Bh,050h,016h,0C4h,05Eh,00Ah,026h,08Bh,047h,044h,005h,019h,000h,026h ; 0x035d
        DB      0FFh,077h,046h,050h,08Bh,046h,00Ah,005h,01Ch,000h,0FFh,076h,00Ch,050h,016h,08Dh ; 0x036d
        DB      046h,0EEh,050h,00Eh,0E8h,0C4h,0FCh,083h,0C4h,00Ch,08Dh,046h,0EEh,050h,016h,08Dh ; 0x037d
        DB      046h,0DEh,050h,00Eh,0E8h,045h,0FEh,083h,0C4h,00Ch,08Dh,046h,0DEh,050h,016h,08Dh ; 0x038d
        DB      046h,0CEh,050h,00Eh,0E8h,0A4h,0FCh,083h,0C4h,00Ch,06Ah,002h,016h,08Dh,046h,0DEh ; 0x039d
        DB      050h ; 0x03ad
        CALL    FAR PTR @Op34_0f3c$qnv                       ; 0x03ae st3@ (34,0x0f3c) EMITTED
        DB      083h,0C4h,006h,06Ah,002h,016h,08Dh,046h,0EEh,050h ; 0x03b3
        CALL    FAR PTR @Op34_0f3c$qnv                       ; 0x03bd st3@ (34,0x0f3c) EMITTED
        DB      083h,0C4h,006h,0C7h,046h,0BCh,00Eh,000h,016h,08Dh,046h,0CEh,050h,0FFh,076h,008h ; 0x03c2
        DB      0FFh,076h,006h ; 0x03d2
        CALL    FAR PTR @Op34_0fa8$qnv                       ; 0x03d5 st3@ (34,0x0fa8) EMITTED
        DB      083h,0C4h,008h,08Bh,056h,008h,08Bh,046h,006h,0C7h,046h,0BCh,016h,000h,052h,050h ; 0x03da
        DB      06Ah,002h,016h,08Dh,046h,0CEh,050h ; 0x03ea
        CALL    FAR PTR @Op34_0f3c$qnv                       ; 0x03f1 st3@ (34,0x0f3c) EMITTED
        DB      083h,0C4h,006h,0C7h,046h,0BCh,00Eh,000h,083h,046h,0CAh,004h,083h,056h,0CCh,000h ; 0x03f6
        DB      08Bh,046h,0B0h,036h,0A3h,014h,000h,058h,05Ah,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh ; 0x0406
        DB      0FFh,0FFh,000h,000h,004h,000h,0EEh,0FFh,000h,000h,000h,000h,000h,000h,0FFh,0FFh ; 0x0416 | st3@ (4,0x2908) PROV_DEBT
        DB      000h,000h,094h,000h,006h,000h,000h,000h,000h,000h,000h,000h,0FFh,0FFh,000h,000h ; 0x0426
        DB      0B4h,000h,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0D0h,0FFh ; 0x0436
        DB      000h,000h,005h,000h,000h,000h,0FFh,0FFh,006h,000h,005h,000h,004h,000h,0FFh,0FFh ; 0x0446
        DB      00eh,000h,005h,000h,004h,000h,0ffh,0ffh                                                 ; 0x0456
@Op22_045e$qnv:
        DB      0b8h,0ffh,0ffh,045h,055h,08bh,0ech,01eh                                                 ; 0x045e
        DB      08Eh,0D8h,0B8h,0B2h,000h ; 0x0466
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x046b st3@ (1,0x4106) EMITTED
        DB      0B8h ; 0x0470
        DB      0FFh,0FFh                           ; 0x0471 | st2@ (22,0x0000) SELF2_DEBT (parked; DW OFFSET L0000 folds to 00 00)
        DB      0BBh,0FFh,0FFh ; 0x0473
        CALL    FAR PTR @Op55_0000$qnv                       ; 0x0476 st3@ (55,0x0000) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 08ah, 047h, 04ch, 0b4h, 000h, 050h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h; 0x047b
        DB 048h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 04ah, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 044h, 026h; 0x048b
        DB 0ffh, 077h, 015h, 06ah, 00fh, 01eh, 068h, 07fh, 01bh, 016h, 08dh, 086h, 04ch, 0ffh, 050h; 0x049b
        CALL   FAR PTR _sprintf                                                                ; 0x04aa st3@ (1,0x2bdf) EMITTED
        DB 083h, 0c4h, 012h, 089h, 046h, 0ceh, 083h, 07eh, 0ceh, 0ffh, 075h, 032h, 066h, 06ah, 000h, 06ah; 0x04af
        DB 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 016h, 08dh; 0x04bf
        DB 046h, 0cch, 050h                                                                    ; 0x04cf
        CALL    FAR PTR @Op54_0f2e$qnv                       ; 0x04d2 st3@ (54,0x0f2e) EMITTED
        DB      083h,0C4h,004h,08Dh,046h,0CCh,016h,050h,068h,000h,000h,068h,0BFh,01Bh ; 0x04d7
        CALL    FAR PTR @Op55_18c9$qnv                       ; 0x04e5 st3@ (55,0x18c9) EMITTED
        DB      083h,0C4h,01Ah,0C7h,046h,0DCh,006h,000h,016h,08Dh,086h,04Ch,0FFh,050h,016h,08Dh ; 0x04ea
        DB      046h,0EEh,050h ; 0x04fa
        CALL    FAR PTR @Op34_0e42$qnv                       ; 0x04fd st3@ (34,0x0e42) EMITTED
        DB      083h,0C4h,008h,0C7h,046h,0DCh,00Eh,000h,016h,08Dh,046h,0EEh,050h,0FFh,076h,008h ; 0x0502
        DB      0FFh,076h,006h ; 0x0512
        CALL    FAR PTR @Op34_0fa8$qnv                       ; 0x0515 st3@ (34,0x0fa8) EMITTED
        DB      083h,0C4h,008h,08Bh,056h,008h,08Bh,046h,006h,0C7h,046h,0DCh,016h,000h,052h,050h ; 0x051a
        DB      06Ah,002h,016h,08Dh,046h,0EEh,050h ; 0x052a
        CALL    FAR PTR @Op34_0f3c$qnv                       ; 0x0531 st3@ (34,0x0f3c) EMITTED
        DB      083h,0C4h,006h,0C7h,046h,0DCh,00Eh,000h,083h,046h,0EAh,004h,083h,056h,0ECh,000h ; 0x0536
        DB      08Bh,046h,0D0h,036h,0A3h,014h,000h,058h,05Ah,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh ; 0x0546
@Op22_0556$qnv:
        DB      0b8h,0ffh,0ffh,045h,055h,08bh,0ech,01eh,08eh,0d8h,0b8h,00ch,000h                        ; 0x0556
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0563 st3@ (1,0x4106) EMITTED
        DB      0C4h,05Eh,006h,026h,0FFh,077h,046h,026h,0FFh,077h,044h,09Ah,0FFh,0FFh,000h,000h ; 0x0568
        DB      083h,0C4h,004h,00Ah,0C0h,074h,012h,0C4h,05Eh,006h,026h,0C4h,05Fh,044h,066h,026h ; 0x0578
        DB      08Bh,047h,039h,066h,089h,046h,0FAh,0EBh,06Ch,0C4h,05Eh,006h,026h,080h,07Fh,04Ch ; 0x0588
        DB      000h,074h,025h,0C4h,05Eh,006h,066h,026h,08Bh,047h,044h,066h,089h,046h,0F6h,0FFh ; 0x0598
        DB      076h,0F8h,0FFh,076h,0F6h,0C4h,01Eh,04Ch,04Fh,026h,0FFh,077h,01Eh,026h,0FFh,077h ; 0x05a8
        DB      01Ch,09Ah,0FFh,0FFh,000h,000h,0EBh,023h,0C4h,05Eh,006h,066h,026h,08Bh,047h,044h ; 0x05b8
        DB      066h,089h,046h,0F2h,0FFh,076h,0F4h,0FFh,076h,0F2h,0C4h,01Eh,04Ch,04Fh,026h,0FFh ; 0x05c8
        DB      077h,01Eh,026h,0FFh,077h,01Ch,09Ah,0FFh,0FFh,000h,000h,066h,0C1h,0E0h,010h,066h ; 0x05d8
        DB      00Fh,0ACh,0D0h,010h,083h,0C4h,008h,066h,089h,046h,0FAh,0C4h,05Eh,006h,026h,08Bh ; 0x05e8
        DB      047h,048h,089h,046h,0FAh,08Bh,046h,006h,005h,048h,000h,0FFh,076h,008h,050h,016h ; 0x05f8
        DB      08Dh,046h,0FAh,050h,0C4h,05Eh,006h,026h,0FFh,077h,046h,026h,0FFh,077h,044h,0FFh ; 0x0608
        DB      036h,052h,04Fh,0FFh,036h,050h,04Fh,09Ah,0FFh,0FFh,000h,000h,083h,0C4h,010h,06Ah ; 0x0618
        DB      001h,0C4h,05Eh,006h,026h,0FFh,077h,046h,026h,0FFh,077h,044h,09Ah,0FFh,0FFh,000h ; 0x0628
        DB      000h,083h,0C4h,006h,08Bh,046h,006h,005h,048h,000h,0FFh,076h,008h,050h,0C4h,05Eh ; 0x0638
        DB      006h,026h,0FFh,077h,046h,026h,0FFh,077h,044h,09Ah,0FFh,0FFh,000h,000h,083h,0C4h ; 0x0648
        DB      008h,08dh,066h,0feh,01fh,05dh,04dh,0cbh                                                 ; 0x0658
@Op22_0660$qnv:
        DB      0b8h,0ffh,0ffh,045h,055h,08bh,0ech,01eh                                                 ; 0x0660
        DB      08Eh,0D8h,033h,0C0h ; 0x0668
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x066c st3@ (1,0x4106) EMITTED
        DB      06Ah,001h,0C4h,05Eh,006h,026h,0FFh,077h,046h,026h,0FFh,077h,044h,09Ah,0FFh,0FFh ; 0x0671
        DB      000h,000h,083h,0C4h,006h,08Bh,046h,006h,005h,048h,000h,0FFh,076h,008h,050h,0C4h ; 0x0681
        DB      05Eh,006h,026h,0FFh,077h,046h,026h,0FFh,077h,044h,09Ah,0FFh,0FFh,000h,000h,083h ; 0x0691
        DB      0c4h,008h,01fh,05dh,04dh,0cbh                                                           ; 0x06a1
@Op22_06a7$qnv:
        DB      0b8h,0ffh,0ffh,045h,055h,08bh,0ech,01eh,08eh,0d8h                                       ; 0x06a7
        DB      033h,0C0h ; 0x06b1
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x06b3 st3@ (1,0x4106) EMITTED
        DB      0FFh,076h,008h,0FFh,076h,006h,0C4h,05Eh,006h,026h,0C4h,01Fh,026h,0FFh,05Fh,03Ch ; 0x06b8
        DB      083h,0c4h,004h,01fh,05dh,04dh,0cbh                                                      ; 0x06c8
@Op22_06cf$qnv:
        DB      0b8h,0ffh,0ffh,045h,055h,08bh,0ech,01eh,08eh                                            ; 0x06cf
        DB      0D8h,033h,0C0h ; 0x06d8
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x06db st3@ (1,0x4106) EMITTED
        DB      0FFh,036h,052h,04Fh,0FFh,036h,050h,04Fh,09Ah,0FFh,0FFh,000h,000h,083h,0C4h,004h ; 0x06e0
        DB      01Fh,05Dh,04Dh,0CBh ; 0x06f0
@Op22_06f4$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,00Eh,000h ; 0x06f4
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0701 st3@ (1,0x4106) EMITTED
        DB      066h,083h,07Eh,006h,000h,075h,016h,06Ah,04Dh ; 0x0706
        CALL    FAR PTR @Op1_402a$qnv                       ; 0x070f st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 0e8h, 000h, 09ah; 0x0714
        DB 0ffh, 0ffh, 000h, 000h, 066h, 098h, 066h, 050h, 06ah, 00fh, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x0724 | st3@ (30,0x0c3a) 
        CALL   FAR PTR @Op9_0ab8$qnv                                                                    ; 0x0734 st3@ (9,0xab8) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0b0h; 0x0739
        DB 009h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h, 047h, 018h, 00ch, 00ah; 0x0749
        DB 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0f2h, 016h, 08dh, 046h, 0f6h; 0x0759
        DB 050h, 08bh, 046h, 006h, 005h, 048h, 000h, 0ffh, 076h, 008h, 050h, 08bh, 046h, 006h, 005h, 04ah; 0x0769
        DB 000h, 0ffh, 076h, 008h, 050h, 016h, 08dh, 046h, 0f8h, 050h, 016h, 08dh, 046h, 0fah, 050h, 01eh; 0x0779
        DB 068h, 099h, 01bh, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h                                         ; 0x0789
        CALL    FAR PTR @Op1_2c65$qnv                       ; 0x0792 st3@ (1,0x2c65) EMITTED
        DB      083h,0C4h,01Ch,089h,046h,0FCh,083h,07Eh,0FCh,005h,074h,032h,066h,06Ah,000h,06Ah ; 0x0797
        DB      000h,06Ah,000h,06Ah,005h,068h,000h,000h,068h,0FFh,0FFh,066h,06Ah,000h,016h,08Dh ; 0x07a7
        DB      046h,0F0h,050h ; 0x07b7
        CALL    FAR PTR @Op54_0eeb$qnv                       ; 0x07ba st3@ (54,0x0eeb) EMITTED
        DB      083h,0C4h,004h,08Dh,046h,0F0h,016h,050h,068h,000h,000h,068h,0D1h,019h ; 0x07bf
        CALL    FAR PTR @Op55_18c9$qnv                       ; 0x07cd st3@ (55,0x18c9) EMITTED
        DB      083h,0C4h,01Ah,0C4h,05Eh,006h,006h,053h,083h,07Eh,0F6h,001h,075h,005h,0B8h,001h ; 0x07d2
        DB      000h,0EBh,002h,033h,0C0h,05Bh,007h,026h,088h,047h,04Ch,0FFh,076h,0F8h,09Ah,0FFh ; 0x07e2
        DB      0FFh,000h,000h,083h,0C4h,002h,0C4h,05Eh,006h,026h,089h,057h,046h,026h,089h,047h ; 0x07f2
        DB      044h,0C4h,05Eh,006h,026h,0C6h,047h,042h,001h,066h,036h,0FFh,006h,010h,000h,08Bh ; 0x0802
        DB      056h,008h,08Bh,046h,006h,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh ; 0x0812
@Op22_081e$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x081e
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x082a st3@ (1,0x4106) EMITTED
        DB      066h,083h,07Eh,006h,000h,075h,014h,06Ah,04Dh ; 0x082f
        CALL    FAR PTR @Op1_402a$qnv                       ; 0x0838 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 05ah, 09ah, 0ffh, 0ffh; 0x083d
        DB 000h, 000h, 066h, 098h, 066h, 050h, 06ah, 00fh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h; 0x084d
        DB 008h, 0ffh, 076h, 006h                                                                       ; 0x085d
        CALL   FAR PTR @Op9_09ac$qnv                                                                    ; 0x0861 st3@ (9,0x9ac) EMITTED
        DB 083h, 0c4h, 00eh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0b0h; 0x0866
        DB 009h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h, 047h, 018h, 00ch, 00ah; 0x0876
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00eh, 066h, 026h, 089h, 047h, 048h, 0c4h, 05eh, 006h, 08ah; 0x0886
        DB 046h, 012h, 026h, 088h, 047h, 04ch, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 042h, 001h, 066h, 036h; 0x0896
        DB 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh; 0x08a6
        DB 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x08b6
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h; 0x08c6
        DB 0ffh, 0ffh                                                                                   ; 0x08d6
@Op22_08d8$qnv:
        DB      0b8h,0ffh,0ffh,045h,055h                                                                ; 0x08d8
        DB      08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,026h,000h ; 0x08dd
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x08e5 st3@ (1,0x4106) EMITTED
        DB      0B8h ; 0x08ea
        DB      0FFh,0FFh                           ; 0x08eb | st2@ (22,0x0000) SELF2_DEBT (parked; DW OFFSET L0000 folds to 00 00)
        DB      0BBh,0FFh,0FFh ; 0x08ed
        CALL    FAR PTR @Op55_0000$qnv                       ; 0x08f0 st3@ (55,0x0000) EMITTED
        DB      066h,083h,07Eh,00Ah,000h,075h,05Dh,06Ah,04Dh ; 0x08f5
        CALL    FAR PTR @Op1_402a$qnv                       ; 0x08fe st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 03bh, 0c7h, 046h, 0e8h; 0x0903
        DB 00eh, 000h, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 04ch, 050h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh; 0x0913
        DB 077h, 048h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 0ffh, 076h, 0fch; 0x0923
        DB 0ffh, 076h, 0fah, 00eh, 0e8h, 0e4h, 0feh, 083h, 0c4h, 00eh, 066h, 036h, 083h, 02eh, 010h, 000h; 0x0933
        DB 00eh, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h; 0x0943
        DB 0dah, 089h, 046h, 0d8h, 0ebh, 008h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0d8h, 0ffh, 076h; 0x0953
        DB 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                                   ; 0x0963
        CALL   FAR PTR @Op9_0b32$qnv                                                                    ; 0x096d st3@ (9,0xb32) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 048h, 0c4h, 05eh, 0d8h, 066h, 026h; 0x0972
        DB 089h, 047h, 048h, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 04ch, 0c4h, 05eh, 0d8h, 026h, 088h, 047h; 0x0982
        DB 04ch, 08bh, 056h, 0dah, 08bh, 046h, 0d8h, 08bh, 05eh, 0dch, 036h, 089h, 01eh, 014h, 000h, 08dh; 0x0992
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                               ; 0x09a2
@Op22_09a8$qnv  LABEL   BYTE
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                   ; 0x09a8 (split tail)
        DD     FAR PTR @Op22_025c$qnv                                                          ; 0x09b0 st3@ (22,0x25c) EMITTED
        DD      @Op2_1d86$qnv                            ; 0x09b4 st3@ (2,0x1d86) EMITTED
        DB      0FFh,0FFh,000h,000h ; 0x09b8 | st3@ (51,0x1e72) PROV_DEBT
        DD      @Op2_17d2$qnv                            ; 0x09bc st3@ (2,0x17d2) EMITTED
        DD      @Op2_1793$qnv                            ; 0x09c0 st3@ (2,0x1793) EMITTED
        DD      @Op2_17f2$qnv                            ; 0x09c4 st3@ (2,0x17f2) EMITTED
        DD      @Op2_18d8$qnv                            ; 0x09c8 st3@ (2,0x18d8) EMITTED
        DD     FAR PTR @Op22_06cf$qnv                                                                   ; 0x09cc st3@ (22,0x6cf) EMITTED
        DD      @Op2_1902$qnv                            ; 0x09d0 st3@ (2,0x1902) EMITTED
        DD      @Op2_1919$qnv                            ; 0x09d4 st3@ (2,0x1919) EMITTED
        DD      @Op2_1954$qnv                            ; 0x09d8 st3@ (2,0x1954) EMITTED
        DD     FAR PTR @Op22_08d8$qnv                                                                   ; 0x09dc st3@ (22,0x8d8) EMITTED
        DD      @Op2_1b92$qnv                            ; 0x09e0 st3@ (2,0x1b92) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h                                               ; 0x09e4 | st3@ (21,0x19ce) 
        DD     FAR PTR @Op22_0556$qnv                                                                   ; 0x09ec st3@ (22,0x556) EMITTED
        DD     FAR PTR @Op22_0660$qnv                                                                   ; 0x09f0 st3@ (22,0x660) EMITTED
        DD     FAR PTR @Op22_06a7$qnv                                                                   ; 0x09f4 st3@ (22,0x6a7) EMITTED
        DD     FAR PTR @Op9_0a26$qnv                                                                    ; 0x09f8 st3@ (9,0xa26) EMITTED
        DD     FAR PTR @Op9_0c1a$qnv                                                                    ; 0x09fc st3@ (9,0xc1a) EMITTED
        DD     FAR PTR @Op22_045e$qnv                                                                   ; 0x0a00 st3@ (22,0x45e) EMITTED
        DD     FAR PTR @Op22_0320$qnv                                                                   ; 0x0a04 st3@ (22,0x320) EMITTED
        DB 018h, 000h, 05ch, 000h                                                                       ; 0x0a08
        DD     FAR PTR @Op22_0a10$qnv                                                                   ; 0x0a0c st3@ (22,0xa10) EMITTED
@Op22_0a10$qnv:
        DB      08bh,0dch,036h,083h                                                                     ; 0x0a10
        DB      047h,004h,0E8h,090h,090h,0E9h,040h,0F8h ; 0x0a14
@Op22_0a1c$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x0a1c
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0a28 st3@ (1,0x4106) EMITTED
        DB      066h,083h,07Eh,006h,000h,075h,014h,06Ah,008h ; 0x0a2d
        CALL    FAR PTR @Op1_402a$qnv                       ; 0x0a36 st3@ (1,0x402a) EMITTED
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,074h,028h,0FFh,076h,008h ; 0x0a3b
        DB      0FFh,076h,006h,09Ah,0FFh,0FFh,000h,000h,083h,0C4h,004h,0C4h,05Eh,006h,026h,0C7h ; 0x0a4b
        DB      047h,002h,000h,000h,026h,0C7h,007h,0E1h,00Ah,0C4h,05Eh,006h,066h,08Bh,046h,00Ah ; 0x0a5b
        DB      066h,026h,089h,047h,004h,066h,036h,0FFh,006h,010h,000h,08Bh,056h,008h,08Bh,046h ; 0x0a6b
        DB      006h,01Fh,05Dh,04Dh,0CBh ; 0x0a7b
@Op22_0a80$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x0a80
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0a8c st3@ (1,0x4106) EMITTED
        DB      056h,08Bh,076h,00Ah,066h,036h,0FFh,00Eh,010h,000h,066h,083h,07Eh,006h,000h,074h ; 0x0a91
        DB      032h,0C4h,05Eh,006h,026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,0E1h,00Ah,06Ah ; 0x0aa1
        DB      000h,0FFh,076h,008h,0FFh,076h,006h,09Ah,0FFh,0FFh,000h,000h,083h,0C4h,006h,0F7h ; 0x0ab1
        DB      0C6h,001h,000h,074h,00Eh,0FFh,076h,008h,0FFh,076h,006h ; 0x0ac1
        CALL    FAR PTR @Op1_3f8a$qnv                       ; 0x0acc st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                   ; 0x0ad1
@Op22_0ad9$qnv  LABEL   BYTE
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                   ; 0x0ad9 (split tail)
        DD     FAR PTR @Op22_0a80$qnv                                                          ; 0x0ae1 st3@ (22,0xa80) EMITTED

SEG22C ENDS
        END
