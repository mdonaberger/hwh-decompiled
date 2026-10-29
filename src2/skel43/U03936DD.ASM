; U03936DD.ASM - UNLOCK.EXE ord-38 cell [0x0393,0x06dd) (842 B of 5748; seg 38 gid 0x1128, auth/unlock_launcher.cpp band).
; NEAR TWIN (measured this session): fixup tables identical (167/167); data differs at SIX per-binary immediate sites (0x07d6 0x07fb 0x082d 0x099a 0x09c9 0x1597) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 60 fns (1E-class) 5,094 B + 8 runs 654 B = 5,748 checksum-true; 167 fixups by-tgt 1:63 11:2 20:5 21:1 22:2 25:1 26:1 27:6 36:9 37:5 38:13(self) IMP:59 (COMMDLG x13 + GDI x46 import far calls); by-stype st3 163 / st2 2 / st5 2.
; zone md5 91655c3b912bd6b10ce0b7524a7d46ac fixups 28 span 842 B
; DEBT CLASSES: st3 -> (1,*) CRT; IMP -> @OpIMP_<modref>$qnv debt umbrellas (COMMDLG=modref1 x13, GDI=modref3 x46; per-ord import publics mint from IMPORT.LIB at wiring); (11*)(20*)(21*)(22*)(25*)(26*)(27*)(36*)(37*) neighbor providers; (38,*) SELF = PUBLIC @Op38_<off>$qnv; st2 -> DGROUP EH rebind; st5 imm-lits.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG38C group in both EXE RSPs in target-offset order (retires the SEG38C cushion row); BYTE SEGDEF, odd-start law.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   OFFSETRGN:FAR
        EXTRN   PTINREGION:FAR
        EXTRN   RECTINREGION:FAR

        EXTRN   @Op11_1b2c$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op27_0772$qnv:FAR
        EXTRN   @Op36_0c32$qnv:FAR
        EXTRN   @Op36_0cfe$qnv:FAR
        EXTRN   @Op36_0de0$qnv:FAR
        EXTRN   @Op36_0f10$qnv:FAR
        EXTRN   @OpIMP_0001$qnv:FAR
        EXTRN   @Op38_0000$qnv:FAR
        PUBLIC  @Op38_0393$qnv
        PUBLIC  @Op38_0594$qnv
        PUBLIC  @Op38_0620$qnv
        PUBLIC  @Op38_0432$qnv
        PUBLIC  @Op38_0470$qnv
        PUBLIC  @Op38_04d4$qnv
        PUBLIC  @Op38_0504$qnv
        PUBLIC  @Op38_0534$qnv
        PUBLIC  @Op38_0652$qnv
        PUBLIC  @Op38_05bb$qnv

SEG38C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG38C

FN0393:
@Op38_0393$qnv:                         ; = FN0393 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0393
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000d 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 005h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x03a4
        DB 076h, 006h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0ebh, 0fdh, 083h, 0c4h, 00eh, 01fh ; 0x03b0; e8 -> 0x01a7 cross-cell
        DB 05dh, 04dh, 0cbh                            ; 0x03c0
FN03c3:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x03c3
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x003d 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh ; 0x03d4
        DB 076h, 006h, 090h, 00eh, 0e8h, 007h, 000h, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x03e0; e8 -> 0x03ee intra-cell
FN03ee:
        DB 08ch, 0d0h                                  ; 0x03ee
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x03f0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0068 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh                                        ; 0x03ff
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0a3h, 0fch, 083h, 0c4h, 004h, 0ffh, 076h, 010h, 0ffh ; 0x0400; e8 -> 0x00ac cross-cell
        DB 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 005h, 002h ; 0x0410
        DB 000h, 026h, 0ffh, 077h, 002h, 050h          ; 0x0420
        CALL    FAR PTR @Op36_0c32$qnv                 ; 0x0426 9a +st3 -> (36,0x0c32) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh                ; 0x042b
        DB 04dh, 0cbh                                  ; 0x0430
FN0432:
@Op38_0432$qnv:                         ; = FN0432 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0432
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00ac 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 05fh, 0fch, 083h, 0c4h, 004h ; 0x0443; e8 -> 0x00ac cross-cell
        DB 0c4h, 05eh, 006h, 026h, 08bh, 007h, 005h, 002h, 000h, 026h, 0ffh, 077h, 002h, 050h, 0ffh, 076h ; 0x0450
        DB 00ch, 0ffh, 076h, 00ah, 0b9h, 008h, 000h    ; 0x0460
        CALL    FAR PTR @Op1_480f$qnv             ; 0x00d5 9a +st3 -> (1,0x480f) X2942
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x046c
FN0470:
@Op38_0470$qnv:                         ; = FN0470 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0470
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00ea 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 076h, 00ah, 08bh, 07eh, 00ch, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h ; 0x0481
        DB 081h, 03fh, 0ffh, 07fh, 075h, 028h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 077h, 00ah ; 0x0490
        DB 056h, 057h                                  ; 0x04a0
        CALL    FAR PTR OFFSETRGN                 ; 0x0110 9a +st3 -> GDI.101 OFFSETRGN
        DB 057h, 056h, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 005h ; 0x04a7
        DB 002h, 000h, 026h, 0ffh, 077h, 002h, 050h    ; 0x04b0
        CALL    FAR PTR @Op36_0cfe$qnv                 ; 0x04b7 9a +st3 -> (36,0x0cfe) EMITTED
        DB 0ebh, 00dh, 057h, 056h                      ; 0x04bc
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x04c0
        CALL    FAR PTR @Op27_0772$qnv                 ; 0x04c6 9a +st3 -> (27,0x0772) EMITTED
        DB 083h, 0c4h, 008h, 05fh, 05eh                ; 0x04cb
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x04d0
FN04d4:
@Op38_04d4$qnv:                         ; = FN04d4 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x04d4
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x014e 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 001h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x04e5
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0aah, 0fch, 083h, 0c4h, 00eh ; 0x04f0; e8 -> 0x01a7 cross-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0500
FN0504:
@Op38_0504$qnv:                         ; = FN0504 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0504
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x017e 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 002h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x0515
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 07ah, 0fch, 083h, 0c4h, 00eh ; 0x0520; e8 -> 0x01a7 cross-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0530
FN0534:
@Op38_0534$qnv:                         ; = FN0534 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0534
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01ae 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 004h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x0545
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 04ah, 0fch, 083h, 0c4h, 00eh ; 0x0550; e8 -> 0x01a7 cross-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0560
FN0564:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0564
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01de 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 003h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x0575
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 01ah, 0fch, 083h, 0c4h, 00eh ; 0x0580; e8 -> 0x01a7 cross-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0590
@Op38_0594$qnv:                         ; = the X2942 provider mint (seg 38 offset 0x0594)
FN0594:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0594
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x020e 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h ; 0x05a5
        CALL    FAR PTR @Op36_0f10$qnv                 ; 0x05af 9a +st3 -> (36,0x0f10) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x05b4
FN05bb:
@Op38_05bb$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x05bb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 004h ; 0x05c0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0236 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 00ah                            ; 0x05cd
        DB 026h, 0c4h, 01fh, 026h, 081h, 03fh, 0ffh, 07fh, 075h, 01eh, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh ; 0x05d0
        DB 026h, 0ffh, 077h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x05e0
        CALL    FAR PTR PTINREGION                ; 0x0258 9a +st3 -> GDI.161 PTINREGION
        DB 08dh                                        ; 0x05ef
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ebh, 021h, 068h, 004h, 002h, 016h, 08dh, 086h, 0f6h, 0fbh ; 0x05f0
        DB 050h, 066h, 0ffh, 076h, 006h, 068h     ; 0x0600
        DB      0ffh, 0ffh              ; 0x0273 +st2 -> (38,0x0000) X2942 (BandDrift43-117: was DW OFFSET @Op38_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 068h                                   ; 0x0608
        DW      SEG     @Op38_0594$qnv            ; 0x0276 +st5 -> (38,0x0594) X2942
        DB 0ffh, 076h, 00ch, 0ffh, 076h           ; 0x060b
        DB 00ah                                        ; 0x0610
        CALL    FAR PTR @Op11_1b2c$qnv                 ; 0x0611 9a +st3 -> (11,0x1b2c) EMITTED
        DB 083h, 0c4h, 012h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0616
@Op38_0620$qnv:                         ; = the X2942 provider mint (seg 38 offset 0x0620)
FN0620:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0620
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x029b 9a +st3 -> (1,0x41cb) X2942
        DB 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x0632
        DB 0ffh, 076h, 006h                            ; 0x0640
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x0643 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h, 00ch, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0648
        DB 04dh, 0cbh                                  ; 0x0650
FN0652:
@Op38_0652$qnv:                         ; = FN0652 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 004h ; 0x0652
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02cd 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 081h, 03fh, 0ffh, 07fh, 075h ; 0x0664
        DB 044h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 002h, 089h, 046h, 0f6h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x0670
        DB 047h, 006h, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 089h, 046h, 0f8h, 0c4h, 05eh ; 0x0680
        DB 006h, 026h, 08bh, 047h, 004h, 089h, 046h, 0fch, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x0690
        DB 077h, 00ah, 016h, 08dh, 046h, 0f6h, 050h    ; 0x06a0
        CALL    FAR PTR RECTINREGION              ; 0x0315 9a +st3 -> GDI.181 RECTINREGION
        DB 08dh, 066h, 0feh, 01fh                      ; 0x06ac
        DB 05dh, 04dh, 0cbh, 0ebh, 021h, 068h, 004h, 002h, 016h, 08dh, 086h, 0eeh, 0fbh, 050h, 066h, 0ffh ; 0x06b0
        DB 076h, 006h, 068h                       ; 0x06c0
        DB      0ffh, 0ffh              ; 0x0330 +st2 -> (38,0x0000) X2942 (BandDrift43-117: was DW OFFSET @Op38_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 068h                                   ; 0x06c5
        DW      SEG     @Op38_0620$qnv            ; 0x0333 +st5 -> (38,0x0620) X2942
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah     ; 0x06c8
        CALL    FAR PTR @Op11_1b2c$qnv                 ; 0x06ce 9a +st3 -> (11,0x1b2c) EMITTED
        DB 083h, 0c4h, 012h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x06d3
; EXTRN demanded: @Op11_1b2c$qnv, @Op1_41cb$qnv, @Op1_480f$qnv, @Op27_0772$qnv, @Op36_0c32$qnv, @Op36_0cfe$qnv, @Op36_0de0$qnv, @Op36_0f10$qnv, @OpIMP_0001$qnv
; DEBT rows:
;   0x0606 st2 -> (38,0x0000)
;   0x0609 st5 -> (38,0x0594)
;   0x06c3 st2 -> (38,0x0000)
;   0x06c6 st5 -> (38,0x0620)

SEG38C  ENDS
        END
