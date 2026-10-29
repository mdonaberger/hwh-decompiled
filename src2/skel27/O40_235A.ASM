; O40_235A.ASM - MAIN16.DLL ord-40 cell [0x235a,0x260d) (691 B of 9975; seg 40 gid 0x1138, fn [0x2446,0x25e6) + fn [0x25e6,0x260d) + head run [0x235a,0x2446)).
; Segment md5 09a5f3af5d93dc450cddc5279a3bcbd5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 14: st2 x3, st3 x10, st5 x1; far-call sites 0.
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
; WORD SEGDEF (start 0x235a even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

        PUBLIC  @Op40_25e6$qnv
        PUBLIC  @O40_25e6$qusus
SEG40C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG40C

        DB 0c8h, 066h, 083h, 07eh, 0c8h, 000h, 075h, 00ch, 08dh, 086h, 04eh, 0fdh, 08ch, 056h ; 0x235a
        DB 0cah, 089h, 046h, 0c8h, 0ebh, 003h, 0ffh, 046h, 0c8h, 01eh, 068h, 04ah, 02ah, 09ah ; 0x2368
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 0f0h, 0ffh, 076h, 0cah, 0ffh, 076h ; 0x2376 | st3@ (1,0x0f52) park @0x2376
        DB 0c8h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 040h, 050h, 0ffh, 076h, 0cah ; 0x2384 | st3@ (1,0x0f52) park @0x2386
        DB 0ffh, 076h, 0c8h, 016h, 08dh, 086h, 04eh, 0fdh, 003h, 0c6h, 050h, 09ah, 0ffh, 0ffh ; 0x2392 | st3@ (1,0x0ecd) park @0x239e
        DB 000h, 000h, 083h, 0c4h, 00ah, 056h, 01eh, 068h, 05ch, 02ah, 016h, 08dh, 086h, 04eh ; 0x23a0
        DB 0fdh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 06ah, 03ch, 016h, 08dh ; 0x23ae | st3@ (1,0x0ecd) park @0x23b1
        DB 086h, 04eh, 0fdh, 050h, 016h, 08dh, 086h, 073h, 0ffh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x23bc | st3@ (1,0x0fb0) park @0x23c7
        DB 000h, 083h, 0c4h, 00ah, 016h, 08dh, 086h, 06ch, 0ffh, 050h, 016h, 08dh, 046h, 0cch ; 0x23ca
        DB 050h, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 0c4h, 01eh, 00ch, 04fh ; 0x23d8 | st5@ (40,0x2446) park @0x23dd; st2@ (40,0x0000) park @0x23da
        DB 026h, 0ffh, 09fh, 078h, 003h, 083h, 0c4h, 010h, 066h, 08bh, 046h, 0d4h, 066h, 089h ; 0x23e6
        DB 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f8h ; 0x23f4
        DB 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h ; 0x2402 | st3@ (55,0x030b) park @0x2406
        DB 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e4h, 01eh, 000h, 06ah, 003h ; 0x2410
        DB 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x241e
        DB 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e4h, 016h, 000h, 0ebh, 000h, 08bh, 046h, 0d8h ; 0x242c
        DB 036h, 0a3h, 014h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x243a | st2@ (57,0x2958) park @0x2447
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 028h, 000h, 09ah, 0ffh, 0ffh ; 0x2448 | st3@ (1,0x4106) park @0x2454
        DB 000h, 000h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0f2h, 0c4h, 05eh, 0f2h, 066h ; 0x2456
        DB 026h, 08bh, 047h, 004h, 066h, 089h, 046h, 0f6h, 066h, 0c7h, 046h, 0fah, 000h, 000h ; 0x2464
        DB 000h, 000h, 016h, 08dh, 046h, 0d6h, 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh ; 0x2472
        DB 088h, 003h, 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 084h, 0ceh, 000h, 08bh, 046h, 0d8h ; 0x2480
        DB 06bh, 0c0h, 005h, 0bbh, 004h, 000h, 099h, 0f7h, 0fbh, 003h, 046h, 0dah, 066h, 098h ; 0x248e
        DB 066h, 089h, 046h, 0e2h, 08bh, 046h, 0d8h, 06bh, 0c0h, 005h, 0bbh, 004h, 000h, 099h ; 0x249c
        DB 0f7h, 0fbh, 08bh, 056h, 0deh, 02bh, 0d0h, 066h, 00fh, 0bfh, 0c2h, 066h, 089h, 046h ; 0x24aa
        DB 0eah, 08bh, 046h, 0d6h, 003h, 0c0h, 003h, 046h, 0d6h, 099h, 02bh, 0c2h, 0d1h, 0f8h ; 0x24b8
        DB 003h, 046h, 0dch, 066h, 098h, 066h, 089h, 046h, 0e6h, 08bh, 046h, 0d6h, 003h, 0c0h ; 0x24c6
        DB 003h, 046h, 0d6h, 099h, 02bh, 0c2h, 0d1h, 0f8h, 08bh, 056h, 0e0h, 02bh, 0d0h, 066h ; 0x24d4
        DB 00fh, 0bfh, 0c2h, 066h, 089h, 046h, 0eeh, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh ; 0x24e2
        DB 007h, 066h, 03bh, 046h, 0e2h, 07eh, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh ; 0x24f0
        DB 007h, 066h, 089h, 046h, 0e2h, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 004h ; 0x24fe
        DB 066h, 03bh, 046h, 0eah, 07dh, 00dh, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h ; 0x250c
        DB 004h, 066h, 089h, 046h, 0eah, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 002h ; 0x251a
        DB 066h, 03bh, 046h, 0e6h, 07eh, 00dh, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h ; 0x2528
        DB 002h, 066h, 089h, 046h, 0e6h, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 006h ; 0x2536
        DB 066h, 03bh, 046h, 0eeh, 07dh, 00dh, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h ; 0x2544
        DB 006h, 066h, 089h, 046h, 0eeh, 0ebh, 033h, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh ; 0x2552
        DB 007h, 066h, 089h, 046h, 0e2h, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 004h ; 0x2560
        DB 066h, 089h, 046h, 0eah, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 002h, 066h ; 0x256e
        DB 089h, 046h, 0e6h, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 006h, 066h, 089h ; 0x257c
        DB 046h, 0eeh, 016h, 08dh, 046h, 0e2h, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0c4h, 05eh ; 0x258a
        DB 0f2h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x2598 | st3@ (2,0x14a1) park @0x25a1
        DB 0c4h, 00ch, 0c4h, 05eh, 0f2h, 026h, 089h, 057h, 006h, 026h, 089h, 047h, 004h, 0c4h ; 0x25a6
        DB 05eh, 0f2h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x25b4 | st3@ (2,0x0bb3) park @0x25be
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 0c4h, 05eh ; 0x25c2
        DB 0f2h, 066h, 026h, 03bh, 047h, 004h, 07eh, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h ; 0x25d0
        DB      0C0h, 08Dh, 066h, 0FEh, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x25de
@Op40_25e6$qnv:
@O40_25e6$qusus:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh  ; 0x25e6 | 0x25e6 | 0x25de | st2@ (57,0x2958) park @0x25e7
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 01eh, 00ch ; 0x25ec | st3@ (1,0x4106) park @0x25f3
        DB 04fh, 026h, 0ffh, 09fh, 094h, 002h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0bch, 000h ; 0x25fa
        DB 001h, 01fh, 05dh, 04dh, 0cbh                    ; 0x2608

SEG40C  ENDS
        END
