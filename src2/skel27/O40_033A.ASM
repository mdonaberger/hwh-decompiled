; O40_033A.ASM - MAIN16.DLL ord-40 cell [0x033a,0x07bf) (1157 B of 9975; seg 40 gid 0x1138, run [0x033a,0x07bf)).
; Segment md5 09a5f3af5d93dc450cddc5279a3bcbd5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 27: st2+add x1, st3 x23, st5 x3; far-call sites 0.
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
; WORD SEGDEF (start 0x033a even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

SEG40C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG40C

        DB 026h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 006h, 000h, 000h, 026h, 0c7h, 047h, 004h ; 0x033a | st2@ (40,0x26c3) park @0x0342
        DB 0e7h, 026h, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x0348 | st3@ (18,0x0315) park @0x0355
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h ; 0x0356
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h ; 0x0364 | st3@ (41,0x0348) park @0x0367
        DB 038h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x0372 | st3@ (18,0x0315) park @0x0379
        DB 08bh, 046h, 006h, 005h, 050h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0380 | st3@ (41,0x086d) park @0x038b
        DB 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h ; 0x038e
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 096h, 000h ; 0x039c | st3@ (41,0x0dc4) park @0x039d
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h ; 0x03aa | st3@ (48,0x09d2) park @0x03af
        DB 006h, 005h, 0a2h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x03b8 | st3@ (48,0x09d2) park @0x03c1
        DB 0c4h, 004h, 08bh, 046h, 006h, 005h, 0aeh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x03c6 | st3@ (48,0x09d2) park @0x03d3
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 06ah, 014h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x03d4 | st3@ (1,0x402a) park @0x03dd
        DB 0c4h, 002h, 089h, 056h, 0ech, 089h, 046h, 0eah, 00bh, 0c2h, 074h, 026h, 0c7h, 046h ; 0x03e2
        DB 0d0h, 00eh, 000h, 068h, 00bh, 080h, 066h, 06ah, 000h, 0ffh, 076h, 0ech, 0ffh, 076h ; 0x03f0
        DB 0eah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 066h, 036h, 0ffh, 00eh, 010h ; 0x03fe | st3@ (2,0x0284) park @0x0400
        DB 000h, 0c7h, 046h, 0d0h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0ech, 08bh, 046h, 0eah ; 0x040c
        DB 0c4h, 05eh, 006h, 026h, 089h, 057h, 068h, 026h, 089h, 047h, 066h, 0ffh, 076h, 008h ; 0x041a
        DB 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h ; 0x0428
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h ; 0x0436 | st3@ (2,0x11d5) park @0x0437
        DB 0bbh, 000h, 000h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h, 046h, 0b0h, 066h ; 0x0444
        DB 089h, 046h, 0ach, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h, 046h, 0b8h, 066h ; 0x0452
        DB 089h, 046h, 0b4h, 066h, 0c7h, 046h, 0bch, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 0c7h, 046h ; 0x0460
        DB 0c0h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 0c7h, 046h, 0b0h, 007h, 000h, 000h, 000h, 066h ; 0x046e
        DB 0c7h, 046h, 0b4h, 012h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0b8h, 012h, 000h, 000h ; 0x047c
        DB 000h, 016h, 08dh, 046h, 0ach, 050h, 06ah, 001h, 066h, 06ah, 000h, 0c4h, 05eh, 006h ; 0x048a
        DB 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0498 | st3@ (2,0x0e2f) park @0x04a1
        DB 0c4h, 00eh, 0c7h, 046h, 08ah, 000h, 000h, 0c7h, 046h, 08ch, 000h, 000h, 0c7h, 046h ; 0x04a6
        DB 08eh, 000h, 000h, 0c7h, 046h, 090h, 0ffh, 0ffh, 0c7h, 046h, 092h, 0ffh, 0ffh, 0c7h ; 0x04b4
        DB 046h, 094h, 0ffh, 0ffh, 0c7h, 046h, 096h, 000h, 000h, 0c7h, 046h, 098h, 009h, 000h ; 0x04c2
        DB 0c7h, 046h, 09ah, 000h, 000h, 0c7h, 046h, 09ch, 000h, 000h, 0c7h, 046h, 09eh, 000h ; 0x04d0
        DB 000h, 0c7h, 046h, 0a0h, 000h, 000h, 0c7h, 046h, 0a6h, 0ffh, 0ffh, 0c7h, 046h, 0aah ; 0x04de
        DB 001h, 000h, 0c7h, 046h, 0a4h, 0ffh, 0ffh, 0c7h, 046h, 0a8h, 001h, 000h, 0c7h, 046h ; 0x04ec
        DB 0a2h, 000h, 000h, 01eh, 068h, 05ah, 029h, 016h, 08dh, 046h, 08ah, 050h, 0c4h, 01eh ; 0x04fa
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 038h, 001h, 083h, 0c4h, 008h, 0c7h, 046h, 098h, 00eh ; 0x0508
        DB 000h, 066h, 06ah, 0ffh, 066h, 06ah, 000h, 016h, 08dh, 046h, 08ah, 050h, 0c4h, 05eh ; 0x0516
        DB 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0524 | st3@ (2,0x0dba) park @0x052e
        DB 083h, 0c4h, 010h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 088h, 000h, 000h, 000h ; 0x0532
        DB 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 028h, 000h, 000h, 000h, 000h ; 0x0540
        DB 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 060h, 000h, 000h, 000h, 000h, 0c4h, 05eh ; 0x054e
        DB 006h, 066h, 026h, 0c7h, 047h, 034h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h ; 0x055c
        DB 026h, 0c7h, 047h, 048h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h ; 0x056a
        DB 047h, 04ch, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 094h, 000h ; 0x0578
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 091h, 000h, 000h, 0c4h, 05eh, 006h, 026h ; 0x0586
        DB 0c6h, 087h, 095h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 092h, 000h, 000h ; 0x0594
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 07eh, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h ; 0x05a2
        DB 093h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 084h, 000h, 000h, 000h ; 0x05b0
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 083h, 000h, 001h, 0c4h, 05eh, 006h ; 0x05be
        DB 026h, 0c6h, 087h, 082h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 08ch ; 0x05cc
        DB 000h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 07fh, 000h, 0c4h ; 0x05da
        DB 05eh, 006h, 026h, 0c6h, 087h, 080h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 033h, 0c0h ; 0x05e8
        DB 066h, 026h, 089h, 087h, 0aah, 000h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 087h, 0a6h ; 0x05f6
        DB 000h, 0c4h, 05eh, 006h, 066h, 0b8h, 0ffh, 0ffh, 0ffh, 0ffh, 066h, 026h, 089h, 087h ; 0x0604
        DB 0b6h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 087h, 0b2h, 000h, 0c4h, 05eh, 006h ; 0x0612
        DB 026h, 0c6h, 087h, 081h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0bah, 000h ; 0x0620
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0bch, 000h, 000h, 0c7h, 046h, 0d0h, 016h ; 0x062e
        DB 000h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x063c | st3@ (18,0x0315) park @0x0643
        DB 06ah, 068h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0e8h, 089h ; 0x064a | st3@ (1,0x402a) park @0x064d
        DB 046h, 0e6h, 00bh, 0c2h, 074h, 02ah, 0c7h, 046h, 0d0h, 026h, 000h, 016h, 08dh, 046h ; 0x0658
        DB 0eeh, 050h, 0ffh, 036h, 006h, 021h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h, 09ah, 0ffh ; 0x0666 | st3@ (35,0x0280) park @0x0673
        DB 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h, 000h, 019h, 0c7h ; 0x0674
        DB 046h, 0d0h, 01eh, 000h, 0ebh, 000h, 08bh, 056h, 0e8h, 08bh, 046h, 0e6h, 0c4h, 05eh ; 0x0682
        DB 006h, 026h, 089h, 057h, 02eh, 026h, 089h, 047h, 02ch, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x0690
        DB 077h, 02eh, 026h, 0ffh, 077h, 02ch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 02ch, 026h ; 0x069e
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 004h, 066h, 06ah, 0ffh, 0c4h, 05eh ; 0x06ac
        DB 006h, 026h, 0ffh, 077h, 02eh, 026h, 0ffh, 077h, 02ch, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x06ba | st3@ (51,0x1be4) park @0x06c4
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02eh, 026h, 0ffh, 077h, 02ch ; 0x06c8
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 02ch, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 034h ; 0x06d6
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 064h, 000h, 000h, 06ah, 016h ; 0x06e4
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0e4h, 089h, 046h, 0e2h ; 0x06f2 | st3@ (1,0x402a) park @0x06f3
        DB 00bh, 0c2h, 074h, 021h, 0c7h, 046h, 0d0h, 036h, 000h, 0ffh, 076h, 0e4h, 0ffh, 076h ; 0x0700
        DB 0e2h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h ; 0x070e | st3@ (38,0x0772) park @0x0710
        DB 000h, 008h, 0c7h, 046h, 0d0h, 02eh, 000h, 0ebh, 000h, 08bh, 056h, 0e4h, 08bh, 046h ; 0x071c
        DB 0e2h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 06ch, 026h, 089h, 047h, 06ah, 06ah, 002h ; 0x072a
        DB 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h ; 0x0738 | st3@ (18,0x0039) park @0x073e
        DB 036h, 0ffh, 006h, 010h, 000h, 08bh, 046h, 0c4h, 036h, 0a3h, 014h, 000h, 08bh, 056h ; 0x0746
        DB 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h ; 0x0754 | st3@ (2,0x1c54) park @0x075f
        DB 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x0762 | st3@ (40,0x2634) park @0x076d
        DB 000h, 08fh, 040h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x0770 | st3@ (8,0x1b62) park @0x077b
        DB 000h, 08fh, 040h, 0f2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x077e
        DB 000h, 0d4h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h ; 0x078c
        DB 000h, 0ffh, 0ffh, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h ; 0x079a | st5@ (40,0x075f) park @0x079d
        DB 000h, 005h, 000h, 0ffh, 0ffh, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x07a8 | st5@ (40,0x076d) park @0x07ad
        DB 0ffh, 026h, 000h, 005h, 000h, 0ffh, 0ffh, 0ffh, 0ffh ; 0x07b6 | st5@ (40,0x077b) park @0x07bd

SEG40C  ENDS
        END
