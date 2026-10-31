; UF4E1202.ASM - UNLOCK.EXE ord-27 cell [0x0f4e,0x1202) (692 B of 4610; seg 27 gid 0x10d0, sprite/actor_manager.cpp band).
; TRUE TWIN (measured this session): HH16 ord-27 == UNLOCK ord-27, md5 c57c219e8d119c98a827f0c19f64de55, data AND all 61 fixups byte-identical - ONE authoring pass serves both EXEs (9,220 B per pass).
; Segment census: 27 fns (1E-class far frames) 3,670 B + 9 runs 940 B = 4,610 checksum-true; 61 fixups by-tgt 1:28 22:1 27:11(self) 36:1 37:15 42:5; by-stype st3 56 / st2 5; 56 far-call sites.
; zone md5 c32b752fdba45c02538b7fcf6e281c0b fixups 4 span 692 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41cb EXT43 public; the rest mint at wiring); (22*)(36*)(37*)(42*) neighbor-band providers (EXTRN debt names mint at their cells); (27,*) SELF far entries = PUBLIC @Op27_<off>$qnv at wiring (offset-pinned); st2 armed heads -> DGROUP EH cells (G2 rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG27C group in both EXE RSPs in target-offset order (retires the SEG27C cushion row from S43PADH/S43PADU); WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op37_0fe6$qnv:FAR
        PUBLIC  @Op27_0f4e$qnv
        PUBLIC  @Op27_101a$qnv
        PUBLIC  @Op27_103d$qnv

SEG27C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG27C

FN0f4e:
@Op27_0f4e$qnv:                         ; = FN0f4e (the SEG27C wiring public)
        DB 08ch, 0d0h                                  ; 0x0f4e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0f50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f5b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h, 099h, 0ffh, 083h, 0c4h, 004h, 089h, 056h, 0fch ; 0x0f60; e8 -> 0x0f03 cross-cell
        DB 089h, 046h, 0fah, 066h, 083h, 07eh, 00ah, 000h, 00fh, 084h, 091h, 000h, 066h, 083h, 07eh, 0fah ; 0x0f70
        DB 000h, 00fh, 085h, 088h, 000h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 002h, 0c4h ; 0x0f80
        DB 05eh, 006h, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 004h, 0c4h ; 0x0f90
        DB 05eh, 006h, 026h, 089h, 047h, 002h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 008h ; 0x0fa0
        DB 0c4h, 05eh, 006h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 006h, 0ffh, 07fh ; 0x0fb0
        DB 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 006h, 026h, 089h, 047h ; 0x0fc0
        DB 008h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 026h, 089h ; 0x0fd0
        DB 047h, 00ah, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 006h, 026h ; 0x0fe0
        DB 089h, 047h, 00ch, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 00eh, 0ffh, 07fh, 0c4h, 05eh, 006h, 026h ; 0x0ff0
        DB 0c7h, 047h, 010h, 0ffh, 07fh, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 08bh, 056h, 0fch ; 0x1000
        DB 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1010
FN101a:
@Op27_101a$qnv:                         ; = FN101a (the SEG27C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x101a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1020
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1026 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h                ; 0x102b
        DB 006h                                        ; 0x1030
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x1031 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x1036
FN103d:
@Op27_103d$qnv:                         ; = FN103d (the SEG27C wiring public)
        DB 08ch, 0d0h, 090h                            ; 0x103d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h ; 0x1040
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x104a 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x104f
        DB 057h, 016h, 08dh, 046h, 0d0h, 050h, 00eh, 0e8h, 0cfh, 0f9h, 083h, 0c4h, 004h, 00ah, 0c0h, 00fh ; 0x1050; e8 -> 0x0a29 cross-cell
        DB 084h, 08ah, 001h, 0c4h, 05eh, 00ah, 026h, 08bh, 03fh, 066h, 08bh, 046h, 006h, 066h, 089h, 046h ; 0x1060
        DB 0f6h, 0c4h, 05eh, 00ah, 026h, 08bh, 077h, 002h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0eeh ; 0x1070
        DB 0c6h, 046h, 0edh, 000h, 0ebh, 035h, 0c4h, 05eh, 0eeh, 026h, 080h, 03fh, 0ffh, 074h, 005h, 0b8h ; 0x1080
        DB 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0ech, 08ah, 046h, 0edh, 032h, 046h, 0ech, 00ah ; 0x1090
        DB 0c0h, 074h, 00eh, 057h, 056h, 016h, 08dh, 046h, 0d0h, 050h, 00eh, 0e8h, 0cbh, 0fah, 083h, 0c4h ; 0x10a0; e8 -> 0x0b79 cross-cell
        DB 008h, 046h, 0ffh, 046h, 0eeh, 08ah, 046h, 0ech, 088h, 046h, 0edh, 0c4h, 05eh, 00ah, 026h, 039h ; 0x10b0
        DB 077h, 006h, 07fh, 0c2h, 080h, 07eh, 0edh, 000h, 074h, 00eh, 057h, 056h, 016h, 08dh, 046h, 0d0h ; 0x10c0
        DB 050h, 00eh, 0e8h, 0a4h, 0fah, 083h, 0c4h, 008h, 0e9h, 086h, 000h, 0c4h, 05eh, 00ah, 026h, 08bh ; 0x10d0; e8 -> 0x0b79 cross-cell
        DB 077h, 002h, 066h, 08bh, 046h, 0fah, 066h, 089h, 046h, 0f2h, 066h, 08bh, 046h, 0f6h, 066h, 089h ; 0x10e0
        DB 046h, 0eeh, 0c6h, 046h, 0edh, 000h, 0ebh, 04ch, 0c4h, 05eh, 0f2h, 026h, 080h, 03fh, 0ffh, 074h ; 0x10f0
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 0c4h, 05eh, 0eeh, 026h, 080h, 03fh, 0ffh ; 0x1100
        DB 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 05ah, 032h, 0d0h, 088h, 056h, 0ech, 08ah ; 0x1110
        DB 046h, 0edh, 032h, 046h, 0ech, 00ah, 0c0h, 074h, 00eh, 057h, 056h, 016h, 08dh, 046h, 0d0h, 050h ; 0x1120
        DB 00eh, 0e8h, 045h, 0fah, 083h, 0c4h, 008h, 046h, 0ffh, 046h, 0f2h, 0ffh, 046h, 0eeh, 08ah, 046h ; 0x1130; e8 -> 0x0b79 cross-cell
        DB 0ech, 088h, 046h, 0edh, 0c4h, 05eh, 00ah, 026h, 039h, 077h, 006h, 07fh, 0abh, 080h, 07eh, 0edh ; 0x1140
        DB 000h, 074h, 00eh, 057h, 056h, 016h, 08dh, 046h, 0d0h, 050h, 00eh, 0e8h, 01bh, 0fah, 083h, 0c4h ; 0x1150; e8 -> 0x0b79 cross-cell
        DB 008h, 047h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0fah, 08bh, 046h, 00eh, 001h, 046h, 0f6h ; 0x1160
        DB 0c4h, 05eh, 00ah, 026h, 039h, 07fh, 004h, 07eh, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h ; 0x1170
        DB 00ah, 0c0h, 00fh, 085h, 055h, 0ffh, 0c4h, 05eh, 00ah, 026h, 08bh, 077h, 002h, 066h, 08bh, 046h ; 0x1180
        DB 0fah, 066h, 089h, 046h, 0f2h, 0c6h, 046h, 0edh, 000h, 0ebh, 035h, 0c4h, 05eh, 0f2h, 026h, 080h ; 0x1190
        DB 03fh, 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0ech, 08ah, 046h ; 0x11a0
        DB 0edh, 032h, 046h, 0ech, 00ah, 0c0h, 074h, 00eh, 057h, 056h, 016h, 08dh, 046h, 0d0h, 050h, 00eh ; 0x11b0
        DB 0e8h, 0b6h, 0f9h, 083h, 0c4h, 008h, 046h, 0ffh, 046h, 0f2h, 08ah, 046h, 0ech, 088h, 046h, 0edh ; 0x11c0; e8 -> 0x0b79 cross-cell
        DB 0c4h, 05eh, 00ah, 026h, 039h, 077h, 006h, 07fh, 0c2h, 080h, 07eh, 0edh, 000h, 074h, 00eh, 057h ; 0x11d0
        DB 056h, 016h, 08dh, 046h, 0d0h, 050h, 00eh, 0e8h, 08fh, 0f9h, 083h, 0c4h, 008h, 016h, 08dh, 046h ; 0x11e0; e8 -> 0x0b79 cross-cell
        DB 0d0h, 050h, 00eh, 0e8h, 059h, 0fbh, 083h, 0c4h, 004h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x11f0; e8 -> 0x0d4f cross-cell
        DB 04dh, 0cbh                                  ; 0x1200
; EXTRN demanded: @Op1_41cb$qnv, @Op37_0fe6$qnv

SEG27C  ENDS
        END
