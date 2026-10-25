; O50_21D4.ASM - MAIN16.DLL ord-50 cell [0x21d4,0x2277) (163 B of 9128; seg 50 gid 0x1188, fn [0x21d4,0x2277)).
; Segment md5 35eedf7f54f01520dca4ac134fb05eaa. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 6: st2 x1, st3 x5; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op50_ rows in any
; skel27 cell; the landed inbound demand is 27
; records from 8 LANDED sources (by-st st3 27;
; distinct target offsets 20; top 0x0e6e x4, 0x1388 x3, 0x0c38 x2, 0x1419 x2) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O50_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes; lane WireW4 owns
; the wire files): TASM /ml /t; the SEG29C block then the SEG50C
; block as the wave-W4C group AFTER the wave-W4B group (uniform
; cost-rank order: ord 29 rank 24, then ord 50 rank 38; after the
; W1/W2/W3A/W3B/W3C/W3D/W3E/W4A/W4B groups - all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ in
; S27CUT-A.RSP); LINK A ONLY; SEG27B.ASM's SEG29C stub byte
; retires (empty SEGDEF retained - the stub-byte retirement law)
; and PQ0E6E.OBJ retires from the link-A RSP TAIL (its 5,011-B
; -zCSEG50C partial landing is absorbed by the O50 cells).  See
; src2/target/w4c-manifest.md for the full choreography, the
; per-ord DD-flags note, census reconciliation, and the hub
; verdicts.
; WORD SEGDEF (start 0x21d4 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4c, org run 20261024-0705, lane W4c.

        .286

SEG50C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG50C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x21d4 | st3@ (1,0x4106) park @0x21e1; st2@ (57,0x2e8c) park @0x21d5
        DB 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h ; 0x21e2
        DB 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 074h, 01bh, 01eh, 068h, 0fah, 035h, 09ah ; 0x21f0
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h ; 0x21fe | st3@ (29,0x1963) park @0x21fe
        DB 003h, 0d8h, 026h, 0c7h, 047h, 034h, 000h, 000h, 056h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x220c
        DB 077h, 01eh, 026h, 0ffh, 077h, 01ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x221a | st3@ (37,0x1e0f) park @0x2221
        DB 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h, 056h ; 0x2228
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h, 09ah, 0ffh, 0ffh ; 0x2236 | st3@ (4,0x177a) park @0x2242
        DB 000h, 000h, 083h, 0c4h, 006h, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah ; 0x2244
        DB 026h, 001h, 047h, 034h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h ; 0x2252
        DB 083h, 07fh, 034h, 000h, 075h, 00ch, 01eh, 068h, 027h, 036h, 09ah, 0ffh, 0ffh, 000h ; 0x2260 | st3@ (29,0x1963) park @0x226b
        DB 000h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x226e

SEG50C  ENDS
        END
