; O33_1736.ASM - MAIN16.DLL ord-33 cell [0x1736,0x1912) (476 B of 7496; seg 33 gid 0x1100, fn [0x1736,0x175f) + run [0x175f,0x179b) + fn [0x179b,0x17c4) + run [0x17c4,0x1818) + fn [0x1818,0x1841) + run [0x1841,0x1895) + fn [0x1895,0x18be) + run [0x18be,0x1912)).
; Segment md5 70c9bfd28c5d425107145d9e2e3cddb5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 12: st2 x4, st3 x8; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG33C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's SEG33C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1736 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.

        .286

        EXTRN   @Op1_0f76$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR

SEG33C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG33C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x1736 | st2@ (57,0x22bc) park @0x1737
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1742 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00ah, 066h, 026h, 03bh; 0x1747
        DB 047h, 004h, 074h, 006h, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 026h; 0x1755
        DB 0ffh, 077h, 004h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 077h, 00ah; 0x1763
        DB 026h, 0ffh, 077h, 008h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 077h; 0x1771
        DB 00ah, 026h, 0ffh, 077h, 008h                                                      ; 0x177f
        CALL   FAR PTR @Op1_0f76$qnv                                                         ; 0x1784 st3@ (1,0xf76) EMITTED
        DB 083h, 0c4h, 00ah, 00bh, 0c0h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h; 0x1789
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x1797 | st2@ (57,0x22bc) park @0x179c
        DB 033h, 0c0h                                                                        ; 0x17a5
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x17a7 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00ah, 066h, 026h, 03bh; 0x17ac
        DB 047h, 004h, 073h, 006h, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 066h; 0x17ba
        DB 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00ah, 066h, 026h, 03bh, 047h, 004h, 076h, 006h; 0x17c8
        DB 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 004h, 0c4h; 0x17d6
        DB 05eh, 00ah, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h; 0x17e4
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h; 0x17f2
        DB 008h                                                                              ; 0x1800
        CALL   FAR PTR @Op1_0f76$qnv                                                         ; 0x1801 st3@ (1,0xf76) EMITTED
        DB 083h, 0c4h, 00ah, 00bh, 0c0h, 07dh, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h; 0x1806
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x1814 | st2@ (57,0x22bc) park @0x1819
        DB 033h, 0c0h                                                                        ; 0x1822
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1824 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00ah, 066h, 026h, 03bh; 0x1829
        DB 047h, 004h, 073h, 006h, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 066h; 0x1837
        DB 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00ah, 066h, 026h, 03bh, 047h, 004h, 076h, 006h; 0x1845
        DB 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 004h, 0c4h; 0x1853
        DB 05eh, 00ah, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h; 0x1861
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h; 0x186f
        DB 008h                                                                              ; 0x187d
        CALL   FAR PTR @Op1_0f76$qnv                                                         ; 0x187e st3@ (1,0xf76) EMITTED
        DB 083h, 0c4h, 00ah, 00bh, 0c0h, 07fh, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h; 0x1883
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x1891 | st2@ (57,0x22bc) park @0x1896
        DB 033h, 0c0h                                                                        ; 0x189f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x18a1 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00ah, 066h, 026h, 03bh; 0x18a6
        DB 047h, 004h, 076h, 006h, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 066h; 0x18b4
        DB 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00ah, 066h, 026h, 03bh, 047h, 004h, 073h, 006h; 0x18c2
        DB 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 004h, 0c4h; 0x18d0
        DB 05eh, 00ah, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h; 0x18de
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h; 0x18ec
        DB 008h                                                                              ; 0x18fa
        CALL   FAR PTR @Op1_0f76$qnv                                                         ; 0x18fb st3@ (1,0xf76) EMITTED
        DB 083h, 0c4h, 00ah, 00bh, 0c0h, 07ch, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h; 0x1900
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x190e

SEG33C  ENDS
        END
