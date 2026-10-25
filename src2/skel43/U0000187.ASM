; U0000187.ASM - UNLOCK.EXE ord-27 cell [0x0000,0x0187) (391 B of 4610; seg 27 gid 0x10d0, sprite/actor_manager.cpp band).
; TRUE TWIN (measured this session): HH16 ord-27 == UNLOCK ord-27, md5 c57c219e8d119c98a827f0c19f64de55, data AND all 61 fixups byte-identical - ONE authoring pass serves both EXEs (9,220 B per pass).
; Segment census: 27 fns (1E-class far frames) 3,670 B + 9 runs 940 B = 4,610 checksum-true; 61 fixups by-tgt 1:28 22:1 27:11(self) 36:1 37:15 42:5; by-stype st3 56 / st2 5; 56 far-call sites.
; zone md5 d807ce9dfabe855d84271655fc952b47 fixups 3 span 391 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41cb EXT43 public; the rest mint at wiring); (22*)(36*)(37*)(42*) neighbor-band providers (EXTRN debt names mint at their cells); (27,*) SELF far entries = PUBLIC @Op27_<off>$qnv at wiring (offset-pinned); st2 armed heads -> DGROUP EH cells (G2 rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG27C group in both EXE RSPs in target-offset order (retires the SEG27C cushion row from S43PADH/S43PADU); WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR

SEG27C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG27C

FN0000:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 007h, 0ffh, 07fh, 01fh, 05dh, 04dh, 0cbh ; 0x0011
FN001d:
        DB 08ch, 0d0h, 090h                            ; 0x001d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0020
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0029 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h                                  ; 0x002e
        DB 05eh, 006h, 026h, 08bh, 00fh, 0c4h, 05eh, 00ah, 026h, 08bh, 037h, 03bh, 0ceh, 075h, 024h, 083h ; 0x0030
        DB 046h, 006h, 002h, 083h, 046h, 00ah, 002h, 081h, 0f9h, 0ffh, 07fh, 075h, 014h, 08bh, 046h, 00eh ; 0x0040
        DB 03bh, 046h, 012h, 072h, 002h, 0ebh, 032h, 0c4h, 05eh, 00eh, 026h, 0c7h, 007h, 0ffh, 07fh, 0ebh ; 0x0050
        DB 03dh, 0ebh, 039h, 03bh, 0ceh, 07dh, 016h, 083h, 046h, 006h, 002h, 08bh, 046h, 00eh, 03bh, 046h ; 0x0060
        DB 012h, 072h, 002h, 0ebh, 014h, 0c4h, 05eh, 00eh, 026h, 089h, 00fh, 0ebh, 01bh, 083h, 046h, 00ah ; 0x0070
        DB 002h, 08bh, 046h, 00eh, 03bh, 046h, 012h, 072h, 009h, 033h, 0d2h, 033h, 0c0h, 05eh, 01fh, 05dh ; 0x0080
        DB 04dh, 0cbh, 0c4h, 05eh, 00eh, 026h, 089h, 037h, 083h, 046h, 00eh, 002h, 0ebh, 091h, 08bh, 056h ; 0x0090
        DB 00ch, 08bh, 046h, 00ah, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x00a0
FN00a9:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x00a9
        DB 01eh, 08eh, 0d8h, 0b8h, 008h, 000h          ; 0x00b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00b6 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0b1h, 000h, 0c6h                ; 0x00bb
        DB 046h, 0fdh, 000h, 066h, 08bh, 046h, 00eh, 066h, 089h, 046h, 0f8h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x00c0
        DB 037h, 0c4h, 05eh, 00ah, 026h, 08bh, 03fh, 03bh, 0f7h, 075h, 02ah, 081h, 0feh, 0ffh, 07fh, 075h ; 0x00d0
        DB 018h, 08bh, 046h, 00eh, 03bh, 046h, 012h, 072h, 002h, 0ebh, 059h, 0c4h, 05eh, 00eh, 026h, 0c7h ; 0x00e0
        DB 007h, 0ffh, 07fh, 083h, 046h, 00eh, 002h, 0ebh, 066h, 089h, 076h, 0f6h, 080h, 0f1h, 003h, 083h ; 0x00f0
        DB 046h, 006h, 002h, 0ebh, 016h, 03bh, 0f7h, 07dh, 00ch, 089h, 076h, 0f6h, 080h, 0f1h, 001h, 083h ; 0x0100
        DB 046h, 006h, 002h, 0ebh, 00ah, 089h, 07eh, 0f6h, 080h, 0f1h, 002h, 083h, 046h, 00ah, 002h, 08ah ; 0x0110
        DB 046h, 0fdh, 088h, 046h, 0fch, 08ah, 0c1h, 0b4h, 000h, 0c4h, 05eh, 016h, 003h, 0d8h, 026h, 08ah ; 0x0120
        DB 007h, 088h, 046h, 0fdh, 08ah, 046h, 0fdh, 03ah, 046h, 0fch, 074h, 020h, 08bh, 046h, 00eh, 03bh ; 0x0130
        DB 046h, 012h, 072h, 00bh, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h ; 0x0140
        DB 05eh, 00eh, 08bh, 046h, 0f6h, 026h, 089h, 007h, 083h, 046h, 00eh, 002h, 0e9h, 06ch, 0ffh, 08bh ; 0x0150
        DB 046h, 00eh, 033h, 0d2h, 02bh, 046h, 0f8h, 083h, 0dah, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh ; 0x0160
        DB 0ach, 0d0h, 010h, 066h, 0bbh, 002h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 05fh, 05eh ; 0x0170
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0180
; EXTRN demanded: @Op1_41cb$qnv

SEG27C  ENDS
        END
