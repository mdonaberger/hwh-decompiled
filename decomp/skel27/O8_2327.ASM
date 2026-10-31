; O8_2327.ASM - MAIN16.DLL ord-8 cell [0x2327,0x23e8) (193 B of 9192; seg 8 gid 0x1038, fn [0x2327,0x2370) + tail run [0x2370,0x23e8) - BYTE at the odd seam, segment total 9192 even).
; Segment md5 3e49b65f8d6b0e534a71e5f2c45879f4. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 17: st2 x1, st2+add x1, st3 x15; far-call sites 0.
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
; BYTE SEGDEF (start 0x2327 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG08C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG08C

; MINTS O8LEDGER16 (readout 010): the 0x2370 additive-public home - a true
; split (zero image bytes; the cell-local fd56 additive row folds t2 = public).
        PUBLIC  @Op8_2370$qnv, _O8_2370

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x2327 | st3@ (1,0x4106) park @0x2334; st2@ (57,0x04e4) park @0x2328
        DB 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h ; 0x2335
        DB 083h, 07eh, 006h, 000h, 074h, 022h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h ; 0x2343 | st2@ (8,0x2370) park @0x2350
        DB 000h, 026h, 0c7h, 007h, 078h, 023h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h ; 0x2351
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh, 01fh ; 0x235f | st3@ (1,0x3f8a) park @0x2364
        DB 05dh, 04dh, 0cbh ; 0x236d
@Op8_2370$qnv:
_O8_2370:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x2370 | st3@ (8,0x2327) park @0x2378; st3@ (8,0x1c3f) park @0x2370
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh ; 0x237b | st3@ (1,0x4862) park @0x2388; st3@ (1,0x4862) park @0x2384; st3@ (1,0x4862) park @0x2380; st3@ (1,0x4862) park @0x237c
        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 044h, 000h, 003h ; 0x2389 | st3@ (1,0x4862) park @0x2390; st3@ (1,0x4862) park @0x238c
        DB 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02ch, 000h, 040h, 000h, 000h, 000h, 000h ; 0x2397
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 00bh, 000h, 00bh, 000h, 0ffh ; 0x23a5 | st3@ (51,0x15da) park @0x23b2
        DB 0ffh, 000h, 000h, 005h, 000h, 044h, 000h, 054h, 06fh, 06bh, 065h, 06eh, 000h, 0ffh ; 0x23b3 | st3@ (2,0x1c82) park @0x23c0
        DB 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 0ffh, 0ffh, 000h, 000h, 018h, 000h, 001h ; 0x23c1 | st3@ (4,0x2c69) park @0x23c8
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 01ch ; 0x23cf | st3@ (4,0x2908) park @0x23d8
        DB 000h, 0ffh, 0ffh, 000h, 000h, 02ch, 000h, 000h, 000h, 000h, 000h ; 0x23dd | st3@ (4,0x2908) park @0x23de

SEG08C  ENDS
        END
