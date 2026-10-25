; T011A3B7.ASM - MAIN16.DLL ord-31 cell [0x011a,0x03b7) (669 B of 3763; seg 31 gid 0x10f0, actor_manager/scene band (atlas 4 files)).
; SINGLE-BINARY (MAIN16.DLL only; HH16/UNLOCK ord 31 are DIFFERENT segments 27,282/27,522 B - no twin pass).
; Segment census: 8 fns (armed-entry b8 ffff 1E class) 3,057 B + 7 runs 706 B = 3,763 checksum-true; 109 fixups by-tgt 1:16 13:1 14:7 31:45(self) 34:8 4:9 5:1 51:2 55:12 57:8; 46 far-call sites (masked 184); runs incl. the blk72 13caeb31 + blk60x2 341d1577 family (==ord-28/24 head blocks).
; zone md5 a552146294b6a830bb628c3de6924201 fixups 24 span 669 B
; DEBT CLASSES: st3 -> (1,*) CRT (@Op1_4106 F_CHKSTK anchor + @Op1_402a - both already in batch-1's EXT27A list); (34,*)x8 (13,*)(14,*)(5,*)(51,*) neighbor providers; (55,*)x12 (ord-55 GATED - publics at its wiring); (4,*)x9 the seg-4 TD pool (TDPSTUB debt at G2); (57,*)x8 DGROUP EH/base (G2 rebind); (31,*)x45 SELF = PUBLIC @Op31_<off>$qnv at wiring.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG31C group in S27 RSPs target-offset order; BYTE SEGDEF, odd-start law.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op51_06a4$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op5_095b$qnv:FAR

SEG31C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN011a:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh          ; 0x011a; st2@0x011b (57,0x2106) RAW/DEBT
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h    ; 0x0120
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0127 9a +st3 -> (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh                      ; 0x012c; st2@0x012d (31,0x0000) RAW/DEBT
        DB 0ffh, 0ffh                                  ; 0x0130; st5@0x0130 (31,0x0104) RAW/DEBT
        CALL    FAR PTR @Op55_0000$qnv                 ; 0x0132 9a +st3 -> (55,0x0000) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh ; 0x0137
        DB 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h ; 0x0140
        CALL    FAR PTR @Op34_0e42$qnv                 ; 0x014d 9a +st3 -> (34,0x0e42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h ; 0x0152; e8 -> 0x0048 cross-cell
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h ; 0x0160
        DB 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h ; 0x0170
        CALL    FAR PTR @Op34_0f3c$qnv                 ; 0x0178 9a +st3 -> (34,0x0f3c) EMITTED
        DB 083h, 0c4h, 006h                            ; 0x017d
        DB 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h ; 0x0180
        DB 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h ; 0x0190; st3@0x019d (4,0x2908) RAW/DEBT
        DB 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h ; 0x01a0; st3@0x01a7 (4,0x294a) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h ; 0x01b0; st3@0x01b5 (4,0x294a) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x01c0; st5@0x01cf (31,0x019d) RAW/DEBT
        DB 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh ; 0x01d0; st5@0x01d7 (31,0x01b5) RAW/DEBT
FN01d9:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech    ; 0x01d9; st2@0x01da (57,0x2106) RAW/DEBT
        DB 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h          ; 0x01e0
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x01e6 9a +st3 -> (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh                ; 0x01eb; st2@0x01ec (31,0x0000) RAW/DEBT; st5@0x01ef (31,0x01c3) RAW/DEBT
        DB 0ffh                                        ; 0x01f0
        CALL    FAR PTR @Op55_0000$qnv                 ; 0x01f1 9a +st3 -> (55,0x0000) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h ; 0x01f6
        DB 00eh, 016h, 08dh, 046h, 0eeh, 050h          ; 0x0200
        CALL    FAR PTR @Op34_0e42$qnv                 ; 0x0206 9a +st3 -> (34,0x0e42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h                ; 0x020b
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh ; 0x0210; e8 -> 0x0048 cross-cell
        DB 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h ; 0x0220
        DB 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h    ; 0x0230
        CALL    FAR PTR @Op34_0f3c$qnv                 ; 0x0237 9a +st3 -> (34,0x0f3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h                      ; 0x023c
        DB 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h ; 0x0240
        DB 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0250
FN025c:
        DB 0b8h, 0ffh, 0ffh, 045h                      ; 0x025c; st2@0x025d (57,0x2106) RAW/DEBT
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; 0x0260
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0269 9a +st3 -> (1,0x4106) EMITTED
        DB 056h, 057h                                  ; 0x026e
        DB 08bh, 076h, 00ah, 08bh, 07eh, 00ch, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 06ah, 004h ; 0x0270
        CALL    FAR PTR @Op1_402a$qnv                  ; 0x0280 9a +st3 -> (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h ; 0x0285
        DB 07eh, 0f6h, 000h, 075h, 00ch, 01eh, 068h, 00ah, 021h ; 0x0290
        CALL    FAR PTR @Op51_06a4$qnv                 ; 0x0299 9a +st3 -> (51,0x06a4) EMITTED
        DB 083h, 0c4h                                  ; 0x029e
        DB 004h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0eeh, 0b9h, 007h, 000h, 0bbh, 08dh, 003h, 066h ; 0x02a0
        DB 02eh, 08bh, 007h, 066h, 03bh, 046h, 0eeh, 074h, 007h, 083h, 0c3h, 004h, 0e2h, 0f1h, 0ebh, 04eh ; 0x02b0
        DB 003h, 0c9h, 003h, 0d9h, 02eh, 0ffh, 067h, 00eh, 066h, 0a1h, 068h, 050h, 066h, 089h, 046h, 0fah ; 0x02c0
        DB 0ebh, 046h, 066h, 0a1h, 06ch, 050h, 066h, 089h, 046h, 0fah, 0ebh, 03ch, 066h, 0a1h, 070h, 050h ; 0x02d0
        DB 066h, 089h, 046h, 0fah, 0ebh, 032h, 066h, 0a1h, 074h, 050h, 066h, 089h, 046h, 0fah, 0ebh, 028h ; 0x02e0
        DB 066h, 0a1h, 078h, 050h, 066h, 089h, 046h, 0fah, 0ebh, 01eh, 066h, 0a1h, 07ch, 050h, 066h, 089h ; 0x02f0
        DB 046h, 0fah, 0ebh, 014h, 066h, 0a1h, 080h, 050h, 066h, 089h, 046h, 0fah, 0ebh, 00ah, 066h, 0c7h ; 0x0300
        DB 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 000h, 066h, 083h, 07eh, 0fah, 000h, 074h, 04ah, 0ffh ; 0x0310
        DB 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 057h, 056h, 066h, 0ffh, 076h, 006h, 0c4h, 01eh ; 0x0320
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 0a8h, 004h, 083h, 0c4h, 00eh, 0c4h, 05eh, 0f6h, 026h, 089h, 057h ; 0x0330
        DB 002h, 026h, 089h, 007h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 01ch, 066h, 08bh, 046h, 0f6h, 066h ; 0x0340
        DB 089h, 046h, 0f2h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0350
        CALL    FAR PTR @Op5_095b$qnv                  ; 0x035f 9a +st3 -> (5,0x095b) EMITTED
        DB 083h, 0c4h, 008h, 0ebh, 01bh, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh ; 0x0364
        DB 076h, 00eh, 057h, 056h, 066h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0a8h ; 0x0370
        DB 004h, 083h, 0c4h, 00eh, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 052h, 04fh, 04ch ; 0x0380
        DB 045h, 053h, 043h, 04eh, 045h, 050h, 04fh, 053h, 045h, 041h, 043h, 054h, 04eh, 045h, 058h, 050h ; 0x0390
        DB 052h, 041h, 043h, 054h, 052h, 048h, 042h, 042h, 059h, 0fah, 002h, 0f0h, 002h, 0e6h, 002h, 0d2h ; 0x03a0
        DB 002h, 0dch, 002h, 0c8h, 002h, 004h, 003h    ; 0x03b0
; EXTRN demanded: @Op1_402a$qnv, @Op1_4106$qnv, @Op34_0e42$qnv, @Op34_0f3c$qnv, @Op51_06a4$qnv, @Op55_0000$qnv, @Op5_095b$qnv
; DEBT rows:
;   0x011b st2 -> (57,0x2106)
;   0x012d st2 -> (31,0x0000)
;   0x0130 st5 -> (31,0x0104)
;   0x019d st3 -> (4,0x2908)
;   0x01a7 st3 -> (4,0x294a)
;   0x01b5 st3 -> (4,0x294a)
;   0x01cf st5 -> (31,0x019d)
;   0x01d7 st5 -> (31,0x01b5)
;   0x01da st2 -> (57,0x2106)
;   0x01ec st2 -> (31,0x0000)
;   0x01ef st5 -> (31,0x01c3)
;   0x025d st2 -> (57,0x2106)

SEG31C  ENDS
        END
