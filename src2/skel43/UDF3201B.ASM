; UDF3201B.ASM - UNLOCK.EXE ord-7 cell [0x1df3,0x201b) (552 B of 8219; seg 7 gid 0x1030, scene/scene_manager.cpp band).
; TRUE TWIN (measured this session): HH16 ord-7 == UNLOCK ord-7, md5 de90fd56d00cf839acac9c3d4dfa3c65, data AND all 130 fixups byte-identical - ONE authoring pass serves both EXEs (16,438 B per pass).
; Segment census: 26 fns (1E-class) 6,975 B + 10 runs 1,244 B = 8,219 checksum-true; 130 fixups by-tgt 1:46 14:19 15:4 40:10 7:51(self); by-stype st3 98 / st2 14 / st5 18; 79 far-call sites.
; zone md5 a7da8e375e0a6a3de1530acf45810271 fixups 14 span 552 B
; DEBT CLASSES: st3 -> (1,*) CRT (@Op1_41cb/415e/40be + @Op1_480f NEW scaffold name); (14*)(15*)(40*) neighbor providers; (7,*) SELF = PUBLIC @Op7_<off>$qnv at wiring; st2 armed heads + self base slots -> DGROUP EH rebind; st5 imm-lits vtable/self slots (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG07C group in both EXE RSPs in target-offset order (retires the SEG07C cushion row); BYTE SEGDEF, odd-start law.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op14_0bf7$qnv:FAR
        EXTRN   @Op1_40d8$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op7_00d0$qnv:FAR
        EXTRN   @Op7_07b7$qnv:FAR
        PUBLIC  @Op7_1df3$qnv
        PUBLIC  @Op7_1e95$qnv
        PUBLIC  @Op7_1ee7$qnv
        PUBLIC  @Op7_1f4f$qnv
        PUBLIC  @Op7_1f64$qnv
        PUBLIC  @Op7_1f7b$qnv
        PUBLIC  @Op7_1fc1$qnv
        PUBLIC  @Op7_1fcd$qnv
        PUBLIC  @Op7_1fd9$qnv

SEG07C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG07C

FN1df3:
@Op7_1df3$qnv:                          ; = FN1df3 (the SEG07C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x1df3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1e00 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h ; 0x1e05
        DB 0f6h, 000h, 000h, 000h, 000h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0f2h, 0ebh, 068h, 0ebh ; 0x1e10
        DB 020h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 01dh, 066h, 001h, 046h, 0f6h, 0ffh, 076h, 00ch ; 0x1e20
        DB 0ffh, 076h, 00ah                            ; 0x1e30
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x1e33 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 00ch, 089h, 046h ; 0x1e38
        DB 00ah, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 01dh, 066h, 003h, 046h, 0f6h, 066h, 03bh, 046h ; 0x1e40
        DB 0fah, 07eh, 0ceh, 0c4h, 05eh, 0f2h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 012h, 066h ; 0x1e50
        DB 08bh, 046h, 0fah, 066h, 02bh, 046h, 0f6h, 0c4h, 05eh, 0f2h, 066h, 026h, 089h, 047h, 016h, 0c4h ; 0x1e60
        DB 05eh, 0f2h, 066h, 026h, 08bh, 047h, 040h, 066h, 001h, 046h, 0fah, 0c4h, 05eh, 0f2h, 066h, 026h ; 0x1e70
        DB 08bh, 047h, 008h, 066h, 089h, 046h, 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 075h, 091h, 08dh, 066h ; 0x1e80
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x1e90
FN1e95:
@Op7_1e95$qnv:                          ; = FN1e95 (the SEG07C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x1e95
        DB 0c0h                                        ; 0x1ea0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1ea1 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 044h, 000h, 074h ; 0x1ea6
        DB 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 02bh, 000h, 083h, 0c4h, 004h, 0c4h ; 0x1eb0; e8 -> 0x1ee7 intra-cell
        DB 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 044h, 0c4h, 05eh, 006h, 066h, 08bh ; 0x1ec0
        DB 046h, 00eh, 066h, 026h, 089h, 047h, 048h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 012h, 066h, 026h ; 0x1ed0
        DB 089h, 047h, 04ch, 01fh, 05dh, 04dh, 0cbh    ; 0x1ee0
FN1ee7:
@Op7_1ee7$qnv:                          ; = FN1ee7 (the SEG07C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1ee7
        DB 0d8h, 033h, 0c0h                            ; 0x1ef0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1ef3 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 044h ; 0x1ef8
        DB 000h, 074h, 013h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h ; 0x1f00
        CALL    FAR PTR @Op1_40d8$qnv                  ; 0x1f0e 9a +st3 -> (1,0x40d8) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 04ch, 000h, 074h ; 0x1f13
        DB 012h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 04eh, 026h, 0ffh, 077h, 04ch, 00eh, 0e8h, 01ah, 0eah ; 0x1f20; e8 -> 0x094a cross-cell
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 044h, 000h, 000h, 000h, 000h, 0c4h ; 0x1f30
        DB 05eh, 006h, 066h, 026h, 0c7h, 047h, 04ch, 000h, 000h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x1f40
FN1f4f:
@Op7_1f4f$qnv:                          ; = FN1f4f (the SEG07C wiring public)
        DB 08ch                                        ; 0x1f4f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1f50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1f5b 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh ; 0x1f60
@Op7_1f64$qnv LABEL BYTE                        ; = 0x1f64 (XL0715 mint)
        DB 004h, 000h, 090h, 020h, 00ah, 000h ; 0x1f64
        DD      FAR PTR @Op7_1f7b$qnv                  ; 0x1f6a +st3 -> (7,0x1f7b) EMITTED
        DB 041h, 074h ; 0x1f6e
        DB 074h, 072h, 04ch, 069h, 073h, 074h, 045h, 06ch, 020h, 02ah, 000h ; 0x1f70
@Op7_1f7b$qnv LABEL BYTE                        ; = 0x1f7b (XL0715 mint)
        DB 059h, 000h, 003h, 000h, 026h ; 0x1f7b
        DB 000h, 000h, 000h, 077h, 010h, 032h, 000h, 03eh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1f80
        DB 000h, 000h, 000h, 000h, 000h, 002h, 000h, 002h, 000h ; 0x1f90
        DD      FAR PTR @Op7_07b7$qnv                  ; 0x1f99 +st3 -> (7,0x07b7) EMITTED
        DB 005h, 000h, 042h ; 0x1f9d
        DB 000h, 041h, 074h, 074h, 072h, 04ch, 069h, 073h, 074h, 045h, 06ch, 000h, 000h ; 0x1fa0
        DD      FAR PTR @Op7_1fd9$qnv                  ; 0x1fad +st3 -> (7,0x1fd9) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1fb1
        DB 000h ; 0x1fc0
@Op7_1fc1$qnv LABEL BYTE                        ; = 0x1fc1 (XL0715 mint)
        DD      FAR PTR @Op7_1f7b$qnv                  ; 0x1fc1 +st3 -> (7,0x1f7b) EMITTED
        DB 000h, 000h, 000h, 000h ; 0x1fc5
        DD      FAR PTR @Op7_07b7$qnv                  ; 0x1fc9 +st3 -> (7,0x07b7) EMITTED
@Op7_1fcd$qnv LABEL BYTE                        ; = 0x1fcd (XL0715 mint)
        DD      FAR PTR @Op7_1fd9$qnv                  ; 0x1fcd +st3 -> (7,0x1fd9) EMITTED
        DB 000h, 000h, 000h, 000h ; 0x1fd1
        DD      FAR PTR @Op7_00d0$qnv                  ; 0x1fd5 +st3 -> (7,0x00d0) EMITTED
@Op7_1fd9$qnv LABEL BYTE                        ; = 0x1fd9 (XL0715 mint)
        DB 008h, 000h, 003h, 000h, 026h, 000h, 000h ; 0x1fd9
        DB 000h, 073h, 010h, 036h, 000h, 03ah, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1fe0
        DB 000h, 000h, 000h, 001h, 000h, 001h, 000h ; 0x1ff0
        DD      FAR PTR @Op7_00d0$qnv                  ; 0x1ff7 +st3 -> (7,0x00d0) EMITTED
        DB 005h, 000h, 03eh, 000h, 045h ; 0x1ffb
        DB 06eh, 075h, 06dh, 065h, 072h, 061h, 062h, 06ch, 065h, 043h, 06ch, 061h, 073h, 073h, 000h, 000h ; 0x2000
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2010
; EXTRN demanded: @Op14_0bf7$qnv, @Op1_40d8$qnv, @Op1_41cb$qnv
; DEBT rows:
;   0x1f6a st3 -> (7,0x1f7b)
;   0x1f99 st3 -> (7,0x07b7)
;   0x1fad st3 -> (7,0x1fd9)
;   0x1fc1 st3 -> (7,0x1f7b)
;   0x1fc9 st3 -> (7,0x07b7)
;   0x1fcd st3 -> (7,0x1fd9)
;   0x1fd5 st3 -> (7,0x00d0)
;   0x1ff7 st3 -> (7,0x00d0)

SEG07C  ENDS
        END
