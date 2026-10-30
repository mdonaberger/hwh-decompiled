; T00002E2.ASM - MAIN16.DLL ord-28 cell [0x0000,0x02e2) (738 B of 5,060; seg 28 gid 0x10d8, the sprite/wave-list segment). Segment census: 40 fns (armed-entry b8 ffff 1E class) 3,630 B + 15 runs 1,430 B = 5,060 checksum-true;
; 309 fixups by-tgt 1:56 2:18 4:31 5:15 8:9 10:2 21:5 24:1 27:3 28:70(self) 29:1 34:26 44:1 45:2 51:14 54:2 55:14 57:40; by-stype st3 205 / st2 68 / st5 36. Sibling kit zone [0x07ba,0x0b9b) = the FD07BA render (993 B slice; standing 39.98% - its re-author is the g2-queue S1 disposition, NOT this cell).
; THIS CELL: fns 0-7 (incl. fn0 CHK twin 21 B + fn1 89 B, the LIST dtor slot w/ vt -> (27,0x1e1f) debt) + runs F-36 (96e2db38 ==ord38@0x15) [0x15,0x39); p1-roll4 draft FA0039.
; zone md5 2507f38ab8fccf84c3e5e36df049c37e fixups 29 span 738 B
; 36-LAW NOTE: target DGROUP data words carry 36 ss: overrides INSIDE these ds-loaded fns (the TUEB26 law; DB-verbatim reproduces them as data).
; DEBT CLASSES: st2 armed heads -> (57,0x1fb4-class) the per-TU DGROUP EH cells (G2 rebind); st3 -> (1,*) CRT scaffold names (@Op1_*; EXT27A holds the real publics), (4,*) the seg-4 TD pool (TDPSTUB debt at G2), (5,*)(8,*) (10,*)(21,*)(24,*)(27,*)(29,*)(34,*)(44,*)(45,*)(51,*) (54,*)(55,*) the neighbor-band providers (EXTRN debt names mint at their cells' wiring), (28,*) SELF far entries (PUBLIC @Op28_<off>$qnv at wiring - offset-pinned by the gate's pinning law); st5 imm-lits -> vtable/self slots (values target-true; re-bind at G2 cutover).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; slots in the SEG28C group in target-offset order, between the ord-28 head cells and the FD07BA re-author; WORD SEGDEF (even start; no pad).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op5_07e8$qnv:FAR
        EXTRN   @Op5_09c9$qnv:FAR
        EXTRN   @Op5_0aa1$qnv:FAR
        EXTRN   @Op5_0b5b$qnv:FAR

        PUBLIC  FN0039   ; fixpar2 provider pin (28,0x0039)
        PUBLIC  FN0106   ; fixpar2 provider pin (28,0x0106)
        PUBLIC  @Op28_0039$qnv   ; fixpar2-r1 alias: the fixpar demand name (PSDT 0x1773 / G27FT 0x1e27) - TASM /ml is case-sensitive, FN0039 != @Op28_0039$qnv
        PUBLIC  @Op28_0106$qnv   ; fixpar2-r1 alias: the fixpar demand name (G27FT 0x1e2b); same alias law as @Op28_0b9b$qnv
SEG28C  SEGMENT WORD PUBLIC 'CODE'
; MINTS TQ1 (readout 026): @Op28_0000$qnv (cell-start fold base; zero image bytes)
        PUBLIC  @Op28_0000$qnv
@Op28_0000$qnv  LABEL   BYTE
        ASSUME  cs:SEG28C

FN0000:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0000; st2@0x0001 (57,0x1fb4) RAW/DEBT
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x000c 9a +st3 -> (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h ; 0x0011; st3@0x0015 (4,0x294a) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x0020
        DB 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 015h, 000h ; 0x0030
FN0039:
@Op28_0039$qnv LABEL    BYTE                    ; fixpar2-r1 alias pin (same offset as FN0039)
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech    ; 0x0039; st2@0x003a (57,0x1fb4) RAW/DEBT
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0040
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0045 9a +st3 -> (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h          ; 0x004a
        DB 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x0050
        DB 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 027h, 01eh, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0060; st2@0x0062 (27,0x1e1f) RAW/DEBT
        DB 006h                                        ; 0x0070
        CALL    FAR PTR @Op5_07e8$qnv                  ; 0x0071 9a +st3 -> (5,0x07e8) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh ; 0x0076
        DB 076h, 008h, 0ffh, 076h, 006h                ; 0x0080
        CALL    FAR PTR @Op1_3f8a$qnv                  ; 0x0085 9a +st3 -> (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh          ; 0x008a
        DB 04dh, 0cbh                                  ; 0x0090
FN0092:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0092; st2@0x0093 (57,0x1fb4) RAW/DEBT
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x009f 9a +st3 -> (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh ; 0x00a4
        DB 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x00b0
        CALL    FAR PTR @Op5_0b5b$qnv                  ; 0x00b8 9a +st3 -> (5,0x0b5b) EMITTED
        DB 066h, 0c1h, 0e0h                            ; 0x00bd
        DB 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 083h, 0f8h, 0ffh, 074h, 005h, 0b8h ; 0x00c0
        DB 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x00d0
FN00dd:
        DB 0b8h, 0ffh, 0ffh                            ; 0x00dd; st2@0x00de (57,0x1fb4) RAW/DEBT
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x00e0
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x00e9 9a +st3 -> (1,0x4106) EMITTED
        DB 0ffh, 076h                                  ; 0x00ee
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x00f0
        CALL    FAR PTR @Op5_0b5b$qnv                  ; 0x00fa 9a +st3 -> (5,0x0b5b) EMITTED
        DB 083h                                        ; 0x00ff
        DB 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh          ; 0x0100
FN0106:
@Op28_0106$qnv LABEL    BYTE                    ; fixpar2-r1 alias pin (same offset as FN0106)
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0106; st2@0x0107 (57,0x1fb4) RAW/DEBT
        DB 0b8h, 026h, 000h                            ; 0x0110
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0113 9a +st3 -> (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 023h, 000h          ; 0x0118; st2@0x0119 (28,0x0000) RAW/DEBT
        CALL    FAR PTR @Op55_0000$qnv                 ; 0x011e 9a +st3 -> (55,0x0000) EMITTED
        DB 066h, 0c7h, 046h, 0d8h, 000h, 000h, 000h, 000h, 0ebh, 061h, 0c4h, 05eh, 006h ; 0x0123
        DB 026h, 0c4h, 05fh, 008h, 08bh, 046h, 0d8h, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h, 08bh, 047h, 002h ; 0x0130
        DB 026h, 08bh, 017h, 089h, 046h, 0fch, 089h, 056h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah ; 0x0140
        DB 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0150
        CALL    FAR PTR @Op55_030b$qnv                 ; 0x0158 9a +st3 -> (55,0x030b) EMITTED
        DB 083h, 0c4h, 006h                            ; 0x015d
        DB 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 06ah ; 0x0160; e8 -> 0x017d intra-cell
        DB 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh ; 0x0170
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 066h, 0ffh, 046h, 0d8h, 0c4h, 05eh ; 0x0180; e8 -> 0x018e intra-cell
        DB 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 0d8h, 077h, 091h, 0c4h, 05eh, 006h, 066h ; 0x0190
        DB 026h, 0c7h, 047h, 004h, 000h, 000h, 000h, 000h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh ; 0x01a0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x01b0
FN01b6:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x01b6; st2@0x01b7 (57,0x1fb4) RAW/DEBT
        DB 0b8h, 004h, 000h                            ; 0x01c0
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x01c3 9a +st3 -> (1,0x4106) EMITTED
        DB 056h, 066h, 08bh, 046h, 00ah, 066h, 03bh, 046h ; 0x01c8
        DB 006h, 00fh, 084h, 0abh, 000h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h ; 0x01d0
        DB 066h, 026h, 03bh, 047h, 00ch, 076h, 041h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch, 0c4h ; 0x01e0
        DB 05eh, 006h, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh ; 0x01f0
        DB 077h, 008h                                  ; 0x0200
        CALL    FAR PTR @Op1_3f8a$qnv                  ; 0x0202 9a +st3 -> (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; 0x0207
        DB 00ch, 0c1h, 0e0h, 002h, 050h                ; 0x0210
        CALL    FAR PTR @Op1_4080$qnv                  ; 0x0215 9a +st3 -> (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h          ; 0x021a
        DB 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 004h ; 0x0220
        DB 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 004h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h ; 0x0230
        DB 0ebh, 030h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 008h, 08bh, 046h, 0fah, 0c1h, 0e0h, 002h, 003h ; 0x0240
        DB 0d8h, 026h, 08bh, 047h, 002h, 026h, 08bh, 017h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 08bh ; 0x0250
        DB 076h, 0fah, 0c1h, 0e6h, 002h, 003h, 0deh, 026h, 089h, 047h, 002h, 026h, 089h, 017h, 066h, 0ffh ; 0x0260
        DB 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 0fah, 077h, 0c2h ; 0x0270
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0280
FN028e:
        DB 0b8h, 0ffh                                  ; 0x028e; st2@0x028f (57,0x1fb4) RAW/DEBT
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0290
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x029a 9a +st3 -> (1,0x4106) EMITTED
        DB 066h                                        ; 0x029f
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x02a0
        CALL    FAR PTR @Op5_0aa1$qnv                  ; 0x02a9 9a +st3 -> (5,0x0aa1) EMITTED
        DB 083h, 0c4h                                  ; 0x02ae
        DB 008h, 01fh, 05dh, 04dh, 0cbh                ; 0x02b0
FN02b5:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x02b5; st2@0x02b6 (57,0x1fb4) RAW/DEBT
        DB 0c0h                                        ; 0x02c0
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x02c1 9a +st3 -> (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x02c6
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x02d0
        CALL    FAR PTR @Op5_09c9$qnv                  ; 0x02d6 9a +st3 -> (5,0x09c9) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh                ; 0x02db
        DB 04dh, 0cbh                                  ; 0x02e0
; EXTRN demanded: @Op1_3f8a$qnv, @Op1_4080$qnv, @Op1_4106$qnv, @Op55_0000$qnv, @Op55_030b$qnv, @Op5_07e8$qnv, @Op5_09c9$qnv, @Op5_0aa1$qnv, @Op5_0b5b$qnv
; DEBT rows:
;   0x0001 st2 -> (57,0x1fb4)
;   0x0015 st3 -> (4,0x294a)
;   0x003a st2 -> (57,0x1fb4)
;   0x0062 st2 -> (27,0x1e1f)
;   0x0093 st2 -> (57,0x1fb4)
;   0x00de st2 -> (57,0x1fb4)
;   0x0107 st2 -> (57,0x1fb4)
;   0x0119 st2 -> (28,0x0000)
;   0x01b7 st2 -> (57,0x1fb4)
;   0x028f st2 -> (57,0x1fb4)
;   0x02b6 st2 -> (57,0x1fb4)

SEG28C  ENDS
        END
