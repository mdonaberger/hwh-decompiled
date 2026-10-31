; O29_027E.ASM - MAIN16.DLL ord-29 cell [0x027e,0x06e3) (1125 B of 6892; seg 29 gid 0x10e0, fn [0x0533,0x0564) + fn [0x06ba,0x06e3) + head run [0x027e,0x0533) + run [0x0564,0x06ba)).
; Segment md5 82cf222ac3d6b440c9afd31f38195e2e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 66: st2 x13, st2+add x2, st3 x40, st5 x11; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; MINT x2 (the landed-EMITTED law; the w3e ord-51 nine-mint
; precedent): the live EXTRN sweep (record-type-checked,
; exact scaffold spelling) demands:
;   @Op29_1963$qnv  x9: O23_0442, O32_0D39, O34_1BEB,
;                   O45_05E8, O52_1662, O6_1005, O7_0876,
;                   O9_0B32, TF9613C4
;   @Op29_1a6d$qnv  x18: O19_074F, O19_1603, O23_025C,
;                   O23_129C, O25_09F3, O32_1A09, O34_0F3C,
;                   O34_14FA, O38_1786, O38_1901, O5_0000,
;                   O6_0726, O6_09CB, O6_0DCB, O6_1207,
;                   T0575878, T0878D13, T0D13F6B
; All demanding rows are EMITTED CALL FAR PTR st3 records
; ((29,0x1963) / (29,0x1a6d)) from the record-parity mint
; program in wired cells.  Both offsets are census6 fn
; starts (generator-asserted).  The names bind today to
; inert retf scaffold publics; the landing MINTS the real
; offset-pinned PUBLICs and the EXT27AV trios retire at
; wiring, name-matched, ATOMIC -- duplicate-public fatal
; otherwise: EXT27AV.ASM x2 (PUBLIC/label/DB at lines
; 331-333 1a6d, 368-370 1963).  EXT27A carries the
; identical 2 trios but is LINK-B-ONLY -- stays untouched
; (the W3A law); its retirement joins any future link-B
; re-ticket round.  The demanding EMITTED rows re-resolve
; from the inert scaffold to REAL ord-29 code (consuming
; bytes untouched; only the provider side re-binds).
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
; WORD SEGDEF (start 0x027e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4c, org run 20261024-0705, lane W4c.

        .286

SEG29C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG29C

        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h ; 0x027e | st3@ (1,0x402a) park @0x0280
        DB 006h, 00bh, 0c2h, 00fh, 084h, 08eh, 002h, 057h, 056h, 0ffh, 076h, 010h, 0ffh, 076h ; 0x028c
        DB 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x029a
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h ; 0x02a8 | st3@ (48,0x1c38) park @0x02a8
        DB 000h, 000h, 026h, 0c7h, 007h, 0cbh, 017h, 057h, 056h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x02b6 | st2@ (29,0x17c3) park @0x02b6
        DB 006h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x02c4 | st3@ (12,0x1c58) park @0x02d0
        DB 000h, 000h, 083h, 0c4h, 00ch, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x02d2
        DB 006h, 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x02e0 | st3@ (36,0x0536) park @0x02ec
        DB 000h, 000h, 083h, 0c4h, 00ch, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x02ee
        DB 006h, 08bh, 046h, 006h, 005h, 039h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x02fc | st3@ (36,0x0536) park @0x0308
        DB 000h, 000h, 083h, 0c4h, 00ch, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x030a
        DB 006h, 08bh, 046h, 006h, 005h, 04bh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x0318 | st3@ (36,0x0536) park @0x0324
        DB 000h, 000h, 083h, 0c4h, 00ch, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 068h, 08ch, 003h ; 0x0326 | st5@ (29,0x160d) park @0x032f; st2@ (29,0x0000) park @0x032c
        DB 068h, 08bh, 003h, 068h, 08ah, 003h, 06ah, 00ch, 068h, 015h, 002h, 08bh, 046h, 006h ; 0x0334
        DB 005h, 05dh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0342 | st3@ (12,0x1834) park @0x034a
        DB 012h, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 068h, 085h, 003h, 068h, 089h, 003h, 068h ; 0x0350 | st5@ (29,0x0f0a) park @0x0355; st2@ (29,0x0000) park @0x0352
        DB 088h, 003h, 06ah, 00ch, 068h, 015h, 002h, 08bh, 046h, 006h, 005h, 067h, 000h, 0ffh ; 0x035e
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 012h, 068h, 0ffh, 0ffh ; 0x036c | st2@ (29,0x0000) park @0x0378; st3@ (12,0x1834) park @0x0370
        DB 068h, 0ffh, 0ffh, 068h, 08fh, 003h, 068h, 08eh, 003h, 068h, 08dh, 003h, 068h, 009h ; 0x037a | st5@ (29,0x0dc5) park @0x037b
        DB 001h, 068h, 02fh, 001h, 08bh, 046h, 006h, 005h, 071h, 000h, 0ffh, 076h, 008h, 050h ; 0x0388
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 012h, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh ; 0x0396 | st5@ (29,0x135b) park @0x03a2; st2@ (29,0x0000) park @0x039f; st3@ (12,0x1834) park @0x0397
        DB 068h, 092h, 003h, 068h, 091h, 003h, 068h, 090h, 003h, 06ah, 067h, 068h, 015h, 002h ; 0x03a4
        DB 08bh, 046h, 006h, 005h, 07bh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x03b2 | st3@ (12,0x1834) park @0x03bd
        DB 000h, 083h, 0c4h, 012h, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 068h, 0c5h, 003h, 068h ; 0x03c0 | st5@ (29,0x1336) park @0x03c8; st2@ (29,0x0000) park @0x03c5
        DB 0c4h, 003h, 068h, 0c3h, 003h, 068h, 0c4h, 000h, 068h, 032h, 002h, 08bh, 046h, 006h ; 0x03ce
        DB 005h, 085h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x03dc | st3@ (12,0x1834) park @0x03e4
        DB 012h, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 068h, 095h, 003h, 068h, 094h, 003h, 068h ; 0x03ea | st5@ (29,0x164e) park @0x03ef; st2@ (29,0x0000) park @0x03ec
        DB 093h, 003h, 068h, 0c4h, 000h, 068h, 032h, 002h, 08bh, 046h, 006h, 005h, 08fh, 000h ; 0x03f8
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 012h, 068h, 0ffh ; 0x0406 | st2@ (29,0x0000) park @0x0413; st3@ (12,0x1834) park @0x040b
        DB 0ffh, 068h, 0ffh, 0ffh, 068h, 098h, 003h, 068h, 097h, 003h, 068h, 096h, 003h, 068h ; 0x0414 | st5@ (29,0x13c4) park @0x0416
        DB 0b4h, 000h, 068h, 015h, 002h, 08bh, 046h, 006h, 005h, 099h, 000h, 0ffh, 076h, 008h ; 0x0422
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 012h, 068h, 0ffh, 0ffh, 068h, 0ffh ; 0x0430 | st5@ (29,0x0f8b) park @0x043d; st2@ (29,0x0000) park @0x043a; st3@ (12,0x1834) park @0x0432
        DB 0ffh, 068h, 09bh, 003h, 068h, 09ah, 003h, 068h, 099h, 003h, 068h, 0b4h, 000h, 068h ; 0x043e
        DB 057h, 002h, 08bh, 046h, 006h, 005h, 0a3h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x044c | st3@ (12,0x1834) park @0x0459
        DB 0ffh, 000h, 000h, 083h, 0c4h, 012h, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 068h, 0aeh ; 0x045a | st5@ (29,0x1496) park @0x0464; st2@ (29,0x0000) park @0x0461
        DB 003h, 068h, 0adh, 003h, 068h, 0ach, 003h, 068h, 0dch, 000h, 068h, 057h, 002h, 08bh ; 0x0468
        DB 046h, 006h, 005h, 0adh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0476 | st3@ (12,0x1834) park @0x0480
        DB 083h, 0c4h, 012h, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 068h, 0b3h, 003h, 068h, 0b2h ; 0x0484 | st5@ (29,0x14f2) park @0x048b; st2@ (29,0x0000) park @0x0488
        DB 003h, 068h, 0b1h, 003h, 068h, 0dch, 000h, 068h, 015h, 002h, 08bh, 046h, 006h, 005h ; 0x0492
        DB 0b7h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 012h ; 0x04a0 | st3@ (12,0x1834) park @0x04a7
        DB 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 068h, 022h, 003h, 068h, 021h, 003h, 068h, 020h ; 0x04ae | st5@ (29,0x15cc) park @0x04b2; st2@ (29,0x0000) park @0x04af
        DB 003h, 06ah, 03bh, 068h, 016h, 002h, 08bh, 046h, 006h, 005h, 0c1h, 000h, 0ffh, 076h ; 0x04bc
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 012h, 068h, 0b7h, 003h, 08bh ; 0x04ca | st3@ (12,0x1834) park @0x04cd
        DB 046h, 006h, 005h, 027h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x04d8 | st3@ (36,0x0638) park @0x04e2
        DB 083h, 0c4h, 006h, 068h, 0b6h, 003h, 08bh, 046h, 006h, 005h, 039h, 000h, 0ffh, 076h ; 0x04e6
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 068h, 0b8h, 003h, 08bh ; 0x04f4 | st3@ (36,0x0638) park @0x04f7
        DB 046h, 006h, 005h, 04bh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0502 | st3@ (36,0x0638) park @0x050c
        DB 083h, 0c4h, 006h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0aeh, 002h ; 0x0510
        DB 083h, 0c4h, 004h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h ; 0x051e
        DB 006h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x052c | st2@ (57,0x2046) park @0x0534
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah ; 0x053a | st3@ (1,0x4106) park @0x0540
        DB 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 00fh, 084h, 05eh ; 0x0548
        DB 001h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0cbh ; 0x0556 | st2@ (29,0x17c3) park @0x055e
        DB 017h, 06ah, 002h, 08bh, 046h, 006h, 005h, 0c1h, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x0564
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 0b7h ; 0x0572 | st3@ (12,0x1916) park @0x0572
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah ; 0x0580 | st3@ (12,0x1916) park @0x0586
        DB 002h, 08bh, 046h, 006h, 005h, 0adh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x058e | st3@ (12,0x1916) park @0x059a
        DB 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 0a3h, 000h, 0ffh ; 0x059c
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh ; 0x05aa | st3@ (12,0x1916) park @0x05ae
        DB 046h, 006h, 005h, 099h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x05b8 | st3@ (12,0x1916) park @0x05c2
        DB 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 08fh, 000h, 0ffh, 076h, 008h ; 0x05c6
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h ; 0x05d4 | st3@ (12,0x1916) park @0x05d6
        DB 005h, 085h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x05e2 | st3@ (12,0x1916) park @0x05ea
        DB 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 07bh, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x05f0
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 071h ; 0x05fe | st3@ (12,0x1916) park @0x05fe
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah ; 0x060c | st3@ (12,0x1916) park @0x0612
        DB 002h, 08bh, 046h, 006h, 005h, 067h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x061a | st3@ (12,0x1916) park @0x0626
        DB 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 05dh, 000h, 0ffh ; 0x0628
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh ; 0x0636 | st3@ (12,0x1916) park @0x063a
        DB 046h, 006h, 005h, 04bh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0644 | st3@ (36,0x05bd) park @0x064e
        DB 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 039h, 000h, 0ffh, 076h, 008h ; 0x0652
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h ; 0x0660 | st3@ (36,0x05bd) park @0x0662
        DB 005h, 027h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x066e | st3@ (36,0x05bd) park @0x0676
        DB 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x067c
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x068a | st3@ (12,0x1d01) park @0x068a
        DB 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h ; 0x0698 | st3@ (48,0x1cd0) park @0x069a
        DB 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x06a6 | st3@ (1,0x3f8a) park @0x06ae
        DB 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x06b4 | st2@ (57,0x2046) park @0x06bb
        DB 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x06c2 | st3@ (1,0x4106) park @0x06c7
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x06d0 | st3@ (48,0x1d29) park @0x06d8
        DB 008h, 01fh, 05dh, 04dh, 0cbh                    ; 0x06de

SEG29C  ENDS
        END
