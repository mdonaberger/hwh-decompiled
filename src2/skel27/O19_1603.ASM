; O19_1603.ASM - MAIN16.DLL ord-19 cell [0x1603,0x17f5) (498 B of 6169; seg 19 gid 0x1090, the 9-fn band [0x1603..0x17f5) (1603/162a/167c/16d7/1739/1777/1795/17b3/17d4)).
; Segment md5 42857ce4f08669c7e2bd4d4cc360fb36. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 27: st2 x9, st3 x18; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG19C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG19C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1603 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=6, data=0, record-demand asserted):
;   @Op19_162a$qnv@0x162a, @Op19_167c$qnv@0x167c, @Op19_1777$qnv@0x1777
;   @Op19_1795$qnv@0x1795, @Op19_17b3$qnv@0x17b3, @Op19_17d4$qnv@0x17d4


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op29_1a6d$qnv:FAR
        EXTRN   @Op34_13e5$qnv:FAR
        EXTRN   @Op34_163c$qnv:FAR
        EXTRN   @Op34_1668$qnv:FAR
        EXTRN   @Op6_0e97$qnv:FAR
        EXTRN   @Op6_1005$qnv:FAR

SEG19C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG19C

        PUBLIC  @Op19_162a$qnv, @Op19_167c$qnv, @Op19_1777$qnv, @Op19_1795$qnv
        PUBLIC  @Op19_17b3$qnv, @Op19_17d4$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x1603 | st2@ (57,0x1330) park @0x1604
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x160f st3@ (1,0x4106) EMITTED
        DB 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h, 008h, 050h                       ; 0x1614
        CALL   FAR PTR @Op34_163c$qnv                                                       ; 0x161e st3@ (34,0x163c) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x1623
@Op19_162a$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x162a | st2@ (57,0x1330) park @0x162b
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x1630
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1636 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh; 0x163b | st3@ (19,0x16d7) park @0x1648
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh; 0x1649
        DB 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 018h, 083h, 0c4h, 004h, 0ffh, 076h, 008h; 0x1657
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 097h, 0ffh, 083h, 0c4h, 004h, 0c4h, 05eh, 00ah, 026h; 0x1665
        DB 0c7h, 047h, 010h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh                             ; 0x1673
@Op19_167c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h                                                     ; 0x167c | st2@ (57,0x1330) park @0x167d
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                          ; 0x1681
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1688 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 014h, 000h, 074h, 03ch, 0ffh, 076h, 008h, 0ffh; 0x168d
        DB 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 014h, 083h, 0c4h; 0x169b
        DB 004h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah; 0x16a9
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh; 0x16b7 | st3@ (19,0x1739) park @0x16b7
        DB 0e8h, 03bh, 0ffh, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 014h, 000h; 0x16c5
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x16d3 | st2@ (57,0x1330) park @0x16d8
        DB 033h, 0c0h                                                                        ; 0x16e1
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x16e3 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00ah, 066h, 026h, 0ffh, 077h, 01ah, 08bh, 046h, 006h, 005h, 004h, 000h; 0x16e8
        DB 0ffh, 076h, 008h, 050h                                                           ; 0x16f6
        CALL   FAR PTR @Op34_13e5$qnv                                                       ; 0x16fa st3@ (34,0x13e5) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00eh, 026h, 0ffh, 077h, 00ch; 0x16ff
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh; 0x170d
        CALL   FAR PTR @Op6_0e97$qnv                                                        ; 0x171b st3@ (6,0xe97) EMITTED
        DB 083h, 0c4h, 00ch, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h, 008h, 050h     ; 0x1720
        CALL   FAR PTR @Op34_1668$qnv                                                       ; 0x172d st3@ (34,0x1668) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x1732 | st2@ (57,0x1330) park @0x173a
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                     ; 0x1740
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1745 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 008h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h; 0x174a
        DB 00eh, 026h, 0ffh, 077h, 00ch, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 036h, 04ah; 0x1758
        DB 04fh, 0ffh, 036h, 048h, 04fh                                                     ; 0x1766
        CALL   FAR PTR @Op6_1005$qnv                                                        ; 0x176b st3@ (6,0x1005) EMITTED
        DB 083h, 0c4h, 010h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x1770
@Op19_1777$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h                 ; 0x1777 | st2@ (57,0x1330) park @0x1778
        DB 0c0h                                                                              ; 0x1782
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1783 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 0c7h, 047h, 010h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh     ; 0x1788
@Op19_1795$qnv:
        DB 0b8h                                                                             ; 0x1795
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x1796 | st2@ (57,0x1330) park @0x1796
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x17a1 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 0c7h, 047h, 010h, 002h, 000h, 01fh, 05dh, 04dh, 0cbh     ; 0x17a6
@Op19_17b3$qnv:
        DB 0b8h                                                                             ; 0x17b3
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x17b4 | st2@ (57,0x1330) park @0x17b4
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x17bf st3@ (1,0x4106) EMITTED
        DB 01eh, 068h, 030h, 013h                                                            ; 0x17c4
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x17c8 st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x17cd
@Op19_17d4$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                         ; 0x17d4 | st2@ (57,0x1330) park @0x17d5
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x17db
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x17e0 st3@ (1,0x4106) EMITTED
        DB 01eh, 068h, 066h, 013h                                                            ; 0x17e5
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x17e9 st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh                                          ; 0x17ee

SEG19C  ENDS
        END
