; U0843B2A.ASM - UNLOCK.EXE ord-27 cell [0x0843,0x0b2a) (743 B of 4610; seg 27 gid 0x10d0, sprite/actor_manager.cpp band).
; TRUE TWIN (measured this session): HH16 ord-27 == UNLOCK ord-27, md5 c57c219e8d119c98a827f0c19f64de55, data AND all 61 fixups byte-identical - ONE authoring pass serves both EXEs (9,220 B per pass).
; Segment census: 27 fns (1E-class far frames) 3,670 B + 9 runs 940 B = 4,610 checksum-true; 61 fixups by-tgt 1:28 22:1 27:11(self) 36:1 37:15 42:5; by-stype st3 56 / st2 5; 56 far-call sites.
; zone md5 83aedeb4dc21faa787f92e5ccf23e7f3 fixups 14 span 743 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41cb EXT43 public; the rest mint at wiring); (22*)(36*)(37*)(42*) neighbor-band providers (EXTRN debt names mint at their cells); (27,*) SELF far entries = PUBLIC @Op27_<off>$qnv at wiring (offset-pinned); st2 armed heads -> DGROUP EH cells (G2 rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG27C group in both EXE RSPs in target-offset order (retires the SEG27C cushion row from S43PADH/S43PADU); WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

; PARITY FIX (007-r2): this cell STARTS ODD (0x0843) - the batch-2
; doc's table wrongly said WORD; TLINK padded +1 (and the next cell
; +1 more) = the ord-27 4,612-vs-4,610 defect. BYTE SEGDEF at odd
; starts (the standing law). Bytes untouched.

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op37_029c$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR
        EXTRN   @Op37_0e6c$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op37_0fe6$qnv:FAR
        PUBLIC  @Op27_090a$qnv
        PUBLIC  @Op27_094e$qnv

SEG27C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG27C

FN0843:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0843
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x084f 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 056h, 00ah, 08bh, 04eh, 00ch, 0c4h, 05eh, 006h, 026h, 080h, 07fh ; 0x0854
        DB 012h, 000h, 075h, 02ah, 0c4h, 05eh, 006h, 08bh, 0c2h, 026h, 089h, 047h, 019h, 0c4h, 05eh, 006h ; 0x0860
        DB 026h, 089h, 047h, 015h, 0c4h, 05eh, 006h, 08bh, 0c1h, 026h, 089h, 047h, 017h, 0c4h, 05eh, 006h ; 0x0870
        DB 026h, 089h, 047h, 013h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 012h, 001h, 0ebh, 040h, 0c4h, 05eh ; 0x0880
        DB 006h, 026h, 039h, 057h, 015h, 07eh, 007h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 015h, 0c4h, 05eh ; 0x0890
        DB 006h, 026h, 039h, 057h, 019h, 07dh, 007h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 019h, 0c4h, 05eh ; 0x08a0
        DB 006h, 026h, 039h, 04fh, 013h, 07eh, 007h, 0c4h, 05eh, 006h, 026h, 089h, 04fh, 013h, 0c4h, 05eh ; 0x08b0
        DB 006h, 026h, 039h, 04fh, 017h, 07dh, 007h, 0c4h, 05eh, 006h, 026h, 089h, 04fh, 017h, 01fh, 05dh ; 0x08c0
        DB 04dh, 0cbh                                  ; 0x08d0
FN08d2:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x08d2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x08de 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 056h, 00ah, 0c4h, 05eh, 006h, 026h, 039h, 057h, 015h, 07eh, 007h, 0c4h ; 0x08e3
        DB 05eh, 006h, 026h, 089h, 057h, 015h, 0c4h, 05eh, 006h, 026h, 039h, 057h, 019h, 07dh, 007h, 0c4h ; 0x08f0
        DB 05eh, 006h, 026h, 089h, 057h, 019h, 01fh, 05dh, 04dh, 0cbh ; 0x0900
FN090a:
@Op27_090a$qnv:                         ; = FN090a (the SEG27C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x090a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0910
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0916 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh                ; 0x091b
        DB 047h, 00ah, 026h, 08bh, 057h, 008h, 083h, 0c2h, 00ah, 0c4h, 05eh, 006h, 026h, 089h, 047h, 00eh ; 0x0920
        DB 026h, 089h, 057h, 00ch, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 010h, 0ffh, 07fh, 0ffh, 076h, 008h ; 0x0930
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0bfh, 0feh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x0940; e8 -> 0x0806 cross-cell
FN094e:
@Op27_094e$qnv:                         ; = FN094e (the SEG27C wiring public)
        DB 08ch, 0d0h                                  ; 0x094e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0950
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x095b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 004h, 000h, 028h, 000h, 000h, 066h, 083h, 07eh, 00ah ; 0x0960
        DB 000h, 075h, 018h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 004h ; 0x0970
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x097b 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 00ch, 089h, 046h, 00ah, 0ebh, 04dh, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x0980
        DB 00ah                                        ; 0x0990
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x0991 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h ; 0x0996
        DB 0c4h, 004h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh ; 0x09a0
        DB 046h, 0fah, 07eh, 018h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 004h, 0ffh, 076h, 00ch, 0ffh ; 0x09b0
        DB 076h, 00ah                                  ; 0x09c0
        CALL    FAR PTR @Op37_0e6c$qnv                 ; 0x09c2 9a +st3 -> (37,0x0e6c) EMITTED
        DB 083h, 0c4h, 008h, 0ebh, 00ch, 0c4h, 05eh, 006h, 066h ; 0x09c7
        DB 08bh, 046h, 0fah, 066h, 026h, 089h, 047h, 004h, 066h, 083h, 07eh, 00ah, 000h, 074h, 041h, 0ffh ; 0x09d0
        DB 076h, 00ch, 0ffh, 076h, 00ah                ; 0x09e0
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x09e5 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h          ; 0x09ea
        DB 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 007h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 066h, 026h ; 0x09f0
        DB 08bh, 007h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0a00
        DB 00eh, 0e8h, 0f6h, 0feh, 083h, 0c4h, 004h, 0b0h, 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0a10; e8 -> 0x090a intra-cell
        DB 0b0h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0a20
FN0a29:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0a29
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0a30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a35 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h, 008h          ; 0x0a3a
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 007h, 0ffh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x0a40; e8 -> 0x094e intra-cell
FN0a4e:
        DB 08ch, 0d0h                                  ; 0x0a4e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0a50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a5b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 03fh, 000h, 00fh, 084h, 004h, 001h, 0c4h, 05eh, 006h, 026h ; 0x0a60
        DB 08bh, 047h, 00ch, 0c4h, 05eh, 006h, 033h, 0d2h, 026h, 02bh, 047h, 008h, 083h, 0dah, 000h, 066h ; 0x0a70
        DB 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 089h, 046h, 0fah, 08bh, 046h, 00ah, 003h ; 0x0a80
        DB 0c0h, 066h, 00fh, 0b7h, 0c0h, 066h, 089h, 046h, 0f6h, 066h, 08bh, 046h, 0fah, 066h, 003h, 046h ; 0x0a90
        DB 0f6h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 004h, 00fh, 08eh, 0bah, 000h, 066h, 081h, 07eh ; 0x0aa0
        DB 0f6h, 000h, 028h, 000h, 000h, 07dh, 008h, 066h, 0c7h, 046h, 0f6h, 000h, 028h, 000h, 000h, 0c4h ; 0x0ab0
        DB 05eh, 006h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h ; 0x0ac0
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x0ac9 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h                                  ; 0x0ace
        DB 004h, 066h, 08bh, 046h, 0fah, 066h, 003h, 046h, 0f6h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h ; 0x0ad0
        DB 004h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h ; 0x0ae0
        DB 026h, 0ffh, 037h                            ; 0x0af0
        CALL    FAR PTR @Op37_0e6c$qnv                 ; 0x0af3 9a +st3 -> (37,0x0e6c) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x0af8
        CALL    FAR PTR @Op37_029c$qnv                 ; 0x0afb 9a +st3 -> (37,0x029c) EMITTED
        DB 00bh, 0c0h, 074h, 026h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h ; 0x0b00
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x0b0e 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 007h, 000h, 000h, 000h ; 0x0b13
        DB 000h, 0b0h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0b20
; EXTRN demanded: @Op1_41cb$qnv, @Op22_03dd$qnv, @Op37_029c$qnv, @Op37_0ddd$qnv, @Op37_0e33$qnv, @Op37_0e6c$qnv, @Op37_0fd1$qnv, @Op37_0fe6$qnv

SEG27C  ENDS
        END
