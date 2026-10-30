; O9_160B.ASM - MAIN16.DLL ord-9 cell [0x160b,0x1773) (360 B of 6003; seg 9 gid 0x1040, the 360-B tail run [0x160b,0x1773) - BYTE, no end pad (segment total 6003 odd)).
; Segment md5 87a46704aaf2d4d7178cd59102bf533e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 18: st3 x18; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG09C block in
; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG09C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x160b ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2c, org run 20261023-2328, lane WaveW2c.
; MINTS 004-st3-mint (fn=0, data=1, record-demand asserted):
;   @Op9_1723$qnv@0x1723


        .286

        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_10a6$qnv:FAR
        EXTRN   @Op7_03ae$qnv:FAR
        EXTRN   @Op7_06ab$qnv:FAR
        EXTRN   @Op9_0f22$qnv:FAR
        EXTRN   @Op9_0f8f$qnv:FAR
        EXTRN   @Op9_1218$qnv:FAR
        EXTRN   @Op9_15b5$qnv:FAR

SEG09C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG09C

        PUBLIC  @Op9_1723$qnv

        DB 0c8h, 06ah, 001h, 06ah, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                 ; 0x160b
        CALL   FAR PTR @Op7_06ab$qnv                                                        ; 0x1616 st3@ (7,0x6ab) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0f0h, 00bh, 0f6h, 07ch, 017h, 056h, 0ffh, 076h, 0ceh, 0ffh; 0x161b
        DB 076h, 0cch, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h; 0x1629 | st3@ (40,0x1d50) park @0x1634
        DB 000h, 083h, 0c4h, 00ah, 06ah, 001h, 06ah, 005h, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x1637
        CALL   FAR PTR @Op7_06ab$qnv                                                        ; 0x1645 st3@ (7,0x6ab) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0f0h, 00bh, 0f6h, 07ch, 017h, 056h, 0ffh, 076h, 0ceh, 0ffh; 0x164a
        DB 076h, 0cch, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h; 0x1658 | st3@ (40,0x1da6) park @0x1663
        DB 000h, 083h, 0c4h, 00ah, 06ah, 001h, 06ah, 006h, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x1666
        CALL   FAR PTR @Op7_06ab$qnv                                                        ; 0x1674 st3@ (7,0x6ab) EMITTED
        DB 083h, 0c4h, 008h, 048h, 08bh, 0f0h, 00bh, 0f6h, 07ch, 017h, 056h, 0ffh, 076h, 0ceh; 0x1679
        DB 0ffh, 076h, 0cch, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh; 0x1687 | st3@ (40,0x1dfc) park @0x1693
        DB 000h, 000h, 083h, 0c4h, 00ah, 0c4h, 05eh, 0c8h, 066h, 026h, 083h, 07fh, 004h, 000h; 0x1695
        DB 075h, 028h, 08bh, 046h, 0ceh, 08bh, 056h, 0cch, 083h, 0c2h, 019h, 089h, 046h, 0c6h; 0x16a3
        DB 089h, 056h, 0c4h, 0c4h, 05eh, 0c4h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h; 0x16b1
        DB 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h                                               ; 0x16bf
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x16c5 st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h, 0ffh, 076h, 0ceh, 0ffh, 076h; 0x16ca
        DB 0cch, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h; 0x16d8 | st3@ (40,0x1cf9) park @0x16e2
        DB 083h, 0c4h, 00ch, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                       ; 0x16e6
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x16f0 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 05eh, 08dh, 066h, 0feh; 0x16f5
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1703
; MINTS Tq3Ledger16 (readout 028): @Op9_1707$qnv - the additive home at
; the standing DD row start (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op9_1707$qnv
@Op9_1707$qnv:
        DD     FAR PTR @Op9_1723$qnv                                                        ; 0x1707 st3@ (9,0x1723) EMITTED
        DB 000h, 000h, 000h, 000h                                                           ; 0x170b
        DD     FAR PTR @Op9_0f22$qnv                                                        ; 0x170f st3@ (9,0xf22) EMITTED
        DD     FAR PTR @Op9_0f8f$qnv                                                        ; 0x1713 st3@ (9,0xf8f) EMITTED
        DD     FAR PTR @Op9_1218$qnv                                                        ; 0x1717 st3@ (9,0x1218) EMITTED
        DD     FAR PTR @Op7_03ae$qnv                                                        ; 0x171b st3@ (7,0x3ae) EMITTED
        DD     FAR PTR @Op9_15b5$qnv                                                        ; 0x171f st3@ (9,0x15b5) EMITTED
@Op9_1723$qnv:
        DB 032h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 036h, 000h, 042h, 000h; 0x1723
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 007h, 000h; 0x1731
        DB 007h, 000h                                                                       ; 0x173f
        DD     FAR PTR @Op9_0f22$qnv                                                        ; 0x1741 st3@ (9,0xf22) EMITTED
        DB 005h, 000h, 046h, 000h, 043h, 068h, 061h, 072h, 061h, 063h, 074h, 065h, 072h, 044h; 0x1745
        DB 069h, 061h, 06ch, 06fh, 067h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h; 0x1753 | st3@ (4,0x29a5) park @0x1759
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 01ch, 000h; 0x1761 | st3@ (4,0x2908) park @0x1769
        DB 000h, 000h, 000h, 000h                                                           ; 0x176f

SEG09C  ENDS
        END
