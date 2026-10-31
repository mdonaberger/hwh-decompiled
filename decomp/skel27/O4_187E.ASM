; O4_187E.ASM - MAIN16.DLL ord-4 cell [0x187e,0x1a29) (427 B of 11791; seg 4 gid 0x1018, fn [0x187e,0x190b) + fn [0x190b,0x196a) + fn [0x196a,0x1a01) + fn [0x1a01,0x1a29)).
; Segment md5 1a95d09a1a9be709712cf6ca95b11539. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 14: st2 x4, st3 x10; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op4_ rows in any
; skel27 cell; the landed inbound demand is 1037
; records from 39 LANDED sources (by-st st3 1037;
; distinct target offsets 18; top 0x294a x587, 0x2908 x384, 0x2d35 x12, 0x2c69 x12) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O4_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; the
; SEG08C block then the SEG04C block as the wave-W4A group AFTER
; the wave-W3E group (uniform cost-rank order: ord 8 rank 42, then
; ord 4 rank 44; after the W1/W2/W3A/W3B/W3C/W3D/W3E groups - all
; between the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ in
; S27CUT-A.RSP); LINK A ONLY; SEG27A.ASM's SEG08C/SEG04C stub
; bytes retire (empty SEGDEFs retained - the stub-byte retirement
; law).  See src2/target/w4a-manifest.md for the full
; choreography, census reconciliation, and the hub verdicts.
; WORD SEGDEF (start 0x187e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG04C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG04C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah ; 0x187e | st2@ (57,0x01c6) park @0x187f
        DB 0ffh, 0ffh, 000h, 000h, 056h, 033h, 0f6h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah ; 0x188c | st3@ (1,0x4106) park @0x188c
        DB 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h ; 0x189a | st3@ (40,0x0cad) park @0x189f
        DB 0fch, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 00ch, 0ffh ; 0x18a8
        DB 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach ; 0x18b6 | st3@ (5,0x0b5b) park @0x18b9
        DB 0d0h, 010h, 083h, 0c4h, 008h, 066h, 083h, 0f8h, 0ffh, 074h, 005h, 0b8h, 001h, 000h ; 0x18c4
        DB 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 074h, 027h, 0ffh, 076h, 00eh, 0c4h, 05eh, 006h ; 0x18d2
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x18e0 | st3@ (40,0x0cad) park @0x18e9
        DB 0c4h, 004h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 02fh, 0f6h ; 0x18ee
        DB 083h, 0c4h, 00ah, 003h, 0f0h, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x18fc
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x190a | st2@ (57,0x01c6) park @0x190c
        DB 0ffh, 0ffh, 000h, 000h, 056h, 033h, 0f6h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah ; 0x1918 | st3@ (1,0x4106) park @0x1918
        DB 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 03bh, 056h ; 0x1926 | st3@ (40,0x0cad) park @0x192b
        DB 00ch, 075h, 02ch, 03bh, 046h, 00ah, 075h, 027h, 0ffh, 076h, 00eh, 0c4h, 05eh, 006h ; 0x1934
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1942 | st3@ (40,0x0cad) park @0x194b
        DB 0c4h, 004h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0cdh, 0f5h ; 0x1950
        DB 083h, 0c4h, 00ah, 003h, 0f0h, 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x195e | st2@ (57,0x01c6) park @0x196b
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x196c | st3@ (1,0x4106) park @0x1977
        DB 000h, 080h, 07eh, 00ah, 000h, 074h, 026h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0fah ; 0x197a
        DB 000h, 000h, 075h, 019h, 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x1988
        DB 0e8h, 018h, 003h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0fbh, 000h ; 0x1996
        DB 001h, 0ebh, 054h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0feh, 000h, 000h, 074h, 00eh ; 0x19a4
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 09ch, 008h, 083h, 0c4h, 004h ; 0x19b2
        DB 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0ffh, 000h, 000h, 074h, 00eh, 0ffh, 076h, 008h ; 0x19c0
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 07ah, 007h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h ; 0x19ce
        DB 026h, 080h, 0bfh, 0fbh, 000h, 000h, 074h, 017h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x19dc
        DB 090h, 00eh, 0e8h, 0c7h, 004h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h ; 0x19ea
        DB 0fbh, 000h, 000h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x19f8 | st2@ (57,0x01c6) park @0x1a02
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh ; 0x1a06 | st3@ (1,0x4106) park @0x1a0e
        DB 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1a14 | st3@ (40,0x0cad) park @0x1a1e
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh        ; 0x1a22

SEG04C  ENDS
        END
