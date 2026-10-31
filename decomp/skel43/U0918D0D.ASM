; U0918D0D.ASM - UNLOCK.EXE ord-15 cell [0x0918,0x0d0d) (1013 B of 3,341; seg 15 gid 0x1070, util/module_utility.cpp band).
; TRUE TWIN (measured this session): HH16 ord-15 == UNLOCK ord-15, md5 4730d3144ec447f1e7a6270004687c1a, data AND all 68 fixups byte-identical - ONE authoring pass serves both EXEs (6,682 B per pass).
; Segment census: 26 fns (1E-class) 2,144 B + 6 runs 1,197 B = 3,341 checksum-true; 68 fixups by-tgt 1:36 7:13 13:4 14:3 15:12(self); 46 far-call sites ((1,0x41cb)/(1,0x415e)/(1,0x40be)/(1,0x4831) CRT + (7,*) animation/window band + (14,*) scene band).
; THIS CELL: run 134 B bdeca89d + fns 11-25 (the 15-member accessor family, 40-57 B each) + the tail vt run 80 B c0bee656 (18 records RAW/DEBT, the (15,*) self vtable class).
; zone md5 af3faf9e90e39dad00f229c5d696f81e fixups 34 span 1013 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (EXT43 publics at wiring); (7,*)(13,*)(14,*) neighbor-band providers (EXTRN debt names mint at their cells); (15,*) self slots = PUBLIC @Op15_<off>$qnv at wiring (offset-pinned); st5/st2 imm-lits target-true, re-bind at the EXE DGROUP cutover.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; slots in the SEG15C group in target-offset order (retires the SEG15C cushion row from S43PADH); WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_4831$qnv:FAR
        EXTRN   @Op13_697f$qnv:FAR
        EXTRN   @Op13_6b30$qnv:FAR
        EXTRN   @Op13_6b9e$qnv:FAR
        EXTRN   @Op15_0079$qnv:FAR
        EXTRN   @Op15_0229$qnv:FAR
        EXTRN   @Op15_02ac$qnv:FAR
        EXTRN   @Op15_0463$qnv:FAR
        EXTRN   @Op15_06de$qnv:FAR
        EXTRN   @Op15_06f5$qnv:FAR
        EXTRN   @Op15_0736$qnv:FAR
        EXTRN   @Op15_0791$qnv:FAR
        EXTRN   @Op1_488c$qnv:FAR

        PUBLIC  @Op15_099e$qnv
        PUBLIC  @Op15_09d6$qnv
        PUBLIC  @Op15_0a0e$qnv
        PUBLIC  @Op15_0a59$qnv
        PUBLIC  @Op15_0a89$qnv
        PUBLIC  @Op15_0ab5$qnv
        PUBLIC  @Op15_0aeb$qnv
        PUBLIC  @Op15_0b21$qnv
        PUBLIC  @Op15_0b49$qnv
        PUBLIC  @Op15_0b84$qnv
        PUBLIC  @Op15_0bb0$qnv
        PUBLIC  @Op15_0be9$qnv
        PUBLIC  @Op15_0c1c$qnv
        PUBLIC  @Op15_0c53$qnv
        PUBLIC  @Op15_0c8a$qnv
        PUBLIC  @Op15_0cbd$qnv
        PUBLIC  @Op15_0ce5$qnv

SEG15C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG15C

        DB 0ebh, 012h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h ; 0x0918
        DB 047h, 00bh, 0ffh, 0ffh, 0ffh, 0ffh, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh, 0ebh, 06ch, 0c4h, 05eh ; 0x0920
        DB 006h, 026h, 0c4h, 05fh, 01fh, 026h, 08bh, 047h, 00ch, 026h, 00bh, 047h, 00eh, 074h, 04dh, 0c4h ; 0x0930
        DB 05eh, 006h, 026h, 0c4h, 05fh, 01fh, 026h, 08bh, 047h, 00eh, 026h, 08bh, 057h, 00ch, 0c4h, 05eh ; 0x0940
        DB 006h, 026h, 089h, 047h, 021h, 026h, 089h, 057h, 01fh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01fh ; 0x0950
        DB 066h, 026h, 08bh, 047h, 040h, 0c4h, 05eh, 006h, 066h, 026h, 029h, 047h, 00bh, 0c4h, 05eh, 006h ; 0x0960
        DB 066h, 026h, 083h, 07fh, 00bh, 000h, 07dh, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 00bh ; 0x0970
        DB 000h, 000h, 000h, 000h, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 0ebh, 00eh, 0c4h, 05eh, 006h, 066h ; 0x0980
        DB 026h, 0c7h, 047h, 00bh, 0ffh, 0ffh, 0ffh, 0ffh, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x0990
FN099e:
@Op15_099e$qnv:                         ; = FN099e (far entry: seg 19)
        DB 08ch, 0d0h                                  ; 0x099e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x09a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x09ab 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 00ch ; 0x09b0
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh ; 0x09c0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x09d0
FN09d6:
@Op15_09d6$qnv:                         ; = FN09d6 (far entry: segs 14,19)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x09d6
        DB 0b8h, 004h, 000h                            ; 0x09e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x09e3 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh ; 0x09e8
        DB 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 010h, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h ; 0x09f0
        DB 0fah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0a00
FN0a0e:
@Op15_0a0e$qnv:                         ; = FN0a0e (far entry: segs 14,19)
        DB 08ch, 0d0h                                  ; 0x0a0e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0a10
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a1a 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h                                        ; 0x0a1f
        DB 0ffh, 076h, 038h, 0ffh, 076h, 036h, 0ffh, 076h, 034h, 0ffh, 076h, 032h, 0ffh, 076h, 030h, 0ffh ; 0x0a20
        DB 076h, 02eh, 0ffh, 076h, 02ch, 08dh, 046h, 00ah, 08ch, 0d2h, 0b9h, 022h, 000h ; 0x0a30
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x0a3d 9a +st3 -> (1,0x4831) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x0a42
        DB 05fh, 014h, 083h, 0c4h, 036h, 01fh, 05dh, 04dh, 0cbh ; 0x0a50
FN0a59:
@Op15_0a59$qnv:                         ; = FN0a59 (far entry: seg 13)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0a59
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0a60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a65 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 00ch, 08ah, 046h          ; 0x0a6a
        DB 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x0a70
        DB 05fh, 018h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x0a80
FN0a89:
@Op15_0a89$qnv:                         ; = FN0a89 (far entry: seg 7)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0a89
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0a90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a95 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h          ; 0x0a9a
        DB 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 01ch, 083h, 0c4h ; 0x0aa0
        DB 008h, 01fh, 05dh, 04dh, 0cbh                ; 0x0ab0
FN0ab5:
@Op15_0ab5$qnv:                         ; = FN0ab5 (far entry: seg 13)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x0ab5
        DB 002h, 000h                                  ; 0x0ac0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ac2 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0ac7
        DB 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 020h, 083h, 0c4h, 008h, 088h, 046h ; 0x0ad0
        DB 0fdh, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0ae0
FN0aeb:
@Op15_0aeb$qnv:                         ; = FN0aeb (far entry: seg 13)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x0aeb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0af0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0af8 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h                            ; 0x0afd
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x0b00
        DB 024h, 083h, 0c4h, 008h, 088h, 046h, 0fdh, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0b10
        DB 0cbh                                        ; 0x0b20
FN0b21:
@Op15_0b21$qnv:                         ; = FN0b21 (far entry: seg 7)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0b21
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b2d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x0b32
        DB 05fh, 028h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x0b40
FN0b49:
@Op15_0b49$qnv:                         ; = FN0b49 (far entry: seg 7)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0b49
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x0b50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b56 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h                ; 0x0b5b
        DB 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 02ch, 083h, 0c4h ; 0x0b60
        DB 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh ; 0x0b70
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0b80
FN0b84:
@Op15_0b84$qnv:                         ; = FN0b84 (far entry: seg 13)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0b84
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b90 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h ; 0x0b95
        DB 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 030h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x0ba0
FN0bb0:
@Op15_0bb0$qnv:                         ; = FN0bb0 (far entry: seg 13)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0bb0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0bbc 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 01dh, 066h, 00fh, 0bfh, 046h, 00eh, 066h, 050h, 066h ; 0x0bc1
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h ; 0x0bd0
        DB 0ffh, 01fh, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x0be0
FN0be9:
@Op15_0be9$qnv:                         ; = FN0be9 (far entry: seg 13)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0be9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0bf0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0bf5 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 074h          ; 0x0bfa
        DB 017h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0c00
        DB 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x0c10
FN0c1c:
@Op15_0c1c$qnv:                         ; = FN0c1c (far entry: seg 13)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x0c1c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0c20
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c28 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh                            ; 0x0c2d
        DB 006h, 000h, 074h, 01bh, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x0c30
        DB 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 00ch, 01fh ; 0x0c40
        DB 05dh, 04dh, 0cbh                            ; 0x0c50
FN0c53:
@Op15_0c53$qnv:                         ; = FN0c53 (far entry: seg 13)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0c53
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c5f 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 01bh, 066h, 0ffh, 076h, 00eh, 066h ; 0x0c64
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h ; 0x0c70
        DB 0ffh, 05fh, 00ch, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x0c80
FN0c8a:
@Op15_0c8a$qnv:                         ; = FN0c8a (far entry: seg 13)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x0c8a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0c90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c96 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h                ; 0x0c9b
        DB 074h, 017h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h ; 0x0ca0
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 010h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x0cb0
@Op15_0cbd$qnv LABEL BYTE                        ; = 0x0cbd (XL0715 mint)
        DD      FAR PTR @Op13_697f$qnv                  ; 0x0cbd +st3 -> (13,0x697f) EMITTED
        DB 000h, 000h, 000h, 000h ; 0x0cc1
        DD      FAR PTR @Op15_0229$qnv                  ; 0x0cc5 +st3 -> (15,0x0229) EMITTED
        DD      FAR PTR @Op15_02ac$qnv                  ; 0x0cc9 +st3 -> (15,0x02ac) EMITTED
        DD      FAR PTR @Op15_0463$qnv                  ; 0x0ccd +st3 -> (15,0x0463) EMITTED
        DD      FAR PTR @Op15_06de$qnv                  ; 0x0cd1 +st3 -> (15,0x06de) EMITTED
        DD      FAR PTR @Op15_06f5$qnv                  ; 0x0cd5 +st3 -> (15,0x06f5) EMITTED
        DD      FAR PTR @Op15_0736$qnv                  ; 0x0cd9 +st3 -> (15,0x0736) EMITTED
        DD      FAR PTR @Op15_0079$qnv                  ; 0x0cdd +st3 -> (15,0x0079) EMITTED
        DD      FAR PTR @Op15_0791$qnv                  ; 0x0ce1 +st3 -> (15,0x0791) EMITTED
@Op15_0ce5$qnv LABEL BYTE                        ; = 0x0ce5 (XL0715 mint)
        DD      FAR PTR @Op13_6b30$qnv                  ; 0x0ce5 +st3 -> (13,0x6b30) EMITTED
        DB 000h, 000h, 000h, 000h ; 0x0ce9
        DD      FAR PTR @Op13_6b9e$qnv                  ; 0x0ced +st3 -> (13,0x6b9e) EMITTED
        DD      FAR PTR @Op1_488c$qnv                  ; 0x0cf1 +st3 -> (1,0x488c) EMITTED
        DD      FAR PTR @Op1_488c$qnv                  ; 0x0cf5 +st3 -> (1,0x488c) EMITTED
        DD      FAR PTR @Op1_488c$qnv                  ; 0x0cf9 +st3 -> (1,0x488c) EMITTED
        DD      FAR PTR @Op1_488c$qnv                  ; 0x0cfd +st3 -> (1,0x488c) EMITTED
        DD      FAR PTR @Op1_488c$qnv                  ; 0x0d01 +st3 -> (1,0x488c) EMITTED
        DD      FAR PTR @Op15_0079$qnv                  ; 0x0d05 +st3 -> (15,0x0079) EMITTED
        DD      FAR PTR @Op1_488c$qnv                  ; 0x0d09 +st3 -> (1,0x488c) EMITTED
; EXTRN demanded: @Op1_41cb$qnv, @Op1_4831$qnv
; DEBT rows:
;   0x0cbd st3 -> (13,0x697f)
;   0x0cc5 st3 -> (15,0x0229)
;   0x0cc9 st3 -> (15,0x02ac)
;   0x0ccd st3 -> (15,0x0463)
;   0x0cd1 st3 -> (15,0x06de)
;   0x0cd5 st3 -> (15,0x06f5)
;   0x0cd9 st3 -> (15,0x0736)
;   0x0cdd st3 -> (15,0x0079)
;   0x0ce1 st3 -> (15,0x0791)
;   0x0ce5 st3 -> (13,0x6b30)
;   0x0ced st3 -> (13,0x6b9e)
;   0x0cf1 st3 -> (1,0x488c)
;   0x0cf5 st3 -> (1,0x488c)
;   0x0cf9 st3 -> (1,0x488c)
;   0x0cfd st3 -> (1,0x488c)
;   0x0d01 st3 -> (1,0x488c)
;   0x0d05 st3 -> (15,0x0079)
;   0x0d09 st3 -> (1,0x488c)

SEG15C  ENDS
        END
