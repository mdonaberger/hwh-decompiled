; O4_26DB.ASM - MAIN16.DLL ord-4 cell [0x26db,0x28b9) (478 B of 11791; seg 4 gid 0x1018, fn [0x2790,0x27c0) + fn [0x27c0,0x2857) + fn [0x2857,0x2889) + head run [0x26db,0x2790) + tail run [0x2889,0x28b9) - BYTE at the odd seam).
; Segment md5 1a95d09a1a9be709712cf6ca95b11539. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 16: st2 x3, st3 x13; far-call sites 0.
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
; BYTE SEGDEF (start 0x26db ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG04C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG04C

        DB 06ah, 026h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h ; 0x26db | st3@ (1,0x402a) park @0x26de
        DB 046h, 0fah, 00bh, 0c2h, 074h, 024h, 0c7h, 046h, 0e4h, 00eh, 000h, 068h, 0cah, 000h ; 0x26e9
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x26f7 | st3@ (15,0x10f6) park @0x26fe
        DB 066h, 036h, 083h, 02eh, 010h, 000h, 003h, 0c7h, 046h, 0e4h, 006h, 000h, 0ebh, 000h ; 0x2705
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 016h, 05ah, 04fh, 0a3h, 058h, 04fh, 0ffh ; 0x2713
        DB 036h, 05ah, 04fh, 0ffh, 036h, 058h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x2721 | st3@ (7,0x035c) park @0x2729
        DB 004h, 066h, 0a1h, 058h, 04fh, 066h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h ; 0x272f
        DB 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h ; 0x273d | st3@ (55,0x030b) park @0x2748
        DB 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h ; 0x274b
        DB 0c7h, 046h, 0e4h, 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h ; 0x2759
        DB 05eh, 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e4h ; 0x2767
        DB 016h, 000h, 0ebh, 000h, 066h, 0c7h, 006h, 058h, 04fh, 000h, 000h, 000h, 000h, 08bh ; 0x2775
        DB 046h, 0d8h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x2783
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x2791 | st3@ (1,0x4106) park @0x279d; st2@ (57,0x01c6) park @0x2791
        DB 000h, 000h, 08bh, 046h, 00ah, 03dh, 003h, 000h, 074h, 002h, 0ebh, 00fh, 0ffh, 076h ; 0x279f
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0d7h, 0f4h, 083h, 0c4h, 004h, 0ebh, 002h, 0ebh ; 0x27ad
        DB 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x27bb | st2@ (57,0x01c6) park @0x27c1
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x27c9 | st3@ (1,0x4106) park @0x27cd
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h ; 0x27d7 | st3@ (48,0x1d80) park @0x27db
        DB 026h, 08bh, 047h, 014h, 03dh, 001h, 000h, 074h, 007h, 03dh, 002h, 000h, 074h, 028h ; 0x27e5
        DB 0ebh, 05ch, 06ah, 000h, 08bh, 046h, 006h, 005h, 048h, 000h, 0ffh, 076h, 008h, 050h ; 0x27f3
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x2801 | st3@ (27,0x1a68) park @0x2802
        DB 046h, 026h, 0ffh, 077h, 044h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ebh, 024h, 06ah, 001h ; 0x280f | st3@ (2,0x0a43) park @0x2815
        DB 08bh, 046h, 006h, 005h, 048h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x281d | st3@ (27,0x1a68) park @0x2828
        DB 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h ; 0x282b
        DB 044h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x2839 | st3@ (2,0x0ab9) park @0x283b
        DB 006h, 00eh, 0e8h, 06ah, 0f6h, 083h, 0c4h, 004h, 0ebh, 002h, 0ebh, 000h, 01fh, 05dh ; 0x2847
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2855 | st2@ (57,0x01c6) park @0x2858
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 01eh, 04ch, 04fh, 026h, 08bh, 047h, 014h, 03dh ; 0x2863 | st3@ (1,0x4106) park @0x2864
        DB 001h, 000h, 074h, 002h, 0ebh, 002h, 0ebh, 03ch, 06ah, 001h, 0c4h, 05eh, 006h, 026h ; 0x2871
        DB 0ffh, 0b7h, 0cch, 000h, 026h, 0ffh, 0b7h, 0cah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x287f
        DB 0ffh, 09fh, 068h, 003h, 083h, 0c4h, 006h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h ; 0x288d
        DB 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 008h ; 0x289b | st3@ (40,0x0cad) park @0x289d
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 02ch, 0e6h, 083h, 0c4h, 008h, 0ebh, 000h, 01fh, 05dh ; 0x28a9
        DB 04dh, 0cbh                                      ; 0x28b7

SEG04C  ENDS
        END
