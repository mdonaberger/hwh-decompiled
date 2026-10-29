; U23C1674.ASM - UNLOCK.EXE ord-38 cell [0x123c,0x1674) (1080 B of 5748; seg 38 gid 0x1128, auth/unlock_launcher.cpp band).
; NEAR TWIN (measured this session): fixup tables identical (167/167); data differs at SIX per-binary immediate sites (0x07d6 0x07fb 0x082d 0x099a 0x09c9 0x1597) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 60 fns (1E-class) 5,094 B + 8 runs 654 B = 5,748 checksum-true; 167 fixups by-tgt 1:63 11:2 20:5 21:1 22:2 25:1 26:1 27:6 36:9 37:5 38:13(self) IMP:59 (COMMDLG x13 + GDI x46 import far calls); by-stype st3 163 / st2 2 / st5 2.
; twin-delta site 0x1597 INSIDE.
; zone md5 96a2a85470571e4bd4e0203a9faf07d2 fixups 36 span 1080 B
; DEBT CLASSES: st3 -> (1,*) CRT; IMP -> @OpIMP_<modref>$qnv debt umbrellas (COMMDLG=modref1 x13, GDI=modref3 x46; per-ord import publics mint from IMPORT.LIB at wiring); (11*)(20*)(21*)(22*)(25*)(26*)(27*)(36*)(37*) neighbor providers; (38,*) SELF = PUBLIC @Op38_<off>$qnv; st2 -> DGROUP EH rebind; st5 imm-lits.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG38C group in both EXE RSPs in target-offset order (retires the SEG38C cushion row); WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   CLIENTTOSCREEN:FAR
        EXTRN   DESTROYMENU:FAR
        EXTRN   DRAWMENUBAR:FAR
        EXTRN   GETMENU:FAR
        EXTRN   GETSYSTEMMETRICS:FAR
        EXTRN   GETVIEWPORTORGEX:FAR
        EXTRN   GETWINDOW:FAR
        EXTRN   GETWINDOWRECT:FAR
        EXTRN   LOADMENU:FAR
        EXTRN   SCREENTOCLIENT:FAR
        EXTRN   SETMENU:FAR
        EXTRN   SETVIEWPORTORGEX:FAR
        EXTRN   SETWINDOWPOS:FAR

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_0c79$qnv:FAR
        EXTRN   @Op20_1192$qnv:FAR
        EXTRN   @Op22_0c53$qnv:FAR
        EXTRN   @Op36_0cfe$qnv:FAR
        EXTRN   @OpIMP_0001$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR
        PUBLIC  @Op38_1390$qnv
        PUBLIC  @Op38_1402$qnv
        PUBLIC  @Op38_1470$qnv
        PUBLIC  @Op38_1551$qnv

SEG38C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG38C

FN123c:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x123c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x1240
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 0c4h                                  ; 0x124e
        DB 05eh, 006h, 026h, 08bh, 077h, 005h, 056h, 016h, 08dh, 046h, 0f6h, 050h ; 0x1250
        CALL    FAR PTR GETWINDOWRECT             ; 0x0021 9a +st3 -> USER.32 GETWINDOWRECT
        DB 0c4h, 05eh, 00ch, 08bh, 046h, 0f6h, 026h, 089h, 047h, 002h, 0c4h, 05eh, 00ch, 08bh, 046h ; 0x1261
        DB 0fah, 026h, 089h, 047h, 006h, 0c4h, 05eh, 00ch, 08bh, 046h, 0f8h, 026h, 089h, 007h, 0c4h, 05eh ; 0x1270
        DB 00ch, 08bh, 046h, 0fch, 026h, 089h, 047h, 004h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 056h ; 0x1280
        CALL    FAR PTR GETMENU                   ; 0x0054 9a +st3 -> USER.157 GETMENU
        DB 00bh, 0c0h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h ; 0x1294
        DB 056h, 00eh, 0e8h, 064h, 0feh, 083h, 0c4h, 008h, 0c4h, 05eh, 00ch, 026h, 08bh, 047h, 002h, 089h ; 0x12a0; e8 -> 0x1109 cross-cell
        DB 046h, 0f4h, 0c4h, 05eh, 00ch, 026h, 08bh, 007h, 089h, 046h, 0f2h, 0c4h, 05eh, 00ch, 08bh, 046h ; 0x12b0
        DB 0f6h, 026h, 089h, 047h, 002h, 0c4h, 05eh, 00ch, 08bh, 046h, 0fah, 026h, 089h, 047h, 006h, 0c4h ; 0x12c0
        DB 05eh, 00ch, 08bh, 046h, 0f8h, 026h, 089h, 007h, 0c4h, 05eh, 00ch, 08bh, 046h, 0fch, 026h, 089h ; 0x12d0
        DB 047h, 004h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 08ah, 046h, 00ah, 050h, 056h, 00eh, 0e8h, 018h ; 0x12e0; e8 -> 0x1109 cross-cell
        DB 0feh, 083h, 0c4h, 008h, 08bh, 046h, 0f2h, 0f7h, 0d8h, 050h, 08bh, 046h, 0f4h, 0f7h, 0d8h, 050h ; 0x12f0
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch          ; 0x1300
        CALL    FAR PTR @Op36_0cfe$qnv                 ; 0x1306 9a +st3 -> (36,0x0cfe) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h                ; 0x130b
        DB 00eh, 0ffh, 076h, 00ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 009h, 026h, 0ffh, 077h, 007h ; 0x1310
        CALL    FAR PTR @Op20_1192$qnv                 ; 0x131f 9a +st3 -> (20,0x1192) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 046h, 00ch, 005h, 004h, 000h, 0ffh, 076h, 00eh ; 0x1324
        DB 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 009h, 026h, 0ffh, 077h, 007h ; 0x1330
        CALL    FAR PTR @Op20_1192$qnv                 ; 0x133c 9a +st3 -> (20,0x1192) EMITTED
        DB 083h, 0c4h, 008h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1341
FN134c:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x134c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1350
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x011d 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h                            ; 0x135d
        DB 026h, 0ffh, 077h, 005h                      ; 0x1360
        CALL    FAR PTR GETMENU                   ; 0x0129 9a +st3 -> USER.157 GETMENU
        DB 00bh, 0c0h, 074h, 005h, 0b8h, 001h, 000h    ; 0x1369
        DB 0ebh, 002h, 033h, 0c0h, 050h, 08ah, 046h, 00eh, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh ; 0x1370
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e1h, 0fdh, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x1380; e8 -> 0x116a cross-cell
FN1390:
@Op38_1390$qnv:                         ; = FN1390 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1390
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0161 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h, 08ah, 046h, 00eh, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x13a1
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0b3h, 0fdh, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x13b0; e8 -> 0x116a cross-cell
FN13be:
        DB 08ch, 0d0h                                  ; 0x13be
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x13c0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x018f 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h                                        ; 0x13cf
        DB 05eh, 006h, 026h, 0ffh, 077h, 005h          ; 0x13d0
        CALL    FAR PTR GETMENU                   ; 0x019b 9a +st3 -> USER.157 GETMENU
        DB 00bh, 0c0h, 074h, 005h, 0b8h                ; 0x13db
        DB 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 08ah, 046h, 00eh, 050h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x13e0
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0cfh, 0fdh, 083h, 0c4h, 00ch, 01fh, 05dh ; 0x13f0; e8 -> 0x11ca cross-cell
        DB 04dh, 0cbh                                  ; 0x1400
FN1402:
@Op38_1402$qnv:                         ; = FN1402 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1402
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01d3 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h, 08ah, 046h, 00eh, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh ; 0x1413
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0a1h, 0fdh, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x1420; e8 -> 0x11ca cross-cell
FN1430:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1430
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0201 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 005h ; 0x1441
        CALL    FAR PTR GETMENU                   ; 0x0213 9a +st3 -> USER.157 GETMENU
        DB 00bh, 0c0h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 0ffh ; 0x1453
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0d3h, 0fdh, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x1460; e8 -> 0x123c intra-cell
FN1470:
@Op38_1470$qnv:                         ; = FN1470 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1470
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0241 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x1481
        DB 0e8h, 0a9h, 0fdh, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x1490; e8 -> 0x123c intra-cell
FN149a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x149a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h    ; 0x14a0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x026c 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 07eh                      ; 0x14ac
        DB 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 009h, 026h, 0ffh, 077h, 007h ; 0x14b0
        CALL    FAR PTR @Op20_0c79$qnv                 ; 0x14bc 9a +st3 -> (20,0x0c79) EMITTED
        DB 083h, 0c4h, 004h, 089h, 046h, 0fch, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 005h, 089h, 046h ; 0x14c1
        DB 0f6h, 0ffh, 076h, 0fch, 016h, 08dh, 046h, 0f8h, 050h ; 0x14d0
        CALL    FAR PTR GETVIEWPORTORGEX          ; 0x029e 9a +st3 -> GDI.473 GETVIEWPORTORGEX
        DB 0ffh, 076h                                  ; 0x14de
        DB 0fch, 08bh, 046h, 0f8h, 003h, 0c7h, 050h, 08bh, 046h, 0fah, 003h, 046h, 00ch, 050h, 066h, 06ah ; 0x14e0
        DB 000h                                        ; 0x14f0
        CALL    FAR PTR SETVIEWPORTORGEX          ; 0x02b6 9a +st3 -> GDI.480 SETVIEWPORTORGEX
        DB 0ffh, 076h, 0f6h, 06ah, 005h, 0ebh, 040h, 033h, 0c0h, 089h ; 0x14f6
        DB 046h, 0fah, 089h, 046h, 0f8h, 056h, 016h, 08dh, 046h, 0f8h, 050h ; 0x1500
        CALL    FAR PTR CLIENTTOSCREEN            ; 0x02d0 9a +st3 -> USER.28 CLIENTTOSCREEN
        DB 0ffh, 076h, 0f6h, 016h, 08dh, 046h, 0f8h, 050h ; 0x1510
        CALL    FAR PTR SCREENTOCLIENT            ; 0x02dd 9a +st3 -> USER.29 SCREENTOCLIENT
        DB 001h, 07eh, 0f8h                            ; 0x151d
        DB 08bh, 046h, 00ch, 001h, 046h, 0fah, 056h, 06ah, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0fah, 06ah ; 0x1520
        DB 000h, 06ah, 000h, 06ah, 015h                ; 0x1530
        CALL    FAR PTR SETWINDOWPOS              ; 0x02fa 9a +st3 -> USER.232 SETWINDOWPOS
        DB 056h, 06ah, 002h                            ; 0x153a
        CALL    FAR PTR GETWINDOW                 ; 0x0302 9a +st3 -> USER.262 GETWINDOW
        DB 08bh, 0f0h, 00bh, 0f6h, 075h, 0b5h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1542
        DB 0cbh                                        ; 0x1550
FN1551:
@Op38_1551$qnv:                         ; = FN1551 (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 012h, 000h ; 0x1551
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0323 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 005h, 089h, 046h, 0fch, 06ah ; 0x1563
        DB 00fh                                        ; 0x1570
        CALL    FAR PTR GETSYSTEMMETRICS          ; 0x0336 9a +st3 -> USER.179 GETSYSTEMMETRICS
        DB 050h, 06ah, 006h                            ; 0x1576
        CALL    FAR PTR GETSYSTEMMETRICS          ; 0x033e 9a +st3 -> USER.179 GETSYSTEMMETRICS
        DB 05ah, 003h                                  ; 0x157e
        DB 0d0h, 089h, 056h, 0fah, 0ffh, 076h, 0fch    ; 0x1580
        CALL    FAR PTR GETMENU                   ; 0x034c 9a +st3 -> USER.157 GETMENU
        DB 08bh, 0f8h, 066h, 083h                      ; 0x158c
        DB 07eh, 00ah, 000h, 074h, 00fh, 0ffh, 036h, 02eh, 034h, 01eh, 068h, 04dh, 034h ; 0x1590
        CALL    FAR PTR LOADMENU                  ; 0x0362 9a +st3 -> USER.150 LOADMENU
        DB 0ebh, 002h, 033h, 0c0h, 08bh, 0f0h, 03bh, 0f7h, 00fh, 084h, 091h, 000h, 0ffh, 076h ; 0x15a2
        DB 0fch, 056h                                  ; 0x15b0
        CALL    FAR PTR SETMENU                   ; 0x0377 9a +st3 -> USER.158 SETMENU
        DB 00bh, 0f6h, 074h, 00ch, 00bh, 0ffh, 075h, 008h, 08bh ; 0x15b7
        DB 046h, 0fah, 089h, 046h, 0f8h, 0ebh, 017h, 00bh, 0f6h, 075h, 00eh, 00bh, 0ffh, 074h, 00ah, 08bh ; 0x15c0
        DB 046h, 0fah, 0f7h, 0d8h, 089h, 046h, 0f8h, 0ebh, 005h, 0c7h, 046h, 0f8h, 000h, 000h, 083h, 07eh ; 0x15d0
        DB 0f8h, 000h, 074h, 03bh, 0ffh, 076h, 0fch, 016h, 08dh, 046h, 0f0h, 050h ; 0x15e0
        CALL    FAR PTR GETWINDOWRECT             ; 0x03b1 9a +st3 -> USER.32 GETWINDOWRECT
        DB 08bh, 046h, 0f4h, 02bh, 046h, 0f0h, 089h, 046h, 0eeh, 08bh, 046h, 0f6h, 02bh, 046h, 0f2h ; 0x15f1
        DB 089h, 046h, 0ech, 08bh, 046h, 0f8h, 001h, 046h, 0ech, 0ffh, 076h, 0fch, 06ah, 000h, 06ah, 000h ; 0x1600
        DB 06ah, 000h, 0ffh, 076h, 0eeh, 0ffh, 076h, 0ech, 06ah, 016h ; 0x1610
        CALL    FAR PTR SETWINDOWPOS              ; 0x03df 9a +st3 -> USER.232 SETWINDOWPOS
        DB 00bh                                        ; 0x161f
        DB 0f6h, 074h, 012h, 01eh, 056h                ; 0x1620
        CALL    FAR PTR @Op22_0c53$qnv                 ; 0x1625 9a +st3 -> (22,0x0c53) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0fch          ; 0x162a
        CALL    FAR PTR DRAWMENUBAR               ; 0x03f5 9a +st3 -> USER.160 DRAWMENUBAR
        DB 00bh, 0ffh, 074h, 006h, 057h                ; 0x1635
        CALL    FAR PTR DESTROYMENU               ; 0x03ff 9a +st3 -> USER.152 DESTROYMENU
        DB 05fh                                        ; 0x163f
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1640
FN1648:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1648
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x1650
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0419 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 005h    ; 0x1659
        CALL    FAR PTR GETMENU                   ; 0x0425 9a +st3 -> USER.157 GETMENU
        DB 00bh, 0c0h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h ; 0x1665
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1670
; EXTRN demanded: @Op1_41cb$qnv, @Op20_0c79$qnv, @Op20_1192$qnv, @Op22_0c53$qnv, @Op36_0cfe$qnv, @OpIMP_0001$qnv, @OpIMP_0003$qnv

SEG38C  ENDS
        END
