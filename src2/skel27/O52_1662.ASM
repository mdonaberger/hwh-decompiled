; O52_1662.ASM - MAIN16.DLL ord-52 cell [0x1662,0x195b) (761 B of 6693; seg 52 gid 0x1198, fns [0x1662,0x16bb)/[0x16bb,0x1701) + the 497-B run [0x1701,0x18f2) + fn [0x18f2,0x195b)).
; Segment md5 98cdf2aee0256818e57b678eceea9484. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 26: st2 x3, st2+add x2, st3 x21; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG52C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG52C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1662 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op52_1662$qnv@0x1662, @Op52_16bb$qnv@0x16bb


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op29_1963$qnv:FAR
        EXTRN   @Op45_0961$qnv:FAR

SEG52C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG52C

        PUBLIC  @Op52_1662$qnv, @Op52_16bb$qnv

@Op52_1662$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x1662 | st2@ (57,0x3820) park @0x1663
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x166e st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x1673
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x1681 | st2@ (52,0x19f5) park @0x168b
        DB 007h, 0fdh, 019h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h; 0x168f
        DB 086h, 0ech, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x169d
        DB 0ffh, 076h, 006h                                                                  ; 0x16ab
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x16ae st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x16b3
@Op52_16bb$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x16bb | st2@ (57,0x3820) park @0x16bc
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                          ; 0x16c1
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x16c8 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 01dh, 000h, 075h, 030h, 0c4h, 05eh, 006h; 0x16cd
        DB 066h, 026h, 083h, 07fh, 019h, 012h, 074h, 025h, 0c4h, 05eh, 006h, 066h, 026h, 083h; 0x16db
        DB 07fh, 019h, 007h, 074h, 01ah, 01eh, 068h, 020h, 038h                              ; 0x16e9
        CALL   FAR PTR @Op29_1963$qnv                                                        ; 0x16f2 st3@ (29,0x1963) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 08dh, 066h, 0feh, 01fh; 0x16f7
        DB 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 019h, 066h, 089h, 046h; 0x1705
        DB 0fah, 0b9h, 009h, 000h, 0bbh, 0bch, 018h, 066h, 02eh, 08bh, 007h, 066h, 03bh, 046h; 0x1713
        DB 0fah, 074h, 008h, 083h, 0c3h, 004h, 0e2h, 0f1h, 0e9h, 089h, 001h, 003h, 0c9h, 003h; 0x1721
        DB 0d9h, 02eh, 0ffh, 067h, 012h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 01dh, 000h; 0x172f
        DB 075h, 000h, 0e9h, 073h, 001h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 01dh, 000h; 0x173d
        DB 075h, 000h, 06ah, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 052h, 050h; 0x174b | st3@ (12,0x0641) park @0x1750
        DB 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh                                   ; 0x1759
        CALL   FAR PTR @Op45_0961$qnv                                                       ; 0x1761 st3@ (45,0x961) EMITTED
        DB 083h, 0c4h, 008h, 0e9h, 049h, 001h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 021h; 0x1766
        DB 000h, 074h, 020h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01fh, 026h, 0ffh, 077h, 01dh; 0x1774
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 023h, 026h, 0ffh, 077h, 021h, 09ah, 0ffh, 0ffh; 0x1782 | st3@ (35,0x16c8) park @0x178e
        DB 000h, 000h, 083h, 0c4h, 008h, 0ebh, 01fh, 01eh, 068h, 044h, 038h                 ; 0x1790
        CALL   FAR PTR @Op29_1963$qnv                                                        ; 0x179b st3@ (29,0x1963) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01fh, 026h, 0ffh, 077h, 01dh; 0x17a0
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0e9h, 0fch, 000h, 0c4h, 05eh, 006h; 0x17ae | st3@ (12,0x0942) park @0x17af
        DB 066h, 026h, 083h, 07fh, 021h, 000h, 074h, 020h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h; 0x17bc
        DB 01fh, 026h, 0ffh, 077h, 01dh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 023h, 026h, 0ffh; 0x17ca
        DB 077h, 021h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ebh, 01fh, 01eh, 068h; 0x17d8 | st3@ (35,0x1646) park @0x17db
        DB 063h, 038h                                                                        ; 0x17e6
        CALL   FAR PTR @Op29_1963$qnv                                                        ; 0x17e8 st3@ (29,0x1963) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01fh, 026h, 0ffh, 077h, 01dh; 0x17ed
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0e9h, 0afh, 000h, 0c4h, 05eh, 006h; 0x17fb | st3@ (12,0x09b8) park @0x17fc
        DB 066h, 026h, 083h, 07fh, 021h, 000h, 074h, 020h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h; 0x1809
        DB 01fh, 026h, 0ffh, 077h, 01dh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 023h, 026h, 0ffh; 0x1817
        DB 077h, 021h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ebh, 021h, 01eh, 068h; 0x1825 | st3@ (35,0x1536) park @0x1828
        DB 082h, 038h                                                                        ; 0x1833
        CALL   FAR PTR @Op29_1963$qnv                                                        ; 0x1835 st3@ (29,0x1963) EMITTED
        DB 083h, 0c4h, 004h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01fh, 026h, 0ffh; 0x183a
        DB 077h, 01dh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0ebh, 061h, 0c4h, 05eh; 0x1848 | st3@ (12,0x1236) park @0x184b
        DB 006h, 026h, 0ffh, 077h, 01fh, 026h, 0ffh, 077h, 01dh, 09ah, 0ffh, 0ffh, 000h, 000h; 0x1856 | st3@ (12,0x0b78) park @0x1860
        DB 083h, 0c4h, 004h, 0ebh, 04ch, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 021h, 000h; 0x1864
        DB 074h, 020h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01fh, 026h, 0ffh, 077h, 01dh, 0c4h; 0x1872
        DB 05eh, 006h, 026h, 0ffh, 077h, 023h, 026h, 0ffh, 077h, 021h, 09ah, 0ffh, 0ffh, 000h; 0x1880 | st3@ (35,0x15c4) park @0x188b
        DB 000h, 083h, 0c4h, 008h, 0ebh, 01fh, 01eh, 068h, 0a5h, 038h                        ; 0x188e
        CALL   FAR PTR @Op29_1963$qnv                                                        ; 0x1898 st3@ (29,0x1963) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01fh, 026h, 0ffh, 077h, 01dh; 0x189d
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ebh, 000h, 08dh, 066h, 0feh, 01fh; 0x18ab | st3@ (12,0x091f) park @0x18ac
        DB 05dh, 04dh, 0cbh, 002h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 004h, 000h, 000h; 0x18b9
        DB 000h, 007h, 000h, 000h, 000h, 00eh, 000h, 000h, 000h, 00fh, 000h, 000h, 000h, 010h; 0x18c7
        DB 000h, 000h, 000h, 012h, 000h, 000h, 000h, 013h, 000h, 000h, 000h, 06ch, 017h, 006h; 0x18d5
        DB 018h, 0b9h, 017h, 042h, 017h, 054h, 018h, 006h, 018h, 006h, 018h, 034h, 017h, 069h; 0x18e3
        DB 018h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h      ; 0x18f1 | st2@ (57,0x3820) park @0x18f3
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x18fe st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 019h                              ; 0x1903
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x190c st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 02dh, 066h; 0x1911
        DB 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h; 0x191f
        DB 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 022h, 0e9h, 083h; 0x192d
        DB 0c4h, 014h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h; 0x193b | st2@ (52,0x19e5) park @0x1944
        DB 0edh, 019h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h; 0x1949
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x1957

SEG52C  ENDS
        END
