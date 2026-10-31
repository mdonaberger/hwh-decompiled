; O13_16BE.ASM - MAIN16.DLL ord-13 cell [0x16be,0x18f8) (570 B of 7355; seg 13 gid 0x1060, the 11-fn chain [0x16be..0x18f8) (16be/16f1/171e/1776/17d2/17fb/1824/184d/1873/18a2/18cb)).
; Segment md5 60b82c4f479b3c06838d8dfae787a4b1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 37: st2 x11, st2+add x2, st3 x24; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG13C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG13C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x16be even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0f0e$qnv:FAR
        EXTRN   @Op5_06cc$qnv:FAR
        EXTRN   @Op5_075a$qnv:FAR
        EXTRN   @Op5_0841$qnv:FAR
        EXTRN   @Op5_090e$qnv:FAR
        EXTRN   @Op5_095b$qnv:FAR
        EXTRN   @Op5_09c9$qnv:FAR
        EXTRN   @Op5_0aa1$qnv:FAR
        EXTRN   @Op5_0c72$qnv:FAR
        EXTRN   @Op5_0cd2$qnv:FAR

SEG13C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG13C
; MINTS T7 (boot-32 tranche, lane Tq7): @Op13_171e$qnv
; (zero image bytes; header-list PUBLIC - the 028 sec-1 law).
        PUBLIC  @Op13_171e$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h      ; 0x16be | st2@ (57,0x07b6) park @0x16bf
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x16cb st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh, 076h; 0x16d0
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x16de
        CALL   FAR PTR @Op24_0f0e$qnv                                                        ; 0x16e2 st3@ (24,0xf0e) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x16e7 | st2@ (57,0x07b6) park @0x16f2
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x16f5
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x16fd st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh; 0x1702
        DB 076h, 006h                                                                        ; 0x1710
        CALL   FAR PTR @Op5_09c9$qnv                                                         ; 0x1712 st3@ (5,0x9c9) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh                         ; 0x1717 | st2@ (57,0x07b6) park @0x171f
@Op13_171e$qnv  LABEL   BYTE
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                         ; 0x171e (split tail)
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x1725
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x172a st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x172f
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x1738 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 01ch, 0ffh; 0x173d
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x174b
        CALL   FAR PTR @Op5_06cc$qnv                                                         ; 0x1750 st3@ (5,0x6cc) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x1755 | st2@ (13,0x1318) park @0x175f
        DB 007h, 020h, 013h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x1763
        DB 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x1771 | st2@ (57,0x07b6) park @0x1777
        DB 0d8h, 033h, 0c0h                                                                  ; 0x177f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1782 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x1787
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x1790 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 020h, 066h; 0x1795
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x17a3
        CALL   FAR PTR @Op5_075a$qnv                                                         ; 0x17ac st3@ (5,0x75a) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x17b1 | st2@ (13,0x1318) park @0x17bb
        DB 007h, 020h, 013h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x17bf
        DB 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x17cd | st2@ (57,0x07b6) park @0x17d3
        DB 0d8h, 033h, 0c0h                                                                  ; 0x17db
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x17de st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x17e3
        CALL   FAR PTR @Op5_0841$qnv                                                         ; 0x17ef st3@ (5,0x841) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x17f4 | st2@ (57,0x07b6) park @0x17fc
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x1802
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1807 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x180c
        CALL   FAR PTR @Op5_090e$qnv                                                         ; 0x1818 st3@ (5,0x90e) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x181d | st2@ (57,0x07b6) park @0x1825
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x182b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1830 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x1835
        CALL   FAR PTR @Op5_095b$qnv                                                         ; 0x1841 st3@ (5,0x95b) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x1846 | st2@ (57,0x07b6) park @0x184e
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x1854
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1859 st3@ (1,0x4106) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x185e
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x1867 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x186c | st2@ (57,0x07b6) park @0x1874
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x187a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x187f st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 048h, 066h, 050h, 0ffh, 076h; 0x1884
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x1892
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x1896 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x189b | st2@ (57,0x07b6) park @0x18a3
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x18a9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x18ae st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x18b3
        CALL   FAR PTR @Op5_0c72$qnv                                                         ; 0x18bf st3@ (5,0xc72) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x18c4 | st2@ (57,0x07b6) park @0x18cc
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x18d2
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x18d7 st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh; 0x18dc
        DB 076h, 006h                                                                        ; 0x18ea
        CALL   FAR PTR @Op5_0cd2$qnv                                                         ; 0x18ec st3@ (5,0xcd2) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh                                          ; 0x18f1

SEG13C  ENDS
        END
