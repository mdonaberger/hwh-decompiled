; O40_1F09.ASM - MAIN16.DLL ord-40 cell [0x1f09,0x235a) (1105 B of 9975; seg 40 gid 0x1138, fn [0x1f09,0x1ff8) + fn [0x1ff8,0x204a) + fn [0x204a,0x2111) + fn [0x2111,0x213b) + fn [0x2200,0x235a) + run [0x213b,0x2200) - BYTE at the odd seam).
; Segment md5 09a5f3af5d93dc450cddc5279a3bcbd5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 42: st2 x6, st3 x33, st5 x3; far-call sites 0.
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
; BYTE SEGDEF (start 0x1f09 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.
; MINTS 092-mintall16 (fn=0, data=2; the 114-name carrier-vacate mint, iso-true):
;   @SceneApply$qnvt1@0x141 (iso-true 0028:204a)
;   @SceneReset$qnv@0x208 (iso-true 0028:2111)

        .286

SEG40C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG40C
        PUBLIC  @SceneApply$qnvt1
        PUBLIC  @SceneReset$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1f09 | st3@ (1,0x4106) park @0x1f16; st2@ (57,0x2958) park @0x1f0a
        DB 0ffh, 000h, 000h, 0c4h, 01eh, 04ch, 04fh, 026h, 08bh, 047h, 014h, 03dh, 001h, 000h ; 0x1f17
        DB 074h, 00dh, 03dh, 002h, 000h, 074h, 00bh, 03dh, 003h, 000h, 074h, 050h, 0e9h, 087h ; 0x1f25
        DB 000h, 0e9h, 084h, 000h, 083h, 03eh, 058h, 029h, 003h, 075h, 03ah, 0c4h, 05eh, 006h ; 0x1f33
        DB 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1f41 | st3@ (2,0x0b88) park @0x1f4a
        DB 0c4h, 004h, 052h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h ; 0x1f4f
        DB 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 008h ; 0x1f5d | st3@ (2,0x0b88) park @0x1f5f
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 0ebh, 007h, 083h ; 0x1f6b | st3@ (42,0x3b9d) park @0x1f6f
        DB 03eh, 058h, 029h, 001h, 075h, 000h, 0ebh, 03ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x1f79
        DB 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h ; 0x1f87 | st3@ (2,0x0b88) park @0x1f8d
        DB 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh ; 0x1f95 | st3@ (2,0x0b88) park @0x1fa2
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1fa3
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 0ebh, 000h, 0c4h, 01eh, 04ch, 04fh ; 0x1fb1 | st3@ (42,0x3b9d) park @0x1fb2
        DB 026h, 08bh, 047h, 014h, 0a3h, 058h, 029h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x1fbf
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 092h ; 0x1fcd | st3@ (45,0x025c) park @0x1fcd
        DB 000h, 001h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 094h, 000h, 001h, 0ffh, 076h, 008h ; 0x1fdb
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh ; 0x1fe9 | st3@ (44,0x2daa) park @0x1fed
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x1ff7 | st2@ (57,0x2958) park @0x1ff9
        DB 0ffh, 0ffh, 000h, 000h, 080h, 03eh, 05ch, 04fh, 000h, 074h, 036h, 06ah, 001h, 09ah ; 0x2005 | st3@ (1,0x4106) park @0x2005
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 066h, 098h, 0c4h, 05eh, 006h, 066h, 026h ; 0x2013 | st3@ (52,0x1147) park @0x2013
        DB 009h, 087h, 08ch, 000h, 06ah, 001h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h ; 0x2021 | st3@ (52,0x1147) park @0x2028
        DB 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch ; 0x202f
        DB 04fh,09ah,0ffh,0ffh,000h,000h,083h,0c4h,00ah,01fh,05dh,04dh,0cbh
@SceneApply$qnvt1:
        DB 0b8h
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h, 09ah, 0ffh ; 0x204b | st3@ (1,0x4106) park @0x2058; st2@ (57,0x2958) park @0x204b
        DB 0ffh, 000h, 000h, 056h, 057h, 080h, 03eh, 05ch, 04fh, 000h, 00fh, 084h, 0a1h, 000h ; 0x2059
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 03ch, 0ech, 083h, 0c4h, 004h, 089h ; 0x2067
        DB 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 008h, 066h ; 0x2075
        DB 089h, 046h, 0f6h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x2083 | st3@ (12,0x07c7) park @0x208d
        DB 083h, 0c4h, 004h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 0ffh, 076h, 0f4h, 0ffh, 076h ; 0x2091
        DB 0f2h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0f0h, 089h, 046h ; 0x209f | st3@ (49,0x0ffc) park @0x20a1
        DB 0eeh, 0c4h, 05eh, 0fah, 026h, 08bh, 07fh, 015h, 057h, 0ffh, 076h, 0f0h, 0ffh, 076h ; 0x20ad
        DB 0eeh, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh ; 0x20bb
        DB 024h, 003h, 083h, 0c4h, 00ah, 08bh, 0f0h, 01eh, 068h, 0ffh, 029h, 056h, 09ah, 0ffh ; 0x20c9 | st3@ (29,0x1a98) park @0x20d6
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 057h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 0c4h ; 0x20d7
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 028h, 003h, 083h, 0c4h, 006h, 08bh, 0f0h, 01eh ; 0x20e5
        DB 068h, 01fh, 02ah, 056h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh ; 0x20f3 | st3@ (29,0x1a98) park @0x20f8
        DB 006h, 026h, 0c6h, 087h, 082h, 000h, 001h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x2101
        DB 04dh,0cbh
@SceneReset$qnv:
        DB 0b8h,0ffh,0ffh,045h,055h,08bh,0ech,01eh,08eh,0d8h,0b8h,010h
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x211d | st3@ (1,0x4106) park @0x211f
        DB 0eeh, 0eah, 083h, 0c4h, 004h, 00ah, 0c0h, 075h, 007h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x212b
        DB 04dh, 0cbh, 080h, 03eh, 05ch, 04fh, 000h, 074h, 075h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x2139
        DB 006h, 00eh, 0e8h, 061h, 0ebh, 083h, 0c4h, 004h, 089h, 056h, 0fah, 089h, 046h, 0f8h ; 0x2147
        DB 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x2155 | st3@ (12,0x07c7) park @0x215c
        DB 089h, 056h, 0f6h, 089h, 046h, 0f4h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h, 09ah, 0ffh ; 0x2163 | st3@ (49,0x0ffc) park @0x2170
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0f2h, 089h, 046h, 0f0h, 0c4h, 05eh ; 0x2171
        DB 0f8h, 026h, 08bh, 047h, 015h, 089h, 046h, 0eeh, 0ffh, 076h, 0eeh, 0ffh, 076h, 0f2h ; 0x217f
        DB 0ffh, 076h, 0f0h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 038h, 003h, 083h, 0c4h ; 0x218d
        DB 006h, 089h, 046h, 0fch, 01eh, 068h, 032h, 02ah, 0ffh, 076h, 0fch, 09ah, 0ffh, 0ffh ; 0x219b | st3@ (29,0x1a98) park @0x21a7
        DB 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 082h, 000h, 000h ; 0x21a9
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah ; 0x21b7 | st3@ (2,0x1c54) park @0x21be
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0f6h ; 0x21c5 | st3@ (2,0x1c54) park @0x21cc
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d8h, 0ffh, 000h ; 0x21d3
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x21e1 | st5@ (40,0x21be) park @0x21ee
        DB 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h, 005h, 000h, 000h ; 0x21ef
        DB 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x21fd | st2@ (57,0x2958) park @0x2201; st5@ (40,0x21cc) park @0x21fe
        DB 0b0h, 002h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh ; 0x220b | st5@ (40,0x21da) park @0x2217; st2@ (40,0x0000) park @0x2214; st3@ (1,0x4106) park @0x220e
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 014h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x2219 | st3@ (1,0x402a) park @0x2221; st3@ (55,0x0000) park @0x221a
        DB 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 02bh, 0c7h, 046h, 0e4h ; 0x2227
        DB 00eh, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 0ffh ; 0x2235
        DB 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h ; 0x2243 | st3@ (2,0x0324) park @0x2249
        DB 036h, 0ffh, 00eh, 010h, 000h, 0c7h, 046h, 0e4h, 006h, 000h, 0ebh, 000h, 08bh, 056h ; 0x2251
        DB 0fch, 08bh, 046h, 0fah, 089h, 056h, 0d6h, 089h, 046h, 0d4h, 066h, 0b8h, 0f0h, 0d8h ; 0x225f
        DB 0ffh, 0ffh, 066h, 089h, 046h, 0b4h, 066h, 089h, 046h, 0b0h, 066h, 0b8h, 0f0h, 0d8h ; 0x226d
        DB 0ffh, 0ffh, 066h, 089h, 046h, 0bch, 066h, 089h, 046h, 0b8h, 066h, 0c7h, 046h, 0c0h ; 0x227b
        DB 0f0h, 0d8h, 0ffh, 0ffh, 066h, 0c7h, 046h, 0c4h, 0f0h, 0d8h, 0ffh, 0ffh, 06ah, 000h ; 0x2289
        DB 016h, 08dh, 046h, 0b0h, 050h, 06ah, 001h, 066h, 06ah, 000h, 0ffh, 076h, 0d6h, 0ffh ; 0x2297
        DB 076h, 0d4h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 066h, 0c7h, 046h, 0b8h ; 0x22a5 | st3@ (2,0x0cc9) park @0x22a8
        DB 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0bch, 000h, 000h, 000h, 000h, 016h, 08dh ; 0x22b3
        DB 046h, 0b0h, 050h, 06ah, 001h, 066h, 06ah, 000h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h ; 0x22c1
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00eh, 066h, 08bh, 046h, 0d4h, 066h, 089h ; 0x22cf | st3@ (2,0x0e2f) park @0x22d0
        DB 046h, 0cch, 066h, 0c7h, 046h, 0d0h, 000h, 000h, 000h, 000h, 016h, 08dh, 086h, 06ch ; 0x22dd
        DB 0ffh, 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 07ch, 003h, 083h, 0c4h, 004h ; 0x22eb
        DB 0c6h, 086h, 072h, 0ffh, 001h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh, 09ah ; 0x22f9
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 084h, 0bah, 000h, 08dh ; 0x2307 | st3@ (6,0x1626) park @0x2307
        DB 086h, 066h, 0feh, 016h, 050h, 0a1h, 048h, 04fh, 005h, 011h, 000h, 0ffh, 036h, 04ah ; 0x2315
        DB 04fh, 050h, 0b9h, 006h, 001h, 09ah, 0ffh, 0ffh, 000h, 000h, 016h, 08dh, 086h, 04eh ; 0x2323 | st3@ (1,0x47c9) park @0x2329
        DB 0fdh, 050h, 016h, 08dh, 086h, 06ch, 0feh, 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x2331
        DB 09fh, 060h, 005h, 083h, 0c4h, 008h, 06ah, 05ch, 016h, 08dh, 086h, 04eh, 0fdh, 050h ; 0x233f
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 089h, 056h, 0cah, 089h, 046h ; 0x234d | st3@ (1,0x0d88) park @0x234e

SEG40C  ENDS
        END
