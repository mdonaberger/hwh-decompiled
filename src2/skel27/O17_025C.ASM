; O17_025C.ASM - MAIN16.DLL ord-17 cell [0x025c,0x05b7) (859 B of 10040; seg 17 gid 0x1080, fn [0x025c,0x030c) + fn [0x030c,0x038f) + fn [0x038f,0x03a6) + fn [0x03ee,0x05b7) + run [0x03a6,0x03ee)).
; Segment md5 7be16c8d3e812eb33d21622076f3683b. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 38: st2 x5, st2+add x2, st3 x27, st5 x4; far-call sites 0.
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
; WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG17C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG17C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x025c | st3@ (1,0x4106) park @0x0269; st2@ (57,0x087e) park @0x025d
        DB 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 015h, 068h, 02ch, 002h, 09ah ; 0x026a
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh ; 0x0278 | st3@ (1,0x402a) park @0x0278
        DB 0c2h, 074h, 073h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 00ch ; 0x0286
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0294 | st3@ (48,0x1c38) park @0x029e
        DB 083h, 0c4h, 010h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h ; 0x02a2 | st2@ (17,0x26c0) park @0x02ac
        DB 007h, 0c8h, 026h, 06ah, 000h, 06ah, 009h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x02b0 | st3@ (48,0x105f) park @0x02b8
        DB 004h, 0c4h, 05eh, 006h, 026h, 089h, 097h, 022h, 002h, 026h, 089h, 087h, 020h, 002h ; 0x02be
        DB 068h, 0d0h, 007h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 0c4h, 05eh, 006h ; 0x02cc | st3@ (1,0x4080) park @0x02d0
        DB 026h, 089h, 097h, 026h, 002h, 026h, 089h, 087h, 024h, 002h, 068h, 0d0h, 007h, 09ah ; 0x02da
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 097h, 02ah ; 0x02e8 | st3@ (1,0x4080) park @0x02e8
        DB 002h, 026h, 089h, 087h, 028h, 002h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h ; 0x02f6
        DB 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x0304 | st2@ (57,0x087e) park @0x030d
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h ; 0x0312 | st3@ (1,0x4106) park @0x0319
        DB 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h, 05ch ; 0x0320
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0c8h, 026h ; 0x032e | st2@ (17,0x26c0) park @0x0335
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 026h, 002h, 026h, 0ffh, 0b7h, 024h, 002h, 09ah ; 0x033c
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 02ah ; 0x034a | st3@ (1,0x3fa4) park @0x034a
        DB 002h, 026h, 0ffh, 0b7h, 028h, 002h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x0358 | st3@ (1,0x3fa4) park @0x035f
        DB 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0366 | st3@ (48,0x1cd0) park @0x036f
        DB 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0374
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x0382 | st3@ (1,0x3f8a) park @0x0383
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x0390 | st3@ (1,0x4106) park @0x039c; st2@ (57,0x087e) park @0x0390
        DB 000h, 000h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h ; 0x039e | st3@ (4,0x2908) park @0x03a6
        DB 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h ; 0x03ac | st3@ (4,0x2908) park @0x03b4
        DB 0deh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h ; 0x03ba | st3@ (4,0x2908) park @0x03c2
        DB 0ceh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0b0h, 0ffh ; 0x03c8
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x03d6 | st5@ (17,0x03a6) park @0x03dc
        DB 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h ; 0x03e4 | st2@ (57,0x087e) park @0x03ef; st5@ (17,0x03c2) park @0x03ec; st5@ (17,0x03b4) park @0x03e4
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 054h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x03f2 | st3@ (1,0x4106) park @0x03fc
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h ; 0x0400 | st3@ (55,0x0000) park @0x0407; st5@ (17,0x03d0) park @0x0404; st2@ (17,0x0000) park @0x0401
        DB 026h, 0c4h, 09fh, 024h, 002h, 026h, 0c6h, 007h, 000h, 066h, 08bh, 046h, 00ah, 066h ; 0x040e
        DB 089h, 046h, 0aah, 0b9h, 003h, 000h, 0bbh, 0b7h, 005h, 066h, 02eh, 08bh, 007h, 066h ; 0x041c
        DB 03bh, 046h, 0aah, 074h, 008h, 083h, 0c3h, 004h, 0e2h, 0f1h, 0e9h, 068h, 001h, 003h ; 0x042a
        DB 0c9h, 003h, 0d9h, 02eh, 0ffh, 067h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 026h ; 0x0438
        DB 002h, 026h, 0ffh, 0b7h, 024h, 002h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x0446
        DB 0e8h, 02eh, 003h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 026h, 002h ; 0x0454
        DB 026h, 0ffh, 0b7h, 024h, 002h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 06ah ; 0x0462 | st3@ (10,0x12cd) park @0x0468
        DB 000h, 06ah, 000h, 0c7h, 046h, 0bch, 006h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h ; 0x0470
        DB 026h, 002h, 026h, 0ffh, 0b7h, 024h, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh ; 0x047e | st3@ (34,0x0e42) park @0x048b
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x048c
        DB 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 06ah ; 0x049a | st3@ (42,0x169b) park @0x04a0
        DB 002h, 016h, 08dh, 046h, 0eeh, 050h, 0e9h, 0e0h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x04a8
        DB 0b7h, 026h, 002h, 026h, 0ffh, 0b7h, 024h, 002h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x04b6
        DB 090h, 00eh, 0e8h, 0e6h, 003h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h ; 0x04c4
        DB 026h, 002h, 026h, 0ffh, 0b7h, 024h, 002h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x04d2 | st3@ (10,0x12cd) park @0x04da
        DB 004h, 06ah, 000h, 06ah, 000h, 0c7h, 046h, 0bch, 00eh, 000h, 0c4h, 05eh, 006h, 026h ; 0x04e0
        DB 0ffh, 0b7h, 026h, 002h, 026h, 0ffh, 0b7h, 024h, 002h, 016h, 08dh, 046h, 0deh, 050h ; 0x04ee
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0c4h, 05eh, 006h, 026h ; 0x04fc | st3@ (34,0x0e42) park @0x04fd
        DB 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x050a | st3@ (42,0x169b) park @0x0512
        DB 00ch, 06ah, 002h, 016h, 08dh, 046h, 0deh, 050h, 0ebh, 06fh, 0c4h, 05eh, 006h, 026h ; 0x0518
        DB 0ffh, 0b7h, 026h, 002h, 026h, 0ffh, 0b7h, 024h, 002h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0526
        DB 006h, 090h, 00eh, 0e8h, 099h, 004h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x0534
        DB 0b7h, 026h, 002h, 026h, 0ffh, 0b7h, 024h, 002h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0542 | st3@ (10,0x12cd) park @0x054b
        DB 0c4h, 004h, 06ah, 000h, 06ah, 000h, 0c7h, 046h, 0bch, 016h, 000h, 0c4h, 05eh, 006h ; 0x0550
        DB 026h, 0ffh, 0b7h, 026h, 002h, 026h, 0ffh, 0b7h, 024h, 002h, 016h, 08dh, 046h, 0ceh ; 0x055e
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0c4h, 05eh, 006h ; 0x056c | st3@ (34,0x0e42) park @0x056e
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x057a | st3@ (42,0x169b) park @0x0583
        DB 0c4h, 00ch, 06ah, 002h, 016h, 08dh, 046h, 0ceh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0588 | st3@ (34,0x0f3c) park @0x0592
        DB 083h, 0c4h, 006h, 0c6h, 046h, 0afh, 001h, 0ebh, 006h, 0c6h, 046h, 0afh, 000h, 0ebh ; 0x0596
        DB 000h, 08ah, 046h, 0afh, 08bh, 056h, 0b0h, 036h, 089h, 016h, 014h, 000h, 08dh, 066h ; 0x05a4
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                    ; 0x05b2

SEG17C  ENDS
        END
