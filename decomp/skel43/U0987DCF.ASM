; U0987DCF.ASM - UNLOCK.EXE ord-38 cell [0x0987,0x0dcf) (1096 B of 5748; seg 38 gid 0x1128, auth/unlock_launcher.cpp band).
; NEAR TWIN (measured this session): fixup tables identical (167/167); data differs at SIX per-binary immediate sites (0x07d6 0x07fb 0x082d 0x099a 0x09c9 0x1597) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 60 fns (1E-class) 5,094 B + 8 runs 654 B = 5,748 checksum-true; 167 fixups by-tgt 1:63 11:2 20:5 21:1 22:2 25:1 26:1 27:6 36:9 37:5 38:13(self) IMP:59 (COMMDLG x13 + GDI x46 import far calls); by-stype st3 163 / st2 2 / st5 2.
; twin-delta sites 0x99a/0x9c9 INSIDE.
; zone md5 186ed71f150b151faeb6fef1c4c8248a fixups 17 span 1096 B
; DEBT CLASSES: st3 -> (1,*) CRT; IMP -> @OpIMP_<modref>$qnv debt umbrellas (COMMDLG=modref1 x13, GDI=modref3 x46; per-ord import publics mint from IMPORT.LIB at wiring); (11*)(20*)(21*)(22*)(25*)(26*)(27*)(36*)(37*) neighbor providers; (38,*) SELF = PUBLIC @Op38_<off>$qnv; st2 -> DGROUP EH rebind; st5 imm-lits.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG38C group in both EXE RSPs in target-offset order (retires the SEG38C cushion row); BYTE SEGDEF, odd-start law.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   CREATEWINDOW:FAR

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op21_1a82$qnv:FAR
        EXTRN   @Op22_054e$qnv:FAR
        EXTRN   @Op38_0f1d$qnv:FAR
        EXTRN   @Op38_0fbb$qnv:FAR
        EXTRN   @Op38_0ffa$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR
        PUBLIC  @Op38_09da$qnv
        PUBLIC  @Op38_0c33$qnv
        PUBLIC  @Op38_0d24$qnv

SEG38C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG38C

FN0987:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0987
        DB 0d8h, 033h, 0c0h                            ; 0x0990
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000d 9a +st3 -> (1,0x41cb) X2942
        DB 01eh, 068h, 030h, 034h, 01eh, 068h, 044h, 034h ; 0x0998
        DB 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 008h, 0c4h, 05eh, 006h, 026h, 0ffh, 037h, 0c4h, 05eh ; 0x09a0
        DB 006h, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 004h, 0c4h, 05eh, 006h, 026h ; 0x09b0
        DB 0ffh, 077h, 006h, 06ah, 000h, 06ah, 000h, 0ffh, 036h, 02eh, 034h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x09c0
        DB 00ah                                        ; 0x09d0
        CALL    FAR PTR CREATEWINDOW              ; 0x004b 9a +st3 -> USER.41 CREATEWINDOW
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x09d6
FN09da:
@Op38_09da$qnv:                         ; = FN09da (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x09da
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h    ; 0x09e0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0061 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 006h                      ; 0x09ec
        DB 0c4h, 05eh, 008h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 089h ; 0x09f0
        DB 077h, 005h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 056h ; 0x0a00
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x0083 9a +st3 -> (38,0x0f1d) X2942 (BandDrift43-117: was CALL FAR PTR @Op38_0f1d$qnv; iso placeholder + st2_sites.json loc3 row)
                                        ; (TASM smart-form class 007-r2: intra-file far call rendered push-cs/call-near by TASM; literal render per the debt convention)
        DB 083h, 0c4h                                  ; 0x0a0e
        DB 006h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0a10
FN0a19:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0a19
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0a20
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x009f 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 066h, 026h, 0c7h          ; 0x0a2a
        DB 047h, 008h, 000h, 000h, 0cfh, 000h, 0c4h, 05eh, 006h, 0b8h, 000h, 080h, 026h, 089h, 047h, 006h ; 0x0a30
        DB 0c4h, 05eh, 006h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 002h, 0c4h, 05eh ; 0x0a40
        DB 006h, 026h, 089h, 007h, 01fh, 05dh, 04dh, 0cbh ; 0x0a50
FN0a58:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0a58
        DB 08eh, 0d8h, 0b8h, 008h, 000h                ; 0x0a60
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00df 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 010h, 0c4h, 05eh          ; 0x0a6a
        DB 006h, 066h, 026h, 0c7h, 047h, 008h, 000h, 000h, 0c4h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 081h ; 0x0a70
        DB 04fh, 008h, 000h, 000h, 000h, 002h, 083h, 07eh, 012h, 000h, 074h, 00ch, 0c4h, 05eh, 006h, 066h ; 0x0a80
        DB 026h, 081h, 04fh, 008h, 000h, 000h, 008h, 000h, 080h, 07eh, 00eh, 000h, 074h, 00ch, 0c4h, 05eh ; 0x0a90
        DB 006h, 066h, 026h, 081h, 04fh, 008h, 000h, 000h, 000h, 010h, 08bh, 0deh, 083h, 0fbh, 00ch, 077h ; 0x0aa0
        DB 007h, 003h, 0dbh, 02eh, 0ffh, 0a7h, 0d6h, 00bh, 0c4h, 05eh, 006h, 066h, 026h, 081h, 067h, 008h ; 0x0ab0
        DB 0ffh, 0ffh, 0fbh, 0ffh, 0ebh, 079h, 0ebh, 077h, 0c4h, 05eh, 006h, 066h, 026h, 081h, 04fh, 008h ; 0x0ac0
        DB 000h, 000h, 003h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 081h, 067h, 008h, 0ffh, 0ffh, 0fbh, 0ffh ; 0x0ad0
        DB 0ebh, 05dh, 0c4h, 05eh, 006h, 066h, 026h, 081h, 04fh, 008h, 000h, 000h, 003h, 000h, 0ebh, 04fh ; 0x0ae0
        DB 083h, 0feh, 002h, 075h, 008h, 066h, 0b8h, 000h, 000h, 080h, 000h, 0ebh, 006h, 066h, 0b8h, 000h ; 0x0af0
        DB 000h, 040h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 009h, 047h, 008h, 0c4h, 05eh, 006h, 066h, 026h ; 0x0b00
        DB 081h, 04fh, 008h, 000h, 000h, 000h, 080h, 0c4h, 05eh, 006h, 066h, 026h, 081h, 067h, 008h, 0ffh ; 0x0b10
        DB 0ffh, 033h, 0ffh, 0ebh, 01ah, 0c4h, 05eh, 006h, 066h, 026h, 081h, 04fh, 008h, 000h, 000h, 040h ; 0x0b20
        DB 000h, 0c4h, 05eh, 006h, 066h, 026h, 081h, 067h, 008h, 0ffh, 0ffh, 0fbh, 0ffh, 0ebh, 000h, 0c4h ; 0x0b30
        DB 05eh, 006h, 066h, 026h, 0f7h, 047h, 008h, 000h, 000h, 001h, 000h, 074h, 00ch, 0c4h, 05eh, 006h ; 0x0b40
        DB 066h, 026h, 081h, 04fh, 008h, 000h, 000h, 004h, 000h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 006h ; 0x0b50
        DB 0c4h, 05eh, 00ah, 026h, 02bh, 047h, 002h, 03dh, 03ch, 000h, 07dh, 00ch, 0c4h, 05eh, 006h, 066h ; 0x0b60
        DB 026h, 081h, 067h, 008h, 0ffh, 0ffh, 0f4h, 0ffh, 08dh, 046h, 0f6h, 016h, 050h, 0ffh, 076h, 00ch ; 0x0b70
        DB 0ffh, 076h, 00ah, 0b9h, 008h, 000h          ; 0x0b80
        CALL    FAR PTR @Op1_480f$qnv             ; 0x0200 9a +st3 -> (1,0x480f) X2942
        DB 016h, 08dh, 046h, 0f6h, 050h                ; 0x0b8b
        DB 06ah, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 008h, 00eh, 0e8h, 0a3h, 0fch, 083h, 0c4h ; 0x0b90; e8 -> 0x0841 cross-cell
        DB 00ah, 0c4h, 05eh, 006h, 08bh, 046h, 0f8h, 026h, 089h, 007h, 0c4h, 05eh, 006h, 08bh, 046h, 0f6h ; 0x0ba0
        DB 026h, 089h, 047h, 002h, 0c4h, 05eh, 006h, 08bh, 046h, 0fch, 02bh, 046h, 0f8h, 026h, 089h, 047h ; 0x0bb0
        DB 004h, 0c4h, 05eh, 006h, 08bh, 046h, 0fah, 02bh, 046h, 0f6h, 026h, 089h, 047h, 006h, 05eh, 08dh ; 0x0bc0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c6h, 00ah, 0f0h, 00ah, 0f0h, 00ah, 0f0h, 00ah, 0b8h, 00ah ; 0x0bd0
        DB 025h, 00bh, 0b8h, 00ah, 0b8h, 00ah, 0e2h, 00ah, 0b8h, 00ah, 0b8h, 00ah, 0b8h, 00ah, 0c8h, 00ah ; 0x0be0
FN0bf0:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0bf0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0276 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 01ch, 08ah, 046h, 01ah, 050h, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 0ffh, 076h ; 0x0c01
        DB 014h, 08ah, 046h, 012h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x0c10
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h    ; 0x0c20
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x02a1 9a +st3 -> (38,0x0c33) X2942 (BandDrift43-117: was CALL FAR PTR @Op38_0c33$qnv; iso placeholder + st2_sites.json loc3 row)
                                        ; (TASM smart-form class 007-r2: intra-file far call rendered push-cs/call-near by TASM; literal render per the debt convention)
        DB 083h, 0c4h, 018h, 01fh                      ; 0x0c2c
        DB 05dh, 04dh, 0cbh                            ; 0x0c30
FN0c33:
@Op38_0c33$qnv:                         ; = FN0c33 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; 0x0c33
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02ba 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 06ah, 00bh                            ; 0x0c45
        CALL    FAR PTR @Op22_054e$qnv                 ; 0x0c48 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x0c4d
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 00fh, 084h, 08ch, 000h, 066h ; 0x0c50
        DB 083h, 07eh, 00ah, 000h, 074h, 021h, 08ah, 046h, 01ah, 0b4h, 000h, 050h, 0ffh, 076h, 014h, 08ah ; 0x0c60
        DB 046h, 012h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h, 00eh, 0e8h ; 0x0c70; e8 -> 0x0a58 intra-cell
        DB 0d6h, 0fdh, 083h, 0c4h, 00eh, 0ebh, 00ch, 016h, 08dh, 046h, 0eeh, 050h, 00eh, 0e8h, 089h, 0fdh ; 0x0c80; e8 -> 0x0a19 intra-cell
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0fah, 066h, 026h, 0c7h, 047h, 007h, 000h, 000h, 000h, 000h, 0c4h ; 0x0c90
        DB 05eh, 0fah, 08ah, 046h, 012h, 026h, 088h, 047h, 004h, 066h, 00fh, 0bfh, 046h, 01ch, 066h, 050h ; 0x0ca0
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah          ; 0x0cb0
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x0330 9a +st3 -> (38,0x0fbb) X2942 (BandDrift43-117: was CALL FAR PTR @Op38_0fbb$qnv; iso placeholder + st2_sites.json loc3 row)
                                        ; (TASM smart-form class 007-r2: intra-file far call rendered push-cs/call-near by TASM; literal render per the debt convention)
        DB 083h, 0c4h, 008h, 0ffh, 076h                ; 0x0cbb
        DB 0fch, 0ffh, 076h, 0fah, 016h, 08dh, 046h, 0eeh, 050h, 00eh, 0e8h, 0bah, 0fch, 083h, 0c4h, 008h ; 0x0cc0; e8 -> 0x0987 intra-cell
        DB 066h, 083h, 07eh, 00eh, 000h, 074h, 014h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 0fch ; 0x0cd0
        DB 0ffh, 076h, 0fah                            ; 0x0ce0
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x035d 9a +st3 -> (38,0x0ffa) X2942 (BandDrift43-117: was CALL FAR PTR @Op38_0ffa$qnv; iso placeholder + st2_sites.json loc3 row)
                                        ; (TASM smart-form class 007-r2: intra-file far call rendered push-cs/call-near by TASM; literal render per the debt convention)
        DB 083h, 0c4h, 008h, 08bh, 056h, 0fch, 08bh, 046h ; 0x0ce8
        DB 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0cf0
FN0cf8:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0cf8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0d00
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x037e 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh    ; 0x0d09
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0d10
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x0392 9a +st3 -> (38,0x0d24) X2942 (BandDrift43-117: was CALL FAR PTR @Op38_0d24$qnv; iso placeholder + st2_sites.json loc3 row)
                                        ; (TASM smart-form class 007-r2: intra-file far call rendered push-cs/call-near by TASM; literal render per the debt convention)
        DB 083h, 0c4h, 00ah                            ; 0x0d1d
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0d20
FN0d24:
@Op38_0d24$qnv:                         ; = FN0d24 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x0d24
        DB 000h                                        ; 0x0d30
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03ab 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 066h, 068h, 057h, 049h, 04eh, 044h ; 0x0d36
        CALL    FAR PTR @Op21_1a82$qnv                 ; 0x0d3f 9a +st3 -> (21,0x1a82) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh ; 0x0d44
        DB 0fah, 000h, 074h, 05eh, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 077h, 00eh, 0c4h, 05eh ; 0x0d50
        DB 0fah, 026h, 0c4h, 01fh, 026h, 08ah, 047h, 00ch, 050h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0c4h ; 0x0d60
        DB 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 077h, 008h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h ; 0x0d70
        DB 08ah, 047h, 00ah, 050h, 0c4h, 05eh, 0fah, 026h, 08bh, 007h, 005h, 012h, 000h, 026h, 0ffh, 077h ; 0x0d80
        DB 002h, 050h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 0ffh, 076h, 00ah, 0ffh ; 0x0d90
        DB 076h, 008h, 00eh, 0e8h, 08dh, 0feh, 083h, 0c4h, 018h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0da0; e8 -> 0x0c33 intra-cell
        DB 0ebh, 016h, 06ah, 000h, 06ah, 001h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 06ah, 000h, 06ah, 001h ; 0x0db0
        DB 066h, 06ah, 000h, 066h, 06ah, 000h, 0ebh, 0d4h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0dc0
; EXTRN demanded: @Op1_41cb$qnv, @Op1_480f$qnv, @Op21_1a82$qnv, @Op22_054e$qnv, @Op38_0c33$qnv, @Op38_0d24$qnv, @Op38_0f1d$qnv, @Op38_0fbb$qnv, @Op38_0ffa$qnv, @OpIMP_0003$qnv

SEG38C  ENDS
        END
