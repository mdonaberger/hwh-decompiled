; O35_0360.ASM - MAIN16.DLL ord-35 cell [0x0360,0x0850) (1264 B of 8886; seg 35 gid 0x1110, fn [0x04b7,0x05db) + fn [0x061d,0x0850) + head run [0x0360,0x04b7) + run [0x05db,0x061d)).
; Segment md5 ddea04e355d36d9b049708aed91ad18d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 43: st2 x4, st2+add x2, st3 x32, st5 x5; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op35_ rows in any
; skel27 cell; the landed inbound demand is 26
; records from 6 LANDED sources (by-st st2 3 / st3 23;
; distinct target offsets 16; top 0x21e2 x3, 0x1536 x3, 0x226a x3, 0x16c8 x2) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O35_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes; the wire lane
; owns the wire files): TASM /ml /t; the SEG35C block then the
; SEG44C block as the wave-W4E group, LINK A ONLY (S27CUT-A.RSP),
; in the FINAL W4 rank order recomputed from
; segments-manifest.json:
;   29(24) < 50(38) < 17(39) < 35(40) < 11(41) < 8(42) < 40(43)
;   < 4(44) < 42(45) < 44(46)   (Sigma 110,320 B; the full W4
;   wave)
; i.e. the O35_ block slots BETWEEN the O17 group and the O11
; group (current RSP lines 163/164) and the O44_ block slots
; AFTER the O42 group and BEFORE the T-cell tail (current lines
; 183/184; the O42_3DF9.OBJ+ row continues into the O44 block).
; GLOB-SORT HAZARD: O44_*/O35_* sort lexically BEFORE the
; O4_*/O3_* files ('4'/'5' < '_' at position 3), so a naive glob
; scatters the W4E band INTO the W4A/W3 blocks - the group order
; is EXPLICIT.  The pre-flight found NO PQ0E6E-class partial
; carrier for either segment - zero -zCSEG35C/-zCSEG44C tokens
; exist; the SEG27B.ASM stub bytes retire (SEG35C block lines
; 68-70, stub byte line 69; SEG44C block lines 125-127, stub
; byte line 126; empty SEGDEFs retained - the stub-byte
; retirement law; the SEG41C/SEG43C blocks in the same file are
; the in-file precedent).  The EXT27AV.ASM @Op44_2c2b$qnv trio
; (lines 377-379) retires name-matched, ATOMIC (the LINK-A
; provider; duplicate-public fatal otherwise); the EXT27A.ASM
; trio (lines 408-410) STAYS (LINK-B-ONLY, the W3A law).  See
; src2/target/w4e-manifest.md for the full choreography, the
; per-ord DD-flags note, census reconciliation, and the hub
; verdicts.
; WORD SEGDEF (start 0x0360 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

SEG35C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG35C

        DB 0c8h, 08bh, 046h, 0d2h, 08bh, 056h, 0d0h, 083h, 0c2h, 039h, 089h, 046h, 0c6h, 089h ; 0x0360
        DB 056h, 0c4h, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x036e | st3@ (12,0x11df) park @0x0377
        DB 0c4h, 004h, 0c4h, 05eh, 0d4h, 026h, 089h, 047h, 004h, 0ffh, 076h, 0d2h, 0ffh, 076h ; 0x037c
        DB 0d0h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 0d2h ; 0x038a | st3@ (12,0x0764) park @0x038c
        DB 0ffh, 076h, 0d0h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 09ah ; 0x0398 | st3@ (12,0x07a4) park @0x039c
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 0d4h, 026h, 089h, 047h, 006h ; 0x03a6 | st3@ (14,0x19f3) park @0x03a6
        DB 0c4h, 05eh, 0c8h, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 0d4h, 026h, 089h, 047h, 008h ; 0x03b4
        DB 0c4h, 05eh, 0c4h, 026h, 08bh, 047h, 002h, 0c4h, 05eh, 0d4h, 026h, 089h, 047h, 002h ; 0x03c2
        DB 0c4h, 05eh, 0c4h, 026h, 08bh, 007h, 0c4h, 05eh, 0d4h, 026h, 089h, 007h, 066h, 08bh ; 0x03d0
        DB 046h, 0d4h, 066h, 089h, 046h, 0c0h, 0ffh, 076h, 0c2h, 0ffh, 076h, 0c0h, 08bh, 046h ; 0x03de
        DB 006h, 005h, 044h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x03ec | st3@ (5,0x095b) park @0x03f5
        DB 0c4h, 008h, 066h, 0ffh, 046h, 0d8h, 0c4h, 05eh, 00ch, 066h, 026h, 08bh, 047h, 004h ; 0x03fa
        DB 066h, 03bh, 046h, 0d8h, 00fh, 087h, 00dh, 0ffh, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x0408
        DB 08bh, 046h, 006h, 005h, 054h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0416 | st3@ (18,0x01b6) park @0x0421
        DB 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 042h, 001h, 06ah, 00ah ; 0x0424
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x0432 | st3@ (1,0x402a) park @0x0433
        DB 00bh, 0c2h, 074h, 024h, 0c7h, 046h, 0e8h, 00eh, 000h, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x0440
        DB 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 036h ; 0x044e | st3@ (33,0x0f82) park @0x0453
        DB 083h, 02eh, 010h, 000h, 002h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h ; 0x045c
        DB 0fch, 08bh, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 089h, 057h, 066h, 026h, 089h, 047h ; 0x046a
        DB 064h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h ; 0x0478
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh ; 0x0486 | st3@ (35,0x215f) park @0x0493
        DB 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0494
        DB 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h ; 0x04a2
        DB 000h, 005h, 000h, 0ffh, 0ffh, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x04b0 | st2@ (57,0x23f8) park @0x04b8; st5@ (35,0x0493) park @0x04b5
        DB 01eh, 08eh, 0d8h, 0b8h, 022h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h ; 0x04be | st3@ (1,0x4106) park @0x04c5
        DB 00ah, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 036h ; 0x04cc | st3@ (55,0x0000) park @0x04d4; st5@ (35,0x04a1) park @0x04d1; st2@ (35,0x0000) park @0x04ce
        DB 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 00fh, 084h, 0e5h, 000h, 0c4h ; 0x04da
        DB 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0fah, 021h, 0c4h ; 0x04e8 | st2@ (35,0x21f2) park @0x04ee
        DB 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h, 047h, 018h, 05ah, 022h ; 0x04f6 | st2@ (35,0x21f2) park @0x04fc
        DB 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h, 008h, 050h, 0c4h, 05eh, 006h, 026h ; 0x0504
        DB 0c4h, 05fh, 044h, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h ; 0x0512
        DB 026h, 083h, 07fh, 064h, 000h, 074h, 059h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h ; 0x0520
        DB 064h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h ; 0x052e
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x053c | st3@ (55,0x030b) park @0x0543
        DB 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h, 00eh ; 0x054a
        DB 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h ; 0x0558
        DB 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h ; 0x0566
        DB 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 064h, 000h, 000h, 000h, 000h, 06ah, 002h ; 0x0574
        DB 08bh, 046h, 006h, 005h, 054h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0582 | st3@ (18,0x0039) park @0x058d
        DB 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h ; 0x0590
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h ; 0x059e | st3@ (36,0x0015) park @0x05a1
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h ; 0x05ac | st3@ (28,0x100c) park @0x05b1
        DB 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h ; 0x05ba | st3@ (1,0x3f8a) park @0x05c5
        DB 000h, 083h, 0c4h, 004h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 05eh, 08dh, 066h ; 0x05c8
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h ; 0x05d6 | st3@ (8,0x1b62) park @0x05db
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0f6h, 0ffh, 000h ; 0x05e4 | st3@ (35,0x215f) park @0x05e9
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d8h, 0ffh, 000h, 000h, 005h ; 0x05f2
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x0600 | st5@ (35,0x05db) park @0x060b
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x060e | st5@ (35,0x05e9) park @0x061b
        DB 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 04ah, 000h ; 0x061c | st2@ (57,0x23f8) park @0x061e
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh ; 0x062a | st3@ (55,0x0000) park @0x0636; st5@ (35,0x05f7) park @0x0633; st2@ (35,0x0000) park @0x0630; st3@ (1,0x4106) park @0x062b
        DB 000h, 000h, 066h, 083h, 07eh, 00ah, 000h, 075h, 043h, 06ah, 068h, 09ah, 0ffh, 0ffh ; 0x0638 | st3@ (1,0x402a) park @0x0644
        DB 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h ; 0x0646
        DB 021h, 0c7h, 046h, 0e4h, 00eh, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 090h, 00eh ; 0x0654
        DB 0e8h, 0ebh, 001h, 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 019h, 0c7h ; 0x0662
        DB 046h, 0e4h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h ; 0x0670
        DB 0d6h, 089h, 046h, 0d4h, 0ebh, 008h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0d4h ; 0x067e
        DB 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x068c | st3@ (28,0x1074) park @0x0699
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 046h, 006h, 005h, 054h, 000h, 0ffh, 076h ; 0x069a
        DB 008h, 050h, 08bh, 046h, 0d4h, 005h, 054h, 000h, 0ffh, 076h, 0d6h, 050h, 09ah, 0ffh ; 0x06a8 | st3@ (18,0x01b6) park @0x06b5
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 06ah, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x06b6 | st3@ (1,0x402a) park @0x06bf
        DB 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 074h, 02ch, 0c7h, 046h ; 0x06c4
        DB 0e4h, 01eh, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 064h, 026h, 0ffh, 077h, 004h ; 0x06d2
        DB 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x06e0 | st3@ (33,0x0f82) park @0x06e7
        DB 066h, 036h, 083h, 02eh, 010h, 000h, 002h, 0c7h, 046h, 0e4h, 016h, 000h, 0ebh, 000h ; 0x06ee
        DB 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 0c4h, 05eh, 0d4h, 026h, 089h, 057h, 066h, 026h ; 0x06fc
        DB 089h, 047h, 064h, 066h, 0c7h, 046h, 0d0h, 000h, 000h, 000h, 000h, 0e9h, 013h, 001h ; 0x070a
        DB 06ah, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0ceh, 089h ; 0x0718 | st3@ (1,0x402a) park @0x071b
        DB 046h, 0cch, 066h, 08bh, 046h, 0d0h, 066h, 089h, 046h, 0c8h, 066h, 0ffh, 076h, 0c8h ; 0x0726
        DB 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0734 | st3@ (24,0x0ec1) park @0x073f
        DB 000h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08bh, 047h, 004h, 0c4h, 05eh ; 0x0742
        DB 0cch, 026h, 089h, 047h, 004h, 066h, 08bh, 046h, 0d0h, 066h, 089h, 046h, 0c4h, 066h ; 0x0750
        DB 0ffh, 076h, 0c4h, 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x075e
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08bh, 047h ; 0x076c | st3@ (24,0x0ec1) park @0x076c
        DB 006h, 0c4h, 05eh, 0cch, 026h, 089h, 047h, 006h, 066h, 08bh, 046h, 0d0h, 066h, 089h ; 0x077a
        DB 046h, 0c0h, 066h, 0ffh, 076h, 0c0h, 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h ; 0x0788
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h ; 0x0796 | st3@ (24,0x0ec1) park @0x0799
        DB 026h, 08bh, 047h, 008h, 0c4h, 05eh, 0cch, 026h, 089h, 047h, 008h, 066h, 08bh, 046h ; 0x07a4
        DB 0d0h, 066h, 089h, 046h, 0bch, 066h, 0ffh, 076h, 0bch, 08bh, 046h, 006h, 005h, 044h ; 0x07b2
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh ; 0x07c0 | st3@ (24,0x0ec1) park @0x07c6
        DB 0d8h, 08eh, 0c2h, 026h, 08bh, 047h, 002h, 0c4h, 05eh, 0cch, 026h, 089h, 047h, 002h ; 0x07ce
        DB 066h, 08bh, 046h, 0d0h, 066h, 089h, 046h, 0b8h, 066h, 0ffh, 076h, 0b8h, 08bh, 046h ; 0x07dc
        DB 006h, 005h, 044h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x07ea | st3@ (24,0x0ec1) park @0x07f3
        DB 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08bh, 007h, 0c4h, 05eh, 0cch, 026h, 089h ; 0x07f8
        DB 007h, 066h, 08bh, 046h, 0cch, 066h, 089h, 046h, 0b4h, 0ffh, 076h, 0b6h, 0ffh, 076h ; 0x0806
        DB 0b4h, 08bh, 046h, 0d4h, 005h, 044h, 000h, 0ffh, 076h, 0d6h, 050h, 09ah, 0ffh, 0ffh ; 0x0814 | st3@ (5,0x095b) park @0x0820
        DB 000h, 000h, 083h, 0c4h, 008h, 066h, 0ffh, 046h, 0d0h, 0c4h, 05eh, 006h, 066h, 026h ; 0x0822
        DB 08bh, 047h, 048h, 066h, 03bh, 046h, 0d0h, 00fh, 087h, 0ddh, 0feh, 08bh, 056h, 0d6h ; 0x0830
        DB 08bh, 046h, 0d4h, 08bh, 05eh, 0d8h, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh ; 0x083e
        DB 01fh, 05dh, 04dh, 0cbh                          ; 0x084c

SEG35C  ENDS
        END
