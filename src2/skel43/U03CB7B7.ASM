; U03CB7B7.ASM - UNLOCK.EXE ord-7 cell [0x03cb,0x07b7) (1004 B of 8219; seg 7 gid 0x1030, scene/scene_manager.cpp band).
; TRUE TWIN (measured this session): HH16 ord-7 == UNLOCK ord-7, md5 de90fd56d00cf839acac9c3d4dfa3c65, data AND all 130 fixups byte-identical - ONE authoring pass serves both EXEs (16,438 B per pass).
; Segment census: 26 fns (1E-class) 6,975 B + 10 runs 1,244 B = 8,219 checksum-true; 130 fixups by-tgt 1:46 14:19 15:4 40:10 7:51(self); by-stype st3 98 / st2 14 / st5 18; 79 far-call sites.
; zone md5 e815173c4d8acd3ab7b2041f690edf31 fixups 11 span 1004 B
; DEBT CLASSES: st3 -> (1,*) CRT (@Op1_41cb/415e/40be + @Op1_480f NEW scaffold name); (14*)(15*)(40*) neighbor providers; (7,*) SELF = PUBLIC @Op7_<off>$qnv at wiring; st2 armed heads + self base slots -> DGROUP EH rebind; st5 imm-lits vtable/self slots (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG07C group in both EXE RSPs in target-offset order (retires the SEG07C cushion row); BYTE SEGDEF, odd-start law.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op7_1fc1$qnv:FAR
        PUBLIC  @Op7_03cb$qnv
        PUBLIC  @Op7_064d$qnv

SEG07C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG07C

FN03cb:
@Op7_03cb$qnv:                          ; = FN03cb (the SEG07C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x03cb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x03d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x03d7 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h                      ; 0x03dc
        DB 000h, 075h, 016h, 06ah, 059h                ; 0x03e0
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x03e5 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h          ; 0x03ea
        DB 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 04eh, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x03f0
        DB 0e8h, 077h, 0fch, 083h, 0c4h, 004h, 0c4h, 05eh, 006h ; 0x0400
        MOV     WORD PTR ES:[BX+2], SEG @Op7_1fc1$qnv   ; 0x040d +st2a1 -> (7,0x1fc1) EMITTED
        DB 026h ; 0x040f
        DB 0c7h, 007h, 0c9h, 01fh, 066h, 083h, 07eh, 00ah, 000h, 074h, 01bh, 08bh, 046h, 006h, 005h, 01ah ; 0x0410
        DB 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0b9h, 022h, 000h ; 0x0420
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x042e 9a +st3 -> (1,0x480f) EMITTED
        DB 0e9h, 099h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 0c4h ; 0x0433
        DB 05eh, 006h, 026h, 0c7h, 047h, 01ch, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01eh, 000h ; 0x0440
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 020h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x0450
        DB 022h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 024h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x0460
        DB 0c7h, 047h, 026h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 028h, 009h, 000h, 0c4h, 05eh ; 0x0470
        DB 006h, 026h, 0c7h, 047h, 02ah, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 02ch, 000h, 000h ; 0x0480
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 02eh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 030h ; 0x0490
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 036h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x04a0
        DB 047h, 03ah, 001h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 034h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x04b0
        DB 026h, 0c7h, 047h, 038h, 001h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 032h, 000h, 000h, 0c4h ; 0x04c0
        DB 05eh, 006h, 066h, 026h, 0c7h, 047h, 03ch, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h ; 0x04d0
        DB 0c7h, 047h, 040h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 033h, 0c0h, 066h, 026h, 089h ; 0x04e0
        DB 047h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h ; 0x04f0
        DB 047h, 012h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 016h, 000h, 000h ; 0x0500
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 010h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h ; 0x0510
        DB 0c7h, 047h, 044h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 048h, 000h ; 0x0520
        DB 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 04ch, 000h, 000h, 000h, 000h, 0c4h ; 0x0530
        DB 05eh, 006h, 026h, 0c6h, 047h, 058h, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h ; 0x0540
        DB 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh    ; 0x0550
FN0557:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0557
        DB 0d8h, 033h, 0c0h                            ; 0x0560
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0563 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah ; 0x0568
        DB 059h                                        ; 0x0570
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x0571 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh ; 0x0576
        DB 0c2h, 00fh, 084h, 0b8h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0ebh, 0fah, 083h ; 0x0580; e8 -> 0x007a cross-cell
        DB 0c4h, 004h, 0c4h, 05eh, 006h ; 0x0590
        MOV     WORD PTR ES:[BX+2], SEG @Op7_1fc1$qnv   ; 0x0599 +st2a1 -> (7,0x1fc1) EMITTED
        DB 026h, 0c7h, 007h, 0c9h, 01fh ; 0x059b
        DB 08bh, 046h, 006h, 005h, 01ah, 000h, 0ffh, 076h, 008h, 050h, 08bh, 046h, 00ah, 005h, 01ah, 000h ; 0x05a0
        DB 0ffh, 076h, 00ch, 050h, 0b9h, 022h, 000h    ; 0x05b0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x05b7 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 006h, 066h                      ; 0x05bc
        DB 026h, 0c7h, 047h, 03ch, 000h, 000h, 000h, 000h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 040h ; 0x05c0
        DB 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 040h, 0c4h, 05eh, 006h, 066h, 033h, 0c0h, 066h, 026h ; 0x05d0
        DB 089h, 047h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 006h, 066h, 026h ; 0x05e0
        DB 0c7h, 047h, 012h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 016h, 000h ; 0x05f0
        DB 000h, 000h, 000h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 010h, 0c4h, 05eh, 006h, 026h, 089h, 047h ; 0x0600
        DB 010h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 044h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h ; 0x0610
        DB 066h, 026h, 0c7h, 047h, 048h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h ; 0x0620
        DB 04ch, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 058h, 000h, 066h, 036h, 0ffh ; 0x0630
        DB 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x0640
FN064d:
@Op7_064d$qnv:                          ; = FN064d (the SEG07C wiring public)
        DB 08ch, 0d0h, 090h                            ; 0x064d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0650
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0659 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h                                  ; 0x065e
        DB 07eh, 006h, 000h, 075h, 016h, 06ah, 059h    ; 0x0660
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x0667 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h                      ; 0x066c
        DB 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 02ch, 001h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0670
        DB 006h, 00eh, 0e8h, 0f5h, 0f9h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h ; 0x0680
        MOV     WORD PTR ES:[BX+2], SEG @Op7_1fc1$qnv   ; 0x068f +st2a1 -> (7,0x1fc1) EMITTED
        DB 026h, 0c7h, 007h, 0c9h, 01fh, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h ; 0x0691
        DB 047h, 03ch, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x06a0
        DB 047h, 01ch, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01eh, 000h, 000h, 0c4h, 05eh, 006h ; 0x06b0
        DB 026h, 0c7h, 047h, 020h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 022h, 0ffh, 0ffh, 0c4h ; 0x06c0
        DB 05eh, 006h, 026h, 0c7h, 047h, 024h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 026h, 000h ; 0x06d0
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 028h, 009h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x06e0
        DB 02ah, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 02ch, 000h, 000h, 0c4h, 05eh, 006h, 026h ; 0x06f0
        DB 0c7h, 047h, 02eh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 030h, 000h, 000h, 0c4h, 05eh ; 0x0700
        DB 006h, 026h, 0c7h, 047h, 036h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 03ah, 001h, 000h ; 0x0710
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 034h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 038h ; 0x0720
        DB 001h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 032h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h ; 0x0730
        DB 0c7h, 047h, 040h, 001h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 033h, 0c0h, 066h, 026h, 089h ; 0x0740
        DB 047h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h ; 0x0750
        DB 047h, 012h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 016h, 000h, 000h ; 0x0760
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 010h, 001h, 000h, 0c4h, 05eh, 006h, 066h, 026h ; 0x0770
        DB 0c7h, 047h, 044h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 048h, 000h ; 0x0780
        DB 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 04ch, 000h, 000h, 000h, 000h, 0c4h ; 0x0790
        DB 05eh, 006h, 026h, 0c6h, 047h, 058h, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h ; 0x07a0
        DB 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh    ; 0x07b0
; EXTRN demanded: @Op1_415e$qnv, @Op1_41cb$qnv, @Op1_480f$qnv
; DEBT rows:
;   0x040d st2 -> (7,0x1fc1)
;   0x0599 st2 -> (7,0x1fc1)
;   0x068f st2 -> (7,0x1fc1)

SEG07C  ENDS
        END
