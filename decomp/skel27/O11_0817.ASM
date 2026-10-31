; O11_0817.ASM - MAIN16.DLL ord-11 cell [0x0817,0x0bca) (947 B of 10840; seg 11 gid 0x1050, fn [0x086b,0x098f) + fn [0x098f,0x0aeb) + fn [0x0aeb,0x0bca) + head run [0x0817,0x086b) - BYTE at the odd seam).
; Segment md5 a77fbb1e18e28511befce8f6fac653e1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 13: st2 x3, st2+add x2, st3 x6, st5 x2; far-call sites 0.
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
; BYTE SEGDEF (start 0x0817 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG11C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG11C

        DB 084h, 007h, 08dh, 007h, 08dh, 007h, 08dh, 007h, 08dh, 007h, 08dh, 007h, 088h, 007h ; 0x0817
        DB 08dh, 007h, 088h, 007h, 08dh, 007h, 08dh, 007h, 08dh, 007h, 097h, 007h, 097h, 007h ; 0x0825
        DB 08dh, 007h, 097h, 007h, 097h, 007h, 088h, 007h, 084h, 007h, 088h, 007h, 092h, 007h ; 0x0833
        DB 092h, 007h, 084h, 007h, 092h, 007h, 092h, 007h, 088h, 007h, 092h, 007h, 092h, 007h ; 0x0841
        DB 084h, 007h, 092h, 007h, 092h, 007h, 084h, 007h, 092h, 007h, 088h, 007h, 088h, 007h ; 0x084f
        DB 088h, 007h, 092h, 007h, 092h, 007h, 097h, 007h, 088h, 007h, 088h, 007h, 088h, 007h ; 0x085d
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h, 09ah ; 0x086b | st2@ (57,0x05ea) park @0x086c
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 07dh, 026h, 0ffh, 077h ; 0x0879 | st3@ (1,0x4106) park @0x0879
        DB 07bh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 070h, 083h, 0c4h, 004h, 0c4h, 05eh ; 0x0887
        DB 006h, 066h, 026h, 08bh, 087h, 095h, 000h, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch ; 0x0895
        DB 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h ; 0x08a3 | st3@ (12,0x0b95) park @0x08a7
        DB 024h, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 03dh, 000h, 074h, 01ah, 0c4h, 05eh, 0fah ; 0x08b1
        DB 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h ; 0x08bf
        DB 00ah, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 074h ; 0x08cd
        DB 053h, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh, 000h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x08db
        DB 09fh, 095h, 000h, 026h, 0c4h, 05fh, 055h, 026h, 08bh, 057h, 020h, 06bh, 0d2h, 005h ; 0x08e9
        DB 003h, 0c2h, 005h, 01eh, 000h, 089h, 046h, 0f8h, 08bh, 046h, 008h, 08bh, 056h, 006h ; 0x08f7
        DB 083h, 0c2h, 073h, 089h, 046h, 0f6h, 089h, 056h, 0f4h, 0ffh, 076h, 0f8h, 0c4h, 05eh ; 0x0905
        DB 0f4h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x0913
        DB 0ffh, 05fh, 00ch, 083h, 0c4h, 006h, 0c4h, 05eh, 0f4h, 026h, 0c6h, 047h, 00eh, 000h ; 0x0921
        DB 08bh, 046h, 00ah, 089h, 046h, 0f2h, 0ffh, 076h, 0f2h, 068h, 000h, 000h, 068h, 0ffh ; 0x092f | st5@ (12,0x1dab) park @0x093c; st2@ (12,0x1dab) park @0x0939
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 07dh, 026h, 0ffh, 077h, 07bh, 0c4h, 01eh ; 0x093d
        DB 00ch, 04fh, 026h, 0ffh, 05fh, 02ch, 083h, 0c4h, 00ah, 06ah, 000h, 0c4h, 05eh, 006h ; 0x094b
        DB 026h, 0ffh, 0b7h, 08ch, 000h, 026h, 0ffh, 0b7h, 08ah, 000h, 0c4h, 01eh, 00ch, 04fh ; 0x0959
        DB 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 006h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x0967
        DB 0b7h, 08ch, 000h, 026h, 0ffh, 0b7h, 08ah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x0975
        DB 05fh, 024h, 083h, 0c4h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x0983 | st2@ (57,0x05ea) park @0x0990
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h, 09ah, 0ffh, 0ffh ; 0x0991 | st3@ (1,0x4106) park @0x099d
        DB 000h, 000h, 066h, 083h, 07eh, 00ah, 000h, 074h, 02bh, 0c4h, 05eh, 00ah, 026h, 083h ; 0x099f
        DB 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h ; 0x09ad
        DB 075h, 016h, 06ah, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x09bb
        DB 076h, 006h, 090h, 00eh, 0e8h, 02dh, 014h, 083h, 0c4h, 00ah, 066h, 083h, 07eh, 00ah ; 0x09c9
        DB 000h, 00fh, 084h, 08fh, 000h, 0c4h, 05eh, 00ah, 026h, 080h, 07fh, 03dh, 000h, 074h ; 0x09d7
        DB 02ch, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x09e5 | st3@ (12,0x0b95) park @0x09ed
        DB 004h, 00ah, 0c0h, 074h, 01ah, 0c4h, 05eh, 00ah, 026h, 083h, 07fh, 017h, 000h, 075h ; 0x09f3
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 005h, 0b8h, 001h ; 0x0a01
        DB 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 074h, 053h, 0c4h, 05eh, 006h, 066h, 08bh ; 0x0a0f
        DB 046h, 00ah, 066h, 026h, 089h, 087h, 095h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 087h ; 0x0a1d
        DB 095h, 000h, 005h, 039h, 000h, 026h, 0ffh, 0b7h, 097h, 000h, 050h, 0ffh, 076h, 008h ; 0x0a2b
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 03dh, 01ch, 083h, 0c4h, 008h, 0c4h, 05eh, 006h ; 0x0a39
        DB 026h, 0ffh, 0b7h, 097h, 000h, 026h, 0ffh, 0b7h, 095h, 000h, 09ah, 0ffh, 0ffh, 000h ; 0x0a47 | st3@ (12,0x0764) park @0x0a52
        DB 000h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x0a55
        DB 0e8h, 0f0h, 015h, 083h, 0c4h, 008h, 0ebh, 04fh, 0c4h, 05eh, 006h, 066h, 026h, 083h ; 0x0a63
        DB 0bfh, 095h, 000h, 000h, 074h, 036h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 095h, 000h ; 0x0a71
        DB 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h ; 0x0a7f
        DB 00ah, 0c0h, 075h, 01ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 03eh ; 0x0a8d
        DB 00ch, 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 09eh ; 0x0a9b
        DB 017h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h ; 0x0aa9
        DB 087h, 095h, 000h, 08bh, 046h, 00eh, 089h, 046h, 0fch, 0ffh, 076h, 0fch, 068h, 000h ; 0x0ab7 | st2@ (12,0x1dab) park @0x0ac4
        DB 000h, 068h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 08ch, 000h, 026h, 0ffh ; 0x0ac5 | st5@ (12,0x1dab) park @0x0ac7
        DB 0b7h, 08ah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 02ch, 083h, 0c4h, 00ah ; 0x0ad3
        DB 0b8h, 001h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x0ae1 | st2@ (57,0x05ea) park @0x0aec
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 014h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0aef | st3@ (1,0x4106) park @0x0af9
        DB 056h, 057h, 08bh, 076h, 00ah, 08bh, 07eh, 00ch, 0c4h, 05eh, 006h, 026h, 001h, 0b7h ; 0x0afd
        DB 093h, 000h, 0c4h, 05eh, 006h, 026h, 001h, 0bfh, 091h, 000h, 089h, 07eh, 0fch, 089h ; 0x0b0b
        DB 076h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x0b19
        DB 050h, 026h, 0ffh, 077h, 04eh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 040h, 083h ; 0x0b27
        DB 0c4h, 008h, 089h, 07eh, 0f8h, 089h, 076h, 0f6h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x0b35
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 05fh, 026h, 0ffh, 077h, 05dh, 0c4h, 01eh, 00ch ; 0x0b43
        DB 04fh, 026h, 0ffh, 05fh, 040h, 083h, 0c4h, 008h, 089h, 07eh, 0f4h, 089h, 076h, 0f2h ; 0x0b51
        DB 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 06eh, 026h ; 0x0b5f
        DB 0ffh, 077h, 06ch, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 040h, 083h, 0c4h, 008h ; 0x0b6d
        DB 089h, 07eh, 0f0h, 089h, 076h, 0eeh, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 0c4h, 05eh ; 0x0b7b
        DB 006h, 026h, 0ffh, 077h, 07dh, 026h, 0ffh, 077h, 07bh, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x0b89
        DB 0ffh, 05fh, 040h, 083h, 0c4h, 008h, 089h, 07eh, 0ech, 089h, 076h, 0eah, 0ffh, 076h ; 0x0b97
        DB 0ech, 0ffh, 076h, 0eah, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 08ch, 000h, 026h, 0ffh ; 0x0ba5
        DB 0b7h, 08ah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 040h, 083h, 0c4h, 008h ; 0x0bb3
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0bc1

SEG11C  ENDS
        END
