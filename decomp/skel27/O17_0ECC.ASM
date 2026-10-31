; O17_0ECC.ASM - MAIN16.DLL ord-17 cell [0x0ecc,0x111f) (595 B of 10040; seg 17 gid 0x1080, run [0x0ecc,0x111f)).
; Segment md5 7be16c8d3e812eb33d21622076f3683b. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 18: st3 x18; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op17_ rows in any
; skel27 cell; the landed inbound demand is 4
; records from 2 LANDED sources (by-st st2 3 / st3 1;
; distinct target offsets 2; top 0x26b0 x3, 0x0c51 x1) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O17_ cells take the provider PUBLICs at that round).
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
; WORD SEGDEF (start 0x0ecc even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG17C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG17C

        DB 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00bh ; 0x0ecc | st3@ (1,0x0ef4) park @0x0ed2
        DB 0c0h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 074h, 071h ; 0x0eda
        DB 080h, 07eh, 085h, 000h, 074h, 042h, 066h, 06ah, 000h, 016h, 08dh, 046h, 0eeh, 050h ; 0x0ee8
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah ; 0x0ef6 | st3@ (34,0x105a) park @0x0ef7
        DB 007h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 00ah, 0c0h, 074h, 01eh ; 0x0f04 | st3@ (10,0x10fc) park @0x0f07
        DB 08bh, 046h, 08ah, 048h, 050h, 01eh, 068h, 0cbh, 008h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x0f12
        DB 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0ffh, 046h, 08ah, 0c6h, 046h ; 0x0f20 | st3@ (10,0x1458) park @0x0f22
        DB 085h, 000h, 016h, 08dh, 046h, 0eeh, 050h, 068h, 0d0h, 007h, 0ffh, 076h, 00ch, 0ffh ; 0x0f2e
        DB 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0ffh, 076h, 00ch, 0ffh ; 0x0f3c | st3@ (10,0x1350) park @0x0f3f
        DB 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 046h, 08ah, 0ebh ; 0x0f4a | st3@ (1,0x0f52) park @0x0f4d
        DB 04ah, 0c6h, 046h, 087h, 000h, 0c7h, 086h, 06eh, 0ffh, 000h, 000h, 0ebh, 02eh, 08bh ; 0x0f58
        DB 0c7h, 003h, 086h, 06eh, 0ffh, 066h, 098h, 066h, 050h, 016h, 08dh, 046h, 0deh, 050h ; 0x0f66
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah ; 0x0f74 | st3@ (34,0x105a) park @0x0f75
        DB 007h, 0c4h, 05eh, 00ah, 003h, 05eh, 08ah, 026h, 088h, 007h, 0ffh, 046h, 08ah, 0ffh ; 0x0f82
        DB 086h, 06eh, 0ffh, 039h, 0b6h, 06eh, 0ffh, 07ch, 0cch, 0c4h, 05eh, 00ah, 003h, 05eh ; 0x0f90
        DB 08ah, 026h, 0c6h, 007h, 000h, 0ffh, 0b6h, 072h, 0ffh, 0ffh, 0b6h, 070h, 0ffh, 016h ; 0x0f9e
        DB 08dh, 086h, 06eh, 0feh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x0fac
        DB 01ah, 014h, 083h, 0c4h, 00ch, 080h, 0beh, 06eh, 0feh, 000h, 074h, 008h, 0c6h, 046h ; 0x0fba
        DB 087h, 000h, 0c6h, 046h, 085h, 000h, 016h, 08dh, 086h, 06eh, 0feh, 050h, 068h, 0d0h ; 0x0fc8
        DB 007h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0fd6 | st3@ (10,0x13f7) park @0x0fde
        DB 00ah, 016h, 08dh, 086h, 06eh, 0feh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0fe4 | st3@ (1,0x0f52) park @0x0fec
        DB 004h, 003h, 046h, 08ah, 089h, 046h, 08ah, 080h, 07eh, 086h, 000h, 074h, 03ah, 01eh ; 0x0ff2
        DB 068h, 0cdh, 008h, 0ffh, 0b6h, 072h, 0ffh, 0ffh, 0b6h, 070h, 0ffh, 09ah, 0ffh, 0ffh ; 0x1000 | st3@ (33,0x1aeb) park @0x100c
        DB 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 018h, 01eh, 068h, 0cfh, 008h, 0ffh ; 0x100e
        DB 0b6h, 072h, 0ffh, 0ffh, 0b6h, 070h, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x101c | st3@ (33,0x1aeb) park @0x1024
        DB 008h, 00ah, 0c0h, 074h, 006h, 0c6h, 046h, 085h, 001h, 0ebh, 004h, 0c6h, 046h, 085h ; 0x102a
        DB 000h, 06ah, 002h, 016h, 08dh, 046h, 0aah, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1038 | st3@ (33,0x136b) park @0x1041
        DB 0c4h, 006h, 003h, 0feh, 066h, 00fh, 0bfh, 0c7h, 066h, 089h, 086h, 078h, 0ffh, 0c4h ; 0x1046
        DB 05eh, 0e6h, 003h, 09eh, 078h, 0ffh, 026h, 080h, 03fh, 000h, 074h, 00bh, 066h, 08bh ; 0x1054
        DB 086h, 078h, 0ffh, 066h, 03bh, 046h, 0e2h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x1062
        DB 033h, 0c0h, 00ah, 0c0h, 00fh, 084h, 0deh, 0fch, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x1070
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 046h, 08ah, 0c4h, 05eh, 00ah ; 0x107e | st3@ (1,0x0f52) park @0x107f
        DB 003h, 05eh, 08ah, 026h, 0c6h, 007h, 020h, 0ffh, 046h, 08ah, 0c4h, 05eh, 00ah, 003h ; 0x108c
        DB 05eh, 08ah, 026h, 0c6h, 007h, 000h, 0ffh, 046h, 08ah, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x109a
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 06bh, 000h, 083h, 0c4h ; 0x10a8
        DB 008h, 066h, 083h, 07eh, 00ah, 000h, 074h, 009h, 0c4h, 05eh, 00ah, 026h, 080h, 03fh ; 0x10b6
        DB 000h, 075h, 00ch, 01eh, 068h, 0d1h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x10c4 | st3@ (29,0x1963) park @0x10cc
        DB 004h, 06ah, 002h, 016h, 08dh, 046h, 0beh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x10d2 | st3@ (18,0x0039) park @0x10db
        DB 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0ceh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x10e0 | st3@ (34,0x0f3c) park @0x10ea
        DB 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x10ee | st3@ (34,0x0f3c) park @0x10f9
        DB 000h, 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh ; 0x10fc | st3@ (34,0x0f3c) park @0x1108
        DB 000h, 000h, 083h, 0c4h, 006h, 08bh, 046h, 08ch, 036h, 0a3h, 014h, 000h, 05fh, 05eh ; 0x110a
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh        ; 0x1118

SEG17C  ENDS
        END
