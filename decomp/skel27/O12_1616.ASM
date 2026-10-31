; O12_1616.ASM - MAIN16.DLL ord-12 cell [0x1616,0x1834) (542 B of 8139; seg 12 gid 0x1058, fn [0x1632,0x1683) + fn [0x1683,0x1698) + fn [0x16e0,0x1764) + fn [0x1812,0x1827) + head run [0x1616,0x1632) + run [0x1698,0x16e0) + run [0x1764,0x1812) + tail run [0x1827,0x1834)).
; Segment md5 cb71a503d44326a33c103b3e897d52cc. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 53: st2 x6, st3 x41, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG12C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG12C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1616 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG12C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG12C

        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1616 | st3@ (4,0x294a) park @0x1616
        DB 000h, 000h, 000h, 000h, 0e0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x1624 | st5@ (12,0x1616) park @0x1630
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01eh, 000h, 09ah ; 0x1632 | st2@ (57,0x073e) park @0x1633
        DB 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x1640 | st3@ (55,0x0000) park @0x164b; st5@ (12,0x1624) park @0x1648; st2@ (12,0x1296) park @0x1645; st3@ (1,0x4106) park @0x1640
        DB 000h, 0c7h, 046h, 0ech, 006h, 000h, 01eh, 068h, 07ah, 007h, 0ffh, 076h, 008h, 0ffh ; 0x164e
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh ; 0x165c | st3@ (34,0x0e42) park @0x165f
        DB 046h, 006h, 083h, 046h, 0fah, 004h, 083h, 056h, 0fch, 000h, 08bh, 05eh, 0e0h, 036h ; 0x166a
        DB 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x1678 | st2@ (57,0x073e) park @0x1684
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1686 | st3@ (1,0x4106) park @0x1690
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h ; 0x1694 | st3@ (4,0x2908) park @0x1698
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h ; 0x16a2 | st3@ (4,0x294a) park @0x16a6
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h ; 0x16b0 | st3@ (4,0x294a) park @0x16b4
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h ; 0x16be
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h ; 0x16cc | st5@ (12,0x16a6) park @0x16d6; st5@ (12,0x1698) park @0x16ce
        DB 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x16da | st2@ (57,0x073e) park @0x16e1; st5@ (12,0x16b4) park @0x16de
        DB 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh ; 0x16e8 | st2@ (12,0x1296) park @0x16f3; st3@ (1,0x4106) park @0x16ee
        DB 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 01eh, 068h ; 0x16f6 | st3@ (55,0x0000) park @0x16f9; st5@ (12,0x16c2) park @0x16f6
        DB 084h, 007h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1704 | st3@ (34,0x0e42) park @0x170c
        DB 008h, 0c7h, 046h, 0dch, 00eh, 000h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 076h, 008h ; 0x1712
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 056h, 008h ; 0x1720 | st3@ (34,0x0fa8) park @0x1724
        DB 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh ; 0x172e
        DB 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch ; 0x173c | st3@ (34,0x0f3c) park @0x1740
        DB 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h ; 0x174a
        DB 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; pre-split piece
; MINTS T3Ledger16 (readout 023): @Op12_1764$qnv - true-split at the
; additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op12_1764$qnv
@Op12_1764$qnv:
        DB 0ffh, 0ffh ; 0x1758
; | st3@ (12,0x17cc) park @0x1764
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1766 | st3@ (2,0x1d86) park @0x1770; st3@ (12,0x155e) park @0x176c
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x1774 | st3@ (2,0x17f2) park @0x1780; st3@ (2,0x1793) park @0x177c; st3@ (2,0x17d2) park @0x1778; st3@ (51,0x1e72) park @0x1774
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1782 | st3@ (2,0x1902) park @0x178c; st3@ (2,0x18ed) park @0x1788; st3@ (2,0x18d8) park @0x1784
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x1790 | st3@ (2,0x1b92) park @0x179c; st3@ (12,0x15c6) park @0x1798; st3@ (2,0x1954) park @0x1794; st3@ (2,0x1919) park @0x1790
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x179e | st3@ (12,0x1683) park @0x17a8; st3@ (12,0x1812) park @0x17a4; st3@ (1,0x4862) park @0x17a0
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x17ac | st3@ (10,0x0adf) park @0x17b8; st3@ (51,0x1871) park @0x17b4; st3@ (51,0x1849) park @0x17b0; st3@ (51,0x1821) park @0x17ac
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 018h, 000h, 05ch, 000h ; 0x17ba | st3@ (12,0x1632) park @0x17c0; st3@ (12,0x16e0) park @0x17bc
        DB 0ffh, 0ffh, 000h, 000h, 044h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h ; 0x17c8 | st3@ (12,0x1827) park @0x17c8
        DB 032h, 000h, 03eh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x17d6
        DB 000h, 000h, 00ch, 000h, 00ch, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 042h, 000h ; 0x17e4 | st3@ (12,0x155e) park @0x17ea
        DB 043h, 061h, 063h, 068h, 065h, 054h, 06fh, 06bh, 065h, 06eh, 000h, 000h, 0ffh, 0ffh ; 0x17f2 | st3@ (8,0x2394) park @0x17fe
        DB 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1800
        DB 000h, 000h, 000h, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x180e | st2@ (57,0x073e) park @0x1813
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 08bh, 0dch, 036h ; 0x181c | st3@ (1,0x4106) park @0x181f
        DB 083h, 047h, 004h, 0e8h, 0eah, 0ffh, 0ffh, 000h, 000h, 000h ; 0x182a | st3@ (12,0x155e) park @0x182f

SEG12C  ENDS
        END
