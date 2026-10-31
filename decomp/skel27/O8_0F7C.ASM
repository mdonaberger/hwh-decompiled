; O8_0F7C.ASM - MAIN16.DLL ord-8 cell [0x0f7c,0x1278) (764 B of 9192; seg 8 gid 0x1038, fn [0x1002,0x1278) + head run [0x0f7c,0x1002)).
; Segment md5 3e49b65f8d6b0e534a71e5f2c45879f4. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 28: st2 x2, st3 x22, st5 x4; far-call sites 0.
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
; WORD SEGDEF (start 0x0f7c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG08C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG08C

        DB 0feh, 008h, 06dh, 009h, 0dch, 009h, 04bh, 00ah, 0c3h, 00bh, 00ah, 00fh, 020h, 008h ; 0x0f7c
        DB 00ah, 00fh, 08fh, 008h, 00ah, 00fh, 00ah, 00fh, 03bh, 00bh, 0a3h, 00dh, 02bh, 00dh ; 0x0f8a
        DB 03bh, 00ch, 0b3h, 00ch, 01bh, 00eh, 093h, 00eh, 0c3h, 00ah, 0ffh, 0ffh, 000h, 000h ; 0x0f98 | st3@ (8,0x1b62) park @0x0fa2
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0fa6 | st3@ (8,0x1ad9) park @0x0fb0
        DB 087h, 020h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0fb4 | st3@ (8,0x1a52) park @0x0fbe
        DB 087h, 020h, 0f2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0fc2
        DB 0d4h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x0fd0
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h ; 0x0fde | st5@ (8,0x0fa2) park @0x0fe0
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0fec | st5@ (8,0x0fb0) park @0x0ff0
        DB 026h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x0ffa | st2@ (57,0x04e4) park @0x1003; st5@ (8,0x0fbe) park @0x1000
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 032h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh ; 0x1008 | st2@ (8,0x0000) park @0x1015; st3@ (1,0x4106) park @0x1010
        DB 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 068h, 09ah, 0ffh, 0ffh ; 0x1016 | st3@ (1,0x402a) park @0x1022; st3@ (55,0x0000) park @0x101b; st5@ (8,0x0fcc) park @0x1018
        DB 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h ; 0x1024
        DB 03ah, 0c7h, 046h, 0e0h, 00eh, 000h, 08bh, 046h, 006h, 005h, 057h, 000h, 0ffh, 076h ; 0x1032
        DB 008h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1040 | st3@ (48,0x1b53) park @0x1049
        DB 0c4h, 004h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x104e | st3@ (35,0x0280) park @0x1058
        DB 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h, 000h, 019h, 0c7h, 046h, 0e0h, 006h ; 0x105c
        DB 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0d2h, 089h, 046h ; 0x106a
        DB 0d0h, 08bh, 046h, 006h, 005h, 067h, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 0d2h ; 0x1078
        DB 0ffh, 076h, 0d0h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 06ah, 000h ; 0x1086 | st3@ (35,0x20c0) park @0x108a
        DB 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 0ffh, 066h, 06ah, 0ffh, 01eh, 068h ; 0x1094
        DB 0e8h, 004h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x10a2 | st3@ (2,0x0d71) park @0x10ab
        DB 0c4h, 01ch, 066h, 06ah, 0ffh, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 0ffh, 076h, 00ch ; 0x10b0
        DB 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 0ffh, 076h, 0d2h ; 0x10be | st3@ (2,0x10f9) park @0x10c2
        DB 0ffh, 076h, 0d0h, 0c4h, 05eh, 0d0h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 034h, 083h ; 0x10cc
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 046h, 000h, 00fh, 084h, 0afh, 000h ; 0x10da
        DB 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x10e8 | st3@ (35,0x08e4) park @0x10ef
        DB 00ah, 0c0h, 00fh, 084h, 09bh, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah ; 0x10f6
        DB 000h, 066h, 06ah, 0ffh, 066h, 06ah, 0ffh, 01eh, 068h, 0eah, 004h, 0ffh, 076h, 00ch ; 0x1104
        DB 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch, 06ah, 056h, 09ah ; 0x1112 | st3@ (2,0x0d71) park @0x1116
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh ; 0x1120 | st3@ (1,0x402a) park @0x1120
        DB 0c2h, 074h, 030h, 0c7h, 046h, 0e0h, 01eh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x112e
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 050h, 0ffh, 076h, 0f8h, 0ffh, 076h ; 0x113c | st3@ (48,0x1a2e) park @0x113d
        DB 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 036h, 083h, 02eh, 010h ; 0x114a | st3@ (46,0x025c) park @0x114c
        DB 000h, 011h, 0c7h, 046h, 0e0h, 016h, 000h, 0ebh, 000h, 08bh, 056h, 0f8h, 08bh, 046h ; 0x1158
        DB 0f6h, 089h, 056h, 0ceh, 089h, 046h, 0cch, 066h, 06ah, 0ffh, 0ffh, 076h, 0ceh, 0ffh ; 0x1166
        DB 076h, 0cch, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1174 | st3@ (2,0x10f9) park @0x117d
        DB 0c4h, 00ch, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 0c4h, 05eh, 0cch, 026h, 0c4h, 01fh ; 0x1182
        DB 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh ; 0x1190
        DB 04bh, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 00fh ; 0x119e
        DB 085h, 09ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah ; 0x11ac
        DB 0ffh, 066h, 06ah, 0ffh, 01eh, 068h, 0ech, 004h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x11ba
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch, 06ah, 057h, 09ah, 0ffh, 0ffh, 000h ; 0x11c8 | st3@ (1,0x402a) park @0x11d3; st3@ (2,0x0d71) park @0x11c9
        DB 000h, 083h, 0c4h, 002h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 00bh, 0c2h, 074h, 02fh ; 0x11d6
        DB 0c7h, 046h, 0e0h, 02eh, 000h, 06ah, 000h, 06ah, 004h, 08bh, 046h, 006h, 005h, 047h ; 0x11e4
        DB 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 09ah, 0ffh, 0ffh ; 0x11f2 | st3@ (53,0x0c14) park @0x11fe
        DB 000h, 000h, 083h, 0c4h, 00ch, 066h, 036h, 083h, 02eh, 010h, 000h, 011h, 0c7h, 046h ; 0x1200
        DB 0e0h, 026h, 000h, 0ebh, 000h, 08bh, 056h, 0f4h, 08bh, 046h, 0f2h, 089h, 056h, 0ceh ; 0x120e
        DB 089h, 046h, 0cch, 066h, 06ah, 0ffh, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 0ffh, 076h ; 0x121c
        DB 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 0ffh, 076h ; 0x122a | st3@ (2,0x10f9) park @0x122f
        DB 0ceh, 0ffh, 076h, 0cch, 0c4h, 05eh, 0cch, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 034h ; 0x1238
        DB 083h, 0c4h, 004h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah ; 0x1246
        DB 0ffh, 066h, 06ah, 0ffh, 01eh, 068h, 0eeh, 004h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x1254
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch, 08bh, 046h, 0d4h, 036h, 0a3h, 014h ; 0x1262 | st3@ (2,0x0d71) park @0x1263
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh  ; 0x1270

SEG08C  ENDS
        END
