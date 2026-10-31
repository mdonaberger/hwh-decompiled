; O11_025C.ASM - MAIN16.DLL ord-11 cell [0x025c,0x05c5) (873 B of 10840; seg 11 gid 0x1050, fn [0x025c,0x03e5) + fn [0x03e5,0x05c5)).
; Segment md5 a77fbb1e18e28511befce8f6fac653e1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 19: st2 x2, st2+add x1, st3 x16; far-call sites 0.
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
; WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG11C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG11C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x025c | st3@ (1,0x4106) park @0x0269; st2@ (57,0x05ea) park @0x025d
        DB 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 017h, 068h, 0a6h, 000h, 09ah ; 0x026a
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh ; 0x0278 | st3@ (1,0x402a) park @0x0278
        DB 0c2h, 00fh, 084h, 04ah, 001h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x0286
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h ; 0x0294 | st3@ (7,0x0913) park @0x0298
        DB 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 080h, 029h, 06ah, 000h, 06ah ; 0x02a2 | st2@ (11,0x2978) park @0x02a6
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh ; 0x02b0
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 06ah, 000h, 06ah ; 0x02be | st3@ (12,0x1c58) park @0x02c2
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h, 006h, 005h, 017h, 000h, 0ffh ; 0x02cc
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 06ah, 000h, 06ah ; 0x02da | st3@ (48,0x025c) park @0x02de
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h, 006h, 005h, 046h, 000h, 0ffh ; 0x02e8
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 06ah, 000h, 06ah ; 0x02f6 | st3@ (12,0x1c58) park @0x02fa
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h, 006h, 005h, 055h, 000h, 0ffh ; 0x0304
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 06ah, 000h, 06ah ; 0x0312 | st3@ (12,0x1c58) park @0x0316
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h, 006h, 005h, 064h, 000h, 0ffh ; 0x0320
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 06ah, 000h, 06ah ; 0x032e | st3@ (12,0x1c58) park @0x0332
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h, 006h, 005h, 073h, 000h, 0ffh ; 0x033c
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 06ah, 000h, 06ah ; 0x034a | st3@ (12,0x1c58) park @0x034e
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h, 006h, 005h, 082h, 000h, 0ffh ; 0x0358
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h ; 0x0366 | st3@ (12,0x1c58) park @0x036a
        DB 026h, 0c7h, 087h, 093h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 091h ; 0x0374
        DB 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 095h, 000h, 000h, 000h ; 0x0382
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 099h, 000h, 0ffh, 0ffh, 0c4h, 05eh ; 0x0390
        DB 006h, 026h, 0c7h, 087h, 09bh, 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c6h, 087h ; 0x039e
        DB 09dh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0a4h, 000h, 001h, 0c4h, 05eh ; 0x03ac
        DB 006h, 026h, 0c6h, 087h, 0a5h, 000h, 001h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh ; 0x03ba
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 095h, 021h, 083h, 0c4h, 008h, 066h ; 0x03c8
        DB 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh ; 0x03d6
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 016h, 000h ; 0x03e4 | st2@ (57,0x05ea) park @0x03e6
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 083h, 0bfh, 0a0h, 000h, 003h ; 0x03f2 | st3@ (1,0x4106) park @0x03f3
        DB 00fh, 084h, 0b8h, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 050h, 026h, 0ffh, 077h ; 0x0400
        DB 04eh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 078h, 083h, 0c4h, 004h, 089h, 046h ; 0x040e
        DB 0fch, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh, 000h, 005h, 002h, 000h, 089h, 046h ; 0x041c
        DB 0fah, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 046h, 089h, 046h, 0f8h, 089h ; 0x042a
        DB 056h, 0f6h, 0ffh, 076h, 0fah, 0c4h, 05eh, 0f6h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh ; 0x0438
        DB 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h ; 0x0446
        DB 05eh, 0f6h, 026h, 0c6h, 047h, 00eh, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0a5h ; 0x0454
        DB 000h, 000h, 06ah, 000h, 06ah, 007h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 050h, 026h ; 0x0462
        DB 0ffh, 077h, 04eh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 098h, 003h, 083h, 0c4h ; 0x0470
        DB 008h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 050h, 026h, 0ffh, 077h, 04eh, 0c4h, 01eh ; 0x047e
        DB 00ch, 04fh, 026h, 0ffh, 05fh, 07ch, 083h, 0c4h, 004h, 089h, 056h, 0f4h, 089h, 046h ; 0x048c
        DB 0f2h, 08bh, 046h, 0fch, 089h, 046h, 0f0h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h ; 0x049a
        DB 0c2h, 046h, 089h, 046h, 0eeh, 089h, 056h, 0ech, 0ffh, 076h, 0f0h, 0c4h, 05eh, 0ech ; 0x04a8
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x04b6
        DB 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0ech, 026h, 0c6h, 047h, 00eh, 000h, 0c4h ; 0x04c4
        DB 05eh, 006h, 026h, 0c6h, 087h, 0a5h, 000h, 001h, 0c4h, 05eh, 006h, 026h, 08bh, 087h ; 0x04d2
        DB 097h, 000h, 026h, 08bh, 097h, 095h, 000h, 083h, 0c2h, 039h, 089h, 046h, 0eah, 089h ; 0x04e0
        DB 056h, 0e8h, 0c4h, 05eh, 0e8h, 026h, 08bh, 047h, 002h, 03bh, 046h, 0f4h, 075h, 00bh ; 0x04ee
        DB 0c4h, 05eh, 0e8h, 026h, 08bh, 007h, 03bh, 046h, 0f2h, 074h, 06fh, 0c4h, 05eh, 006h ; 0x04fc
        DB 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x050a | st3@ (37,0x0efa) park @0x0513
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 03bh, 097h, 097h, 000h, 075h, 02bh, 026h, 03bh ; 0x0518
        DB 087h, 095h, 000h, 075h, 024h, 016h, 08dh, 046h, 0f2h, 050h, 0c4h, 05eh, 006h, 026h ; 0x0526
        DB 0ffh, 0b7h, 097h, 000h, 026h, 0ffh, 0b7h, 095h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x0534
        DB 077h, 006h, 026h, 0ffh, 077h, 004h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ebh, 022h, 016h ; 0x0542 | st3@ (37,0x0f8c) park @0x0549
        DB 08dh, 046h, 0f2h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 097h, 000h, 026h, 0ffh ; 0x0550
        DB 0b7h, 095h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h ; 0x055e
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 0ebh, 046h, 0c4h, 05eh, 006h, 026h ; 0x056c | st3@ (37,0x0f22) park @0x056d
        DB 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x057a | st3@ (37,0x0efa) park @0x0582
        DB 004h, 0c4h, 05eh, 006h, 026h, 03bh, 097h, 097h, 000h, 075h, 009h, 026h, 03bh, 087h ; 0x0588
        DB 095h, 000h, 075h, 002h, 0ebh, 020h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 097h, 000h ; 0x0596
        DB 026h, 0ffh, 0b7h, 095h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh ; 0x05a4
        DB 077h, 004h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0b0h, 001h, 08dh, 066h ; 0x05b2 | st3@ (37,0x0ea5) park @0x05b5
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                    ; 0x05c0

SEG11C  ENDS
        END
