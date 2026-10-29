; U00002EF.ASM - UNLOCK.EXE ord-15 cell [0x0000,0x02ef) (751 B of 3,341; seg 15 gid 0x1070, util/module_utility.cpp band).
; TRUE TWIN (measured this session): HH16 ord-15 == UNLOCK ord-15, md5 4730d3144ec447f1e7a6270004687c1a, data AND all 68 fixups byte-identical - ONE authoring pass serves both EXEs (6,682 B per pass).
; Segment census: 26 fns (1E-class) 2,144 B + 6 runs 1,197 B = 3,341 checksum-true; 68 fixups by-tgt 1:36 7:13 13:4 14:3 15:12(self); 46 far-call sites ((1,0x41cb)/(1,0x415e)/(1,0x40be)/(1,0x4831) CRT + (7,*) animation/window band + (14,*) scene band).
; THIS CELL: fns 0-4 (121+25+407+131+67 B, the 1E-class far frames).
; zone md5 42b07638199dbf0b48373878366ab063 fixups 16 span 751 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (EXT43 publics at wiring); (7,*)(13,*)(14,*) neighbor-band providers (EXTRN debt names mint at their cells); (15,*) self slots = PUBLIC @Op15_<off>$qnv at wiring (offset-pinned); st5/st2 imm-lits target-true, re-bind at the EXE DGROUP cutover.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; slots in the SEG15C group in target-offset order (retires the SEG15C cushion row from S43PADH); WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op14_14ba$qnv:FAR
        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op7_0126$qnv:FAR
        EXTRN   @Op7_0177$qnv:FAR
        EXTRN   @Op7_0ed2$qnv:FAR
        EXTRN   @Op13_6b7a$qnv:FAR
        EXTRN   @Op15_0cbd$qnv:FAR
        EXTRN   @Op15_0ce5$qnv:FAR

        PUBLIC  @Op15_0000$qnv
        PUBLIC  @Op15_0092$qnv
        PUBLIC  @Op15_0229$qnv
        PUBLIC  @Op15_0079$qnv
        PUBLIC  @Op15_02ac$qnv

SEG15C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG15C

FN0000:
@Op15_0000$qnv:                         ; = FN0000 (far entry: seg 14)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000c 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 01fh ; 0x0011
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x001a 9a +st3 -> (1,0x415e) EMITTED
        DB 083h                                        ; 0x001f
        DB 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 03dh, 0c4h, 05eh, 006h ; 0x0020
        MOV     WORD PTR ES:[BX+2], SEG @Op13_6b7a$qnv   ; 0x0033 +st2a1 -> (13,0x6b7a) EMITTED
        DB 026h, 0c7h, 007h, 082h, 06bh, 066h, 036h, 0ffh, 006h, 010h, 000h ; 0x0035
        DB 0c4h, 05eh, 006h ; 0x0040
        MOV     WORD PTR ES:[BX+2], SEG @Op15_0ce5$qnv   ; 0x0047 +st2a1 -> (15,0x0ce5) EMITTED
        DB 026h, 0c7h, 007h, 0edh, 00ch, 0c4h, 05eh ; 0x0049
        DB 006h, 066h, 033h, 0c0h, 066h, 026h, 089h, 047h, 01bh, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h ; 0x0050
        DB 017h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 004h, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh ; 0x0060
        DB 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x0070
FN0079:
@Op15_0079$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0079
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0080
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0085 9a +st3 -> (1,0x41cb) EMITTED
        DB 033h, 0d2h, 033h, 0c0h, 01fh, 05dh          ; 0x008a
        DB 04dh, 0cbh                                  ; 0x0090
FN0092:
@Op15_0092$qnv:                         ; = FN0092 (far entry: seg 13)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0092
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x009f 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 027h ; 0x00a4
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x00ad 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 055h ; 0x00b2
        DB 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 035h, 0ffh, 083h, 0c4h, 004h, 0c4h, 05eh ; 0x00c0; e8 -> 0x0000 intra-cell
        DB 006h ; 0x00d0
        MOV     WORD PTR ES:[BX+2], SEG @Op15_0cbd$qnv   ; 0x00d5 +st2a1 -> (15,0x0cbd) EMITTED
        DB 026h, 0c7h, 007h, 0c5h, 00ch, 0c4h, 05eh, 006h, 066h ; 0x00d7
        DB 08bh, 046h, 00eh, 066h, 026h, 089h, 047h, 023h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 012h, 066h ; 0x00e0
        DB 026h, 089h, 047h, 007h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 016h, 066h, 026h, 089h, 047h, 013h ; 0x00f0
        DB 066h, 083h, 07eh, 016h, 0ffh, 074h, 00ah, 066h, 08bh, 046h, 016h, 066h, 03bh, 046h, 012h, 07eh ; 0x0100
        DB 00ch, 066h, 083h, 07eh, 012h, 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 0c4h ; 0x0110
        DB 05eh, 006h, 026h, 088h, 047h, 005h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 006h, 000h, 0c4h, 05eh ; 0x0120
        DB 006h, 026h, 0c6h, 047h, 004h, 001h, 066h, 083h, 07eh, 012h, 0ffh, 074h, 00eh, 0c4h, 05eh, 00ah ; 0x0130
        DB 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh, 046h, 012h, 07dh, 00ch, 0c4h, 05eh, 00ah, 066h, 026h ; 0x0140
        DB 08bh, 047h, 01dh, 066h, 089h, 046h, 012h, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 012h ; 0x0150
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah          ; 0x0160
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x0166 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h                ; 0x016b
        DB 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 02dh, 0c4h, 05eh, 006h, 066h ; 0x0170
        DB 026h, 089h, 047h, 01fh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh ; 0x0180
        CALL    FAR PTR @Op7_0ed2$qnv                  ; 0x018f 9a +st3 -> (7,0x0ed2) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00dh, 026h, 089h ; 0x0194
        DB 047h, 00bh, 0ebh, 02eh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01fh, 066h, 026h, 08bh, 047h, 040h ; 0x01a0
        DB 0c4h, 05eh, 006h, 066h, 026h, 001h, 047h, 00bh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01fh, 026h ; 0x01b0
        DB 08bh, 047h, 00ah, 026h, 08bh, 057h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 021h, 026h, 089h ; 0x01c0
        DB 057h, 01fh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00bh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x01d0
        DB 01fh, 066h, 026h, 003h, 047h, 040h, 066h, 03bh, 046h, 012h, 07dh, 011h, 0c4h, 05eh, 006h, 026h ; 0x01e0
        DB 0c4h, 05fh, 01fh, 026h, 08bh, 047h, 008h, 026h, 00bh, 047h, 00ah, 075h, 0a7h, 0ffh, 076h, 008h ; 0x01f0
        DB 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh ; 0x0200
        CALL    FAR PTR @Op7_0126$qnv                  ; 0x020e 9a +st3 -> (7,0x0126) EMITTED
        DB 083h, 0c4h, 008h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh ; 0x0213
        DB 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0220
FN0229:
@Op15_0229$qnv:                         ; = FN0229 (far entry: seg 13)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0229
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0230
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0235 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h          ; 0x023a
        DB 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h, 05ch, 0c4h, 05eh, 006h ; 0x0240
        MOV     WORD PTR ES:[BX+2], SEG @Op15_0cbd$qnv   ; 0x0252 +st2a1 -> (15,0x0cbd) EMITTED
        DB 026h, 0c7h, 007h, 0c5h, 00ch, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 004h ; 0x0254
        DB 000h, 074h, 024h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 01fh, 000h, 074h, 019h, 0ffh, 076h ; 0x0260
        DB 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh ; 0x0270
        CALL    FAR PTR @Op7_0177$qnv                  ; 0x027f 9a +st3 -> (7,0x0177) EMITTED
        DB 083h, 0c4h, 008h, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 036h, 0ffh ; 0x0284
        DB 00eh, 010h, 000h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0290
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x029f 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x02a4
FN02ac:
@Op15_02ac$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x02ac
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x02b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x02b9 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh                                  ; 0x02be
        DB 006h, 026h, 080h, 07fh, 004h, 000h, 074h, 01ch, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 01fh ; 0x02c0
        DB 000h, 074h, 011h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01fh, 026h, 08bh, 047h, 012h, 026h, 00bh ; 0x02d0
        DB 047h, 014h, 075h, 00bh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x02e0
; EXTRN demanded: @Op14_14ba$qnv, @Op1_40be$qnv, @Op1_415e$qnv, @Op1_41cb$qnv, @Op7_0126$qnv, @Op7_0177$qnv, @Op7_0ed2$qnv
; DEBT rows:
;   0x0033 st2 -> (13,0x6b7a)
;   0x0047 st2 -> (15,0x0ce5)
;   0x00d5 st2 -> (15,0x0cbd)
;   0x0252 st2 -> (15,0x0cbd)

SEG15C  ENDS
        END
