; O50_079E.ASM - MAIN16.DLL ord-50 cell [0x079e,0x0c38) (1178 B of 9128; seg 50 gid 0x1188, fn [0x079e,0x0a2a) + fn [0x0a2a,0x0b51) + fn [0x0b51,0x0c38)).
; Segment md5 35eedf7f54f01520dca4ac134fb05eaa. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 21: st2 x4, st2+add x1, st3 x15, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op50_ rows in any
; skel27 cell; the landed inbound demand is 27
; records from 8 LANDED sources (by-st st3 27;
; distinct target offsets 20; top 0x0e6e x4, 0x1388 x3, 0x0c38 x2, 0x1419 x2) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O50_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes; lane WireW4 owns
; the wire files): TASM /ml /t; the SEG29C block then the SEG50C
; block as the wave-W4C group AFTER the wave-W4B group (uniform
; cost-rank order: ord 29 rank 24, then ord 50 rank 38; after the
; W1/W2/W3A/W3B/W3C/W3D/W3E/W4A/W4B groups - all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ in
; S27CUT-A.RSP); LINK A ONLY; SEG27B.ASM's SEG29C stub byte
; retires (empty SEGDEF retained - the stub-byte retirement law)
; and PQ0E6E.OBJ retires from the link-A RSP TAIL (its 5,011-B
; -zCSEG50C partial landing is absorbed by the O50 cells).  See
; src2/target/w4c-manifest.md for the full choreography, the
; per-ord DD-flags note, census reconciliation, and the hub
; verdicts.
; WORD SEGDEF (start 0x079e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4c, org run 20261024-0705, lane W4c.

        .286

SEG50C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG50C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 03ah, 000h, 09ah ; 0x079e | st2@ (57,0x2e8c) park @0x079f
        DB 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh ; 0x07ac | st5@ (50,0x0728) park @0x07b8; st2@ (50,0x0000) park @0x07b5; st3@ (1,0x4106) park @0x07ac
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh ; 0x07ba | st3@ (55,0x0000) park @0x07bb
        DB 006h, 000h, 00fh, 084h, 04dh, 002h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h ; 0x07c8 | st2@ (50,0x2378) park @0x07d5
        DB 000h, 026h, 0c7h, 007h, 080h, 023h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 018h ; 0x07d6
        DB 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh ; 0x07e4
        DB 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h ; 0x07f2 | st3@ (55,0x030b) park @0x07f8
        DB 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0d0h, 00eh, 000h ; 0x0800
        DB 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh ; 0x080e
        DB 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d0h, 006h, 000h, 0ebh, 000h, 0c4h ; 0x081c
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 01ch, 066h, 089h, 046h, 0f6h, 066h, 083h, 07eh ; 0x082a
        DB 0f6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh ; 0x0838 | st3@ (55,0x030b) park @0x0845
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h ; 0x0846
        DB 010h, 000h, 0c7h, 046h, 0d0h, 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0f8h, 0ffh, 076h ; 0x0854
        DB 0f6h, 0c4h, 05eh, 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h ; 0x0862
        DB 046h, 0d0h, 016h, 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 020h ; 0x0870
        DB 066h, 089h, 046h, 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 074h, 03ah, 06ah, 000h, 0ffh ; 0x087e
        DB 076h, 0f4h, 0ffh, 076h, 0f2h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h ; 0x088c | st3@ (55,0x030b) park @0x0892
        DB 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0d0h, 02eh, 000h ; 0x089a
        DB 06ah, 003h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0c4h, 05eh, 0f2h, 026h, 0c4h, 01fh ; 0x08a8
        DB 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d0h, 026h, 000h, 0ebh, 000h, 0c4h ; 0x08b6
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 024h, 066h, 089h, 046h, 0eeh, 066h, 083h, 07eh ; 0x08c4
        DB 0eeh, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 09ah, 0ffh ; 0x08d2 | st3@ (55,0x030b) park @0x08df
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h ; 0x08e0
        DB 010h, 000h, 0c7h, 046h, 0d0h, 03eh, 000h, 06ah, 003h, 0ffh, 076h, 0f0h, 0ffh, 076h ; 0x08ee
        DB 0eeh, 0c4h, 05eh, 0eeh, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h ; 0x08fc
        DB 046h, 0d0h, 036h, 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 028h ; 0x090a
        DB 066h, 089h, 046h, 0eah, 066h, 083h, 07eh, 0eah, 000h, 074h, 03ah, 06ah, 000h, 0ffh ; 0x0918
        DB 076h, 0ech, 0ffh, 076h, 0eah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h ; 0x0926 | st3@ (55,0x030b) park @0x092c
        DB 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0d0h, 04eh, 000h ; 0x0934
        DB 06ah, 003h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 0c4h, 05eh, 0eah, 026h, 0c4h, 01fh ; 0x0942
        DB 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d0h, 046h, 000h, 0ebh, 000h, 0c4h ; 0x0950
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 02ch, 066h, 089h, 046h, 0e6h, 066h, 083h, 07eh ; 0x095e
        DB 0e6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h, 09ah, 0ffh ; 0x096c | st3@ (55,0x030b) park @0x0979
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h ; 0x097a
        DB 010h, 000h, 0c7h, 046h, 0d0h, 05eh, 000h, 06ah, 003h, 0ffh, 076h, 0e8h, 0ffh, 076h ; 0x0988
        DB 0e6h, 0c4h, 05eh, 0e6h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h ; 0x0996
        DB 046h, 0d0h, 056h, 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 030h ; 0x09a4
        DB 066h, 089h, 046h, 0e2h, 066h, 083h, 07eh, 0e2h, 000h, 074h, 03ah, 06ah, 000h, 0ffh ; 0x09b2
        DB 076h, 0e4h, 0ffh, 076h, 0e2h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h ; 0x09c0 | st3@ (55,0x030b) park @0x09c6
        DB 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0d0h, 06eh, 000h ; 0x09ce
        DB 06ah, 003h, 0ffh, 076h, 0e4h, 0ffh, 076h, 0e2h, 0c4h, 05eh, 0e2h, 026h, 0c4h, 01fh ; 0x09dc
        DB 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d0h, 066h, 000h, 0ebh, 000h, 06ah ; 0x09ea
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x09f8 | st3@ (48,0x1cd0) park @0x0a00
        DB 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x0a06
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 0c4h, 036h, 0a3h, 014h, 000h ; 0x0a14 | st3@ (1,0x3f8a) park @0x0a14
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x0a22 | st2@ (57,0x2e8c) park @0x0a2b
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch ; 0x0a30 | st3@ (1,0x4106) park @0x0a37
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0a3e | st3@ (48,0x1d29) park @0x0a48
        DB 083h, 0c4h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x0a4c
        DB 077h, 01ah, 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 018h, 026h ; 0x0a5a
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 020h, 083h, 0c4h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x0a68
        DB 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch, 0c4h, 05eh ; 0x0a76
        DB 006h, 026h, 0c4h, 05fh, 01ch, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 020h, 083h, 0c4h ; 0x0a84
        DB 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 022h ; 0x0a92
        DB 026h, 0ffh, 077h, 020h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 020h, 026h, 0c4h, 01fh ; 0x0aa0
        DB 026h, 0ffh, 05fh, 020h, 083h, 0c4h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h ; 0x0aae
        DB 05eh, 006h, 026h, 0ffh, 077h, 026h, 026h, 0ffh, 077h, 024h, 0c4h, 05eh, 006h, 026h ; 0x0abc
        DB 0c4h, 05fh, 024h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 020h, 083h, 0c4h, 008h, 0ffh ; 0x0aca
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ah, 026h, 0ffh ; 0x0ad8
        DB 077h, 028h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 028h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x0ae6
        DB 05fh, 020h, 083h, 0c4h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h ; 0x0af4
        DB 026h, 0ffh, 077h, 02eh, 026h, 0ffh, 077h, 02ch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x0b02
        DB 02ch, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 020h, 083h, 0c4h, 008h, 0ffh, 076h, 00ch ; 0x0b10
        DB 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 032h, 026h, 0ffh, 077h, 030h ; 0x0b1e
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 030h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 020h ; 0x0b2c
        DB 083h, 0c4h, 008h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x0b3a
        DB 0eeh, 000h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x0b48 | st2@ (57,0x2e8c) park @0x0b52
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh ; 0x0b56 | st3@ (1,0x4106) park @0x0b5e
        DB 006h, 026h, 0ffh, 077h, 01ah, 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0b64
        DB 05fh, 018h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 004h, 0c4h, 05eh ; 0x0b72
        DB 006h, 026h, 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0b80
        DB 05fh, 01ch, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 004h, 0c4h, 05eh ; 0x0b8e
        DB 006h, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0b9c
        DB 05fh, 020h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 004h, 0c4h, 05eh ; 0x0baa
        DB 006h, 026h, 0ffh, 077h, 026h, 026h, 0ffh, 077h, 024h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0bb8
        DB 05fh, 024h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 004h, 0c4h, 05eh ; 0x0bc6
        DB 006h, 026h, 0ffh, 077h, 02ah, 026h, 0ffh, 077h, 028h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0bd4
        DB 05fh, 028h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 004h, 0c4h, 05eh ; 0x0be2
        DB 006h, 026h, 0ffh, 077h, 02eh, 026h, 0ffh, 077h, 02ch, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0bf0
        DB 05fh, 02ch, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 004h, 0c4h, 05eh ; 0x0bfe
        DB 006h, 026h, 0ffh, 077h, 032h, 026h, 0ffh, 077h, 030h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0c0c
        DB 05fh, 030h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 004h, 0ffh, 076h ; 0x0c1a
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 01fh, 05dh ; 0x0c28 | st3@ (48,0x1d4a) park @0x0c2d
        DB 04dh, 0cbh                                      ; 0x0c36

SEG50C  ENDS
        END
