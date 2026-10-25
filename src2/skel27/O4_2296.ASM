; O4_2296.ASM - MAIN16.DLL ord-4 cell [0x2296,0x2502) (620 B of 11791; seg 4 gid 0x1018, fn [0x23d0,0x2466) + fn [0x2466,0x248d) + fn [0x248d,0x24b4) + fn [0x24b4,0x24db) + fn [0x24db,0x2502) + head run [0x2296,0x23d0)).
; Segment md5 1a95d09a1a9be709712cf6ca95b11539. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 23: st2 x5, st3 x18; far-call sites 0.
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
; WORD SEGDEF (start 0x2296 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG04C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG04C

        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 08bh, 046h, 008h, 08bh, 056h ; 0x2296
        DB 006h, 083h, 0c2h, 073h, 089h, 046h, 0f8h, 089h, 056h, 0f6h, 0c4h, 05eh, 0f6h, 066h ; 0x22a4
        DB 026h, 00fh, 0bfh, 047h, 021h, 066h, 089h, 046h, 0f2h, 066h, 0ffh, 076h, 0f2h, 08bh ; 0x22b2
        DB 046h, 0f6h, 005h, 005h, 000h, 0ffh, 076h, 0f8h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x22c0 | st3@ (24,0x0f0e) park @0x22ca
        DB 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x22ce | st3@ (30,0x1c3f) park @0x22d8
        DB 08bh, 0f8h, 0beh, 001h, 000h, 0e9h, 0d1h, 000h, 056h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x22dc | st3@ (30,0x1c73) park @0x22e6
        DB 083h, 0c4h, 002h, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 08bh, 046h, 0f0h, 08bh, 056h ; 0x22ea
        DB 0eeh, 083h, 0c2h, 00eh, 089h, 046h, 0ech, 089h, 056h, 0eah, 066h, 08bh, 046h, 0eah ; 0x22f8
        DB 066h, 089h, 046h, 0e6h, 0c4h, 05eh, 0e6h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h ; 0x2306
        DB 046h, 0e2h, 0ffh, 076h, 0e4h, 0ffh, 076h, 0e2h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h ; 0x2314
        DB 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00bh ; 0x2322 | st3@ (1,0x0ef4) park @0x2328
        DB 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 074h, 076h ; 0x2330
        DB 0c4h, 05eh, 0eeh, 026h, 083h, 07fh, 008h, 000h, 074h, 06ch, 0c4h, 01eh, 04ch, 04fh ; 0x233e
        DB 026h, 08bh, 047h, 014h, 03dh, 001h, 000h, 074h, 023h, 03dh, 002h, 000h, 074h, 002h ; 0x234c
        DB 0ebh, 04dh, 0c4h, 05eh, 0eeh, 026h, 0ffh, 077h, 008h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x235a
        DB 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x2368 | st3@ (42,0x24cb) park @0x236f
        DB 0ebh, 033h, 0c4h, 05eh, 0eeh, 026h, 0ffh, 077h, 008h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x2376
        DB 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x2384 | st3@ (40,0x0cad) park @0x238b
        DB 052h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah ; 0x2392
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0ebh, 002h, 0ebh, 000h, 05fh, 05eh, 08dh ; 0x23a0 | st3@ (43,0x045b) park @0x23a0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 046h, 03bh, 0f7h, 00fh, 08eh, 029h, 0ffh, 01eh ; 0x23ae
        DB 068h, 0dah, 001h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05fh, 05eh, 08dh ; 0x23bc | st3@ (29,0x1963) park @0x23c0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x23ca | st2@ (57,0x01c6) park @0x23d1
        DB 08eh, 0d8h, 0b8h, 00ch, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 046h, 006h ; 0x23d8 | st3@ (1,0x4106) park @0x23de
        DB 005h, 073h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x23e6 | st3@ (27,0x1968) park @0x23ee
        DB 004h, 09ah, 0ffh, 0ffh, 000h, 000h, 08bh, 0f0h, 066h, 0c7h, 046h, 0fah, 001h, 000h ; 0x23f4 | st3@ (30,0x1c3f) park @0x23f6
        DB 000h, 000h, 0ebh, 03ch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x2402 | st3@ (30,0x1c73) park @0x240a
        DB 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 08bh, 046h, 0f8h, 08bh, 056h, 0f6h, 083h ; 0x2410
        DB 0c2h, 00eh, 089h, 046h, 0f4h, 089h, 056h, 0f2h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x241e
        DB 08bh, 046h, 006h, 005h, 073h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x242c | st3@ (27,0x18b2) park @0x2437
        DB 000h, 083h, 0c4h, 008h, 066h, 0ffh, 046h, 0fah, 066h, 00fh, 0bfh, 0c6h, 066h, 03bh ; 0x243a
        DB 046h, 0fah, 07dh, 0bah, 08bh, 046h, 006h, 005h, 073h, 000h, 0ffh, 076h, 008h, 050h ; 0x2448
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x2456 | st3@ (27,0x1ae2) park @0x2457
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2464 | st2@ (57,0x01c6) park @0x2467
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 000h, 0ffh, 036h, 03ah, 04fh, 0ffh, 036h, 038h ; 0x2472 | st3@ (1,0x4106) park @0x2473
        DB 04fh, 090h, 00eh, 0e8h, 07ch, 000h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x2480
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x248e | st3@ (1,0x4106) park @0x249a; st2@ (57,0x01c6) park @0x248e
        DB 000h, 000h, 06ah, 001h, 0ffh, 036h, 03ah, 04fh, 0ffh, 036h, 038h, 04fh, 090h, 00eh ; 0x249c
        DB 0e8h, 055h, 000h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x24aa | st2@ (57,0x01c6) park @0x24b5
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah ; 0x24b8 | st3@ (1,0x4106) park @0x24c1
        DB 002h, 0ffh, 036h, 03ah, 04fh, 0ffh, 036h, 038h, 04fh, 090h, 00eh, 0e8h, 02eh, 000h ; 0x24c6
        DB 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x24d4 | st2@ (57,0x01c6) park @0x24dc
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 003h, 0ffh, 036h ; 0x24e2 | st3@ (1,0x4106) park @0x24e8
        DB 03ah, 04fh, 0ffh, 036h, 038h, 04fh, 090h, 00eh, 0e8h, 007h, 000h, 083h, 0c4h, 006h ; 0x24f0
        DB 01fh, 05dh, 04dh, 0cbh                          ; 0x24fe

SEG04C  ENDS
        END
