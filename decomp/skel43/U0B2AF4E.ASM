; U0B2AF4E.ASM - UNLOCK.EXE ord-27 cell [0x0b2a,0x0f4e) (1060 B of 4610; seg 27 gid 0x10d0, sprite/actor_manager.cpp band).
; TRUE TWIN (measured this session): HH16 ord-27 == UNLOCK ord-27, md5 c57c219e8d119c98a827f0c19f64de55, data AND all 61 fixups byte-identical - ONE authoring pass serves both EXEs (9,220 B per pass).
; Segment census: 27 fns (1E-class far frames) 3,670 B + 9 runs 940 B = 4,610 checksum-true; 61 fixups by-tgt 1:28 22:1 27:11(self) 36:1 37:15 42:5; by-stype st3 56 / st2 5; 56 far-call sites.
; zone md5 d17cb798a72af1db982aa481b37fd2ee fixups 10 span 1060 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41cb EXT43 public; the rest mint at wiring); (22*)(36*)(37*)(42*) neighbor-band providers (EXTRN debt names mint at their cells); (27,*) SELF far entries = PUBLIC @Op27_<off>$qnv at wiring (offset-pinned); st2 armed heads -> DGROUP EH cells (G2 rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG27C group in both EXE RSPs in target-offset order (retires the SEG27C cushion row from S43PADH/S43PADU); WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op37_0e6c$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op37_0fe6$qnv:FAR
        EXTRN   @Op37_0ffb$qnv:FAR
        PUBLIC  @Op27_0c56$qnv
        PUBLIC  @Op27_0cc4$qnv
        PUBLIC  @Op27_0d4f$qnv
        PUBLIC  @Op27_0f03$qnv

SEG27C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG27C

        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h          ; 0x0b2a
        DB 002h, 026h, 0ffh, 037h                      ; 0x0b30
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x0b34 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h    ; 0x0b39
        DB 0c4h, 01fh, 066h, 026h, 08bh, 007h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh ; 0x0b40
        DB 006h, 026h, 08bh, 047h, 00ah, 026h, 08bh, 057h, 008h, 003h, 056h, 0fah, 0c4h, 05eh, 006h, 026h ; 0x0b50
        DB 089h, 047h, 00eh, 026h, 089h, 057h, 00ch, 0b0h, 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0b60
        DB 0b0h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0b70
FN0b79:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0b79
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0b80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b85 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 00ah, 0c4h          ; 0x0b8a
        DB 05eh, 006h, 026h, 08bh, 047h, 010h, 03bh, 046h, 00ch, 075h, 038h, 06ah, 001h, 0ffh, 076h, 008h ; 0x0b90
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0a7h, 0feh, 083h, 0c4h, 006h, 00ah, 0c0h, 074h, 023h, 0c4h, 05eh ; 0x0ba0; e8 -> 0x0a4e cross-cell
        DB 006h, 026h, 08bh, 047h, 00eh, 026h, 08bh, 077h, 00ch, 026h, 083h, 047h, 00ch, 002h, 08eh, 0c0h ; 0x0bb0
        DB 026h, 089h, 03ch, 057h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 004h, 0fdh, 083h, 0c4h ; 0x0bc0; e8 -> 0x08d2 cross-cell
        DB 006h, 0ebh, 07dh, 06ah, 003h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 06fh, 0feh, 083h ; 0x0bd0; e8 -> 0x0a4e cross-cell
        DB 0c4h, 006h, 00ah, 0c0h, 074h, 060h, 0c4h, 05eh, 006h, 026h, 081h, 07fh, 010h, 0ffh, 07fh, 074h ; 0x0be0
        DB 017h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00eh, 026h, 08bh, 077h, 00ch, 026h, 083h, 047h, 00ch ; 0x0bf0
        DB 002h, 08eh, 0c0h, 026h, 0c7h, 004h, 0ffh, 07fh, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00eh, 026h ; 0x0c00
        DB 08bh, 077h, 00ch, 026h, 083h, 047h, 00ch, 002h, 08bh, 056h, 00ch, 08eh, 0c0h, 026h, 089h, 014h ; 0x0c10
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00eh, 026h, 08bh, 077h, 00ch, 026h, 083h, 047h, 00ch, 002h ; 0x0c20
        DB 08eh, 0c0h, 026h, 089h, 03ch, 0ffh, 076h, 00ch, 057h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x0c30
        DB 0e8h, 000h, 0fch, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 08bh, 046h, 00ch, 026h, 089h, 047h, 010h ; 0x0c40; e8 -> 0x0843 cross-cell
        DB 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh          ; 0x0c50
FN0c56:
@Op27_0c56$qnv:                         ; = FN0c56 (the SEG27C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0c56
        DB 033h, 0c0h                                  ; 0x0c60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c62 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 00ah, 0c4h, 05eh, 006h, 026h ; 0x0c67
        DB 081h, 07fh, 010h, 0ffh, 07fh, 075h, 043h, 08bh, 046h, 00ch, 040h, 050h, 0ffh, 076h, 008h, 0ffh ; 0x0c70
        DB 076h, 006h, 00eh, 0e8h, 0c8h, 0fdh, 083h, 0c4h, 006h, 00ah, 0c0h, 074h, 02dh, 0c4h, 05eh, 006h ; 0x0c80; e8 -> 0x0a4e cross-cell
        DB 026h, 08bh, 047h, 00eh, 026h, 08bh, 077h, 00ch, 026h, 083h, 047h, 00ch, 002h, 08eh, 0c0h, 026h ; 0x0c90
        DB 089h, 03ch, 0c4h, 05eh, 006h, 026h, 089h, 07fh, 010h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 00eh ; 0x0ca0
        DB 026h, 08bh, 047h, 00ch, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh ; 0x0cb0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0cc0
FN0cc4:
@Op27_0cc4$qnv:                         ; = FN0cc4 (the SEG27C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0cc4
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0cd0 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 081h, 07fh, 010h, 0ffh, 07fh, 074h, 06bh ; 0x0cd5
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00ch, 005h, 002h, 000h, 03bh, 046h, 00ah, 073h, 00bh, 0c4h ; 0x0ce0
        DB 05eh, 00ah, 026h, 081h, 07fh, 0feh, 0ffh, 07fh, 074h, 00ah, 0c4h, 05eh, 006h, 026h, 083h, 06fh ; 0x0cf0
        DB 00ch, 002h, 0ebh, 03eh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 010h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0d00
        DB 05fh, 00ch, 026h, 0ffh, 037h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 024h, 0fbh, 083h ; 0x0d10; e8 -> 0x0843 cross-cell
        DB 0c4h, 008h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 0fch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x0d20
        DB 0e8h, 09fh, 0fbh, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h ; 0x0d30; e8 -> 0x08d2 cross-cell
        DB 047h, 00ch, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 010h, 0ffh, 07fh, 01fh, 05dh, 04dh, 0cbh ; 0x0d40
FN0d4f:
@Op27_0d4f$qnv:                         ; = FN0d4f (the SEG27C wiring public)
        DB 08ch                                        ; 0x0d4f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0d50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d5c 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 03fh, 000h, 00fh, 084h, 083h, 001h, 0c6h, 046h ; 0x0d61
        DB 0fdh, 000h, 0c4h, 05eh, 006h, 006h, 0c4h, 076h, 006h, 026h, 08bh, 044h, 008h, 005h, 00ah, 000h ; 0x0d70
        DB 007h, 026h, 039h, 047h, 00ch, 00fh, 086h, 080h, 000h, 0c4h, 05eh, 006h, 026h, 081h, 07fh, 010h ; 0x0d80
        DB 0ffh, 07fh, 074h, 047h, 06ah, 002h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0aeh, 0fch ; 0x0d90; e8 -> 0x0a4e cross-cell
        DB 083h, 0c4h, 006h, 00ah, 0c0h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00eh, 026h, 08bh ; 0x0da0
        DB 077h, 00ch, 026h, 083h, 047h, 00ch, 002h, 08eh, 0c0h, 026h, 0c7h, 004h, 0ffh, 07fh, 0c4h, 05eh ; 0x0db0
        DB 006h, 026h, 08bh, 047h, 00eh, 026h, 08bh, 077h, 00ch, 026h, 083h, 047h, 00ch, 002h, 08eh, 0c0h ; 0x0dc0
        DB 026h, 0c7h, 004h, 0ffh, 07fh, 0c6h, 046h, 0fdh, 001h, 0ebh, 02eh, 06ah, 001h, 0ffh, 076h, 008h ; 0x0dd0
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 067h, 0fch, 083h, 0c4h, 006h, 00ah, 0c0h, 074h, 01bh, 0c4h, 05eh ; 0x0de0; e8 -> 0x0a4e cross-cell
        DB 006h, 026h, 08bh, 047h, 00eh, 026h, 08bh, 077h, 00ch, 026h, 083h, 047h, 00ch, 002h, 08eh, 0c0h ; 0x0df0
        DB 026h, 0c7h, 004h, 0ffh, 07fh, 0c6h, 046h, 0fdh, 001h, 080h, 07eh, 0fdh, 000h, 074h, 020h, 0c4h ; 0x0e00
        DB 05eh, 006h, 026h, 08bh, 047h, 019h, 0c4h, 05eh, 006h, 026h, 03bh, 047h, 015h, 07eh, 010h, 0c4h ; 0x0e10
        DB 05eh, 006h, 026h, 08bh, 047h, 017h, 0c4h, 05eh, 006h, 026h, 03bh, 047h, 013h, 07fh, 03ch, 0c4h ; 0x0e20
        DB 05eh, 006h, 026h, 0c4h, 05fh, 008h, 033h, 0c0h, 026h, 089h, 047h, 006h, 0c4h, 05eh, 006h, 026h ; 0x0e30
        DB 0c4h, 05fh, 008h, 026h, 089h, 047h, 002h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 089h ; 0x0e40
        DB 047h, 008h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h ; 0x0e50
        DB 026h, 0c4h, 05fh, 008h, 026h, 0c7h, 007h, 00ah, 000h, 0ebh, 052h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x0e60
        DB 047h, 008h, 005h, 002h, 000h, 026h, 0ffh, 077h, 00ah, 050h, 08bh, 046h, 006h, 005h, 013h, 000h ; 0x0e70
        DB 0ffh, 076h, 008h, 050h, 0b9h, 008h, 000h    ; 0x0e80
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0e87 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 006h, 026h                      ; 0x0e8c
        DB 08bh, 047h, 00ch, 0c4h, 05eh, 006h, 026h, 02bh, 047h, 008h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x0e90
        DB 008h, 026h, 089h, 007h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 083h, 03fh, 01ch, 075h ; 0x0ea0
        DB 00ch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0c7h, 007h, 00ah, 000h, 0c4h, 05eh, 006h ; 0x0eb0
        DB 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h    ; 0x0ec0
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x0ec7 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 0c4h                      ; 0x0ecc
        DB 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0c4h, 01fh, 066h, 026h, 00fh, 0bfh, 007h, 066h, 050h, 0c4h ; 0x0ed0
        DB 05eh, 006h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h ; 0x0ee0
        CALL    FAR PTR @Op37_0e6c$qnv                 ; 0x0ee9 9a +st3 -> (37,0x0e6c) EMITTED
        DB 083h, 0c4h                                  ; 0x0eee
        DB 008h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 002h, 026h, 08bh, 007h, 05eh, 08dh, 066h, 0feh, 01fh ; 0x0ef0
        DB 05dh, 04dh, 0cbh                            ; 0x0f00
FN0f03:
@Op27_0f03$qnv:                         ; = FN0f03 (the SEG27C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0f03
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f0f 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 02bh, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0f14
        DB 01fh, 026h, 083h, 03fh, 00ah, 07eh, 01fh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0f20
        CALL    FAR PTR @Op37_0ffb$qnv                 ; 0x0f2d 9a +st3 -> (37,0x0ffb) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 002h, 026h, 08bh, 007h, 005h ; 0x0f32
        DB 00ah, 000h, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x0f40
; EXTRN demanded: @Op1_41cb$qnv, @Op1_480f$qnv, @Op37_0e6c$qnv, @Op37_0fd1$qnv, @Op37_0fe6$qnv, @Op37_0ffb$qnv

SEG27C  ENDS
        END
