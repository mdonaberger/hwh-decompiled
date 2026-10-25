; O35_174A.ASM - MAIN16.DLL ord-35 cell [0x174a,0x1b17) (973 B of 8886; seg 35 gid 0x1110, fn [0x174a,0x1798) + fn [0x17ca,0x1803) + fn [0x1a6e,0x1af2) + fn [0x1af2,0x1b17) + run [0x1798,0x17ca) + run [0x1803,0x1a6e)).
; Segment md5 ddea04e355d36d9b049708aed91ad18d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 36: st2 x6, st3 x23, st5 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op35_ rows in any
; skel27 cell; the landed inbound demand is 26
; records from 6 LANDED sources (by-st st2 3 / st3 23;
; distinct target offsets 16; top 0x21e2 x3, 0x1536 x3, 0x226a x3, 0x16c8 x2) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O35_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes; the wire lane
; owns the wire files): TASM /ml /t; the SEG35C block then the
; SEG44C block as the wave-W4E group, LINK A ONLY (S27CUT-A.RSP),
; in the FINAL W4 rank order recomputed from
; segments-manifest.json:
;   29(24) < 50(38) < 17(39) < 35(40) < 11(41) < 8(42) < 40(43)
;   < 4(44) < 42(45) < 44(46)   (Sigma 110,320 B; the full W4
;   wave)
; i.e. the O35_ block slots BETWEEN the O17 group and the O11
; group (current RSP lines 163/164) and the O44_ block slots
; AFTER the O42 group and BEFORE the T-cell tail (current lines
; 183/184; the O42_3DF9.OBJ+ row continues into the O44 block).
; GLOB-SORT HAZARD: O44_*/O35_* sort lexically BEFORE the
; O4_*/O3_* files ('4'/'5' < '_' at position 3), so a naive glob
; scatters the W4E band INTO the W4A/W3 blocks - the group order
; is EXPLICIT.  The pre-flight found NO PQ0E6E-class partial
; carrier for either segment - zero -zCSEG35C/-zCSEG44C tokens
; exist; the SEG27B.ASM stub bytes retire (SEG35C block lines
; 68-70, stub byte line 69; SEG44C block lines 125-127, stub
; byte line 126; empty SEGDEFs retained - the stub-byte
; retirement law; the SEG41C/SEG43C blocks in the same file are
; the in-file precedent).  The EXT27AV.ASM @Op44_2c2b$qnv trio
; (lines 377-379) retires name-matched, ATOMIC (the LINK-A
; provider; duplicate-public fatal otherwise); the EXT27A.ASM
; trio (lines 408-410) STAYS (LINK-B-ONLY, the W3A law).  See
; src2/target/w4e-manifest.md for the full choreography, the
; per-ord DD-flags note, census reconciliation, and the hub
; verdicts.
; WORD SEGDEF (start 0x174a even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

SEG35C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG35C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah ; 0x174a | st2@ (57,0x23f8) park @0x174b
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 08bh, 046h, 006h, 005h ; 0x1758 | st3@ (1,0x4106) park @0x1758
        DB 054h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x1766 | st3@ (18,0x00dd) park @0x176d
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 0ffh, 074h, 010h, 0ffh ; 0x1774
        DB 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ebh ; 0x1782 | st3@ (12,0x0b78) park @0x1788
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h ; 0x1790 | st3@ (4,0x2908) park @0x1798
        DB 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h ; 0x179e | st3@ (4,0x2908) park @0x17a6
        DB 0deh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0c0h, 0ffh ; 0x17ac
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h ; 0x17ba | st5@ (35,0x1798) park @0x17c0
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 0bch ; 0x17c8 | st2@ (57,0x23f8) park @0x17cb; st5@ (35,0x17a6) park @0x17c8
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh ; 0x17d6 | st5@ (35,0x17b4) park @0x17e2; st2@ (35,0x0000) park @0x17df; st3@ (1,0x4106) park @0x17d8
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 03ch, 000h, 074h ; 0x17e4 | st3@ (55,0x0000) park @0x17e5
        DB 010h, 08bh, 046h, 0c0h, 036h, 0a3h, 014h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x17f2
        DB 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 03ch, 001h, 0c4h, 05eh, 006h ; 0x1800
        DB 026h, 0c6h, 047h, 043h, 001h, 0c7h, 046h, 0cch, 006h, 000h, 01eh, 068h, 05eh, 026h ; 0x180e
        DB 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c7h ; 0x181c | st3@ (34,0x0e42) park @0x1822
        DB 086h, 04eh, 0ffh, 000h, 000h, 0c7h, 086h, 050h, 0ffh, 000h, 000h, 0c7h, 086h, 052h ; 0x182a
        DB 0ffh, 000h, 000h, 0c7h, 086h, 054h, 0ffh, 0ffh, 0ffh, 0c7h, 086h, 056h, 0ffh, 0ffh ; 0x1838
        DB 0ffh, 0c7h, 086h, 058h, 0ffh, 0ffh, 0ffh, 0c7h, 086h, 05ah, 0ffh, 000h, 000h, 0c7h ; 0x1846
        DB 086h, 05ch, 0ffh, 009h, 000h, 0c7h, 086h, 05eh, 0ffh, 000h, 000h, 0c7h, 086h, 060h ; 0x1854
        DB 0ffh, 000h, 000h, 0c7h, 086h, 062h, 0ffh, 000h, 000h, 0c7h, 086h, 064h, 0ffh, 000h ; 0x1862
        DB 000h, 0c7h, 086h, 06ah, 0ffh, 0ffh, 0ffh, 0c7h, 086h, 06eh, 0ffh, 001h, 000h, 0c7h ; 0x1870
        DB 086h, 068h, 0ffh, 0ffh, 0ffh, 0c7h, 086h, 06ch, 0ffh, 001h, 000h, 0c7h, 086h, 066h ; 0x187e
        DB 0ffh, 000h, 000h, 01eh, 068h, 066h, 026h, 016h, 08dh, 086h, 04eh, 0ffh, 050h, 0c4h ; 0x188c
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 038h, 001h, 083h, 0c4h, 008h, 0c7h, 086h, 066h ; 0x189a
        DB 0ffh, 001h, 000h, 0c7h, 086h, 05ch, 0ffh, 00eh, 000h, 066h, 0c7h, 086h, 042h, 0ffh ; 0x18a8
        DB 001h, 000h, 000h, 000h, 08dh, 0b6h, 04eh, 0ffh, 08ch, 0d0h, 08dh, 0beh, 070h, 0ffh ; 0x18b6
        DB 016h, 007h, 01eh, 08eh, 0d8h, 0fch, 0b9h, 011h, 000h, 0f3h, 0a5h, 01fh, 0c7h, 086h ; 0x18c4
        DB 07eh, 0ffh, 00bh, 000h, 066h, 08bh, 046h, 0f2h, 066h, 02bh, 086h, 042h, 0ffh, 066h ; 0x18d2
        DB 089h, 086h, 046h, 0ffh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 064h, 026h, 08bh, 047h ; 0x18e0
        DB 008h, 026h, 08bh, 057h, 006h, 083h, 0c2h, 02eh, 089h, 046h, 0beh, 089h, 056h, 0bch ; 0x18ee
        DB 0ffh, 076h, 0beh, 0ffh, 076h, 0bch, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh ; 0x18fc | st3@ (34,0x1486) park @0x1908
        DB 000h, 000h, 083h, 0c4h, 008h, 0c7h, 046h, 0cch, 00eh, 000h, 01eh, 068h, 06ch, 026h ; 0x190a
        DB 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h ; 0x1918 | st3@ (34,0x0e42) park @0x191e
        DB 056h, 0bah, 089h, 046h, 0b8h, 0ffh, 076h, 0bah, 0ffh, 076h, 0b8h, 016h, 08dh, 046h ; 0x1926
        DB 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh ; 0x1934 | st3@ (34,0x1486) park @0x1937
        DB 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 092h ; 0x1942 | st3@ (34,0x0f3c) park @0x1946
        DB 000h, 000h, 0c7h, 046h, 094h, 000h, 000h, 0c7h, 046h, 096h, 000h, 000h, 0c7h, 046h ; 0x1950
        DB 098h, 0ffh, 0ffh, 0c7h, 046h, 09ah, 0ffh, 0ffh, 0c7h, 046h, 09ch, 0ffh, 0ffh, 0c7h ; 0x195e
        DB 046h, 09eh, 000h, 000h, 0c7h, 046h, 0a0h, 009h, 000h, 0c7h, 046h, 0a2h, 000h, 000h ; 0x196c
        DB 0c7h, 046h, 0a4h, 000h, 000h, 0c7h, 046h, 0a6h, 000h, 000h, 0c7h, 046h, 0a8h, 000h ; 0x197a
        DB 000h, 0c7h, 046h, 0aeh, 0ffh, 0ffh, 0c7h, 046h, 0b2h, 001h, 000h, 0c7h, 046h, 0ach ; 0x1988
        DB 0ffh, 0ffh, 0c7h, 046h, 0b0h, 001h, 000h, 0c7h, 046h, 0aah, 000h, 000h, 01eh, 068h ; 0x1996
        DB 06fh, 026h, 016h, 08dh, 046h, 092h, 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh ; 0x19a4
        DB 038h, 001h, 083h, 0c4h, 008h, 0c7h, 046h, 0a0h, 00eh, 000h, 066h, 08bh, 046h, 0f2h ; 0x19b2
        DB 066h, 02bh, 086h, 042h, 0ffh, 066h, 02bh, 086h, 046h, 0ffh, 066h, 089h, 086h, 04ah ; 0x19c0
        DB 0ffh, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0b4h, 066h, 06ah, 003h, 016h, 08dh ; 0x19ce
        DB 086h, 042h, 0ffh, 050h, 016h, 08dh, 086h, 04eh, 0ffh, 050h, 0ffh, 076h, 0b6h, 0ffh ; 0x19dc
        DB 076h, 0b4h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh ; 0x19ea
        DB 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 014h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 03ch ; 0x19f8
        DB 000h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1a06 | st3@ (34,0x0f3c) park @0x1a0f
        DB 0c4h, 006h, 08bh, 046h, 0c0h, 036h, 0a3h, 014h, 000h, 05fh, 05eh, 08dh, 066h, 0feh ; 0x1a14
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h ; 0x1a22 | st3@ (4,0x2908) park @0x1a26
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h ; 0x1a30 | st3@ (4,0x294a) park @0x1a34
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h ; 0x1a3e | st3@ (4,0x294a) park @0x1a42
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h ; 0x1a4c
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h ; 0x1a5a | st5@ (35,0x1a34) park @0x1a64; st5@ (35,0x1a26) park @0x1a5c
        DB 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x1a68 | st2@ (57,0x23f8) park @0x1a6f; st5@ (35,0x1a42) park @0x1a6c
        DB 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh ; 0x1a76 | st2@ (35,0x0000) park @0x1a81; st3@ (1,0x4106) park @0x1a7c
        DB 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 01eh, 068h ; 0x1a84 | st3@ (55,0x0000) park @0x1a87; st5@ (35,0x1a50) park @0x1a84
        DB 075h, 026h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1a92 | st3@ (34,0x0e42) park @0x1a9a
        DB 008h, 0c7h, 046h, 0dch, 00eh, 000h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 076h, 008h ; 0x1aa0
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 056h, 008h ; 0x1aae | st3@ (34,0x0fa8) park @0x1ab2
        DB 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh ; 0x1abc
        DB 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch ; 0x1aca | st3@ (34,0x0f3c) park @0x1ace
        DB 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h ; 0x1ad8
        DB 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x1ae6 | st2@ (57,0x23f8) park @0x1af3
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x1af4 | st3@ (1,0x4106) park @0x1aff
        DB 000h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1b02 | st3@ (42,0x3502) park @0x1b0c
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh        ; 0x1b10

SEG35C  ENDS
        END
