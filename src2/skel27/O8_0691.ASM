; O8_0691.ASM - MAIN16.DLL ord-8 cell [0x0691,0x0f7c) (2283 B of 9192; seg 8 gid 0x1038, fn [0x0691,0x0f7c) - BYTE at the odd seam).
; Segment md5 3e49b65f8d6b0e534a71e5f2c45879f4. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 85: st2 x2, st2+add x4, st3 x76, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op8_ rows in any
; skel27 cell; the landed inbound demand is 197
; records from 27 LANDED sources (by-st st2 87 / st3 68 / st5 42;
; distinct target offsets 47; top 0x1a05 x50, 0x1bf3 x34, 0x19d1 x26, 0x1bbf x18) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O8_ cells take the provider PUBLICs at that round).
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
; BYTE SEGDEF (start 0x0691 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG08C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG08C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 072h, 001h, 09ah ; 0x0691 | st2@ (57,0x04e4) park @0x0692
        DB 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x069f | st3@ (55,0x0000) park @0x06aa; st5@ (8,0x057b) park @0x06a7; st2@ (8,0x0000) park @0x06a4; st3@ (1,0x4106) park @0x069f
        DB 000h, 0c7h, 086h, 098h, 0feh, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x06ad
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 096h, 096h, 0feh, 089h, 086h, 094h ; 0x06bb | st3@ (33,0x1c24) park @0x06bb
        DB 0feh, 016h, 08dh, 086h, 098h, 0feh, 050h, 01eh, 068h, 0e4h, 004h, 0ffh, 0b6h, 096h ; 0x06c9
        DB 0feh, 0ffh, 0b6h, 094h, 0feh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 089h ; 0x06d7 | st3@ (1,0x2c65) park @0x06dd
        DB 086h, 09ah, 0feh, 0ffh, 0b6h, 096h, 0feh, 0ffh, 0b6h, 094h, 0feh, 09ah, 0ffh, 0ffh ; 0x06e5 | st3@ (1,0x3f8a) park @0x06f1
        DB 000h, 000h, 083h, 0c4h, 004h, 083h, 0beh, 09ah, 0feh, 001h, 074h, 034h, 066h, 06ah ; 0x06f3
        DB 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h ; 0x0701 | st5@ (8,0x1a05) park @0x070c; st2@ (8,0x1a05) park @0x0709
        DB 06ah, 000h, 016h, 08dh, 086h, 092h, 0feh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x070f | st3@ (54,0x0eeb) park @0x0718
        DB 0c4h, 004h, 08dh, 086h, 092h, 0feh, 016h, 050h, 068h, 000h, 000h, 068h, 0d1h, 019h ; 0x071d | st2@ (8,0x19d1) park @0x0726
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ah, 083h, 0beh, 098h, 0feh, 008h, 00fh ; 0x072b | st3@ (55,0x18c9) park @0x072c
        DB 085h, 0d1h, 000h, 06ah, 077h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h ; 0x0739 | st3@ (1,0x402a) park @0x073f
        DB 056h, 0ech, 089h, 046h, 0eah, 00bh, 0c2h, 074h, 03bh, 0c7h, 086h, 0a8h, 0feh, 00eh ; 0x0747
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh ; 0x0755 | st3@ (34,0x14fa) park @0x0762
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 046h, 0eeh, 016h, 050h, 0ffh, 076h, 0ech ; 0x0763
        DB 0ffh, 076h, 0eah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 036h, 083h ; 0x0771 | st3@ (48,0x156c) park @0x0775
        DB 02eh, 010h, 000h, 01dh, 0c7h, 086h, 0a8h, 0feh, 006h, 000h, 0ebh, 000h, 08bh, 056h ; 0x077f
        DB 0ech, 08bh, 046h, 0eah, 089h, 096h, 090h, 0feh, 089h, 086h, 08eh, 0feh, 06ah, 002h ; 0x078d
        DB 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0ffh ; 0x079b | st3@ (34,0x0f3c) park @0x07a1
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 0b6h, 090h, 0feh, 0ffh, 0b6h, 08eh, 0feh, 090h ; 0x07a9
        DB 00eh, 0e8h, 047h, 008h, 083h, 0c4h, 008h, 066h, 08bh, 086h, 08eh, 0feh, 066h, 089h ; 0x07b7
        DB 046h, 0e6h, 066h, 083h, 07eh, 0e6h, 000h, 074h, 03ch, 06ah, 000h, 0ffh, 076h, 0e8h ; 0x07c5
        DB 0ffh, 076h, 0e6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h ; 0x07d3 | st3@ (55,0x030b) park @0x07d7
        DB 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 086h, 0a8h, 0feh, 01eh, 000h, 06ah ; 0x07e1
        DB 003h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h, 0c4h, 05eh, 0e6h, 026h, 0c4h, 01fh, 026h ; 0x07ef
        DB 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 086h, 0a8h, 0feh, 016h, 000h, 0ebh, 000h, 0e9h ; 0x07fd
        DB 060h, 007h, 08bh, 09eh, 098h, 0feh, 04bh, 083h, 0fbh, 012h, 00fh, 087h, 0f1h, 006h ; 0x080b
        DB 003h, 0dbh, 02eh, 0ffh, 0a7h, 07ch, 00fh, 06ah, 049h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0819 | st3@ (1,0x402a) park @0x0823
        DB 083h, 0c4h, 002h, 089h, 056h, 0d4h, 089h, 046h, 0d2h, 00bh, 0c2h, 074h, 03bh, 0c7h ; 0x0827
        DB 086h, 0a8h, 0feh, 02eh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 046h ; 0x0835
        DB 0d6h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 046h, 0d6h, 016h ; 0x0843 | st3@ (34,0x14fa) park @0x0846
        DB 050h, 0ffh, 076h, 0d4h, 0ffh, 076h, 0d2h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0851 | st3@ (10,0x0967) park @0x0859
        DB 008h, 066h, 036h, 083h, 02eh, 010h, 000h, 00dh, 0c7h, 086h, 0a8h, 0feh, 026h, 000h ; 0x085f
        DB 0ebh, 000h, 08bh, 056h, 0d4h, 08bh, 046h, 0d2h, 089h, 096h, 090h, 0feh, 089h, 086h ; 0x086d
        DB 08eh, 0feh, 06ah, 002h, 016h, 08dh, 046h, 0d6h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x087b | st3@ (34,0x0f3c) park @0x0885
        DB 083h, 0c4h, 006h, 0e9h, 0afh, 006h, 06ah, 057h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0889 | st3@ (1,0x402a) park @0x0892
        DB 0c4h, 002h, 089h, 056h, 0c0h, 089h, 046h, 0beh, 00bh, 0c2h, 074h, 03bh, 0c7h, 086h ; 0x0897
        DB 0a8h, 0feh, 03eh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 046h, 0c2h ; 0x08a5
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 046h, 0c2h, 016h, 050h ; 0x08b3 | st3@ (34,0x14fa) park @0x08b5
        DB 0ffh, 076h, 0c0h, 0ffh, 076h, 0beh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x08c1 | st3@ (53,0x1449) park @0x08c8
        DB 066h, 036h, 083h, 02eh, 010h, 000h, 011h, 0c7h, 086h, 0a8h, 0feh, 036h, 000h, 0ebh ; 0x08cf
        DB 000h, 08bh, 056h, 0c0h, 08bh, 046h, 0beh, 089h, 096h, 090h, 0feh, 089h, 086h, 08eh ; 0x08dd
        DB 0feh, 06ah, 002h, 016h, 08dh, 046h, 0c2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x08eb | st3@ (34,0x0f3c) park @0x08f4
        DB 0c4h, 006h, 0e9h, 040h, 006h, 06ah, 04ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x08f9 | st3@ (1,0x402a) park @0x0901
        DB 002h, 089h, 056h, 0ach, 089h, 046h, 0aah, 00bh, 0c2h, 074h, 03bh, 0c7h, 086h, 0a8h ; 0x0907
        DB 0feh, 04eh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 046h, 0aeh, 050h ; 0x0915
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 046h, 0aeh, 016h, 050h, 0ffh ; 0x0923 | st3@ (34,0x14fa) park @0x0924
        DB 076h, 0ach, 0ffh, 076h, 0aah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h ; 0x0931 | st3@ (15,0x0d03) park @0x0937
        DB 036h, 083h, 02eh, 010h, 000h, 00eh, 0c7h, 086h, 0a8h, 0feh, 046h, 000h, 0ebh, 000h ; 0x093f
        DB 08bh, 056h, 0ach, 08bh, 046h, 0aah, 089h, 096h, 090h, 0feh, 089h, 086h, 08eh, 0feh ; 0x094d
        DB 06ah, 002h, 016h, 08dh, 046h, 0aeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x095b | st3@ (34,0x0f3c) park @0x0963
        DB 006h, 0e9h, 0d1h, 005h, 06ah, 04ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h ; 0x0969 | st3@ (1,0x402a) park @0x0970
        DB 089h, 056h, 098h, 089h, 046h, 096h, 00bh, 0c2h, 074h, 03bh, 0c7h, 086h, 0a8h, 0feh ; 0x0977
        DB 05eh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 046h, 09ah, 050h, 09ah ; 0x0985
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 046h, 09ah, 016h, 050h, 0ffh, 076h ; 0x0993 | st3@ (34,0x14fa) park @0x0993
        DB 098h, 0ffh, 076h, 096h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 036h ; 0x09a1 | st3@ (30,0x1704) park @0x09a6
        DB 083h, 02eh, 010h, 000h, 00eh, 0c7h, 086h, 0a8h, 0feh, 056h, 000h, 0ebh, 000h, 08bh ; 0x09af
        DB 056h, 098h, 08bh, 046h, 096h, 089h, 096h, 090h, 0feh, 089h, 086h, 08eh, 0feh, 06ah ; 0x09bd
        DB 002h, 016h, 08dh, 046h, 09ah, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x09cb | st3@ (34,0x0f3c) park @0x09d2
        DB 0e9h, 062h, 005h, 06ah, 04ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h ; 0x09d9 | st3@ (1,0x402a) park @0x09df
        DB 056h, 084h, 089h, 046h, 082h, 00bh, 0c2h, 074h, 03bh, 0c7h, 086h, 0a8h, 0feh, 06eh ; 0x09e7
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 046h, 086h, 050h, 09ah, 0ffh ; 0x09f5 | st3@ (34,0x14fa) park @0x0a02
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 046h, 086h, 016h, 050h, 0ffh, 076h, 084h ; 0x0a03
        DB 0ffh, 076h, 082h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 036h, 083h ; 0x0a11 | st3@ (30,0x0dd6) park @0x0a15
        DB 02eh, 010h, 000h, 00eh, 0c7h, 086h, 0a8h, 0feh, 066h, 000h, 0ebh, 000h, 08bh, 056h ; 0x0a1f
        DB 084h, 08bh, 046h, 082h, 089h, 096h, 090h, 0feh, 089h, 086h, 08eh, 0feh, 06ah, 002h ; 0x0a2d
        DB 016h, 08dh, 046h, 086h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0e9h ; 0x0a3b | st3@ (34,0x0f3c) park @0x0a41
        DB 0f3h, 004h, 06ah, 04ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 096h ; 0x0a49 | st3@ (1,0x402a) park @0x0a4e
        DB 070h, 0ffh, 089h, 086h, 06eh, 0ffh, 00bh, 0c2h, 074h, 03fh, 0c7h, 086h, 0a8h, 0feh ; 0x0a57
        DB 07eh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 086h, 072h, 0ffh, 050h ; 0x0a65
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 086h, 072h, 0ffh, 016h, 050h ; 0x0a73 | st3@ (34,0x14fa) park @0x0a74
        DB 0ffh, 0b6h, 070h, 0ffh, 0ffh, 0b6h, 06eh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0a81 | st3@ (27,0x0cda) park @0x0a8a
        DB 0c4h, 008h, 066h, 036h, 083h, 02eh, 010h, 000h, 00eh, 0c7h, 086h, 0a8h, 0feh, 076h ; 0x0a8f
        DB 000h, 0ebh, 000h, 08bh, 096h, 070h, 0ffh, 08bh, 086h, 06eh, 0ffh, 089h, 096h, 090h ; 0x0a9d
        DB 0feh, 089h, 086h, 08eh, 0feh, 06ah, 002h, 016h, 08dh, 086h, 072h, 0ffh, 050h, 09ah ; 0x0aab
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0e9h, 07bh, 004h, 06ah, 04ah, 09ah, 0ffh ; 0x0ab9 | st3@ (1,0x402a) park @0x0ac6; st3@ (34,0x0f3c) park @0x0ab9
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 096h, 05ch, 0ffh, 089h, 086h, 05ah, 0ffh ; 0x0ac7
        DB 00bh, 0c2h, 074h, 03fh, 0c7h, 086h, 0a8h, 0feh, 08eh, 000h, 0ffh, 076h, 008h, 0ffh ; 0x0ad5
        DB 076h, 006h, 016h, 08dh, 086h, 05eh, 0ffh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0ae3 | st3@ (34,0x14fa) park @0x0aec
        DB 0c4h, 008h, 08dh, 086h, 05eh, 0ffh, 016h, 050h, 0ffh, 0b6h, 05ch, 0ffh, 0ffh, 0b6h ; 0x0af1
        DB 05ah, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 036h, 083h, 02eh ; 0x0aff | st3@ (19,0x111a) park @0x0b02
        DB 010h, 000h, 00eh, 0c7h, 086h, 0a8h, 0feh, 086h, 000h, 0ebh, 000h, 08bh, 096h, 05ch ; 0x0b0d
        DB 0ffh, 08bh, 086h, 05ah, 0ffh, 089h, 096h, 090h, 0feh, 089h, 086h, 08eh, 0feh, 06ah ; 0x0b1b
        DB 002h, 016h, 08dh, 086h, 05eh, 0ffh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0b29 | st3@ (34,0x0f3c) park @0x0b31
        DB 006h, 0e9h, 003h, 004h, 06ah, 04ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h ; 0x0b37 | st3@ (1,0x402a) park @0x0b3e
        DB 089h, 096h, 048h, 0ffh, 089h, 086h, 046h, 0ffh, 00bh, 0c2h, 074h, 03fh, 0c7h, 086h ; 0x0b45
        DB 0a8h, 0feh, 09eh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 086h, 04ah ; 0x0b53
        DB 0ffh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 086h, 04ah, 0ffh ; 0x0b61 | st3@ (34,0x14fa) park @0x0b64
        DB 016h, 050h, 0ffh, 0b6h, 048h, 0ffh, 0ffh, 0b6h, 046h, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x0b6f | st3@ (19,0x111a) park @0x0b7a
        DB 000h, 083h, 0c4h, 008h, 066h, 036h, 083h, 02eh, 010h, 000h, 00eh, 0c7h, 086h, 0a8h ; 0x0b7d
        DB 0feh, 096h, 000h, 0ebh, 000h, 08bh, 096h, 048h, 0ffh, 08bh, 086h, 046h, 0ffh, 089h ; 0x0b8b
        DB 096h, 090h, 0feh, 089h, 086h, 08eh, 0feh, 06ah, 002h, 016h, 08dh, 086h, 04ah, 0ffh ; 0x0b99
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0ffh, 0b6h, 090h, 0feh, 0ffh ; 0x0ba7 | st3@ (34,0x0f3c) park @0x0ba9
        DB 0b6h, 08eh, 0feh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0e9h, 07bh, 003h ; 0x0bb5 | st3@ (19,0x1219) park @0x0bb9
        DB 06ah, 056h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 096h, 034h, 0ffh ; 0x0bc3 | st3@ (1,0x402a) park @0x0bc6
        DB 089h, 086h, 032h, 0ffh, 00bh, 0c2h, 074h, 03fh, 0c7h, 086h, 0a8h, 0feh, 0aeh, 000h ; 0x0bd1
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 086h, 036h, 0ffh, 050h, 09ah, 0ffh ; 0x0bdf | st3@ (34,0x14fa) park @0x0bec
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 086h, 036h, 0ffh, 016h, 050h, 0ffh, 0b6h ; 0x0bed
        DB 034h, 0ffh, 0ffh, 0b6h, 032h, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x0bfb | st3@ (46,0x0757) park @0x0c02
        DB 066h, 036h, 083h, 02eh, 010h, 000h, 011h, 0c7h, 086h, 0a8h, 0feh, 0a6h, 000h, 0ebh ; 0x0c09
        DB 000h, 08bh, 096h, 034h, 0ffh, 08bh, 086h, 032h, 0ffh, 089h, 096h, 090h, 0feh, 089h ; 0x0c17
        DB 086h, 08eh, 0feh, 06ah, 002h, 016h, 08dh, 086h, 036h, 0ffh, 050h, 09ah, 0ffh, 0ffh ; 0x0c25 | st3@ (34,0x0f3c) park @0x0c31
        DB 000h, 000h, 083h, 0c4h, 006h, 0e9h, 003h, 003h, 06ah, 04dh, 09ah, 0ffh, 0ffh, 000h ; 0x0c33 | st3@ (1,0x402a) park @0x0c3e
        DB 000h, 083h, 0c4h, 002h, 089h, 096h, 020h, 0ffh, 089h, 086h, 01eh, 0ffh, 00bh, 0c2h ; 0x0c41
        DB 074h, 03fh, 0c7h, 086h, 0a8h, 0feh, 0beh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0c4f
        DB 016h, 08dh, 086h, 022h, 0ffh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x0c5d | st3@ (34,0x14fa) park @0x0c64
        DB 08dh, 086h, 022h, 0ffh, 016h, 050h, 0ffh, 0b6h, 020h, 0ffh, 0ffh, 0b6h, 01eh, 0ffh ; 0x0c6b
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 036h, 083h, 02eh, 010h, 000h ; 0x0c79 | st3@ (22,0x06f4) park @0x0c7a
        DB 00eh, 0c7h, 086h, 0a8h, 0feh, 0b6h, 000h, 0ebh, 000h, 08bh, 096h, 020h, 0ffh, 08bh ; 0x0c87
        DB 086h, 01eh, 0ffh, 089h, 096h, 090h, 0feh, 089h, 086h, 08eh, 0feh, 06ah, 002h, 016h ; 0x0c95
        DB 08dh, 086h, 022h, 0ffh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0e9h ; 0x0ca3 | st3@ (34,0x0f3c) park @0x0ca9
        DB 08bh, 002h, 06ah, 049h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 096h ; 0x0cb1 | st3@ (1,0x402a) park @0x0cb6
        DB 00ch, 0ffh, 089h, 086h, 00ah, 0ffh, 00bh, 0c2h, 074h, 03fh, 0c7h, 086h, 0a8h, 0feh ; 0x0cbf
        DB 0ceh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 086h, 00eh, 0ffh, 050h ; 0x0ccd
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 086h, 00eh, 0ffh, 016h, 050h ; 0x0cdb | st3@ (34,0x14fa) park @0x0cdc
        DB 0ffh, 0b6h, 00ch, 0ffh, 0ffh, 0b6h, 00ah, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0ce9 | st3@ (21,0x149e) park @0x0cf2
        DB 0c4h, 008h, 066h, 036h, 083h, 02eh, 010h, 000h, 00eh, 0c7h, 086h, 0a8h, 0feh, 0c6h ; 0x0cf7
        DB 000h, 0ebh, 000h, 08bh, 096h, 00ch, 0ffh, 08bh, 086h, 00ah, 0ffh, 089h, 096h, 090h ; 0x0d05
        DB 0feh, 089h, 086h, 08eh, 0feh, 06ah, 002h, 016h, 08dh, 086h, 00eh, 0ffh, 050h, 09ah ; 0x0d13
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0e9h, 013h, 002h, 06ah, 049h, 09ah, 0ffh ; 0x0d21 | st3@ (1,0x402a) park @0x0d2e; st3@ (34,0x0f3c) park @0x0d21
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 096h, 0f8h, 0feh, 089h, 086h, 0f6h, 0feh ; 0x0d2f
        DB 00bh, 0c2h, 074h, 03fh, 0c7h, 086h, 0a8h, 0feh, 0deh, 000h, 0ffh, 076h, 008h, 0ffh ; 0x0d3d
        DB 076h, 006h, 016h, 08dh, 086h, 0fah, 0feh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0d4b | st3@ (34,0x14fa) park @0x0d54
        DB 0c4h, 008h, 08dh, 086h, 0fah, 0feh, 016h, 050h, 0ffh, 0b6h, 0f8h, 0feh, 0ffh, 0b6h ; 0x0d59
        DB 0f6h, 0feh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 036h, 083h, 02eh ; 0x0d67 | st3@ (49,0x1919) park @0x0d6a
        DB 010h, 000h, 00eh, 0c7h, 086h, 0a8h, 0feh, 0d6h, 000h, 0ebh, 000h, 08bh, 096h, 0f8h ; 0x0d75
        DB 0feh, 08bh, 086h, 0f6h, 0feh, 089h, 096h, 090h, 0feh, 089h, 086h, 08eh, 0feh, 06ah ; 0x0d83
        DB 002h, 016h, 08dh, 086h, 0fah, 0feh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0d91 | st3@ (34,0x0f3c) park @0x0d99
        DB 006h, 0e9h, 09bh, 001h, 06ah, 046h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h ; 0x0d9f | st3@ (1,0x402a) park @0x0da6
        DB 089h, 096h, 0e4h, 0feh, 089h, 086h, 0e2h, 0feh, 00bh, 0c2h, 074h, 03fh, 0c7h, 086h ; 0x0dad
        DB 0a8h, 0feh, 0eeh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 086h, 0e6h ; 0x0dbb
        DB 0feh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 086h, 0e6h, 0feh ; 0x0dc9 | st3@ (34,0x14fa) park @0x0dcc
        DB 016h, 050h, 0ffh, 0b6h, 0e4h, 0feh, 0ffh, 0b6h, 0e2h, 0feh, 09ah, 0ffh, 0ffh, 000h ; 0x0dd7 | st3@ (28,0x0be7) park @0x0de2
        DB 000h, 083h, 0c4h, 008h, 066h, 036h, 083h, 02eh, 010h, 000h, 00dh, 0c7h, 086h, 0a8h ; 0x0de5
        DB 0feh, 0e6h, 000h, 0ebh, 000h, 08bh, 096h, 0e4h, 0feh, 08bh, 086h, 0e2h, 0feh, 089h ; 0x0df3
        DB 096h, 090h, 0feh, 089h, 086h, 08eh, 0feh, 06ah, 002h, 016h, 08dh, 086h, 0e6h, 0feh ; 0x0e01
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0e9h, 023h, 001h, 06ah, 064h ; 0x0e0f | st3@ (34,0x0f3c) park @0x0e11
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 096h, 0d0h, 0feh, 089h, 086h ; 0x0e1d | st3@ (1,0x402a) park @0x0e1e
        DB 0ceh, 0feh, 00bh, 0c2h, 074h, 03fh, 0c7h, 086h, 0a8h, 0feh, 0feh, 000h, 0ffh, 076h ; 0x0e2b
        DB 008h, 0ffh, 076h, 006h, 016h, 08dh, 086h, 0d2h, 0feh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0e39 | st3@ (34,0x14fa) park @0x0e44
        DB 000h, 083h, 0c4h, 008h, 08dh, 086h, 0d2h, 0feh, 016h, 050h, 0ffh, 0b6h, 0d0h, 0feh ; 0x0e47
        DB 0ffh, 0b6h, 0ceh, 0feh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 036h ; 0x0e55 | st3@ (26,0x1ca2) park @0x0e5a
        DB 083h, 02eh, 010h, 000h, 015h, 0c7h, 086h, 0a8h, 0feh, 0f6h, 000h, 0ebh, 000h, 08bh ; 0x0e63
        DB 096h, 0d0h, 0feh, 08bh, 086h, 0ceh, 0feh, 089h, 096h, 090h, 0feh, 089h, 086h, 08eh ; 0x0e71
        DB 0feh, 06ah, 002h, 016h, 08dh, 086h, 0d2h, 0feh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0e7f | st3@ (34,0x0f3c) park @0x0e89
        DB 083h, 0c4h, 006h, 0e9h, 0abh, 000h, 06ah, 068h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0e8d | st3@ (1,0x402a) park @0x0e96
        DB 0c4h, 002h, 089h, 096h, 0bch, 0feh, 089h, 086h, 0bah, 0feh, 00bh, 0c2h, 074h, 03fh ; 0x0e9b
        DB 0c7h, 086h, 0a8h, 0feh, 00eh, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh ; 0x0ea9
        DB 086h, 0beh, 0feh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 086h ; 0x0eb7 | st3@ (34,0x14fa) park @0x0ebc
        DB 0beh, 0feh, 016h, 050h, 0ffh, 0b6h, 0bch, 0feh, 0ffh, 0b6h, 0bah, 0feh, 09ah, 0ffh ; 0x0ec5 | st3@ (35,0x1b5b) park @0x0ed2
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 036h, 083h, 02eh, 010h, 000h, 019h, 0c7h ; 0x0ed3
        DB 086h, 0a8h, 0feh, 006h, 001h, 0ebh, 000h, 08bh, 096h, 0bch, 0feh, 08bh, 086h, 0bah ; 0x0ee1
        DB 0feh, 089h, 096h, 090h, 0feh, 089h, 086h, 08eh, 0feh, 06ah, 002h, 016h, 08dh, 086h ; 0x0eef
        DB 0beh, 0feh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0ebh, 034h, 066h ; 0x0efd | st3@ (34,0x0f3c) park @0x0f01
        DB 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh ; 0x0f0b | st5@ (8,0x1a05) park @0x0f17; st2@ (8,0x1a05) park @0x0f14
        DB 066h, 06ah, 000h, 016h, 08dh, 086h, 08ch, 0feh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0f19 | st3@ (54,0x0eeb) park @0x0f23
        DB 083h, 0c4h, 004h, 08dh, 086h, 08ch, 0feh, 016h, 050h, 068h, 000h, 000h, 068h, 0d1h ; 0x0f27 | st2@ (8,0x19d1) park @0x0f31
        DB 019h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ah, 066h, 06ah, 0ffh, 0ffh, 0b6h ; 0x0f35 | st3@ (55,0x18c9) park @0x0f37
        DB 090h, 0feh, 0ffh, 0b6h, 08eh, 0feh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh ; 0x0f43 | st3@ (2,0x10f9) park @0x0f50
        DB 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 0ffh, 0b6h, 090h, 0feh, 0ffh, 0b6h, 08eh, 0feh ; 0x0f51
        DB 0c4h, 09eh, 08eh, 0feh, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 004h ; 0x0f5f
        DB 08bh, 086h, 09ch, 0feh, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0f6d
        DB 0cbh                                            ; 0x0f7b

SEG08C  ENDS
        END
