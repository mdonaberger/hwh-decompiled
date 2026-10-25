; T39655E.ASM - MAIN16.DLL ord-28 cell [0x0396,0x055e) (456 B of 5,060; seg 28 gid 0x10d8, the sprite/wave-list segment). Segment census: 40 fns (armed-entry b8 ffff 1E class) 3,630 B + 15 runs 1,430 B = 5,060 checksum-true;
; 309 fixups by-tgt 1:56 2:18 4:31 5:15 8:9 10:2 21:5 24:1 27:3 28:70(self) 29:1 34:26 44:1 45:2 51:14 54:2 55:14 57:40; by-stype st3 205 / st2 68 / st5 36. Sibling kit zone [0x07ba,0x0b9b) = the FD07BA render (993 B slice; standing 39.98% - its re-author is the g2-queue S1 disposition, NOT this cell).
; THIS CELL: fns 10-19 (incl. fn17 CHK 21 B @0x04cc) + runs 1 B [0x4cb,0x4cc) + F-36 NEW variant f22372f3 [0x4e1,0x505); p1-roll4 draft FC0396.
; zone md5 f3396bfadabab5fe0bb40551669ee7b7 fixups 30 span 456 B
; 36-LAW NOTE: target DGROUP data words carry 36 ss: overrides INSIDE these ds-loaded fns (the TUEB26 law; DB-verbatim reproduces them as data).
; DEBT CLASSES: st2 armed heads -> (57,0x1fb4-class) the per-TU DGROUP EH cells (G2 rebind); st3 -> (1,*) CRT scaffold names (@Op1_*; EXT27A holds the real publics), (4,*) the seg-4 TD pool (TDPSTUB debt at G2), (5,*)(8,*) (10,*)(21,*)(24,*)(27,*)(29,*)(34,*)(44,*)(45,*)(51,*) (54,*)(55,*) the neighbor-band providers (EXTRN debt names mint at their cells' wiring), (28,*) SELF far entries (PUBLIC @Op28_<off>$qnv at wiring - offset-pinned by the gate's pinning law); st5 imm-lits -> vtable/self slots (values target-true; re-bind at G2 cutover).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; slots in the SEG28C group in target-offset order, between the ord-28 head cells and the FD07BA re-author; WORD SEGDEF (even start; no pad).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0f0e$qnv:FAR
        EXTRN   @Op5_0841$qnv:FAR
        EXTRN   @Op5_090e$qnv:FAR
        EXTRN   @Op5_0aa1$qnv:FAR
        EXTRN   @Op5_0b5b$qnv:FAR
        EXTRN   @Op5_0c72$qnv:FAR
        EXTRN   @Op5_0cd2$qnv:FAR
        EXTRN   @Op5_0d30$qnv:FAR

SEG28C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG28C

FN0396:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0396; st2@0x0397 (57,0x1fb4) RAW/DEBT
        DB 033h, 0c0h                                  ; 0x03a0
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x03a2 9a +st3 -> (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x03a7
        DB 0ffh, 076h, 006h                            ; 0x03b0
        CALL    FAR PTR @Op5_0841$qnv                  ; 0x03b3 9a +st3 -> (5,0x0841) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x03b8
FN03bf:
        DB 0b8h                                        ; 0x03bf
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x03c0; st2@0x03c0 (57,0x1fb4) RAW/DEBT
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x03cb 9a +st3 -> (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x03d0
        CALL    FAR PTR @Op5_090e$qnv                  ; 0x03dc 9a +st3 -> (5,0x090e) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x03e1
FN03e8:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x03e8; st2@0x03e9 (57,0x1fb4) RAW/DEBT
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x03f0
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x03f4 9a +st3 -> (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h    ; 0x03f9
        DB 004h, 066h, 048h, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0400
        CALL    FAR PTR @Op5_0aa1$qnv                  ; 0x040b 9a +st3 -> (5,0x0aa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x0410
FN0417:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0417; st2@0x0418 (57,0x1fb4) RAW/DEBT
        DB 0d8h, 033h, 0c0h                            ; 0x0420
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0423 9a +st3 -> (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x0428
        DB 008h, 0ffh, 076h, 006h                      ; 0x0430
        CALL    FAR PTR @Op5_0c72$qnv                  ; 0x0434 9a +st3 -> (5,0x0c72) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x0439
FN0440:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0440; st2@0x0441 (57,0x1fb4) RAW/DEBT
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x044c 9a +st3 -> (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0451
        DB 006h                                        ; 0x0460
        CALL    FAR PTR @Op5_0cd2$qnv                  ; 0x0461 9a +st3 -> (5,0x0cd2) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh    ; 0x0466
FN046d:
        DB 0b8h, 0ffh, 0ffh                            ; 0x046d; st2@0x046e (57,0x1fb4) RAW/DEBT
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0470
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0479 9a +st3 -> (1,0x4106) EMITTED
        DB 0ffh, 076h                                  ; 0x047e
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0480
        CALL    FAR PTR @Op5_0d30$qnv                  ; 0x048a 9a +st3 -> (5,0x0d30) EMITTED
        DB 083h                                        ; 0x048f
        DB 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh          ; 0x0490
FN0496:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0496; st2@0x0497 (57,0x1fb4) RAW/DEBT
        DB 0b8h, 004h, 000h                            ; 0x04a0
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x04a3 9a +st3 -> (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah ; 0x04a8
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x04b0
        CALL    FAR PTR @Op5_0b5b$qnv                  ; 0x04bc 9a +st3 -> (5,0x0b5b) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 000h ; 0x04c1
FN04cc:
        DB 0b8h, 0ffh, 0ffh, 045h                      ; 0x04cc; st2@0x04cd (57,0x28ee) RAW/DEBT
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x04d0
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x04d8 9a +st3 -> (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh                            ; 0x04dd
        DB 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x04e0; st3@0x04e1 (4,0x294a) RAW/DEBT
        DB 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h ; 0x04f0
        DB 000h, 000h, 000h, 0e1h, 004h                ; 0x0500
FN0505:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x0505; st2@0x0506 (57,0x28ee) RAW/DEBT
        DB 004h, 000h                                  ; 0x0510
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0512 9a +st3 -> (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 066h ; 0x0517
        DB 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0520
        CALL    FAR PTR @Op24_0f0e$qnv                 ; 0x0529 9a +st3 -> (24,0x0f0e) EMITTED
        DB 083h, 0c4h                                  ; 0x052e
        DB 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0530
FN0538:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x0538; st2@0x0539 (57,0x28ee) RAW/DEBT
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0540
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0544 9a +st3 -> (1,0x4106) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh    ; 0x0549
        DB 076h, 006h                                  ; 0x0550
        CALL    FAR PTR @Op5_0aa1$qnv                  ; 0x0552 9a +st3 -> (5,0x0aa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x0557
; EXTRN demanded: @Op1_4106$qnv, @Op24_0f0e$qnv, @Op5_0841$qnv, @Op5_090e$qnv, @Op5_0aa1$qnv, @Op5_0b5b$qnv, @Op5_0c72$qnv, @Op5_0cd2$qnv, @Op5_0d30$qnv
; DEBT rows:
;   0x0397 st2 -> (57,0x1fb4)
;   0x03c0 st2 -> (57,0x1fb4)
;   0x03e9 st2 -> (57,0x1fb4)
;   0x0418 st2 -> (57,0x1fb4)
;   0x0441 st2 -> (57,0x1fb4)
;   0x046e st2 -> (57,0x1fb4)
;   0x0497 st2 -> (57,0x1fb4)
;   0x04cd st2 -> (57,0x28ee)
;   0x04e1 st3 -> (4,0x294a)
;   0x0506 st2 -> (57,0x28ee)
;   0x0539 st2 -> (57,0x28ee)

SEG28C  ENDS
        END
