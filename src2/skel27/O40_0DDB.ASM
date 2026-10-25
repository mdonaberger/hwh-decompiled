; O40_0DDB.ASM - MAIN16.DLL ord-40 cell [0x0ddb,0x111d) (834 B of 9975; seg 40 gid 0x1138, run [0x0ddb,0x111d) - BYTE at the odd seam).
; Segment md5 09a5f3af5d93dc450cddc5279a3bcbd5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 24: st3 x24; far-call sites 0.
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
; BYTE SEGDEF (start 0x0ddb ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

SEG40C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG40C

        DB 046h, 0cch, 000h, 000h, 000h, 000h, 0e9h, 0b1h, 000h, 0c7h, 046h, 0dch, 006h, 000h ; 0x0ddb
        DB 0ffh, 076h, 0cch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0c4h ; 0x0de9 | st3@ (12,0x0641) park @0x0ded
        DB 089h, 046h, 0c2h, 066h, 08bh, 046h, 0c2h, 066h, 089h, 046h, 0beh, 0ffh, 076h, 0c0h ; 0x0df7
        DB 0ffh, 076h, 0beh, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x0e05
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 06ah, 036h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0e13 | st3@ (1,0x402a) park @0x0e1d; st3@ (5,0x095b) park @0x0e13
        DB 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 074h, 021h, 0c7h ; 0x0e21
        DB 046h, 0dch, 01ah, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h ; 0x0e2f | st3@ (33,0x049e) park @0x0e3a
        DB 000h, 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 002h, 0c7h, 046h, 0dch ; 0x0e3d
        DB 012h, 000h, 0ebh, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 089h, 056h, 0bch, 089h ; 0x0e4b
        DB 046h, 0bah, 066h, 08bh, 046h, 0bah, 066h, 089h, 046h, 0b6h, 0ffh, 076h, 0b8h, 0ffh ; 0x0e59
        DB 076h, 0b6h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x0e67 | st3@ (5,0x095b) park @0x0e74
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 006h, 000h, 0c7h, 046h, 0dch ; 0x0e75
        DB 000h, 000h, 0ebh, 00ah, 0c7h, 046h, 0dch, 00eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0e83 | st3@ (55,0x20b2) park @0x0e8d
        DB 066h, 0ffh, 046h, 0cch, 066h, 00fh, 0bfh, 046h, 0cah, 066h, 03bh, 046h, 0cch, 00fh ; 0x0e91
        DB 087h, 042h, 0ffh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00ch, 089h, 046h, 0cah ; 0x0e9f
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 089h, 046h, 0c8h, 0c7h, 046h, 0c4h, 001h, 000h, 0e9h ; 0x0ead | st3@ (14,0x0e28) park @0x0eae
        DB 02bh, 001h, 0c6h, 046h, 0c3h, 000h, 066h, 0c7h, 046h, 0cch, 000h, 000h, 000h, 000h ; 0x0ebb
        DB 0ebh, 03ah, 066h, 08bh, 046h, 0cch, 066h, 089h, 046h, 0bah, 066h, 0ffh, 076h, 0bah ; 0x0ec9
        DB 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0ed7 | st3@ (24,0x0ec1) park @0x0ee2
        DB 000h, 083h, 0c4h, 008h, 089h, 056h, 0c0h, 089h, 046h, 0beh, 0c4h, 05eh, 0beh, 026h ; 0x0ee5
        DB 08bh, 047h, 017h, 03bh, 046h, 0c4h, 075h, 006h, 0c6h, 046h, 0c3h, 001h, 0ebh, 00fh ; 0x0ef3
        DB 066h, 0ffh, 046h, 0cch, 066h, 00fh, 0bfh, 046h, 0cah, 066h, 03bh, 046h, 0cch, 077h ; 0x0f01
        DB 0bbh, 080h, 07eh, 0c3h, 000h, 00fh, 085h, 0cdh, 000h, 06ah, 059h, 09ah, 0ffh, 0ffh ; 0x0f0f | st3@ (1,0x402a) park @0x0f1b
        DB 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 00bh, 0c2h, 074h ; 0x0f1d
        DB 024h, 0c7h, 046h, 0dch, 02ah, 000h, 0ffh, 076h, 0c4h, 0ffh, 076h, 0f4h, 0ffh, 076h ; 0x0f2b
        DB 0f2h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 036h, 083h, 02eh, 010h ; 0x0f39 | st3@ (12,0x025c) park @0x0f3b
        DB 000h, 00bh, 0c7h, 046h, 0dch, 022h, 000h, 0ebh, 000h, 08bh, 056h, 0f4h, 08bh, 046h ; 0x0f47
        DB 0f2h, 089h, 056h, 0c0h, 089h, 046h, 0beh, 066h, 08bh, 046h, 0beh, 066h, 089h, 046h ; 0x0f55
        DB 0bah, 0ffh, 076h, 0bch, 0ffh, 076h, 0bah, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh ; 0x0f63
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 0beh ; 0x0f71 | st3@ (5,0x095b) park @0x0f75
        DB 026h, 0c6h, 047h, 014h, 001h, 06ah, 036h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0f7f | st3@ (1,0x402a) park @0x0f87
        DB 002h, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 00bh, 0c2h, 074h, 021h, 0c7h, 046h, 0dch ; 0x0f8d
        DB 032h, 000h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0f9b | st3@ (33,0x049e) park @0x0fa4
        DB 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 002h, 0c7h, 046h, 0dch, 022h, 000h ; 0x0fa9
        DB 0ebh, 000h, 08bh, 056h, 0f0h, 08bh, 046h, 0eeh, 089h, 056h, 0b8h, 089h, 046h, 0b6h ; 0x0fb7
        DB 066h, 08bh, 046h, 0b6h, 066h, 089h, 046h, 0b2h, 0ffh, 076h, 0b4h, 0ffh, 076h, 0b2h ; 0x0fc5
        DB 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0fd3 | st3@ (5,0x095b) park @0x0fde
        DB 000h, 083h, 0c4h, 008h, 0ffh, 046h, 0c4h, 08bh, 046h, 0c4h, 03bh, 046h, 0c8h, 00fh ; 0x0fe1
        DB 08ch, 0cbh, 0feh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h ; 0x0fef
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 09ah, 0ffh, 0ffh, 000h, 000h, 089h ; 0x0ffd | st3@ (8,0x193d) park @0x1006; st3@ (8,0x1998) park @0x0ffe
        DB 046h, 0c6h, 066h, 0c7h, 046h, 0cch, 000h, 000h, 000h, 000h, 0ebh, 035h, 0ffh, 076h ; 0x100b
        DB 0cch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0c4h, 089h, 046h ; 0x1019 | st3@ (8,0x196e) park @0x101b
        DB 0c2h, 066h, 08bh, 046h, 0c2h, 066h, 089h, 046h, 0beh, 0ffh, 076h, 0c0h, 0ffh, 076h ; 0x1027
        DB 0beh, 08bh, 046h, 006h, 005h, 050h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x1035 | st3@ (5,0x095b) park @0x1041
        DB 000h, 000h, 083h, 0c4h, 008h, 066h, 0ffh, 046h, 0cch, 066h, 00fh, 0bfh, 046h, 0c6h ; 0x1043
        DB 066h, 03bh, 046h, 0cch, 077h, 0c0h, 06ah, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1051 | st3@ (8,0x196e) park @0x105a
        DB 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 062h, 026h, 089h, 047h, 060h, 0ffh ; 0x105f
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 06ah ; 0x106d | st3@ (43,0x091e) park @0x1073
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h ; 0x107b | st3@ (12,0x0641) park @0x107d
        DB 057h, 032h, 026h, 089h, 047h, 030h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 030h ; 0x1089
        DB 000h, 075h, 00ch, 01eh, 068h, 0bfh, 029h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1097 | st3@ (29,0x1963) park @0x109f
        DB 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 083h, 000h, 000h, 066h, 06ah, 000h, 066h ; 0x10a5
        DB 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x10b3 | st3@ (42,0x3b9d) park @0x10bc
        DB 0c4h, 00ch, 0c4h, 05eh, 006h, 066h, 0b8h, 0ffh, 0ffh, 0ffh, 0ffh, 066h, 026h, 089h ; 0x10c1
        DB 087h, 0b6h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 087h, 0b2h, 000h, 0c4h, 05eh ; 0x10cf
        DB 006h, 026h, 0c6h, 087h, 091h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0bbh ; 0x10dd
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 092h, 000h, 001h, 0c4h, 05eh, 006h ; 0x10eb
        DB 026h, 0c6h, 087h, 095h, 000h, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x10f9 | st3@ (44,0x2daa) park @0x1106
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 05fh ; 0x1107
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh  ; 0x1115

SEG40C  ENDS
        END
