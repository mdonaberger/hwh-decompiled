; O30_1629.ASM - MAIN16.DLL ord-30 cell [0x1629,0x18ba) (657 B of 7351; seg 30 gid 0x10e8, fn [0x1629,0x1660) + fn [0x1660,0x16b2) + fn [0x16b2,0x16ec) + fn [0x16ec,0x1704) + fn [0x1704,0x17fe) + tail run [0x17fe,0x18ba) - BYTE at the odd seam).
; Segment md5 573da7af315231748d5fd070225afaed. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 55: st2 x5, st2+add x4, st3 x42, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG30C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG30C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1629 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG30C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG30C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1629 | st3@ (1,0x4106) park @0x1636; st2@ (57,0x20e0) park @0x162a
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 048h, 0c4h, 05eh, 006h, 026h ; 0x1637
        DB 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h ; 0x1645
        DB 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x1653 | st3@ (45,0x0982) park @0x1655
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x1661 | st3@ (1,0x4106) park @0x166d; st2@ (57,0x20e0) park @0x1661
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 048h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x166f
        DB 077h, 046h, 026h, 0ffh, 077h, 044h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh ; 0x167d
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x168b | st3@ (45,0x0982) park @0x168c
        DB 046h, 026h, 0ffh, 077h, 044h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah ; 0x1699
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x16a7 | st2@ (57,0x20e0) park @0x16b3; st3@ (44,0x2b38) park @0x16a7
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x16b5 | st3@ (1,0x4106) park @0x16bf
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 044h, 066h, 03bh, 046h, 00eh, 075h, 015h ; 0x16c3
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 048h, 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 008h ; 0x16d1
        DB 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x16df
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x16ed | st3@ (1,0x4106) park @0x16f9; st2@ (57,0x20e0) park @0x16ed
        DB 000h, 000h, 0b8h, 002h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x16fb | st2@ (57,0x20e0) park @0x1705
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h ; 0x1709 | st3@ (1,0x4106) park @0x1712
        DB 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 04ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1717 | st3@ (1,0x402a) park @0x1720
        DB 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 0b8h, 000h ; 0x1725
        DB 00eh, 0e8h, 0b5h, 0ffh, 066h, 098h, 066h, 050h, 06ah, 002h, 0ffh, 076h, 008h, 0ffh ; 0x1733
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h ; 0x1741 | st3@ (9,0x0ab8) park @0x1744
        DB 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 006h, 018h, 0c4h, 05eh, 006h, 026h ; 0x174f | st2@ (30,0x17fe) park @0x1752
        DB 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h, 047h, 018h, 062h, 018h, 0c4h, 05eh, 00ah ; 0x175d | st2@ (30,0x17fe) park @0x1760
        DB 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0f4h, 08bh, 046h, 006h, 005h, 048h ; 0x176b
        DB 000h, 0ffh, 076h, 008h, 050h, 016h, 08dh, 046h, 0f8h, 050h, 016h, 08dh, 046h, 0fah ; 0x1779
        DB 050h, 01eh, 068h, 0fah, 020h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h, 09ah, 0ffh, 0ffh ; 0x1787 | st3@ (1,0x2c65) park @0x1793
        DB 000h, 000h, 083h, 0c4h, 014h, 089h, 046h, 0fch, 083h, 07eh, 0fch, 003h, 074h, 032h ; 0x1795
        DB 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh ; 0x17a3 | st5@ (8,0x1a05) park @0x17b0; st2@ (8,0x1a05) park @0x17ad
        DB 0ffh, 066h, 06ah, 000h, 016h, 08dh, 046h, 0f2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x17b1 | st3@ (54,0x0eeb) park @0x17bb
        DB 083h, 0c4h, 004h, 08dh, 046h, 0f2h, 016h, 050h, 068h, 000h, 000h, 068h, 0d1h, 019h ; 0x17bf | st2@ (8,0x19d1) park @0x17c8
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ah, 0ffh, 076h, 0f8h, 09ah, 0ffh, 0ffh ; 0x17cd | st3@ (12,0x0641) park @0x17d9; st3@ (55,0x18c9) park @0x17ce
        DB 000h, 000h, 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 046h, 026h, 089h ; 0x17db
        DB 047h, 044h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h ; 0x17e9
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; tail of the split row
; MINTS T1Ledger16 (readout 021): @Op30_17fe$qnv - the seg-30 additive home (true-split at the standing row
; start, zero image bytes, the 104 sec-2 edit class).
        PUBLIC  @Op30_17fe$qnv
@Op30_17fe$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x17fe | st3@ (8,0x1f55) park @0x17fe
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh ; 0x1805 | st3@ (2,0x17d2) park @0x1812; st3@ (51,0x1e72) park @0x180e; st3@ (2,0x1d86) park @0x180a; st3@ (30,0x122c) park @0x1806
        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x1813 | st3@ (2,0x18d8) park @0x181e; st3@ (2,0x17f2) park @0x181a; st3@ (2,0x1793) park @0x1816
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh ; 0x1821 | st3@ (2,0x1954) park @0x182e; st3@ (2,0x1919) park @0x182a; st3@ (2,0x1902) park @0x1826; st3@ (2,0x18ed) park @0x1822
        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x182f | st3@ (21,0x19ce) park @0x183a; st3@ (2,0x1b92) park @0x1836; st3@ (30,0x12b8) park @0x1832
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh ; 0x183d | st3@ (51,0x1849) park @0x184a; st3@ (30,0x1629) park @0x1846; st3@ (30,0x1660) park @0x1842; st3@ (51,0x1784) park @0x183e
        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x184b | st3@ (30,0x1542) park @0x1856; st3@ (9,0x0c1a) park @0x1852; st3@ (9,0x0a26) park @0x184e
        DB 000h, 0ffh, 0ffh, 000h, 000h, 018h, 000h, 05ch, 000h, 0ffh, 0ffh, 000h, 000h, 08bh ; 0x1859 | st3@ (30,0x1866) park @0x1862; st3@ (30,0x13d5) park @0x185a
        DB 0dch, 036h, 083h, 047h, 004h, 0e8h, 0eah, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x1867 | st3@ (30,0x122c) park @0x186e; st3@ (4,0x2908) park @0x1872
        DB 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x1875 | st3@ (4,0x294a) park @0x1880
        DB 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x1883 | st3@ (4,0x294a) park @0x188e
        DB 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1891
        DB 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h ; 0x189f | st5@ (30,0x1872) park @0x18a8
        DB 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh ; 0x18ad | st5@ (30,0x188e) park @0x18b8; st5@ (30,0x1880) park @0x18b0

SEG30C  ENDS
        END
