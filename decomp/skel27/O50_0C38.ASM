; O50_0C38.ASM - MAIN16.DLL ord-50 cell [0x0c38,0x108c) (1108 B of 9128; seg 50 gid 0x1188, fn [0x0c38,0x0d9c) + fn [0x0d9c,0x0e6e) + fn [0x0e6e,0x1001) + fn [0x1001,0x108c)).
; Segment md5 35eedf7f54f01520dca4ac134fb05eaa. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 43: st2 x4, st3 x39; far-call sites 0.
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
; WORD SEGDEF (start 0x0c38 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4c, org run 20261024-0705, lane W4c.

        .286

        PUBLIC  @Op50_0c38$qnv
        PUBLIC  @O50_0c38$qususus
SEG50C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG50C

@Op50_0c38$qnv:
@O50_0c38$qususus:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah, 0FFh  ; 0x0c38 | 0x0c38 | 0x0c38 | st3@ (1,0x4106) park @0x0c45; st2@ (57,0x2e8c) park @0x0c39
        DB 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h ; 0x0c46
        DB 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 074h, 01bh, 01eh, 068h, 08ch, 02eh, 09ah ; 0x0c54
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h ; 0x0c62 | st3@ (29,0x1963) park @0x0c62
        DB 003h, 0d8h, 026h, 0c7h, 047h, 034h, 000h, 000h, 056h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x0c70
        DB 077h, 01ah, 026h, 0ffh, 077h, 018h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x0c7e | st3@ (16,0x0626) park @0x0c85
        DB 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h, 056h ; 0x0c8c
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch, 09ah, 0ffh, 0ffh ; 0x0c9a | st3@ (37,0x098c) park @0x0ca6
        DB 000h, 000h, 083h, 0c4h, 006h, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah ; 0x0ca8
        DB 026h, 001h, 047h, 034h, 056h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 022h, 026h, 0ffh ; 0x0cb6
        DB 077h, 020h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 0d6h, 003h, 0d2h ; 0x0cc4 | st3@ (4,0x0daa) park @0x0cc7
        DB 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h, 056h, 0c4h, 05eh, 006h, 026h ; 0x0cd2
        DB 0ffh, 077h, 026h, 026h, 0ffh, 077h, 024h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0ce0 | st3@ (17,0x038f) park @0x0ce8
        DB 006h, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h ; 0x0cee
        DB 056h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ah, 026h, 0ffh, 077h, 028h, 09ah, 0ffh ; 0x0cfc | st3@ (29,0x0d39) park @0x0d09
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h ; 0x0d0a
        DB 0dah, 026h, 001h, 047h, 034h, 056h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02eh, 026h ; 0x0d18
        DB 0ffh, 077h, 02ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 0d6h, 003h ; 0x0d26 | st3@ (47,0x0f8f) park @0x0d2a
        DB 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h, 056h, 0c4h, 05eh, 006h ; 0x0d34
        DB 026h, 0ffh, 077h, 032h, 026h, 0ffh, 077h, 030h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0d42 | st3@ (54,0x09b4) park @0x0d4b
        DB 0c4h, 006h, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h ; 0x0d50
        DB 034h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h ; 0x0d5e
        DB 000h, 075h, 00ch, 01eh, 068h, 0b9h, 02eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0d6c | st3@ (29,0x1a6d) park @0x0d74
        DB 004h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h ; 0x0d7a
        DB 000h, 075h, 00ch, 01eh, 068h, 0ebh, 02eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0d88 | st3@ (29,0x1963) park @0x0d90
        DB 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x0d96 | st2@ (57,0x2e8c) park @0x0d9d
        DB 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 012h, 08bh ; 0x0da4 | st3@ (1,0x4106) park @0x0da9
        DB 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 074h ; 0x0db2
        DB 01bh, 01eh, 068h, 008h, 02fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh ; 0x0dc0 | st3@ (29,0x1963) park @0x0dc6
        DB 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h, 034h, 000h, 000h ; 0x0dce
        DB 056h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h ; 0x0ddc
        DB 05eh, 006h, 026h, 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch, 09ah, 0ffh, 0ffh, 000h ; 0x0dea | st3@ (37,0x0e42) park @0x0df5
        DB 000h, 083h, 0c4h, 00eh, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h ; 0x0df8
        DB 001h, 047h, 034h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h ; 0x0e06
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 03bh, 056h, 00ch, 075h, 02ch, 03bh ; 0x0e14 | st3@ (40,0x0cad) park @0x0e15
        DB 046h, 00ah, 075h, 027h, 056h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0c4h, 05eh, 006h ; 0x0e22
        DB 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0e30 | st3@ (4,0x1340) park @0x0e39
        DB 0c4h, 00ah, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h ; 0x0e3e
        DB 034h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h ; 0x0e4c
        DB 000h, 075h, 00ch, 01eh, 068h, 035h, 02fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0e5a | st3@ (29,0x1963) park @0x0e62
        DB 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x0e68 | st2@ (57,0x2e8c) park @0x0e6f
        DB 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x0e76 | st3@ (1,0x4106) park @0x0e7b
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 09ah, 0ffh ; 0x0e84 | st3@ (51,0x03fc) park @0x0e91; st3@ (48,0x1d80) park @0x0e89
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 0c4h, 05eh, 006h, 026h ; 0x0e92
        DB 0ffh, 077h, 01ah, 026h, 0ffh, 077h, 018h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0ea0 | st3@ (16,0x08b1) park @0x0ea8
        DB 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x0eae
        DB 01eh, 026h, 0ffh, 077h, 01ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h ; 0x0ebc | st3@ (37,0x1c81) park @0x0ec2
        DB 05eh, 006h, 026h, 0ffh, 077h, 014h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 022h, 026h ; 0x0eca
        DB 0ffh, 077h, 020h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h ; 0x0ed8 | st3@ (4,0x2790) park @0x0edc
        DB 026h, 0ffh, 077h, 014h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ah, 026h, 0ffh, 077h ; 0x0ee6
        DB 028h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x0ef4 | st3@ (29,0x0951) park @0x0ef6
        DB 077h, 014h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02eh, 026h, 0ffh, 077h, 02ch, 09ah ; 0x0f02
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h ; 0x0f10 | st3@ (47,0x0a60) park @0x0f10
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 032h, 026h, 0ffh, 077h, 030h, 09ah, 0ffh, 0ffh ; 0x0f1e | st3@ (54,0x0c38) park @0x0f2a
        DB 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 0c4h, 05eh ; 0x0f2c
        DB 006h, 026h, 0ffh, 077h, 01ah, 026h, 0ffh, 077h, 018h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0f3a | st3@ (16,0x08e1) park @0x0f44
        DB 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 0c4h, 05eh, 006h, 026h ; 0x0f48
        DB 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0f56 | st3@ (37,0x1ccc) park @0x0f5e
        DB 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x0f64
        DB 022h, 026h, 0ffh, 077h, 020h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h ; 0x0f72 | st3@ (4,0x27c0) park @0x0f78
        DB 05eh, 006h, 026h, 0ffh, 077h, 014h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ah, 026h ; 0x0f80
        DB 0ffh, 077h, 028h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h ; 0x0f8e | st3@ (29,0x0a51) park @0x0f92
        DB 026h, 0ffh, 077h, 014h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02eh, 026h, 0ffh, 077h ; 0x0f9c
        DB 02ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x0faa | st3@ (47,0x0b88) park @0x0fac
        DB 077h, 014h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 032h, 026h, 0ffh, 077h, 030h, 09ah ; 0x0fb8
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 016h ; 0x0fc6 | st3@ (54,0x0c60) park @0x0fc6
        DB 001h, 075h, 013h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h ; 0x0fd4
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x0fe2 | st3@ (42,0x3502) park @0x0fe3
        DB 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 01fh ; 0x0ff0 | st3@ (40,0x1f09) park @0x0ff6
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x0ffe | st2@ (57,0x2e8c) park @0x1002
        DB 010h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah ; 0x100c | st3@ (1,0x4106) park @0x100f
        DB 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h ; 0x101a | st3@ (40,0x0cad) park @0x101f
        DB 0fah, 089h, 046h, 0f8h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 09ah, 0ffh, 0ffh, 000h ; 0x1028 | st3@ (12,0x07c7) park @0x1033
        DB 000h, 083h, 0c4h, 004h, 089h, 056h, 0f6h, 089h, 046h, 0f4h, 0ffh, 076h, 0f6h, 0ffh ; 0x1036
        DB 076h, 0f4h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0f2h, 089h ; 0x1044 | st3@ (49,0x0ffc) park @0x1047
        DB 046h, 0f0h, 0c4h, 05eh, 0f8h, 026h, 08bh, 047h, 015h, 089h, 046h, 0eeh, 0ffh, 076h ; 0x1052
        DB 0eeh, 0ffh, 076h, 0f2h, 0ffh, 076h, 0f0h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh ; 0x1060
        DB 038h, 003h, 083h, 0c4h, 006h, 089h, 046h, 0fch, 01eh, 068h, 052h, 02fh, 0ffh, 076h ; 0x106e
        DB 0fch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x107c | st3@ (29,0x1a98) park @0x107e
        DB 04dh, 0cbh                                      ; 0x108a

SEG50C  ENDS
        END
