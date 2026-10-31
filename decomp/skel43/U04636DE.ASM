; U04636DE.ASM - UNLOCK.EXE ord-15 cell [0x0463,0x06de) (635 B of 3,341; seg 15 gid 0x1070, util/module_utility.cpp band).
; TRUE TWIN (measured this session): HH16 ord-15 == UNLOCK ord-15, md5 4730d3144ec447f1e7a6270004687c1a, data AND all 68 fixups byte-identical - ONE authoring pass serves both EXEs (6,682 B per pass).
; Segment census: 26 fns (1E-class) 2,144 B + 6 runs 1,197 B = 3,341 checksum-true; 68 fixups by-tgt 1:36 7:13 13:4 14:3 15:12(self); 46 far-call sites ((1,0x41cb)/(1,0x415e)/(1,0x40be)/(1,0x4831) CRT + (7,*) animation/window band + (14,*) scene band).
; THIS CELL: fn 5 (73 B) + the 562-B data run ab8adc76 (5 records) + fns 6-7 (23+48 B); ODD start -> BYTE SEGDEF.
; zone md5 f807164e38b87c705a3f1e34684ca627 fixups 6 span 635 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (EXT43 publics at wiring); (7,*)(13,*)(14,*) neighbor-band providers (EXTRN debt names mint at their cells); (15,*) self slots = PUBLIC @Op15_<off>$qnv at wiring (offset-pinned); st5/st2 imm-lits target-true, re-bind at the EXE DGROUP cutover.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; slots in the SEG15C group in target-offset order (retires the SEG15C cushion row from S43PADH); BYTE SEGDEF, odd-start law.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op7_0225$qnv:FAR
        EXTRN   @Op7_0ed2$qnv:FAR
        PUBLIC  @Op15_0463$qnv

SEG15C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG15C

FN0463:
@Op15_0463$qnv:                         ; = FN0463 (U-C pubdef re-pin @ 0x0463)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0463
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0470 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 004h, 000h, 074h, 016h, 0c4h ; 0x0475
        DB 05eh, 006h, 066h, 026h, 083h, 07fh, 01fh, 000h, 074h, 00bh, 0c4h, 05eh, 006h, 066h, 026h, 083h ; 0x0480
        DB 07fh, 00bh, 0ffh, 075h, 017h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 00bh, 0ffh, 0ffh, 0ffh ; 0x0490
        DB 0ffh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 066h ; 0x04a0
        DB 026h, 08bh, 047h, 01fh, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 006h, 000h ; 0x04b0
        DB 074h, 03ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0d4h, 003h, 083h, 0c4h, 004h ; 0x04c0; e8 -> 0x08a1 cross-cell
        DB 00ah, 0c0h, 075h, 02ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x04d0
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh ; 0x04e0
        CALL    FAR PTR @Op7_0225$qnv                  ; 0x04eb 9a +st3 -> (7,0x0225) EMITTED
        DB 083h, 0c4h, 00ch, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh ; 0x04f0
        DB 006h, 066h, 026h, 083h, 07fh, 00bh, 0ffh, 074h, 01eh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 021h ; 0x0500
        DB 026h, 0ffh, 077h, 01fh                      ; 0x0510
        CALL    FAR PTR @Op7_0ed2$qnv                  ; 0x0514 9a +st3 -> (7,0x0ed2) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h    ; 0x0519
        DB 089h, 057h, 00dh, 026h, 089h, 047h, 00bh, 0ebh, 03ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x0520
        DB 00eh, 0e8h, 06dh, 003h, 083h, 0c4h, 004h, 00ah, 0c0h, 075h, 02ah, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x0530; e8 -> 0x08a1 cross-cell
        DB 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh ; 0x0540
        DB 077h, 01fh                                  ; 0x0550
        CALL    FAR PTR @Op7_0225$qnv                  ; 0x0552 9a +st3 -> (7,0x0225) EMITTED
        DB 083h, 0c4h, 00ch, 033h, 0d2h, 033h, 0c0h, 08dh, 066h ; 0x0557
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 005h, 000h, 074h, 01dh, 0c4h ; 0x0560
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 00bh, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 013h, 07ch ; 0x0570
        DB 032h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 013h, 0ffh, 074h, 027h, 0c4h, 05eh, 006h, 026h ; 0x0580
        DB 080h, 07fh, 005h, 000h, 075h, 054h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00bh, 0c4h, 05eh ; 0x0590
        DB 006h, 066h, 026h, 03bh, 047h, 013h, 07eh, 042h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 013h ; 0x05a0
        DB 0ffh, 074h, 037h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01fh, 026h, 083h, 07fh, 010h, 001h, 00fh ; 0x05b0
        DB 085h, 066h, 0ffh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 023h, 0ffh, 074h, 01ch, 0c4h, 05eh ; 0x05c0
        DB 006h, 066h, 026h, 08bh, 047h, 023h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01fh, 026h, 0c4h, 05fh ; 0x05d0
        DB 03ch, 066h, 026h, 03bh, 047h, 004h, 00fh, 085h, 03fh, 0ffh, 0c4h, 05eh, 006h, 026h, 080h, 07fh ; 0x05e0
        DB 005h, 000h, 074h, 01dh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00bh, 0c4h, 05eh, 006h, 066h ; 0x05f0
        DB 026h, 03bh, 047h, 013h, 07ch, 00bh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 013h, 0ffh, 075h ; 0x0600
        DB 05ah, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 005h, 000h, 075h, 01dh, 0c4h, 05eh, 006h, 066h, 026h ; 0x0610
        DB 08bh, 047h, 00bh, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 013h, 07ch, 03eh, 0c4h, 05eh, 006h ; 0x0620
        DB 066h, 026h, 083h, 07fh, 013h, 0ffh, 074h, 033h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01fh, 026h ; 0x0630
        DB 083h, 07fh, 010h, 001h, 075h, 025h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 023h, 0ffh, 074h ; 0x0640
        DB 050h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 023h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01fh ; 0x0650
        DB 026h, 0c4h, 05fh, 03ch, 066h, 026h, 03bh, 047h, 004h, 074h, 036h, 0c4h, 05eh, 006h, 066h, 026h ; 0x0660
        DB 0c7h, 047h, 00bh, 0ffh, 0ffh, 0ffh, 0ffh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h ; 0x0670
        DB 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh ; 0x0680
        CALL    FAR PTR @Op7_0225$qnv                  ; 0x068e 9a +st3 -> (7,0x0225) EMITTED
        DB 083h, 0c4h, 00ch, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0693
        DB 0cbh, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 006h, 001h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh ; 0x06a0
        DB 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh ; 0x06b0
        CALL    FAR PTR @Op7_0225$qnv                  ; 0x06c0 9a +st3 -> (7,0x0225) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01fh, 026h ; 0x06c5
        DB 08bh, 057h, 03eh, 026h, 08bh, 047h, 03ch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x06d0
; EXTRN demanded: @Op1_41cb$qnv, @Op7_0225$qnv, @Op7_0ed2$qnv

SEG15C  ENDS
        END
