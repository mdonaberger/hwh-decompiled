; TD82F96.ASM - MAIN16.DLL ord-28 cell [0x0d82,0x0f96) (532 B of 5,060; seg 28 gid 0x10d8, the sprite/wave-list segment). Segment census: 40 fns (armed-entry b8 ffff 1E class) 3,630 B + 15 runs 1,430 B = 5,060 checksum-true;
; 309 fixups by-tgt 1:56 2:18 4:31 5:15 8:9 10:2 21:5 24:1 27:3 28:70(self) 29:1 34:26 44:1 45:2 51:14 54:2 55:14 57:40; by-stype st3 205 / st2 68 / st5 36. Sibling kit zone [0x07ba,0x0b9b) = the FD07BA render (993 B slice; standing 39.98% - its re-author is the g2-queue S1 disposition, NOT this cell).
; THIS CELL: the MenuEntry trio B placement (fns 31-33, 412 B) + blk60 x2 341d1577; p1-roll4 draft ZK0D82.
; zone md5 21e14217f01dab895913bea9d1b54260 fixups 33 span 532 B
; 36-LAW NOTE: target DGROUP data words carry 36 ss: overrides INSIDE these ds-loaded fns (the TUEB26 law; DB-verbatim reproduces them as data).
; DEBT CLASSES: st2 armed heads -> (57,0x1fb4-class) the per-TU DGROUP EH cells (G2 rebind); st3 -> (1,*) CRT scaffold names (@Op1_*; EXT27A holds the real publics), (4,*) the seg-4 TD pool (TDPSTUB debt at G2), (5,*)(8,*) (10,*)(21,*)(24,*)(27,*)(29,*)(34,*)(44,*)(45,*)(51,*) (54,*)(55,*) the neighbor-band providers (EXTRN debt names mint at their cells' wiring), (28,*) SELF far entries (PUBLIC @Op28_<off>$qnv at wiring - offset-pinned by the gate's pinning law); st5 imm-lits -> vtable/self slots (values target-true; re-bind at G2 cutover).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; slots in the SEG28C group in target-offset order, between the ord-28 head cells and the FD07BA re-author; WORD SEGDEF (even start; no pad).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG28C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG28C

FN0d82:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h ; 0x0d82; st2@0x0d83 (57,0x2000) RAW/DEBT
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0d8f 9a +st3 -> (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh          ; 0x0d94; st2@0x0d95 (28,0x0d3a) RAW/DEBT; st5@0x0d98 (28,0x0d64) RAW/DEBT
        CALL    FAR PTR @Op55_0000$qnv                 ; 0x0d9a 9a +st3 -> (55,0x0000) EMITTED
        DB 0c7h                                        ; 0x0d9f
        DB 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h ; 0x0da0
        CALL    FAR PTR @Op34_0fa8$qnv                 ; 0x0daf 9a +st3 -> (34,0x0fa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh ; 0x0db4
        DB 076h, 00eh, 016h, 08dh, 046h, 0eeh, 050h    ; 0x0dc0
        CALL    FAR PTR @Op34_1486$qnv                 ; 0x0dc7 9a +st3 -> (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h                      ; 0x0dcc
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h    ; 0x0dd0
        CALL    FAR PTR @Op34_0fa8$qnv                 ; 0x0dd7 9a +st3 -> (34,0x0fa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh                      ; 0x0ddc
        DB 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh ; 0x0de0
        DB 046h, 0eeh, 050h                            ; 0x0df0
        CALL    FAR PTR @Op34_0f3c$qnv                 ; 0x0df3 9a +st3 -> (34,0x0f3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h ; 0x0df8
        DB 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h ; 0x0e00
        DB 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh ; 0x0e10; st3@0x0e18 (4,0x2908) RAW/DEBT
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0e20; st3@0x0e22 (4,0x294a) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0e30; st3@0x0e30 (4,0x294a) RAW/DEBT
        DB 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x0e40; st5@0x0e4a (28,0x0e18) RAW/DEBT
        DB 004h, 000h, 0ffh, 0ffh                      ; 0x0e50; st5@0x0e52 (28,0x0e30) RAW/DEBT
FN0e54:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh ; 0x0e54; st2@0x0e55 (57,0x2000) RAW/DEBT
        DB 000h                                        ; 0x0e60
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0e61 9a +st3 -> (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh          ; 0x0e66; st2@0x0e67 (28,0x0d3a) RAW/DEBT; st5@0x0e6a (28,0x0e3e) RAW/DEBT
        CALL    FAR PTR @Op55_0000$qnv                 ; 0x0e6c 9a +st3 -> (55,0x0000) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh ; 0x0e71
        DB 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h    ; 0x0e80
        CALL    FAR PTR @Op34_0e42$qnv                 ; 0x0e87 9a +st3 -> (34,0x0e42) EMITTED
        DB 083h, 0c4h, 008h, 052h                      ; 0x0e8c
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h ; 0x0e90; e8 -> 0x0d82 intra-cell
        DB 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h ; 0x0ea0
        DB 0eeh, 050h                                  ; 0x0eb0
        CALL    FAR PTR @Op34_0f3c$qnv                 ; 0x0eb2 9a +st3 -> (34,0x0f3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h ; 0x0eb7
        DB 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah ; 0x0ec0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h ; 0x0ed0; st3@0x0ed7 (4,0x2908) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh ; 0x0ee0; st3@0x0ee1 (4,0x294a) RAW/DEBT; st3@0x0eef (4,0x294a) RAW/DEBT
        DB 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0ef0
        DB 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h ; 0x0f00; st5@0x0f09 (28,0x0ed7) RAW/DEBT
        DB 000h, 0ffh, 0ffh                            ; 0x0f10; st5@0x0f11 (28,0x0eef) RAW/DEBT
FN0f13:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h ; 0x0f13; st2@0x0f14 (57,0x2000) RAW/DEBT
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0f20 9a +st3 -> (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh          ; 0x0f25; st2@0x0f26 (28,0x0d3a) RAW/DEBT; st5@0x0f29 (28,0x0efd) RAW/DEBT
        CALL    FAR PTR @Op55_0000$qnv                 ; 0x0f2b 9a +st3 -> (55,0x0000) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eeh, 050h ; 0x0f30
        CALL    FAR PTR @Op34_0e42$qnv                 ; 0x0f40 9a +st3 -> (34,0x0e42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0f45
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h ; 0x0f50; e8 -> 0x0d82 intra-cell
        DB 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh ; 0x0f60
        DB 050h                                        ; 0x0f70
        CALL    FAR PTR @Op34_0f3c$qnv                 ; 0x0f71 9a +st3 -> (34,0x0f3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h ; 0x0f76
        DB 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh ; 0x0f80
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x0f90
; EXTRN demanded: @Op1_4106$qnv, @Op34_0e42$qnv, @Op34_0f3c$qnv, @Op34_0fa8$qnv, @Op34_1486$qnv, @Op55_0000$qnv
; DEBT rows:
;   0x0d83 st2 -> (57,0x2000)
;   0x0d95 st2 -> (28,0x0d3a)
;   0x0d98 st5 -> (28,0x0d64)
;   0x0e18 st3 -> (4,0x2908)
;   0x0e22 st3 -> (4,0x294a)
;   0x0e30 st3 -> (4,0x294a)
;   0x0e4a st5 -> (28,0x0e18)
;   0x0e52 st5 -> (28,0x0e30)
;   0x0e55 st2 -> (57,0x2000)
;   0x0e67 st2 -> (28,0x0d3a)
;   0x0e6a st5 -> (28,0x0e3e)
;   0x0ed7 st3 -> (4,0x2908)
;   0x0ee1 st3 -> (4,0x294a)
;   0x0eef st3 -> (4,0x294a)
;   0x0f09 st5 -> (28,0x0ed7)
;   0x0f11 st5 -> (28,0x0eef)
;   0x0f14 st2 -> (57,0x2000)
;   0x0f26 st2 -> (28,0x0d3a)
;   0x0f29 st5 -> (28,0x0efd)

SEG28C  ENDS
        END
