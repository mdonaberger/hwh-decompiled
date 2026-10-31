; UDCF123C.ASM - UNLOCK.EXE ord-38 cell [0x0dcf,0x123c) (1133 B of 5748; seg 38 gid 0x1128, auth/unlock_launcher.cpp band).
; NEAR TWIN (measured this session): fixup tables identical (167/167); data differs at SIX per-binary immediate sites (0x07d6 0x07fb 0x082d 0x099a 0x09c9 0x1597) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 60 fns (1E-class) 5,094 B + 8 runs 654 B = 5,748 checksum-true; 167 fixups by-tgt 1:63 11:2 20:5 21:1 22:2 25:1 26:1 27:6 36:9 37:5 38:13(self) IMP:59 (COMMDLG x13 + GDI x46 import far calls); by-stype st3 163 / st2 2 / st5 2.
; zone md5 ca701971b3d9c3f34342858dab3782f8 fixups 39 span 1133 B
; DEBT CLASSES: st3 -> (1,*) CRT; IMP -> @OpIMP_<modref>$qnv debt umbrellas (COMMDLG=modref1 x13, GDI=modref3 x46; per-ord import publics mint from IMPORT.LIB at wiring); (11*)(20*)(21*)(22*)(25*)(26*)(27*)(36*)(37*) neighbor providers; (38,*) SELF = PUBLIC @Op38_<off>$qnv; st2 -> DGROUP EH rebind; st5 imm-lits.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG38C group in both EXE RSPs in target-offset order (retires the SEG38C cushion row); BYTE SEGDEF, odd-start law.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   DESTROYWINDOW:FAR
        EXTRN   GETWINDOWLONG:FAR
        EXTRN   SETWINDOWLONG:FAR
        EXTRN   SETWINDOWPOS:FAR
        EXTRN   SETWINDOWTEXT:FAR
        EXTRN   SHOWWINDOW:FAR

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_0be7$qnv:FAR
        EXTRN   @Op20_0c5b$qnv:FAR
        EXTRN   @Op25_0e35$qnv:FAR
        EXTRN   @Op26_01b8$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR
        PUBLIC  @Op38_0e85$qnv
        PUBLIC  @Op38_0eb2$qnv
        PUBLIC  @Op38_0f01$qnv
        PUBLIC  @Op38_0f1d$qnv
        PUBLIC  @Op38_0f40$qnv
        PUBLIC  @Op38_0f5f$qnv
        PUBLIC  @Op38_0f9b$qnv
        PUBLIC  @Op38_0fbb$qnv
        PUBLIC  @Op38_0ffa$qnv
        PUBLIC  @Op38_1050$qnv
        PUBLIC  @Op38_107b$qnv
        PUBLIC  @Op38_10a6$qnv
        PUBLIC  @Op38_0fdb$qnv

SEG38C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG38C

FN0dcf:
        DB 08ch                                        ; 0x0dcf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0dd0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 00ah, 066h, 083h, 07eh, 006h, 000h, 074h, 052h, 0c4h, 05eh, 006h, 026h ; 0x0de1
        DB 0c7h, 047h, 005h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 007h, 066h, 089h, 046h ; 0x0df0
        DB 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 028h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 007h ; 0x0e00
        DB 000h, 000h, 000h, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0e10
        CALL    FAR PTR @Op20_0c5b$qnv                 ; 0x0e1a 9a +st3 -> (20,0x0c5b) EMITTED
        DB 083h                                        ; 0x0e1f
        DB 0c4h, 004h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0e20
        CALL    FAR PTR @Op20_0be7$qnv                 ; 0x0e28 9a +st3 -> (20,0x0be7) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x0e2d
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x0e30
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x0e36 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0f6h                ; 0x0e3b
        DB 074h, 012h, 066h, 06ah, 000h, 056h          ; 0x0e40
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x0078 9a +st3 -> (38,0x0f1d) X2942 (BandDrift43-117: was CALL FAR PTR @Op38_0f1d$qnv; iso placeholder + st2_sites.json loc3 row)
                                        ; (TASM smart-form class 007-r2: intra-file far call rendered push-cs/call-near by TASM; literal render per the debt convention)
        DB 083h, 0c4h, 006h, 056h                      ; 0x0e4b
        CALL    FAR PTR DESTROYWINDOW             ; 0x0081 9a +st3 -> USER.53 DESTROYWINDOW
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0e54
FN0e5c:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x0e5c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0e60
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x009a 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h                            ; 0x0e6d
        DB 026h, 0ffh, 077h, 005h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 051h, 0ffh, 083h, 0c4h ; 0x0e70; e8 -> 0x0dcf intra-cell
        DB 006h, 01fh, 05dh, 04dh, 0cbh                ; 0x0e80
FN0e85:
@Op38_0e85$qnv:                         ; = FN0e85 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0e85
        DB 0c0h                                        ; 0x0e90
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00c3 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 006h, 056h, 056h          ; 0x0e96
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x00ce 9a +st3 -> (38,0x0f40) X2942 (BandDrift43-117: was CALL FAR PTR @Op38_0f40$qnv; iso placeholder + st2_sites.json loc3 row)
                                        ; (TASM smart-form class 007-r2: intra-file far call rendered push-cs/call-near by TASM; literal render per the debt convention)
        DB 083h, 0c4h, 002h, 052h, 050h, 00eh, 0e8h, 025h, 0ffh, 083h, 0c4h, 006h, 05eh, 01fh, 05dh ; 0x0ea1; e8 -> 0x0dcf intra-cell
        DB 04dh, 0cbh                                  ; 0x0eb0
FN0eb2:
@Op38_0eb2$qnv:                         ; = FN0eb2 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0eb2
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00f1 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 006h, 056h                ; 0x0ec4
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x00fb 9a +st3 -> (38,0x0f40) X2942 (BandDrift43-117: was CALL FAR PTR @Op38_0f40$qnv; iso placeholder + st2_sites.json loc3 row)
                                        ; (TASM smart-form class 007-r2: intra-file far call rendered push-cs/call-near by TASM; literal render per the debt convention)
        DB 083h, 0c4h                                  ; 0x0ece
        DB 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 01bh, 066h, 06ah ; 0x0ed0
        DB 000h, 056h                                  ; 0x0ee0
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x0114 9a +st3 -> (38,0x0f1d) X2942 (BandDrift43-117: was CALL FAR PTR @Op38_0f1d$qnv; iso placeholder + st2_sites.json loc3 row)
                                        ; (TASM smart-form class 007-r2: intra-file far call rendered push-cs/call-near by TASM; literal render per the debt convention)
        DB 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh ; 0x0ee7
        DB 076h, 0fah, 00eh, 0e8h, 0d9h, 0feh, 083h, 0c4h, 006h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0ef0; e8 -> 0x0dcf intra-cell
        DB 0cbh                                        ; 0x0f00
FN0f01:
@Op38_0f01$qnv:                         ; = FN0f01 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0f01
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x013f 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 005h, 01fh, 05dh, 04dh, 0cbh ; 0x0f12
FN0f1d:
@Op38_0f1d$qnv:                         ; = FN0f1d (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h                            ; 0x0f1d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0f20
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x015b 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h                                  ; 0x0f2e
        DB 006h, 06ah, 000h, 066h, 0ffh, 076h, 008h    ; 0x0f30
        CALL    FAR PTR SETWINDOWLONG             ; 0x0169 9a +st3 -> USER.136 SETWINDOWLONG
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0f3c
FN0f40:
@Op38_0f40$qnv:                         ; = FN0f40 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0f40
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x017e 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 06ah, 000h                ; 0x0f51
        CALL    FAR PTR GETWINDOWLONG             ; 0x0188 9a +st3 -> USER.135 GETWINDOWLONG
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0f5b
FN0f5f:
@Op38_0f5f$qnv:                         ; = FN0f5f (the SEG38C wiring public)
        DB 08ch                                        ; 0x0f5f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0f60
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x019e 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0c8h, 0ffh, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h ; 0x0f71; e8 -> 0x0f40 intra-cell
        DB 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 00ch, 0c4h, 05eh, 0fah, 066h, 08bh, 046h, 008h, 066h ; 0x0f80
        DB 026h, 089h, 047h, 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0f90
FN0f9b:
@Op38_0f9b$qnv:                         ; = FN0f9b (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x0f9b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0fa0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01d9 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 026h                      ; 0x0fac
        DB 08bh, 057h, 009h, 026h, 08bh, 047h, 007h, 01fh, 05dh, 04dh, 0cbh ; 0x0fb0
FN0fbb:
@Op38_0fbb$qnv:                         ; = FN0fbb (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x0fbb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0fc0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01f9 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 066h                      ; 0x0fcc
        DB 08bh, 046h, 00ah, 066h, 026h, 089h, 007h, 01fh, 05dh, 04dh, 0cbh ; 0x0fd0
FN0fdb:
@Op38_0fdb$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x0fdb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0fe0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0219 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 026h                      ; 0x0fec
        DB 08bh, 057h, 002h, 026h, 08bh, 007h, 01fh, 05dh, 04dh, 0cbh ; 0x0ff0
FN0ffa:
@Op38_0ffa$qnv:                         ; = FN0ffa (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x0ffa
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 000h, 001h    ; 0x1000
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0239 9a +st3 -> (1,0x41cb) X2942
        DB 016h, 08dh, 086h, 0feh                      ; 0x100c
        DB 0feh, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x1010
        CALL    FAR PTR @Op25_0e35$qnv                 ; 0x1018 9a +st3 -> (25,0x0e35) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x101d
        DB 0c4h, 05eh, 00ah, 026h, 08ah, 007h, 0b4h, 000h, 050h, 016h, 08dh, 086h, 0feh, 0feh, 050h ; 0x1020
        CALL    FAR PTR @Op26_01b8$qnv                 ; 0x102f 9a +st3 -> (26,0x01b8) EMITTED
        DB 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 005h, 016h, 08dh ; 0x1034
        DB 086h, 0feh, 0feh, 050h                      ; 0x1040
        CALL    FAR PTR SETWINDOWTEXT             ; 0x0276 9a +st3 -> USER.37 SETWINDOWTEXT
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x1049
FN1050:
@Op38_1050$qnv:                         ; = FN1050 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1050
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x028e 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 005h, 06ah, 000h ; 0x1061
        CALL    FAR PTR SHOWWINDOW                ; 0x029c 9a +st3 -> USER.42 SHOWWINDOW
        DB 0c4h                                        ; 0x106f
        DB 05eh, 006h, 026h, 0c6h, 047h, 004h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x1070
FN107b:
@Op38_107b$qnv:                         ; = FN107b (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x107b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1080
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02b9 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 026h                      ; 0x108c
        DB 0ffh, 077h, 005h, 06ah, 004h                ; 0x1090
        CALL    FAR PTR SHOWWINDOW                ; 0x02c7 9a +st3 -> USER.42 SHOWWINDOW
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 047h          ; 0x109a
        DB 004h, 001h, 01fh, 05dh, 04dh, 0cbh          ; 0x10a0
FN10a6:
@Op38_10a6$qnv:                         ; = FN10a6 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x10a6
        DB 033h, 0c0h                                  ; 0x10b0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02e4 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 005h, 06ah, 004h ; 0x10b7
        CALL    FAR PTR SHOWWINDOW                ; 0x02f2 9a +st3 -> USER.42 SHOWWINDOW
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 005h, 06ah, 005h ; 0x10c5
        CALL    FAR PTR SHOWWINDOW                ; 0x0300 9a +st3 -> USER.42 SHOWWINDOW
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x10d3
FN10d7:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x10d7
        DB 0d8h, 033h, 0c0h                            ; 0x10e0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0315 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 08ah, 046h ; 0x10e8
        DB 008h, 050h, 0ffh, 076h, 006h, 06ah, 0f0h    ; 0x10f0
        CALL    FAR PTR GETWINDOWLONG             ; 0x0329 9a +st3 -> USER.135 GETWINDOWLONG
        DB 052h, 050h, 00eh, 0e8h                      ; 0x10fc; e8 -> 0x0841 cross-cell
        DB 03fh, 0f7h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x1100
FN1109:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1109
        DB 01eh, 08eh, 0d8h, 0b8h, 008h, 000h          ; 0x1110
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0348 9a +st3 -> (1,0x41cb) X2942
        DB 033h, 0c0h, 089h, 046h, 0fah                ; 0x111b
        DB 089h, 046h, 0fch, 089h, 046h, 0f6h, 089h, 046h, 0f8h, 016h, 08dh, 046h, 0f6h, 050h, 08ah, 046h ; 0x1120
        DB 008h, 050h, 0ffh, 076h, 006h, 00eh, 0e8h, 09eh, 0ffh, 083h, 0c4h, 008h, 0c4h, 05eh, 00ah, 08bh ; 0x1130; e8 -> 0x10d7 intra-cell
        DB 046h, 0f8h, 026h, 029h, 047h, 002h, 0c4h, 05eh, 00ah, 08bh, 046h, 0f6h, 026h, 029h, 007h, 0c4h ; 0x1140
        DB 05eh, 00ah, 08bh, 046h, 0fch, 026h, 029h, 047h, 006h, 0c4h, 05eh, 00ah, 08bh, 046h, 0fah, 026h ; 0x1150
        DB 029h, 047h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1160
FN116a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x116a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h    ; 0x1170
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03a9 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 0c4h, 05eh, 006h                      ; 0x117c
        DB 026h, 08bh, 077h, 005h, 08bh, 046h, 00ah, 089h, 046h, 0f8h, 08bh, 046h, 00ch, 089h, 046h, 0f6h ; 0x1180
        DB 016h, 08dh, 046h, 0f6h, 050h, 08ah, 046h, 010h, 050h, 056h, 00eh, 0e8h, 039h, 0ffh, 083h, 0c4h ; 0x1190; e8 -> 0x10d7 intra-cell
        DB 008h, 056h, 06ah, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 06ah, 000h, 06ah, 000h, 080h, 07eh ; 0x11a0
        DB 00eh, 000h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 003h, 0b8h, 015h, 000h, 050h ; 0x11b0
        CALL    FAR PTR SETWINDOWPOS              ; 0x03ef 9a +st3 -> USER.232 SETWINDOWPOS
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x11c2
FN11ca:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x11ca
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h    ; 0x11d0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0409 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 0c4h, 05eh, 006h                      ; 0x11dc
        DB 026h, 08bh, 077h, 005h, 033h, 0c0h, 089h, 046h, 0f8h, 089h, 046h, 0f6h, 08bh, 046h, 00ah, 089h ; 0x11e0
        DB 046h, 0fch, 08bh, 046h, 00ch, 089h, 046h, 0fah, 016h, 08dh, 046h, 0f6h, 050h, 08ah, 046h, 010h ; 0x11f0
        DB 050h, 056h, 00eh, 0e8h, 0d1h, 0feh, 083h, 0c4h, 008h, 056h, 06ah, 000h, 06ah, 000h, 06ah, 000h ; 0x1200; e8 -> 0x10d7 intra-cell
        DB 08bh, 046h, 0fch, 02bh, 046h, 0f8h, 050h, 08bh, 046h, 0fah, 02bh, 046h, 0f6h, 050h, 080h, 07eh ; 0x1210
        DB 00eh, 000h, 074h, 004h, 033h, 0c0h, 0ebh, 003h, 0b8h, 008h, 000h, 00dh, 016h, 000h, 050h ; 0x1220
        CALL    FAR PTR SETWINDOWPOS              ; 0x0461 9a +st3 -> USER.232 SETWINDOWPOS
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1234
; EXTRN demanded: @Op1_41cb$qnv, @Op20_0be7$qnv, @Op20_0c5b$qnv, @Op25_0e35$qnv, @Op26_01b8$qnv, @Op37_0833$qnv, @Op38_0f1d$qnv, @Op38_0f40$qnv, @OpIMP_0003$qnv

SEG38C  ENDS
        END
