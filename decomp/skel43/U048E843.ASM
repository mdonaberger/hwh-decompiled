; U048E843.ASM - UNLOCK.EXE ord-27 cell [0x048e,0x0843) (949 B of 4610; seg 27 gid 0x10d0, sprite/actor_manager.cpp band).
; TRUE TWIN (measured this session): HH16 ord-27 == UNLOCK ord-27, md5 c57c219e8d119c98a827f0c19f64de55, data AND all 61 fixups byte-identical - ONE authoring pass serves both EXEs (9,220 B per pass).
; Segment census: 27 fns (1E-class far frames) 3,670 B + 9 runs 940 B = 4,610 checksum-true; 61 fixups by-tgt 1:28 22:1 27:11(self) 36:1 37:15 42:5; by-stype st3 56 / st2 5; 56 far-call sites.
; zone md5 414693d6339b0b8ff6a9da9862051725 fixups 26 span 949 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41cb EXT43 public; the rest mint at wiring); (22*)(36*)(37*)(42*) neighbor-band providers (EXTRN debt names mint at their cells); (27,*) SELF far entries = PUBLIC @Op27_<off>$qnv at wiring (offset-pinned); st2 armed heads -> DGROUP EH cells (G2 rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG27C group in both EXE RSPs in target-offset order (retires the SEG27C cushion row from S43PADH/S43PADU); WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op36_0cfe$qnv:FAR
        EXTRN   @Op37_029c$qnv:FAR
        EXTRN   @Op37_0e6c$qnv:FAR
        EXTRN   @Op37_103c$qnv:FAR
        PUBLIC  @Op27_0617$qnv
        PUBLIC  @Op27_0655$qnv
        PUBLIC  @Op27_0693$qnv
        PUBLIC  @Op27_06d1$qnv
        PUBLIC  @Op27_070f$qnv
        PUBLIC  @Op27_0772$qnv

SEG27C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG27C

FN048e:
        DB 08ch, 0d0h                                  ; 0x048e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01ch, 000h ; 0x0490
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x049b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0e2h, 050h ; 0x04a0
        DB 09ah, 0ffh, 0ffh, 000h, 000h                      ; 0x04ab 9a +st3 -> (27,094e) SELF-CALL RE-BIND DEBT
                                        ; (007-r3: TLINK same-segment far-call transform class - literal render per the debt convention)
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 04dh, 066h, 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 0ffh, 076h ; 0x04b0
        DB 016h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 016h, 08dh, 046h, 0e2h, 050h, 0ffh, 076h, 00ch, 0ffh ; 0x04c0
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0abh, 0fch, 083h, 0c4h, 018h, 00ah ; 0x04d0; e8 -> 0x0187 cross-cell
        DB 0c0h, 075h, 00dh, 016h, 08dh, 046h, 0e2h, 050h ; 0x04e0
        DB 09ah, 0ffh, 0ffh, 000h, 000h                      ; 0x04e8 9a +st3 -> (27,090a) SELF-CALL RE-BIND DEBT
                                        ; (007-r3: TLINK same-segment far-call transform class - literal render per the debt convention)
        DB 083h, 0c4h, 004h                            ; 0x04ed
        DB 016h, 08dh, 046h, 0e2h, 050h                ; 0x04f0
        DB 09ah, 0ffh, 0ffh, 000h, 000h                      ; 0x04f5 9a +st3 -> (27,0d4f) SELF-CALL RE-BIND DEBT
                                        ; (007-r3: TLINK same-segment far-call transform class - literal render per the debt convention)
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh          ; 0x04fa
        DB 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0500
FN050f:
        DB 08ch                                        ; 0x050f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 030h, 000h ; 0x0510
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x051c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 046h, 0e0h, 050h ; 0x0521
        DB 09ah, 0ffh, 0ffh, 000h, 000h                      ; 0x052c 9a +st3 -> (27,0f4e) SELF-CALL RE-BIND DEBT
                                        ; (007-r3: TLINK same-segment far-call transform class - literal render per the debt convention)
        DB 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0531
        DB 016h, 08dh, 046h, 0ceh, 050h                ; 0x0540
        DB 09ah, 0ffh, 0ffh, 000h, 000h                      ; 0x0545 9a +st3 -> (27,0f4e) SELF-CALL RE-BIND DEBT
                                        ; (007-r3: TLINK same-segment far-call transform class - literal render per the debt convention)
        DB 083h, 0c4h, 008h, 089h, 056h, 0f8h          ; 0x054a
        DB 089h, 046h, 0f6h, 066h, 083h, 07eh, 0fah, 000h, 00fh, 084h, 08ah, 000h, 066h, 083h, 07eh, 0f6h ; 0x0550
        DB 000h, 00fh, 084h, 081h, 000h, 066h, 08bh, 046h, 00eh, 066h, 03bh, 046h, 006h, 074h, 00ah, 066h ; 0x0560
        DB 08bh, 046h, 00eh, 066h, 03bh, 046h, 00ah, 075h, 044h, 066h, 0ffh, 076h, 01ah, 0ffh, 076h, 018h ; 0x0570
        DB 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 066h, 06ah, 000h, 0ffh, 076h, 0f8h, 0ffh ; 0x0580
        DB 076h, 0f6h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0f2h, 0feh, 083h, 0c4h, 018h, 089h ; 0x0590; e8 -> 0x048e intra-cell
        DB 056h, 0f4h, 089h, 046h, 0f2h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 0f4h, 0ffh, 076h ; 0x05a0
        DB 0f2h, 090h, 00eh, 0e8h, 059h, 001h, 083h, 0c4h, 008h, 0ebh, 02bh, 0ebh, 029h, 066h, 0ffh, 076h ; 0x05b0; e8 -> 0x070f intra-cell
        DB 01ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h ; 0x05c0
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh ; 0x05d0
        DB 0e8h, 0abh, 0feh, 083h, 0c4h, 018h, 066h, 083h, 07eh, 0fah, 000h, 074h, 00eh, 0ffh, 076h, 008h ; 0x05e0; e8 -> 0x048e intra-cell
        DB 0ffh, 076h, 006h                            ; 0x05f0
        DB 09ah, 0ffh, 0ffh, 000h, 000h                      ; 0x05f3 9a +st3 -> (27,101a) SELF-CALL RE-BIND DEBT
                                        ; (007-r3: TLINK same-segment far-call transform class - literal render per the debt convention)
        DB 083h, 0c4h, 004h, 066h, 083h, 07eh, 0f6h, 000h ; 0x05f8
        DB 074h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0600
        DB 09ah, 0ffh, 0ffh, 000h, 000h                      ; 0x0608 9a +st3 -> (27,101a) SELF-CALL RE-BIND DEBT
                                        ; (007-r3: TLINK same-segment far-call transform class - literal render per the debt convention)
        DB 083h, 0c4h, 004h                            ; 0x060d
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0610
FN0617:
@Op27_0617$qnv:                         ; = FN0617 (the SEG27C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0617
        DB 0d8h, 033h, 0c0h                            ; 0x0620
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0623 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0ffh ; 0x0628
        DB 076h, 012h, 068h, 0ffh, 0ffh, 068h, 000h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x0630; st2@0x0633 (42,0x0000) RAW/DEBT
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c1h, 0feh, 083h, 0c4h ; 0x0640; e8 -> 0x050f intra-cell
        DB 018h, 01fh, 05dh, 04dh, 0cbh                ; 0x0650
FN0655:
@Op27_0655$qnv:                         ; = FN0655 (the SEG27C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0655
        DB 0c0h                                        ; 0x0660
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0661 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0ffh, 076h, 012h ; 0x0666
        DB 068h, 0ffh, 0ffh, 068h, 004h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh ; 0x0670; st2@0x0671 (42,0x0000) RAW/DEBT
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 083h, 0feh, 083h, 0c4h, 018h, 01fh ; 0x0680; e8 -> 0x050f intra-cell
        DB 05dh, 04dh, 0cbh                            ; 0x0690
FN0693:
@Op27_0693$qnv:                         ; = FN0693 (the SEG27C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0693
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x069f 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 068h, 0ffh ; 0x06a4; st2@0x06af (42,0x0000) RAW/DEBT
        DB 0ffh, 068h, 008h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x06b0
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 045h, 0feh, 083h, 0c4h, 018h, 01fh, 05dh, 04dh ; 0x06c0; e8 -> 0x050f intra-cell
        DB 0cbh                                        ; 0x06d0
FN06d1:
@Op27_06d1$qnv:                         ; = FN06d1 (the SEG27C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x06d1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x06dd 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 068h, 0ffh, 0ffh, 068h ; 0x06e2; st2@0x06ed (42,0x0000) RAW/DEBT
        DB 00ch, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x06f0
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 007h, 0feh, 083h, 0c4h, 018h, 01fh, 05dh, 04dh, 0cbh ; 0x0700; e8 -> 0x050f intra-cell
FN070f:
@Op27_070f$qnv:                         ; = FN070f (the SEG27C wiring public)
        DB 08ch                                        ; 0x070f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0710
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x071c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 066h, 026h, 00fh, 0bfh, 007h, 066h, 089h, 046h, 0fah ; 0x0721
        DB 066h, 0ffh, 076h, 0fah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0730
        CALL    FAR PTR @Op37_0e6c$qnv                 ; 0x073a 9a +st3 -> (37,0x0e6c) EMITTED
        DB 083h                                        ; 0x073f
        DB 0c4h, 008h                                  ; 0x0740
        CALL    FAR PTR @Op37_029c$qnv                 ; 0x0742 9a +st3 -> (37,0x029c) EMITTED
        DB 00bh, 0c0h, 075h, 020h, 066h, 0ffh, 076h, 0fah, 0c4h ; 0x0747
        DB 05eh, 00ah, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h ; 0x0750
        DB 026h, 0ffh, 037h                            ; 0x0760
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x0763 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0768
        DB 04dh, 0cbh                                  ; 0x0770
FN0772:
@Op27_0772$qnv:                         ; = FN0772 (the SEG27C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0772
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x077f 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 00ah, 08bh, 07eh, 00ch, 0ffh, 076h, 008h, 0ffh ; 0x0784
        DB 076h, 006h                                  ; 0x0790
        DB 09ah, 0ffh, 0ffh, 000h, 000h                      ; 0x0792 9a +st3 -> (27,0f03) SELF-CALL RE-BIND DEBT
                                        ; (007-r3: TLINK same-segment far-call transform class - literal render per the debt convention)
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x0797
        DB 066h, 083h, 07eh, 0fah, 000h, 074h, 03eh, 0ebh, 024h, 0c4h, 05eh, 0fah, 026h, 001h, 03fh, 083h ; 0x07a0
        DB 046h, 0fah, 002h, 0ebh, 00ah, 0c4h, 05eh, 0fah, 026h, 001h, 037h, 083h, 046h, 0fah, 002h, 0c4h ; 0x07b0
        DB 05eh, 0fah, 026h, 081h, 03fh, 0ffh, 07fh, 075h, 0ech, 083h, 046h, 0fah, 002h, 0c4h, 05eh, 0fah ; 0x07c0
        DB 026h, 081h, 03fh, 0ffh, 07fh, 075h, 0d2h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x07d0
        DB 09ah, 0ffh, 0ffh, 000h, 000h                      ; 0x07dd 9a +st3 -> (27,101a) SELF-CALL RE-BIND DEBT
                                        ; (007-r3: TLINK same-segment far-call transform class - literal render per the debt convention)
        DB 083h, 0c4h, 004h, 057h, 056h, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 005h, 002h, 000h ; 0x07e2
        DB 026h, 0ffh, 077h, 002h, 050h                ; 0x07f0
        CALL    FAR PTR @Op36_0cfe$qnv                 ; 0x07f5 9a +st3 -> (36,0x0cfe) EMITTED
        DB 083h, 0c4h, 008h, 05fh, 05eh, 08dh          ; 0x07fa
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x0800
FN0806:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0806
        DB 033h, 0c0h                                  ; 0x0810
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0812 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 033h, 0c0h, 026h, 089h, 047h, 019h ; 0x0817
        DB 0c4h, 05eh, 006h, 026h, 089h, 047h, 015h, 0c4h, 05eh, 006h, 033h, 0c0h, 026h, 089h, 047h, 017h ; 0x0820
        DB 0c4h, 05eh, 006h, 026h, 089h, 047h, 013h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 012h, 000h, 01fh ; 0x0830
        DB 05dh, 04dh, 0cbh                            ; 0x0840
; EXTRN demanded: @Op1_41cb$qnv, @Op27_090a$qnv, @Op27_094e$qnv, @Op27_0d4f$qnv, @Op27_0f03$qnv, @Op27_0f4e$qnv, @Op27_101a$qnv, @Op36_0cfe$qnv, @Op37_029c$qnv, @Op37_0e6c$qnv, @Op37_103c$qnv
; DEBT rows:
;   0x0633 st2 -> (42,0x0000)
;   0x0671 st2 -> (42,0x0000)
;   0x06af st2 -> (42,0x0000)
;   0x06ed st2 -> (42,0x0000)

SEG27C  ENDS

; UA2 PROVIDER STUB (175 Ruling 3, readout 004-exe-ua2): zero-length
; FAR_DATA stub - the IN-MODULE SEGDEF whose index datum the seat rows'
; fd50 form binds (the injected fd50 restamp: ua2_fix.py / ua2_sites.json).
; TLINK absorbs a 0-B SEGDEF into its class physical (the C0WH _FARDATA
; precedent: rides ord 42's base, creates no physical, takes no ordinal)
; and renders (2,0,0,42,disp-1) = iso.  No bytes, no publics, no group.
_FARDATA SEGMENT PARA PUBLIC 'FAR_DATA'
_FARDATA ENDS
        END
