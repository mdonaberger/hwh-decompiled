; O11_2748.ASM - MAIN16.DLL ord-11 cell [0x2748,0x2855) (269 B of 10840; seg 11 gid 0x1050, fn [0x2748,0x2855)).
; Segment md5 a77fbb1e18e28511befce8f6fac653e1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 3: st2 x1, st3 x2; far-call sites 0.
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
; WORD SEGDEF (start 0x2748 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG11C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG11C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 020h, 000h, 09ah ; 0x2748 | st2@ (57,0x05ea) park @0x2749
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 00ah, 026h, 0c4h, 09fh, 095h, 000h, 026h, 083h ; 0x2756 | st3@ (1,0x4106) park @0x2756
        DB 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h ; 0x2764
        DB 075h, 00ch, 01eh, 068h, 0f6h, 005h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x2772 | st3@ (29,0x1963) park @0x2779
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h, 04ch, 0f2h, 083h, 0c4h, 004h, 089h ; 0x2780
        DB 056h, 0f4h, 089h, 046h, 0f2h, 08bh, 046h, 0f4h, 089h, 046h, 0f8h, 0c4h, 05eh, 00ah ; 0x278e
        DB 026h, 08bh, 087h, 09bh, 000h, 005h, 002h, 000h, 050h, 016h, 08dh, 046h, 0eah, 050h ; 0x279c
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 008h, 001h, 083h, 0c4h, 006h, 08bh, 046h ; 0x27aa
        DB 0eeh, 003h, 046h, 0f4h, 089h, 046h, 0fch, 08bh, 046h, 0f2h, 089h, 046h, 0f6h, 0c4h ; 0x27b8
        DB 05eh, 00ah, 026h, 08bh, 087h, 09bh, 000h, 005h, 002h, 000h, 050h, 016h, 08dh, 046h ; 0x27c6
        DB 0e2h, 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 008h, 001h, 083h, 0c4h, 006h ; 0x27d4
        DB 08bh, 046h, 0e2h, 003h, 046h, 0f2h, 089h, 046h, 0fah, 0c4h, 05eh, 00ah, 026h, 08bh ; 0x27e2
        DB 087h, 09bh, 000h, 005h, 002h, 000h, 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh ; 0x27f0
        DB 010h, 001h, 083h, 0c4h, 002h, 089h, 056h, 0e0h, 089h, 046h, 0deh, 083h, 07eh, 0e0h ; 0x27fe
        DB 000h, 07eh, 006h, 08bh, 046h, 0e0h, 029h, 046h, 0f8h, 083h, 07eh, 0deh, 000h, 07eh ; 0x280c
        DB 006h, 08bh, 046h, 0deh, 029h, 046h, 0f6h, 0c4h, 05eh, 006h, 08bh, 046h, 0f6h, 026h ; 0x281a
        DB 089h, 007h, 0c4h, 05eh, 006h, 08bh, 046h, 0f8h, 026h, 089h, 047h, 002h, 0c4h, 05eh ; 0x2828
        DB 006h, 08bh, 046h, 0fah, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 08bh, 046h, 0fch ; 0x2836
        DB 026h, 089h, 047h, 006h, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh ; 0x2844
        DB 05dh, 04dh, 0cbh                                ; 0x2852

SEG11C  ENDS
        END
