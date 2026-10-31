; O48_156C.ASM - MAIN16.DLL ord-48 cell [0x156c,0x1a2e) (1218 B of 7666; seg 48 gid 0x1178, fn31 scene-script loader TRUE 1218 B (walk + run [0x179f,0x1a2e))).
; SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 59: st2 x2, st2+add x12, st3 x39, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; alg3 WIN87EM sites ride shape-true 9b / 90 9b bytes; they become REAL records only
; via the BCC -f cutover kit (O48F3N.C / O48TW9N.C, hints only from BCC - the
; emission law; probe 20261023-1136 + the live 123-record chain).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG48C group slot in
; S27CUT-A/B.RSP between the ord-39 block (T7907AC) and T50TRIO; SEG27B.ASM's
; SEG48C stub byte retires (empty SEGDEF retained). WORD SEGDEF (start 0x156c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-ord48, org run 20261023-1902, lane Ord48.

        .286

SEG48C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG48C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 084h, 001h, 09ah ; 0x156c | st2@ (57,0x2cfa) park @0x156d
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh ; 0x157a | st3@ (55,0x0000) park @0x1587; st5@ (48,0x1546) park @0x1584; st2@ (48,0x1118) park @0x1581; st3@ (1,0x4106) park @0x157a
        DB 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 077h, 09ah, 0ffh ; 0x1588 | st3@ (1,0x402a) park @0x1595
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h ; 0x1596
        DB 00fh, 084h, 06ah, 004h, 0b8h, 002h, 000h, 066h, 098h, 066h, 050h, 06ah, 008h, 0ffh ; 0x15a4
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0c4h ; 0x15b2 | st3@ (28,0x0f96) park @0x15b8
        DB 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0c8h, 01bh, 0c4h ; 0x15c0 | st2@ (48,0x1bc0) park @0x15c6
        DB 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h, 047h, 018h, 028h, 01ch ; 0x15ce | st2@ (48,0x1bc0) park @0x15d4
        DB 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 047h, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x15dc
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 046h, 006h, 005h, 057h, 000h, 0ffh ; 0x15ea | st3@ (34,0x0e42) park @0x15ea
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h ; 0x15f8 | st3@ (18,0x0315) park @0x15fc
        DB 005h, 067h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1606 | st3@ (41,0x1309) park @0x160e
        DB 004h, 08dh, 086h, 07ah, 0feh, 016h, 050h, 01eh, 068h, 0fah, 02ch, 0b9h, 000h, 001h ; 0x1614
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 008h, 066h ; 0x1622 | st3@ (1,0x47c9) park @0x1623
        DB 089h, 046h, 0a0h, 016h, 08dh, 086h, 07ah, 0feh, 050h, 016h, 08dh, 046h, 0a4h, 050h ; 0x1630
        DB 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h, 008h, 050h, 016h, 08dh, 046h, 0a6h ; 0x163e
        DB 050h, 01eh, 068h, 0fbh, 02dh, 0ffh, 076h, 0a2h, 0ffh, 076h, 0a0h, 09ah, 0ffh, 0ffh ; 0x164c | st3@ (1,0x2c65) park @0x1658
        DB 000h, 000h, 083h, 0c4h, 018h, 08bh, 0f0h, 083h, 0feh, 004h, 074h, 032h, 066h, 06ah ; 0x165a
        DB 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h ; 0x1668 | st5@ (8,0x1a05) park @0x1673; st2@ (8,0x1a05) park @0x1670
        DB 06ah, 000h, 016h, 08dh, 046h, 09eh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1676 | st3@ (54,0x0eeb) park @0x167e
        DB 004h, 08dh, 046h, 09eh, 016h, 050h, 068h, 000h, 000h, 068h, 0d1h, 019h, 09ah, 0ffh ; 0x1684 | st3@ (55,0x18c9) park @0x1691; st2@ (8,0x19d1) park @0x168b
        DB 0ffh, 000h, 000h, 083h, 0c4h, 01ah, 0c4h, 05eh, 006h, 006h, 053h, 083h, 07eh, 0a4h ; 0x1692
        DB 001h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 05bh, 007h, 026h, 088h ; 0x16a0
        DB 047h, 046h, 0c7h, 046h, 0b8h, 006h, 000h, 016h, 08dh, 086h, 07ah, 0feh, 050h, 016h ; 0x16ae
        DB 08dh, 046h, 0ceh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h ; 0x16bc | st3@ (34,0x0e42) park @0x16c1
        DB 09ch, 089h, 046h, 09ah, 0c4h, 05eh, 09ah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h ; 0x16ca
        DB 008h, 08bh, 046h, 006h, 005h, 047h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x16d8 | st3@ (34,0x10a6) park @0x16e4
        DB 000h, 000h, 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 0ceh, 050h, 09ah, 0ffh ; 0x16e6 | st3@ (34,0x0f3c) park @0x16f3
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 046h, 006h, 005h, 047h, 000h, 0ffh, 076h ; 0x16f4
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 098h, 089h ; 0x1702 | st3@ (34,0x1c0f) park @0x1705
        DB 046h, 096h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 04bh, 005h, 00ah, 000h, 001h ; 0x1710
        DB 046h, 0a0h, 016h, 08dh, 046h, 0aah, 050h, 01eh, 068h, 00eh, 02eh, 0ffh, 076h, 0a2h ; 0x171e
        DB 0ffh, 076h, 0a0h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 08bh, 0f0h, 083h ; 0x172c | st3@ (1,0x2c65) park @0x1730
        DB 0feh, 001h, 074h, 032h, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h ; 0x173a
        DB 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 016h, 08dh, 046h, 094h, 050h, 09ah ; 0x1748 | st5@ (8,0x1a05) park @0x174b; st2@ (8,0x1a05) park @0x1748
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08dh, 046h, 094h, 016h, 050h, 068h, 000h ; 0x1756 | st2@ (8,0x19d1) park @0x1763; st3@ (54,0x0eeb) park @0x1756
        DB 000h, 068h, 0d1h, 019h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ah, 066h, 08bh ; 0x1764 | st3@ (55,0x18c9) park @0x1769
        DB 046h, 096h, 066h, 089h, 046h, 090h, 0c4h, 05eh, 090h, 026h, 0ffh, 077h, 00ah, 026h ; 0x1772
        DB 0ffh, 077h, 008h, 08bh, 046h, 006h, 005h, 047h, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x1780
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 08bh, 046h, 096h, 066h, 089h, 046h ; 0x178e | st3@ (34,0x10a6) park @0x178e
        DB 0cah, 066h, 083h, 07eh, 0cah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0cch, 0ffh ; 0x179c
        DB 076h, 0cah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h ; 0x17aa | st3@ (55,0x030b) park @0x17ad
        DB 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0b8h, 016h, 000h, 06ah, 003h, 0ffh ; 0x17b8
        DB 076h, 0cch, 0ffh, 076h, 0cah, 0c4h, 05eh, 0cah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh ; 0x17c6
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0b8h, 00eh, 000h, 0ebh, 000h, 083h, 046h, 0a0h, 003h ; 0x17d4
        DB 0c7h, 046h, 0b8h, 01eh, 000h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x17e2 | st3@ (41,0x1309) park @0x17ed
        DB 000h, 083h, 0c4h, 004h, 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x17f0 | st3@ (18,0x0315) park @0x17fa
        DB 083h, 0c4h, 004h, 033h, 0ffh, 0e9h, 0b9h, 001h, 06ah, 004h, 09ah, 0ffh, 0ffh, 000h ; 0x17fe | st3@ (1,0x402a) park @0x1809
        DB 000h, 083h, 0c4h, 002h, 089h, 056h, 08eh, 089h, 046h, 08ch, 016h, 08dh, 046h, 0a8h ; 0x180c
        DB 050h, 01eh, 068h, 014h, 02eh, 0ffh, 076h, 0a2h, 0ffh, 076h, 0a0h, 09ah, 0ffh, 0ffh ; 0x181a | st3@ (1,0x2c65) park @0x1826
        DB 000h, 000h, 083h, 0c4h, 00ch, 08bh, 0f0h, 083h, 0feh, 001h, 074h, 032h, 066h, 06ah ; 0x1828
        DB 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h ; 0x1836 | st5@ (8,0x1a05) park @0x1841; st2@ (8,0x1a05) park @0x183e
        DB 06ah, 000h, 016h, 08dh, 046h, 08ah, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1844 | st3@ (54,0x0eeb) park @0x184c
        DB 004h, 08dh, 046h, 08ah, 016h, 050h, 068h, 000h, 000h, 068h, 0d1h, 019h, 09ah, 0ffh ; 0x1852 | st3@ (55,0x18c9) park @0x185f; st2@ (8,0x19d1) park @0x1859
        DB 0ffh, 000h, 000h, 083h, 0c4h, 01ah, 0ebh, 003h, 0ffh, 046h, 0a0h, 0c4h, 05eh, 0a0h ; 0x1860
        DB 026h, 08ah, 007h, 098h, 03dh, 020h, 000h, 074h, 0f1h, 0ebh, 003h, 0ffh, 046h, 0a0h ; 0x186e
        DB 0c4h, 05eh, 0a0h, 026h, 08ah, 007h, 098h, 03dh, 020h, 000h, 075h, 0f1h, 08bh, 046h ; 0x187c
        DB 08ch, 005h, 002h, 000h, 0ffh, 076h, 08eh, 050h, 01eh, 068h, 019h, 02eh, 0ffh, 076h ; 0x188a
        DB 0a2h, 0ffh, 076h, 0a0h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 08bh, 0f0h ; 0x1898 | st3@ (1,0x2c65) park @0x189d
        DB 083h, 0feh, 001h, 074h, 032h, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h ; 0x18a6
        DB 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 016h, 08dh, 046h, 088h, 050h ; 0x18b4 | st5@ (8,0x1a05) park @0x18b8; st2@ (8,0x1a05) park @0x18b5
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08dh, 046h, 088h, 016h, 050h, 068h ; 0x18c2 | st3@ (54,0x0eeb) park @0x18c3
        DB 000h, 000h, 068h, 0d1h, 019h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ah, 0ebh ; 0x18d0 | st3@ (55,0x18c9) park @0x18d6; st2@ (8,0x19d1) park @0x18d0
        DB 003h, 0ffh, 046h, 0a0h, 0c4h, 05eh, 0a0h, 026h, 08ah, 007h, 098h, 03dh, 020h, 000h ; 0x18de
        DB 074h, 0f1h, 0ebh, 003h, 0ffh, 046h, 0a0h, 0c4h, 05eh, 0a0h, 026h, 08ah, 007h, 098h ; 0x18ec
        DB 03dh, 020h, 000h, 075h, 0f1h, 0ffh, 076h, 08eh, 0ffh, 076h, 08ch, 01eh, 068h, 01eh ; 0x18fa
        DB 02eh, 0ffh, 076h, 0a2h, 0ffh, 076h, 0a0h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1908 | st3@ (1,0x2c65) park @0x1910
        DB 00ch, 08bh, 0f0h, 083h, 0feh, 001h, 074h, 032h, 066h, 06ah, 000h, 06ah, 000h, 06ah ; 0x1916
        DB 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 016h, 08dh ; 0x1924 | st5@ (8,0x1a05) park @0x192b; st2@ (8,0x1a05) park @0x1928
        DB 046h, 086h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08dh, 046h, 086h ; 0x1932 | st3@ (54,0x0eeb) park @0x1936
        DB 016h, 050h, 068h, 000h, 000h, 068h, 0d1h, 019h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1940 | st3@ (55,0x18c9) park @0x1949; st2@ (8,0x19d1) park @0x1943
        DB 0c4h, 01ah, 0ebh, 003h, 0ffh, 046h, 0a0h, 0c4h, 05eh, 0a0h, 026h, 08ah, 007h, 098h ; 0x194e
        DB 03dh, 020h, 000h, 074h, 0f1h, 0ebh, 003h, 0ffh, 046h, 0a0h, 0c4h, 05eh, 0a0h, 026h ; 0x195c
        DB 08ah, 007h, 098h, 03dh, 020h, 000h, 075h, 0f1h, 0ffh, 076h, 0a8h, 09ah, 0ffh, 0ffh ; 0x196a | st3@ (12,0x0641) park @0x1976
        DB 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 084h, 089h, 046h, 082h, 066h, 08bh, 046h ; 0x1978
        DB 082h, 066h, 089h, 086h, 07eh, 0ffh, 0ffh, 076h, 080h, 0ffh, 0b6h, 07eh, 0ffh, 016h ; 0x1986
        DB 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 08bh ; 0x1994 | st3@ (5,0x095b) park @0x1999
        DB 046h, 08ch, 066h, 089h, 086h, 07ah, 0ffh, 0ffh, 0b6h, 07ch, 0ffh, 0ffh, 0b6h, 07ah ; 0x19a2
        DB 0ffh, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x19b0 | st3@ (5,0x095b) park @0x19b7
        DB 047h, 03bh, 07eh, 0aah, 00fh, 08ch, 040h, 0feh, 016h, 08dh, 046h, 0deh, 050h, 08bh ; 0x19be
        DB 046h, 006h, 005h, 057h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x19cc | st3@ (18,0x01b6) park @0x19d6
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0eeh, 050h, 08bh, 046h, 006h, 005h, 067h, 000h ; 0x19da
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 06ah, 002h ; 0x19e8 | st3@ (41,0x1177) park @0x19ed
        DB 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah ; 0x19f6 | st3@ (18,0x0039) park @0x19fc
        DB 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x1a04 | st3@ (41,0x104b) park @0x1a0b
        DB 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 046h, 0ach, 036h, 0a3h, 014h, 000h, 08bh ; 0x1a12
        DB 056h, 008h, 08bh, 046h, 006h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1a20

SEG48C  ENDS
        END
