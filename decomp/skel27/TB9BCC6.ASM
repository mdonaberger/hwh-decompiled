; TB9BCC6.ASM - MAIN16.DLL ord-28 cell [0x0b9b,0x0cc6) (299 B of 5,060; seg 28 gid 0x10d8, the sprite/wave-list segment). Segment census: 40 fns (armed-entry b8 ffff 1E class) 3,630 B + 15 runs 1,430 B = 5,060 checksum-true;
; 309 fixups by-tgt 1:56 2:18 4:31 5:15 8:9 10:2 21:5 24:1 27:3 28:70(self) 29:1 34:26 44:1 45:2 51:14 54:2 55:14 57:40; by-stype st3 205 / st2 68 / st5 36. Sibling kit zone [0x07ba,0x0b9b) = the FD07BA render (993 B slice; standing 39.98% - its re-author is the g2-queue S1 disposition, NOT this cell).
; THIS CELL: fns 28-30 (incl. fn28 24 B, the ==ord27@0x0cc2 cell twin); p1-roll4 draft FE0B9B; ODD start -> BYTE SEGDEF (the T3C2FD64 odd-start law).
; zone md5 85031c314bde81b12ad9ce9fa07acf8a fixups 17 span 299 B
; 36-LAW NOTE: target DGROUP data words carry 36 ss: overrides INSIDE these ds-loaded fns (the TUEB26 law; DB-verbatim reproduces them as data).
; DEBT CLASSES: st2 armed heads -> (57,0x1fb4-class) the per-TU DGROUP EH cells (G2 rebind); st3 -> (1,*) CRT scaffold names (@Op1_*; EXT27A holds the real publics), (4,*) the seg-4 TD pool (TDPSTUB debt at G2), (5,*)(8,*) (10,*)(21,*)(24,*)(27,*)(29,*)(34,*)(44,*)(45,*)(51,*) (54,*)(55,*) the neighbor-band providers (EXTRN debt names mint at their cells' wiring), (28,*) SELF far entries (PUBLIC @Op28_<off>$qnv at wiring - offset-pinned by the gate's pinning law); st5 imm-lits -> vtable/self slots (values target-true; re-bind at G2 cutover).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; slots in the SEG28C group in target-offset order, between the ord-28 head cells and the FD07BA re-author; BYTE SEGDEF, odd-start law (no pad; chain arrives odd 0x0b9b).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_2c65$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op21_1884$qnv:FAR
        EXTRN   @Op44_2c2b$qnv:FAR
        EXTRN   @Op54_0eeb$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR

SEG28C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG28C

        PUBLIC  @Op28_0b9b$qnv
@Op28_0b9b$qnv LABEL BYTE                          ; fixpar2 provider pin (0x0b9b) = FN0b9b
FN0b9b:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h                ; 0x0b9b; st2@0x0b9c (57,0x1fe4) RAW/DEBT
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0ba0
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0ba7 9a +st3 -> (1,0x4106) EMITTED
        DB 0b8h, 002h, 000h, 01fh                      ; 0x0bac
        DB 05dh, 04dh, 0cbh                            ; 0x0bb0
FN0bb3:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0bb3; st2@0x0bb4 (57,0x1fe4) RAW/DEBT
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0bbf 9a +st3 -> (1,0x4106) EMITTED
        DB 00eh, 0e8h, 0d3h, 0ffh, 066h, 098h, 066h, 050h, 0c4h, 05eh, 006h, 026h ; 0x0bc4; e8 -> 0x0b9b intra-cell
        DB 0ffh, 077h, 044h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh ; 0x0bd0
        CALL    FAR PTR @Op44_2c2b$qnv                 ; 0x0bdb 9a +st3 -> (44,0x2c2b) EMITTED
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh    ; 0x0be0
FN0be7:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0be7; st2@0x0be8 (57,0x1fe4) RAW/DEBT
        DB 0d8h, 0b8h, 00ah, 000h                      ; 0x0bf0
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0bf4 9a +st3 -> (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 016h    ; 0x0bf9
        DB 06ah, 046h                                  ; 0x0c00
        CALL    FAR PTR @Op1_402a$qnv                  ; 0x0c02 9a +st3 -> (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h ; 0x0c07
        DB 00bh, 0c2h, 00fh, 084h, 09dh, 000h, 00eh, 0e8h, 081h, 0ffh, 066h, 098h, 066h, 050h, 06ah, 00dh ; 0x0c10; e8 -> 0x0b9b intra-cell
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x0c20
        CALL    FAR PTR @Op21_1884$qnv                 ; 0x0c26 9a +st3 -> (21,0x1884) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh                ; 0x0c2b
        DB 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0ceh, 00ch, 0c4h, 05eh, 006h, 026h ; 0x0c30; st2@0x0c35 (28,0x0cc6) RAW/DEBT
        DB 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h, 047h, 018h, 02ah, 00dh, 0c4h, 05eh, 00ah, 066h, 026h ; 0x0c40; st2@0x0c43 (28,0x0cc6) RAW/DEBT
        DB 08bh, 047h, 008h, 066h, 089h, 046h, 0f6h, 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h, 008h ; 0x0c50
        DB 050h, 016h, 08dh, 046h, 0fah, 050h, 01eh, 068h, 0f8h, 01fh, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x0c60
        CALL    FAR PTR @Op1_2c65$qnv                  ; 0x0c70 9a +st3 -> (1,0x2c65) EMITTED
        DB 083h, 0c4h, 010h, 089h, 046h, 0fch, 083h, 07eh, 0fch, 002h, 074h ; 0x0c75
        DB 032h, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh ; 0x0c80; st2@0x0c8b (8,0x1a05) RAW/DEBT; st5@0x0c8e (8,0x1a05) RAW/DEBT
        DB 066h, 06ah, 000h, 016h, 08dh, 046h, 0f4h, 050h ; 0x0c90
        CALL    FAR PTR @Op54_0eeb$qnv                 ; 0x0c98 9a +st3 -> (54,0x0eeb) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x0c9d
        DB 08dh, 046h, 0f4h, 016h, 050h, 068h, 000h, 000h, 068h, 0d1h, 019h ; 0x0ca0; st2@0x0ca6 (8,0x19d1) RAW/DEBT
        CALL    FAR PTR @Op55_18c9$qnv                 ; 0x0cab 9a +st3 -> (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh ; 0x0cb0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x0cc0
; EXTRN demanded: @Op1_2c65$qnv, @Op1_402a$qnv, @Op1_4106$qnv, @Op21_1884$qnv, @Op44_2c2b$qnv, @Op54_0eeb$qnv, @Op55_18c9$qnv
; DEBT rows:
;   0x0b9c st2 -> (57,0x1fe4)
;   0x0bb4 st2 -> (57,0x1fe4)
;   0x0be8 st2 -> (57,0x1fe4)
;   0x0c35 st2 -> (28,0x0cc6)
;   0x0c43 st2 -> (28,0x0cc6)
;   0x0c8b st2 -> (8,0x1a05)
;   0x0c8e st5 -> (8,0x1a05)
;   0x0ca6 st2 -> (8,0x19d1)

SEG28C  ENDS
        END
