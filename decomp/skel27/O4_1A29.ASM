; O4_1A29.ASM - MAIN16.DLL ord-4 cell [0x1a29,0x1c8c) (611 B of 11791; seg 4 gid 0x1018, fn [0x1a29,0x1a40) + fn [0x1a40,0x1b1a) + fn [0x1b1a,0x1c8c) - BYTE at the odd seam).
; Segment md5 1a95d09a1a9be709712cf6ca95b11539. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 23: st2 x3, st3 x20; far-call sites 0.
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
; BYTE SEGDEF (start 0x1a29 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG04C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG04C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1a29 | st3@ (1,0x4106) park @0x1a36; st2@ (57,0x01c6) park @0x1a2a
        DB 0ffh, 000h, 000h, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x1a37 | st2@ (57,0x01c6) park @0x1a41
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 08bh, 046h ; 0x1a45 | st3@ (1,0x4106) park @0x1a4d
        DB 006h, 005h, 048h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1a53 | st3@ (27,0x1968) park @0x1a5c
        DB 0c4h, 004h, 08bh, 046h, 006h, 005h, 048h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x1a61 | st3@ (27,0x1ae2) park @0x1a6e
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah ; 0x1a6f
        DB 000h, 066h, 06ah, 0ffh, 066h, 06ah, 000h, 066h, 06ah, 000h, 0c4h, 05eh, 006h, 026h ; 0x1a7d
        DB 0ffh, 077h, 03eh, 026h, 0ffh, 077h, 03ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1a8b | st3@ (2,0x0d71) park @0x1a93
        DB 01ch, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 0ffh, 066h ; 0x1a99
        DB 06ah, 000h, 066h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 042h, 026h, 0ffh ; 0x1aa7
        DB 077h, 040h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch, 066h, 06ah, 000h, 066h ; 0x1ab5 | st3@ (2,0x0d71) park @0x1ab8
        DB 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 0ffh, 066h, 06ah, 000h, 066h, 06ah, 000h ; 0x1ac3
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 09ah, 0ffh, 0ffh ; 0x1ad1 | st3@ (2,0x0d71) park @0x1add
        DB 000h, 000h, 083h, 0c4h, 01ch, 08bh, 046h, 006h, 005h, 073h, 000h, 0ffh, 076h, 008h ; 0x1adf
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 073h ; 0x1aed | st3@ (27,0x1968) park @0x1aef
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ffh ; 0x1afb | st3@ (27,0x1ae2) park @0x1b01
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 01fh ; 0x1b09 | st3@ (48,0x1d4a) park @0x1b0f
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x1b17 | st2@ (57,0x01c6) park @0x1b1b
        DB 01eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah ; 0x1b25 | st3@ (1,0x4106) park @0x1b28
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0ffh ; 0x1b33 | st3@ (40,0x0cad) park @0x1b33
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh ; 0x1b41 | st3@ (48,0x1d29) park @0x1b4d
        DB 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0fah, 000h, 000h ; 0x1b4f
        DB 075h, 03ah, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 036h, 089h, 046h, 0f4h, 08bh, 046h ; 0x1b5d
        DB 008h, 08bh, 056h, 006h, 083h, 0c2h, 027h, 089h, 046h, 0f2h, 089h, 056h, 0f0h, 0ffh ; 0x1b6b
        DB 076h, 0f4h, 0c4h, 05eh, 0f0h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h ; 0x1b79
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0f0h, 026h ; 0x1b87
        DB 0c6h, 047h, 00eh, 000h, 08bh, 046h, 00ch, 08bh, 056h, 00ah, 083h, 0c2h, 008h, 089h ; 0x1b95
        DB 046h, 0eeh, 089h, 056h, 0ech, 08bh, 046h, 006h, 005h, 048h, 000h, 0ffh, 076h, 008h ; 0x1ba3
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h, 0c7h, 046h, 0fah, 000h ; 0x1bb1 | st3@ (27,0x1968) park @0x1bb3
        DB 000h, 000h, 000h, 0ebh, 040h, 066h, 08bh, 046h, 0fah, 066h, 089h, 046h, 0e8h, 066h ; 0x1bbf
        DB 0ffh, 076h, 0e8h, 0ffh, 076h, 0eeh, 0ffh, 076h, 0ech, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1bcd | st3@ (24,0x0f0e) park @0x1bd7
        DB 083h, 0c4h, 008h, 089h, 056h, 0e6h, 089h, 046h, 0e4h, 08bh, 046h, 0e4h, 005h, 019h ; 0x1bdb
        DB 000h, 0ffh, 076h, 0e6h, 050h, 08bh, 046h, 006h, 005h, 048h, 000h, 0ffh, 076h, 008h ; 0x1be9
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 0ffh, 046h, 0fah, 0c4h ; 0x1bf7 | st3@ (27,0x18b2) park @0x1bf9
        DB 05eh, 0ech, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 0fah, 077h, 0b2h, 066h ; 0x1c05
        DB 083h, 07eh, 0f6h, 000h, 074h, 02dh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh ; 0x1c13 | st3@ (40,0x0cad) park @0x1c20
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0e2h, 089h, 046h, 0e0h, 0c4h, 05eh ; 0x1c21
        DB 0e0h, 026h, 0ffh, 077h, 015h, 08bh, 046h, 006h, 005h, 048h, 000h, 0ffh, 076h, 008h ; 0x1c2f
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 046h, 006h, 005h, 048h ; 0x1c3d | st3@ (27,0x1c36) park @0x1c3f
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ffh ; 0x1c4b | st3@ (27,0x1ae2) park @0x1c51
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 06dh, 007h, 083h, 0c4h, 004h, 06ah ; 0x1c59
        DB 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1c67 | st3@ (40,0x0cad) park @0x1c6f
        DB 004h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0a9h, 0f2h, 083h ; 0x1c75
        DB 0c4h, 00ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1c83

SEG04C  ENDS
        END
