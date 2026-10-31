; U02EF463.ASM - UNLOCK.EXE ord-15 cell [0x02ef,0x0463) (372 B of 3,341; seg 15 gid 0x1070, util/module_utility.cpp band).
; TRUE TWIN (measured this session): HH16 ord-15 == UNLOCK ord-15, md5 4730d3144ec447f1e7a6270004687c1a, data AND all 68 fixups byte-identical - ONE authoring pass serves both EXEs (6,682 B per pass).
; Segment census: 26 fns (1E-class) 2,144 B + 6 runs 1,197 B = 3,341 checksum-true; 68 fixups by-tgt 1:36 7:13 13:4 14:3 15:12(self); 46 far-call sites ((1,0x41cb)/(1,0x415e)/(1,0x40be)/(1,0x4831) CRT + (7,*) animation/window band + (14,*) scene band).
; THIS CELL: the 372-B data run 1644b6d1 (5 records RAW/DEBT); ODD start -> BYTE SEGDEF.
; zone md5 1644b6d10f27e04ebb1e2e07f0b6e831 fixups 5 span 372 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (EXT43 publics at wiring); (7,*)(13,*)(14,*) neighbor-band providers (EXTRN debt names mint at their cells); (15,*) self slots = PUBLIC @Op15_<off>$qnv at wiring (offset-pinned); st5/st2 imm-lits target-true, re-bind at the EXE DGROUP cutover.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; slots in the SEG15C group in target-offset order (retires the SEG15C cushion row from S43PADH); BYTE SEGDEF, odd-start law.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op14_0b6d$qnv:FAR
        EXTRN   @Op14_14ba$qnv:FAR
        EXTRN   @Op7_0126$qnv:FAR
        EXTRN   @Op7_0177$qnv:FAR
        EXTRN   @Op7_0ed2$qnv:FAR

SEG15C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG15C

        DB 0ffh                                        ; 0x02ef
        DB 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh ; 0x02f0
        CALL    FAR PTR @Op7_0177$qnv                  ; 0x0300 9a +st3 -> (7,0x0177) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01fh, 026h ; 0x0305
        DB 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h    ; 0x0310
        CALL    FAR PTR @Op14_0b6d$qnv                 ; 0x0317 9a +st3 -> (14,0x0b6d) EMITTED
        DB 083h, 0c4h, 004h, 089h                      ; 0x031c
        DB 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 007h, 066h, 089h, 046h ; 0x0320
        DB 0f6h, 066h, 083h, 07eh, 0f6h, 0ffh, 074h, 00eh, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 01dh ; 0x0330
        DB 066h, 03bh, 046h, 0f6h, 07dh, 00ch, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 01dh, 066h, 089h ; 0x0340
        DB 046h, 0f6h, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x0350
        DB 0fah                                        ; 0x0360
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x0361 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 0c4h ; 0x0366
        DB 05eh, 0f2h, 066h, 026h, 08bh, 047h, 02dh, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 01fh, 0c4h ; 0x0370
        DB 05eh, 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh ; 0x0380
        CALL    FAR PTR @Op7_0ed2$qnv                  ; 0x038a 9a +st3 -> (7,0x0ed2) EMITTED
        DB 083h                                        ; 0x038f
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00dh, 026h, 089h, 047h, 00bh, 0ebh, 02eh, 0c4h ; 0x0390
        DB 05eh, 006h, 026h, 0c4h, 05fh, 01fh, 066h, 026h, 08bh, 047h, 040h, 0c4h, 05eh, 006h, 066h, 026h ; 0x03a0
        DB 001h, 047h, 00bh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01fh, 026h, 08bh, 047h, 00ah, 026h, 08bh ; 0x03b0
        DB 057h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 021h, 026h, 089h, 057h, 01fh, 0c4h, 05eh, 006h ; 0x03c0
        DB 066h, 026h, 08bh, 047h, 00bh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01fh, 066h, 026h, 003h, 047h ; 0x03d0
        DB 040h, 066h, 03bh, 046h, 0f6h, 07fh, 011h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01fh, 026h, 08bh ; 0x03e0
        DB 047h, 008h, 026h, 00bh, 047h, 00ah, 075h, 0a7h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 005h, 000h ; 0x03f0
        DB 074h, 026h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00bh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x0400
        DB 01fh, 066h, 026h, 003h, 047h, 040h, 066h, 03bh, 046h, 0f6h, 07fh, 00ch, 0c4h, 05eh, 006h, 066h ; 0x0410
        DB 026h, 0c7h, 047h, 00bh, 0ffh, 0ffh, 0ffh, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh ; 0x0420
        DB 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh ; 0x0430
        CALL    FAR PTR @Op7_0126$qnv                  ; 0x0439 9a +st3 -> (7,0x0126) EMITTED
        DB 083h, 0c4h                                  ; 0x043e
        DB 008h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 006h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h ; 0x0440
        DB 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh ; 0x0450
        DB 05dh, 04dh, 0cbh                            ; 0x0460
; EXTRN demanded: @Op14_0b6d$qnv, @Op14_14ba$qnv, @Op7_0126$qnv, @Op7_0177$qnv, @Op7_0ed2$qnv

SEG15C  ENDS
        END
