; O20_158F.ASM - MAIN16.DLL ord-20 cell [0x158f,0x1804) (629 B of 7893; seg 20 gid 0x1098, fn [0x158f,0x1614) + run [0x1614,0x166c) + fn [0x166c,0x17e8) + run [0x17e8,0x1804)).
; Segment md5 2572cb20e4eecb9a41a88fbb48292181. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 28: st2 x4, st3 x18, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG20C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG20C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x158f ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op20_1c45$qnv:FAR
        EXTRN   @Op20_1c5a$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op6_0b04$qnv:FAR
        EXTRN   @Op6_0b7c$qnv:FAR
        EXTRN   @Op6_15fe$qnv:FAR
        EXTRN   _sprintf:FAR

SEG20C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG20C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x158f | st2@ (57,0x139e) park @0x1590
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x159c st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x15a1 | st5@ (20,0x1581) park @0x15a5; st2@ (20,0x0000) park @0x15a2
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x15a7 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 01eh, 068h, 09eh, 016h, 016h, 08dh, 046h, 0eeh, 050h; 0x15ac
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x15ba st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 046h, 0eeh, 016h, 050h, 00eh, 0e8h, 04bh, 0f1h, 083h, 0c4h; 0x15bf
        DB 004h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x15cd
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x15d5 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh                  ; 0x15da
        CALL   FAR PTR @Op6_15fe$qnv                                                         ; 0x15e5 st3@ (6,0x15fe) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh                  ; 0x15ea
        CALL   FAR PTR @Op6_0b04$qnv                                                         ; 0x15f5 st3@ (6,0xb04) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 090h, 002h, 08bh, 046h; 0x15fa
        DB 0d0h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh; 0x1608 | st3@ (4,0x2908) park @0x1614
        DB 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h            ; 0x1616
        DD     FAR PTR @Op20_1c45$qnv                                                        ; 0x1622 st3@ (20,0x1c45) EMITTED
        DB 08fh, 040h, 0eah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x1626
        DD     FAR PTR @Op20_1c5a$qnv                                                        ; 0x1630 st3@ (20,0x1c5a) EMITTED
        DB 08fh, 040h, 0e6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1634
        DB 0c8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h; 0x1642 | st5@ (20,0x1614) park @0x164a
        DB 000h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x1650 | st5@ (20,0x1622) park @0x165a
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 01eh, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x165e | st5@ (20,0x1630) park @0x166a
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 036h, 003h      ; 0x166c | st2@ (57,0x139e) park @0x166d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1679 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x167e | st5@ (20,0x163e) park @0x1682; st2@ (20,0x0000) park @0x167f
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1684 st3@ (55,0x0) EMITTED
        DB 016h, 08dh, 086h, 0c8h, 0fch, 050h, 08bh, 046h, 006h, 005h, 009h, 000h, 0ffh, 076h; 0x1689
        DB 008h, 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 060h, 005h, 083h, 0c4h, 008h; 0x1697
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 001h, 090h, 00eh, 0e8h, 026h, 002h, 083h, 0c4h; 0x16a5
        DB 002h, 052h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 001h, 016h, 08dh, 086h, 0c8h; 0x16b3
        DB 0fch, 050h, 01eh, 068h, 0dch, 016h, 016h, 08dh, 086h, 0c8h, 0fdh, 050h            ; 0x16c1
        CALL   FAR PTR _sprintf                                                              ; 0x16cd st3@ (1,0x2bdf) EMITTED
        DB 083h, 0c4h, 012h, 0c7h, 046h, 0d4h, 006h, 000h, 016h, 08dh, 086h, 0c8h, 0fdh, 050h; 0x16d2
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x16e0
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x16e5 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 046h, 0eeh, 016h, 050h, 00eh, 0e8h, 020h, 0f0h, 083h, 0c4h; 0x16ea
        DB 004h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x16f8
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1700 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 066h, 083h, 03eh, 048h, 04fh, 000h, 074h, 062h, 0ffh, 036h, 04ah; 0x1705
        DB 04fh, 0ffh, 036h, 048h, 04fh                                                      ; 0x1713
        CALL   FAR PTR @Op6_0b7c$qnv                                                         ; 0x1718 st3@ (6,0xb7c) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0a1h, 048h, 04fh, 066h, 089h, 046h, 0eah, 066h, 083h, 07eh; 0x171d
        DB 0eah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah            ; 0x172b
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x1737 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x173c
        DB 046h, 0d4h, 016h, 000h, 06ah, 003h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 0c4h, 05eh; 0x174a
        DB 0eah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d4h, 00eh; 0x1758
        DB 000h, 0ebh, 000h, 066h, 0c7h, 006h, 048h, 04fh, 000h, 000h, 000h, 000h, 066h, 083h; 0x1766
        DB 03eh, 050h, 04fh, 000h, 074h, 053h, 066h, 0a1h, 050h, 04fh, 066h, 089h, 046h, 0e6h; 0x1774
        DB 066h, 083h, 07eh, 0e6h, 000h, 074h, 03bh, 06ah, 000h, 0ffh, 076h, 0e8h, 0ffh, 076h; 0x1782
        DB 0e6h                                                                              ; 0x1790
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x1791 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x1796
        DB 046h, 0d4h, 026h, 000h, 06ah, 003h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h, 0c4h, 05eh; 0x17a4
        DB 0e6h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 014h, 083h, 0c4h, 006h, 0c7h, 046h, 0d4h; 0x17b2
        DB 01eh, 000h, 0ebh, 000h, 066h, 0c7h, 006h, 050h, 04fh, 000h, 000h, 000h, 000h, 00eh; 0x17c0
        DB 0e8h, 05fh, 0f0h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 090h, 002h, 08bh, 046h; 0x17ce
        DB 0c8h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh; 0x17dc | st3@ (4,0x2908) park @0x17e8
        DB 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x17ea
        DB 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh            ; 0x17f8 | st5@ (20,0x17e8) park @0x1802

SEG20C  ENDS
        END
