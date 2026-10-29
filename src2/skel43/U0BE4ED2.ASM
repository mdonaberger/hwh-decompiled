; U0BE4ED2.ASM - UNLOCK.EXE ord-7 cell [0x0be4,0x0ed2) (750 B of 8219; seg 7 gid 0x1030, scene/scene_manager.cpp band).
; TRUE TWIN (measured this session): HH16 ord-7 == UNLOCK ord-7, md5 de90fd56d00cf839acac9c3d4dfa3c65, data AND all 130 fixups byte-identical - ONE authoring pass serves both EXEs (16,438 B per pass).
; Segment census: 26 fns (1E-class) 6,975 B + 10 runs 1,244 B = 8,219 checksum-true; 130 fixups by-tgt 1:46 14:19 15:4 40:10 7:51(self); by-stype st3 98 / st2 14 / st5 18; 79 far-call sites.
; zone md5 2b70e9c6eaa4c669f2c17515d9815e20 fixups 12 span 750 B
; DEBT CLASSES: st3 -> (1,*) CRT (@Op1_41cb/415e/40be + @Op1_480f NEW scaffold name); (14*)(15*)(40*) neighbor providers; (7,*) SELF = PUBLIC @Op7_<off>$qnv at wiring; st2 armed heads + self base slots -> DGROUP EH rebind; st5 imm-lits vtable/self slots (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG07C group in both EXE RSPs in target-offset order (retires the SEG07C cushion row); WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op14_0b6d$qnv:FAR
        EXTRN   @Op14_0bf7$qnv:FAR
        EXTRN   @Op14_14ba$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op7_0000$qnv:FAR
        PUBLIC  @Op7_0be4$qnv

SEG07C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG07C

FN0be4:
@Op7_0be4$qnv:                          ; = FN0be4 (the SEG07C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 04ah ; 0x0be4
        DB 000h                                        ; 0x0bf0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0bf1 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x0bf6
        DB      0ffh, 0ffh              ; 0x0bf7 +st2 -> (7,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op7_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x0bf9
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x0bfc 9a +st3 -> (40,0x0000) EMITTED
        DB 06ah, 059h                                  ; 0x0c01
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x0c03 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h ; 0x0c08
        DB 0fah, 00bh, 0c2h, 074h, 026h, 0c7h, 046h, 0e8h, 00eh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0c10; e8 -> 0x0c28 intra-cell
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 02dh, 0f9h, 083h, 0c4h, 008h, 066h, 036h, 083h ; 0x0c20; e8 -> 0x0557 cross-cell
        DB 02eh, 010h, 000h, 002h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h ; 0x0c30; e8 -> 0x0c3f intra-cell
        DB 0fah, 089h, 056h, 0dah, 089h, 046h, 0d8h, 06ah, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x0c40
        DB 00eh, 0e8h, 0fbh, 012h, 083h, 0c4h, 006h, 0c4h, 05eh, 0d8h, 026h, 0c7h, 047h, 010h, 000h, 000h ; 0x0c50; e8 -> 0x1f4f cross-cell
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 015h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0c60
        DB 05fh, 008h, 08bh, 046h, 0dah, 08bh, 056h, 0d8h, 026h, 089h, 047h, 00eh, 026h, 089h, 057h, 00ch ; 0x0c70
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 0d8h, 066h, 026h, 089h, 047h, 008h ; 0x0c80
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0d8h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 0d8h, 066h ; 0x0c90
        DB 08bh, 046h, 006h, 066h, 026h, 089h, 047h, 00ch, 066h, 083h, 07eh, 00ah, 000h, 075h, 026h, 08bh ; 0x0ca0
        DB 046h, 0d8h, 005h, 050h, 000h, 0ffh, 076h, 0dah, 050h, 08bh, 046h, 006h, 005h, 050h, 000h, 0ffh ; 0x0cb0
        DB 076h, 008h, 050h, 0b9h, 009h, 000h          ; 0x0cc0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0cc6 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c6h                ; 0x0ccb
        DB 047h, 058h, 000h, 0ebh, 016h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 040h, 066h, 03bh, 046h ; 0x0cd0
        DB 00ah, 074h, 008h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 058h, 000h, 0c4h, 05eh, 006h, 066h, 026h ; 0x0ce0
        DB 08bh, 047h, 040h, 066h, 02bh, 046h, 00ah, 0c4h, 05eh, 0d8h, 066h, 026h, 089h, 047h, 040h, 0c4h ; 0x0cf0
        DB 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 040h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0d00
        DB 006h, 090h, 00eh, 0e8h, 0bch, 001h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h ; 0x0d10; e8 -> 0x0ed2 cross-cell
        DB 0c4h, 004h, 066h, 003h, 046h, 00ah, 066h, 089h, 046h, 0d4h, 066h, 083h, 07eh, 0d4h, 000h, 07eh ; 0x0d20
        DB 00eh, 066h, 0ffh, 04eh, 0d4h, 066h, 0c7h, 046h, 0d0h, 001h, 000h, 000h, 000h, 0ebh, 008h, 066h ; 0x0d30
        DB 0c7h, 046h, 0d0h, 000h, 000h, 000h, 000h, 06ah, 000h, 016h, 08dh, 046h, 0cch, 050h, 066h, 0ffh ; 0x0d40
        DB 076h, 0d4h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h ; 0x0d50
        CALL    FAR PTR @Op14_0b6d$qnv                 ; 0x0d5d 9a +st3 -> (14,0x0b6d) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h                ; 0x0d62
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x0d67 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h                      ; 0x0d6c
        DB 056h, 0c6h, 089h, 046h, 0c4h, 066h, 08bh, 046h, 0cch, 066h, 003h, 046h, 0d0h, 0c4h, 05eh, 0c4h ; 0x0d70
        DB 066h, 026h, 03bh, 047h, 01dh, 075h, 02ah, 0ffh, 076h, 0c6h, 0ffh, 076h, 0c4h ; 0x0d80
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x0d8d 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0cah, 089h, 046h, 0c8h, 00bh, 0c2h, 074h, 012h, 066h ; 0x0d92
        DB 08bh, 046h, 0c8h, 066h, 089h, 046h, 0c4h, 066h, 0c7h, 046h, 0cch, 000h, 000h, 000h, 000h, 0ebh ; 0x0da0
        DB 008h, 066h, 08bh, 046h, 0d0h, 066h, 001h, 046h, 0cch, 0c4h, 05eh, 0d8h, 066h, 08bh, 046h, 0c4h ; 0x0db0
        DB 066h, 026h, 089h, 047h, 012h, 0c4h, 05eh, 0d8h, 066h, 08bh, 046h, 0cch, 066h, 026h, 089h, 047h ; 0x0dc0
        DB 016h, 066h, 083h, 07eh, 0cch, 000h, 07eh, 008h, 0c4h, 05eh, 0c4h, 026h, 0c6h, 047h, 03dh, 000h ; 0x0dd0
        DB 066h, 083h, 07eh, 0cch, 000h, 075h, 014h, 066h, 08bh, 046h, 0d8h, 066h, 089h, 046h, 0c0h, 0c4h ; 0x0de0
        DB 05eh, 0c4h, 066h, 08bh, 046h, 0c0h, 066h, 026h, 089h, 047h, 02dh, 0c4h, 05eh, 0d8h, 066h, 026h ; 0x0df0
        DB 08bh, 047h, 040h, 0c4h, 05eh, 0c4h, 066h, 026h, 08bh, 057h, 01dh, 066h, 02bh, 056h, 0cch, 066h ; 0x0e00
        DB 02bh, 0c2h, 066h, 089h, 046h, 0bch, 0ebh, 034h, 0ffh, 076h, 0c6h, 0ffh, 076h, 0c4h ; 0x0e10
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x0e1e 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0c6h, 089h, 046h, 0c4h, 066h, 08bh, 046h, 0d8h ; 0x0e23
        DB 066h, 089h, 046h, 0b8h, 0c4h, 05eh, 0c4h, 066h, 08bh, 046h, 0b8h, 066h, 026h, 089h, 047h, 02dh ; 0x0e30
        DB 0c4h, 05eh, 0c4h, 066h, 026h, 08bh, 047h, 01dh, 066h, 029h, 046h, 0bch, 066h, 083h, 07eh, 0bch ; 0x0e40
        DB 000h, 07fh, 0c5h, 066h, 083h, 07eh, 0bch, 000h, 075h, 053h, 0ffh, 076h, 0c6h, 0ffh, 076h, 0c4h ; 0x0e50
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x0e60 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0c6h, 089h, 046h, 0c4h, 0ebh, 028h ; 0x0e65
        DB 066h, 08bh, 046h, 0d8h, 066h, 089h, 046h, 0b4h, 0c4h, 05eh, 0c4h, 066h, 08bh, 046h, 0b4h, 066h ; 0x0e70
        DB 026h, 089h, 047h, 02dh, 0ffh, 076h, 0c6h, 0ffh, 076h, 0c4h ; 0x0e80
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x0e8a 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h                                        ; 0x0e8f
        DB 0c4h, 004h, 089h, 056h, 0c6h, 089h, 046h, 0c4h, 066h, 083h, 07eh, 0c4h, 000h, 074h, 00eh, 0c4h ; 0x0e90
        DB 05eh, 0c4h, 066h, 026h, 08bh, 047h, 02dh, 066h, 03bh, 046h, 006h, 074h, 0c3h, 06ah, 0ffh, 0ffh ; 0x0ea0
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 095h, 010h, 083h, 0c4h, 006h, 08bh, 056h, 0dah ; 0x0eb0; e8 -> 0x1f4f cross-cell
        DB 08bh, 046h, 0d8h, 08bh, 05eh, 0dch, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0ec0
        DB 04dh, 0cbh                                  ; 0x0ed0
; EXTRN demanded: @Op14_0b6d$qnv, @Op14_0bf7$qnv, @Op14_14ba$qnv, @Op1_415e$qnv, @Op1_41cb$qnv, @Op1_480f$qnv, @Op40_0000$qnv
; DEBT rows:
;   0x0bf7 st2 -> (7,0x0000)
;   0x0bfa st5 -> (7,0x0bce)

SEG07C  ENDS
        END
