; O4_0F2B.ASM - MAIN16.DLL ord-4 cell [0x0f2b,0x1274) (841 B of 11791; seg 4 gid 0x1018, fn [0x0f2b,0x1274) - BYTE at the odd seam).
; Segment md5 1a95d09a1a9be709712cf6ca95b11539. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 11: st2 x1, st3 x10; far-call sites 0.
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
; BYTE SEGDEF (start 0x0f2b ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG04C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG04C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h, 09ah ; 0x0f2b | st2@ (57,0x01c6) park @0x0f2c
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 08bh, 07eh, 00eh, 066h, 083h, 07eh, 00ah, 000h ; 0x0f39 | st3@ (1,0x4106) park @0x0f39
        DB 00fh, 084h, 01eh, 003h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 015h, 08bh, 046h, 006h ; 0x0f47
        DB 005h, 048h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0f55 | st3@ (27,0x1c36) park @0x0f5d
        DB 006h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 0ffh, 066h ; 0x0f63
        DB 06ah, 000h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 023h, 026h, 0ffh, 077h, 021h, 0c4h ; 0x0f71
        DB 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 09ah, 0ffh, 0ffh, 000h ; 0x0f7f | st3@ (2,0x0d71) park @0x0f8a
        DB 000h, 083h, 0c4h, 01ch, 0c4h, 05eh, 00ah, 026h, 083h, 07fh, 017h, 000h, 075h, 005h ; 0x0f8d
        DB 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 00fh, 085h, 025h, 001h, 0c4h ; 0x0f9b
        DB 05eh, 006h, 026h, 080h, 0bfh, 0f9h, 000h, 000h, 074h, 03eh, 0c4h, 05eh, 006h, 026h ; 0x0fa9
        DB 0c6h, 087h, 0f9h, 000h, 000h, 06ah, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 0c8h ; 0x0fb7
        DB 000h, 026h, 0ffh, 0b7h, 0c6h, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 068h ; 0x0fc5
        DB 003h, 083h, 0c4h, 006h, 0c4h, 01eh, 04ch, 04fh, 026h, 083h, 07fh, 014h, 001h, 075h ; 0x0fd3
        DB 005h, 0b8h, 0aah, 003h, 0ebh, 003h, 0b8h, 087h, 003h, 0c4h, 05eh, 006h, 026h, 089h ; 0x0fe1
        DB 047h, 036h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 05bh, 018h, 083h ; 0x0fef
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0fah, 000h, 000h, 075h, 04eh, 06ah ; 0x0ffd
        DB 001h, 08bh, 046h, 006h, 005h, 073h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x100b | st3@ (27,0x1a68) park @0x1017
        DB 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 036h, 089h, 046h ; 0x1019
        DB 0fch, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 027h, 089h, 046h, 0fah, 089h ; 0x1027
        DB 056h, 0f8h, 0ffh, 076h, 0fch, 0c4h, 05eh, 0f8h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh ; 0x1035
        DB 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h ; 0x1043
        DB 05eh, 0f8h, 026h, 0c6h, 047h, 00eh, 000h, 057h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x1051
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0bdh, 003h, 083h, 0c4h, 00ah ; 0x105f
        DB 057h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x106d | st3@ (12,0x06bc) park @0x1075
        DB 004h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 033h, 007h ; 0x107b
        DB 083h, 0c4h, 00ah, 057h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h ; 0x1089 | st3@ (12,0x06fc) park @0x1094
        DB 000h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x1097
        DB 0e8h, 00ah, 006h, 083h, 0c4h, 00ah, 057h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah ; 0x10a5
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x10b3 | st3@ (12,0x0740) park @0x10b3
        DB 006h, 090h, 00eh, 0e8h, 046h, 002h, 083h, 0c4h, 00ah, 0e9h, 09ch, 001h, 0c4h, 05eh ; 0x10c1
        DB 006h, 026h, 080h, 0bfh, 0f9h, 000h, 000h, 00fh, 085h, 03ah, 001h, 06ah, 000h, 0c4h ; 0x10cf
        DB 05eh, 006h, 026h, 0ffh, 0b7h, 0c8h, 000h, 026h, 0ffh, 0b7h, 0c6h, 000h, 0c4h, 01eh ; 0x10dd
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 068h, 003h, 083h, 0c4h, 006h, 0ffh, 076h, 008h, 0ffh ; 0x10eb
        DB 076h, 006h, 090h, 00eh, 0e8h, 0b9h, 017h, 083h, 0c4h, 004h, 06ah, 000h, 08bh, 046h ; 0x10f9
        DB 006h, 005h, 073h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1107 | st3@ (27,0x1a68) park @0x1110
        DB 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 036h, 086h, 003h, 0c4h, 05eh, 006h ; 0x1115
        DB 026h, 080h, 0bfh, 0fah, 000h, 000h, 075h, 03ah, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; 0x1123
        DB 036h, 089h, 046h, 0f6h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 027h, 089h ; 0x1131
        DB 046h, 0f4h, 089h, 056h, 0f2h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 0f2h, 026h, 0ffh, 077h ; 0x113f
        DB 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h ; 0x114d
        DB 0c4h, 006h, 0c4h, 05eh, 0f2h, 026h, 0c6h, 047h, 00eh, 000h, 0c4h, 05eh, 006h, 026h ; 0x115b
        DB 0c7h, 087h, 0fch, 000h, 004h, 000h, 033h, 0f6h, 0e9h, 099h, 000h, 08bh, 0c6h, 003h ; 0x1169
        DB 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 087h, 0aeh, 000h, 001h, 000h, 08bh ; 0x1177
        DB 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 08bh, 087h, 0a0h, 000h ; 0x1185
        DB 026h, 08bh, 097h, 09eh, 000h, 089h, 046h, 0f0h, 089h, 056h, 0eeh, 06ah, 001h, 0c4h ; 0x1193
        DB 05eh, 0eeh, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh ; 0x11a1
        DB 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0eeh, 026h, 0c6h, 047h, 00eh ; 0x11af
        DB 000h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 08bh, 087h ; 0x11bd
        DB 0b6h, 000h, 026h, 00bh, 087h, 0b8h, 000h, 074h, 038h, 08bh, 0c6h, 0c1h, 0e0h, 002h ; 0x11cb
        DB 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh, 0b7h, 0b8h, 000h, 026h, 0ffh, 0b7h, 0b6h ; 0x11d9
        DB 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 064h, 003h, 083h, 0c4h, 004h, 08bh ; 0x11e7
        DB 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 087h, 0b8h, 000h ; 0x11f5
        DB 000h, 000h, 026h, 0c7h, 087h, 0b6h, 000h, 000h, 000h, 046h, 083h, 0feh, 004h, 00fh ; 0x1203
        DB 08ch, 060h, 0ffh, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0f9h, 000h, 001h, 066h, 06ah ; 0x1211
        DB 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 0ffh, 066h, 06ah, 000h, 01eh ; 0x121f
        DB 068h, 0d8h, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 03eh, 026h, 0ffh, 077h, 03ch ; 0x122d
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch, 066h, 06ah, 000h, 066h, 06ah, 000h ; 0x123b | st3@ (2,0x0d71) park @0x123c
        DB 066h, 06ah, 000h, 066h, 06ah, 0ffh, 066h, 06ah, 000h, 01eh, 068h, 0d9h, 001h, 0c4h ; 0x1249
        DB 05eh, 006h, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h, 09ah, 0ffh, 0ffh, 000h ; 0x1257 | st3@ (2,0x0d71) park @0x1262
        DB 000h, 083h, 0c4h, 01ch, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1265
        DB 0cbh                                            ; 0x1273

SEG04C  ENDS
        END
