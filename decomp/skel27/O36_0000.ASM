; O36_0000.ASM - MAIN16.DLL ord-36 cell [0x0000,0x07d0) = 2000 B (seg 36 gid 0x1118, unlock_launcher band).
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
        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op22_0a1c$qnv:FAR
        EXTRN   @Op22_0a80$qnv:FAR
        EXTRN   @Op24_0f0e$qnv:FAR
        EXTRN   @Op5_06cc$qnv:FAR
        EXTRN   @Op5_075a$qnv:FAR
        EXTRN   @Op5_07e8$qnv:FAR
        EXTRN   @Op5_0841$qnv:FAR
        EXTRN   @Op5_090e$qnv:FAR
        EXTRN   @Op5_09c9$qnv:FAR
        EXTRN   @Op5_0aa1$qnv:FAR
        EXTRN   @Op5_0b5b$qnv:FAR
        EXTRN   @Op5_0c72$qnv:FAR
        EXTRN   @Op5_0cd2$qnv:FAR
        EXTRN   @Op5_0d30$qnv:FAR
        EXTRN   @Op6_1749$qnv:FAR
; PUBLICS (cross-ordinal inbound demand only):
        PUBLIC  @Op36_0015$qnv,@Op36_00e2$qnv,@Op36_0141$qnv,@Op36_0279$qnv
        PUBLIC  @Op36_0536$qnv,@Op36_05bd$qnv,@Op36_0638$qnv,@Op36_0691$qnv
        PUBLIC  @Op36_071c$qnv,@Op36_0788$qnv
; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG36C SEGMENT WORD PUBLIC 'CODE'
; MINTS T9 (boot-33 tranche, lane Tq9): @Op36_07c4$qnv
; (zero image bytes; header-list PUBLIC - the 028 sec-1 law).
        PUBLIC  @Op36_07c4$qnv
        ASSUME  cs:SEG36C
; G2 RECORD DEBTS (raw bytes match the target image;
; records bind at the G2 cutover per the ord-56 twin law):
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x0000
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x000c st3@ (1,0x4106) EMITTED
        DB      01Fh,05Dh,04Dh,0CBh ; 0x0011
@Op36_0015$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x0015
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0021 st3@ (1,0x4106) EMITTED
        DB      056h,08Bh,076h,00Ah,066h,036h,0FFh,00Eh,010h,000h,066h,083h,07Eh,006h,000h,074h ; 0x0026
        DB      032h,0C4h,05Eh,006h,026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,0EAh,021h,06Ah ; 0x0036
        DB      000h,0FFh,076h,008h,0FFh,076h,006h ; 0x0046
        CALL    FAR PTR @Op5_07e8$qnv                       ; 0x004d st3@ (5,0x07e8) EMITTED
        DB      083h,0C4h,006h,0F7h,0C6h,001h,000h,074h,00Eh,0FFh,076h,008h,0FFh,076h,006h ; 0x0052
        CALL    FAR PTR @Op1_3f8a$qnv                       ; 0x0061 st3@ (1,0x3f8a) EMITTED
        DB      083h,0C4h,004h,05Eh,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh ; 0x0066
        DB      08Eh,0D8h,0B8h,004h,000h ; 0x0076
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x007b st3@ (1,0x4106) EMITTED
        DB      066h,08Bh,046h,00Ah,066h,089h,046h,0FAh,0FFh,076h,0FCh,0FFh,076h,0FAh,0FFh,076h ; 0x0080
        DB      008h,0FFh,076h,006h ; 0x0090
        CALL    FAR PTR @Op5_0b5b$qnv                       ; 0x0094 st3@ (5,0x0b5b) EMITTED
        DB      066h,0C1h,0E0h,010h,066h,00Fh,0ACh,0D0h,010h,083h,0C4h,008h,066h,083h,0F8h,0FFh ; 0x0099
        DB      074h,005h,0B8h,001h,000h,0EBh,002h,033h,0C0h,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh ; 0x00a9
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x00b9
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x00c5 st3@ (1,0x4106) EMITTED
        DB      0FFh,076h,00Ch,0FFh,076h,00Ah,0FFh,076h,008h,0FFh,076h,006h ; 0x00ca
        CALL    FAR PTR @Op5_0b5b$qnv                       ; 0x00d6 st3@ (5,0x0b5b) EMITTED
        DB      083h,0C4h,008h,01Fh,05Dh,04Dh,0CBh ; 0x00db
@Op36_00e2$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,004h,000h ; 0x00e2
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x00ef st3@ (1,0x4106) EMITTED
        DB      066h,0C7h,046h,0FAh,000h,000h,000h,000h,0EBh,022h,0C4h,05Eh,006h,026h,0C4h,05Fh ; 0x00f4
        DB      008h,08Bh,046h,0FAh,0C1h,0E0h,002h,003h,0D8h,026h,0FFh,077h,002h,026h,0FFh,037h ; 0x0104
        CALL    FAR PTR @Op1_3f8a$qnv                       ; 0x0114 st3@ (1,0x3f8a) EMITTED
        DB      083h,0C4h,004h,066h,0FFh,046h,0FAh,0C4h,05Eh,006h,066h,026h,08Bh,047h,004h,066h ; 0x0119
        DB      03Bh,046h,0FAh,077h,0D0h,0C4h,05Eh,006h,066h,026h,0C7h,047h,004h,000h,000h,000h ; 0x0129
        DB      000h,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh ; 0x0139
@Op36_0141$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,004h,000h ; 0x0141
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x014e st3@ (1,0x4106) EMITTED
        DB      056h,066h,08Bh,046h,00Ah,066h,03Bh,046h,006h,00Fh,084h,0ABh,000h,0C4h,05Eh,00Ah ; 0x0153
        DB      066h,026h,08Bh,047h,00Ch,0C4h,05Eh,006h,066h,026h,03Bh,047h,00Ch,076h,041h,0C4h ; 0x0163
        DB      05Eh,00Ah,066h,026h,08Bh,047h,00Ch,0C4h,05Eh,006h,066h,026h,089h,047h,00Ch,0C4h ; 0x0173
        DB      05Eh,006h,026h,0FFh,077h,00Ah,026h,0FFh,077h,008h ; 0x0183
        CALL    FAR PTR @Op1_3f8a$qnv                       ; 0x018d st3@ (1,0x3f8a) EMITTED
        DB      083h,0C4h,004h,0C4h,05Eh,006h,026h,08Bh,047h,00Ch,0C1h,0E0h,002h,050h ; 0x0192
        CALL    FAR PTR @Op1_4080$qnv                       ; 0x01a0 st3@ (1,0x4080) EMITTED
        DB      083h,0C4h,002h,0C4h,05Eh,006h,026h,089h,057h,00Ah,026h,089h,047h,008h,0C4h,05Eh ; 0x01a5
        DB      00Ah,066h,026h,08Bh,047h,004h,0C4h,05Eh,006h,066h,026h,089h,047h,004h,066h,0C7h ; 0x01b5
        DB      046h,0FAh,000h,000h,000h,000h,0EBh,030h,0C4h,05Eh,00Ah,026h,0C4h,05Fh,008h,08Bh ; 0x01c5
        DB      046h,0FAh,0C1h,0E0h,002h,003h,0D8h,026h,08Bh,047h,002h,026h,08Bh,017h,0C4h,05Eh ; 0x01d5
        DB      006h,026h,0C4h,05Fh,008h,08Bh,076h,0FAh,0C1h,0E6h,002h,003h,0DEh,026h,089h,047h ; 0x01e5
        DB      002h,026h,089h,017h,066h,0FFh,046h,0FAh,0C4h,05Eh,006h,066h,026h,08Bh,047h,004h ; 0x01f5
        DB      066h,03Bh,046h,0FAh,077h,0C2h,08Bh,056h,008h,08Bh,046h,006h,05Eh,08Dh,066h,0FEh ; 0x0205
        DB      01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,004h ; 0x0215
        DB      000h ; 0x0225
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0226 st3@ (1,0x4106) EMITTED
        DB      066h,08Bh,046h,00Ah,066h,089h,046h,0FAh,066h,0FFh,076h,0FAh,0FFh,076h,008h,0FFh ; 0x022b
        DB      076h,006h ; 0x023b
        CALL    FAR PTR @Op24_0f0e$qnv                       ; 0x023d st3@ (24,0x0f0e) EMITTED
        DB      083h,0C4h,008h,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh ; 0x0242
        DB      0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x0252
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0258 st3@ (1,0x4106) EMITTED
        DB      066h,0FFh,076h,00Eh,0FFh,076h,00Ch,0FFh,076h,00Ah,0FFh,076h,008h,0FFh,076h,006h ; 0x025d
        CALL    FAR PTR @Op5_09c9$qnv                       ; 0x026d st3@ (5,0x09c9) EMITTED
        DB      083h,0C4h,00Ch,01Fh,05Dh,04Dh,0CBh ; 0x0272
@Op36_0279$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x0279
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0285 st3@ (1,0x4106) EMITTED
        DB      066h,083h,07Eh,006h,000h,075h,014h,06Ah,010h ; 0x028a
        CALL    FAR PTR @Op1_402a$qnv                       ; 0x0293 st3@ (1,0x402a) EMITTED
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,074h,01Ch,0FFh,076h,008h ; 0x0298
        DB      0FFh,076h,006h ; 0x02a8
        CALL    FAR PTR @Op5_06cc$qnv                       ; 0x02ab st3@ (5,0x06cc) EMITTED
        DB      083h,0C4h,004h,0C4h,05Eh,006h,026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,0EAh ; 0x02b0
        DB      021h,066h,036h,0FFh,006h,010h,000h,08Bh,056h,008h,08Bh,046h,006h,01Fh,05Dh,04Dh ; 0x02c0
        DB      0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x02d0
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x02dd st3@ (1,0x4106) EMITTED
        DB      066h,083h,07Eh,006h,000h,075h,014h,06Ah,010h ; 0x02e2
        CALL    FAR PTR @Op1_402a$qnv                       ; 0x02eb st3@ (1,0x402a) EMITTED
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,074h,020h,066h,0FFh,076h ; 0x02f0
        DB      00Ah,0FFh,076h,008h,0FFh,076h,006h ; 0x0300
        CALL    FAR PTR @Op5_075a$qnv                       ; 0x0307 st3@ (5,0x075a) EMITTED
        DB      083h,0C4h,008h,0C4h,05Eh,006h,026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,0EAh ; 0x030c
        DB      021h,066h,036h,0FFh,006h,010h,000h,08Bh,056h,008h,08Bh,046h,006h,01Fh,05Dh,04Dh ; 0x031c
        DB      0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x032c
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0339 st3@ (1,0x4106) EMITTED
        DB      0FFh,076h,00Ch,0FFh,076h,00Ah,0FFh,076h,008h,0FFh,076h,006h ; 0x033e
        CALL    FAR PTR @Op5_0841$qnv                       ; 0x034a st3@ (5,0x0841) EMITTED
        DB      083h,0C4h,008h,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh ; 0x034f
        DB      0D8h,033h,0C0h ; 0x035f
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0362 st3@ (1,0x4106) EMITTED
        DB      0FFh,076h,00Ch,0FFh,076h,00Ah,0FFh,076h,008h,0FFh,076h,006h ; 0x0367
        CALL    FAR PTR @Op5_090e$qnv                       ; 0x0373 st3@ (5,0x090e) EMITTED
        DB      083h,0C4h,008h,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh ; 0x0378
        DB      0D8h,033h,0C0h ; 0x0388
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x038b st3@ (1,0x4106) EMITTED
        DB      066h,06Ah,000h,0FFh,076h,008h,0FFh,076h,006h ; 0x0390
        CALL    FAR PTR @Op5_0aa1$qnv                       ; 0x0399 st3@ (5,0x0aa1) EMITTED
        DB      083h,0C4h,008h,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh ; 0x039e
        DB      0D8h,033h,0C0h ; 0x03ae
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x03b1 st3@ (1,0x4106) EMITTED
        DB      0C4h,05Eh,006h,066h,026h,08Bh,047h,004h,066h,048h,066h,050h,0FFh,076h,008h,0FFh ; 0x03b6
        DB      076h,006h ; 0x03c6
        CALL    FAR PTR @Op5_0aa1$qnv                       ; 0x03c8 st3@ (5,0x0aa1) EMITTED
        DB      083h,0C4h,008h,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh ; 0x03cd
        DB      0D8h,033h,0C0h ; 0x03dd
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x03e0 st3@ (1,0x4106) EMITTED
        DB      0FFh,076h,00Ch,0FFh,076h,00Ah,0FFh,076h,008h,0FFh,076h,006h ; 0x03e5
        CALL    FAR PTR @Op5_0c72$qnv                       ; 0x03f1 st3@ (5,0x0c72) EMITTED
        DB      083h,0C4h,008h,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh ; 0x03f6
        DB      0D8h,033h,0C0h ; 0x0406
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0409 st3@ (1,0x4106) EMITTED
        DB      066h,0FFh,076h,00Eh,0FFh,076h,00Ch,0FFh,076h,00Ah,0FFh,076h,008h,0FFh,076h,006h ; 0x040e
        CALL    FAR PTR @Op5_0cd2$qnv                       ; 0x041e st3@ (5,0x0cd2) EMITTED
        DB      083h,0C4h,00Ch,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh ; 0x0423
        DB      0D8h,033h,0C0h ; 0x0433
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0436 st3@ (1,0x4106) EMITTED
        DB      0FFh,076h,00Ch,0FFh,076h,00Ah,0FFh,076h,008h,0FFh,076h,006h ; 0x043b
        CALL    FAR PTR @Op5_0d30$qnv                       ; 0x0447 st3@ (5,0x0d30) EMITTED
        DB      083h,0C4h,008h,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh ; 0x044c
        DB      0D8h,0B8h,004h,000h ; 0x045c
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0460 st3@ (1,0x4106) EMITTED
        DB      066h,08Bh,046h,00Ah,066h,089h,046h,0FAh,0FFh,076h,0FCh,0FFh,076h,0FAh,0FFh,076h ; 0x0465
        DB      008h,0FFh,076h,006h ; 0x0475
        CALL    FAR PTR @Op5_0b5b$qnv                       ; 0x0479 st3@ (5,0x0b5b) EMITTED
        DB      083h,0C4h,008h,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh,0B8h,0FFh,0FFh,045h,055h,08Bh ; 0x047e
        DB      0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x048e
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0494 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                              ; 0x0499
        DD     FAR PTR @Op6_1749$qnv                                                           ; 0x049d st3@ (6,0x1749) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh; 0x04a1
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 09dh, 004h; 0x04b1
        DB 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h        ; 0x04c1
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x04ce st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                              ; 0x04d3
        DD     FAR PTR @Op6_1749$qnv                                                           ; 0x04d7 st3@ (6,0x1749) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh; 0x04db
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0d7h, 004h; 0x04eb
        DB 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h        ; 0x04fb
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0508 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                              ; 0x050d
        DD     FAR PTR @Op6_1749$qnv                                                           ; 0x0511 st3@ (6,0x1749) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh; 0x0515
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 011h, 005h; 0x0525
        DB 000h                                                                                ; 0x0535
@Op36_0536$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x0536
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0542 st3@ (1,0x4106) EMITTED
        DB      066h,083h,07Eh,006h,000h,075h,014h,06Ah,012h ; 0x0547
        CALL    FAR PTR @Op1_402a$qnv                       ; 0x0550 st3@ (1,0x402a) EMITTED
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,074h,04Bh,0FFh,076h,00Ch ; 0x0555
        DB      0FFh,076h,00Ah,0FFh,076h,008h,0FFh,076h,006h ; 0x0565
        CALL    FAR PTR @Op22_0a1c$qnv                       ; 0x056e st3@ (22,0x0a1c) EMITTED
        DB      083h,0C4h,008h,0C4h,05Eh,006h,026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,0CCh ; 0x0573
        DB      007h,0C4h,05Eh,006h,08Bh,046h,00Eh,026h,089h,047h,00Eh,0C4h,05Eh,006h,08Bh,046h ; 0x0583
        DB      010h,026h,089h,047h,00Ch,0C4h,05Eh,006h,066h,026h,0C7h,047h,008h,000h,000h,000h ; 0x0593
        DB      000h,0C4h,05Eh,006h,026h,0C7h,047h,010h,001h,000h,066h,036h,0FFh,006h,010h,000h ; 0x05a3
        DB      08Bh,056h,008h,08Bh,046h,006h,01Fh,05Dh,04Dh,0CBh ; 0x05b3
@Op36_05bd$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x05bd
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x05c9 st3@ (1,0x4106) EMITTED
        DB      056h,08Bh,076h,00Ah,066h,036h,0FFh,00Eh,010h,000h,066h,083h,07Eh,006h,000h,074h ; 0x05ce
        DB      054h,0C4h,05Eh,006h,026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,0CCh,007h,0C4h ; 0x05de
        DB      05Eh,006h,066h,026h,083h,07Fh,008h,000h,074h,017h,0C4h,05Eh,006h,026h,0FFh,077h ; 0x05ee
        DB      00Ah,026h,0FFh,077h,008h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,0B4h,000h,083h,0C4h ; 0x05fe
        DB      004h,06Ah,000h,0FFh,076h,008h,0FFh,076h,006h ; 0x060e
        CALL    FAR PTR @Op22_0a80$qnv                       ; 0x0617 st3@ (22,0x0a80) EMITTED
        DB      083h,0C4h,006h,0F7h,0C6h,001h,000h,074h,00Eh,0FFh,076h,008h,0FFh,076h,006h ; 0x061c
        CALL    FAR PTR @Op1_3f8a$qnv                       ; 0x062b st3@ (1,0x3f8a) EMITTED
        DB      083h,0C4h,004h,05Eh,01Fh,05Dh,04Dh,0CBh ; 0x0630
@Op36_0638$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x0638
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0644 st3@ (1,0x4106) EMITTED
        DB      0C4h,05Eh,006h,066h,026h,083h,07Fh,008h,000h,074h,017h,0C4h,05Eh,006h,026h,0FFh ; 0x0649
        DB      077h,00Ah,026h,0FFh,077h,008h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,0B4h,000h,083h ; 0x0659
        DB      0C4h,004h,0C4h,05Eh,006h,066h,026h,0FFh,077h,00Ch,0FFh,076h,00Ah,0C4h,01Eh,00Ch ; 0x0669
        DB      04Fh,026h,0FFh,09Fh,0B0h,000h,083h,0C4h,006h,0C4h,05Eh,006h,026h,089h,057h,00Ah ; 0x0679
        DB      026h,089h,047h,008h,01Fh,05Dh,04Dh,0CBh ; 0x0689
@Op36_0691$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,002h,000h ; 0x0691
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x069e st3@ (1,0x4106) EMITTED
        DB      0C4h,05Eh,006h,08Bh,046h,00Ah,026h,089h,047h,00Eh,0C4h,05Eh,006h,08Bh,046h,00Ch ; 0x06a3
        DB      026h,089h,047h,00Ch,0C4h,05Eh,006h,066h,026h,083h,07Fh,008h,000h,074h,053h,0C4h ; 0x06b3
        DB      05Eh,006h,026h,0FFh,077h,00Ah,026h,0FFh,077h,008h,0C4h,01Eh,00Ch,04Fh,026h,0FFh ; 0x06c3
        DB      09Fh,0ACh,000h,083h,0C4h,004h,089h,046h,0FCh,0C4h,05Eh,006h,026h,0FFh,077h,00Ah ; 0x06d3
        DB      026h,0FFh,077h,008h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,0B4h,000h,083h,0C4h,004h ; 0x06e3
        DB      0C4h,05Eh,006h,066h,026h,0FFh,077h,00Ch,0FFh,076h,0FCh,0C4h,01Eh,00Ch,04Fh,026h ; 0x06f3
        DB      0FFh,09Fh,0B0h,000h,083h,0C4h,006h,0C4h,05Eh,006h,026h,089h,057h,00Ah,026h,089h ; 0x0703
        DB      047h,008h,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh ; 0x0713
@Op36_071c$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x071c
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0728 st3@ (1,0x4106) EMITTED
        DB      0C4h,05Eh,006h,066h,026h,083h,07Fh,008h,000h,075h,00Bh,0C4h,05Eh,006h,026h,0C7h ; 0x072d
        DB      047h,010h,001h,000h,0EBh,041h,0C4h,05Eh,006h,026h,0FFh,077h,00Ah,026h,0FFh,077h ; 0x073d
        DB      008h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,0ACh,000h,083h,0C4h,004h,0C4h,05Eh,006h ; 0x074d
        DB      026h,089h,047h,010h,0C4h,05Eh,006h,026h,0FFh,077h,00Ah,026h,0FFh,077h,008h,0C4h ; 0x075d
        DB      01Eh,00Ch,04Fh,026h,0FFh,09Fh,0B4h,000h,083h,0C4h,004h,0C4h,05Eh,006h,066h,026h ; 0x076d
        DB      0C7h,047h,008h,000h,000h,000h,000h,01Fh,05Dh,04Dh,0CBh ; 0x077d
@Op36_0788$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h ; 0x0788
        CALL    FAR PTR @Op1_4106$qnv                       ; 0x0794 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 010h, 001h, 074h, 01dh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h; 0x0799
        DB 010h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 084h, 0feh, 083h, 0c4h, 006h, 0c4h, 05eh; 0x07a9
        DB 006h, 026h, 0c7h, 047h, 010h, 001h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x07b9
@Op36_07c4$qnv  LABEL   BYTE
        DB 0ffh, 0ffh, 000h, 000h, 000h                                     ; 0x07c4 (split tail)
        DB 000h, 000h, 000h                                                                    ; 0x07c9
        DD     FAR PTR @Op36_05bd$qnv                                                          ; 0x07cc st3@ (36,0x5bd) EMITTED

SEG36C ENDS
        END
