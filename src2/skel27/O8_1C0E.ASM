; O8_1C0E.ASM - MAIN16.DLL ord-8 cell [0x1c0e,0x2327) (1817 B of 9192; seg 8 gid 0x1038, run [0x1c0e,0x2327)).
; Segment md5 3e49b65f8d6b0e534a71e5f2c45879f4. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 67: st3 x67; far-call sites 0.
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
; WORD SEGDEF (start 0x1c0e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

        PUBLIC  @Op8_1fdf$qnv, _O8_1fdf, @Op8_212f$qnv, _O8_212f
SEG08C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG08C

        DB 004h, 000h, 010h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 054h, 065h, 078h, 074h ; 0x1c0e | st3@ (8,0x1c3f) park @0x1c14
        DB 045h, 06eh, 075h, 06dh, 065h, 072h, 061h, 074h, 06fh, 072h, 020h, 02ah, 000h, 004h ; 0x1c1c
        DB 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 046h, 069h, 06ch, 065h, 050h ; 0x1c2a | st3@ (6,0x1771) park @0x1c2f
        DB 072h, 06fh, 078h, 079h, 020h, 02ah, 000h, 004h, 000h, 003h, 000h, 026h, 000h, 000h ; 0x1c38
        DB 000h, 073h, 010h, 036h, 000h, 03ah, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1c46
        DB 000h, 000h, 000h, 000h, 000h, 001h, 000h, 001h, 000h, 0ffh, 0ffh, 000h, 000h, 005h ; 0x1c54 | st3@ (8,0x2327) park @0x1c5d
        DB 000h, 03eh, 000h, 054h, 065h, 078h, 074h, 045h, 06eh, 075h, 06dh, 065h, 072h, 061h ; 0x1c62
        DB 074h, 06fh, 072h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1c70
        DB 000h, 000h, 000h, 068h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 034h ; 0x1c7e
        DB 000h, 040h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1c8c
        DB 000h, 019h, 000h, 019h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 044h, 000h, 053h ; 0x1c9a | st3@ (35,0x04b7) park @0x1c9f
        DB 065h, 074h, 074h, 069h, 06eh, 067h, 054h, 06fh, 06bh, 065h, 06eh, 000h, 000h, 0ffh ; 0x1ca8 | st3@ (8,0x2153) park @0x1cb5
        DB 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1cb6
        DB 000h, 0ffh, 0ffh, 000h, 000h, 044h, 000h, 0ffh, 0ffh, 000h, 000h, 054h, 000h, 000h ; 0x1cc4 | st3@ (8,0x2197) park @0x1ccb; st3@ (8,0x22c7) park @0x1cc5
        DB 000h, 000h, 000h, 064h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 036h ; 0x1cd2
        DB 000h, 042h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1ce0
        DB 000h, 015h, 000h, 015h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 046h, 000h, 050h ; 0x1cee | st3@ (26,0x1507) park @0x1cf3
        DB 072h, 06fh, 06eh, 06fh, 075h, 06eh, 063h, 065h, 054h, 06fh, 06bh, 065h, 06eh, 000h ; 0x1cfc
        DB 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1d0a | st3@ (8,0x2237) park @0x1d0b
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 044h, 000h, 0ffh, 0ffh, 000h, 000h, 054h ; 0x1d18 | st3@ (4,0x2908) park @0x1d21; st3@ (4,0x2908) park @0x1d1b
        DB 000h, 000h, 000h, 000h, 000h, 046h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h ; 0x1d26
        DB 010h, 032h, 000h, 03eh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1d34
        DB 000h, 000h, 000h, 00dh, 000h, 00dh, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 042h ; 0x1d42 | st3@ (28,0x0836) park @0x1d49
        DB 000h, 050h, 061h, 075h, 073h, 065h, 054h, 06fh, 06bh, 065h, 06eh, 000h, 000h, 0ffh ; 0x1d50 | st3@ (8,0x2237) park @0x1d5d
        DB 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1d5e
        DB 000h, 000h, 000h, 000h, 000h, 049h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h ; 0x1d6c
        DB 010h, 030h, 000h, 03ch, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1d7a
        DB 000h, 000h, 000h, 00eh, 000h, 00eh, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 040h ; 0x1d88 | st3@ (49,0x132a) park @0x1d8f
        DB 000h, 056h, 069h, 073h, 054h, 06fh, 06bh, 065h, 06eh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x1d96 | st3@ (8,0x227d) park @0x1da1
        DB 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1da4
        DB 000h, 000h, 000h, 049h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h ; 0x1db2
        DB 000h, 03ch, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1dc0
        DB 000h, 00eh, 000h, 00eh, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 040h, 000h, 045h ; 0x1dce | st3@ (21,0x0e9c) park @0x1dd3
        DB 078h, 069h, 074h, 054h, 06fh, 06bh, 065h, 06eh, 000h, 0ffh, 0ffh, 000h, 000h, 000h ; 0x1ddc | st3@ (8,0x227d) park @0x1de5
        DB 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1dea
        DB 000h, 04dh, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 032h, 000h, 03eh ; 0x1df8
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 00eh ; 0x1e06
        DB 000h, 00eh, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 042h, 000h, 045h, 06eh, 074h ; 0x1e14 | st3@ (22,0x025c) park @0x1e17
        DB 065h, 072h, 054h, 06fh, 06bh, 065h, 06eh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h ; 0x1e22 | st3@ (8,0x227d) park @0x1e2b
        DB 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1e30
        DB 000h, 056h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h, 000h, 03ch ; 0x1e3e
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 011h ; 0x1e4c
        DB 000h, 011h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 040h, 000h, 053h, 046h, 058h ; 0x1e5a | st3@ (46,0x0334) park @0x1e5d
        DB 054h, 06fh, 06bh, 065h, 06eh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h ; 0x1e68 | st3@ (8,0x2237) park @0x1e6f
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 046h ; 0x1e76 | st3@ (4,0x2908) park @0x1e7f
        DB 000h, 000h, 000h, 000h, 000h, 04ah, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h ; 0x1e84
        DB 010h, 030h, 000h, 03ch, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1e92
        DB 000h, 000h, 000h, 00eh, 000h, 00eh, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 040h ; 0x1ea0 | st3@ (19,0x0c06) park @0x1ea7
        DB 000h, 046h, 06ch, 069h, 070h, 054h, 06fh, 06bh, 065h, 06eh, 000h, 0ffh, 0ffh, 000h ; 0x1eae | st3@ (8,0x227d) park @0x1eb9
        DB 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1ebc
        DB 000h, 000h, 000h, 04ah, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h ; 0x1eca
        DB 000h, 03ch, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1ed8
        DB 000h, 00eh, 000h, 00eh, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 040h, 000h, 050h ; 0x1ee6 | st3@ (27,0x07e5) park @0x1eeb
        DB 06fh, 073h, 065h, 054h, 06fh, 06bh, 065h, 06eh, 000h, 0ffh, 0ffh, 000h, 000h, 000h ; 0x1ef4 | st3@ (8,0x227d) park @0x1efd
        DB 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1f02
        DB 000h, 04ch, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h, 000h, 03ch ; 0x1f10
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 00eh ; 0x1f1e
        DB 000h, 00eh, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 040h, 000h, 04dh, 06fh, 076h ; 0x1f2c | st3@ (30,0x087c) park @0x1f2f
        DB 065h, 054h, 06fh, 06bh, 065h, 06eh, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h ; 0x1f3a | st3@ (8,0x227d) park @0x1f41
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 04ah ; 0x1f48
        DB 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h, 000h, 03ch, 000h, 000h ; 0x1f56
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 00eh, 000h, 00eh ; 0x1f64
        DB 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 040h, 000h, 04dh, 06fh, 06fh, 064h, 054h ; 0x1f72 | st3@ (30,0x122c) park @0x1f73
        DB 06fh, 06bh, 065h, 06eh, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h ; 0x1f80 | st3@ (8,0x227d) park @0x1f85
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 04ah, 000h, 003h ; 0x1f8e
        DB 000h, 026h, 000h, 000h, 000h, 077h, 010h, 032h, 000h, 03eh, 000h, 000h, 000h, 000h ; 0x1f9c
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 00eh, 000h, 00eh, 000h, 0ffh ; 0x1faa | st3@ (15,0x0816) park @0x1fb7
        DB 0ffh, 000h, 000h, 005h, 000h, 042h, 000h, 041h, 063h, 074h, 069h, 06fh, 06eh, 054h ; 0x1fb8
        DB 06fh, 06bh, 065h, 06eh, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h ; 0x1fc6 | st3@ (8,0x227d) park @0x1fcb
        DB      000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x1fd4 | 0x1fd4
@Op8_1fdf$qnv:
_O8_1fdf:
        DB      057h, 000h, 003h  ; 0x1fdf
        DB 000h, 026h, 000h, 000h, 000h, 077h, 010h, 032h, 000h, 03eh, 000h, 000h, 000h, 000h ; 0x1fe2
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 011h, 000h, 011h, 000h, 0ffh ; 0x1ff0 | st3@ (53,0x0cb2) park @0x1ffd
        DB 0ffh, 000h, 000h, 005h, 000h, 042h, 000h, 054h, 069h, 074h, 06ch, 065h, 054h, 06fh ; 0x1ffe
        DB 06bh, 065h, 06eh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h ; 0x200c | st3@ (8,0x2237) park @0x2011
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 044h, 000h, 000h ; 0x201a | st3@ (4,0x2908) park @0x2021
        DB 000h, 000h, 000h, 049h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 036h ; 0x2028
        DB 000h, 042h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2036
        DB 000h, 00dh, 000h, 00dh, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 046h, 000h, 043h ; 0x2044 | st3@ (10,0x02ec) park @0x2049
        DB 068h, 061h, 072h, 061h, 063h, 074h, 065h, 072h, 054h, 06fh, 06bh, 065h, 06eh, 000h ; 0x2052
        DB 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2060 | st3@ (8,0x2153) park @0x2061
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 077h, 000h, 003h, 000h, 026h, 000h, 000h ; 0x206e
        DB 000h, 077h, 010h, 032h, 000h, 03eh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x207c
        DB 000h, 000h, 000h, 000h, 000h, 01dh, 000h, 01dh, 000h, 0ffh, 0ffh, 000h, 000h, 005h ; 0x208a | st3@ (48,0x1374) park @0x2093
        DB 000h, 042h, 000h, 053h, 063h, 065h, 06eh, 065h, 054h, 06fh, 06bh, 065h, 06eh, 000h ; 0x2098
        DB 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x20a6 | st3@ (8,0x2153) park @0x20a7
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 047h, 000h, 0ffh, 0ffh, 000h, 000h, 057h ; 0x20b4 | st3@ (8,0x2197) park @0x20bd; st3@ (4,0x2908) park @0x20b7
        DB 000h, 0ffh, 0ffh, 000h, 000h, 067h, 000h, 000h, 000h, 000h, 000h ; 0x20c2 | st3@ (8,0x21e9) park @0x20c3
; MINTS Tq3Ledger16 (readout 028): @Op8_20cd$qnv - the additive home AT
; the fixup seat inside the standing DB row; the split is zero-image-byte
; (the 104 sec-2 class, the O35_215F precedent).
        PUBLIC  @Op8_20cd$qnv
@Op8_20cd$qnv:
        DB 0ffh, 0ffh, 000h ; 0x20cd | st3@ (8,0x20dd) park @0x20cd
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 010h ; 0x20d0 | st3@ (9,0x00ad) park @0x20d9; st3@ (9,0x0235) park @0x20d5
        DB 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 03eh, 000h, 04ah, 000h, 000h ; 0x20de
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 006h, 000h, 006h ; 0x20ec
        DB 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 04eh, 000h, 044h, 079h, 06eh, 052h, 065h ; 0x20fa | st3@ (9,0x0235) park @0x20fb
        DB 066h, 041h, 072h, 072h, 061h, 079h, 03ch, 046h, 069h, 06ch, 065h, 050h, 072h, 06fh ; 0x2108
        DB 078h, 079h, 03eh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h ; 0x2116 | st3@ (4,0x2d35) park @0x211b
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2124 | st3@ (6,0x1903) park @0x212f
; MINTS O8LEDGER16 (readout 010): the 0x212f additive-public home - a true
; split (zero image bytes; fd56 additive rows fold t2 = public exact).
@Op8_212f$qnv:
_O8_212f:
        DB 0ffh, 0ffh, 000h ; 0x212f
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh ; 0x2132 | st3@ (19,0x167c) park @0x213f; st3@ (19,0x162a) park @0x213b; st3@ (8,0x02b4) park @0x2137
        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x2140 | st3@ (8,0x1610) park @0x214b; st3@ (19,0x1795) park @0x2147; st3@ (19,0x1777) park @0x2143
        DB 000h, 0ffh, 0ffh, 000h, 000h, 044h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h ; 0x214e | st3@ (8,0x12aa) park @0x214f
        DB 010h, 030h, 000h, 03ch, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x215c
        DB 000h, 000h, 000h, 00ch, 000h, 00ch, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 040h ; 0x216a | st3@ (28,0x100c) park @0x2171
        DB 000h, 050h, 061h, 072h, 061h, 054h, 06fh, 06bh, 065h, 06eh, 000h, 0ffh, 0ffh, 000h ; 0x2178 | st3@ (8,0x2394) park @0x2183
        DB 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2186
        DB 000h, 000h, 000h, 010h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 03eh ; 0x2194
        DB 000h, 04ah, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x21a2
        DB 000h, 006h, 000h, 006h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 04eh, 000h, 044h ; 0x21b0 | st3@ (18,0x0039) park @0x21b5
        DB 079h, 06eh, 052h, 065h, 066h, 041h, 072h, 072h, 061h, 079h, 03ch, 043h, 068h, 061h ; 0x21be
        DB 072h, 061h, 063h, 074h, 065h, 072h, 03eh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h ; 0x21cc | st3@ (4,0x2d35) park @0x21d5
        DB 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x21da
        DB 000h, 010h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 03ah, 000h, 046h ; 0x21e8
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 006h ; 0x21f6
        DB 000h, 006h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 04ah, 000h, 044h, 079h, 06eh ; 0x2204 | st3@ (41,0x104b) park @0x2207
        DB 052h, 065h, 066h, 041h, 072h, 072h, 061h, 079h, 03ch, 050h, 06fh, 069h, 06eh, 074h ; 0x2212
        DB 03eh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h ; 0x2220 | st3@ (4,0x2d35) park @0x2223
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 044h, 000h, 003h, 000h, 026h ; 0x222e
        DB 000h, 000h, 000h, 077h, 010h, 032h, 000h, 03eh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x223c
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 00ch, 000h, 00ch, 000h, 0ffh, 0ffh, 000h ; 0x224a | st3@ (21,0x18fa) park @0x2255
        DB 000h, 005h, 000h, 042h, 000h, 045h, 076h, 065h, 06eh, 074h, 054h, 06fh, 06bh, 065h ; 0x2258
        DB 06eh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h ; 0x2266 | st3@ (8,0x2394) park @0x2269
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 048h, 000h, 003h, 000h, 026h ; 0x2274
        DB 000h, 000h, 000h, 077h, 010h, 036h, 000h, 042h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2282
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 00dh, 000h, 00dh, 000h, 0ffh, 0ffh, 000h ; 0x2290 | st3@ (9,0x0a50) park @0x229b
        DB 000h, 005h, 000h, 046h, 000h, 043h, 068h, 061h, 072h, 045h, 076h, 065h, 06eh, 074h ; 0x229e
        DB 054h, 06fh, 06bh, 065h, 06eh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h ; 0x22ac | st3@ (8,0x2237) park @0x22b3
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 010h ; 0x22ba
        DB 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 04ch, 000h, 058h, 000h, 000h ; 0x22c8
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 006h, 000h, 006h ; 0x22d6
        DB 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 05ch, 000h, 044h, 079h, 06eh, 052h, 065h ; 0x22e4 | st3@ (36,0x0015) park @0x22e5
        DB 066h, 041h, 072h, 072h, 061h, 079h, 03ch, 053h, 065h, 074h, 074h, 069h, 06eh, 067h ; 0x22f2
        DB 043h, 068h, 061h, 072h, 061h, 063h, 074h, 065h, 072h, 044h, 065h, 066h, 061h, 075h ; 0x2300
        DB 06ch, 074h, 073h, 03eh, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h ; 0x230e | st3@ (4,0x2d35) park @0x2313
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x231c

SEG08C  ENDS
        END
