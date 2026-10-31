; O40_07BF.ASM - MAIN16.DLL ord-40 cell [0x07bf,0x0bbb) (1020 B of 9975; seg 40 gid 0x1138, fn [0x07bf,0x07fc) + fn [0x0a6f,0x0a90) + fn [0x0a90,0x0aa5) + fn [0x0aa5,0x0bbb) + run [0x07fc,0x0a6f) - BYTE at the odd seam).
; Segment md5 09a5f3af5d93dc450cddc5279a3bcbd5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 33: st2 x5, st2+add x2, st3 x25, st5 x1; far-call sites 0.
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
; BYTE SEGDEF (start 0x07bf ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

SEG40C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG40C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02ah, 000h, 09ah ; 0x07bf | st2@ (57,0x2958) park @0x07c0
        DB 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh ; 0x07cd | st5@ (40,0x0789) park @0x07d9; st2@ (40,0x0000) park @0x07d6; st3@ (1,0x4106) park @0x07cd
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh ; 0x07db | st3@ (55,0x0000) park @0x07dc
        DB 006h, 000h, 00fh, 084h, 071h, 002h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h ; 0x07e9 | st2@ (40,0x26c3) park @0x07f6
        DB 000h, 026h, 0c7h, 007h, 0cbh, 026h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 006h, 000h ; 0x07f7 | st2@ (40,0x26c3) park @0x0804
        DB 000h, 026h, 0c7h, 047h, 004h, 0e7h, 026h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh ; 0x0805
        DB 066h, 000h, 074h, 059h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 066h, 066h, 089h ; 0x0813
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch ; 0x0821
        DB 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h ; 0x082f | st3@ (55,0x030b) park @0x0833
        DB 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e0h, 00eh, 000h, 06ah, 003h ; 0x083d
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x084b
        DB 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e0h, 006h, 000h, 0ebh, 000h, 0c4h, 05eh, 006h ; 0x0859
        DB 066h, 026h, 0c7h, 047h, 066h, 000h, 000h, 000h, 000h, 08bh, 046h, 006h, 005h, 008h ; 0x0867
        DB 000h, 0ffh, 076h, 008h, 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0ffh ; 0x0875
        DB 05fh, 004h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h ; 0x0883
        DB 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 018h, 026h, 0ffh, 05fh, 004h, 083h, 0c4h ; 0x0891
        DB 004h, 08bh, 046h, 006h, 005h, 050h, 000h, 0ffh, 076h, 008h, 050h, 0c4h, 05eh, 006h ; 0x089f
        DB 026h, 0c4h, 05fh, 050h, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 08bh, 046h, 006h ; 0x08ad
        DB 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 06eh ; 0x08bb
        DB 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh ; 0x08c9
        DB 06ah, 000h, 074h, 059h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 06ah, 066h, 089h ; 0x08d7
        DB 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f8h ; 0x08e5
        DB 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h ; 0x08f3 | st3@ (55,0x030b) park @0x08f7
        DB 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e0h, 01eh, 000h, 06ah, 003h ; 0x0901
        DB 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x090f
        DB 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e0h, 016h, 000h, 0ebh, 000h, 0c4h, 05eh, 006h ; 0x091d
        DB 066h, 026h, 0c7h, 047h, 06ah, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h ; 0x092b
        DB 083h, 07fh, 02ch, 000h, 074h, 059h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 02ch ; 0x0939
        DB 066h, 089h, 046h, 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 074h, 03ah, 06ah, 000h, 0ffh ; 0x0947
        DB 076h, 0f4h, 0ffh, 076h, 0f2h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h ; 0x0955 | st3@ (55,0x030b) park @0x095b
        DB 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e0h, 02eh, 000h ; 0x0963
        DB 06ah, 003h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0c4h, 05eh, 0f2h, 026h, 0c4h, 01fh ; 0x0971
        DB 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e0h, 026h, 000h, 0ebh, 000h, 0c4h ; 0x097f
        DB 05eh, 006h, 066h, 026h, 0c7h, 047h, 02ch, 000h, 000h, 000h, 000h, 06ah, 002h, 08bh ; 0x098d
        DB 046h, 006h, 005h, 0aeh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x099b | st3@ (48,0x0a42) park @0x09a5
        DB 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 0a2h, 000h, 0ffh, 076h, 008h ; 0x09a9
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h ; 0x09b7 | st3@ (48,0x0a42) park @0x09b9
        DB 005h, 096h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x09c5 | st3@ (48,0x0a42) park @0x09cd
        DB 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x09d3
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 050h ; 0x09e1 | st3@ (41,0x0ab5) park @0x09e1
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah ; 0x09ef | st3@ (41,0x0591) park @0x09f5
        DB 002h, 08bh, 046h, 006h, 005h, 038h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x09fd | st3@ (18,0x0039) park @0x0a09
        DB 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh ; 0x0a0b
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh ; 0x0a19 | st3@ (41,0x0039) park @0x0a1d
        DB 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0a27 | st3@ (18,0x0039) park @0x0a31
        DB 083h, 0c4h, 006h, 06ah, 000h, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h, 008h ; 0x0a35
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h ; 0x0a43 | st3@ (29,0x191a) park @0x0a45
        DB 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0a51 | st3@ (1,0x3f8a) park @0x0a59
        DB 004h, 08bh, 046h, 0d4h, 036h, 0a3h, 014h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0a5f
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0a6d | st2@ (57,0x2958) park @0x0a70
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 060h, 026h, 0c6h ; 0x0a7b | st3@ (1,0x4106) park @0x0a7c
        DB 047h, 014h, 001h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x0a89 | st2@ (57,0x2958) park @0x0a91
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x0a97 | st3@ (1,0x4106) park @0x0a9d
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h, 09ah ; 0x0aa5 | st2@ (57,0x2958) park @0x0aa6
        DB 0ffh, 0ffh, 000h, 000h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 066h, 08bh ; 0x0ab3 | st3@ (1,0x4106) park @0x0ab3
        DB 046h, 00eh, 066h, 089h, 046h, 0f6h, 016h, 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h ; 0x0ac1
        DB 0fah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0acf | st3@ (42,0x3ca1) park @0x0ad8
        DB 0c4h, 00ch, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 087h, 09ah ; 0x0add
        DB 000h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0f6h, 066h, 026h, 089h, 087h, 09eh, 000h ; 0x0aeb
        DB 066h, 08bh, 046h, 0fah, 066h, 03bh, 046h, 00ah, 075h, 00ah, 066h, 08bh, 046h, 0f6h ; 0x0af9
        DB 066h, 03bh, 046h, 00eh, 074h, 036h, 066h, 0ffh, 076h, 0f6h, 066h, 0ffh, 076h, 0fah ; 0x0b07
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch ; 0x0b15 | st3@ (42,0x3b9d) park @0x0b1c
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0bbh, 000h, 001h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0b23
        DB 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h ; 0x0b31 | st3@ (42,0x02f8) park @0x0b33
        DB 087h, 0bbh, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h ; 0x0b3f | st3@ (42,0x3544) park @0x0b4a
        DB 000h, 083h, 0c4h, 004h, 066h, 06ah, 000h, 066h, 06ah, 0ffh, 066h, 0ffh, 076h, 0fah ; 0x0b4d
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h ; 0x0b5b | st3@ (42,0x3c46) park @0x0b62
        DB 089h, 056h, 0f4h, 089h, 046h, 0f2h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 034h ; 0x0b69
        DB 066h, 03bh, 046h, 0f2h, 074h, 037h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x0b77 | st3@ (42,0x02f8) park @0x0b84
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0bbh, 000h ; 0x0b85
        DB 001h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 092h, 000h, 001h, 0c4h, 05eh, 006h, 026h ; 0x0b93
        DB 0c6h, 087h, 091h, 000h, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh ; 0x0ba1 | st3@ (44,0x2daa) park @0x0bad
        DB 000h, 000h, 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0baf

SEG40C  ENDS
        END
