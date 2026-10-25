; O4_2502.ASM - MAIN16.DLL ord-4 cell [0x2502,0x2583) (129 B of 11791; seg 4 gid 0x1018, fn [0x2502,0x2530) + tail run [0x2530,0x2583)).
; Segment md5 1a95d09a1a9be709712cf6ca95b11539. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 6: st2 x1, st3 x5; far-call sites 0.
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
; WORD SEGDEF (start 0x2502 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG04C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG04C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x2502 | st3@ (1,0x4106) park @0x250f; st2@ (57,0x01c6) park @0x2503
        DB 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h ; 0x2510
        DB 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 005h, 05eh ; 0x251e | st3@ (44,0x2a1c) park @0x2520
        DB 01fh, 05dh, 04dh, 0cbh, 0c4h, 01eh, 04ch, 04fh, 026h, 08bh, 047h, 014h, 03dh, 001h ; 0x252c
        DB 000h, 074h, 01ah, 03dh, 002h, 000h, 074h, 002h, 0ebh, 038h, 056h, 0ffh, 036h, 052h ; 0x253a
        DB 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0ebh ; 0x2548 | st3@ (42,0x2b64) park @0x254e
        DB 027h, 056h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h ; 0x2556 | st3@ (40,0x0cad) park @0x2561
        DB 000h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh ; 0x2564
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0ebh, 002h, 0ebh, 000h, 05eh, 01fh ; 0x2572 | st3@ (43,0x04ed) park @0x2573
        DB 05dh, 04dh, 0cbh                                ; 0x2580

SEG04C  ENDS
        END
