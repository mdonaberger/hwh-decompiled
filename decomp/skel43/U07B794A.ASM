; U07B794A.ASM - UNLOCK.EXE ord-7 cell [0x07b7,0x094a) (403 B of 8219; seg 7 gid 0x1030, scene/scene_manager.cpp band).
; TRUE TWIN (measured this session): HH16 ord-7 == UNLOCK ord-7, md5 de90fd56d00cf839acac9c3d4dfa3c65, data AND all 130 fixups byte-identical - ONE authoring pass serves both EXEs (16,438 B per pass).
; Segment census: 26 fns (1E-class) 6,975 B + 10 runs 1,244 B = 8,219 checksum-true; 130 fixups by-tgt 1:46 14:19 15:4 40:10 7:51(self); by-stype st3 98 / st2 14 / st5 18; 79 far-call sites.
; zone md5 47b3d3a499db9b96e8a3ff69609b76f8 fixups 8 span 403 B
; DEBT CLASSES: st3 -> (1,*) CRT (@Op1_41cb/415e/40be + @Op1_480f NEW scaffold name); (14*)(15*)(40*) neighbor providers; (7,*) SELF = PUBLIC @Op7_<off>$qnv at wiring; st2 armed heads + self base slots -> DGROUP EH rebind; st5 imm-lits vtable/self slots (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG07C group in both EXE RSPs in target-offset order (retires the SEG07C cushion row); BYTE SEGDEF, odd-start law.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op7_1f64$qnv:FAR
        EXTRN   @Op7_1fc1$qnv:FAR
        PUBLIC  @Op7_07b7$qnv
        PUBLIC  @Op7_081d$qnv
        PUBLIC  @Op7_0926$qnv
        PUBLIC  @Op7_0934$qnv

SEG07C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG07C

FN07b7:
@Op7_07b7$qnv:                          ; = FN07b7 (the SEG07C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x07b7
        DB 0d8h, 033h, 0c0h                            ; 0x07c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x07c3 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh ; 0x07c8
        DB 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h, 03fh, 0c4h, 05eh, 006h ; 0x07d0
        MOV     WORD PTR ES:[BX+2], SEG @Op7_1fc1$qnv   ; 0x07e0 +st2a1 -> (7,0x1fc1) EMITTED
        DB 026h, 0c7h, 007h, 0c9h, 01fh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x07e2
        DB 0f5h, 016h, 083h, 0c4h, 004h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0cfh ; 0x07f0; e8 -> 0x00d0 cross-cell
        DB 0f8h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0800
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x0810 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0815
FN081d:
@Op7_081d$qnv:                          ; = FN081d (the SEG07C wiring public)
        DB 08ch, 0d0h, 090h                            ; 0x081d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0820
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0829 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh                                  ; 0x082e
        DB 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 012h, 0c4h, 05eh, 006h, 066h, 08bh, 046h ; 0x0830
        DB 00eh, 066h, 026h, 089h, 047h, 016h, 01fh, 05dh, 04dh, 0cbh ; 0x0840
FN084a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x084a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0850
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0856 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h                ; 0x085b
        DB 08bh, 047h, 008h, 0c4h, 05eh, 00ah, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 006h, 066h, 026h ; 0x0860
        DB 083h, 07fh, 008h, 000h, 074h, 015h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 08bh, 046h, 00ch ; 0x0870
        DB 08bh, 056h, 00ah, 026h, 089h, 047h, 00eh, 026h, 089h, 057h, 00ch, 0c4h, 05eh, 00ah, 066h, 08bh ; 0x0880
        DB 046h, 006h, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h ; 0x0890
        DB 089h, 047h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x08a0
FN08a7:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x08a7
        DB 0d8h, 033h, 0c0h                            ; 0x08b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x08b3 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x08b8; e8 -> 0x0000 cross-cell
        DB 03eh, 0f7h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 01ah ; 0x08c0
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00eh, 026h, 08bh, 057h, 00ch, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x08d0
        DB 05fh, 008h, 026h, 089h, 047h, 00eh, 026h, 089h, 057h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 083h ; 0x08e0
        DB 07fh, 00ch, 000h, 074h, 01ah, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00ah, 026h, 08bh, 057h, 008h ; 0x08f0
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 00ch, 026h, 089h, 047h, 00ah, 026h, 089h, 057h, 008h, 0c4h ; 0x0900
        DB 05eh, 006h, 066h, 033h, 0c0h, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 089h ; 0x0910
        DB 047h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x0920
@Op7_0926$qnv LABEL BYTE                        ; = 0x0926 (XL0715 mint)
        DD      FAR PTR @Op7_1f64$qnv                  ; 0x0926 +st3 -> (7,0x1f64) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h ; 0x092a
        DB 000h, 000h, 000h, 000h ; 0x0930
@Op7_0934$qnv LABEL BYTE                        ; = 0x0934 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x0934
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0940; st5@0x0948 (7,0x0926) RAW/DEBT
; EXTRN demanded: @Op1_40be$qnv, @Op1_41cb$qnv
; DEBT rows:
;   0x07e0 st2 -> (7,0x1fc1)
;   0x0926 st3 -> (7,0x1f64)
;   0x0948 st5 -> (7,0x0926)

SEG07C  ENDS
        END
