; O40_1B6C.ASM - MAIN16.DLL ord-40 cell [0x1b6c,0x1f09) (925 B of 9975; seg 40 gid 0x1138, 9 fns [0x1b6c..0x1f09] + 1 inter-fn runs).
; Segment md5 09a5f3af5d93dc450cddc5279a3bcbd5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 39: st2 x9, st3 x30; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op40_ rows in any
; skel27 cell; the landed inbound demand is 79
; records from 13 LANDED sources (by-st st2 12 / st3 67;
; distinct target offsets 30; top 0x0cad x21, 0x0c72 x5, 0x204a x4, 0x0cff x4) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O40_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes; lane WireW4c owns
; the wire files): TASM /ml /t; the SEG40C block then the SEG42C
; block as the wave-W4D group AFTER the wave-W4C group (uniform
; cost-rank order: ord 40 rank 43, then ord 42 rank 45; after the
; W1/W2/W3A/W3B/W3C/W3D/W3E/W4A/W4B/W4C groups - all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ in
; S27CUT-A.RSP); LINK A ONLY; SEG27B.ASM's SEG40C stub byte (lines
; 100-102) AND SEG42C stub byte (lines 111-113) retire (empty
; SEGDEFs retained - the stub-byte retirement law; the SEG41C/
; SEG43C blocks in the same file are the in-file precedent).  The
; pre-flight found NO PQ0E6E-class partial carrier for either
; segment - zero -zCSEG40C/-zCSEG42C tokens exist; nothing else
; to pull from any RSP tail.  See src2/target/w4d-manifest.md for
; the full choreography, the per-ord DD-flags note, census
; reconciliation, and the hub verdicts.
; WORD SEGDEF (start 0x1b6c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

SEG40C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG40C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1b6c | st3@ (1,0x4106) park @0x1b79; st2@ (57,0x2958) park @0x1b6d
        DB 0ffh, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1b7a | st3@ (12,0x0b95) park @0x1b84
        DB 083h, 0c4h, 004h, 03ah, 046h, 00ah, 075h, 01ah, 0c4h, 05eh, 006h, 026h, 083h, 07fh ; 0x1b88
        DB 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h ; 0x1b96
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x1ba4 | st2@ (57,0x2958) park @0x1bb1
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x1bb2 | st3@ (1,0x4106) park @0x1bbd
        DB 000h, 06ah, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1bc0
        DB 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x1bce | st3@ (42,0x22ee) park @0x1bd0
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1bdc | st3@ (45,0x0961) park @0x1be4
        DB 008h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh ; 0x1bea
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 032h, 000h, 083h, 0c4h, 00ch, 01fh ; 0x1bf8
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x1c06 | st2@ (57,0x2958) park @0x1c0a
        DB 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 001h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x1c14 | st3@ (1,0x4106) park @0x1c16
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah ; 0x1c22 | st3@ (42,0x22ee) park @0x1c29
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1c30 | st2@ (57,0x2958) park @0x1c35
        DB 0b8h, 010h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 08bh, 046h, 00ah, 066h, 089h ; 0x1c3e | st3@ (1,0x4106) park @0x1c42
        DB 046h, 0f6h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 01eh, 04ch, 04fh, 026h, 0ffh ; 0x1c4c
        DB 077h, 01eh, 026h, 0ffh, 077h, 01ch, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c1h, 0e0h ; 0x1c5a | st3@ (37,0x1472) park @0x1c61
        DB 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 089h, 046h, 0fah, 066h ; 0x1c68
        DB 08bh, 046h, 00ah, 066h, 089h, 046h, 0eeh, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 0c4h ; 0x1c76
        DB 01eh, 04ch, 04fh, 026h, 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch, 09ah, 0ffh, 0ffh ; 0x1c84 | st3@ (37,0x152a) park @0x1c90
        DB 000h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h ; 0x1c92
        DB 066h, 089h, 046h, 0f2h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 002h, 03bh, 046h, 0fch ; 0x1ca0
        DB 07dh, 004h, 06ah, 001h, 0ebh, 00eh, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 002h, 03bh ; 0x1cae
        DB 046h, 0f4h, 07eh, 018h, 06ah, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x1cbc
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0ebh, 01ah ; 0x1cca | st3@ (42,0x2944) park @0x1ccf
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x1cd8
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 08dh, 066h ; 0x1ce6 | st3@ (42,0x2675) park @0x1ceb
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1cf4 | st2@ (57,0x2958) park @0x1cfa
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x1d02 | st3@ (1,0x4106) park @0x1d06
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x1d10 | st3@ (12,0x07e7) park @0x1d17
        DB 0c4h, 05eh, 00ah, 026h, 0c6h, 047h, 014h, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1d1e
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 06ah, 000h, 0ffh, 076h, 00ch, 0ffh ; 0x1d2c | st3@ (43,0x091e) park @0x1d2d
        DB 076h, 00ah, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h ; 0x1d3a | st3@ (50,0x14c8) park @0x1d45
        DB 000h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x1d48 | st2@ (57,0x2958) park @0x1d51
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00eh ; 0x1d56 | st3@ (1,0x4106) park @0x1d5d
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x1d64 | st3@ (12,0x0874) park @0x1d6b
        DB 0c4h, 05eh, 00ah, 026h, 0c6h, 047h, 014h, 001h, 06ah, 000h, 0ffh, 076h, 00ch, 0ffh ; 0x1d72
        DB 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h ; 0x1d80 | st3@ (12,0x069c) park @0x1d83
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh ; 0x1d8e | st3@ (50,0x1f0b) park @0x1d9b
        DB 0ffh, 000h, 000h, 083h, 0c4h, 00eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x1d9c | st2@ (57,0x2958) park @0x1da7
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh ; 0x1daa | st3@ (1,0x4106) park @0x1db3
        DB 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1db8 | st3@ (12,0x08ad) park @0x1dc1
        DB 0c4h, 006h, 0c4h, 05eh, 00ah, 026h, 0c6h, 047h, 014h, 001h, 06ah, 000h, 0ffh, 076h ; 0x1dc6
        DB 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h ; 0x1dd4 | st3@ (12,0x06dc) park @0x1dd9
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh ; 0x1de2
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x1df0 | st2@ (57,0x2958) park @0x1dfd; st3@ (50,0x1fb0) park @0x1df1
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x1dfe | st3@ (1,0x4106) park @0x1e09
        DB 000h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h ; 0x1e0c | st3@ (12,0x08e6) park @0x1e17
        DB 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 00ah, 026h, 0c6h, 047h, 014h, 001h, 01fh, 05dh ; 0x1e1a
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1e28 | st2@ (57,0x2958) park @0x1e2b
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0d6h ; 0x1e36 | st3@ (1,0x4106) park @0x1e37
        DB 0edh, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 02ch, 0c4h, 05eh, 006h, 066h, 026h, 0c7h ; 0x1e44
        DB 087h, 08ch, 000h, 000h, 000h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x1e52
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 082h ; 0x1e60 | st3@ (44,0x2f79) park @0x1e60
        DB 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 01fh, 05dh, 04dh, 0cbh, 066h, 083h, 07eh, 00ah ; 0x1e6e
        DB 000h, 075h, 004h, 01fh, 05dh, 04dh, 0cbh, 0f6h, 046h, 00ah, 001h, 074h, 00ah, 0c4h ; 0x1e7c
        DB 05eh, 006h, 066h, 026h, 083h, 0a7h, 08ch, 000h, 0feh, 0f6h, 046h, 00ah, 002h, 074h ; 0x1e8a
        DB 00ah, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0a7h, 08ch, 000h, 0fdh, 0f6h, 046h, 00ah ; 0x1e98
        DB 004h, 074h, 02eh, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 082h, 000h, 000h, 0c4h, 05eh ; 0x1ea6
        DB 006h, 066h, 026h, 083h, 0a7h, 08ch, 000h, 0fbh, 066h, 06ah, 001h, 0ffh, 076h, 008h ; 0x1eb4
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h ; 0x1ec2 | st3@ (44,0x22e2) park @0x1ec6
        DB 066h, 026h, 083h, 0a7h, 08ch, 000h, 0f7h, 0f6h, 046h, 00ah, 008h, 074h, 00ah, 0c4h ; 0x1ed0
        DB 05eh, 006h, 066h, 026h, 083h, 0a7h, 08ch, 000h, 0f7h, 0f6h, 046h, 00ah, 010h, 074h ; 0x1ede
        DB 00ah, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0a7h, 08ch, 000h, 0efh, 0ffh, 076h, 008h ; 0x1eec
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh ; 0x1efa | st3@ (44,0x24f1) park @0x1efe
        DB 0cbh                                            ; 0x1f08

SEG40C  ENDS
        END
