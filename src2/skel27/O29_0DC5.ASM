; O29_0DC5.ASM - MAIN16.DLL ord-29 cell [0x0dc5,0x10ec) (807 B of 6892; seg 29 gid 0x10e0, 6 fns [0x0dc5..0x10ec] + 1 inter-fn runs - BYTE at the odd seam).
; Segment md5 82cf222ac3d6b440c9afd31f38195e2e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 38: st2 x8, st2+add x1, st3 x24, st5 x5; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; MINT x2 (the landed-EMITTED law; the w3e ord-51 nine-mint
; precedent): the live EXTRN sweep (record-type-checked,
; exact scaffold spelling) demands:
;   @Op29_1963$qnv  x9: O23_0442, O32_0D39, O34_1BEB,
;                   O45_05E8, O52_1662, O6_1005, O7_0876,
;                   O9_0B32, TF9613C4
;   @Op29_1a6d$qnv  x18: O19_074F, O19_1603, O23_025C,
;                   O23_129C, O25_09F3, O32_1A09, O34_0F3C,
;                   O34_14FA, O38_1786, O38_1901, O5_0000,
;                   O6_0726, O6_09CB, O6_0DCB, O6_1207,
;                   T0575878, T0878D13, T0D13F6B
; All demanding rows are EMITTED CALL FAR PTR st3 records
; ((29,0x1963) / (29,0x1a6d)) from the record-parity mint
; program in wired cells.  Both offsets are census6 fn
; starts (generator-asserted).  The names bind today to
; inert retf scaffold publics; the landing MINTS the real
; offset-pinned PUBLICs and the EXT27AV trios retire at
; wiring, name-matched, ATOMIC -- duplicate-public fatal
; otherwise: EXT27AV.ASM x2 (PUBLIC/label/DB at lines
; 331-333 1a6d, 368-370 1963).  EXT27A carries the
; identical 2 trios but is LINK-B-ONLY -- stays untouched
; (the W3A law); its retirement joins any future link-B
; re-ticket round.  The demanding EMITTED rows re-resolve
; from the inert scaffold to REAL ord-29 code (consuming
; bytes untouched; only the provider side re-binds).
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
; BYTE SEGDEF (start 0x0dc5 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4c, org run 20261024-0705, lane W4c.

        .286

SEG29C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG29C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah ; 0x0dc5 | st2@ (57,0x2046) park @0x0dc6
        DB 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x0dd3 | st3@ (55,0x0000) park @0x0dde; st5@ (29,0x0d8f) park @0x0ddb; st2@ (29,0x0000) park @0x0dd8; st3@ (1,0x4106) park @0x0dd3
        DB 000h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0de1 | st3@ (40,0x0cad) park @0x0deb
        DB 083h, 0c4h, 004h, 089h, 056h, 0d2h, 089h, 046h, 0d0h, 0c4h, 05eh, 0d0h, 026h, 083h ; 0x0def
        DB 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h ; 0x0dfd
        DB 074h, 040h, 06ah, 01eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h ; 0x0e0b | st3@ (1,0x402a) park @0x0e10
        DB 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 024h, 0c7h, 046h, 0e0h, 00eh, 000h, 068h ; 0x0e19
        DB 0cdh, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0e27 | st3@ (30,0x025c) park @0x0e30
        DB 0c4h, 006h, 066h, 036h, 083h, 02eh, 010h, 000h, 003h, 0c7h, 046h, 0e0h, 006h, 000h ; 0x0e35
        DB 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 0ebh, 03eh, 06ah, 032h, 09ah, 0ffh ; 0x0e43 | st3@ (1,0x402a) park @0x0e50
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h ; 0x0e51
        DB 074h, 024h, 0c7h, 046h, 0e0h, 01eh, 000h, 068h, 0cch, 000h, 0ffh, 076h, 0f8h, 0ffh ; 0x0e5f
        DB 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 036h, 083h, 02eh ; 0x0e6d | st3@ (9,0x0e9a) park @0x0e70
        DB 010h, 000h, 007h, 0c7h, 046h, 0e0h, 016h, 000h, 0ebh, 000h, 08bh, 056h, 0f8h, 08bh ; 0x0e7b
        DB 046h, 0f6h, 089h, 016h, 05ah, 04fh, 0a3h, 058h, 04fh, 0ffh, 036h, 05ah, 04fh, 0ffh ; 0x0e89
        DB 036h, 058h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h, 083h, 03eh ; 0x0e97 | st3@ (7,0x035c) park @0x0e9b
        DB 058h, 04fh, 000h, 074h, 052h, 066h, 0a1h, 058h, 04fh, 066h, 089h, 046h, 0f2h, 066h ; 0x0ea5
        DB 083h, 07eh, 0f2h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x0eb3
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h ; 0x0ec1 | st3@ (55,0x030b) park @0x0ec2
        DB 001h, 006h, 010h, 000h, 0c7h, 046h, 0e0h, 02eh, 000h, 06ah, 003h, 0ffh, 076h, 0f4h ; 0x0ecf
        DB 0ffh, 076h, 0f2h, 0c4h, 05eh, 0f2h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h ; 0x0edd
        DB 006h, 0c7h, 046h, 0e0h, 026h, 000h, 0ebh, 000h, 066h, 0c7h, 006h, 058h, 04fh, 000h ; 0x0eeb
        DB 000h, 000h, 000h, 08bh, 046h, 0d4h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh ; 0x0ef9
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0f07 | st2@ (57,0x2046) park @0x0f0b
        DB 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 03eh, 08ch, 02ch, 000h, 074h, 010h ; 0x0f15 | st3@ (1,0x4106) park @0x0f17
        DB 0ffh, 036h, 08eh, 02ch, 0ffh, 036h, 08ch, 02ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0f23 | st3@ (47,0x0a91) park @0x0f2c
        DB 0c4h, 004h, 06ah, 002h, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh ; 0x0f31 | st3@ (50,0x0e6e) park @0x0f3e
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h ; 0x0f3f | st3@ (29,0x16aa) park @0x0f49
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0f4d | st3@ (4,0x298c) park @0x0f57
        DB 08fh, 040h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0f5b
        DB 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x0f69
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h ; 0x0f77 | st5@ (29,0x0f49) park @0x0f79
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x0f85 | st2@ (57,0x2046) park @0x0f8c; st5@ (29,0x0f57) park @0x0f89
        DB 08eh, 0d8h, 0b8h, 026h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh ; 0x0f93 | st2@ (29,0x0000) park @0x0f9e; st3@ (1,0x4106) park @0x0f99
        DB 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 068h, 0e9h, 007h, 09ah, 0ffh, 0ffh, 000h ; 0x0fa1 | st3@ (1,0x402a) park @0x0fac; st3@ (55,0x0000) park @0x0fa4; st5@ (29,0x0f65) park @0x0fa1
        DB 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 024h ; 0x0faf
        DB 0c7h, 046h, 0e4h, 00eh, 000h, 068h, 0c9h, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0fbd
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 036h, 083h, 02eh, 010h, 000h ; 0x0fcb | st3@ (18,0x088a) park @0x0fcc
        DB 003h, 0c7h, 046h, 0e4h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah ; 0x0fd9
        DB 089h, 016h, 05ah, 04fh, 0a3h, 058h, 04fh, 0ffh, 036h, 05ah, 04fh, 0ffh, 036h, 058h ; 0x0fe7
        DB 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h, 0a1h, 058h, 04fh, 066h ; 0x0ff5 | st3@ (7,0x035c) park @0x0ff7
        DB 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h ; 0x1003
        DB 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh ; 0x1011 | st3@ (55,0x030b) park @0x1016
        DB 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e4h, 01eh, 000h, 06ah ; 0x101f
        DB 003h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 0c4h, 01fh, 026h ; 0x102d
        DB 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e4h, 016h, 000h, 0ebh, 000h, 066h, 0c7h ; 0x103b
        DB 006h, 058h, 04fh, 000h, 000h, 000h, 000h, 08bh, 046h, 0d8h, 036h, 0a3h, 014h, 000h ; 0x1049
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x1057 | st2@ (57,0x2046) park @0x105f
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ah, 0c4h ; 0x1065 | st3@ (1,0x4106) park @0x106b
        DB 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 09ah, 0ffh, 0ffh, 000h ; 0x1073 | st3@ (50,0x1388) park @0x107e
        DB 000h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x1081 | st2@ (57,0x2046) park @0x108a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00eh ; 0x108f | st3@ (1,0x4106) park @0x1096
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0b7h, 0ffh, 083h, 0c4h, 006h, 01fh ; 0x109d
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x10ab | st2@ (57,0x2046) park @0x10af
        DB 002h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 08bh, 046h, 00ah, 089h, 046h, 0fch, 0ffh ; 0x10b9 | st3@ (1,0x4106) park @0x10bc
        DB 076h, 0fch, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x10c7 | st5@ (12,0x1dab) park @0x10cd; st2@ (12,0x1dab) park @0x10ca
        DB 022h, 026h, 0ffh, 077h, 020h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 02ch, 083h ; 0x10d5
        DB 0c4h, 00ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x10e3

SEG29C  ENDS
        END
