; O50_0334.ASM - MAIN16.DLL ord-50 cell [0x0334,0x079e) (1130 B of 9128; seg 50 gid 0x1188, fn [0x0334,0x0579) + tail run [0x0579,0x079e)).
; Segment md5 35eedf7f54f01520dca4ac134fb05eaa. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 36: st2 x2, st2+add x1, st3 x25, st5 x8; far-call sites 0.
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
; WORD SEGDEF (start 0x0334 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4c, org run 20261024-0705, lane W4c.

        .286

SEG50C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG50C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 066h, 000h, 09ah ; 0x0334 | st2@ (57,0x2e8c) park @0x0335
        DB 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x0342 | st3@ (55,0x0000) park @0x034d; st5@ (50,0x02be) park @0x034a; st2@ (50,0x0000) park @0x0347; st3@ (1,0x4106) park @0x0342
        DB 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 017h, 068h, 0b4h, 000h, 09ah, 0ffh, 0ffh ; 0x0350 | st3@ (1,0x402a) park @0x035c
        DB 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh ; 0x035e
        DB 084h, 03dh, 003h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 066h, 06ah, 000h ; 0x036c
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h ; 0x037a | st3@ (48,0x1c38) park @0x0381
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 080h, 023h ; 0x0388 | st2@ (50,0x2378) park @0x038f
        DB 0c7h, 046h, 0c2h, 080h, 002h, 0c7h, 046h, 0c0h, 0cch, 001h, 0c7h, 046h, 0b8h, 000h ; 0x0396
        DB 000h, 0c7h, 046h, 0bah, 000h, 000h, 08bh, 046h, 0b8h, 005h, 004h, 001h, 089h, 046h ; 0x03a4
        DB 0bch, 08bh, 046h, 0bah, 005h, 002h, 002h, 089h, 046h, 0beh, 08bh, 046h, 0b8h, 089h ; 0x03b2
        DB 046h, 0b0h, 08bh, 046h, 0beh, 040h, 089h, 046h, 0b2h, 08bh, 046h, 0bch, 089h, 046h ; 0x03c0
        DB 0b4h, 08bh, 046h, 0b2h, 005h, 080h, 002h, 02bh, 046h, 0beh, 089h, 046h, 0b6h, 08bh ; 0x03ce
        DB 046h, 0bch, 040h, 089h, 046h, 0a8h, 0c7h, 046h, 0aah, 000h, 000h, 08bh, 046h, 0a8h ; 0x03dc
        DB 005h, 036h, 000h, 089h, 046h, 0ach, 0b8h, 080h, 002h, 02bh, 046h, 0aah, 089h, 046h ; 0x03ea
        DB 0aeh, 08bh, 046h, 0ach, 040h, 089h, 046h, 0a0h, 0c7h, 046h, 0a2h, 000h, 000h, 0c7h ; 0x03f8
        DB 046h, 0a4h, 0cch, 001h, 0c7h, 046h, 0a6h, 080h, 002h, 08bh, 046h, 0b8h, 089h, 046h ; 0x0406
        DB 098h, 08bh, 046h, 0beh, 089h, 046h, 09ah, 0c7h, 046h, 09ch, 0cch, 001h, 0c7h, 046h ; 0x0414
        DB 09eh, 080h, 002h, 068h, 0a6h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h ; 0x0422 | st3@ (1,0x402a) park @0x0429
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 031h, 0c7h, 046h, 0d0h, 00eh ; 0x0430
        DB 000h, 06ah, 007h, 06ah, 00bh, 068h, 0fah, 000h, 068h, 0f4h, 001h, 0ffh, 076h, 008h ; 0x043e
        DB 0ffh, 076h, 006h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x044c | st3@ (37,0x0280) park @0x0456
        DB 083h, 0c4h, 010h, 066h, 036h, 083h, 02eh, 010h, 000h, 018h, 0c7h, 046h, 0d0h, 006h ; 0x045a
        DB 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 089h ; 0x0468
        DB 057h, 01eh, 026h, 089h, 047h, 01ch, 068h, 000h, 001h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0476 | st3@ (1,0x402a) park @0x0480
        DB 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 074h, 031h, 0c7h ; 0x0484
        DB 046h, 0d0h, 01eh, 000h, 068h, 007h, 001h, 06ah, 000h, 06ah, 036h, 068h, 080h, 002h ; 0x0492
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh ; 0x04a0 | st3@ (4,0x02f8) park @0x04ad
        DB 0ffh, 000h, 000h, 083h, 0c4h, 010h, 066h, 036h, 083h, 02eh, 010h, 000h, 022h, 0c7h ; 0x04ae
        DB 046h, 0d0h, 016h, 000h, 0ebh, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 0c4h, 05eh ; 0x04bc
        DB 006h, 026h, 089h, 057h, 022h, 026h, 089h, 047h, 020h, 06ah, 06ch, 09ah, 0ffh, 0ffh ; 0x04ca | st3@ (1,0x402a) park @0x04d6
        DB 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 00bh, 0c2h, 074h ; 0x04d8
        DB 032h, 0c7h, 046h, 0d0h, 02eh, 000h, 068h, 03eh, 001h, 06ah, 006h, 068h, 08ah, 000h ; 0x04e6
        DB 068h, 074h, 002h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 0f4h, 0ffh, 076h ; 0x04f4
        DB 0f2h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 066h, 036h, 083h, 02eh, 010h ; 0x0502 | st3@ (16,0x03bc) park @0x0504
        DB 000h, 012h, 0c7h, 046h, 0d0h, 026h, 000h, 0ebh, 000h, 08bh, 056h, 0f4h, 08bh, 046h ; 0x0510
        DB 0f2h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 01ah, 026h, 089h, 047h, 018h, 068h, 02ch ; 0x051e
        DB 002h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0f0h, 089h, 046h ; 0x052c | st3@ (1,0x402a) park @0x052e
        DB 0eeh, 00bh, 0c2h, 074h, 027h, 0c7h, 046h, 0d0h, 03eh, 000h, 0ffh, 076h, 008h, 0ffh ; 0x053a
        DB 076h, 006h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0548 | st3@ (17,0x025c) park @0x0551
        DB 0c4h, 008h, 066h, 036h, 083h, 02eh, 010h, 000h, 004h, 0c7h, 046h, 0d0h, 036h, 000h ; 0x0556
        DB 0ebh, 000h, 08bh, 056h, 0f0h, 08bh, 046h, 0eeh, 0c4h, 05eh, 006h, 026h, 089h, 057h ; 0x0564
        DB 026h, 026h, 089h, 047h, 024h, 068h, 0cbh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0572 | st3@ (1,0x402a) park @0x057b
        DB 0c4h, 002h, 089h, 056h, 0ech, 089h, 046h, 0eah, 00bh, 0c2h, 074h, 03bh, 0c7h, 046h ; 0x0580
        DB 0d0h, 04eh, 000h, 0ffh, 076h, 0b0h, 0ffh, 076h, 0b2h, 08bh, 046h, 0b4h, 02bh, 046h ; 0x058e
        DB 0b0h, 050h, 08bh, 046h, 0b6h, 02bh, 046h, 0b2h, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x059c
        DB 006h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x05aa | st3@ (29,0x025c) park @0x05b2
        DB 010h, 066h, 036h, 083h, 02eh, 010h, 000h, 026h, 0c7h, 046h, 0d0h, 046h, 000h, 0ebh ; 0x05b8
        DB 000h, 08bh, 056h, 0ech, 08bh, 046h, 0eah, 0c4h, 05eh, 006h, 026h, 089h, 057h, 02ah ; 0x05c6
        DB 026h, 089h, 047h, 028h, 068h, 0eah, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x05d4 | st3@ (1,0x402a) park @0x05dc
        DB 002h, 089h, 056h, 0e8h, 089h, 046h, 0e6h, 00bh, 0c2h, 074h, 031h, 0c7h, 046h, 0d0h ; 0x05e2
        DB 05eh, 000h, 06ah, 000h, 06ah, 000h, 068h, 0cch, 001h, 068h, 080h, 002h, 0ffh, 076h ; 0x05f0
        DB 008h, 0ffh, 076h, 006h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h, 09ah, 0ffh, 0ffh, 000h ; 0x05fe | st3@ (47,0x025c) park @0x0609
        DB 000h, 083h, 0c4h, 010h, 066h, 036h, 083h, 02eh, 010h, 000h, 018h, 0c7h, 046h, 0d0h ; 0x060c
        DB 056h, 000h, 0ebh, 000h, 08bh, 056h, 0e8h, 08bh, 046h, 0e6h, 0c4h, 05eh, 006h, 026h ; 0x061a
        DB 089h, 057h, 02eh, 026h, 089h, 047h, 02ch, 068h, 0afh, 000h, 09ah, 0ffh, 0ffh, 000h ; 0x0628 | st3@ (1,0x402a) park @0x0633
        DB 000h, 083h, 0c4h, 002h, 089h, 056h, 0e4h, 089h, 046h, 0e2h, 00bh, 0c2h, 074h, 032h ; 0x0636
        DB 0c7h, 046h, 0d0h, 06eh, 000h, 068h, 04fh, 001h, 06ah, 000h, 068h, 0a6h, 000h, 068h ; 0x0644
        DB 080h, 002h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 0e4h, 0ffh, 076h, 0e2h ; 0x0652
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 066h, 036h, 083h, 02eh, 010h, 000h ; 0x0660 | st3@ (54,0x025c) park @0x0661
        DB 01eh, 0c7h, 046h, 0d0h, 066h, 000h, 0ebh, 000h, 08bh, 056h, 0e4h, 08bh, 046h, 0e2h ; 0x066e
        DB 0c4h, 05eh, 006h, 026h, 089h, 057h, 032h, 026h, 089h, 047h, 030h, 0c4h, 05eh, 006h ; 0x067c
        DB 066h, 026h, 0c7h, 047h, 008h, 000h, 000h, 000h, 000h, 033h, 0c9h, 0ebh, 010h, 08bh ; 0x068a
        DB 0c1h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h, 034h, 000h, 000h ; 0x0698
        DB 041h, 083h, 0f9h, 040h, 07ch, 0ebh, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 046h ; 0x06a6
        DB 0c4h, 036h, 0a3h, 014h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh ; 0x06b4
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h ; 0x06c2 | st3@ (50,0x229b) park @0x06c6
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0f6h, 0ffh, 000h, 000h ; 0x06d0 | st3@ (50,0x2277) park @0x06d4
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0f2h, 0ffh, 000h, 000h ; 0x06de | st3@ (50,0x2289) park @0x06e2
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0eeh, 0ffh, 000h, 000h ; 0x06ec | st3@ (50,0x22ae) park @0x06f0
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0eah, 0ffh, 000h, 000h ; 0x06fa | st3@ (50,0x22c8) park @0x06fe
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0e6h, 0ffh, 000h, 000h ; 0x0708 | st3@ (50,0x22da) park @0x070c
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0e2h, 0ffh, 000h, 000h ; 0x0716 | st3@ (50,0x22ec) park @0x071a
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0c4h, 0ffh, 000h, 000h, 005h, 000h ; 0x0724
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 0ffh, 0ffh, 0ffh, 0ffh, 000h, 000h ; 0x0732 | st5@ (50,0x06c6) park @0x073c
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h, 005h, 000h, 0ffh, 0ffh, 0ffh, 0ffh ; 0x0740 | st5@ (50,0x06d4) park @0x074c
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 026h, 000h, 005h, 000h, 0ffh, 0ffh ; 0x074e
        DB 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 036h, 000h, 005h, 000h ; 0x075c | st5@ (50,0x06e2) park @0x075c
        DB 0ffh, 0ffh, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 046h, 000h ; 0x076a | st5@ (50,0x06f0) park @0x076c
        DB 005h, 000h, 0ffh, 0ffh, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0778 | st5@ (50,0x06fe) park @0x077c
        DB 056h, 000h, 005h, 000h, 0ffh, 0ffh, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x0786 | st5@ (50,0x070c) park @0x078c
        DB 0ffh, 0ffh, 066h, 000h, 005h, 000h, 0ffh, 0ffh, 0ffh, 0ffh ; 0x0794 | st5@ (50,0x071a) park @0x079c

SEG50C  ENDS
        END
