; T0995EB3.ASM - MAIN16.DLL ord-31 cell [0x0995,0x0eb3) (1310 B of 3763; seg 31 gid 0x10f0, actor_manager/scene band (atlas 4 files)).
; SINGLE-BINARY (MAIN16.DLL only; HH16/UNLOCK ord 31 are DIFFERENT segments 27,282/27,522 B - no twin pass).
; Segment census: 8 fns (armed-entry b8 ffff 1E class) 3,057 B + 7 runs 706 B = 3,763 checksum-true; 109 fixups by-tgt 1:16 13:1 14:7 31:45(self) 34:8 4:9 5:1 51:2 55:12 57:8; 46 far-call sites (masked 184); runs incl. the blk72 13caeb31 + blk60x2 341d1577 family (==ord-28/24 head blocks).
; zone md5 148238dbfc7a1ca1ab8688e1e63d550e fixups 21 span 1310 B
; DEBT CLASSES: st3 -> (1,*) CRT (@Op1_4106 F_CHKSTK anchor + @Op1_402a - both already in batch-1's EXT27A list); (34,*)x8 (13,*)(14,*)(5,*)(51,*) neighbor providers; (55,*)x12 (ord-55 GATED - publics at its wiring); (4,*)x9 the seg-4 TD pool (TDPSTUB debt at G2); (57,*)x8 DGROUP EH/base (G2 rebind); (31,*)x45 SELF = PUBLIC @Op31_<off>$qnv at wiring.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG31C group in S27 RSPs target-offset order; BYTE SEGDEF, odd-start law.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op31_0995$qnv@0x0995


        .286

        EXTRN   @Op14_02d3$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op51_0f4b$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG31C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG31C

        PUBLIC  @Op31_0995$qnv

FN0995:
@Op31_0995$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h                              ; 0x0995
        DB 03ah, 000h                                  ; 0x09a0
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x09a2 9a +st3 -> (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh          ; 0x09a7; st2@0x09a8 (31,0x0000) RAW/DEBT; st5@0x09ab (31,0x091f) RAW/DEBT
        CALL    FAR PTR @Op55_0000$qnv                 ; 0x09ad 9a +st3 -> (55,0x0000) EMITTED
        DB 06ah, 010h                                  ; 0x09b2
        CALL    FAR PTR @Op1_402a$qnv                  ; 0x09b4 9a +st3 -> (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h    ; 0x09b9
        DB 046h, 0fah, 00bh, 0c2h, 074h, 021h, 0c7h, 046h, 0d0h, 00eh, 000h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x09c0
        DB 0fah                                        ; 0x09d0
        CALL    FAR PTR @Op14_02d3$qnv                 ; 0x09d1 9a +st3 -> (14,0x02d3) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 006h ; 0x09d6
        DB 0c7h, 046h, 0d0h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 016h, 06ah ; 0x09e0
        DB 050h, 0a3h, 068h, 050h, 06ah, 010h          ; 0x09f0
        CALL    FAR PTR @Op1_402a$qnv                  ; 0x09f6 9a +st3 -> (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h                ; 0x09fb
        DB 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 074h, 021h, 0c7h, 046h, 0d0h, 01eh, 000h, 0ffh, 076h, 0f8h ; 0x0a00
        DB 0ffh, 076h, 0f6h                            ; 0x0a10
        CALL    FAR PTR @Op14_02d3$qnv                 ; 0x0a13 9a +st3 -> (14,0x02d3) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h ; 0x0a18
        DB 000h, 006h, 0c7h, 046h, 0d0h, 016h, 000h, 0ebh, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 089h ; 0x0a20
        DB 016h, 06eh, 050h, 0a3h, 06ch, 050h, 06ah, 010h ; 0x0a30
        CALL    FAR PTR @Op1_402a$qnv                  ; 0x0a38 9a +st3 -> (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h                            ; 0x0a3d
        DB 089h, 056h, 0f4h, 089h, 046h, 0f2h, 00bh, 0c2h, 074h, 021h, 0c7h, 046h, 0d0h, 02eh, 000h, 0ffh ; 0x0a40
        DB 076h, 0f4h, 0ffh, 076h, 0f2h                ; 0x0a50
        CALL    FAR PTR @Op14_02d3$qnv                 ; 0x0a55 9a +st3 -> (14,0x02d3) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 083h          ; 0x0a5a
        DB 02eh, 010h, 000h, 006h, 0c7h, 046h, 0d0h, 026h, 000h, 0ebh, 000h, 08bh, 056h, 0f4h, 08bh, 046h ; 0x0a60
        DB 0f2h, 089h, 016h, 072h, 050h, 0a3h, 070h, 050h, 06ah, 010h ; 0x0a70
        CALL    FAR PTR @Op1_402a$qnv                  ; 0x0a7a 9a +st3 -> (1,0x402a) EMITTED
        DB 083h                                        ; 0x0a7f
        DB 0c4h, 002h, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 00bh, 0c2h, 074h, 021h, 0c7h, 046h, 0d0h, 03eh ; 0x0a80
        DB 000h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh    ; 0x0a90
        CALL    FAR PTR @Op14_02d3$qnv                 ; 0x0a97 9a +st3 -> (14,0x02d3) EMITTED
        DB 083h, 0c4h, 004h, 066h                      ; 0x0a9c
        DB 036h, 083h, 02eh, 010h, 000h, 006h, 0c7h, 046h, 0d0h, 036h, 000h, 0ebh, 000h, 08bh, 056h, 0f0h ; 0x0aa0
        DB 08bh, 046h, 0eeh, 089h, 016h, 076h, 050h, 0a3h, 074h, 050h, 06ah, 010h ; 0x0ab0
        CALL    FAR PTR @Op1_402a$qnv                  ; 0x0abc 9a +st3 -> (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0ech, 089h, 046h, 0eah, 00bh, 0c2h, 074h, 021h, 0c7h, 046h ; 0x0ac1
        DB 0d0h, 04eh, 000h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah ; 0x0ad0
        CALL    FAR PTR @Op14_02d3$qnv                 ; 0x0ad9 9a +st3 -> (14,0x02d3) EMITTED
        DB 083h, 0c4h                                  ; 0x0ade
        DB 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 006h, 0c7h, 046h, 0d0h, 046h, 000h, 0ebh, 000h, 08bh ; 0x0ae0
        DB 056h, 0ech, 08bh, 046h, 0eah, 089h, 016h, 07ah, 050h, 0a3h, 078h, 050h, 06ah, 010h ; 0x0af0
        CALL    FAR PTR @Op1_402a$qnv                  ; 0x0afe 9a +st3 -> (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0e8h, 089h, 046h, 0e6h, 00bh, 0c2h, 074h, 021h ; 0x0b03; e8 -> 0x5194 cross-cell
        DB 0c7h, 046h, 0d0h, 05eh, 000h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h ; 0x0b10; e8 -> 0x8219 cross-cell
        CALL    FAR PTR @Op14_02d3$qnv                 ; 0x0b1b 9a +st3 -> (14,0x02d3) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 006h, 0c7h, 046h, 0d0h, 056h, 000h, 0ebh ; 0x0b20
        DB 000h, 08bh, 056h, 0e8h, 08bh, 046h, 0e6h, 089h, 016h, 07eh, 050h, 0a3h, 07ch, 050h, 06ah, 010h ; 0x0b30; e8 -> 0x51c1 cross-cell
        CALL    FAR PTR @Op1_402a$qnv                  ; 0x0b40 9a +st3 -> (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0e4h, 089h, 046h, 0e2h, 00bh, 0c2h ; 0x0b45
        DB 074h, 021h, 0c7h, 046h, 0d0h, 06eh, 000h, 0ffh, 076h, 0e4h, 0ffh, 076h, 0e2h ; 0x0b50
        CALL    FAR PTR @Op14_02d3$qnv                 ; 0x0b5d 9a +st3 -> (14,0x02d3) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 006h, 0c7h, 046h, 0d0h, 066h ; 0x0b62
        DB 000h, 0ebh, 000h, 08bh, 056h, 0e4h, 08bh, 046h, 0e2h, 089h, 016h, 082h, 050h, 0a3h, 080h, 050h ; 0x0b70
        DB 06ah, 064h, 01eh, 068h, 02dh, 021h, 068h, 057h, 002h, 06ah, 064h, 066h, 068h, 073h, 06eh, 064h ; 0x0b80
        DB 020h, 00eh, 0e8h, 0c7h, 0f6h, 083h, 0c4h, 00eh, 068h, 059h, 002h, 01eh, 068h, 034h, 021h, 068h ; 0x0b90; e8 -> 0x025c cross-cell
        DB 06bh, 003h, 068h, 059h, 002h, 066h, 068h, 073h, 06eh, 064h, 020h, 00eh, 0e8h, 0adh, 0f6h, 083h ; 0x0ba0; e8 -> 0x025c cross-cell
        DB 0c4h, 00eh, 068h, 085h, 003h, 01eh, 068h, 03bh, 021h, 068h, 0f9h, 003h, 068h, 085h, 003h, 066h ; 0x0bb0
        DB 068h, 073h, 06eh, 064h, 020h, 00eh, 0e8h, 093h, 0f6h, 083h, 0c4h, 00eh, 068h, 0fah, 003h, 01eh ; 0x0bc0; e8 -> 0x025c cross-cell
        DB 068h, 042h, 021h, 068h, 06ah, 004h, 068h, 0fah, 003h, 066h, 068h, 073h, 06eh, 064h, 020h, 00eh ; 0x0bd0
        DB 0e8h, 079h, 0f6h, 083h, 0c4h, 00eh, 068h, 06bh, 004h, 01eh, 068h, 049h, 021h, 068h, 0b9h, 005h ; 0x0be0; e8 -> 0x025c cross-cell
        DB 068h, 06bh, 004h, 066h, 068h, 073h, 06eh, 064h, 020h, 00eh, 0e8h, 05fh, 0f6h, 083h, 0c4h, 00eh ; 0x0bf0; e8 -> 0x025c cross-cell
        DB 06ah, 000h, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 066h, 068h, 041h, 043h, 054h, 052h, 00eh ; 0x0c00
        DB 0e8h, 049h, 0f6h, 083h, 0c4h, 00eh, 01eh, 068h, 050h, 021h, 06ah, 005h, 06ah, 001h, 06ah, 00bh ; 0x0c10; e8 -> 0x025c cross-cell
        DB 00eh, 0e8h, 093h, 0f7h, 083h, 0c4h, 00ah, 068h, 0f8h, 02ah, 01eh, 068h, 058h, 021h, 068h, 07fh ; 0x0c20; e8 -> 0x03b7 cross-cell
        DB 03eh, 068h, 0f8h, 02ah, 066h, 068h, 073h, 06eh, 064h, 020h, 00eh, 0e8h, 01eh, 0f6h, 083h, 0c4h ; 0x0c30; e8 -> 0x025c cross-cell
        DB 00eh, 01eh, 068h, 060h, 021h, 06ah, 008h, 06ah, 006h, 06ah, 010h, 00eh, 0e8h, 068h, 0f7h, 083h ; 0x0c40; e8 -> 0x03b7 cross-cell
        DB 0c4h, 00ah, 068h, 080h, 03eh, 01eh, 068h, 068h, 021h, 068h, 037h, 04ah, 068h, 080h, 03eh, 066h ; 0x0c50
        DB 068h, 073h, 06eh, 064h, 020h, 00eh, 0e8h, 0f3h, 0f5h, 083h, 0c4h, 00eh, 01eh, 068h, 070h, 021h ; 0x0c60; e8 -> 0x025c cross-cell
        DB 06ah, 00ch, 06ah, 009h, 06ah, 013h, 00eh, 0e8h, 03dh, 0f7h, 083h, 0c4h, 00ah, 068h, 038h, 04ah ; 0x0c70; e8 -> 0x03b7 cross-cell
        DB 01eh, 068h, 078h, 021h, 068h, 0d7h, 059h, 068h, 038h, 04ah, 066h, 068h, 073h, 06eh, 064h, 020h ; 0x0c80
        DB 00eh, 0e8h, 0c8h, 0f5h, 083h, 0c4h, 00eh, 06ah, 009h, 066h, 06ah, 000h, 06ah, 009h, 06ah, 009h ; 0x0c90; e8 -> 0x025c cross-cell
        DB 066h, 068h, 053h, 043h, 04eh, 045h, 00eh, 0e8h, 0b2h, 0f5h, 083h, 0c4h, 00eh, 01eh, 068h, 080h ; 0x0ca0; e8 -> 0x025c cross-cell
        DB 021h, 06ah, 01ch, 06ah, 00bh, 06ah, 023h, 00eh, 0e8h, 006h, 0f8h, 083h, 0c4h, 00ah, 068h, 0ffh ; 0x0cb0; e8 -> 0x04c1 cross-cell
        DB 005h, 01eh, 068h, 088h, 021h, 068h, 010h, 006h, 068h, 0ffh, 005h, 066h, 068h, 073h, 06eh, 064h ; 0x0cc0
        DB 020h, 00eh, 0e8h, 087h, 0f5h, 083h, 0c4h, 00eh, 01eh, 068h, 090h, 021h, 06ah, 02ah, 06ah, 01dh ; 0x0cd0; e8 -> 0x025c cross-cell
        DB 06ah, 035h, 00eh, 0e8h, 0dbh, 0f7h, 083h, 0c4h, 00ah, 068h, 011h, 006h, 01eh, 068h, 098h, 021h ; 0x0ce0; e8 -> 0x04c1 cross-cell
        DB 068h, 01eh, 006h, 068h, 011h, 006h, 066h, 068h, 073h, 06eh, 064h, 020h, 00eh, 0e8h, 05ch, 0f5h ; 0x0cf0; e8 -> 0x025c cross-cell
        DB 083h, 0c4h, 00eh, 06ah, 001h, 066h, 06ah, 000h, 06ah, 01bh, 06ah, 001h, 066h, 068h, 052h, 04fh ; 0x0d00
        DB 04ch, 045h, 00eh, 0e8h, 046h, 0f5h, 083h, 0c4h, 00eh, 06ah, 001h, 066h, 06ah, 000h, 06ah, 01dh ; 0x0d10; e8 -> 0x025c cross-cell
        DB 06ah, 001h, 066h, 068h, 048h, 042h, 042h, 059h, 00eh, 0e8h, 030h, 0f5h, 083h, 0c4h, 00eh, 066h ; 0x0d20; e8 -> 0x025c cross-cell
        DB 068h, 07eh, 002h, 000h, 000h                ; 0x0d30
        CALL    FAR PTR @Op51_0f4b$qnv                 ; 0x0d35 9a +st3 -> (51,0x0f4b) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh          ; 0x0d3a
        DB 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 03dh, 076h, 0d7h, 000h, 000h, 074h, 046h, 066h, 0c7h ; 0x0d40
        DB 006h, 006h, 021h, 02ch, 000h, 000h, 000h, 01eh, 068h, 0a0h, 021h, 06ah, 02fh, 06ah, 02bh, 06ah ; 0x0d50
        DB 01eh, 00eh, 0e8h, 05ch, 0f7h, 083h, 0c4h, 00ah, 068h, 0fah, 005h, 01eh, 068h, 0a8h, 021h, 068h ; 0x0d60; e8 -> 0x04c1 cross-cell
        DB 0feh, 005h, 068h, 0fah, 005h, 066h, 068h, 073h, 06eh, 064h, 020h, 00eh, 0e8h, 0ddh, 0f4h, 083h ; 0x0d70; e8 -> 0x025c cross-cell
        DB 0c4h, 00eh, 06ah, 000h, 066h, 06ah, 000h, 06ah, 00dh, 06ah, 000h, 066h, 068h, 073h, 06eh, 064h ; 0x0d80
        DB 046h, 0e9h, 0e2h, 000h, 066h, 0c7h, 006h, 006h, 021h, 03fh, 000h, 000h, 000h, 01eh, 068h, 0b0h ; 0x0d90
        DB 021h, 06ah, 016h, 06ah, 00dh, 06ah, 001h, 00eh, 0e8h, 00ch, 0f6h, 083h, 0c4h, 00ah, 068h, 0d8h ; 0x0da0; e8 -> 0x03b7 cross-cell
        DB 059h, 01eh, 068h, 0b8h, 021h, 068h, 0bfh, 05dh, 068h, 0d8h, 059h, 066h, 068h, 073h, 06eh, 064h ; 0x0db0
        DB 020h, 00eh, 0e8h, 097h, 0f4h, 083h, 0c4h, 00eh, 068h, 0d0h, 007h, 01eh, 068h, 0c0h, 021h, 068h ; 0x0dc0; e8 -> 0x025c cross-cell
        DB 0f7h, 02ah, 068h, 0d0h, 007h, 066h, 068h, 073h, 06eh, 064h, 020h, 00eh, 0e8h, 07dh, 0f4h, 083h ; 0x0dd0; e8 -> 0x025c cross-cell
        DB 0c4h, 00eh, 01eh, 068h, 0c8h, 021h, 06ah, 03dh, 06ah, 02bh, 06ah, 00bh, 00eh, 0e8h, 0d1h, 0f6h ; 0x0de0; e8 -> 0x04c1 cross-cell
        DB 083h, 0c4h, 00ah, 068h, 0e7h, 005h, 01eh, 068h, 0d0h, 021h, 068h, 0f9h, 005h, 068h, 0e7h, 005h ; 0x0df0
        DB 066h, 068h, 073h, 06eh, 064h, 020h, 00eh, 0e8h, 052h, 0f4h, 083h, 0c4h, 00eh, 01eh, 068h, 0d8h ; 0x0e00; e8 -> 0x025c cross-cell
        DB 021h, 06ah, 042h, 06ah, 03eh, 06ah, 01eh, 00eh, 0e8h, 0a6h, 0f6h, 083h, 0c4h, 00ah, 068h, 0fah ; 0x0e10; e8 -> 0x04c1 cross-cell
        DB 005h, 01eh, 068h, 0e0h, 021h, 068h, 0feh, 005h, 068h, 0fah, 005h, 066h, 068h, 073h, 06eh, 064h ; 0x0e20
        DB 020h, 00eh, 0e8h, 027h, 0f4h, 083h, 0c4h, 00eh, 06ah, 000h, 01eh, 068h, 0e8h, 021h, 06ah, 00dh ; 0x0e30; e8 -> 0x025c cross-cell; e8 -> 0x7860 cross-cell
        DB 06ah, 000h, 066h, 068h, 073h, 06eh, 064h, 046h, 00eh, 0e8h, 010h, 0f4h, 083h, 0c4h, 00eh, 06ah ; 0x0e40; e8 -> 0x025c cross-cell
        DB 01ch, 01eh, 068h, 0f0h, 021h, 06ah, 030h, 06ah, 01ch, 066h, 068h, 052h, 04fh, 04ch, 045h, 00eh ; 0x0e50
        DB 0e8h, 0f9h, 0f3h, 083h, 0c4h, 00eh, 06ah, 01eh, 01eh, 068h, 0f8h, 021h, 06ah, 037h, 06ah, 01eh ; 0x0e60; e8 -> 0x025c cross-cell
        DB 066h, 068h, 048h, 042h, 042h, 059h, 00eh, 0e8h, 0e2h, 0f3h, 083h, 0c4h, 00eh, 08bh, 046h, 0c4h ; 0x0e70; e8 -> 0x025c cross-cell
        DB 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 004h, 000h, 090h, 020h, 00ah ; 0x0e80
        DB 000h, 0ffh, 0ffh, 000h, 000h, 044h, 079h, 06eh, 052h, 065h, 066h, 041h, 072h, 072h, 061h, 079h ; 0x0e90; st3@0x0e91 (13,0x12c2) RAW/DEBT
        DB 03ch, 052h, 065h, 073h, 050h, 061h, 074h, 068h, 045h, 06eh, 074h, 072h, 079h, 020h, 02ah, 03eh ; 0x0ea0
        DB 020h, 02ah, 000h                            ; 0x0eb0
; EXTRN demanded: @Op14_02d3$qnv, @Op1_402a$qnv, @Op1_4106$qnv, @Op51_0f4b$qnv, @Op55_0000$qnv
; DEBT rows:
;   0x0996 st2 -> (57,0x2106)
;   0x09a8 st2 -> (31,0x0000)
;   0x09ab st5 -> (31,0x091f)
;   0x0e91 st3 -> (13,0x12c2)

SEG31C  ENDS
        END
