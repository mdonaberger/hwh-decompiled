; O5_0000.ASM - MAIN16.DLL ord-5 cell [0x0000,0x0d9a) = 3482 B (seg 5 gid 0x1020, scene_composition band).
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
; MINTS 004-st3-mint (fn=4, data=0, record-demand asserted):
;   @Op5_02ea$qnv@0x02ea, @Op5_0343$qnv@0x0343, @Op5_0364$qnv@0x0364
;   @Op5_03a2$qnv@0x03a2
; MINTS 092-mintall16 (fn=0, data=2; the 114-name carrier-vacate mint, iso-true):
;   @MenuEntry@0$bctr$qnv@0x95b (iso-true 0005:095b)
;   @RefArrayRemoveAt$qnvl@0xaa1 (iso-true 0005:0aa1)

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0d20$qnv:FAR
        EXTRN   @Op24_0d78$qnv:FAR
        EXTRN   @Op29_1a6d$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   _sprintf:FAR
        EXTRN   @Op24_0e62$qnv:FAR
        EXTRN   @Op7_025c$qnv:FAR
        EXTRN   @Op7_0303$qnv:FAR
        EXTRN   @Op7_03ae$qnv:FAR
; PUBLICS (cross-ordinal inbound demand only):
        PUBLIC  @Op5_025c$qnv,@Op5_0685$qnv,@Op5_06cc$qnv,@Op5_075a$qnv
        PUBLIC  @Op5_07e8$qnv,@Op5_0841$qnv,@Op5_090e$qnv,@Op5_095b$qnv
        PUBLIC  @Op5_09c9$qnv,@Op5_0aa1$qnv,@Op5_0b5b$qnv,@Op5_0bc3$qnv
        PUBLIC  @Op5_0c72$qnv,@Op5_0cd2$qnv,@Op5_0d30$qnv
        PUBLIC  @Op5_02ea$qnv, @Op5_0343$qnv, @Op5_0364$qnv, @Op5_03a2$qnv
; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG05C SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG05C
; MINTS T8 (boot-32 tranche, lane Tq8): @Op5_0000$qnv, @Op5_0669$qnv, @Op5_0d8a$qnv
; (zero image bytes; header-list PUBLIC - the 028 sec-1 law).
        PUBLIC  @Op5_0000$qnv, @Op5_0669$qnv, @Op5_0d8a$qnv
        PUBLIC  @MenuEntry@0$bctr$qnv
        PUBLIC  @RefArrayRemoveAt$qnvl
; G2 RECORD DEBTS (raw bytes match the target image;
; records bind at the G2 cutover per the ord-56 twin law):
@Op5_0000$qnv  LABEL   BYTE
        DB      0FFh,0FFh,000h,000h,004h,000h,0EEh,0FFh,000h,000h,000h,000h,000h,000h,0FFh,0FFh ; 0x0000 | st3@ (4,0x2908) PROV_DEBT
        DB      000h,000h,094h,000h,006h,000h,000h,000h,000h,000h,000h,000h,0FFh,0FFh,000h,000h ; 0x0010
        DB      0B4h,000h,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0D0h,0FFh ; 0x0020
        DB      000h,000h,005h,000h,000h,000h,0FFh,0FFh,006h,000h,005h,000h,004h,000h,0FFh,0FFh ; 0x0030
        DB      00Eh,000h,005h,000h,004h,000h,0FFh,0FFh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh ; 0x0040
        DB      08Eh,0D8h,0B8h,02Eh,000h ; 0x0050
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0055 st3@ (1,0x4106) EMITTED
        DB      0B8h ; 0x005a
        DB      0FFh,0FFh                           ; 0x005b | st2@ (5,0x0000) SELF2_DEBT (parked; DW OFFSET L0000 folds to 00 00)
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
        DB      0FFh,0FFh                           ; 0x012d | st2@ (5,0x0000) SELF2_DEBT (parked; DW OFFSET L0000 folds to 00 00)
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
        DB      0FFh,0FFh                           ; 0x01ec | st2@ (5,0x0000) SELF2_DEBT (parked; DW OFFSET L0000 folds to 00 00)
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
@Op5_025c$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x025c
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0268 st3@ (1,0x4106) EMITTED
        DB      066h,083h,07Eh,006h,000h,075h,014h,06Ah,01Eh ; 0x026d
        CALL    FAR PTR @Op1_402a$qnv                       ; 0x0276 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 052h, 06ah, 0ffh, 06ah; 0x027b
        DB 002h, 06ah, 001h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                       ; 0x028b
        CALL   FAR PTR @Op7_025c$qnv                                                                    ; 0x0297 st3@ (7,0x25c) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 071h; 0x029c
        DB 006h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 016h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h; 0x02ac
        DB 018h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 001h, 000h, 0c4h, 05eh, 006h, 026h; 0x02bc
        DB 0c7h, 047h, 006h, 078h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 008h, 03ch, 000h, 066h, 036h; 0x02cc
        DB 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh           ; 0x02dc
@Op5_02ea$qnv:
        DB      0b8h                                                                                    ; 0x02ea
        DB      0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x02eb | st2@ (57,0x0202) DGR_DEBT
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x02f6 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h; 0x02fb
        DB 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 071h, 006h, 06ah; 0x030b
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                     ; 0x031b
        CALL   FAR PTR @Op7_0303$qnv                                                                    ; 0x0322 st3@ (7,0x303) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h     ; 0x0327
        CALL    FAR PTR @Op1_3f8a$qnv                       ; 0x0336 st3@ (1,0x3f8a) EMITTED
        DB      083h,0c4h,004h,05eh,01fh,05dh,04dh,0cbh                                                 ; 0x033b
@Op5_0343$qnv:
        DB      0b8h,0ffh,0ffh,045h,055h,08bh,0ech,01eh                                                 ; 0x0343
        DB      08Eh,0D8h,033h,0C0h ; 0x034b
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x034f st3@ (1,0x4106) EMITTED
        DB      0C4h,05Eh,006h,026h,0C7h,047h,01Ch,000h,000h,0B8h,001h,000h,01Fh,05Dh,04Dh,0CBh ; 0x0354
@Op5_0364$qnv:
        DB      0b8h,0ffh,0ffh,045h,055h,08bh,0ech,01eh,08eh,0d8h,033h,0c0h                             ; 0x0364
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0370 st3@ (1,0x4106) EMITTED
        DB      083h,07Eh,00Eh,063h,075h,01Ah,0C4h,05Eh,006h,026h,083h,07Fh,016h,000h,07Ch,00Eh ; 0x0375
        DB      0FFh,076h,008h,0FFh,076h,006h,090h,00Eh,0E8h,06Bh,001h,083h,0C4h,004h,0EBh,009h ; 0x0385
        DB      0c4h,01eh,00ch,04fh,026h,0ffh,09fh,0c4h,002h,01fh,05dh,04dh,0cbh                        ; 0x0395
@Op5_03a2$qnv:
        DB      0b8h,0ffh,0ffh                                                                          ; 0x03a2
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x03a5
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x03ae st3@ (1,0x4106) EMITTED
        DB      01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x03b3
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x03c3 st3@ (1,0x4106) EMITTED
        DB      0C4h,05Eh,006h,026h,0C7h,047h,016h,001h,000h,0C4h,05Eh,006h,026h,0C7h,047h,018h ; 0x03c8
        DB      000h,000h,01Eh,068h,002h,002h,06Ah,002h,0C4h,05Eh,006h,026h,0FFh,077h,014h,026h ; 0x03d8
        DB      0FFh,077h,012h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,000h,004h,083h,0C4h,00Ah,01Eh ; 0x03e8
        DB      068h,008h,002h,06Ah,003h,0C4h,05Eh,006h,026h,0FFh,077h,014h,026h,0FFh,077h,012h ; 0x03f8
        DB      0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,000h,004h,083h,0C4h,00Ah,01Fh,05Dh,04Dh,0CBh ; 0x0408
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x0418
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0424 st3@ (1,0x4106) EMITTED
        DB      0C4h,05Eh,006h,026h,0C7h,047h,016h,000h,000h,0C4h,05Eh,006h,026h,0C7h,047h,018h ; 0x0429
        DB      000h,000h,01Eh,068h,00Bh,002h,06Ah,002h,0C4h,05Eh,006h,026h,0FFh,077h,014h,026h ; 0x0439
        DB      0FFh,077h,012h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,000h,004h,083h,0C4h,00Ah,01Eh ; 0x0449
        DB      068h,013h,002h,06Ah,003h,0C4h,05Eh,006h,026h,0FFh,077h,014h,026h,0FFh,077h,012h ; 0x0459
        DB      0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,000h,004h,083h,0C4h,00Ah,01Fh,05Dh,04Dh,0CBh ; 0x0469
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x0479
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0485 st3@ (1,0x4106) EMITTED
        DB      0C4h,05Eh,006h,026h,0FFh,047h,018h,0C4h,05Eh,006h,026h,083h,07Fh,018h,005h,07Dh ; 0x048a
        DB      004h,01Fh,05Dh,04Dh,0CBh,0C4h,05Eh,006h,026h,0C7h,047h,018h,000h,000h,01Fh,05Dh ; 0x049a
        DB      04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x04aa
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x04b8 st3@ (1,0x4106) EMITTED
        DB      056h,057h,08Bh,07Eh,006h,08Bh,0F7h,0EBh,013h,06Ah,011h,0C4h,01Eh,00Ch,04Fh,026h ; 0x04bd
        DB      0FFh,09Fh,05Ch,005h,083h,0C4h,002h,005h,0E9h,003h,08Bh,0F0h,03Bh,0F7h,074h,0E9h ; 0x04cd
        DB      06Ah,001h,06Ah,001h,056h,068h ; 0x04dd
        DB      0FFh,0FFh                           ; 0x04e3 | st2@ (5,0x0000) SELF2_DEBT (parked; DW OFFSET L0000 folds to 00 00)
        DB      068h,0FFh,0FFh,056h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,0BCh,002h,083h,0C4h,00Ch ; 0x04e5
        DB      05Fh,05Eh,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h ; 0x04f5
        DB      0B8h,008h,000h ; 0x0505
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0508 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 047h, 018h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 018h, 0c4h, 05eh; 0x050d
        DB 006h, 026h, 03bh, 047h, 01ah, 07dh, 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh; 0x051d
        DB 006h, 026h, 0c7h, 047h, 018h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 047h, 016h, 0c4h, 05eh; 0x052d
        DB 006h, 026h, 083h, 07fh, 016h, 038h, 07eh, 009h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 016h, 001h; 0x053d
        DB 000h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 016h, 005h, 013h, 000h, 050h, 01eh, 068h, 016h, 002h; 0x054d
        DB 016h, 08dh, 046h, 0f6h, 050h                                                        ; 0x055d
        CALL   FAR PTR _sprintf                                                                ; 0x0562 st3@ (1,0x2bdf) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 016h, 001h, 075h, 02ah, 016h, 08dh, 046h; 0x0567
        DB 0f6h, 050h, 06ah, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h, 0c4h; 0x0577
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 000h, 004h, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h; 0x0587
        DB 047h, 01ah, 01eh, 000h, 0e9h, 0c4h, 000h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 016h, 002h, 075h; 0x0597
        DB 02ah, 016h, 08dh, 046h, 0f6h, 050h, 06ah, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h; 0x05a7
        DB 0ffh, 077h, 012h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 000h, 004h, 083h, 0c4h, 00ah, 0c4h; 0x05b7
        DB 05eh, 006h, 026h, 0c7h, 047h, 01ah, 001h, 000h, 0e9h, 090h, 000h, 0c4h, 05eh, 006h, 026h, 083h; 0x05c7
        DB 07fh, 016h, 003h, 00fh, 08ch, 084h, 000h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 01ch, 000h, 075h; 0x05d7
        DB 037h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 016h, 003h, 075h, 02dh, 0c4h, 05eh, 006h, 026h, 0c7h; 0x05e7
        DB 047h, 01ch, 0f2h, 003h, 06ah, 001h, 06ah, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01ch, 068h; 0x05f7
        DB 0ffh, 0ffh, 068h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01ch, 0c4h, 01eh, 00ch, 04fh; 0x0607 | st2@ (5,0x0000) 
        DB 026h, 0ffh, 09fh, 0bch, 002h, 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0f6h, 050h, 06ah, 001h, 0c4h; 0x0617
        DB 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh; 0x0627
        DB 09fh, 000h, 004h, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 016h, 0bbh, 002h, 000h; 0x0637
        DB 099h, 0f7h, 0fbh, 00bh, 0d2h, 074h, 00bh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 00eh, 000h; 0x0647
        DB 0ebh, 009h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 001h, 000h, 08dh, 066h, 0feh, 01fh, 05dh; 0x0657
        DB 04dh, 0cbh                                                                          ; 0x0667
@Op5_0669$qnv  LABEL   BYTE
        DD     FAR PTR @Op5_0685$qnv                                                           ; 0x0669 st3@ (5,0x685) EMITTED
        DB 000h, 000h, 000h, 000h                                                                       ; 0x066d
        DD     FAR PTR @Op5_02ea$qnv                                                                    ; 0x0671 st3@ (5,0x2ea) EMITTED
        DD     FAR PTR @Op5_0343$qnv                                                                    ; 0x0675 st3@ (5,0x343) EMITTED
        DD     FAR PTR @Op5_0364$qnv                                                                    ; 0x0679 st3@ (5,0x364) EMITTED
        DD     FAR PTR @Op7_03ae$qnv                                                                    ; 0x067d st3@ (7,0x3ae) EMITTED
        DD     FAR PTR @Op5_03a2$qnv                                                                    ; 0x0681 st3@ (5,0x3a2) EMITTED
@Op5_0685$qnv:
        DB 01eh, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 032h, 000h, 03eh, 000h, 000h, 000h; 0x0685
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h, 003h, 000h           ; 0x0695
        DD     FAR PTR @Op5_02ea$qnv                                                                    ; 0x06a3 st3@ (5,0x2ea) EMITTED
        DB 005h, 000h, 042h, 000h, 041h, 062h, 06fh, 075h, 074h, 044h, 069h, 061h, 06ch, 06fh, 067h, 000h; 0x06a7
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x06b7
        DB 000h, 000h, 000h, 000h, 000h                                                                 ; 0x06c7
@Op5_06cc$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x06cc
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x06d8 st3@ (1,0x4106) EMITTED
        DB      066h,083h,07Eh,006h,000h,075h,014h,06Ah,010h ; 0x06dd
        CALL    FAR PTR @Op1_402a$qnv                       ; 0x06e6 st3@ (1,0x402a) EMITTED
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,074h,052h,0FFh,076h,008h ; 0x06eb
        DB      0FFh,076h,006h ; 0x06fb
        CALL    FAR PTR @Op24_0d20$qnv                       ; 0x06fe st3@ (24,0x0d20) EMITTED
        DB      083h,0C4h,004h,0C4h,05Eh,006h,026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,092h ; 0x0703
        DB      00Dh,0C4h,05Eh,006h,066h,026h,0C7h,047h,00Ch,010h,000h,000h,000h,0C4h,05Eh,006h ; 0x0713
        DB      026h,08Bh,047h,00Ch,0C1h,0E0h,002h,050h ; 0x0723
        CALL    FAR PTR @Op1_4080$qnv                       ; 0x072b st3@ (1,0x4080) EMITTED
        DB      083h,0C4h,002h,0C4h,05Eh,006h,026h,089h,057h,00Ah,026h,089h,047h,008h,0C4h,05Eh ; 0x0730
        DB      006h,066h,026h,0C7h,047h,004h,000h,000h,000h,000h,066h,036h,0FFh,006h,010h,000h ; 0x0740
        DB      08Bh,056h,008h,08Bh,046h,006h,01Fh,05Dh,04Dh,0CBh ; 0x0750
@Op5_075a$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x075a
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0766 st3@ (1,0x4106) EMITTED
        DB      066h,083h,07Eh,006h,000h,075h,014h,06Ah,010h ; 0x076b
        CALL    FAR PTR @Op1_402a$qnv                       ; 0x0774 st3@ (1,0x402a) EMITTED
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,074h,052h,0FFh,076h,008h ; 0x0779
        DB      0FFh,076h,006h ; 0x0789
        CALL    FAR PTR @Op24_0d20$qnv                       ; 0x078c st3@ (24,0x0d20) EMITTED
        DB      083h,0C4h,004h,0C4h,05Eh,006h,026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,092h ; 0x0791
        DB      00Dh,0C4h,05Eh,006h,066h,08Bh,046h,00Ah,066h,026h,089h,047h,00Ch,0C4h,05Eh,006h ; 0x07a1
        DB      026h,08Bh,047h,00Ch,0C1h,0E0h,002h,050h ; 0x07b1
        CALL    FAR PTR @Op1_4080$qnv                       ; 0x07b9 st3@ (1,0x4080) EMITTED
        DB      083h,0C4h,002h,0C4h,05Eh,006h,026h,089h,057h,00Ah,026h,089h,047h,008h,0C4h,05Eh ; 0x07be
        DB      006h,066h,026h,0C7h,047h,004h,000h,000h,000h,000h,066h,036h,0FFh,006h,010h,000h ; 0x07ce
        DB      08Bh,056h,008h,08Bh,046h,006h,01Fh,05Dh,04Dh,0CBh ; 0x07de
@Op5_07e8$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x07e8
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x07f4 st3@ (1,0x4106) EMITTED
        DB      056h,08Bh,076h,00Ah,066h,036h,0FFh,00Eh,010h,000h,066h,083h,07Eh,006h,000h,074h ; 0x07f9
        DB      032h,0C4h,05Eh,006h,026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,092h,00Dh,06Ah ; 0x0809
        DB      000h,0FFh,076h,008h,0FFh,076h,006h ; 0x0819
        CALL    FAR PTR @Op24_0d78$qnv                       ; 0x0820 st3@ (24,0x0d78) EMITTED
        DB      083h,0C4h,006h,0F7h,0C6h,001h,000h,074h,00Eh,0FFh,076h,008h,0FFh,076h,006h ; 0x0825
        CALL    FAR PTR @Op1_3f8a$qnv                       ; 0x0834 st3@ (1,0x3f8a) EMITTED
        DB      083h,0C4h,004h,05Eh,01Fh,05Dh,04Dh,0CBh ; 0x0839
@Op5_0841$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,00Ch,000h ; 0x0841
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x084e st3@ (1,0x4106) EMITTED
        DB      056h,0FFh,076h,00Ch,0FFh,076h,00Ah,0FFh,076h,008h,0FFh,076h,006h,09Ah,0FFh,0FFh ; 0x0853
        DB      000h,000h,083h,0C4h,008h,089h,056h,0F8h,089h,046h,0F6h,066h,083h,07Eh,0F6h,0FFh ; 0x0863
        DB      075h,016h,01Eh,068h,01Ah,002h ; 0x0873
        CALL    FAR PTR @Op29_1a6d$qnv                       ; 0x0879 st3@ (29,0x1a6d) EMITTED
        DB      083h,0C4h,004h,066h,0C7h,046h,0FAh,000h,000h,000h,000h,0EBh,075h,0C4h,05Eh,006h ; 0x087e
        DB      026h,0C4h,05Fh,008h,08Bh,046h,0F6h,0C1h,0E0h,002h,003h,0D8h,026h,08Bh,047h,002h ; 0x088e
        DB      026h,08Bh,017h,089h,046h,0FCh,089h,056h,0FAh,066h,08Bh,046h,0F6h,066h,089h,046h ; 0x089e
        DB      0F2h,0EBh,037h,08Bh,046h,0F2h,0C1h,0E0h,002h,0C4h,05Eh,006h,026h,08Bh,057h,00Ah ; 0x08ae
        DB      026h,003h,047h,008h,08Bh,0D8h,08Eh,0C2h,026h,08Bh,047h,006h,026h,08Bh,057h,004h ; 0x08be
        DB      0C4h,05Eh,006h,026h,0C4h,05Fh,008h,08Bh,076h,0F2h,0C1h,0E6h,002h,003h,0DEh,026h ; 0x08ce
        DB      089h,047h,002h,026h,089h,017h,066h,0FFh,046h,0F2h,0C4h,05Eh,006h,066h,026h,08Bh ; 0x08de
        DB      047h,004h,066h,048h,066h,03Bh,046h,0F2h,077h,0B9h,0C4h,05Eh,006h,066h,026h,0FFh ; 0x08ee
        DB      04Fh,004h,08Bh,056h,0FCh,08Bh,046h,0FAh,05Eh,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh ; 0x08fe
@Op5_090e$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x090e
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x091a st3@ (1,0x4106) EMITTED
        DB      0C4h,05Eh,006h,066h,026h,083h,07Fh,004h,000h,075h,016h,0FFh,076h,00Ch,0FFh,076h ; 0x091f
        DB      00Ah,0FFh,076h,008h,0FFh,076h,006h,09Ah,0FFh,0FFh,000h,000h,083h,0C4h,008h,0EBh ; 0x092f
        DB      017h,066h,06Ah,000h,0FFh,076h,00Ch,0FFh,076h,00Ah,0FFh,076h,008h,0FFh,076h,006h ; 0x093f
        DB      09Ah,0FFh,0FFh,000h,000h,083h,0C4h,00Ch,01Fh,05Dh,04Dh,0CBh ; 0x094f
@Op5_095b$qnv:
@MenuEntry@0$bctr$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x095b
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0967 st3@ (1,0x4106) EMITTED
        DB      056h,0C4h,05Eh,006h,066h,026h,08Bh,047h,004h,0C4h,05Eh,006h,066h,026h,03Bh,047h ; 0x096c
        DB      00Ch,072h,01Bh,0C4h,05Eh,006h,066h,026h,08Bh,047h,00Ch,066h,0D1h,0E0h,066h,050h ; 0x097c
        DB      0FFh,076h,008h,0FFh,076h,006h,09Ah,0FFh,0FFh,000h,000h,083h,0C4h,008h,0C4h,05Eh ; 0x098c
        DB      006h,026h,0C4h,05Fh,008h,006h,0C4h,076h,006h,026h,08Bh,044h,004h,0C1h,0E0h,002h ; 0x099c
        DB      003h,0D8h,08Bh,046h,00Ch,08Bh,056h,00Ah,007h,026h,089h,047h,002h,026h,089h,017h ; 0x09ac
        DB      0C4h,05Eh,006h,066h,026h,0FFh,047h,004h,05Eh,01Fh,05Dh,04Dh,0CBh ; 0x09bc
@Op5_09c9$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,004h,000h ; 0x09c9
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x09d6 st3@ (1,0x4106) EMITTED
        DB      056h,0C4h,05Eh,006h,066h,026h,08Bh,047h,004h,066h,03Bh,046h,00Eh,077h,00Fh,01Eh ; 0x09db
        DB      068h,059h,002h ; 0x09eb
        CALL    FAR PTR @Op29_1a6d$qnv                       ; 0x09ee st3@ (29,0x1a6d) EMITTED
        DB      083h,0C4h,004h,0E9h,0A0h,000h,0C4h,05Eh,006h,066h,026h,08Bh,047h,004h,0C4h,05Eh ; 0x09f3
        DB      006h,066h,026h,03Bh,047h,00Ch,072h,01Bh,0C4h,05Eh,006h,066h,026h,08Bh,047h,00Ch ; 0x0a03
        DB      066h,0D1h,0E0h,066h,050h,0FFh,076h,008h,0FFh,076h,006h,09Ah,0FFh,0FFh,000h,000h ; 0x0a13
        DB      083h,0C4h,008h,0C4h,05Eh,006h,066h,026h,08Bh,047h,004h,066h,089h,046h,0FAh,0EBh ; 0x0a23
        DB      037h,08Bh,046h,0FAh,0C1h,0E0h,002h,0C4h,05Eh,006h,026h,08Bh,057h,00Ah,026h,003h ; 0x0a33
        DB      047h,008h,08Bh,0D8h,08Eh,0C2h,026h,08Bh,047h,0FEh,026h,08Bh,057h,0FCh,0C4h,05Eh ; 0x0a43
        DB      006h,026h,0C4h,05Fh,008h,08Bh,076h,0FAh,0C1h,0E6h,002h,003h,0DEh,026h,089h,047h ; 0x0a53
        DB      002h,026h,089h,017h,066h,0FFh,04Eh,0FAh,066h,08Bh,046h,0FAh,066h,03Bh,046h,00Eh ; 0x0a63
        DB      077h,0BFh,0C4h,05Eh,006h,026h,0C4h,05Fh,008h,08Bh,046h,00Eh,0C1h,0E0h,002h,003h ; 0x0a73
        DB      0D8h,08Bh,046h,00Ch,08Bh,056h,00Ah,026h,089h,047h,002h,026h,089h,017h,0C4h,05Eh ; 0x0a83
        DB      006h,066h,026h,0FFh,047h,004h,05Eh,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh ; 0x0a93
@Op5_0aa1$qnv:
@RefArrayRemoveAt$qnvl:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,008h,000h ; 0x0aa1
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0aae st3@ (1,0x4106) EMITTED
        DB      056h,0C4h,05Eh,006h,066h,026h,08Bh,047h,004h,066h,03Bh,046h,00Ah,077h,016h,01Eh ; 0x0ab3
        DB      068h,086h,002h ; 0x0ac3
        CALL    FAR PTR @Op29_1a6d$qnv                       ; 0x0ac6 st3@ (29,0x1a6d) EMITTED
        DB      083h,0C4h,004h,066h,0C7h,046h,0FAh,000h,000h,000h,000h,0EBh,075h,0C4h,05Eh,006h ; 0x0acb
        DB      026h,0C4h,05Fh,008h,08Bh,046h,00Ah,0C1h,0E0h,002h,003h,0D8h,026h,08Bh,047h,002h ; 0x0adb
        DB      026h,08Bh,017h,089h,046h,0FCh,089h,056h,0FAh,066h,08Bh,046h,00Ah,066h,089h,046h ; 0x0aeb
        DB      0F6h,0EBh,037h,08Bh,046h,0F6h,0C1h,0E0h,002h,0C4h,05Eh,006h,026h,08Bh,057h,00Ah ; 0x0afb
        DB      026h,003h,047h,008h,08Bh,0D8h,08Eh,0C2h,026h,08Bh,047h,006h,026h,08Bh,057h,004h ; 0x0b0b
        DB      0C4h,05Eh,006h,026h,0C4h,05Fh,008h,08Bh,076h,0F6h,0C1h,0E6h,002h,003h,0DEh,026h ; 0x0b1b
        DB      089h,047h,002h,026h,089h,017h,066h,0FFh,046h,0F6h,0C4h,05Eh,006h,066h,026h,08Bh ; 0x0b2b
        DB      047h,004h,066h,048h,066h,03Bh,046h,0F6h,077h,0B9h,0C4h,05Eh,006h,066h,026h,0FFh ; 0x0b3b
        DB      04Fh,004h,08Bh,056h,0FCh,08Bh,046h,0FAh,05Eh,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh ; 0x0b4b
@Op5_0b5b$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,004h,000h ; 0x0b5b
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0b68 st3@ (1,0x4106) EMITTED
        DB      066h,0C7h,046h,0FAh,000h,000h,000h,000h,0EBh,031h,0C4h,05Eh,006h,026h,0C4h,05Fh ; 0x0b6d
        DB      008h,08Bh,046h,0FAh,0C1h,0E0h,002h,003h,0D8h,026h,08Bh,047h,002h,026h,08Bh,017h ; 0x0b7d
        DB      03Bh,046h,00Ch,075h,012h,03Bh,056h,00Ah,075h,00Dh,08Bh,056h,0FCh,08Bh,046h,0FAh ; 0x0b8d
        DB      08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh,066h,0FFh,046h,0FAh,0C4h,05Eh,006h,066h,026h ; 0x0b9d
        DB      08Bh,047h,004h,066h,03Bh,046h,0FAh,077h,0C1h,0BAh,0FFh,0FFh,0B8h,0FFh,0FFh,08Dh ; 0x0bad
        DB      066h,0FEh,01Fh,05Dh,04Dh,0CBh ; 0x0bbd
@Op5_0bc3$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,008h,000h ; 0x0bc3
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0bd0 st3@ (1,0x4106) EMITTED
        DB      056h,0C4h,05Eh,006h,066h,026h,08Bh,047h,00Ch,066h,03Bh,046h,00Ah,00Fh,083h,084h ; 0x0bd5
        DB      000h,08Bh,046h,00Ah,0C1h,0E0h,002h,050h ; 0x0be5
        CALL    FAR PTR @Op1_4080$qnv                       ; 0x0bed st3@ (1,0x4080) EMITTED
        DB      083h,0C4h,002h,089h,056h,0FCh,089h,046h,0FAh,066h,0C7h,046h,0F6h,000h,000h,000h ; 0x0bf2
        DB      000h,0EBh,02Ch,0C4h,05Eh,006h,026h,0C4h,05Fh,008h,08Bh,046h,0F6h,0C1h,0E0h,002h ; 0x0c02
        DB      003h,0D8h,026h,08Bh,047h,002h,026h,08Bh,017h,08Bh,05Eh,0F6h,0C1h,0E3h,002h,0C4h ; 0x0c12
        DB      076h,0FAh,003h,0F3h,026h,089h,044h,002h,026h,089h,014h,066h,0FFh,046h,0F6h,0C4h ; 0x0c22
        DB      05Eh,006h,066h,026h,08Bh,047h,00Ch,066h,03Bh,046h,0F6h,077h,0C6h,0C4h,05Eh,006h ; 0x0c32
        DB      026h,0FFh,077h,00Ah,026h,0FFh,077h,008h ; 0x0c42
        CALL    FAR PTR @Op1_3f8a$qnv                       ; 0x0c4a st3@ (1,0x3f8a) EMITTED
        DB      083h,0C4h,004h,0C4h,05Eh,006h,066h,08Bh,046h,0FAh,066h,026h,089h,047h,008h,0C4h ; 0x0c4f
        DB      05Eh,006h,066h,08Bh,046h,00Ah,066h,026h,089h,047h,00Ch,05Eh,08Dh,066h,0FEh,01Fh ; 0x0c5f
        DB      05Dh,04Dh,0CBh ; 0x0c6f
@Op5_0c72$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,004h,000h ; 0x0c72
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0c7f st3@ (1,0x4106) EMITTED
        DB      0FFh,076h,00Ch,0FFh,076h,00Ah,0FFh,076h,008h,0FFh,076h,006h,00Eh,0E8h,0C7h,0FEh ; 0x0c84
        DB      083h,0C4h,008h,089h,056h,0FCh,089h,046h,0FAh,066h,083h,07Eh,0FAh,0FFh,075h,021h ; 0x0c94
        DB      0FFh,076h,00Ch,0FFh,076h,00Ah,0FFh,076h,008h,0FFh,076h,006h,00Eh,0E8h,0A7h,0FCh ; 0x0ca4
        DB      083h,0C4h,008h,0C4h,05Eh,006h,066h,026h,08Bh,047h,004h,066h,048h,066h,089h,046h ; 0x0cb4
        DB      0FAh,08Bh,056h,0FCh,08Bh,046h,0FAh,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh ; 0x0cc4
@Op5_0cd2$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,004h,000h ; 0x0cd2
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0cdf st3@ (1,0x4106) EMITTED
        DB      0FFh,076h,00Ch,0FFh,076h,00Ah,0FFh,076h,008h,0FFh,076h,006h,00Eh,0E8h,067h,0FEh ; 0x0ce4
        DB      083h,0C4h,008h,089h,056h,0FCh,089h,046h,0FAh,066h,083h,07Eh,0FAh,0FFh,075h,01Fh ; 0x0cf4
        DB      066h,0FFh,076h,00Eh,0FFh,076h,00Ch,0FFh,076h,00Ah,0FFh,076h,008h,0FFh,076h,006h ; 0x0d04
        DB      00Eh,0E8h,0B1h,0FCh,083h,0C4h,00Ch,066h,08Bh,046h,00Eh,066h,089h,046h,0FAh,08Bh ; 0x0d14
        DB      056h,0FCh,08Bh,046h,0FAh,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh ; 0x0d24
@Op5_0d30$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,004h,000h ; 0x0d30
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0d3d st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 009h, 0feh; 0x0d42
        DB 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 0ffh, 075h, 01bh; 0x0d52
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 09ch, 0fbh; 0x0d62
        DB 083h, 0c4h, 008h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 08bh, 056h, 0fch, 08bh, 046h; 0x0d72
        DB 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                   ; 0x0d82
@Op5_0d8a$qnv  LABEL   BYTE
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                   ; 0x0d8a (split tail)
        DD     FAR PTR @Op5_07e8$qnv                                                           ; 0x0d92 st3@ (5,0x7e8) EMITTED
        DD     FAR PTR @Op24_0e62$qnv                                                                   ; 0x0d96 st3@ (24,0xe62) EMITTED

SEG05C ENDS
        END
