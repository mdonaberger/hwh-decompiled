; O17_23D6.ASM - MAIN16.DLL ord-17 cell [0x23d6,0x25a8) (466 B of 10040; seg 17 gid 0x1080, fn [0x23d6,0x2428) + fn [0x24e6,0x254a) + fn [0x254a,0x25a8) + run [0x2428,0x24e6)).
; Segment md5 7be16c8d3e812eb33d21622076f3683b. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 11: st2 x3, st3 x8; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op17_ rows in any
; skel27 cell; the landed inbound demand is 4
; records from 2 LANDED sources (by-st st2 3 / st3 1;
; distinct target offsets 2; top 0x26b0 x3, 0x0c51 x1) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O17_ cells take the provider PUBLICs at that round).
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
; WORD SEGDEF (start 0x23d6 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG17C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG17C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00eh, 001h, 09ah ; 0x23d6 | st2@ (57,0x087e) park @0x23d7
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h ; 0x23e4 | st3@ (1,0x4106) park @0x23e4
        DB 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0fch ; 0x23f2 | st3@ (40,0x0cad) park @0x23f6
        DB 089h, 046h, 0fah, 0c4h, 05eh, 00ah, 026h, 0c6h, 007h, 000h, 0c4h, 05eh, 0fah, 026h ; 0x2400
        DB 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah ; 0x240e
        DB 0c0h, 074h, 009h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 076h ; 0x241c
        DB 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h ; 0x242a | st3@ (12,0x071c) park @0x242f
        DB 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 01eh, 089h, 046h, 0f2h ; 0x2438
        DB 0c6h, 046h, 0f1h, 000h, 0c4h, 05eh, 00ah, 026h, 0c6h, 007h, 000h, 0c4h, 05eh, 0f6h ; 0x2446
        DB 026h, 08bh, 047h, 020h, 06bh, 0c0h, 00ah, 005h, 0beh, 00bh, 08bh, 0f8h, 057h, 090h ; 0x2454
        DB 00eh, 0e8h, 07fh, 001h, 083h, 0c4h, 002h, 089h, 046h, 0f4h, 033h, 0f6h, 0ebh, 044h ; 0x2462
        DB 068h, 000h, 001h, 016h, 08dh, 086h, 0f0h, 0feh, 050h, 056h, 057h, 090h, 00eh, 0e8h ; 0x2470
        DB 066h, 000h, 083h, 0c4h, 00ah, 016h, 08dh, 086h, 0f0h, 0feh, 050h, 0ffh, 076h, 010h ; 0x247e
        DB 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h ; 0x248c | st3@ (33,0x1aeb) park @0x2490
        DB 018h, 06ah, 064h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 05ch, 005h, 083h, 0c4h ; 0x249a
        DB 002h, 040h, 03bh, 046h, 0f2h, 077h, 004h, 0c6h, 046h, 0f1h, 001h, 046h, 03bh, 076h ; 0x24a8
        DB 0f4h, 07ch, 0b7h, 080h, 07eh, 0f1h, 000h, 074h, 01eh, 0c4h, 05eh, 0f6h, 026h, 08bh ; 0x24b6
        DB 047h, 020h, 06bh, 0c0h, 00ah, 005h, 0bfh, 00bh, 08bh, 0f8h, 057h, 0ffh, 076h, 00ch ; 0x24c4
        DB 0ffh, 076h, 00ah, 090h, 00eh, 0e8h, 059h, 001h, 083h, 0c4h, 006h, 05fh, 05eh, 08dh ; 0x24d2
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x24e0 | st2@ (57,0x087e) park @0x24e7
        DB 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 08bh, 076h, 006h ; 0x24ee | st3@ (1,0x4106) park @0x24f3
        DB 08bh, 07eh, 008h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 057h, 056h ; 0x24fc
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0cch, 004h, 083h, 0c4h, 00ah, 066h, 083h ; 0x250a
        DB 07eh, 00ah, 000h, 074h, 009h, 0c4h, 05eh, 00ah, 026h, 080h, 03fh, 000h, 075h, 01eh ; 0x2518
        DB 057h, 056h, 01eh, 068h, 0bbh, 00eh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 04ch ; 0x2526
        DB 005h, 083h, 0c4h, 008h, 01eh, 068h, 0e7h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x2534 | st3@ (29,0x1a6d) park @0x253d
        DB 0c4h, 004h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x2542 | st2@ (57,0x087e) park @0x254b
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h ; 0x2550 | st3@ (1,0x4106) park @0x2557
        DB 00ah, 066h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 056h, 0c4h, 01eh ; 0x255e
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 0c8h, 004h, 083h, 0c4h, 00ah, 066h, 083h, 07eh, 00ch ; 0x256c
        DB 000h, 074h, 009h, 0c4h, 05eh, 00ch, 026h, 080h, 03fh, 000h, 075h, 01dh, 056h, 01eh ; 0x257a
        DB 068h, 0e9h, 00eh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 04ch, 005h, 083h, 0c4h ; 0x2588
        DB 006h, 01eh, 068h, 008h, 00fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh ; 0x2596 | st3@ (29,0x1a6d) park @0x259c
        DB 01fh, 05dh, 04dh, 0cbh                          ; 0x25a4

SEG17C  ENDS
        END
