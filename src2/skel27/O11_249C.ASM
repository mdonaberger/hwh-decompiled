; O11_249C.ASM - MAIN16.DLL ord-11 cell [0x249c,0x2748) (684 B of 10840; seg 11 gid 0x1050, fn [0x249c,0x2567) + fn [0x2567,0x267e) + fn [0x267e,0x26cc) + fn [0x26cc,0x2748)).
; Segment md5 a77fbb1e18e28511befce8f6fac653e1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 9: st2 x4, st3 x5; far-call sites 0.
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
; WORD SEGDEF (start 0x249c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG11C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG11C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x249c | st3@ (1,0x4106) park @0x24a9; st2@ (57,0x05ea) park @0x249d
        DB 0ffh, 000h, 000h, 056h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 095h, 000h, 000h ; 0x24aa
        DB 00fh, 084h, 0a6h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 095h, 000h, 026h, 083h ; 0x24b8
        DB 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h ; 0x24c6
        DB 00fh, 085h, 08ah, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh, 000h, 005h, 004h ; 0x24d4
        DB 000h, 08bh, 0f0h, 0ebh, 010h, 06ah, 001h, 056h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x24e2
        DB 09fh, 0fch, 000h, 083h, 0c4h, 004h, 046h, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh ; 0x24f0
        DB 000h, 005h, 005h, 000h, 03bh, 0c6h, 07fh, 0e1h, 0c4h, 05eh, 006h, 026h, 08bh, 087h ; 0x24fe
        DB 09bh, 000h, 005h, 00ah, 000h, 08bh, 0f0h, 0ebh, 010h, 06ah, 001h, 056h, 0c4h, 01eh ; 0x250c
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 0fch, 000h, 083h, 0c4h, 004h, 046h, 0c4h, 05eh, 006h ; 0x251a
        DB 026h, 08bh, 087h, 09bh, 000h, 005h, 016h, 000h, 03bh, 0c6h, 07fh, 0e1h, 0c4h, 05eh ; 0x2528
        DB 006h, 026h, 08bh, 087h, 09bh, 000h, 005h, 01eh, 000h, 08bh, 0f0h, 0ebh, 010h, 06ah ; 0x2536
        DB 001h, 056h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0fch, 000h, 083h, 0c4h, 004h ; 0x2544
        DB 046h, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh, 000h, 005h, 02dh, 000h, 03bh, 0c6h ; 0x2552
        DB 07fh, 0e1h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x2560 | st2@ (57,0x05ea) park @0x2568
        DB 01eh, 08eh, 0d8h, 0b8h, 01ch, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 08bh, 046h ; 0x256e | st3@ (1,0x4106) park @0x2575
        DB 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 006h ; 0x257c
        DB 026h, 0ffh, 077h, 012h, 026h, 0ffh, 077h, 010h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x258a
        DB 05fh, 04ch, 083h, 0c4h, 008h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0f6h, 0ffh ; 0x2598
        DB 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 050h, 026h, 0ffh ; 0x25a6
        DB 077h, 04eh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 04ch, 083h, 0c4h, 008h, 066h ; 0x25b4
        DB 08bh, 046h, 00ah, 066h, 089h, 046h, 0f2h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0c4h ; 0x25c2
        DB 05eh, 006h, 026h, 0ffh, 077h, 07dh, 026h, 0ffh, 077h, 07bh, 0c4h, 01eh, 00ch, 04fh ; 0x25d0
        DB 026h, 0ffh, 05fh, 04ch, 083h, 0c4h, 008h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h ; 0x25de
        DB 0eeh, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 08ch ; 0x25ec
        DB 000h, 026h, 0ffh, 0b7h, 08ah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 04ch ; 0x25fa
        DB 083h, 0c4h, 008h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0eah, 0ffh, 076h, 0ech ; 0x2608
        DB 0ffh, 076h, 0eah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 06eh, 026h, 0ffh, 077h, 06ch ; 0x2616
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 04ch, 083h, 0c4h, 008h, 066h, 08bh, 046h ; 0x2624
        DB 00ah, 066h, 089h, 046h, 0e6h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h, 0c4h, 05eh, 006h ; 0x2632
        DB 026h, 0ffh, 077h, 05fh, 026h, 0ffh, 077h, 05dh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x2640
        DB 05fh, 04ch, 083h, 0c4h, 008h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0e2h, 0ffh ; 0x264e
        DB 076h, 0e4h, 0ffh, 076h, 0e2h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh ; 0x265c
        DB 077h, 01fh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 04ch, 083h, 0c4h, 008h, 08dh ; 0x266a
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x2678 | st2@ (57,0x05ea) park @0x267f
        DB 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 00ah, 026h ; 0x2686 | st3@ (1,0x4106) park @0x268c
        DB 08bh, 047h, 002h, 0c4h, 05eh, 006h, 026h, 003h, 087h, 093h, 000h, 089h, 046h, 0fch ; 0x2694
        DB 0c4h, 05eh, 006h, 026h, 08bh, 087h, 091h, 000h, 0c4h, 05eh, 00ah, 026h, 003h, 007h ; 0x26a2
        DB 089h, 046h, 0fah, 016h, 08dh, 046h, 0fah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x26b0
        DB 00eh, 0e8h, 0b2h, 0f4h, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x26be
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h, 09ah ; 0x26cc | st2@ (57,0x05ea) park @0x26cd
        DB 0ffh, 0ffh, 000h, 000h, 0c6h, 046h, 0fdh, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 087h ; 0x26da | st3@ (1,0x4106) park @0x26da
        DB 09bh, 000h, 005h, 002h, 000h, 0c4h, 05eh, 00ah, 026h, 089h, 007h, 0c4h, 05eh, 006h ; 0x26e8
        DB 026h, 0c4h, 09fh, 095h, 000h, 066h, 026h, 08bh, 047h, 039h, 0c4h, 05eh, 00ah, 066h ; 0x26f6
        DB 026h, 089h, 047h, 002h, 0c4h, 05eh, 00ah, 026h, 0c6h, 047h, 006h, 001h, 08bh, 046h ; 0x2704
        DB 00ch, 08bh, 056h, 00ah, 083h, 0c2h, 007h, 089h, 046h, 0fah, 089h, 056h, 0f8h, 0ffh ; 0x2712
        DB 076h, 0fah, 0ffh, 076h, 0f8h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h, 005h, 09eh ; 0x2720
        DB 000h, 026h, 0ffh, 077h, 006h, 050h, 0b9h, 008h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x272e | st3@ (1,0x47c9) park @0x2738
        DB 08ah, 046h, 0fdh, 0b4h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x273c

SEG11C  ENDS
        END
