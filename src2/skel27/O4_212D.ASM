; O4_212D.ASM - MAIN16.DLL ord-4 cell [0x212d,0x2296) (361 B of 11791; seg 4 gid 0x1018, fn [0x212d,0x2150) + fn [0x2150,0x2189) + fn [0x2236,0x2259) + fn [0x2259,0x2296) + run [0x2189,0x2236) - BYTE at the odd seam).
; Segment md5 1a95d09a1a9be709712cf6ca95b11539. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 14: st2 x4, st3 x10; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op4_ rows in any
; skel27 cell; the landed inbound demand is 1037
; records from 39 LANDED sources (by-st st3 1037;
; distinct target offsets 18; top 0x294a x587, 0x2908 x384, 0x2d35 x12, 0x2c69 x12) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O4_ cells take the provider PUBLICs at that round).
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
; BYTE SEGDEF (start 0x212d ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG04C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG04C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x212d | st3@ (1,0x4106) park @0x213a; st2@ (57,0x01c6) park @0x212e
        DB 0ffh, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 007h, 000h ; 0x213b
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x2149 | st2@ (57,0x01c6) park @0x2151
        DB 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h ; 0x2157 | st3@ (1,0x4106) park @0x215e
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x2165 | st3@ (44,0x2a1c) park @0x216e
        DB 0c4h, 004h, 00ah, 0c0h, 074h, 017h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0ffh, 000h ; 0x2173
        DB 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x2181
        DB 0cbh, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00ah, 026h, 08bh, 057h, 008h, 083h, 0c2h ; 0x218f
        DB 008h, 089h, 046h, 0fch, 089h, 056h, 0fah, 0c4h, 01eh, 04ch, 04fh, 026h, 08bh, 047h ; 0x219d
        DB 014h, 03dh, 001h, 000h, 074h, 03fh, 03dh, 002h, 000h, 074h, 002h, 0ebh, 075h, 06ah ; 0x21ab
        DB 001h, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 069h, 066h, 089h, 046h, 0f6h ; 0x21b9
        DB 066h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h ; 0x21c7 | st3@ (24,0x0ec1) park @0x21d2
        DB 000h, 083h, 0c4h, 008h, 052h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h ; 0x21d5
        DB 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0ebh, 03fh, 066h ; 0x21e3 | st3@ (42,0x22ee) park @0x21e7
        DB 083h, 03eh, 08ch, 02ch, 000h, 074h, 033h, 06ah, 000h, 0c4h, 05eh, 006h, 066h, 026h ; 0x21f1
        DB 00fh, 0bfh, 047h, 069h, 066h, 089h, 046h, 0f2h, 066h, 0ffh, 076h, 0f2h, 0ffh, 076h ; 0x21ff
        DB 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h ; 0x220d | st3@ (24,0x0ec1) park @0x2212
        DB 0ffh, 036h, 08eh, 02ch, 0ffh, 036h, 08ch, 02ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x221b | st3@ (47,0x18f9) park @0x2224
        DB 0c4h, 00ah, 0ebh, 002h, 0ebh, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x2229
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x2237 | st3@ (1,0x4106) park @0x2243; st2@ (57,0x01c6) park @0x2237
        DB 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 007h, 000h, 083h ; 0x2245
        DB 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x2253 | st2@ (57,0x01c6) park @0x225a
        DB 08eh, 0d8h, 0b8h, 01ch, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 0c4h, 05eh ; 0x2261 | st3@ (1,0x4106) park @0x2267
        DB 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x226f | st3@ (44,0x2a1c) park @0x2279
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 01bh, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0feh ; 0x227d
        DB 000h, 001h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x228b

SEG04C  ENDS
        END
