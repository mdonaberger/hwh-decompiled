; O17_0C51.ASM - MAIN16.DLL ord-17 cell [0x0c51,0x0ecc) (635 B of 10040; seg 17 gid 0x1080, fn [0x0c51,0x0ecc) - BYTE at the odd seam).
; Segment md5 7be16c8d3e812eb33d21622076f3683b. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 22: st2 x2, st3 x19, st5 x1; far-call sites 0.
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
; BYTE SEGDEF (start 0x0c51 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG17C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG17C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 090h, 001h, 09ah ; 0x0c51 | st2@ (57,0x087e) park @0x0c52
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh ; 0x0c5f | st3@ (55,0x0000) park @0x0c6c; st5@ (17,0x0c3b) park @0x0c69; st2@ (17,0x0000) park @0x0c66; st3@ (1,0x4106) park @0x0c5f
        DB 0ffh, 000h, 000h, 066h, 083h, 07eh, 00eh, 000h, 074h, 009h, 0c4h, 05eh, 00eh, 026h ; 0x0c6d
        DB 080h, 03fh, 000h, 075h, 00ch, 01eh, 068h, 0b5h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0c7b | st3@ (29,0x1963) park @0x0c85
        DB 083h, 0c4h, 004h, 0c7h, 046h, 098h, 006h, 000h, 066h, 06ah, 000h, 016h, 08dh, 046h ; 0x0c89
        DB 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 033h, 0ffh, 033h, 0f6h ; 0x0c97 | st3@ (34,0x0e42) park @0x0c9a
        DB 0c7h, 046h, 08ah, 000h, 000h, 0c7h, 046h, 088h, 000h, 000h, 0c6h, 046h, 087h, 000h ; 0x0ca5
        DB 0c6h, 046h, 086h, 000h, 0c6h, 046h, 085h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x0cb3
        DB 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h ; 0x0cc1 | st3@ (40,0x0c72) park @0x0cc7
        DB 056h, 082h, 089h, 046h, 080h, 0c4h, 05eh, 080h, 026h, 0c4h, 05fh, 006h, 026h, 08bh ; 0x0ccf
        DB 047h, 024h, 06bh, 0c0h, 064h, 089h, 086h, 07eh, 0ffh, 066h, 06ah, 000h, 016h, 08dh ; 0x0cdd
        DB 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 06ah, 000h ; 0x0ceb | st3@ (34,0x0e42) park @0x0cef
        DB 016h, 08dh, 046h, 0ceh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 016h ; 0x0cf9 | st3@ (34,0x0e42) park @0x0cff
        DB 08dh, 046h, 0beh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ffh, 076h ; 0x0d07 | st3@ (18,0x0315) park @0x0d0c
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0ach, 0f8h, 083h, 0c4h, 004h, 0ffh, 076h, 010h ; 0x0d15
        DB 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0d23 | st3@ (34,0x10a6) park @0x0d2c
        DB 0c4h, 008h, 016h, 08dh, 086h, 07ch, 0ffh, 050h, 016h, 08dh, 046h, 0beh, 050h, 0c4h ; 0x0d31
        DB 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h ; 0x0d3f | st3@ (40,0x1395) park @0x0d4a
        DB 000h, 083h, 0c4h, 00ch, 033h, 0ffh, 0e9h, 0f4h, 002h, 0c6h, 046h, 087h, 000h, 033h ; 0x0d4d
        DB 0f6h, 0ebh, 001h, 046h, 08bh, 0c7h, 003h, 0c6h, 066h, 098h, 066h, 089h, 086h, 074h ; 0x0d5b
        DB 0ffh, 0c4h, 05eh, 0e6h, 003h, 09eh, 074h, 0ffh, 026h, 080h, 03fh, 000h, 074h, 00bh ; 0x0d69
        DB 066h, 08bh, 086h, 074h, 0ffh, 066h, 03bh, 046h, 0e2h, 075h, 005h, 0b8h, 001h, 000h ; 0x0d77
        DB 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 00fh, 085h, 0c0h, 000h, 08bh, 0c7h, 003h, 0c6h ; 0x0d85
        DB 066h, 098h, 066h, 050h, 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0d93 | st3@ (34,0x105a) park @0x0d9d
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 050h, 09ah, 0ffh, 0ffh ; 0x0da1 | st3@ (10,0x11a9) park @0x0dad
        DB 000h, 000h, 083h, 0c4h, 002h, 00ah, 0c0h, 075h, 0a6h, 08bh, 0c7h, 003h, 0c6h, 066h ; 0x0daf
        DB 098h, 066h, 050h, 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0dbd | st3@ (34,0x105a) park @0x0dc6
        DB 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0dcb | st3@ (10,0x11e8) park @0x0dd6
        DB 000h, 083h, 0c4h, 002h, 00ah, 0c0h, 00fh, 085h, 07bh, 0ffh, 08bh, 0c7h, 003h, 0c6h ; 0x0dd9
        DB 066h, 098h, 066h, 050h, 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0de7 | st3@ (34,0x105a) park @0x0df1
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 098h, 03dh, 0d7h, 0ffh ; 0x0df5
        DB 00fh, 084h, 057h, 0ffh, 08bh, 0c7h, 003h, 0c6h, 066h, 098h, 066h, 050h, 016h, 08dh ; 0x0e03
        DB 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh ; 0x0e11 | st3@ (34,0x105a) park @0x0e15
        DB 0c2h, 026h, 08ah, 007h, 098h, 03dh, 0c2h, 0ffh, 00fh, 084h, 033h, 0ffh, 08bh, 0c7h ; 0x0e1f
        DB 003h, 0c6h, 066h, 098h, 066h, 050h, 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh ; 0x0e2d | st3@ (34,0x105a) park @0x0e39
        DB 000h, 000h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 098h, 03dh ; 0x0e3b
        DB 0ach, 0ffh, 00fh, 084h, 00fh, 0ffh, 00bh, 0f6h, 07eh, 006h, 0c6h, 046h, 086h, 001h ; 0x0e49
        DB 0ebh, 007h, 0c6h, 046h, 086h, 000h, 0beh, 001h, 000h, 0ffh, 076h, 010h, 0ffh, 076h ; 0x0e57
        DB 00eh, 016h, 08dh, 046h, 0ceh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x0e65 | st3@ (34,0x10a6) park @0x0e6c
        DB 0c7h, 046h, 098h, 00eh, 000h, 08bh, 0c7h, 003h, 0c6h, 066h, 098h, 066h, 050h, 066h ; 0x0e73
        DB 00fh, 0bfh, 0c7h, 066h, 050h, 016h, 08dh, 046h, 0ceh, 050h, 016h, 08dh, 046h, 0aah ; 0x0e81
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 08dh, 046h, 0aah, 08ch, 096h ; 0x0e8f | st3@ (34,0x1d6a) park @0x0e91
        DB 072h, 0ffh, 089h, 086h, 070h, 0ffh, 0ffh, 0b6h, 07ch, 0ffh, 016h, 08dh, 046h, 0beh ; 0x0e9d
        DB 050h, 0ffh, 0b6h, 072h, 0ffh, 0ffh, 0b6h, 070h, 0ffh, 016h, 08dh, 046h, 0eeh, 050h ; 0x0eab
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 08ch, 002h, 083h, 0c4h, 012h ; 0x0eb9
        DB 01eh, 068h, 0cah, 008h, 0ffh                    ; 0x0ec7

SEG17C  ENDS
        END
