; O8_1550.ASM - MAIN16.DLL ord-8 cell [0x1550,0x1610) (192 B of 9192; seg 8 gid 0x1038, fn [0x1550,0x15c0) + tail run [0x15c0,0x1610)).
; Segment md5 3e49b65f8d6b0e534a71e5f2c45879f4. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 12: st2 x1, st2+add x1, st3 x7, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op8_ rows in any
; skel27 cell; the landed inbound demand is 197
; records from 27 LANDED sources (by-st st2 87 / st3 68 / st5 42;
; distinct target offsets 47; top 0x1a05 x50, 0x1bf3 x34, 0x19d1 x26, 0x1bbf x18) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O8_ cells take the provider PUBLICs at that round).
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
; WORD SEGDEF (start 0x1550 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG08C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG08C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1550 | st3@ (1,0x4106) park @0x155d; st2@ (57,0x04e4) park @0x1551
        DB 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 017h, 09ah, 0ffh ; 0x155e | st3@ (1,0x402a) park @0x156b
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h ; 0x156c
        DB 074h, 034h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x157a | st3@ (19,0x1518) park @0x1583
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h ; 0x1588 | st2@ (8,0x212f) park @0x1591
        DB 037h, 021h, 06ah, 002h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 04ah, 04fh ; 0x1596
        DB 0ffh, 036h, 048h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 066h, 036h ; 0x15a4 | st3@ (6,0x05a0) park @0x15a9
        DB 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x15b2
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x15c0 | st3@ (4,0x2908) park @0x15c0
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0deh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x15ce | st3@ (4,0x2908) park @0x15ce
        DB 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0dah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x15dc | st3@ (8,0x1c0e) park @0x15dc
        DB 000h, 000h, 000h, 000h, 0bch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x15ea | st5@ (8,0x15c0) park @0x15f6
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h ; 0x15f8 | st5@ (8,0x15ce) park @0x15fe
        DB 0ffh, 0ffh, 016h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh ; 0x1606 | st5@ (8,0x15dc) park @0x160e

SEG08C  ENDS
        END
