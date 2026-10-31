; O17_085A.ASM - MAIN16.DLL ord-17 cell [0x085a,0x0c51) (1015 B of 10040; seg 17 gid 0x1080, fn [0x08af,0x097b) + fn [0x09d3,0x0c01) + head run [0x085a,0x08af) + run [0x097b,0x09d3) + tail run [0x0c01,0x0c51)).
; Segment md5 7be16c8d3e812eb33d21622076f3683b. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 17: st2 x2, st3 x13, st5 x2; far-call sites 0.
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
; WORD SEGDEF (start 0x085a even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG17C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG17C

        DB 089h, 036h, 090h, 008h, 066h, 068h, 0d0h, 007h, 000h, 000h, 0c4h, 05eh, 006h, 026h ; 0x085a
        DB 0ffh, 0b7h, 02ah, 002h, 026h, 0ffh, 0b7h, 028h, 002h, 08bh, 046h, 0f0h, 003h, 0c6h ; 0x0868
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0c8h, 01ch, 083h, 0c4h ; 0x0876
        DB 00eh, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 02ah, 002h, 026h, 0ffh, 0b7h, 028h, 002h ; 0x0884
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x0892
        DB 0e8h, 0aeh, 003h, 083h, 0c4h, 00ch, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x08a0
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 012h, 000h ; 0x08ae | st2@ (57,0x087e) park @0x08b0
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 0c4h, 05eh, 006h, 0c4h, 05eh, 006h, 026h ; 0x08bc | st3@ (1,0x4106) park @0x08bd
        DB 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x08ca | st3@ (40,0x0c72) park @0x08d2
        DB 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h ; 0x08d8
        DB 006h, 066h, 089h, 046h, 0f6h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0f2h, 0c4h ; 0x08e6
        DB 05eh, 0f2h, 026h, 08bh, 07fh, 020h, 0beh, 0ffh, 0ffh, 06ah, 004h, 0c4h, 01eh, 00ch ; 0x08f4
        DB 04fh, 026h, 0ffh, 09fh, 05ch, 005h, 083h, 0c4h, 002h, 03dh, 001h, 000h, 075h, 00dh ; 0x0902
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 020h, 002h, 066h, 089h, 046h, 0f2h, 0c4h ; 0x0910
        DB 05eh, 0f2h, 026h, 08bh, 047h, 024h, 06bh, 0c0h, 064h, 089h, 046h, 0f0h, 0c4h, 05eh ; 0x091e
        DB 0f2h, 026h, 08bh, 07fh, 020h, 08bh, 036h, 092h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x092c
        DB 0ffh, 09fh, 080h, 005h, 089h, 056h, 0eeh, 089h, 046h, 0ech, 0ebh, 010h, 057h, 0c4h ; 0x093a
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 05ch, 005h, 083h, 0c4h, 002h, 040h, 08bh, 0f0h ; 0x0948
        DB 03bh, 036h, 092h, 008h, 075h, 01fh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 080h ; 0x0956
        DB 005h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 08bh, 056h, 0ech ; 0x0964
        DB 066h, 083h, 0c2h, 03ch, 066h, 03bh, 0c2h, 07ch, 0cbh, 089h, 036h, 092h, 008h, 066h ; 0x0972
        DB 068h, 0d0h, 007h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 02ah, 002h, 026h ; 0x0980
        DB 0ffh, 0b7h, 028h, 002h, 08bh, 046h, 0f0h, 003h, 0c6h, 005h, 010h, 027h, 050h, 0ffh ; 0x098e
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0a4h, 01bh, 083h, 0c4h, 00eh, 0c4h ; 0x099c
        DB 05eh, 006h, 026h, 0ffh, 0b7h, 02ah, 002h, 026h, 0ffh, 0b7h, 028h, 002h, 0ffh, 076h ; 0x09aa
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 08ah ; 0x09b8
        DB 002h, 083h, 0c4h, 00ch, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x09c6
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02ah, 000h, 09ah, 0ffh ; 0x09d4 | st3@ (1,0x4106) park @0x09e1; st2@ (57,0x087e) park @0x09d4
        DB 0ffh, 000h, 000h, 056h, 057h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh ; 0x09e2
        DB 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h ; 0x09f0 | st3@ (40,0x0cad) park @0x09f3
        DB 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x09fe | st3@ (12,0x069c) park @0x0a07
        DB 0c4h, 004h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 08bh, 047h ; 0x0a0c
        DB 03eh, 089h, 046h, 0f4h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h ; 0x0a1a | st3@ (12,0x06dc) park @0x0a25
        DB 000h, 083h, 0c4h, 004h, 089h, 056h, 0f2h, 089h, 046h, 0f0h, 0c4h, 05eh, 0f0h, 026h ; 0x0a28
        DB 08bh, 047h, 03eh, 089h, 046h, 0eeh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh ; 0x0a36 | st3@ (12,0x071c) park @0x0a43
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0ech, 089h, 046h, 0eah, 0c4h, 05eh ; 0x0a44
        DB 0eah, 026h, 08bh, 047h, 020h, 089h, 046h, 0e8h, 0c6h, 046h, 0e5h, 000h, 0c4h, 05eh ; 0x0a52
        DB 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0a60 | st3@ (40,0x0c72) park @0x0a6a
        DB 083h, 0c4h, 004h, 089h, 056h, 0e2h, 089h, 046h, 0e0h, 0c4h, 05eh, 0e0h, 066h, 026h ; 0x0a6e
        DB 08bh, 047h, 006h, 066h, 089h, 046h, 0dch, 066h, 08bh, 046h, 0dch, 066h, 089h, 046h ; 0x0a7c
        DB 0d8h, 0c4h, 05eh, 0e0h, 026h, 0c4h, 05fh, 006h, 026h, 08bh, 047h, 022h, 089h, 046h ; 0x0a8a
        DB 0d6h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 028h, 002h, 026h, 0c6h, 007h, 000h, 06ah ; 0x0a98
        DB 064h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 05ch, 005h, 083h, 0c4h, 002h, 040h ; 0x0aa6
        DB 08bh, 0f0h, 083h, 0feh, 022h, 07fh, 025h, 0c6h, 046h, 0e5h, 001h, 08bh, 046h, 0e8h ; 0x0ab4
        DB 06bh, 0c0h, 00ah, 005h, 0c0h, 00bh, 08bh, 0f8h, 057h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x0ac2
        DB 0b7h, 02ah, 002h, 026h, 0ffh, 0b7h, 028h, 002h, 090h, 00eh, 0e8h, 056h, 01bh, 083h ; 0x0ad0
        DB 0c4h, 006h, 083h, 0feh, 023h, 00fh, 08ch, 081h, 000h, 083h, 0feh, 03eh, 07fh, 07ch ; 0x0ade
        DB 0c6h, 046h, 0e5h, 001h, 08bh, 046h, 0d6h, 040h, 050h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x0aec
        DB 0ffh, 09fh, 05ch, 005h, 083h, 0c4h, 002h, 03dh, 001h, 000h, 075h, 00dh, 0c4h, 05eh ; 0x0afa
        DB 006h, 066h, 026h, 08bh, 087h, 020h, 002h, 066h, 089h, 046h, 0d8h, 0c4h, 05eh, 0d8h ; 0x0b08
        DB 026h, 08bh, 047h, 024h, 06bh, 0c0h, 064h, 089h, 046h, 0d4h, 0c4h, 05eh, 0d8h, 026h ; 0x0b16
        DB 08bh, 047h, 022h, 089h, 046h, 0d6h, 0ffh, 076h, 0d6h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x0b24
        DB 0ffh, 09fh, 05ch, 005h, 083h, 0c4h, 002h, 040h, 089h, 046h, 0e6h, 066h, 068h, 0d0h ; 0x0b32
        DB 007h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 02ah, 002h, 026h, 0ffh, 0b7h ; 0x0b40
        DB 028h, 002h, 08bh, 046h, 0d4h, 003h, 046h, 0e6h, 005h, 020h, 04eh, 050h, 0ffh, 076h ; 0x0b4e
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0e5h, 019h, 083h, 0c4h, 00eh, 083h, 0feh ; 0x0b5c
        DB 03fh, 07ch, 02ah, 083h, 0feh, 04ch, 07fh, 025h, 0c6h, 046h, 0e5h, 001h, 08bh, 046h ; 0x0b6a
        DB 0eeh, 06bh, 0c0h, 00ah, 005h, 0d8h, 007h, 08bh, 0f8h, 057h, 0c4h, 05eh, 006h, 026h ; 0x0b78
        DB 0ffh, 0b7h, 02ah, 002h, 026h, 0ffh, 0b7h, 028h, 002h, 090h, 00eh, 0e8h, 09fh, 01ah ; 0x0b86
        DB 083h, 0c4h, 006h, 083h, 0feh, 04dh, 07ch, 025h, 0c6h, 046h, 0e5h, 001h, 08bh, 046h ; 0x0b94
        DB 0f4h, 06bh, 0c0h, 00ah, 005h, 0f0h, 003h, 08bh, 0f8h, 057h, 0c4h, 05eh, 006h, 026h ; 0x0ba2
        DB 0ffh, 0b7h, 02ah, 002h, 026h, 0ffh, 0b7h, 028h, 002h, 090h, 00eh, 0e8h, 075h, 01ah ; 0x0bb0
        DB 083h, 0c4h, 006h, 080h, 07eh, 0e5h, 000h, 075h, 010h, 01eh, 068h, 096h, 008h, 0c4h ; 0x0bbe
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 04ch, 005h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h ; 0x0bcc
        DB 026h, 0ffh, 0b7h, 02ah, 002h, 026h, 0ffh, 0b7h, 028h, 002h, 0ffh, 076h, 00ch, 0ffh ; 0x0bda
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 05ch, 000h, 083h ; 0x0be8
        DB 0c4h, 00ch, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h ; 0x0bf6 | st3@ (4,0x2908) park @0x0c01
        DB 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0deh ; 0x0c04 | st3@ (4,0x2908) park @0x0c0b
        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0ceh, 0ffh, 000h, 000h, 0ffh ; 0x0c12 | st3@ (8,0x2197) park @0x0c1f; st3@ (4,0x2908) park @0x0c15
        DB 0ffh, 000h, 000h, 004h, 000h, 0beh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh ; 0x0c20 | st3@ (8,0x1b7b) park @0x0c2d
        DB 0ffh, 000h, 000h, 004h, 000h, 0aah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0c2e
        DB 000h, 000h, 000h, 08ch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h ; 0x0c3c | st5@ (17,0x0c01) park @0x0c47
        DB 000h, 005h, 000h, 012h, 000h, 0ffh, 0ffh        ; 0x0c4a | st5@ (17,0x0c2d) park @0x0c4f

SEG17C  ENDS
        END
