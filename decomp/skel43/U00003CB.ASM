; U00003CB.ASM - UNLOCK.EXE ord-7 cell [0x0000,0x03cb) (971 B of 8219; seg 7 gid 0x1030, scene/scene_manager.cpp band).
; TRUE TWIN (measured this session): HH16 ord-7 == UNLOCK ord-7, md5 de90fd56d00cf839acac9c3d4dfa3c65, data AND all 130 fixups byte-identical - ONE authoring pass serves both EXEs (16,438 B per pass).
; Segment census: 26 fns (1E-class) 6,975 B + 10 runs 1,244 B = 8,219 checksum-true; 130 fixups by-tgt 1:46 14:19 15:4 40:10 7:51(self); by-stype st3 98 / st2 14 / st5 18; 79 far-call sites.
; zone md5 c6e2e34b87fda4af3383408dc42c5859 fixups 13 span 971 B
; DEBT CLASSES: st3 -> (1,*) CRT (@Op1_41cb/415e/40be + @Op1_480f NEW scaffold name); (14*)(15*)(40*) neighbor providers; (7,*) SELF = PUBLIC @Op7_<off>$qnv at wiring; st2 armed heads + self base slots -> DGROUP EH rebind; st5 imm-lits vtable/self slots (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG07C group in both EXE RSPs in target-offset order (retires the SEG07C cushion row); WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op7_1fc1$qnv:FAR
        EXTRN   @Op7_1fcd$qnv:FAR
        PUBLIC  @Op7_0000$qnv
        PUBLIC  @Op7_007a$qnv
        PUBLIC  @Op7_00d0$qnv
        PUBLIC  @Op7_0126$qnv
        PUBLIC  @Op7_0177$qnv
        PUBLIC  @Op7_0225$qnv
        PUBLIC  @Op7_0260$qnv

SEG07C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG07C

FN0000:
@Op7_0000$qnv:                          ; = FN0000 (the SEG07C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 089h, 046h, 0fah, 0c4h, 05eh ; 0x0012
        DB 006h, 066h, 026h, 0c7h, 047h, 004h, 000h, 000h, 000h, 000h, 0ebh, 040h, 0c4h, 05eh, 0fah, 066h ; 0x0020
        DB 026h, 08bh, 047h, 017h, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 0fah, 066h, 033h, 0c0h, 066h, 026h ; 0x0030
        DB 089h, 047h, 01bh, 0c4h, 05eh, 0fah, 066h, 026h, 089h, 047h, 017h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0040
        DB 006h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x0050
        DB 01ch, 083h, 0c4h, 008h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah ; 0x0060
        DB 000h, 075h, 0b9h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0070
FN007a:
@Op7_007a$qnv:                          ; = FN007a (the SEG07C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x007a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0080
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0086 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h                ; 0x008b
        DB 075h, 014h, 06ah, 008h                      ; 0x0090
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x0094 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h    ; 0x0099
        DB 046h, 006h, 00bh, 0c2h, 074h, 01ah, 0c4h, 05eh, 006h ; 0x00a0
        MOV     WORD PTR ES:[BX+2], SEG @Op7_1fcd$qnv   ; 0x00ad +st2a1 -> (7,0x1fcd) EMITTED
        DB 026h ; 0x00af
        DB 0c7h, 007h, 0d5h, 01fh, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 004h, 000h, 000h, 000h, 000h ; 0x00b0
        DB 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x00c0
FN00d0:
@Op7_00d0$qnv:                          ; = FN00d0 (the SEG07C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x00d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00dc 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h ; 0x00e1
        DB 074h, 02fh, 0c4h, 05eh, 006h ; 0x00f0
        MOV     WORD PTR ES:[BX+2], SEG @Op7_1fcd$qnv   ; 0x00f9 +st2a1 -> (7,0x1fcd) EMITTED
        DB 026h, 0c7h, 007h, 0d5h, 01fh ; 0x00fb
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0f6h, 0feh, 083h, 0c4h, 004h, 0f7h, 0c6h, 001h ; 0x0100; e8 -> 0x0000 intra-cell
        DB 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0110
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x0119 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h                                  ; 0x011e
        DB 004h, 05eh, 01fh, 05dh, 04dh, 0cbh          ; 0x0120
FN0126:
@Op7_0126$qnv:                          ; = FN0126 (the SEG07C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0126
        DB 033h, 0c0h                                  ; 0x0130
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0132 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 0c4h ; 0x0137
        DB 05eh, 00ah, 066h, 026h, 089h, 047h, 017h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 004h, 000h ; 0x0140
        DB 074h, 015h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 004h, 08bh, 046h, 00ch, 08bh, 056h, 00ah, 026h ; 0x0150
        DB 089h, 047h, 01dh, 026h, 089h, 057h, 01bh, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h ; 0x0160
        DB 089h, 047h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x0170
FN0177:
@Op7_0177$qnv:                          ; = FN0177 (the SEG07C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0177
        DB 0d8h, 033h, 0c0h                            ; 0x0180
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0183 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 00ah, 066h, 026h, 083h, 07fh, 01bh ; 0x0188
        DB 000h, 075h, 03ch, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 017h, 0c4h, 05eh, 006h, 066h, 026h ; 0x0190
        DB 089h, 047h, 004h, 0c4h, 05eh, 00ah, 066h, 026h, 0c7h, 047h, 017h, 000h, 000h, 000h, 000h, 0c4h ; 0x01a0
        DB 05eh, 006h, 066h, 026h, 083h, 07fh, 004h, 000h, 074h, 013h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x01b0
        DB 004h, 026h, 0c7h, 047h, 01dh, 000h, 000h, 026h, 0c7h, 047h, 01bh, 000h, 000h, 0ebh, 052h, 0c4h ; 0x01c0
        DB 05eh, 00ah, 026h, 08bh, 047h, 019h, 026h, 08bh, 057h, 017h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh ; 0x01d0
        DB 01bh, 026h, 089h, 047h, 019h, 026h, 089h, 057h, 017h, 0c4h, 05eh, 00ah, 066h, 026h, 083h, 07fh ; 0x01e0
        DB 017h, 000h, 074h, 01ah, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 01dh, 026h, 08bh, 057h, 01bh, 0c4h ; 0x01f0
        DB 05eh, 00ah, 026h, 0c4h, 05fh, 017h, 026h, 089h, 047h, 01dh, 026h, 089h, 057h, 01bh, 0c4h, 05eh ; 0x0200
        DB 00ah, 066h, 033h, 0c0h, 066h, 026h, 089h, 047h, 01bh, 0c4h, 05eh, 00ah, 066h, 026h, 089h, 047h ; 0x0210
        DB 017h, 01fh, 05dh, 04dh, 0cbh                ; 0x0220
FN0225:
@Op7_0225$qnv:                          ; = FN0225 (the SEG07C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0225
        DB 0c0h                                        ; 0x0230
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0231 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 010h, 0ffh ; 0x0236
        DB 076h, 00eh, 00eh, 0e8h, 031h, 0ffh, 083h, 0c4h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh ; 0x0240; e8 -> 0x0177 intra-cell
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0cdh, 0feh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x0250; e8 -> 0x0126 intra-cell
FN0260:
@Op7_0260$qnv:                          ; = FN0260 (the SEG07C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0260
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x026c 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 059h ; 0x0271
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x027a 9a +st3 -> (1,0x415e) EMITTED
        DB 083h                                        ; 0x027f
        DB 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 02dh, 001h, 0ffh, 076h ; 0x0280
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e2h, 0fdh, 083h, 0c4h, 004h, 0c4h, 05eh, 006h ; 0x0290
        MOV     WORD PTR ES:[BX+2], SEG @Op7_1fc1$qnv   ; 0x02a2 +st2a1 -> (7,0x1fc1) EMITTED
        DB 026h, 0c7h, 007h, 0c9h, 01fh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah ; 0x02a4
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ch, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x02b0
        DB 047h, 01eh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 020h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x02c0
        DB 026h, 0c7h, 047h, 022h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 024h, 0ffh, 0ffh, 0c4h ; 0x02d0
        DB 05eh, 006h, 026h, 0c7h, 047h, 026h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 028h, 009h ; 0x02e0
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 02ah, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x02f0
        DB 02ch, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 02eh, 000h, 000h, 0c4h, 05eh, 006h, 026h ; 0x0300
        DB 0c7h, 047h, 030h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 036h, 0ffh, 0ffh, 0c4h, 05eh ; 0x0310
        DB 006h, 026h, 0c7h, 047h, 03ah, 001h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 034h, 0ffh, 0ffh ; 0x0320
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 038h, 001h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 032h ; 0x0330
        DB 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 03ch, 000h, 000h, 000h, 000h, 0c4h, 05eh ; 0x0340
        DB 006h, 066h, 026h, 0c7h, 047h, 040h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 033h, 0c0h ; 0x0350
        DB 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 006h ; 0x0360
        DB 066h, 026h, 0c7h, 047h, 012h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h ; 0x0370
        DB 016h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 010h, 0c4h ; 0x0380
        DB 05eh, 006h, 066h, 026h, 0c7h, 047h, 044h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h ; 0x0390
        DB 0c7h, 047h, 048h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 04ch, 000h ; 0x03a0
        DB 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 058h, 000h, 066h, 036h, 0ffh, 006h, 010h ; 0x03b0
        DB 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x03c0
; EXTRN demanded: @Op1_40be$qnv, @Op1_415e$qnv, @Op1_41cb$qnv
; DEBT rows:
;   0x00ad st2 -> (7,0x1fcd)
;   0x00f9 st2 -> (7,0x1fcd)
;   0x02a2 st2 -> (7,0x1fc1)

SEG07C  ENDS
        END
