; U0000393.ASM - UNLOCK.EXE ord-38 cell [0x0000,0x0393) (915 B of 5748; seg 38 gid 0x1128, auth/unlock_launcher.cpp band).
; NEAR TWIN (measured this session): fixup tables identical (167/167); data differs at SIX per-binary immediate sites (0x07d6 0x07fb 0x082d 0x099a 0x09c9 0x1597) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 60 fns (1E-class) 5,094 B + 8 runs 654 B = 5,748 checksum-true; 167 fixups by-tgt 1:63 11:2 20:5 21:1 22:2 25:1 26:1 27:6 36:9 37:5 38:13(self) IMP:59 (COMMDLG x13 + GDI x46 import far calls); by-stype st3 163 / st2 2 / st5 2.
; zone md5 d74ca873b9e26da83c1689c25ffdf24f fixups 23 span 915 B
; DEBT CLASSES: st3 -> (1,*) CRT; IMP -> @OpIMP_<modref>$qnv debt umbrellas (COMMDLG=modref1 x13, GDI=modref3 x46; per-ord import publics mint from IMPORT.LIB at wiring); (11*)(20*)(21*)(22*)(25*)(26*)(27*)(36*)(37*) neighbor providers; (38,*) SELF = PUBLIC @Op38_<off>$qnv; st2 -> DGROUP EH rebind; st5 imm-lits.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG38C group in both EXE RSPs in target-offset order (retires the SEG38C cushion row); WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   COMBINERGN:FAR
        EXTRN   CREATERECTRGN:FAR
        EXTRN   DELETEOBJECT:FAR
        EXTRN   GETRGNBOX:FAR

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op27_0617$qnv:FAR
        EXTRN   @Op27_0655$qnv:FAR
        EXTRN   @Op27_0693$qnv:FAR
        EXTRN   @Op27_06d1$qnv:FAR
        EXTRN   @Op27_070f$qnv:FAR
        EXTRN   @Op36_0c32$qnv:FAR
        EXTRN   @Op36_0de0$qnv:FAR
        EXTRN   @Op37_0d03$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR
        EXTRN   @Op37_0e6c$qnv:FAR
        EXTRN   @OpIMP_0001$qnv:FAR
        PUBLIC  @Op38_0000$qnv
        PUBLIC  @Op38_0060$qnv
        PUBLIC  @Op38_0106$qnv

SEG38C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG38C

FN0000:
@Op38_0000$qnv:                         ; = FN0000 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 06ah, 00ah                            ; 0x0012
        CALL    FAR PTR @Op37_0d03$qnv                 ; 0x0015 9a +st3 -> (37,0x0d03) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch          ; 0x001a
        DB 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 029h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh ; 0x0020
        DB 026h, 0c7h, 007h, 00ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 0c4h, 05eh, 0fah ; 0x0030
        DB 026h, 08bh, 007h, 005h, 002h, 000h, 026h, 0ffh, 077h, 002h, 050h ; 0x0040
        CALL    FAR PTR @Op36_0c32$qnv                 ; 0x004b 9a +st3 -> (36,0x0c32) EMITTED
        DB 083h, 0c4h, 00ch, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0050
FN0060:
@Op38_0060$qnv:                         ; = FN0060 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0060
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x006d 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 081h, 03fh, 0ffh, 07fh, 075h, 01ch, 0c4h, 05eh ; 0x0071
        DB 006h, 026h, 0c4h, 01fh, 026h, 083h, 07fh, 00ah, 000h, 074h, 00fh, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0080
        DB 01fh, 026h, 0ffh, 077h, 00ah                ; 0x0090
        CALL    FAR PTR DELETEOBJECT              ; 0x0096 9a +st3 -> GDI.69 DELETEOBJECT
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x009a
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x00a0 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x00a5
FN00ac:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x00ac
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x00b0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00b9 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h                            ; 0x00bd
        DB 026h, 0c4h, 01fh, 026h, 081h, 03fh, 0ffh, 07fh, 075h, 01ch, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh ; 0x00c0
        DB 026h, 083h, 07fh, 00ah, 000h, 074h, 00fh, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 077h ; 0x00d0
        DB 00ah                                        ; 0x00e0
        CALL    FAR PTR DELETEOBJECT              ; 0x00e2 9a +st3 -> GDI.69 DELETEOBJECT
        DB 066h, 06ah, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x00e6
        CALL    FAR PTR @Op37_0e6c$qnv                 ; 0x00ef 9a +st3 -> (37,0x0e6c) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0c7h, 007h ; 0x00f4
        DB 00ah, 000h, 01fh, 05dh, 04dh, 0cbh          ; 0x0100
FN0106:
@Op38_0106$qnv:                         ; = FN0106 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0106
        DB 0b8h, 00ah, 000h                            ; 0x0110
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0114 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 00ah, 056h, 016h, 08dh, 046h ; 0x0118
        DB 0f6h, 050h                                  ; 0x0120
        CALL    FAR PTR GETRGNBOX                 ; 0x0123 9a +st3 -> GDI.134 GETRGNBOX
        DB 089h, 046h, 0f4h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh ; 0x0127
        DB 08bh, 046h, 0f6h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 08bh, 046h, 0fah ; 0x0130
        DB 026h, 089h, 047h, 008h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 08bh, 046h, 0f8h, 026h, 089h, 047h ; 0x0140
        DB 002h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 08bh, 046h, 0fch, 026h, 089h, 047h, 006h, 083h, 07eh ; 0x0150
        DB 0f4h, 003h, 075h, 028h, 066h, 06ah, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0160
        CALL    FAR PTR @Op37_0e6c$qnv                 ; 0x016d 9a +st3 -> (37,0x0e6c) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 089h, 077h, 00ah, 0c4h ; 0x0172
        DB 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0c7h, 007h, 0ffh, 07fh, 0ebh, 013h, 0ffh, 076h, 008h, 0ffh ; 0x0180
        DB 076h, 006h, 00eh, 0e8h, 016h, 0ffh, 083h, 0c4h, 004h, 056h ; 0x0190; e8 -> 0x00ac intra-cell
        CALL    FAR PTR DELETEOBJECT              ; 0x019b 9a +st3 -> GDI.69 DELETEOBJECT
        DB 05eh                                        ; 0x019f
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x01a0
FN01a7:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x01a7
        DB 0d8h, 0b8h, 020h, 00ch                      ; 0x01b0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01b5 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 076h, 012h, 0c4h, 05eh    ; 0x01b9
        DB 006h, 026h, 0c4h, 01fh, 026h, 081h, 03fh, 0ffh, 07fh, 00fh, 084h, 0dah, 000h, 0c4h, 05eh, 00ah ; 0x01c0
        DB 026h, 0c4h, 01fh, 026h, 081h, 03fh, 0ffh, 07fh, 00fh, 084h, 0cbh, 000h, 08bh, 0deh, 04bh, 083h ; 0x01d0
        DB 0fbh, 004h, 00fh, 087h, 0beh, 000h, 003h, 0dbh, 02eh, 0ffh, 0a7h, 089h, 003h, 0ffh, 076h, 010h ; 0x01e0
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x01f0
        CALL    FAR PTR @Op27_070f$qnv                 ; 0x01f9 9a +st3 -> (27,0x070f) EMITTED
        DB 083h, 0c4h                                  ; 0x01fe
        DB 008h, 0e9h, 0a0h, 000h, 066h, 068h, 00ch, 006h, 000h, 000h, 016h, 08dh, 086h, 0deh, 0f3h, 050h ; 0x0200
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x0210
        DB 076h, 006h                                  ; 0x0220
        CALL    FAR PTR @Op27_0693$qnv                 ; 0x0222 9a +st3 -> (27,0x0693) EMITTED
        DB 083h, 0c4h, 014h, 0ebh, 078h, 066h, 068h, 00ch, 006h ; 0x0227
        DB 000h, 000h, 016h, 08dh, 086h, 0deh, 0f3h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x0230
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0240
        CALL    FAR PTR @Op27_0617$qnv                 ; 0x024a 9a +st3 -> (27,0x0617) EMITTED
        DB 083h                                        ; 0x024f
        DB 0c4h, 014h, 0ebh, 050h, 066h, 068h, 00ch, 006h, 000h, 000h, 016h, 08dh, 086h, 0deh, 0f3h, 050h ; 0x0250
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x0260
        DB 076h, 006h                                  ; 0x0270
        CALL    FAR PTR @Op27_0655$qnv                 ; 0x0272 9a +st3 -> (27,0x0655) EMITTED
        DB 083h, 0c4h, 014h, 0ebh, 028h, 066h, 068h, 00ch, 006h ; 0x0277
        DB 000h, 000h, 016h, 08dh, 086h, 0deh, 0f3h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x0280
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0290
        CALL    FAR PTR @Op27_06d1$qnv                 ; 0x029a 9a +st3 -> (27,0x06d1) EMITTED
        DB 083h                                        ; 0x029f
        DB 0c4h, 014h, 0ebh, 000h, 0e9h, 0cfh, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 081h, 03fh ; 0x02a0
        DB 0ffh, 07fh, 075h, 049h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 081h, 03fh, 0ffh, 07fh, 075h ; 0x02b0
        DB 03ch, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h ; 0x02c0
        CALL    FAR PTR CREATERECTRGN             ; 0x02ca 9a +st3 -> GDI.64 CREATERECTRGN
        DB 08bh, 0f8h                                  ; 0x02ce
        DB 057h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 077h, 00ah, 0c4h, 05eh, 00ah, 026h, 0c4h ; 0x02d0
        DB 01fh, 026h, 0ffh, 077h, 00ah, 056h          ; 0x02e0
        CALL    FAR PTR COMBINERGN                ; 0x02e7 9a +st3 -> GDI.47 COMBINERGN
        DB 057h, 0ffh, 076h, 010h, 0ffh                ; 0x02eb
        DB 076h, 00eh, 00eh, 0e8h, 010h, 0feh, 083h, 0c4h, 006h, 0ebh, 07bh, 0ebh, 079h, 0ffh, 076h, 010h ; 0x02f0; e8 -> 0x0106 intra-cell
        DB 0ffh, 076h, 00eh, 00eh, 0e8h, 0a5h, 0fdh, 083h, 0c4h, 004h, 08bh, 0deh, 04bh, 083h, 0fbh, 004h ; 0x0300; e8 -> 0x00ac intra-cell
        DB 077h, 051h, 003h, 0dbh, 02eh, 0ffh, 0a7h, 07fh, 003h, 08dh, 046h, 0f6h, 016h, 050h, 0c4h, 05eh ; 0x0310
        DB 006h, 026h, 08bh, 007h, 005h, 002h, 000h, 026h, 0ffh, 077h, 002h, 050h, 0b9h, 008h, 000h ; 0x0320
        CALL    FAR PTR @Op1_480f$qnv             ; 0x0330 9a +st3 -> (1,0x480f) X2942
        DB 0ebh, 02dh, 0ebh, 000h, 016h, 08dh, 046h, 0f6h, 050h, 0c4h, 05eh, 006h ; 0x0334
        DB 026h, 08bh, 007h, 005h, 002h, 000h, 026h, 0ffh, 077h, 002h, 050h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x0340
        DB 007h, 005h, 002h, 000h, 026h, 0ffh, 077h, 002h, 050h ; 0x0350
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x0359 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h                                  ; 0x035e
        DB 00ch, 0ebh, 000h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 090h, 00eh ; 0x0360
        DB 0e8h, 0bfh, 000h, 083h, 0c4h, 008h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 036h ; 0x0370; e8 -> 0x0432 cross-cell
        DB 003h, 038h, 003h, 019h, 003h, 019h, 003h, 019h, 003h, 054h, 002h, 07ch, 002h, 02ch, 002h, 004h ; 0x0380
        DB 002h, 0edh, 001h                            ; 0x0390
; EXTRN demanded: @Op1_41cb$qnv, @Op1_480f$qnv, @Op27_0617$qnv, @Op27_0655$qnv, @Op27_0693$qnv, @Op27_06d1$qnv, @Op27_070f$qnv, @Op36_0c32$qnv, @Op36_0de0$qnv, @Op37_0d03$qnv, @Op37_0ddd$qnv, @Op37_0e6c$qnv, @OpIMP_0001$qnv

SEG38C  ENDS
        END
