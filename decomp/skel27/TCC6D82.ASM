; TCC6D82.ASM - MAIN16.DLL ord-28 cell [0x0cc6,0x0d82) (188 B of 5,060; seg 28 gid 0x10d8, the sprite/wave-list segment). Segment census: 40 fns (armed-entry b8 ffff 1E class) 3,630 B + 15 runs 1,430 B = 5,060 checksum-true;
; 309 fixups by-tgt 1:56 2:18 4:31 5:15 8:9 10:2 21:5 24:1 27:3 28:70(self) 29:1 34:26 44:1 45:2 51:14 54:2 55:14 57:40; by-stype st3 205 / st2 68 / st5 36. Sibling kit zone [0x07ba,0x0b9b) = the FD07BA render (993 B slice; standing 39.98% - its re-author is the g2-queue S1 disposition, NOT this cell).
; THIS CELL: the 188-B vt/data run 1dba4a59 (==ord27@0x0dd4 class), 31 records all RAW/DEBT.
; zone md5 1dba4a593e7b8235cd4a3268d96631a4 fixups 31 span 188 B
; 36-LAW NOTE: target DGROUP data words carry 36 ss: overrides INSIDE these ds-loaded fns (the TUEB26 law; DB-verbatim reproduces them as data).
; DEBT CLASSES: st2 armed heads -> (57,0x1fb4-class) the per-TU DGROUP EH cells (G2 rebind); st3 -> (1,*) CRT scaffold names (@Op1_*; EXT27A holds the real publics), (4,*) the seg-4 TD pool (TDPSTUB debt at G2), (5,*)(8,*) (10,*)(21,*)(24,*)(27,*)(29,*)(34,*)(44,*)(45,*)(51,*) (54,*)(55,*) the neighbor-band providers (EXTRN debt names mint at their cells' wiring), (28,*) SELF far entries (PUBLIC @Op28_<off>$qnv at wiring - offset-pinned by the gate's pinning law); st5 imm-lits -> vtable/self slots (values target-true; re-bind at G2 cutover).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; slots in the SEG28C group in target-offset order, between the ord-28 head cells and the FD07BA re-author; WORD SEGDEF (even start; no pad).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

SEG28C  SEGMENT WORD PUBLIC 'CODE'
; MINTS TQ1 (readout 026): @Op28_0cc6$qnv (additive home at the standing row start; zero image bytes)
        PUBLIC  @Op28_0cc6$qnv
@Op28_0cc6$qnv  LABEL   BYTE
        ASSUME  cs:SEG28C

        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0cc6; st3@0x0cc6 (8,0x1d2b) RAW/DEBT; st3@0x0cce (28,0x0836) RAW/DEBT
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x0cd0; st3@0x0cd2 (2,0x1d86) RAW/DEBT; st3@0x0cd6 (51,0x1e72) RAW/DEBT; st3@0x0cda (2,0x17d2) RAW/DEBT; st3@0x0cde (2,0x1793) RAW/DEBT
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x0ce0; st3@0x0ce2 (2,0x17f2) RAW/DEBT; st3@0x0ce6 (2,0x18d8) RAW/DEBT; st3@0x0cea (2,0x18ed) RAW/DEBT; st3@0x0cee (2,0x1902) RAW/DEBT
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x0cf0; st3@0x0cf2 (2,0x1919) RAW/DEBT; st3@0x0cf6 (2,0x1954) RAW/DEBT; st3@0x0cfa (28,0x08c2) RAW/DEBT; st3@0x0cfe (2,0x1b92) RAW/DEBT
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x0d00; st3@0x0d02 (21,0x19ce) RAW/DEBT; st3@0x0d06 (51,0x1784) RAW/DEBT; st3@0x0d0a (28,0x0bb3) RAW/DEBT; st3@0x0d0e (51,0x1821) RAW/DEBT
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x0d10; st3@0x0d12 (51,0x1849) RAW/DEBT; st3@0x0d16 (51,0x1871) RAW/DEBT; st3@0x0d1a (9,0x0c1a) RAW/DEBT; st3@0x0d1e (28,0x09b6) RAW/DEBT
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 018h, 000h, 05ch, 000h, 0ffh, 0ffh, 000h, 000h, 08bh, 0dch ; 0x0d20; st3@0x0d22 (28,0x0ae4) RAW/DEBT; st3@0x0d2a (28,0x0d2e) RAW/DEBT
        DB 036h, 083h, 047h, 004h, 0e8h, 0eah, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h ; 0x0d30; e8 -> 0x0d21 intra-cell; st3@0x0d36 (28,0x0836) RAW/DEBT; st3@0x0d3a (4,0x2908) RAW/DEBT
        DB 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h ; 0x0d40; st3@0x0d48 (4,0x294a) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h ; 0x0d50; st3@0x0d56 (4,0x294a) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x0d60
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h ; 0x0d70; st5@0x0d70 (28,0x0d3a) RAW/DEBT; st5@0x0d78 (28,0x0d48) RAW/DEBT
        DB 0ffh, 0ffh                                  ; 0x0d80; st5@0x0d80 (28,0x0d56) RAW/DEBT
; EXTRN demanded: none
; DEBT rows:
;   0x0cc6 st3 -> (8,0x1d2b)
;   0x0cce st3 -> (28,0x0836)
;   0x0cd2 st3 -> (2,0x1d86)
;   0x0cd6 st3 -> (51,0x1e72)
;   0x0cda st3 -> (2,0x17d2)
;   0x0cde st3 -> (2,0x1793)
;   0x0ce2 st3 -> (2,0x17f2)
;   0x0ce6 st3 -> (2,0x18d8)
;   0x0cea st3 -> (2,0x18ed)
;   0x0cee st3 -> (2,0x1902)
;   0x0cf2 st3 -> (2,0x1919)
;   0x0cf6 st3 -> (2,0x1954)
;   0x0cfa st3 -> (28,0x08c2)
;   0x0cfe st3 -> (2,0x1b92)
;   0x0d02 st3 -> (21,0x19ce)
;   0x0d06 st3 -> (51,0x1784)
;   0x0d0a st3 -> (28,0x0bb3)
;   0x0d0e st3 -> (51,0x1821)
;   0x0d12 st3 -> (51,0x1849)
;   0x0d16 st3 -> (51,0x1871)
;   0x0d1a st3 -> (9,0x0c1a)
;   0x0d1e st3 -> (28,0x09b6)
;   0x0d22 st3 -> (28,0x0ae4)
;   0x0d2a st3 -> (28,0x0d2e)
;   0x0d36 st3 -> (28,0x0836)
;   0x0d3a st3 -> (4,0x2908)
;   0x0d48 st3 -> (4,0x294a)
;   0x0d56 st3 -> (4,0x294a)
;   0x0d70 st5 -> (28,0x0d3a)
;   0x0d78 st5 -> (28,0x0d48)
;   0x0d80 st5 -> (28,0x0d56)

SEG28C  ENDS
        END
