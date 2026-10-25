; O45_133D.ASM - MAIN16.DLL ord-45 cell [0x133d,0x190b) (1486 B of 6788; seg 45 gid 0x1160, the 1486-B fn [0x133d,0x190b)).
; Segment md5 0fd5d0b936a6d5a409c951390d4a2cfa. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 48: st2 x2, st3 x45, st5 x1; far-call sites 0; import sites 13.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG45C block in
; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27B.ASM's SEG45C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x133d ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2c, org run 20261023-2328, lane WaveW2c.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op45_133d$qnv@0x133d


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op2_0d71$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   CLOSECLIPBOARD:FAR
        EXTRN   GETACTIVEWINDOW:FAR
        EXTRN   GETCLIPBOARDDATA:FAR
        EXTRN   OPENCLIPBOARD:FAR
        EXTRN   __MOD_COMMDLG:FAR
        EXTRN   __MOD_MMEDIA:FAR
        EXTRN   __MOD_TOOLHELP:FAR
        EXTRN   @Op10_12cd$qnv:FAR
        EXTRN   @Op34_13e5$qnv:FAR
        EXTRN   @Op34_15e2$qnv:FAR
        EXTRN   @Op34_1668$qnv:FAR
        EXTRN   @Op34_1d6a$qnv:FAR

SEG45C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG45C

        PUBLIC  @Op45_133d$qnv

@Op45_133d$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 09eh, 000h     ; 0x133d | st2@ (57,0x2c66) park @0x133e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x134a st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                    ; 0x134f | st5@ (45,0x12df) park @0x1355; st2@ (45,0x0a64) park @0x1352
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1357 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 09ch, 006h, 000h, 016h, 08dh, 046h, 0f2h, 050h, 09ah, 0ffh, 0ffh, 000h; 0x135c | st3@ (48,0x09d2) park @0x1367
        DB 000h, 083h, 0c4h, 004h, 016h, 08dh, 046h, 0e6h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h; 0x136a | st3@ (48,0x09d2) park @0x1374
        DB 083h, 0c4h, 004h, 066h, 0c7h, 046h, 084h, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h; 0x1378
        DB 080h, 000h, 000h, 000h, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 094h, 002h; 0x1386
        DB 016h, 08dh, 046h, 0fah, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 008h, 0ffh; 0x1394
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch                        ; 0x13a2 | st3@ (42,0x3be5) park @0x13a5
        CALL   FAR PTR GETACTIVEWINDOW                                                       ; 0x13ac st3@ import mr2 ord60 EMITTED (USER!60=GETACTIVEWINDOW via IMPORT.LIB)
        DB 050h                                                                              ; 0x13b1
        CALL   FAR PTR OPENCLIPBOARD                                                         ; 0x13b2 st3@ import mr2 ord137 EMITTED (USER!137=OPENCLIPBOARD via IMPORT.LIB)
        DB 068h, 019h, 03ah                                                                  ; 0x13b7
        CALL   FAR PTR GETCLIPBOARDDATA                                                      ; 0x13ba st3@ import mr2 ord142 EMITTED (USER!142=GETCLIPBOARDDATA via IMPORT.LIB)
        DB 08bh, 0f8h, 00bh, 0ffh, 074h, 062h, 057h                                          ; 0x13bf
        CALL   FAR PTR __MOD_TOOLHELP                                                        ; 0x13c6 st3@ import mr1 ord18 EMITTED (KERNEL!18=__MOD_TOOLHELP via IMPORT.LIB)
        DB 089h, 096h, 07eh, 0ffh, 089h, 086h, 07ch, 0ffh, 06ah, 010h                        ; 0x13cb
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x13d5 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0e4h, 089h, 046h, 0e2h, 00bh, 0c2h, 074h, 029h, 0c7h; 0x13da
        DB 046h, 09ch, 016h, 000h, 0ffh, 0b6h, 07eh, 0ffh, 0ffh, 0b6h, 07ch, 0ffh, 0ffh, 076h; 0x13e8
        DB 0e4h, 0ffh, 076h, 0e2h                                                            ; 0x13f6
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x13fa st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 066h, 036h, 083h, 02eh, 010h, 000h, 004h, 0c7h, 046h, 09ch, 00eh; 0x13ff
        DB 000h, 0ebh, 000h, 08bh, 056h, 0e4h, 08bh, 046h, 0e2h, 089h, 056h, 086h, 089h, 046h; 0x140d
        DB 084h, 057h                                                                        ; 0x141b
        CALL   FAR PTR __MOD_MMEDIA                                                          ; 0x141d st3@ import mr1 ord19 EMITTED (KERNEL!19=__MOD_MMEDIA via IMPORT.LIB)
        CALL   FAR PTR CLOSECLIPBOARD                                                        ; 0x1422 st3@ import mr2 ord138 EMITTED (USER!138=CLOSECLIPBOARD via IMPORT.LIB)
        DB 066h, 083h, 07eh, 084h, 000h, 00fh, 085h, 093h, 001h                              ; 0x1427
        CALL   FAR PTR GETACTIVEWINDOW                                                       ; 0x1430 st3@ import mr2 ord60 EMITTED (USER!60=GETACTIVEWINDOW via IMPORT.LIB)
        DB 050h                                                                              ; 0x1435
        CALL   FAR PTR OPENCLIPBOARD                                                         ; 0x1436 st3@ import mr2 ord137 EMITTED (USER!137=OPENCLIPBOARD via IMPORT.LIB)
        DB 06ah, 001h                                                                        ; 0x143b
        CALL   FAR PTR GETCLIPBOARDDATA                                                      ; 0x143d st3@ import mr2 ord142 EMITTED (USER!142=GETCLIPBOARDDATA via IMPORT.LIB)
        DB 08bh, 0f0h, 00bh, 0f6h, 00fh, 084h, 076h, 001h, 056h                              ; 0x1442
        CALL   FAR PTR __MOD_COMMDLG                                                         ; 0x144b st3@ import mr1 ord20 EMITTED (KERNEL!20=__MOD_COMMDLG via IMPORT.LIB)
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 089h, 086h, 078h, 0ffh; 0x1450
        DB 056h                                                                              ; 0x145e
        CALL   FAR PTR __MOD_TOOLHELP                                                        ; 0x145f st3@ import mr1 ord18 EMITTED (KERNEL!18=__MOD_TOOLHELP via IMPORT.LIB)
        DB 089h, 096h, 072h, 0ffh, 089h, 086h, 070h, 0ffh, 06ah, 010h                        ; 0x1464
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x146e st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0e0h, 089h, 046h, 0deh, 00bh, 0c2h, 074h, 024h, 0c7h; 0x1473
        DB 046h, 09ch, 026h, 000h, 066h, 06ah, 000h, 0ffh, 076h, 0e0h, 0ffh, 076h, 0deh      ; 0x1481
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x148e st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 066h, 036h, 083h, 02eh, 010h, 000h, 004h, 0c7h, 046h, 09ch, 01eh; 0x1493
        DB 000h, 0ebh, 000h, 08bh, 056h, 0e0h, 08bh, 046h, 0deh, 089h, 056h, 086h, 089h, 046h; 0x14a1
        DB 084h, 066h, 08bh, 086h, 078h, 0ffh, 066h, 040h, 066h, 050h, 0ffh, 076h, 086h, 0ffh; 0x14af
        DB 076h, 084h                                                                       ; 0x14bd
        CALL   FAR PTR @Op34_13e5$qnv                                                       ; 0x14bf st3@ (34,0x13e5) EMITTED
        DB 083h, 0c4h, 008h, 066h, 0c7h, 086h, 074h, 0ffh, 000h, 000h, 000h, 000h, 0c4h, 05eh; 0x14c4
        DB 084h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 086h, 07ch, 0ffh, 0ebh, 02ch, 0c4h; 0x14d2
        DB 09eh, 070h, 0ffh, 003h, 09eh, 074h, 0ffh, 026h, 08ah, 007h, 098h, 03dh, 00ah, 000h; 0x14e0
        DB 074h, 016h, 0c4h, 09eh, 070h, 0ffh, 003h, 09eh, 074h, 0ffh, 026h, 08ah, 007h, 0c4h; 0x14ee
        DB 09eh, 07ch, 0ffh, 026h, 088h, 007h, 0ffh, 086h, 07ch, 0ffh, 066h, 0ffh, 086h, 074h; 0x14fc
        DB 0ffh, 066h, 08bh, 086h, 074h, 0ffh, 066h, 03bh, 086h, 078h, 0ffh, 07dh, 00eh, 0c4h; 0x150a
        DB 09eh, 070h, 0ffh, 003h, 09eh, 074h, 0ffh, 026h, 080h, 03fh, 000h, 075h, 0bah, 0c4h; 0x1518
        DB 09eh, 07ch, 0ffh, 026h, 0c6h, 007h, 000h, 0ffh, 086h, 07ch, 0ffh, 0ffh, 076h, 086h; 0x1526
        DB 0ffh, 076h, 084h                                                                 ; 0x1534
        CALL   FAR PTR @Op34_1668$qnv                                                       ; 0x1537 st3@ (34,0x1668) EMITTED
        DB 083h, 0c4h, 004h, 056h                                                           ; 0x153c
        CALL   FAR PTR __MOD_MMEDIA                                                          ; 0x1540 st3@ import mr1 ord19 EMITTED (KERNEL!19=__MOD_MMEDIA via IMPORT.LIB)
        CALL   FAR PTR CLOSECLIPBOARD                                                        ; 0x1545 st3@ import mr2 ord138 EMITTED (USER!138=CLOSECLIPBOARD via IMPORT.LIB)
        DB 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 0ffh, 066h, 06ah; 0x154a
        DB 0ffh, 0c4h, 05eh, 084h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 05eh; 0x1558
        DB 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h                              ; 0x1566
        CALL   FAR PTR @Op2_0d71$qnv                                                         ; 0x156f st3@ (2,0xd71) EMITTED
        DB 083h, 0c4h, 01ch, 066h, 08bh, 046h, 084h, 066h, 089h, 046h, 0dah, 066h, 083h, 07eh; 0x1574
        DB 0dah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0dch, 0ffh, 076h, 0dah            ; 0x1582
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x158e st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x1593
        DB 046h, 09ch, 036h, 000h, 06ah, 003h, 0ffh, 076h, 0dch, 0ffh, 076h, 0dah, 0c4h, 05eh; 0x15a1
        DB 0dah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 09ch, 02eh; 0x15af
        DB 000h, 0ebh, 000h, 0e9h, 09ch, 002h, 066h, 08bh, 046h, 084h, 066h, 089h, 086h, 07ch; 0x15bd
        DB 0ffh, 066h, 0c7h, 086h, 078h, 0ffh, 000h, 000h, 000h, 000h, 0e9h, 02ch, 002h, 066h; 0x15cb
        DB 0ffh, 0b6h, 078h, 0ffh, 06ah, 03ch, 0ffh, 0b6h, 07eh, 0ffh, 0ffh, 0b6h, 07ch, 0ffh; 0x15d9
        CALL   FAR PTR @Op34_15e2$qnv                                                       ; 0x15e7 st3@ (34,0x15e2) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 096h, 076h, 0ffh, 089h, 086h, 074h, 0ffh, 0ebh, 03fh, 066h; 0x15ec
        DB 08bh, 086h, 074h, 0ffh, 066h, 040h, 066h, 050h, 06ah, 03ch, 0ffh, 0b6h, 07eh, 0ffh; 0x15fa
        DB 0ffh, 0b6h, 07ch, 0ffh                                                           ; 0x1608
        CALL   FAR PTR @Op34_15e2$qnv                                                       ; 0x160c st3@ (34,0x15e2) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 096h, 072h, 0ffh, 089h, 086h, 070h, 0ffh, 066h, 08bh, 086h; 0x1611
        DB 074h, 0ffh, 066h, 040h, 066h, 03bh, 086h, 070h, 0ffh, 074h, 00ch, 066h, 08bh, 086h; 0x161f
        DB 070h, 0ffh, 066h, 089h, 086h, 074h, 0ffh, 0ebh, 002h, 0ebh, 008h, 066h, 083h, 0beh; 0x162d
        DB 074h, 0ffh, 0ffh, 075h, 0b9h, 066h, 083h, 0beh, 074h, 0ffh, 0ffh, 00fh, 084h, 07fh; 0x163b
        DB 000h, 066h, 08bh, 086h, 074h, 0ffh, 066h, 040h, 066h, 050h, 06ah, 03eh, 0ffh, 0b6h; 0x1649
        DB 07eh, 0ffh, 0ffh, 0b6h, 07ch, 0ffh                                               ; 0x1657
        CALL   FAR PTR @Op34_15e2$qnv                                                       ; 0x165d st3@ (34,0x15e2) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 096h, 06eh, 0ffh, 089h, 086h, 06ch, 0ffh, 0ebh, 03fh, 066h; 0x1662
        DB 08bh, 086h, 06ch, 0ffh, 066h, 040h, 066h, 050h, 06ah, 03eh, 0ffh, 0b6h, 07eh, 0ffh; 0x1670
        DB 0ffh, 0b6h, 07ch, 0ffh                                                           ; 0x167e
        CALL   FAR PTR @Op34_15e2$qnv                                                       ; 0x1682 st3@ (34,0x15e2) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 096h, 06ah, 0ffh, 089h, 086h, 068h, 0ffh, 066h, 08bh, 086h; 0x1687
        DB 06ch, 0ffh, 066h, 040h, 066h, 03bh, 086h, 068h, 0ffh, 074h, 00ch, 066h, 08bh, 086h; 0x1695
        DB 068h, 0ffh, 066h, 089h, 086h, 06ch, 0ffh, 0ebh, 002h, 0ebh, 008h, 066h, 083h, 0beh; 0x16a3
        DB 06ch, 0ffh, 0ffh, 075h, 0b9h, 066h, 083h, 0beh, 06ch, 0ffh, 0ffh, 075h, 009h, 066h; 0x16b1
        DB 0c7h, 086h, 074h, 0ffh, 0ffh, 0ffh, 0ffh, 0ffh, 0ebh, 009h, 066h, 0c7h, 086h, 06ch; 0x16bf
        DB 0ffh, 0ffh, 0ffh, 0ffh, 0ffh, 066h, 083h, 0beh, 074h, 0ffh, 0ffh, 074h, 00eh, 066h; 0x16cd
        DB 08bh, 086h, 074h, 0ffh, 066h, 03bh, 086h, 078h, 0ffh, 00fh, 086h, 0b9h, 000h, 066h; 0x16db
        DB 083h, 0beh, 074h, 0ffh, 0ffh, 075h, 00bh, 0c4h, 09eh, 07ch, 0ffh, 066h, 026h, 08bh; 0x16e9
        DB 047h, 004h, 0ebh, 005h, 066h, 08bh, 086h, 074h, 0ffh, 066h, 089h, 086h, 064h, 0ffh; 0x16f7
        DB 0c7h, 046h, 09ch, 03eh, 000h, 066h, 0ffh, 0b6h, 064h, 0ffh, 066h, 0ffh, 0b6h, 078h; 0x1705
        DB 0ffh, 0ffh, 0b6h, 07eh, 0ffh, 0ffh, 0b6h, 07ch, 0ffh, 016h, 08dh, 046h, 0c6h, 050h; 0x1713
        CALL   FAR PTR @Op34_1d6a$qnv                                                       ; 0x1721 st3@ (34,0x1d6a) EMITTED
        DB 083h, 0c4h, 010h, 08dh, 046h, 0c6h, 016h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x1726 | st3@ (33,0x1c24) park @0x172f
        DB 0c4h, 004h, 089h, 096h, 062h, 0ffh, 089h, 086h, 060h, 0ffh, 06ah, 002h, 016h, 08dh; 0x1734
        DB 046h, 0c6h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0ffh, 0b6h, 062h; 0x1742 | st3@ (33,0x136b) park @0x1746
        DB 0ffh, 0ffh, 0b6h, 060h, 0ffh                                                     ; 0x1750
        CALL   FAR PTR @Op10_12cd$qnv                                                       ; 0x1755 st3@ (10,0x12cd) EMITTED
        DB 083h, 0c4h, 004h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah; 0x175a
        DB 0ffh, 066h, 06ah, 0ffh, 0ffh, 0b6h, 062h, 0ffh, 0ffh, 0b6h, 060h, 0ffh, 0c4h, 05eh; 0x1768
        DB 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h                             ; 0x1776
        CALL   FAR PTR @Op2_0d71$qnv                                                         ; 0x177f st3@ (2,0xd71) EMITTED
        DB 083h, 0c4h, 01ch, 0ffh, 0b6h, 062h, 0ffh, 0ffh, 0b6h, 060h, 0ffh                  ; 0x1784
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x178f st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 066h, 08bh, 086h, 064h, 0ffh, 066h, 089h, 086h, 078h, 0ffh, 066h; 0x1794
        DB 083h, 0beh, 074h, 0ffh, 0ffh, 074h, 05bh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h; 0x17a2
        DB 026h, 0ffh, 077h, 066h, 016h, 0c7h, 046h, 09ch, 046h, 000h, 066h, 0ffh, 0b6h, 06ch; 0x17b0
        DB 0ffh, 066h, 08bh, 086h, 070h, 0ffh, 066h, 040h, 066h, 050h, 0ffh, 0b6h, 07eh, 0ffh; 0x17be
        DB 0ffh, 0b6h, 07ch, 0ffh, 016h, 08dh, 046h, 0b2h, 050h                             ; 0x17cc
        CALL   FAR PTR @Op34_1d6a$qnv                                                       ; 0x17d5 st3@ (34,0x1d6a) EMITTED
        DB 083h, 0c4h, 010h, 08dh, 046h, 0b2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x17da | st3@ (8,0x0691) park @0x17e2
        DB 008h, 06ah, 002h, 016h, 08dh, 046h, 0b2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x17e8 | st3@ (33,0x136b) park @0x17f1
        DB 0c4h, 006h, 066h, 08bh, 086h, 068h, 0ffh, 066h, 040h, 066h, 089h, 086h, 078h, 0ffh; 0x17f6
        DB 0c4h, 09eh, 07ch, 0ffh, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 086h, 078h, 0ffh; 0x1804
        DB 00fh, 087h, 0c2h, 0fdh, 066h, 08bh, 046h, 084h, 066h, 089h, 046h, 0aeh, 066h, 083h; 0x1812
        DB 07eh, 0aeh, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0b0h, 0ffh, 076h, 0aeh     ; 0x1820
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x182d st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x1832
        DB 046h, 09ch, 056h, 000h, 06ah, 003h, 0ffh, 076h, 0b0h, 0ffh, 076h, 0aeh, 0c4h, 05eh; 0x1840
        DB 0aeh, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 09ch, 04eh; 0x184e
        DB 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 060h, 026h, 0c6h, 047h, 014h; 0x185c
        DB 001h, 016h, 08dh, 046h, 0eeh, 050h, 016h, 08dh, 046h, 0eah, 050h, 0ffh, 076h, 008h; 0x186a
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 066h, 08bh, 046h; 0x1878 | st3@ (42,0x3be5) park @0x187c
        DB 0f6h, 066h, 089h, 046h, 08ch, 066h, 08bh, 046h, 0eeh, 066h, 089h, 046h, 088h, 0ffh; 0x1886
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 016h; 0x1894 | st3@ (42,0x3502) park @0x189a
        DB 08dh, 046h, 0eeh, 050h, 016h, 08dh, 046h, 0eah, 050h, 0ffh, 076h, 008h, 0ffh, 076h; 0x18a2
        DB 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 0eeh, 066h; 0x18b0 | st3@ (42,0x3be5) park @0x18b2
        DB 0ffh, 076h, 0eah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h; 0x18be
        DB 01fh, 026h, 0ffh, 05fh, 00ch, 083h, 0c4h, 00ch, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh; 0x18cc
        DB 09fh, 090h, 002h, 06ah, 002h, 016h, 08dh, 046h, 0e6h, 050h, 09ah, 0ffh, 0ffh, 000h; 0x18da | st3@ (48,0x0a42) park @0x18e5
        DB 000h, 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0f2h, 050h, 09ah, 0ffh, 0ffh; 0x18e8 | st3@ (48,0x0a42) park @0x18f4
        DB 000h, 000h, 083h, 0c4h, 006h, 08bh, 046h, 090h, 036h, 0a3h, 014h, 000h, 05fh, 05eh; 0x18f6
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                          ; 0x1904

SEG45C  ENDS
        END
