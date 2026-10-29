; S2TAIL.ASM - MAIN16 seg-2 (ord 2) DB-verbatim cell [0x1ba7,0x1e77) = 720 B.
; Ticket 003-seg2-lane, run 20261023-2028, loop session 28.
; Method = the ord-56 twin law (T00E8A2D, 2026-10-22): target
; bytes verbatim, labels at exact offsets, far calls mnemonic
; (9a + 4 linker-supplied operand bytes, T0000E8-boot-proven),
; in-segment non-add OFFSET sites as DB 0FFh,0FFh + parked
; SELF2_DEBT (the FOLD law, boot-proven 00:24: offset-0 DW OFFSET
; folds to 00 00 with no FIXUPP; non-zero renders value + record);
; DGROUP-IMM / st2-add / st5 PTR32 sites ride raw + tagged DEBT (G2
; cutover).
; PROVIDERS (EXTRN demands):
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   UNLOCKSEGMENT:FAR
        EXTRN   @Op23_16d5$qnv:FAR
        EXTRN   @Op2_046d$qnv:FAR
        EXTRN   @Op2_158f$qnv:FAR
        EXTRN   @Op2_1632$qnv:FAR
        EXTRN   @Op2_1793$qnv:FAR
        EXTRN   @Op2_17d2$qnv:FAR
        EXTRN   @Op2_17f2$qnv:FAR
        EXTRN   @Op2_18d8$qnv:FAR
        EXTRN   @Op2_18ed$qnv:FAR
        EXTRN   @Op2_1902$qnv:FAR
        EXTRN   @Op2_1919$qnv:FAR
        EXTRN   @Op2_1954$qnv:FAR
        EXTRN   @Op2_19ec$qnv:FAR
        EXTRN   @Op2_1b92$qnv:FAR
; PUBLICS (entry names + cross-ordinal/cross-cell demands):
        PUBLIC  @Op2_1ba7$qnv,@Op2_1beb$qnv,@Op2_1c00$qnv,@Op2_1c15$qnv, _O2_1d86
        PUBLIC  @Op2_1c2a$qnv,@Op2_1c3f$qnv,@Op2_1c54$qnv,@Op2_1c6b$qnv
        PUBLIC  @Op2_1c82$qnv,@Op2_1cc0$qnv,@Op2_1cfe$qnv,@Op2_1d1a$qnv
        PUBLIC  @Op2_1d4a$qnv,@Op2_1d86$qnv,@Op2_1d9d$qnv,@Op2_1deb$qnv
        PUBLIC  LIBMAIN,__WEP
; 002-wire-compose (org 20261023-2124): the wiring flip - PUBLICDLL is
; directive-only (zero image bytes, zero records); TLINK emits the
; movable entry 03 cd 3f 02 00 1e (seg2:0x1e00, the corrected R4) +
; resident name _SCRIPTMAIN=2, mirroring boot-proven publicdll WEP.
; 001-flags-seams (org 20261023-2235, tool-measured): the route is
; PROVEN - the 22:33 entry-2 was 03 cd 3f 02 07 1e: flags byte 03 in
; BOTH files (the session-29 "flags 0x07 vs 0x00" was a little-endian
; misread of the OFFSET low byte), i.e. the only entry diff was the
; +7 seam shifting _SCRIPTMAIN to 0x1e07. With SEG02C now BYTE-declared
; (end-pad law, this session) ord-2 lands 7,799 and _SCRIPTMAIN at
; 0x1e00 byte-exact. PUBLICDLL must STAY: it feeds the resident-name
; pairing _SCRIPTMAIN=2 (target resident table). The DEF EXPORTS
; fallback is RETIRED - never wire it alongside PUBLICDLL.
        PUBLICDLL _SCRIPTMAIN
; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG02C SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG02C
; G2 RECORD DEBTS (raw bytes match the target image;
; records bind at the G2 cutover per the ord-56 twin law):
; DEBT 0x1ba8 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x1bda f1=02h f2=04h op=00 00 -> (2,0x1cfe) ADD_DEBT
; DEBT 0x1bec f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x1c01 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x1c16 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x1c2b f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x1c40 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x1d87 f1=02h f2=00h op=ff ff -> (57,0x88) DGR_DEBT
; DEBT 0x1dab f1=02h f2=00h op=ff ff -> (57,0x8a) DGR_DEBT
; DEBT 0x1dd2 f1=02h f2=00h op=ff ff -> (57,0x8a) DGR_DEBT
; DEBT 0x1dec f1=02h f2=00h op=ff ff -> (57,0x8a) DGR_DEBT
; DEBT 0x1e01 f1=02h f2=00h op=ff ff -> (57,0x8a) DGR_DEBT
; DEBT 0x1e6b f1=02h f2=00h op=ff ff -> (2,0x1daa) SELF2_DEBT
; DEBT 0x1e71 f1=05h f2=00h op=ff ff 1f 5d -> (2,0x1deb) PTR32_DEBT
@Op2_1ba7$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1ba7
        CALL    FAR PTR @Op1_4106$qnv
        DB      066h,083h,07Eh,006h,000h,075h,014h,06Ah,004h; 0x1bb8
        CALL    FAR PTR @Op1_402a$qnv
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,074h,00Eh,0C4h,05Eh,006h; 0x1bc6
        DB      026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,006h,01Dh,08Bh,056h,008h,08Bh,046h; 0x1bd6
        DB      006h,01Fh,05Dh,04Dh,0CBh; 0x1be6
@Op2_1beb$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1beb
        CALL    FAR PTR @Op1_4106$qnv
        DB      01Fh,05Dh,04Dh,0CBh; 0x1bfc
@Op2_1c00$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1c00
        CALL    FAR PTR @Op1_4106$qnv
        DB      01Fh,05Dh,04Dh,0CBh; 0x1c11
@Op2_1c15$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1c15
        CALL    FAR PTR @Op1_4106$qnv
        DB      01Fh,05Dh,04Dh,0CBh; 0x1c26
@Op2_1c2a$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1c2a
        CALL    FAR PTR @Op1_4106$qnv
        DB      01Fh,05Dh,04Dh,0CBh; 0x1c3b
@Op2_1c3f$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1c3f
        CALL    FAR PTR @Op1_4106$qnv
        DB      01Fh,05Dh,04Dh,0CBh; 0x1c50
@Op2_1c54$qnv:
        DB      004h,000h,010h,020h,00Ah,000h; 0x1c54
        DD      @Op2_1cc0$qnv
        DB      054h,065h,078h,074h,042h,075h,066h,066h,065h,072h,020h,02Ah,000h; 0x1c5e
@Op2_1c6b$qnv:
        DB      004h,000h,010h,020h,00Ah,000h; 0x1c6b
        DD      @Op2_1c82$qnv
        DB      054h,065h,078h,074h,045h,073h,063h,061h,070h,065h,020h,02Ah,000h; 0x1c75
@Op2_1c82$qnv:
        DB      018h,000h,003h,000h,026h,000h,000h,000h,073h,010h,032h,000h,036h,000h,000h,000h; 0x1c82
        DB      10 dup(000h)            ; 0x1c92 zero run
        DB      001h,000h,001h,000h; 0x1c9c
        DD      @Op2_158f$qnv
        DB      005h,000h,03Ah,000h,054h,065h,078h,074h,045h,073h,063h,061h,070h,065h,000h,000h; 0x1ca4
        DB      12 dup(000h)            ; 0x1cb4 zero run
@Op2_1cc0$qnv:
        DB      014h,000h,003h,000h,026h,000h,000h,000h,073h,010h,032h,000h,036h,000h,000h,000h; 0x1cc0
        DB      10 dup(000h)            ; 0x1cd0 zero run
        DB      001h,000h,001h,000h; 0x1cda
        DD      @Op2_046d$qnv
        DB      005h,000h,03Ah,000h,054h,065h,078h,074h,042h,075h,066h,066h,065h,072h,000h,000h; 0x1ce2
        DB      12 dup(000h)            ; 0x1cf2 zero run
@Op2_1cfe$qnv:
        DD      @Op2_1d1a$qnv
        DB      4 dup(000h)             ; 0x1d02 zero run
        DD      @Op2_1beb$qnv
        DD      @Op2_1c00$qnv
        DD      @Op2_1c15$qnv
        DD      @Op2_1c2a$qnv
        DD      @Op2_1c3f$qnv
@Op2_1d1a$qnv:
        DB      004h,000h,003h,000h,01Ah,000h,000h,000h,051h,010h,028h,000h,02Ch,000h,000h,000h; 0x1d1a
        DB      10 dup(000h)            ; 0x1d2a zero run
        DB      054h,065h,078h,074h,04Eh,06Fh,074h,069h,066h,069h,065h,072h,000h,000h,000h,000h; 0x1d34
        DB      6 dup(000h)             ; 0x1d44 zero run
@Op2_1d4a$qnv:
        DD      @Op2_1c82$qnv
        DB      4 dup(000h)             ; 0x1d4e zero run
        DD      @Op2_158f$qnv
        DD      @Op2_1d86$qnv
        DD      @Op2_1632$qnv
        DD      @Op2_17d2$qnv
        DD      @Op2_1793$qnv
        DD      @Op2_17f2$qnv
        DD      @Op2_18d8$qnv
        DD      @Op2_18ed$qnv
        DD      @Op2_1902$qnv
        DD      @Op2_1919$qnv
        DD      @Op2_1954$qnv
        DD      @Op2_19ec$qnv
        DD      @Op2_1b92$qnv
@Op2_1d86$qnv:
_O2_1d86:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1d86
        CALL    FAR PTR @Op1_4106$qnv
        DB      0B0h,001h,01Fh,05Dh,04Dh,0CBh; 0x1d97
@Op2_1d9d$qnv:
        DD      @Op2_1cc0$qnv
        DB      4 dup(000h)             ; 0x1da1 zero run
        DD      @Op2_046d$qnv
        DB      000h; 0x1da9
LIBMAIN:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1daa
        CALL    FAR PTR @Op1_4106$qnv
        DB      083h,07Eh,00Ah,000h,076h,007h,06Ah,0FFh; 0x1dbb
        CALL    FAR PTR UNLOCKSEGMENT
        DB      0B8h,001h,000h,01Fh,05Dh,04Dh,0CAh,00Ah,000h; 0x1dc8
__WEP:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1dd1
        CALL    FAR PTR @Op1_4106$qnv
        DB      0B8h,001h,000h,01Fh,05Dh,04Dh,0CAh,002h,000h; 0x1de2
@Op2_1deb$qnv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1deb
        CALL    FAR PTR @Op1_4106$qnv
        DB      01Fh,05Dh,04Dh,0CBh; 0x1dfc
_SCRIPTMAIN:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1e00
        CALL    FAR PTR @Op1_4106$qnv
        DB      0C4h,05Eh,006h,066h,026h,08Bh,007h,066h,0A3h,00Ch,04Fh,0C4h,05Eh,006h,066h,026h; 0x1e11
        DB      08Bh,047h,004h,066h,0A3h,010h,04Fh,0C4h,05Eh,00Ah,066h,026h,083h,07Fh,008h,084h; 0x1e21
        DB      075h,00Eh,0FFh,076h,00Ch,0FFh,076h,00Ah; 0x1e31
        CALL    FAR PTR @Op23_16d5$qnv
        DB      083h,0C4h,004h,0C4h,05Eh,00Ah,066h,026h,0C7h,007h,06Ah,000h,000h,000h,0C4h,05Eh; 0x1e3e
        DB      00Ah,066h,026h,0C7h,047h,004h,0C4h,005h,000h,000h,0C4h,05Eh,00Ah,066h,026h,0C7h; 0x1e4e
        DB      047h,008h,07Ch,000h,000h,000h,0C4h,05Eh,00Ah,026h,0C7h,047h,02Ah; 0x1e5e
        DB      0FFh,0FFh                           ; 0x1e6b | st2@ (2,0x1daa) SELF2_DEBT (parked; DW OFFSET LIBMAIN renders aa 1d + an emitted record)
        DB      026h,0C7h,047h,028h,0FFh,0FFh,01Fh,05Dh,04Dh,0CBh; 0x1e6d

SEG02C ENDS
        END
