; O11_2855.ASM - MAIN16.DLL ord-11 cell [0x2855,0x2933) (222 B of 10840; seg 11 gid 0x1050, fn [0x2855,0x2882) + fn [0x2882,0x2933) - BYTE at the odd seam).
; Segment md5 a77fbb1e18e28511befce8f6fac653e1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 4: st2 x2, st3 x2; far-call sites 0.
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
; BYTE SEGDEF (start 0x2855 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG11C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG11C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x2855 | st3@ (1,0x4106) park @0x2862; st2@ (57,0x05ea) park @0x2856
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh, 000h, 005h, 002h, 000h ; 0x2863
        DB 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 010h, 001h, 083h, 0c4h, 002h, 01fh ; 0x2871
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x287f | st2@ (57,0x05ea) park @0x2883
        DB 01ch, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 00eh ; 0x288d | st3@ (1,0x4106) park @0x2890
        DB 0e8h, 038h, 0f1h, 083h, 0c4h, 004h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 08bh, 046h ; 0x289b
        DB 0f4h, 089h, 046h, 0f8h, 0c4h, 05eh, 00ah, 026h, 08bh, 087h, 09bh, 000h, 005h, 002h ; 0x28a9
        DB 000h, 050h, 016h, 08dh, 046h, 0eah, 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh ; 0x28b7
        DB 008h, 001h, 083h, 0c4h, 006h, 08bh, 046h, 0eeh, 003h, 046h, 0f4h, 089h, 046h, 0fch ; 0x28c5
        DB 08bh, 046h, 0f2h, 089h, 046h, 0f6h, 0c4h, 05eh, 00ah, 026h, 08bh, 087h, 09bh, 000h ; 0x28d3
        DB 005h, 002h, 000h, 050h, 016h, 08dh, 046h, 0e2h, 050h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x28e1
        DB 0ffh, 09fh, 008h, 001h, 083h, 0c4h, 006h, 08bh, 046h, 0e2h, 003h, 046h, 0f2h, 089h ; 0x28ef
        DB 046h, 0fah, 0c4h, 05eh, 006h, 08bh, 046h, 0f6h, 026h, 089h, 007h, 0c4h, 05eh, 006h ; 0x28fd
        DB 08bh, 046h, 0f8h, 026h, 089h, 047h, 002h, 0c4h, 05eh, 006h, 08bh, 046h, 0fah, 026h ; 0x290b
        DB 089h, 047h, 004h, 0c4h, 05eh, 006h, 08bh, 046h, 0fch, 026h, 089h, 047h, 006h, 08bh ; 0x2919
        DB 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2927

SEG11C  ENDS
        END
