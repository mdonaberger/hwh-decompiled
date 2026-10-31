; O48_0308.ASM - MAIN16.DLL ord-48 cell [0x0308,0x0624) (796 B of 7666; seg 48 gid 0x1178, fns 4-8: dtor + setter + the 412-B cs-jump player (cs-jump table [0x0564,0x056e)) + setplay8 [RE-TIRED 20261024, ticket 001-converge32: the TRUE span t[0x308,0x624) is restored (the compose31 mis-fit re-cut t[0x30a,0x626) reverted). LINK LAW: valid only when the linked O48F3N' renders 172 B even (no pad); with the staged 173+pad TU this tile does NOT close (sums -18, _O48Vt shifts 0x9c2->0x9b0) - land the BCC convergence before booting]).
; SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 21: st2 x5, st2+add x2, st3 x13, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; alg3 WIN87EM sites ride shape-true 9b / 90 9b bytes; they become REAL records only
; via the BCC -f cutover kit (O48F3N.C / O48TW9N.C, hints only from BCC - the
; emission law; probe 20261023-1136 + the live 123-record chain).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG48C group slot in
; S27CUT-A/B.RSP between the ord-39 block (T7907AC) and T50TRIO; SEG27B.ASM's
; SEG48C stub byte retires (empty SEGDEF retained). WORD SEGDEF (start 0x0308 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-ord48, org run 20261023-1902, lane Ord48.

        .286

SEG48C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG48C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0308 | st3@ (1,0x4106) park @0x0315; st2@ (57,0x2cc8) park @0x0309
        DB 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h ; 0x0316
        DB 083h, 07eh, 006h, 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h ; 0x0324 | st2@ (48,0x09c2) park @0x0331
        DB 000h, 026h, 0c7h, 007h, 0cah, 009h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0332
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh ; 0x0340 | st3@ (12,0x1d01) park @0x0341
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x034e | st3@ (1,0x3f8a) park @0x0355
        DB 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x035c | st2@ (57,0x2cc8) park @0x0362
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 083h, 0feh ; 0x036a | st3@ (1,0x4106) park @0x036e
        DB 0ffh, 075h, 039h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0378 | st3@ (48,0x090f) park @0x0382
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00fh, 0ffh, 076h, 008h, 0ffh ; 0x0386
        DB 076h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 0c4h ; 0x0394
        DB 05eh, 006h, 026h, 0c4h, 05fh, 004h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 018h, 083h ; 0x03a2
        DB 0c4h, 00ah, 0ebh, 00fh, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh ; 0x03b0 | st3@ (48,0x03c8) park @0x03bc
        DB 000h, 000h, 083h, 0c4h, 006h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x03be | st2@ (57,0x2cc8) park @0x03c9
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x03cc | st3@ (1,0x4106) park @0x03d6
        DB 056h, 057h, 0c6h, 046h, 0fdh, 000h, 0e9h, 01eh, 001h, 0c4h, 05eh, 006h, 066h, 026h ; 0x03da
        DB 00fh, 0bfh, 047h, 017h, 066h, 050h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 013h, 005h ; 0x03e8
        DB 020h, 000h, 026h, 0ffh, 077h, 015h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x03f6 | st3@ (15,0x1f1a) park @0x03fe
        DB 008h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 08bh, 05fh, 004h ; 0x0404
        DB 083h, 0fbh, 004h, 00fh, 087h, 0cfh, 000h, 003h, 0dbh, 02eh, 0ffh, 0a7h, 064h, 005h ; 0x0412
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 012h, 000h, 074h, 040h, 0c4h, 05eh, 006h, 026h ; 0x0420
        DB 080h, 07fh, 011h, 000h, 074h, 00ch, 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 006h, 005h ; 0x042e
        DB 0fah, 000h, 0ebh, 007h, 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 006h, 08bh, 0f0h, 056h ; 0x043c
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch ; 0x044a
        DB 04fh, 026h, 0ffh, 05fh, 00ch, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h ; 0x0458
        DB 00eh, 000h, 0ebh, 018h, 06ah, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h ; 0x0466
        DB 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 006h ; 0x0474
        DB 0ebh, 076h, 0c4h, 05eh, 0f6h, 026h, 08bh, 07fh, 006h, 06ah, 001h, 06ah, 000h, 06ah ; 0x0482
        DB 000h, 066h, 06ah, 000h, 057h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh ; 0x0490
        DB 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 030h, 083h, 0c4h, 010h, 0ebh ; 0x049e
        DB 04dh, 0c6h, 046h, 0fdh, 001h, 0ebh, 047h, 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 006h ; 0x04ac
        DB 089h, 046h, 0f4h, 0ffh, 076h, 0f4h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h ; 0x04ba
        DB 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 006h ; 0x04c8
        DB 0ebh, 022h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x04d6 | st3@ (48,0x056e) park @0x04df
        DB 0c4h, 004h, 0ebh, 012h, 0c6h, 046h, 0fdh, 001h, 01eh, 068h, 0c8h, 02ch, 09ah, 0ffh ; 0x04e4 | st3@ (29,0x1a6d) park @0x04f1
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ebh, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 047h ; 0x04f2
        DB 017h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 017h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x0500
        DB 013h, 026h, 03bh, 047h, 01eh, 07dh, 008h, 080h, 07eh, 0fdh, 000h, 00fh, 084h, 0c6h ; 0x050e
        DB 0feh, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 017h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x051c
        DB 013h, 026h, 03bh, 047h, 01eh, 07dh, 00ch, 08bh, 046h, 00ah, 040h, 089h, 046h, 0fah ; 0x052a
        DB 0ffh, 076h, 0fah, 0ebh, 002h, 06ah, 0ffh, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 0c4h ; 0x0538 | st5@ (12,0x1dab) park @0x0543; st2@ (12,0x1dab) park @0x0540
        DB 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh ; 0x0546
        DB 026h, 0ffh, 05fh, 02ch, 083h, 0c4h, 00ah, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0554
        DB 04dh, 0cbh, 020h, 004h, 084h, 004h, 0adh, 004h, 0b3h, 004h, 0d8h, 004h, 0b8h, 0ffh ; 0x0562 | st2@ (57,0x2cc8) park @0x056f
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x0570 | st3@ (1,0x4106) park @0x057b
        DB 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh ; 0x057e
        DB 00ch, 04fh, 026h, 0ffh, 05fh, 070h, 083h, 0c4h, 004h, 06ah, 001h, 0c4h, 05eh, 006h ; 0x058c
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x059a
        DB 05fh, 034h, 083h, 0c4h, 006h, 06ah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh ; 0x05a8
        DB 0d4h, 002h, 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x05b6 | st2@ (57,0x2cc8) park @0x05c0
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh ; 0x05c4 | st3@ (1,0x4106) park @0x05cc
        DB 006h, 08bh, 046h, 010h, 026h, 089h, 047h, 00fh, 0c4h, 05eh, 006h, 08ah, 046h, 00eh ; 0x05d2
        DB 026h, 088h, 047h, 011h, 0c4h, 05eh, 006h, 08ah, 046h, 012h, 026h, 088h, 047h, 012h ; 0x05e0
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 013h, 0c4h, 05eh ; 0x05ee
        DB 006h, 026h, 0c7h, 047h, 017h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x05fc
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x060a | st3@ (48,0x080e) park @0x060a
        DB 006h, 00eh, 0e8h, 0abh, 0fdh, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x0618

SEG48C  ENDS
        END
