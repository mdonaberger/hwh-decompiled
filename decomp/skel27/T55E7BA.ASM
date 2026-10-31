; T55E7BA.ASM - MAIN16.DLL ord-28 cell [0x055e,0x07ba) (604 B of 5,060; seg 28 gid 0x10d8, the sprite/wave-list segment). Segment census: 40 fns (armed-entry b8 ffff 1E class) 3,630 B + 15 runs 1,430 B = 5,060 checksum-true;
; 309 fixups by-tgt 1:56 2:18 4:31 5:15 8:9 10:2 21:5 24:1 27:3 28:70(self) 29:1 34:26 44:1 45:2 51:14 54:2 55:14 57:40; by-stype st3 205 / st2 68 / st5 36. Sibling kit zone [0x07ba,0x0b9b) = the FD07BA render (993 B slice; standing 39.98% - its re-author is the g2-queue S1 disposition, NOT this cell).
; THIS CELL: the MenuEntry trio A placement (fns 20-22, 412 B) + blk72 head 13caeb31 [0x55e,0x5a6) + blk60 x2 341d1577; p1-roll4 draft ZJ05A6 + its head run; trio byte-identity == the landed ord-26/30 Z-trios.
; zone md5 c1f31cd2d23879e329258bf643fed229 fixups 39 span 604 B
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

        DB 0ffh, 0ffh                                  ; 0x055e; st3@0x055e (4,0x2908) RAW/DEBT
        DB 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0560; st3@0x056c (4,0x294a) RAW/DEBT
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h ; 0x0570; st3@0x057a (4,0x294a) RAW/DEBT
        DB 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h ; 0x0580
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h ; 0x0590; st5@0x0594 (28,0x055e) RAW/DEBT; st5@0x059c (28,0x056c) RAW/DEBT
        DB 005h, 000h, 004h, 000h, 0ffh, 0ffh          ; 0x05a0; st5@0x05a4 (28,0x057a) RAW/DEBT
FN05a6:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x05a6; st2@0x05a7 (57,0x1fe4) RAW/DEBT
        DB 0b8h, 02eh, 000h                            ; 0x05b0
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x05b3 9a +st3 -> (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh          ; 0x05b8; st2@0x05b9 (28,0x055e) RAW/DEBT; st5@0x05bc (28,0x0588) RAW/DEBT
        CALL    FAR PTR @Op55_0000$qnv                 ; 0x05be 9a +st3 -> (55,0x0000) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh ; 0x05c3
        DB 046h, 0eeh, 050h                            ; 0x05d0
        CALL    FAR PTR @Op34_0fa8$qnv                 ; 0x05d3 9a +st3 -> (34,0x0fa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h ; 0x05d8
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eeh, 050h ; 0x05e0
        CALL    FAR PTR @Op34_1486$qnv                 ; 0x05eb 9a +st3 -> (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x05f0
        CALL    FAR PTR @Op34_0fa8$qnv                 ; 0x05fb 9a +st3 -> (34,0x0fa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h ; 0x0600
        DB 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h    ; 0x0610
        CALL    FAR PTR @Op34_0f3c$qnv                 ; 0x0617 9a +st3 -> (34,0x0f3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h                      ; 0x061c
        DB 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h ; 0x0620
        DB 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h ; 0x0630; st3@0x063c (4,0x2908) RAW/DEBT
        DB 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h ; 0x0640; st3@0x0646 (4,0x294a) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h ; 0x0650; st3@0x0654 (4,0x294a) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0660; st5@0x066e (28,0x063c) RAW/DEBT
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh ; 0x0670; st5@0x0676 (28,0x0654) RAW/DEBT
FN0678:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x0678; st2@0x0679 (57,0x1fe4) RAW/DEBT
        DB 08eh, 0d8h, 0b8h, 02eh, 000h                ; 0x0680
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0685 9a +st3 -> (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh          ; 0x068a; st2@0x068b (28,0x055e) RAW/DEBT; st5@0x068e (28,0x0662) RAW/DEBT
        CALL    FAR PTR @Op55_0000$qnv                 ; 0x0690 9a +st3 -> (55,0x0000) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x0695
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h ; 0x06a0
        CALL    FAR PTR @Op34_0e42$qnv                 ; 0x06ab 9a +st3 -> (34,0x0e42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h, 0feh, 083h ; 0x06b0; e8 -> 0x05a6 intra-cell
        DB 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah ; 0x06c0
        DB 002h, 016h, 08dh, 046h, 0eeh, 050h          ; 0x06d0
        CALL    FAR PTR @Op34_0f3c$qnv                 ; 0x06d6 9a +st3 -> (34,0x0f3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h                ; 0x06db
        DB 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h ; 0x06e0
        DB 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h ; 0x06f0; st3@0x06fb (4,0x2908) RAW/DEBT
        DB 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h ; 0x0700; st3@0x0705 (4,0x294a) RAW/DEBT
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0710; st3@0x0713 (4,0x294a) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h ; 0x0720; st5@0x072d (28,0x06fb) RAW/DEBT
        DB 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh    ; 0x0730; st5@0x0735 (28,0x0713) RAW/DEBT
FN0737:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0737; st2@0x0738 (57,0x1fe4) RAW/DEBT
        DB 0d8h, 0b8h, 02eh, 000h                      ; 0x0740
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0744 9a +st3 -> (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh          ; 0x0749; st2@0x074a (28,0x055e) RAW/DEBT; st5@0x074d (28,0x0721) RAW/DEBT
        CALL    FAR PTR @Op55_0000$qnv                 ; 0x074f 9a +st3 -> (55,0x0000) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h ; 0x0754
        DB 08dh, 046h, 0eeh, 050h                      ; 0x0760
        CALL    FAR PTR @Op34_0e42$qnv                 ; 0x0764 9a +st3 -> (34,0x0e42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h    ; 0x0769
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h ; 0x0770; e8 -> 0x05a6 intra-cell
        DB 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h ; 0x0780
        DB 016h, 08dh, 046h, 0eeh, 050h                ; 0x0790
        CALL    FAR PTR @Op34_0f3c$qnv                 ; 0x0795 9a +st3 -> (34,0x0f3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch          ; 0x079a
        DB 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h ; 0x07a0
        DB 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x07b0
; EXTRN demanded: @Op1_4106$qnv, @Op34_0e42$qnv, @Op34_0f3c$qnv, @Op34_0fa8$qnv, @Op34_1486$qnv, @Op55_0000$qnv
; DEBT rows:
;   0x055e st3 -> (4,0x2908)
;   0x056c st3 -> (4,0x294a)
;   0x057a st3 -> (4,0x294a)
;   0x0594 st5 -> (28,0x055e)
;   0x059c st5 -> (28,0x056c)
;   0x05a4 st5 -> (28,0x057a)
;   0x05a7 st2 -> (57,0x1fe4)
;   0x05b9 st2 -> (28,0x055e)
;   0x05bc st5 -> (28,0x0588)
;   0x063c st3 -> (4,0x2908)
;   0x0646 st3 -> (4,0x294a)
;   0x0654 st3 -> (4,0x294a)
;   0x066e st5 -> (28,0x063c)
;   0x0676 st5 -> (28,0x0654)
;   0x0679 st2 -> (57,0x1fe4)
;   0x068b st2 -> (28,0x055e)
;   0x068e st5 -> (28,0x0662)
;   0x06fb st3 -> (4,0x2908)
;   0x0705 st3 -> (4,0x294a)
;   0x0713 st3 -> (4,0x294a)
;   0x072d st5 -> (28,0x06fb)
;   0x0735 st5 -> (28,0x0713)
;   0x0738 st2 -> (57,0x1fe4)
;   0x074a st2 -> (28,0x055e)
;   0x074d st5 -> (28,0x0721)

SEG28C  ENDS
        END
