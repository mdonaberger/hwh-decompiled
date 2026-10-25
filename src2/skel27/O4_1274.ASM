; O4_1274.ASM - MAIN16.DLL ord-4 cell [0x1274,0x1427) (435 B of 11791; seg 4 gid 0x1018, fn [0x1274,0x130d) + fn [0x130d,0x1340) + fn [0x1340,0x1427)).
; Segment md5 1a95d09a1a9be709712cf6ca95b11539. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 13: st2 x3, st3 x10; far-call sites 0.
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
; WORD SEGDEF (start 0x1274 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG04C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG04C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1274 | st3@ (1,0x4106) park @0x1281; st2@ (57,0x01c6) park @0x1275
        DB 0ffh, 000h, 000h, 0ffh, 076h, 00eh, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 008h, 005h ; 0x1282
        DB 008h, 000h, 026h, 0ffh, 077h, 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x1290
        DB 0e8h, 04ch, 0fbh, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h ; 0x129e
        DB 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 03bh, 056h, 00ch ; 0x12ac | st3@ (40,0x0cad) park @0x12b0
        DB 075h, 04bh, 03bh, 046h, 00ah, 075h, 046h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 015h ; 0x12ba
        DB 08bh, 046h, 006h, 005h, 048h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x12c8 | st3@ (27,0x1c36) park @0x12d3
        DB 000h, 083h, 0c4h, 006h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h ; 0x12d6
        DB 06ah, 0ffh, 066h, 06ah, 000h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 023h, 026h, 0ffh ; 0x12e4
        DB 077h, 021h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 09ah ; 0x12f2
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x1300 | st3@ (2,0x0d71) park @0x1300
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x130e | st3@ (1,0x4106) park @0x131a; st2@ (57,0x01c6) park @0x130e
        DB 000h, 000h, 08bh, 046h, 00ah, 005h, 00eh, 000h, 0ffh, 076h, 00ch, 050h, 08bh, 046h ; 0x131c
        DB 006h, 005h, 073h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x132a | st3@ (27,0x1c99) park @0x1333
        DB 0c4h, 008h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x1338 | st2@ (57,0x01c6) park @0x1341
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h ; 0x1346 | st3@ (1,0x4106) park @0x134e
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh ; 0x1354 | st3@ (40,0x0cad) park @0x1360
        DB 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1362 | st3@ (12,0x07a4) park @0x136a
        DB 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 033h, 0f6h, 0ebh, 02dh, 066h, 00fh, 0bfh ; 0x1370
        DB 0c6h, 066h, 089h, 046h, 0f6h, 066h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x137e
        DB 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 03bh, 056h, 00ch, 075h, 00dh ; 0x138c | st3@ (24,0x0f0e) park @0x138e
        DB 03bh, 046h, 00ah, 075h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 0b7h, 0fch, 000h, 046h ; 0x139a
        DB 083h, 0feh, 004h, 07ch, 0ceh, 033h, 0f6h, 0ebh, 066h, 0c4h, 05eh, 006h, 026h, 080h ; 0x13a8
        DB 0bfh, 0fah, 000h, 000h, 075h, 05ah, 0c4h, 05eh, 006h, 026h, 039h, 0b7h, 0fch, 000h ; 0x13b6
        DB 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08bh, 0d6h, 003h, 0d2h, 0c4h ; 0x13c4
        DB 05eh, 006h, 003h, 0dah, 026h, 003h, 087h, 0aeh, 000h, 08bh, 0f8h, 08bh, 0c6h, 0c1h ; 0x13d2
        DB 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 08bh, 087h, 0a0h, 000h, 026h, 08bh ; 0x13e0
        DB 097h, 09eh, 000h, 089h, 046h, 0f4h, 089h, 056h, 0f2h, 057h, 0c4h, 05eh, 0f2h, 026h ; 0x13ee
        DB 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh ; 0x13fc
        DB 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0f2h, 026h, 0c6h, 047h, 00eh, 000h, 046h, 083h ; 0x140a
        DB 0feh, 004h, 07ch, 095h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1418
        DB 0cbh                                            ; 0x1426

SEG04C  ENDS
        END
