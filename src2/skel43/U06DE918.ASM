; U06DE918.ASM - UNLOCK.EXE ord-15 cell [0x06de,0x0918) (570 B of 3,341; seg 15 gid 0x1070, util/module_utility.cpp band).
; TRUE TWIN (measured this session): HH16 ord-15 == UNLOCK ord-15, md5 4730d3144ec447f1e7a6270004687c1a, data AND all 68 fixups byte-identical - ONE authoring pass serves both EXEs (6,682 B per pass).
; Segment census: 26 fns (1E-class) 2,144 B + 6 runs 1,197 B = 3,341 checksum-true; 68 fixups by-tgt 1:36 7:13 13:4 14:3 15:12(self); 46 far-call sites ((1,0x41cb)/(1,0x415e)/(1,0x40be)/(1,0x4831) CRT + (7,*) animation/window band + (14,*) scene band).
; THIS CELL: runs 17 B 7c667ccb + 32 B 7dd657ba + fns 8-10 (59+272+119 B).
; zone md5 bb390b874fd9685778b9c4a4f22d8f50 fixups 7 span 570 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (EXT43 publics at wiring); (7,*)(13,*)(14,*) neighbor-band providers (EXTRN debt names mint at their cells); (15,*) self slots = PUBLIC @Op15_<off>$qnv at wiring (offset-pinned); st5/st2 imm-lits target-true, re-bind at the EXE DGROUP cutover.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; slots in the SEG15C group in target-offset order (retires the SEG15C cushion row from S43PADH); WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op7_0126$qnv:FAR
        PUBLIC  @Op15_06de$qnv
        PUBLIC  @Op15_06f5$qnv
        PUBLIC  @Op15_0736$qnv
        PUBLIC  @Op15_0791$qnv

SEG15C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG15C

FN06de:
@Op15_06de$qnv:                         ; = FN06de (U-C pubdef re-pin @ 0x06de)
        DB 08ch, 0d0h                                  ; 0x06de
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x06e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x06ea 9a +st3 -> (1,0x41cb) EMITTED
        DB 033h                                        ; 0x06ef
        DB 0c0h, 01fh, 05dh, 04dh, 0cbh                ; 0x06f0
FN06f5:
@Op15_06f5$qnv:                         ; = FN06f5 (U-C pubdef re-pin @ 0x06f5)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x06f5
        DB 0c0h                                        ; 0x0700
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0701 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 004h, 000h, 074h, 00bh ; 0x0706
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 01fh, 000h, 075h, 00ch, 0bah, 0ffh, 0ffh, 0b8h, 0ffh ; 0x0710
        DB 0ffh, 01fh, 05dh, 04dh, 0cbh, 0ebh, 00bh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 00dh, 026h, 08bh ; 0x0720
        DB 047h, 00bh, 01fh, 05dh, 04dh, 0cbh          ; 0x0730
FN0736:
@Op15_0736$qnv:                         ; = FN0736 (U-C pubdef re-pin @ 0x0736)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0736
        DB 033h, 0c0h                                  ; 0x0740
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0742 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 004h, 000h, 074h ; 0x0747
        DB 016h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 01fh, 000h, 074h, 00bh, 0c4h, 05eh, 006h, 066h ; 0x0750
        DB 026h, 083h, 07fh, 00bh, 0ffh, 075h, 00ch, 0bah, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 01fh, 05dh, 04dh ; 0x0760
        DB 0cbh, 0ebh, 01ah, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 00dh, 026h, 08bh, 047h, 00bh, 0c4h, 05eh ; 0x0770
        DB 006h, 026h, 0c4h, 05fh, 01fh, 026h, 003h, 047h, 040h, 026h, 013h, 057h, 042h, 01fh, 05dh, 04dh ; 0x0780
        DB 0cbh                                        ; 0x0790
FN0791:
@Op15_0791$qnv:                         ; = FN0791 (U-C pubdef re-pin @ 0x0791)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0791
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x079d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01fh, 026h, 08bh, 047h, 008h, 026h, 00bh, 047h ; 0x07a2
        DB 00ah, 074h, 069h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01fh, 066h, 026h, 08bh, 047h, 040h, 0c4h ; 0x07b0
        DB 05eh, 006h, 066h, 026h, 001h, 047h, 00bh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 00bh, 000h ; 0x07c0
        DB 07dh, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 00bh, 000h, 000h, 000h, 000h, 0c4h, 05eh ; 0x07d0
        DB 006h, 026h, 0c4h, 05fh, 01fh, 026h, 08bh, 047h, 00ah, 026h, 08bh, 057h, 008h, 0c4h, 05eh, 006h ; 0x07e0
        DB 026h, 089h, 047h, 021h, 026h, 089h, 057h, 01fh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh ; 0x07f0
        DB 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh ; 0x0800
        CALL    FAR PTR @Op7_0126$qnv                  ; 0x0809 9a +st3 -> (7,0x0126) EMITTED
        DB 083h, 0c4h                                  ; 0x080e
        DB 008h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 006h, 000h, 0e9h, 081h, 000h, 0c4h, 05eh, 006h, 026h ; 0x0810
        DB 0c4h, 05fh, 01fh, 026h, 08bh, 047h, 00ch, 026h, 00bh, 047h, 00eh, 074h, 068h, 0c4h, 05eh, 006h ; 0x0820
        DB 026h, 0c4h, 05fh, 01fh, 026h, 08bh, 047h, 00eh, 026h, 08bh, 057h, 00ch, 0c4h, 05eh, 006h, 026h ; 0x0830
        DB 089h, 047h, 021h, 026h, 089h, 057h, 01fh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01fh, 066h, 026h ; 0x0840
        DB 08bh, 047h, 040h, 0c4h, 05eh, 006h, 066h, 026h, 029h, 047h, 00bh, 0c4h, 05eh, 006h, 066h, 026h ; 0x0850
        DB 083h, 07fh, 00bh, 000h, 07dh, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 00bh, 000h, 000h ; 0x0860
        DB 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 021h, 026h ; 0x0870
        DB 0ffh, 077h, 01fh                            ; 0x0880
        CALL    FAR PTR @Op7_0126$qnv                  ; 0x0883 9a +st3 -> (7,0x0126) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c6h ; 0x0888
        DB 047h, 006h, 001h, 0ebh, 008h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 004h, 000h, 01fh, 05dh, 04dh ; 0x0890
        DB 0cbh                                        ; 0x08a0
FN08a1:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x08a1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x08ad 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 005h, 000h, 074h, 072h, 0c4h, 05eh, 006h, 026h ; 0x08b2
        DB 0c4h, 05fh, 01fh, 026h, 08bh, 047h, 008h, 026h, 00bh, 047h, 00ah, 074h, 04dh, 0c4h, 05eh, 006h ; 0x08c0
        DB 026h, 0c4h, 05fh, 01fh, 066h, 026h, 08bh, 047h, 040h, 0c4h, 05eh, 006h, 066h, 026h, 001h, 047h ; 0x08d0
        DB 00bh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 00bh, 000h, 07dh, 00ch, 0c4h, 05eh, 006h, 066h ; 0x08e0
        DB 026h, 0c7h, 047h, 00bh, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01fh, 026h ; 0x08f0
        DB 08bh, 047h, 00ah, 026h, 08bh, 057h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 021h, 026h, 089h ; 0x0900
        DB 057h, 01fh, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh ; 0x0910
; EXTRN demanded: @Op1_41cb$qnv, @Op7_0126$qnv

SEG15C  ENDS
        END
