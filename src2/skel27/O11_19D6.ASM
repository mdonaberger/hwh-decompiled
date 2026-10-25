; O11_19D6.ASM - MAIN16.DLL ord-11 cell [0x19d6,0x1ea4) (1230 B of 10840; seg 11 gid 0x1050, 8 fns [0x19d6..0x1ea4] + 0 inter-fn runs).
; Segment md5 a77fbb1e18e28511befce8f6fac653e1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 28: st2 x8, st3 x20; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op11_ rows in any
; skel27 cell; the landed inbound demand is 47
; records from 3 LANDED sources (by-st st3 47;
; distinct target offsets 28; top 0x2855 x6, 0x2882 x6, 0x098f x5, 0x2933 x4) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O11_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; the
; SEG17C block then the SEG11C block as the wave-W4B group AFTER
; the wave-W4A group (uniform cost-rank order: ord 17 rank 39,
; then ord 11 rank 41; after the W1/W2/W3A/W3B/W3C/W3D/W3E/W4A
; groups - all between the wave-W1B block at O54_0EA8.OBJ+ and
; T50TRIO.OBJ in S27CUT-A.RSP); LINK A ONLY; SEG27A.ASM's
; SEG17C/SEG11C stub bytes retire (empty SEGDEFs retained - the
; stub-byte retirement law).  See src2/target/w4b-manifest.md for
; the full choreography, census reconciliation, and the hub
; verdicts.
; WORD SEGDEF (start 0x19d6 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG11C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG11C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x19d6 | st3@ (1,0x4106) park @0x19e3; st2@ (57,0x05ea) park @0x19d7
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 06eh, 026h, 0ffh, 077h, 06ch ; 0x19e4
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 07ch, 083h, 0c4h, 004h, 01fh, 05dh, 04dh ; 0x19f2
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 018h, 000h ; 0x1a00 | st2@ (57,0x05ea) park @0x1a02
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh, 000h, 005h ; 0x1a0e | st3@ (1,0x4106) park @0x1a0f
        DB 013h, 000h, 089h, 046h, 0fch, 08bh, 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h, 082h ; 0x1a1c
        DB 000h, 089h, 046h, 0fah, 089h, 056h, 0f8h, 0ffh, 076h, 0fch, 0c4h, 05eh, 0f8h, 026h ; 0x1a2a
        DB 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh ; 0x1a38
        DB 00ch, 083h, 0c4h, 006h, 0c4h, 05eh, 0f8h, 026h, 0c6h, 047h, 00eh, 000h, 06ah, 0fah ; 0x1a46
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 08ch, 000h, 026h, 0ffh, 0b7h, 08ah, 000h, 0c4h ; 0x1a54
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h ; 0x1a62
        DB 08bh, 087h, 09bh, 000h, 005h, 014h, 000h, 089h, 046h, 0f6h, 08bh, 046h, 008h, 08bh ; 0x1a70
        DB 056h, 006h, 081h, 0c2h, 082h, 000h, 089h, 046h, 0f4h, 089h, 056h, 0f2h, 0ffh, 076h ; 0x1a7e
        DB 0f6h, 0c4h, 05eh, 0f2h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh ; 0x1a8c
        DB 00ch, 04fh, 026h, 0ffh, 05fh, 00ch, 083h, 0c4h, 006h, 0c4h, 05eh, 0f2h, 026h, 0c6h ; 0x1a9a
        DB 047h, 00eh, 000h, 06ah, 0fah, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 08ch, 000h, 026h ; 0x1aa8
        DB 0ffh, 0b7h, 08ah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h ; 0x1ab6
        DB 006h, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh, 000h, 005h, 013h, 000h, 089h, 046h ; 0x1ac4
        DB 0f0h, 08bh, 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h, 082h, 000h, 089h, 046h, 0eeh ; 0x1ad2
        DB 089h, 056h, 0ech, 0ffh, 076h, 0f0h, 0c4h, 05eh, 0ech, 026h, 0ffh, 077h, 00ah, 026h ; 0x1ae0
        DB 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 00ch, 083h, 0c4h, 006h ; 0x1aee
        DB 0c4h, 05eh, 0ech, 026h, 0c6h, 047h, 00eh, 000h, 06ah, 0fah, 0c4h, 05eh, 006h, 026h ; 0x1afc
        DB 0ffh, 0b7h, 08ch, 000h, 026h, 0ffh, 0b7h, 08ah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x1b0a
        DB 0ffh, 05fh, 024h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh, 000h ; 0x1b18
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 095h, 000h, 026h, 0c4h, 05fh, 055h, 026h, 003h ; 0x1b26
        DB 047h, 022h, 005h, 00ah, 000h, 089h, 046h, 0eah, 08bh, 046h, 008h, 08bh, 056h, 006h ; 0x1b34
        DB 081h, 0c2h, 082h, 000h, 089h, 046h, 0e8h, 089h, 056h, 0e6h, 0ffh, 076h, 0eah, 0c4h ; 0x1b42
        DB 05eh, 0e6h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh ; 0x1b50
        DB 026h, 0ffh, 05fh, 00ch, 083h, 0c4h, 006h, 0c4h, 05eh, 0e6h, 026h, 0c6h, 047h, 00eh ; 0x1b5e
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x1b6c | st2@ (57,0x05ea) park @0x1b75
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 014h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 08bh ; 0x1b7a | st3@ (1,0x4106) park @0x1b82
        DB 046h, 00ah, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 0ffh, 037h, 0c4h, 05eh ; 0x1b88
        DB 0fah, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 050h, 026h, 0ffh ; 0x1b96
        DB 077h, 04eh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 044h, 083h, 0c4h, 008h, 066h ; 0x1ba4
        DB 08bh, 046h, 00ah, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 0ffh, 037h, 0c4h ; 0x1bb2
        DB 05eh, 0f6h, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 07dh, 026h ; 0x1bc0
        DB 0ffh, 077h, 07bh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 044h, 083h, 0c4h, 008h ; 0x1bce
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0f2h, 0c4h, 05eh, 0f2h, 026h, 0ffh, 037h ; 0x1bdc
        DB 0c4h, 05eh, 0f2h, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 08ch ; 0x1bea
        DB 000h, 026h, 0ffh, 0b7h, 08ah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 044h ; 0x1bf8
        DB 083h, 0c4h, 008h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0eeh, 0c4h, 05eh, 0eeh ; 0x1c06
        DB 026h, 0ffh, 037h, 0c4h, 05eh, 0eeh, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 006h, 026h ; 0x1c14
        DB 0ffh, 077h, 06eh, 026h, 0ffh, 077h, 06ch, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh ; 0x1c22
        DB 044h, 083h, 0c4h, 008h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0eah, 0c4h, 05eh ; 0x1c30
        DB 0eah, 026h, 0ffh, 037h, 0c4h, 05eh, 0eah, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 006h ; 0x1c3e
        DB 026h, 0ffh, 077h, 05fh, 026h, 0ffh, 077h, 05dh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x1c4c
        DB 05fh, 044h, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x1c5a | st2@ (57,0x05ea) park @0x1c67
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x1c68 | st3@ (1,0x4106) park @0x1c73
        DB 000h, 0ffh, 076h, 00eh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h ; 0x1c76
        DB 004h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x1c84 | st3@ (37,0x131d) park @0x1c86
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x1c92 | st3@ (1,0x4106) park @0x1c9e; st2@ (57,0x05ea) park @0x1c92
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0a4h, 000h, 000h, 075h, 063h, 08bh ; 0x1ca0
        DB 046h, 006h, 005h, 046h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1cae | st3@ (12,0x1e34) park @0x1cb8
        DB 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 064h, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x1cbc
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 082h, 000h, 0ffh ; 0x1cca | st3@ (12,0x1e34) park @0x1cca
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h ; 0x1cd8 | st3@ (12,0x1e34) park @0x1cdc
        DB 005h, 073h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1ce6 | st3@ (12,0x1e34) park @0x1cee
        DB 004h, 08bh, 046h, 006h, 005h, 055h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x1cf4 | st3@ (12,0x1e34) park @0x1d00
        DB 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0a4h, 000h, 001h ; 0x1d02
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1d10 | st2@ (57,0x05ea) park @0x1d15
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0a4h ; 0x1d1e | st3@ (1,0x4106) park @0x1d21
        DB 000h, 000h, 074h, 079h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 09dh, 000h, 000h, 075h ; 0x1d2c
        DB 00bh, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0a5h, 000h, 000h, 075h, 012h, 08bh, 046h ; 0x1d3a
        DB 006h, 005h, 046h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1d48 | st3@ (12,0x1ea6) park @0x1d51
        DB 0c4h, 004h, 08bh, 046h, 006h, 005h, 064h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x1d56 | st3@ (12,0x1ea6) park @0x1d63
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 082h, 000h, 0ffh, 076h ; 0x1d64
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h ; 0x1d72 | st3@ (12,0x1ea6) park @0x1d75
        DB 073h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x1d80 | st3@ (12,0x1ea6) park @0x1d87
        DB 08bh, 046h, 006h, 005h, 055h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x1d8e | st3@ (12,0x1ea6) park @0x1d99
        DB 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0a4h, 000h, 000h, 01fh ; 0x1d9c
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x1daa | st2@ (57,0x05ea) park @0x1dae
        DB 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x1db8 | st3@ (1,0x4106) park @0x1dba
        DB 0c9h, 0feh, 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x1dc6
        DB 0c6h, 006h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 095h, 000h ; 0x1dd4
        DB 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 099h, 000h, 0ffh, 0ffh ; 0x1de2
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 09dh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x1df0
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh ; 0x1dfe | st3@ (1,0x4106) park @0x1e0b; st2@ (57,0x05ea) park @0x1dfe
        DB 0ffh, 000h, 000h, 056h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h ; 0x1e0c | st3@ (12,0x0764) park @0x1e17
        DB 000h, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h, 00ch, 0ffh ; 0x1e1a
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0a2h, 001h, 083h ; 0x1e28
        DB 0c4h, 008h, 0c4h, 05eh, 00ah, 026h, 08bh, 057h, 017h, 069h, 0d2h, 0e8h, 003h, 0c4h ; 0x1e36
        DB 05eh, 0fah, 026h, 08bh, 05fh, 01eh, 06bh, 0dbh, 064h, 003h, 0d3h, 003h, 0c2h, 08bh ; 0x1e44
        DB 0f0h, 0c4h, 05eh, 006h, 026h, 039h, 0b7h, 09bh, 000h, 074h, 037h, 0c4h, 05eh, 006h ; 0x1e52
        DB 026h, 083h, 0bfh, 09bh, 000h, 0ffh, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1e60
        DB 090h, 00eh, 0e8h, 029h, 006h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 0b7h ; 0x1e6e
        DB 09bh, 000h, 080h, 07eh, 00eh, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1e7c
        DB 090h, 00eh, 0e8h, 0cfh, 004h, 083h, 0c4h, 004h, 0ebh, 008h, 0c4h, 05eh, 006h, 026h ; 0x1e8a
        DB 089h, 0b7h, 09bh, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1e98

SEG11C  ENDS
        END
