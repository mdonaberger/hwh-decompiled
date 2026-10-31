; O4_0403.ASM - MAIN16.DLL ord-4 cell [0x0403,0x0aa3) (1696 B of 11791; seg 4 gid 0x1018, run [0x0403,0x0aa3) - BYTE at the odd seam).
; Segment md5 1a95d09a1a9be709712cf6ca95b11539. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 49: st2 x8, st3 x28, st5 x13; far-call sites 0.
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
; BYTE SEGDEF (start 0x0403 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG04C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG04C

        DB 0c8h, 068h, 0bah, 003h, 0c4h, 05eh, 0c8h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h ; 0x0403
        DB 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh ; 0x0411
        DB 0c8h, 026h, 0c6h, 047h, 00eh, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 036h, 086h ; 0x041f
        DB 003h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 027h, 089h, 046h, 0c6h, 089h ; 0x042d
        DB 056h, 0c4h, 06ah, 001h, 0c4h, 05eh, 0c4h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h ; 0x043b
        DB 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh ; 0x0449
        DB 0c4h, 026h, 0c6h, 047h, 00eh, 000h, 0c7h, 046h, 0beh, 008h, 008h, 0c7h, 046h, 0c0h ; 0x0457
        DB 09ch, 09ch, 0c7h, 046h, 0c2h, 0d6h, 0d6h, 016h, 08dh, 046h, 0beh, 050h, 0c4h, 05eh ; 0x0465
        DB 006h, 026h, 0ffh, 077h, 036h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 098h, 001h ; 0x0473
        DB 083h, 0c4h, 006h, 08bh, 046h, 014h, 005h, 01ah, 000h, 089h, 046h, 0b6h, 08bh, 046h ; 0x0481
        DB 012h, 005h, 007h, 000h, 089h, 046h, 0b8h, 08bh, 046h, 0b6h, 005h, 014h, 000h, 089h ; 0x048f
        DB 046h, 0bah, 08bh, 046h, 0b8h, 005h, 09ch, 000h, 089h, 046h, 0bch, 016h, 08dh, 046h ; 0x049d
        DB 0b6h, 050h, 08bh, 046h, 006h, 005h, 048h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x04ab | st3@ (27,0x1a18) park @0x04b8
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 068h, 0ffh ; 0x04b9 | st2@ (4,0x0000) park @0x04c6
        DB 0ffh, 068h, 0ffh, 0ffh, 08bh, 046h, 006h, 005h, 048h, 000h, 0ffh, 076h, 008h, 050h ; 0x04c7 | st5@ (4,0x212d) park @0x04c9
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 08bh, 046h, 014h, 005h, 01ah, 000h ; 0x04d5 | st3@ (27,0x1d7b) park @0x04d6
        DB 089h, 046h, 0aeh, 08bh, 046h, 012h, 005h, 0abh, 000h, 089h, 046h, 0b0h, 08bh, 046h ; 0x04e3
        DB 0aeh, 005h, 014h, 000h, 089h, 046h, 0b2h, 08bh, 046h, 0b0h, 005h, 082h, 000h, 089h ; 0x04f1
        DB 046h, 0b4h, 016h, 08dh, 046h, 0aeh, 050h, 08bh, 046h, 006h, 005h, 073h, 000h, 0ffh ; 0x04ff
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ffh, 076h, 008h ; 0x050d | st3@ (27,0x1a18) park @0x0511
        DB 0ffh, 076h, 006h, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 08bh, 046h, 006h, 005h, 073h ; 0x051b | st5@ (4,0x2236) park @0x0522; st2@ (4,0x0000) park @0x051f
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 0c7h ; 0x0529 | st3@ (27,0x1d7b) park @0x052f
        DB 086h, 078h, 0ffh, 000h, 000h, 0c7h, 086h, 07ah, 0ffh, 000h, 000h, 0c7h, 086h, 07ch ; 0x0537
        DB 0ffh, 000h, 000h, 0c7h, 086h, 07eh, 0ffh, 0ffh, 0ffh, 0c7h, 046h, 080h, 0ffh, 0ffh ; 0x0545
        DB 0c7h, 046h, 082h, 0ffh, 0ffh, 0c7h, 046h, 084h, 000h, 000h, 0c7h, 046h, 086h, 009h ; 0x0553
        DB 000h, 0c7h, 046h, 088h, 000h, 000h, 0c7h, 046h, 08ah, 000h, 000h, 0c7h, 046h, 08ch ; 0x0561
        DB 000h, 000h, 0c7h, 046h, 08eh, 000h, 000h, 0c7h, 046h, 094h, 0ffh, 0ffh, 0c7h, 046h ; 0x056f
        DB 098h, 001h, 000h, 0c7h, 046h, 092h, 0ffh, 0ffh, 0c7h, 046h, 096h, 001h, 000h, 0c7h ; 0x057d
        DB 046h, 090h, 000h, 000h, 083h, 04eh, 090h, 010h, 0c7h, 046h, 086h, 00ch, 000h, 08bh ; 0x058b
        DB 046h, 014h, 005h, 007h, 000h, 089h, 046h, 0a6h, 08bh, 046h, 012h, 005h, 00eh, 000h ; 0x0599
        DB 089h, 046h, 0a8h, 08bh, 046h, 0a6h, 005h, 014h, 000h, 089h, 046h, 0aah, 08bh, 046h ; 0x05a7
        DB 0a8h, 005h, 096h, 000h, 089h, 046h, 0ach, 06ah, 014h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x05b5 | st3@ (1,0x402a) park @0x05bf
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 033h, 0c7h ; 0x05c3
        DB 046h, 0d8h, 00eh, 000h, 06ah, 000h, 01eh, 068h, 0ceh, 001h, 08dh, 046h, 0a6h, 08ch ; 0x05d1
        DB 0d2h, 0b9h, 008h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x05df | st3@ (1,0x47eb) park @0x05e4
        DB 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 012h, 066h, 036h, 0ffh, 00eh, 010h ; 0x05ed | st3@ (2,0x01c9) park @0x05ef
        DB 000h, 0c7h, 046h, 0d8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah ; 0x05fb
        DB 0c4h, 05eh, 006h, 026h, 089h, 057h, 03ah, 026h, 089h, 047h, 038h, 066h, 06ah, 0ffh ; 0x0609
        DB 066h, 06ah, 000h, 016h, 08dh, 086h, 078h, 0ffh, 050h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x0617
        DB 077h, 03ah, 026h, 0ffh, 077h, 038h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h ; 0x0625 | st3@ (2,0x0dba) park @0x062c
        DB 0c7h, 046h, 086h, 00ah, 000h, 08bh, 046h, 014h, 005h, 002h, 000h, 089h, 046h, 0a6h ; 0x0633
        DB 08bh, 046h, 012h, 005h, 0b3h, 000h, 089h, 046h, 0a8h, 08bh, 046h, 0a6h, 005h, 014h ; 0x0641
        DB 000h, 089h, 046h, 0aah, 08bh, 046h, 0a8h, 005h, 096h, 000h, 089h, 046h, 0ach, 06ah ; 0x064f
        DB 014h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h ; 0x065d | st3@ (1,0x402a) park @0x065f
        DB 0f6h, 00bh, 0c2h, 074h, 032h, 0c7h, 046h, 0d8h, 01eh, 000h, 06ah, 000h, 066h, 06ah ; 0x066b
        DB 000h, 08dh, 046h, 0a6h, 08ch, 0d2h, 0b9h, 008h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0679 | st3@ (1,0x47eb) park @0x0683
        DB 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 012h ; 0x0687 | st3@ (2,0x01c9) park @0x068e
        DB 066h, 036h, 0ffh, 00eh, 010h, 000h, 0c7h, 046h, 0d8h, 016h, 000h, 0ebh, 000h, 08bh ; 0x0695
        DB 056h, 0f8h, 08bh, 046h, 0f6h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 03eh, 026h, 089h ; 0x06a3
        DB 047h, 03ch, 066h, 06ah, 0ffh, 066h, 06ah, 000h, 016h, 08dh, 086h, 078h, 0ffh, 050h ; 0x06b1
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 03eh, 026h, 0ffh, 077h, 03ch, 09ah, 0ffh, 0ffh ; 0x06bf | st3@ (2,0x0dba) park @0x06cb
        DB 000h, 000h, 083h, 0c4h, 010h, 08bh, 046h, 014h, 005h, 00dh, 000h, 089h, 046h, 0a6h ; 0x06cd
        DB 08bh, 046h, 012h, 005h, 0b3h, 000h, 089h, 046h, 0a8h, 08bh, 046h, 0a6h, 005h, 014h ; 0x06db
        DB 000h, 089h, 046h, 0aah, 08bh, 046h, 0a8h, 005h, 096h, 000h, 089h, 046h, 0ach, 06ah ; 0x06e9
        DB 014h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0f4h, 089h, 046h ; 0x06f7 | st3@ (1,0x402a) park @0x06f9
        DB 0f2h, 00bh, 0c2h, 074h, 032h, 0c7h, 046h, 0d8h, 02eh, 000h, 06ah, 000h, 066h, 06ah ; 0x0705
        DB 000h, 08dh, 046h, 0a6h, 08ch, 0d2h, 0b9h, 008h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0713 | st3@ (1,0x47eb) park @0x071d
        DB 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 012h ; 0x0721 | st3@ (2,0x01c9) park @0x0728
        DB 066h, 036h, 0ffh, 00eh, 010h, 000h, 0c7h, 046h, 0d8h, 026h, 000h, 0ebh, 000h, 08bh ; 0x072f
        DB 056h, 0f4h, 08bh, 046h, 0f2h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 042h, 026h, 089h ; 0x073d
        DB 047h, 040h, 066h, 06ah, 0ffh, 066h, 06ah, 000h, 016h, 08dh, 086h, 078h, 0ffh, 050h ; 0x074b
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h, 09ah, 0ffh, 0ffh ; 0x0759 | st3@ (2,0x0dba) park @0x0765
        DB 000h, 000h, 083h, 0c4h, 010h, 08bh, 046h, 0b6h, 089h, 046h, 09eh, 08bh, 046h, 0b8h ; 0x0767
        DB 089h, 046h, 0a0h, 08bh, 046h, 0bah, 089h, 046h, 0a2h, 08bh, 046h, 0bch, 089h, 046h ; 0x0775
        DB 0a4h, 083h, 046h, 0a0h, 00ah, 083h, 046h, 0a4h, 00ah, 06ah, 014h, 09ah, 0ffh, 0ffh ; 0x0783 | st3@ (1,0x402a) park @0x078f
        DB 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 00bh, 0c2h, 074h ; 0x0791
        DB 032h, 0c7h, 046h, 0d8h, 03eh, 000h, 06ah, 000h, 066h, 06ah, 000h, 08dh, 046h, 09eh ; 0x079f
        DB 08ch, 0d2h, 0b9h, 008h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 0f0h, 0ffh ; 0x07ad | st3@ (1,0x47eb) park @0x07b3
        DB 076h, 0eeh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 012h, 066h, 036h, 0ffh, 00eh ; 0x07bb | st3@ (2,0x01c9) park @0x07be
        DB 010h, 000h, 0c7h, 046h, 0d8h, 036h, 000h, 0ebh, 000h, 08bh, 056h, 0f0h, 08bh, 046h ; 0x07c9
        DB 0eeh, 0c4h, 05eh, 006h, 026h, 089h, 057h, 046h, 026h, 089h, 047h, 044h, 066h, 06ah ; 0x07d7
        DB 0ffh, 066h, 06ah, 000h, 016h, 08dh, 086h, 078h, 0ffh, 050h, 0c4h, 05eh, 006h, 026h ; 0x07e5
        DB 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x07f3 | st3@ (2,0x0dba) park @0x07fb
        DB 010h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0f9h, 000h, 001h, 06ah, 000h, 08bh, 046h ; 0x0801
        DB 006h, 005h, 073h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x080f | st3@ (27,0x1a68) park @0x0818
        DB 0c4h, 006h, 033h, 0ffh, 0e9h, 0b4h, 000h, 06ah, 00fh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x081d | st3@ (1,0x402a) park @0x0827
        DB 083h, 0c4h, 002h, 089h, 056h, 0ech, 089h, 046h, 0eah, 00bh, 0c2h, 074h, 03ah, 0c7h ; 0x082b
        DB 046h, 0d8h, 04eh, 000h, 08bh, 046h, 014h, 005h, 002h, 000h, 050h, 08bh, 0dfh, 003h ; 0x0839
        DB 0dbh, 08bh, 087h, 0c6h, 001h, 003h, 046h, 012h, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0847
        DB 006h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0855 | st3@ (12,0x1c58) park @0x085d
        DB 00ch, 066h, 036h, 083h, 02eh, 010h, 000h, 003h, 0c7h, 046h, 0d8h, 046h, 000h, 0ebh ; 0x0863
        DB 000h, 08bh, 056h, 0ech, 08bh, 046h, 0eah, 08bh, 0dfh, 0c1h, 0e3h, 002h, 0c4h, 076h ; 0x0871
        DB 006h, 003h, 0f3h, 026h, 089h, 094h, 0a0h, 000h, 026h, 089h, 084h, 09eh, 000h, 08bh ; 0x087f
        DB 0c7h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 087h, 0aeh, 000h, 001h ; 0x088d
        DB 000h, 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 087h ; 0x089b
        DB 0b8h, 000h, 000h, 000h, 026h, 0c7h, 087h, 0b6h, 000h, 000h, 000h, 08bh, 0dfh, 003h ; 0x08a9
        DB 0dbh, 08bh, 087h, 0c6h, 001h, 003h, 046h, 012h, 08bh, 0dfh, 0c1h, 0e3h, 002h, 089h ; 0x08b7
        DB 087h, 01ah, 04fh, 08bh, 0dfh, 0c1h, 0e3h, 002h, 08bh, 046h, 014h, 005h, 002h, 000h ; 0x08c5
        DB 089h, 087h, 018h, 04fh, 047h, 083h, 0ffh, 004h, 00fh, 08ch, 045h, 0ffh, 0c4h, 05eh ; 0x08d3
        DB 006h, 026h, 0c7h, 087h, 0fch, 000h, 004h, 000h, 0c7h, 006h, 02ah, 04fh, 0ffh, 0ffh ; 0x08e1 | st2@ (4,0x0000) park @0x08ed
        DB 0c7h, 006h, 028h, 04fh, 0ffh, 0ffh, 0c7h, 006h, 02eh, 04fh, 0ffh, 0ffh, 0c7h, 006h ; 0x08ef | st2@ (4,0x0000) park @0x08f9; st5@ (4,0x2466) park @0x08f3
        DB 02ch, 04fh, 0ffh, 0ffh, 0c7h, 006h, 032h, 04fh, 0ffh, 0ffh, 0c7h, 006h, 030h, 04fh ; 0x08fd | st2@ (4,0x0000) park @0x0905; st5@ (4,0x248d) park @0x08ff
        DB 0ffh, 0ffh, 0c7h, 006h, 036h, 04fh, 0ffh, 0ffh, 0c7h, 006h, 034h, 04fh, 0ffh, 0ffh ; 0x090b | st5@ (4,0x24db) park @0x0917; st2@ (4,0x0000) park @0x0911; st5@ (4,0x24b4) park @0x090b
        DB 08bh, 046h, 012h, 005h, 00fh, 002h, 089h, 046h, 09ch, 08bh, 046h, 014h, 005h, 002h ; 0x0919
        DB 000h, 089h, 046h, 09ah, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 068h, 09eh, 003h, 068h ; 0x0927 | st5@ (4,0x2583) park @0x092f; st2@ (4,0x0000) park @0x092c
        DB 09dh, 003h, 068h, 09ch, 003h, 066h, 0ffh, 076h, 09ah, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x0935
        DB 0ffh, 09fh, 060h, 003h, 083h, 0c4h, 00eh, 0c4h, 05eh, 006h, 026h, 089h, 097h, 0c8h ; 0x0943
        DB 000h, 026h, 089h, 087h, 0c6h, 000h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h ; 0x0951
        DB 0c8h, 000h, 026h, 0ffh, 0b7h, 0c6h, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh ; 0x095f
        DB 068h, 003h, 083h, 0c4h, 006h, 08bh, 046h, 012h, 005h, 044h, 002h, 089h, 046h, 09ch ; 0x096d
        DB 08bh, 046h, 014h, 005h, 002h, 000h, 089h, 046h, 09ah, 068h, 0ffh, 0ffh, 068h, 0ffh ; 0x097b | st5@ (4,0x269c) park @0x0988; st2@ (4,0x0000) park @0x0985
        DB 0ffh, 068h, 0a1h, 003h, 068h, 0a0h, 003h, 068h, 09fh, 003h, 066h, 0ffh, 076h, 09ah ; 0x0989
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 060h, 003h, 083h, 0c4h, 00eh, 0c4h, 05eh ; 0x0997
        DB 006h, 026h, 089h, 097h, 0cch, 000h, 026h, 089h, 087h, 0cah, 000h, 06ah, 000h, 0c4h ; 0x09a5
        DB 05eh, 006h, 026h, 0ffh, 0b7h, 0cch, 000h, 026h, 0ffh, 0b7h, 0cah, 000h, 0c4h, 01eh ; 0x09b3
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 068h, 003h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h ; 0x09c1
        DB 0c6h, 087h, 0feh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0ffh, 000h, 000h ; 0x09cf
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0a4h, 012h, 083h, 0c4h, 004h ; 0x09dd
        DB 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 046h, 0cch, 036h, 0a3h, 014h, 000h, 08bh ; 0x09eb
        DB 056h, 008h, 08bh, 046h, 006h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x09f9
        DB 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0a07 | st3@ (2,0x1c54) park @0x0a07
        DB 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0a15 | st3@ (2,0x1c54) park @0x0a15
        DB 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0f2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0a23 | st3@ (2,0x1c54) park @0x0a23
        DB 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0a31 | st3@ (2,0x1c54) park @0x0a31
        DB 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0eah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0a3f | st3@ (4,0x295d) park @0x0a3f
        DB 000h, 000h, 000h, 000h, 0cch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0a4d
        DB 006h, 000h, 005h, 000h, 0ffh, 0ffh, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x0a5b | st5@ (4,0x0a07) park @0x0a61
        DB 0ffh, 0ffh, 016h, 000h, 005h, 000h, 0ffh, 0ffh, 0ffh, 0ffh, 000h, 000h, 005h, 000h ; 0x0a69 | st5@ (4,0x0a15) park @0x0a71
        DB 000h, 000h, 0ffh, 0ffh, 026h, 000h, 005h, 000h, 0ffh, 0ffh, 0ffh, 0ffh, 000h, 000h ; 0x0a77 | st5@ (4,0x0a23) park @0x0a81
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 036h, 000h, 005h, 000h, 0ffh, 0ffh, 0ffh, 0ffh ; 0x0a85 | st5@ (4,0x0a31) park @0x0a91
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 046h, 000h, 005h, 000h, 0ffh, 0ffh ; 0x0a93
        DB 0ffh, 0ffh                                      ; 0x0aa1 | st5@ (4,0x0a3f) park @0x0aa1

SEG04C  ENDS
        END
