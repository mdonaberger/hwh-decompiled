; O4_1EB6.ASM - MAIN16.DLL ord-4 cell [0x1eb6,0x212d) (631 B of 11791; seg 4 gid 0x1018, fn [0x1eb6,0x1efd) + fn [0x2104,0x212d) + run [0x1efd,0x2104)).
; Segment md5 1a95d09a1a9be709712cf6ca95b11539. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 13: st2 x2, st3 x11; far-call sites 0.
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
; WORD SEGDEF (start 0x1eb6 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG04C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG04C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00eh, 000h, 09ah ; 0x1eb6 | st2@ (57,0x01c6) park @0x1eb7
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh ; 0x1ec4 | st3@ (1,0x4106) park @0x1ec4
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 008h, 0ffh ; 0x1ed2 | st3@ (40,0x0cad) park @0x1ed3
        DB 076h, 006h, 00eh, 0e8h, 0f6h, 0efh, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 080h ; 0x1ee0
        DB 0bfh, 0fah, 000h, 000h, 075h, 009h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1eee
        DB 0cbh, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 018h, 089h, 046h, 0fch, 089h ; 0x1efc
        DB 056h, 0fah, 068h, 0bah, 003h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh ; 0x1f0a
        DB 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h ; 0x1f18
        DB 05eh, 0fah, 026h, 0c6h, 047h, 00eh, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 036h ; 0x1f26
        DB 089h, 046h, 0f8h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 027h, 089h, 046h ; 0x1f34
        DB 0f6h, 089h, 056h, 0f4h, 0ffh, 076h, 0f8h, 0c4h, 05eh, 0f4h, 026h, 0ffh, 077h, 00ah ; 0x1f42
        DB 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h ; 0x1f50
        DB 006h, 0c4h, 05eh, 0f4h, 026h, 0c6h, 047h, 00eh, 000h, 0c4h, 01eh, 04ch, 04fh, 026h ; 0x1f5e
        DB 083h, 07fh, 014h, 001h, 075h, 017h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h ; 0x1f6c
        DB 0ffh, 077h, 044h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 06ah, 000h, 0ebh ; 0x1f7a | st3@ (2,0x0a43) park @0x1f7e
        DB 015h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 09ah, 0ffh ; 0x1f88 | st3@ (2,0x0ab9) park @0x1f95
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 06ah, 001h, 08bh, 046h, 006h, 005h, 048h, 000h ; 0x1f96
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh ; 0x1fa4 | st3@ (27,0x1a68) park @0x1fa9
        DB 006h, 026h, 0ffh, 077h, 03ah, 026h, 0ffh, 077h, 038h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1fb2 | st3@ (2,0x0a43) park @0x1fbc
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 03eh, 026h, 0ffh, 077h, 03ch ; 0x1fc0
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x1fce | st3@ (2,0x0a43) park @0x1fcf
        DB 042h, 026h, 0ffh, 077h, 040h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h ; 0x1fdc | st3@ (2,0x0a43) park @0x1fe2
        DB 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 09ah, 0ffh, 0ffh, 000h ; 0x1fea | st3@ (2,0x0a43) park @0x1ff5
        DB 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0f9h, 000h, 000h, 00fh ; 0x1ff8
        DB 085h, 0b3h, 000h, 06ah, 001h, 08bh, 046h, 006h, 005h, 073h, 000h, 0ffh, 076h, 008h ; 0x2006
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 033h, 0f6h, 0e9h, 093h, 000h ; 0x2014 | st3@ (27,0x1a68) park @0x2016
        DB 0c4h, 05eh, 006h, 026h, 039h, 0b7h, 0fch, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh ; 0x2022
        DB 002h, 033h, 0c0h, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 003h ; 0x2030
        DB 087h, 0aeh, 000h, 08bh, 0f8h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h ; 0x203e
        DB 0d8h, 026h, 08bh, 087h, 0a0h, 000h, 026h, 08bh, 097h, 09eh, 000h, 089h, 046h, 0f2h ; 0x204c
        DB 089h, 056h, 0f0h, 057h, 0c4h, 05eh, 0f0h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h ; 0x205a
        DB 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh ; 0x2068
        DB 0f0h, 026h, 0c6h, 047h, 00eh, 000h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h ; 0x2076
        DB 003h, 0d8h, 026h, 08bh, 087h, 0b6h, 000h, 026h, 00bh, 087h, 0b8h, 000h, 074h, 022h ; 0x2084
        DB 06ah, 001h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh ; 0x2092
        DB 0b7h, 0b8h, 000h, 026h, 0ffh, 0b7h, 0b6h, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x20a0
        DB 09fh, 06ch, 003h, 083h, 0c4h, 006h, 046h, 083h, 0feh, 004h, 00fh, 08ch, 066h, 0ffh ; 0x20ae
        DB 06ah, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 0c8h, 000h, 026h, 0ffh, 0b7h, 0c6h ; 0x20bc
        DB 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 06ch, 003h, 083h, 0c4h, 006h, 06ah ; 0x20ca
        DB 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 0cch, 000h, 026h, 0ffh, 0b7h, 0cah, 000h ; 0x20d8
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 06ch, 003h, 083h, 0c4h, 006h, 0c4h, 05eh ; 0x20e6
        DB 006h, 026h, 0c6h, 087h, 0fah, 000h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x20f4
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2102 | st2@ (57,0x01c6) park @0x2105
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 001h, 047h ; 0x2110 | st3@ (1,0x4106) park @0x2111
        DB 010h, 0c4h, 05eh, 006h, 08bh, 046h, 00ch, 026h, 001h, 047h, 012h, 01fh, 05dh, 04dh ; 0x211e
        DB 0cbh                                            ; 0x212c

SEG04C  ENDS
        END
