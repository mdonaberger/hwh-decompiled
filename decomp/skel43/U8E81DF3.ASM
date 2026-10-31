; U8E81DF3.ASM - UNLOCK.EXE ord-7 cell [0x18e8,0x1df3) (1291 B of 8219; seg 7 gid 0x1030, scene/scene_manager.cpp band).
; TRUE TWIN (measured this session): HH16 ord-7 == UNLOCK ord-7, md5 de90fd56d00cf839acac9c3d4dfa3c65, data AND all 130 fixups byte-identical - ONE authoring pass serves both EXEs (16,438 B per pass).
; Segment census: 26 fns (1E-class) 6,975 B + 10 runs 1,244 B = 8,219 checksum-true; 130 fixups by-tgt 1:46 14:19 15:4 40:10 7:51(self); by-stype st3 98 / st2 14 / st5 18; 79 far-call sites.
; zone md5 4d7b17b7527d6e62b4b1096dbd96deae fixups 21 span 1291 B
; DEBT CLASSES: st3 -> (1,*) CRT (@Op1_41cb/415e/40be + @Op1_480f NEW scaffold name); (14*)(15*)(40*) neighbor providers; (7,*) SELF = PUBLIC @Op7_<off>$qnv at wiring; st2 armed heads + self base slots -> DGROUP EH rebind; st5 imm-lits vtable/self slots (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG07C group in both EXE RSPs in target-offset order (retires the SEG07C cushion row); WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op15_0a89$qnv:FAR
        EXTRN   @Op15_0b21$qnv:FAR
        EXTRN   @Op15_0b49$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op40_030b$qnv:FAR
        EXTRN   @Op7_0000$qnv:FAR
        EXTRN   @Op7_1f64$qnv:FAR
        PUBLIC  @Op7_18e8$qnv
        PUBLIC  @Op7_1b58$qnv
        PUBLIC  @Op7_1af8$qnv
        PUBLIC  @Op7_1b06$qnv
        PUBLIC  @Op7_1b14$qnv
        PUBLIC  @Op7_1b22$qnv

SEG07C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG07C

FN18e8:
@Op7_18e8$qnv:                          ; = FN18e8 (the SEG07C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x18e8
        DB 08eh, 0d8h, 0b8h, 030h, 000h                ; 0x18f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x18f5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x18fa
        DB      0ffh, 0ffh              ; 0x18fb +st2 -> (7,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op7_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x18fd
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x1900 9a +st3 -> (40,0x0000) EMITTED
        DB 0c6h, 046h, 0d3h, 000h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h ; 0x1905
        DB 0d8h, 0ebh, 018h, 0c4h, 05eh, 0d8h, 066h, 026h, 08bh, 047h, 040h, 066h, 029h, 046h, 00eh, 0c4h ; 0x1910
        DB 05eh, 0d8h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0d8h, 0c4h, 05eh, 0d8h, 066h, 026h ; 0x1920
        DB 08bh, 047h, 040h, 066h, 03bh, 046h, 00eh, 07ch, 0dah, 066h, 08bh, 046h, 0d8h, 066h, 089h, 046h ; 0x1930
        DB 0d4h, 066h, 083h, 07eh, 00eh, 000h, 075h, 00ch, 0c4h, 05eh, 0d8h, 066h, 026h, 08bh, 047h, 00ch ; 0x1940
        DB 066h, 089h, 046h, 0d8h, 066h, 083h, 07eh, 00eh, 000h, 07eh, 064h, 066h, 08bh, 046h, 00eh, 066h ; 0x1950
        DB 003h, 046h, 012h, 0c4h, 05eh, 0d4h, 066h, 026h, 03bh, 047h, 040h, 07eh, 036h, 0c4h, 05eh, 0d4h ; 0x1960
        DB 066h, 026h, 08bh, 047h, 040h, 066h, 001h, 046h, 00ah, 0c4h, 05eh, 0d4h, 066h, 026h, 08bh, 047h ; 0x1970
        DB 040h, 066h, 02bh, 046h, 00eh, 066h, 029h, 046h, 012h, 0c4h, 05eh, 0d4h, 066h, 08bh, 046h, 00eh ; 0x1980
        DB 066h, 026h, 089h, 047h, 040h, 0c4h, 05eh, 0d4h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h ; 0x1990
        DB 0d4h, 0ebh, 014h, 0c4h, 05eh, 0d4h, 066h, 08bh, 046h, 012h, 066h, 026h, 029h, 047h, 040h, 066h ; 0x19a0
        DB 0c7h, 046h, 012h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 0d4h, 026h, 0c6h, 047h, 058h, 000h, 0e9h ; 0x19b0
        DB 0dch, 000h, 0c6h, 046h, 0d3h, 001h, 0c4h, 05eh, 0d4h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h ; 0x19c0
        DB 046h, 0ceh, 0c4h, 05eh, 0d4h, 066h, 026h, 08bh, 047h, 040h, 066h, 029h, 046h, 012h, 0c4h, 05eh ; 0x19d0
        DB 0d4h, 026h, 083h, 07fh, 010h, 001h, 075h, 02ah, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 0d4h, 026h ; 0x19e0
        DB 0ffh, 077h, 03eh, 026h, 0ffh, 077h, 03ch    ; 0x19f0
        CALL    FAR PTR @Op15_0a89$qnv                 ; 0x19f7 9a +st3 -> (15,0x0a89) EMITTED
        DB 083h, 0c4h, 008h, 0c4h                      ; 0x19fc
        DB 05eh, 0d4h, 026h, 0ffh, 077h, 03eh, 026h, 0ffh, 077h, 03ch ; 0x1a00
        CALL    FAR PTR @Op15_0b21$qnv                 ; 0x1a0a 9a +st3 -> (15,0x0b21) EMITTED
        DB 083h                                        ; 0x1a0f
        DB 0c4h, 004h, 0c4h, 05eh, 0d4h, 066h, 026h, 08bh, 047h, 040h, 066h, 001h, 046h, 00ah, 0c4h, 05eh ; 0x1a10
        DB 0d4h, 066h, 026h, 083h, 07fh, 00ch, 000h, 074h, 058h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 00eh ; 0x1a20
        DB 0e8h, 074h, 0eeh, 083h, 0c4h, 004h, 066h, 08bh, 046h, 0d4h, 066h, 089h, 046h, 0fah, 066h, 083h ; 0x1a30; e8 -> 0x08a7 cross-cell
        DB 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x1a40
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x1a4d 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h ; 0x1a52
        DB 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h ; 0x1a60; e8 -> 0x1a72 intra-cell
        DB 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 0ebh ; 0x1a70; e8 -> 0x1a83 intra-cell
        DB 015h, 0c4h, 05eh, 0d4h, 066h, 026h, 0c7h, 047h, 040h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 0d4h ; 0x1a80
        DB 026h, 081h, 067h, 032h, 0ffh, 0feh, 066h, 08bh, 046h, 0ceh, 066h, 089h, 046h, 0d4h, 066h, 083h ; 0x1a90
        DB 07eh, 0d4h, 000h, 074h, 010h, 0c4h, 05eh, 0d4h, 066h, 026h, 08bh, 047h, 040h, 066h, 03bh, 046h ; 0x1aa0
        DB 012h, 00fh, 08eh, 00dh, 0ffh, 066h, 083h, 07eh, 012h, 000h, 07eh, 014h, 0c4h, 05eh, 0d4h, 066h ; 0x1ab0
        DB 08bh, 046h, 012h, 066h, 026h, 029h, 047h, 040h, 0c4h, 05eh, 0d4h, 026h, 0c6h, 047h, 058h, 000h ; 0x1ac0
        DB 080h, 07eh, 0d3h, 000h, 074h, 014h, 066h, 083h, 07eh, 0d8h, 000h, 074h, 00dh, 0ffh, 076h, 0dah ; 0x1ad0
        DB 0ffh, 076h, 0d8h, 00eh, 0e8h, 057h, 0f4h, 083h, 0c4h, 004h, 08bh, 046h, 0dch, 036h, 0a3h, 014h ; 0x1ae0; e8 -> 0x0f3e cross-cell
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1af0
@Op7_1af8$qnv LABEL BYTE                        ; = 0x1af8 (XL0715 mint)
        DD      FAR PTR @Op7_1f64$qnv                  ; 0x1af8 +st3 -> (7,0x1f64) EMITTED
        DB 087h, 020h, 0fah, 0ffh ; 0x1afc
        DB 000h, 000h, 000h, 000h, 000h, 000h ; 0x1b00
@Op7_1b06$qnv LABEL BYTE                        ; = 0x1b06 (XL0715 mint)
        DD      FAR PTR @Op7_1f64$qnv                  ; 0x1b06 +st3 -> (7,0x1f64) EMITTED
        DB 087h, 020h, 0f6h, 0ffh, 000h, 000h ; 0x1b0a
        DB 000h, 000h, 000h, 000h ; 0x1b10
@Op7_1b14$qnv LABEL BYTE                        ; = 0x1b14 (XL0715 mint)
        DD      FAR PTR @Op7_1f64$qnv                  ; 0x1b14 +st3 -> (7,0x1f64) EMITTED
        DB 087h, 020h, 0f2h, 0ffh, 000h, 000h, 000h, 000h ; 0x1b18
        DB 000h, 000h ; 0x1b20
@Op7_1b22$qnv LABEL BYTE                        ; = 0x1b22 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0d4h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x1b22
        DB 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x1b30; st5@0x1b36 (7,0x1af8) RAW/DEBT
        DB 016h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x1b40; st5@0x1b46 (7,0x1b06) RAW/DEBT
        DB 026h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x1b50; st5@0x1b56 (7,0x1b14) RAW/DEBT
FN1b58:
@Op7_1b58$qnv:                          ; = FN1b58 (the SEG07C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1b58
        DB 08eh, 0d8h, 0b8h, 042h, 000h                ; 0x1b60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b65 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x1b6a
        DB      0ffh, 0ffh              ; 0x1b6b +st2 -> (7,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op7_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x1b6d
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x1b70 9a +st3 -> (40,0x0000) EMITTED
        DB 066h, 0c7h, 046h, 0cch, 000h, 000h, 000h, 000h, 066h, 08bh, 046h ; 0x1b75
        DB 00eh, 066h, 02bh, 046h, 00ah, 066h, 089h, 046h, 0c0h, 066h, 0c7h, 046h, 0d0h, 000h, 000h, 000h ; 0x1b80
        DB 000h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0c4h, 0ebh, 018h, 0c4h, 05eh, 0c4h, 066h, 026h ; 0x1b90
        DB 08bh, 047h, 040h, 066h, 029h, 046h, 00ah, 0c4h, 05eh, 0c4h, 066h, 026h, 08bh, 047h, 008h, 066h ; 0x1ba0
        DB 089h, 046h, 0c4h, 0c4h, 05eh, 0c4h, 066h, 026h, 08bh, 047h, 040h, 066h, 03bh, 046h, 00ah, 07fh ; 0x1bb0
        DB 00bh, 0c4h, 05eh, 0c4h, 066h, 026h, 083h, 07fh, 008h, 000h, 075h, 0cfh, 066h, 083h, 07eh, 0c0h ; 0x1bc0
        DB 000h, 075h, 06dh, 0ebh, 00ch, 0c4h, 05eh, 0c4h, 066h, 026h, 08bh, 047h, 00ch, 066h, 089h, 046h ; 0x1bd0
        DB 0c4h, 0c4h, 05eh, 0c4h, 026h, 083h, 07fh, 010h, 001h, 074h, 0eah, 06ah, 059h ; 0x1be0
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x1bed 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 026h, 0c7h ; 0x1bf2
        DB 046h, 0e0h, 00eh, 000h, 0ffh, 076h, 0c6h, 0ffh, 076h, 0c4h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x1c00
        DB 00eh, 0e8h, 043h, 0e9h, 083h, 0c4h, 008h, 066h, 036h, 083h, 02eh, 010h, 000h, 002h, 0c7h, 046h ; 0x1c10; e8 -> 0x0557 cross-cell
        DB 0e0h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0d2h, 089h, 046h ; 0x1c20
        DB 0d0h, 0c4h, 05eh, 0d0h, 066h, 026h, 0c7h, 047h, 040h, 000h, 000h, 000h, 000h, 0e9h, 09eh, 001h ; 0x1c30
        DB 066h, 083h, 07eh, 00ah, 000h, 00fh, 085h, 084h, 000h, 0c4h, 05eh, 0c4h, 026h, 083h, 07fh, 010h ; 0x1c40
        DB 001h, 075h, 07ah, 066h, 08bh, 046h, 0c4h, 066h, 089h, 046h, 0bch, 0ebh, 00ch, 0c4h, 05eh, 0bch ; 0x1c50
        DB 066h, 026h, 08bh, 047h, 00ch, 066h, 089h, 046h, 0bch, 0c4h, 05eh, 0bch, 026h, 083h, 07fh, 010h ; 0x1c60
        DB 001h, 074h, 0eah, 06ah, 059h                ; 0x1c70
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x1c75 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f8h          ; 0x1c7a
        DB 089h, 046h, 0f6h, 00bh, 0c2h, 074h, 026h, 0c7h, 046h, 0e0h, 01eh, 000h, 0ffh, 076h, 0beh, 0ffh ; 0x1c80
        DB 076h, 0bch, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 00eh, 0e8h, 0bbh, 0e8h, 083h, 0c4h, 008h, 066h ; 0x1c90; e8 -> 0x0557 cross-cell; e8 -> 0x-1edf cross-cell
        DB 036h, 083h, 02eh, 010h, 000h, 002h, 0c7h, 046h, 0e0h, 016h, 000h, 0ebh, 000h, 08bh, 056h, 0f8h ; 0x1ca0
        DB 08bh, 046h, 0f6h, 089h, 056h, 0d2h, 089h, 046h, 0d0h, 0c4h, 05eh, 0d0h, 066h, 026h, 0c7h, 047h ; 0x1cb0
        DB 040h, 000h, 000h, 000h, 000h, 066h, 08bh, 046h, 0d0h, 066h, 089h, 046h, 0cch, 0e9h, 0f5h, 000h ; 0x1cc0
        DB 06ah, 059h                                  ; 0x1cd0
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x1cd2 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f4h, 089h, 046h, 0f2h ; 0x1cd7
        DB 00bh, 0c2h, 074h, 026h, 0c7h, 046h, 0e0h, 02eh, 000h, 0ffh, 076h, 0c6h, 0ffh, 076h, 0c4h, 0ffh ; 0x1ce0
        DB 076h, 0f4h, 0ffh, 076h, 0f2h, 00eh, 0e8h, 05eh, 0e8h, 083h, 0c4h, 008h, 066h, 036h, 083h, 02eh ; 0x1cf0; e8 -> 0x0557 cross-cell; e8 -> 0x-1e82 cross-cell
        DB 010h, 000h, 002h, 0c7h, 046h, 0e0h, 026h, 000h, 0ebh, 000h, 08bh, 056h, 0f4h, 08bh, 046h, 0f2h ; 0x1d00
        DB 089h, 056h, 0cah, 089h, 046h, 0c8h, 0c4h, 05eh, 0c8h, 066h, 08bh, 046h, 00ah, 066h, 026h, 029h ; 0x1d10
        DB 047h, 040h, 0c4h, 05eh, 0c8h, 066h, 026h, 08bh, 047h, 040h, 066h, 03bh, 046h, 0c0h, 07eh, 013h ; 0x1d20
        DB 066h, 083h, 07eh, 00eh, 0ffh, 074h, 00ch, 0c4h, 05eh, 0c8h, 066h, 08bh, 046h, 0c0h, 066h, 026h ; 0x1d30
        DB 089h, 047h, 040h, 0c4h, 05eh, 0c8h, 026h, 081h, 067h, 032h, 0ffh, 0feh, 0c4h, 05eh, 0c4h, 026h ; 0x1d40
        DB 083h, 07fh, 010h, 001h, 075h, 01eh, 0c4h, 05eh, 0c4h, 026h, 0ffh, 077h, 03eh, 026h, 0ffh, 077h ; 0x1d50
        DB 03ch                                        ; 0x1d60
        CALL    FAR PTR @Op15_0b49$qnv                 ; 0x1d61 9a +st3 -> (15,0x0b49) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0c8h, 026h, 089h, 057h, 03eh ; 0x1d66
        DB 026h, 089h, 047h, 03ch, 066h, 083h, 07eh, 0d0h, 000h, 075h, 00ah, 066h, 08bh, 046h, 0c8h, 066h ; 0x1d70
        DB 089h, 046h, 0d0h, 0ebh, 018h, 0c4h, 05eh, 0cch, 066h, 08bh, 046h, 0c8h, 066h, 026h, 089h, 047h ; 0x1d80
        DB 008h, 0c4h, 05eh, 0c8h, 066h, 08bh, 046h, 0cch, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 0c8h ; 0x1d90
        DB 066h, 026h, 08bh, 047h, 040h, 066h, 029h, 046h, 0c0h, 066h, 08bh, 046h, 0c8h, 066h, 089h, 046h ; 0x1da0
        DB 0cch, 0c4h, 05eh, 0c4h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0c4h, 066h, 0c7h, 046h ; 0x1db0
        DB 00ah, 000h, 000h, 000h, 000h, 066h, 083h, 07eh, 0c4h, 000h, 074h, 012h, 066h, 083h, 07eh, 0c0h ; 0x1dc0
        DB 000h, 00fh, 08fh, 0fbh, 0feh, 066h, 083h, 07eh, 00eh, 0ffh, 00fh, 084h, 0f2h, 0feh, 08bh, 056h ; 0x1dd0
        DB 0d2h, 08bh, 046h, 0d0h, 08bh, 05eh, 0d4h, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh ; 0x1de0
        DB 05dh, 04dh, 0cbh                            ; 0x1df0
; EXTRN demanded: @Op15_0a89$qnv, @Op15_0b21$qnv, @Op15_0b49$qnv, @Op1_415e$qnv, @Op1_41cb$qnv, @Op40_0000$qnv, @Op40_030b$qnv
; DEBT rows:
;   0x18fb st2 -> (7,0x0000)
;   0x18fe st5 -> (7,0x18d2)
;   0x1af8 st3 -> (7,0x1f64)
;   0x1b06 st3 -> (7,0x1f64)
;   0x1b14 st3 -> (7,0x1f64)
;   0x1b36 st5 -> (7,0x1af8)
;   0x1b46 st5 -> (7,0x1b06)
;   0x1b56 st5 -> (7,0x1b14)
;   0x1b6b st2 -> (7,0x0000)
;   0x1b6e st5 -> (7,0x1b22)

SEG07C  ENDS
        END
