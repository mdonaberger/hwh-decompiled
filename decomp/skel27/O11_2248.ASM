; O11_2248.ASM - MAIN16.DLL ord-11 cell [0x2248,0x249c) (596 B of 10840; seg 11 gid 0x1050, fn [0x2248,0x2283) + fn [0x235e,0x249c) + run [0x2283,0x235e)).
; Segment md5 a77fbb1e18e28511befce8f6fac653e1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 10: st2 x2, st3 x8; far-call sites 0.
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
; WORD SEGDEF (start 0x2248 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG11C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG11C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x2248 | st3@ (1,0x4106) park @0x2255; st2@ (57,0x05ea) park @0x2249
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 095h, 000h, 000h, 074h ; 0x2256
        DB 01ah, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 095h, 000h, 026h, 083h, 07fh, 017h, 000h ; 0x2264
        DB 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 074h, 004h, 01fh ; 0x2272
        DB 05dh, 04dh, 0cbh, 06ah, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 097h, 000h, 026h ; 0x2280
        DB 0ffh, 0b7h, 095h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 061h, 0fbh ; 0x228e
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh, 000h, 005h, 003h, 000h ; 0x229c
        DB 050h, 08bh, 046h, 006h, 005h, 046h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x22aa | st3@ (12,0x1f9c) park @0x22b6
        DB 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh, 000h, 005h ; 0x22b8
        DB 004h, 000h, 050h, 08bh, 046h, 006h, 005h, 064h, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x22c6
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh ; 0x22d4 | st3@ (12,0x1f9c) park @0x22d4
        DB 000h, 005h, 005h, 000h, 050h, 08bh, 046h, 006h, 005h, 055h, 000h, 0ffh, 076h, 008h ; 0x22e2
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x22f0 | st3@ (12,0x1f9c) park @0x22f2
        DB 087h, 09bh, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 095h, 000h, 026h, 0c4h, 05fh ; 0x22fe
        DB 055h, 026h, 003h, 047h, 022h, 005h, 00ah, 000h, 050h, 08bh, 046h, 006h, 005h, 082h ; 0x230c
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h ; 0x231a | st3@ (12,0x1f9c) park @0x2320
        DB 05eh, 006h, 026h, 08bh, 087h, 09bh, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 095h ; 0x2328
        DB 000h, 026h, 0c4h, 05fh, 055h, 026h, 08bh, 057h, 020h, 06bh, 0d2h, 005h, 003h, 0c2h ; 0x2336
        DB 005h, 01eh, 000h, 050h, 08bh, 046h, 006h, 005h, 073h, 000h, 0ffh, 076h, 008h, 050h ; 0x2344
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x2352 | st2@ (57,0x05ea) park @0x235f; st3@ (12,0x1f9c) park @0x2353
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh ; 0x2360 | st3@ (1,0x4106) park @0x236c
        DB 000h, 000h, 056h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 095h, 000h, 066h, 089h ; 0x236e
        DB 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 03dh, 000h, 074h, 02ch, 0ffh, 076h ; 0x237c
        DB 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h ; 0x238a | st3@ (12,0x0b95) park @0x238f
        DB 074h, 01ah, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h ; 0x2398
        DB 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x23a6
        DB 033h, 0c0h, 00ah, 0c0h, 00fh, 084h, 0d8h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 087h ; 0x23b4
        DB 09bh, 000h, 005h, 004h, 000h, 08bh, 0f0h, 0ebh, 02ah, 06ah, 000h, 056h, 0c4h, 01eh ; 0x23c2
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 0fch, 000h, 083h, 0c4h, 004h, 056h, 0c4h, 01eh, 00ch ; 0x23d0
        DB 04fh, 026h, 0ffh, 09fh, 0f0h, 000h, 083h, 0c4h, 002h, 056h, 0c4h, 01eh, 00ch, 04fh ; 0x23de
        DB 026h, 0ffh, 09fh, 0f4h, 000h, 083h, 0c4h, 002h, 046h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x23ec
        DB 087h, 09bh, 000h, 005h, 005h, 000h, 03bh, 0c6h, 07fh, 0c7h, 0c4h, 05eh, 006h, 026h ; 0x23fa
        DB 08bh, 087h, 09bh, 000h, 005h, 00ah, 000h, 08bh, 0f0h, 0ebh, 02ah, 06ah, 000h, 056h ; 0x2408
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0fch, 000h, 083h, 0c4h, 004h, 056h, 0c4h ; 0x2416
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0f0h, 000h, 083h, 0c4h, 002h, 056h, 0c4h, 01eh ; 0x2424
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 0f4h, 000h, 083h, 0c4h, 002h, 046h, 0c4h, 05eh, 006h ; 0x2432
        DB 026h, 08bh, 087h, 09bh, 000h, 005h, 016h, 000h, 03bh, 0c6h, 07fh, 0c7h, 0c4h, 05eh ; 0x2440
        DB 006h, 026h, 08bh, 087h, 09bh, 000h, 005h, 01eh, 000h, 08bh, 0f0h, 0ebh, 02ah, 06ah ; 0x244e
        DB 000h, 056h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0fch, 000h, 083h, 0c4h, 004h ; 0x245c
        DB 056h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0f0h, 000h, 083h, 0c4h, 002h, 056h ; 0x246a
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0f4h, 000h, 083h, 0c4h, 002h, 046h, 0c4h ; 0x2478
        DB 05eh, 006h, 026h, 08bh, 087h, 09bh, 000h, 005h, 02dh, 000h, 03bh, 0c6h, 07fh, 0c7h ; 0x2486
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh  ; 0x2494

SEG11C  ENDS
        END
