; U094ABE4.ASM - UNLOCK.EXE ord-7 cell [0x094a,0x0be4) (666 B of 8219; seg 7 gid 0x1030, scene/scene_manager.cpp band).
; TRUE TWIN (measured this session): HH16 ord-7 == UNLOCK ord-7, md5 de90fd56d00cf839acac9c3d4dfa3c65, data AND all 130 fixups byte-identical - ONE authoring pass serves both EXEs (16,438 B per pass).
; Segment census: 26 fns (1E-class) 6,975 B + 10 runs 1,244 B = 8,219 checksum-true; 130 fixups by-tgt 1:46 14:19 15:4 40:10 7:51(self); by-stype st3 98 / st2 14 / st5 18; 79 far-call sites.
; zone md5 be4017f976e32f4bdcee3d37bdaeedd5 fixups 15 span 666 B
; DEBT CLASSES: st3 -> (1,*) CRT (@Op1_41cb/415e/40be + @Op1_480f NEW scaffold name); (14*)(15*)(40*) neighbor providers; (7,*) SELF = PUBLIC @Op7_<off>$qnv at wiring; st2 armed heads + self base slots -> DGROUP EH rebind; st5 imm-lits vtable/self slots (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG07C group in both EXE RSPs in target-offset order (retires the SEG07C cushion row); WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op15_0b21$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op40_030b$qnv:FAR
        EXTRN   @Op7_0000$qnv:FAR
        EXTRN   @Op7_1f64$qnv:FAR
        PUBLIC  @Op7_094a$qnv
        PUBLIC  @Op7_0a34$qnv
        PUBLIC  @Op7_0a10$qnv
        PUBLIC  @Op7_0a1e$qnv
        PUBLIC  @Op7_0bc0$qnv
        PUBLIC  @Op7_0bce$qnv

SEG07C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG07C

FN094a:
@Op7_094a$qnv:                          ; = FN094a (the SEG07C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x094a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02ah, 000h    ; 0x0950
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0957 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x095c
        DB      0ffh, 0ffh              ; 0x095d +st2 -> (7,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op7_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh ; 0x095f
        DB 0ffh, 0ffh                                  ; 0x0960; st5@0x0960 (7,0x0934) RAW/DEBT
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x0962 9a +st3 -> (40,0x0000) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0d8h, 0e9h ; 0x0967
        DB 087h, 000h, 0c4h, 05eh, 0d8h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0d4h, 0ffh, 076h ; 0x0970
        DB 0dah, 0ffh, 076h, 0d8h, 00eh, 0e8h, 078h, 0f6h, 083h, 0c4h, 004h, 0c4h, 05eh, 0d8h, 026h, 083h ; 0x0980; e8 -> 0x0000 cross-cell
        DB 07fh, 010h, 001h, 075h, 013h, 0c4h, 05eh, 0d8h, 026h, 0ffh, 077h, 03eh, 026h, 0ffh, 077h, 03ch ; 0x0990
        CALL    FAR PTR @Op15_0b21$qnv                 ; 0x09a0 9a +st3 -> (15,0x0b21) EMITTED
        DB 083h, 0c4h, 004h, 066h, 08bh, 046h, 0d8h, 066h, 089h, 046h, 0fah ; 0x09a5
        DB 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x09b0
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x09bf 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h ; 0x09c4
        DB 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh ; 0x09d0; e8 -> 0x09e4 intra-cell
        DB 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh ; 0x09e0; e8 -> 0x09f5 intra-cell
        DB 000h, 066h, 08bh, 046h, 0d4h, 066h, 089h, 046h, 0d8h, 066h, 083h, 07eh, 0d8h, 000h, 00fh, 085h ; 0x09f0
        DB 070h, 0ffh, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0a00
@Op7_0a10$qnv LABEL BYTE                        ; = 0x0a10 (XL0715 mint)
        DD      FAR PTR @Op7_1f64$qnv                  ; 0x0a10 +st3 -> (7,0x1f64) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0a14
@Op7_0a1e$qnv LABEL BYTE                        ; = 0x0a1e (XL0715 mint)
        DB 000h, 000h ; 0x0a1e
        DB 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x0a20
        DB 000h, 000h, 0ffh, 0ffh                      ; 0x0a30; st5@0x0a32 (7,0x0a10) RAW/DEBT
FN0a34:
@Op7_0a34$qnv:                          ; = FN0a34 (the SEG07C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh ; 0x0a34
        DB 000h                                        ; 0x0a40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a41 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x0a46
        DB      0ffh, 0ffh              ; 0x0a47 +st2 -> (7,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op7_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x0a49
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x0a4c 9a +st3 -> (40,0x0000) EMITTED
        DB 066h, 0c7h, 046h, 0d4h, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0d8h, 000h, 000h, 000h ; 0x0a51
        DB 000h, 066h, 083h, 07eh, 00ah, 000h, 00fh, 084h, 041h, 001h, 066h, 083h, 07eh, 006h, 000h, 00fh ; 0x0a60
        DB 08eh, 038h, 001h, 0e9h, 02ch, 001h, 06ah, 059h ; 0x0a70
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x0a78 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h                            ; 0x0a7d
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 032h, 0c7h, 046h, 0e8h, 00eh, 000h, 0c4h ; 0x0a80; e8 -> 0x0a9d intra-cell
        DB 05eh, 012h, 026h, 08bh, 007h, 06bh, 0c0h, 022h, 08bh, 056h, 00ah, 003h, 0d0h, 0ffh, 076h, 00ch ; 0x0a90
        DB 052h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 020h, 0f9h, 083h, 0c4h, 008h, 066h, 036h ; 0x0aa0; e8 -> 0x03cb cross-cell
        DB 083h, 02eh, 010h, 000h, 002h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh ; 0x0ab0; e8 -> 0x0ac0 intra-cell
        DB 046h, 0fah, 089h, 056h, 0d2h, 089h, 046h, 0d0h, 0c4h, 05eh, 012h, 026h, 08bh, 007h, 0c1h, 0e0h ; 0x0ac0
        DB 002h, 0c4h, 05eh, 00eh, 003h, 0d8h, 066h, 026h, 083h, 03fh, 0ffh, 074h, 01fh, 0c4h, 05eh, 012h ; 0x0ad0
        DB 026h, 08bh, 007h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 00eh, 003h, 0d8h, 066h, 026h, 08bh, 007h, 0c4h ; 0x0ae0
        DB 05eh, 016h, 066h, 026h, 02bh, 007h, 066h, 03bh, 046h, 01ah, 07eh, 03bh, 0c4h, 05eh, 0d0h, 066h ; 0x0af0
        DB 08bh, 046h, 01ah, 066h, 026h, 089h, 047h, 040h, 0c4h, 05eh, 012h, 026h, 08bh, 007h, 0c1h, 0e0h ; 0x0b00
        DB 002h, 0c4h, 05eh, 00eh, 003h, 0d8h, 066h, 026h, 083h, 03fh, 0ffh, 075h, 00dh, 0c4h, 05eh, 016h ; 0x0b10
        DB 066h, 026h, 0c7h, 007h, 000h, 000h, 000h, 000h, 0ebh, 00bh, 0c4h, 05eh, 016h, 066h, 08bh, 046h ; 0x0b20
        DB 01ah, 066h, 026h, 001h, 007h, 0ebh, 033h, 0c4h, 05eh, 012h, 026h, 08bh, 007h, 0c1h, 0e0h, 002h ; 0x0b30
        DB 0c4h, 05eh, 00eh, 003h, 0d8h, 066h, 026h, 08bh, 007h, 0c4h, 05eh, 016h, 066h, 026h, 02bh, 007h ; 0x0b40
        DB 0c4h, 05eh, 0d0h, 066h, 026h, 089h, 047h, 040h, 0c4h, 05eh, 012h, 066h, 026h, 0ffh, 007h, 0c4h ; 0x0b50
        DB 05eh, 016h, 066h, 026h, 0c7h, 007h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 0d0h, 066h, 026h, 08bh ; 0x0b60
        DB 047h, 040h, 066h, 029h, 046h, 01ah, 066h, 083h, 07eh, 0d8h, 000h, 075h, 00ah, 066h, 08bh, 046h ; 0x0b70
        DB 0d0h, 066h, 089h, 046h, 0d8h, 0ebh, 013h, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 0ffh, 076h, 0d6h ; 0x0b80
        DB 0ffh, 076h, 0d4h, 00eh, 0e8h, 0b3h, 0fch, 083h, 0c4h, 008h, 066h, 08bh, 046h, 0d0h, 066h, 089h ; 0x0b90; e8 -> 0x084a cross-cell
        DB 046h, 0d4h, 066h, 083h, 07eh, 01ah, 000h, 00fh, 08fh, 0cbh, 0feh, 08bh, 056h, 0dah, 08bh, 046h ; 0x0ba0
        DB 0d8h, 08bh, 05eh, 0dch, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0bb0
@Op7_0bc0$qnv LABEL BYTE                        ; = 0x0bc0 (XL0715 mint)
        DD      FAR PTR @Op7_1f64$qnv                  ; 0x0bc0 +st3 -> (7,0x1f64) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0bc4
@Op7_0bce$qnv LABEL BYTE                        ; = 0x0bce (XL0715 mint)
        DB 000h, 000h ; 0x0bce
        DB 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x0bd0
        DB 000h, 000h, 0ffh, 0ffh                      ; 0x0be0; st5@0x0be2 (7,0x0bc0) RAW/DEBT
; EXTRN demanded: @Op15_0b21$qnv, @Op1_415e$qnv, @Op1_41cb$qnv, @Op40_0000$qnv, @Op40_030b$qnv
; DEBT rows:
;   0x095d st2 -> (7,0x0000)
;   0x0960 st5 -> (7,0x0934)
;   0x0a10 st3 -> (7,0x1f64)
;   0x0a32 st5 -> (7,0x0a10)
;   0x0a47 st2 -> (7,0x0000)
;   0x0a4a st5 -> (7,0x0a1e)
;   0x0bc0 st3 -> (7,0x1f64)
;   0x0be2 st5 -> (7,0x0bc0)

SEG07C  ENDS
        END
