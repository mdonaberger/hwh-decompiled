; O4_1427.ASM - MAIN16.DLL ord-4 cell [0x1427,0x16b2) (651 B of 11791; seg 4 gid 0x1018, fn [0x1427,0x166e) + fn [0x166e,0x16b2) - BYTE at the odd seam).
; Segment md5 1a95d09a1a9be709712cf6ca95b11539. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 11: st2 x2, st3 x9; far-call sites 0.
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
; BYTE SEGDEF (start 0x1427 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG04C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG04C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 018h, 000h, 09ah ; 0x1427 | st2@ (57,0x01c6) park @0x1428
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh ; 0x1435 | st3@ (12,0x1176) park @0x1442; st3@ (1,0x4106) park @0x1435
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h ; 0x1443
        DB 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 046h ; 0x1451 | st3@ (12,0x11df) park @0x1456
        DB 0f8h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x145f | st3@ (12,0x11fb) park @0x1467
        DB 004h, 03bh, 046h, 0f8h, 075h, 004h, 033h, 0c0h, 0ebh, 003h, 0b8h, 032h, 000h, 089h ; 0x146d
        DB 046h, 0f6h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0fch, 000h, 004h, 000h, 033h, 0ffh ; 0x147b
        DB 0e9h, 0b0h, 001h, 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h ; 0x1489
        DB 08bh, 087h, 0b6h, 000h, 026h, 00bh, 087h, 0b8h, 000h, 074h, 020h, 08bh, 0c7h, 0c1h ; 0x1497
        DB 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh, 0b7h, 0b8h, 000h, 026h, 0ffh ; 0x14a5
        DB 0b7h, 0b6h, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 064h, 003h, 083h, 0c4h ; 0x14b3
        DB 004h, 066h, 00fh, 0bfh, 0c7h, 0c4h, 05eh, 0fah, 066h, 026h, 03bh, 047h, 004h, 00fh ; 0x14c1
        DB 083h, 01fh, 001h, 066h, 00fh, 0bfh, 0c7h, 066h, 089h, 046h, 0ech, 066h, 0ffh, 076h ; 0x14cf
        DB 0ech, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x14dd | st3@ (24,0x0f0e) park @0x14e5
        DB 008h, 052h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 046h, 0f0h ; 0x14eb | st3@ (27,0x12da) park @0x14ef
        DB 08bh, 0dfh, 0c1h, 0e3h, 002h, 0ffh, 0b7h, 02ah, 04fh, 0ffh, 0b7h, 028h, 04fh, 08bh ; 0x14f9
        DB 046h, 0f0h, 003h, 046h, 0f6h, 050h, 08bh, 046h, 0f0h, 003h, 046h, 0f6h, 040h, 050h ; 0x1507
        DB 08bh, 046h, 0f0h, 003h, 046h, 0f6h, 050h, 08bh, 0dfh, 0c1h, 0e3h, 002h, 066h, 0ffh ; 0x1515
        DB 0b7h, 018h, 04fh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 060h, 003h, 083h, 0c4h ; 0x1523
        DB 00eh, 08bh, 0dfh, 0c1h, 0e3h, 002h, 0c4h, 076h, 006h, 003h, 0f3h, 026h, 089h, 094h ; 0x1531
        DB 0b8h, 000h, 026h, 089h, 084h, 0b6h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0fah ; 0x153f
        DB 000h, 000h, 074h, 022h, 06ah, 000h, 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h ; 0x154d
        DB 003h, 0d8h, 026h, 0ffh, 0b7h, 0b8h, 000h, 026h, 0ffh, 0b7h, 0b6h, 000h, 0c4h, 01eh ; 0x155b
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 06ch, 003h, 083h, 0c4h, 006h, 08bh, 0c7h, 003h, 0c0h ; 0x1569
        DB 0c4h, 05eh, 006h, 003h, 0d8h, 08bh, 046h, 0f0h, 003h, 046h, 0f6h, 026h, 089h, 087h ; 0x1577
        DB 0aeh, 000h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0fah, 000h, 000h, 075h, 05dh, 0c4h ; 0x1585
        DB 05eh, 006h, 026h, 039h, 0bfh, 0fch, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x1593
        DB 033h, 0c0h, 08bh, 0d7h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 003h, 087h ; 0x15a1
        DB 0aeh, 000h, 089h, 046h, 0eah, 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h ; 0x15af
        DB 0d8h, 026h, 08bh, 087h, 0a0h, 000h, 026h, 08bh, 097h, 09eh, 000h, 089h, 046h, 0e8h ; 0x15bd
        DB 089h, 056h, 0e6h, 0ffh, 076h, 0eah, 0c4h, 05eh, 0e6h, 026h, 0ffh, 077h, 00ah, 026h ; 0x15cb
        DB 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h ; 0x15d9
        DB 0c4h, 05eh, 0e6h, 026h, 0c6h, 047h, 00eh, 000h, 0ebh, 04ah, 08bh, 0c7h, 003h, 0c0h ; 0x15e7
        DB 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 087h, 0aeh, 000h, 001h, 000h, 08bh, 0c7h ; 0x15f5
        DB 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 08bh, 087h, 0a0h, 000h, 026h ; 0x1603
        DB 08bh, 097h, 09eh, 000h, 089h, 046h, 0f4h, 089h, 056h, 0f2h, 06ah, 001h, 0c4h, 05eh ; 0x1611
        DB 0f2h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x161f
        DB 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0f2h, 026h, 0c6h, 047h, 00eh, 000h ; 0x162d
        DB 047h, 083h, 0ffh, 004h, 00fh, 08ch, 049h, 0feh, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x163b
        DB 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 0ffh ; 0x1649 | st3@ (12,0x0784) park @0x164d
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e0h, 0fch, 083h, 0c4h, 00ah, 033h, 0c0h ; 0x1657
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x1665 | st2@ (57,0x01c6) park @0x166f
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh ; 0x1673 | st3@ (1,0x4106) park @0x167c
        DB 076h, 00ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah ; 0x1681
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x168f | st3@ (40,0x0cad) park @0x168f
        DB 006h, 00eh, 0e8h, 085h, 0fdh, 083h, 0c4h, 00ah, 089h, 046h, 0fch, 08bh, 046h, 0fch ; 0x169d
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh        ; 0x16ab

SEG04C  ENDS
        END
