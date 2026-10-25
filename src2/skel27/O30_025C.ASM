; O30_025C.ASM - MAIN16.DLL ord-30 cell [0x025c,0x0527) (715 B of 7351; seg 30 gid 0x10e8, fn [0x025c,0x02d8) + fn [0x02d8,0x0331) + fn [0x0331,0x03dd) + fn [0x03f9,0x0527) + run [0x03dd,0x03f9)).
; Segment md5 573da7af315231748d5fd070225afaed. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 34: st2 x5, st2+add x2, st3 x25, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG30C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG30C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG30C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG30C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x025c | st3@ (1,0x4106) park @0x0269; st2@ (57,0x2090) park @0x025d
        DB 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 01eh, 09ah, 0ffh ; 0x026a | st3@ (1,0x402a) park @0x0277
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h ; 0x0278
        DB 074h, 040h, 06ah, 0ffh, 06ah, 002h, 06ah, 001h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x0286
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h ; 0x0294 | st3@ (7,0x025c) park @0x0298
        DB 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 088h, 005h, 0c4h, 05eh, 006h ; 0x02a2 | st2@ (30,0x0580) park @0x02a6
        DB 026h, 0c7h, 047h, 006h, 00eh, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 008h, 011h ; 0x02b0
        DB 001h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 066h, 036h, 0ffh, 006h ; 0x02be
        DB 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x02cc | st2@ (57,0x2090) park @0x02d9
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x02da | st3@ (1,0x4106) park @0x02e5
        DB 000h, 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh ; 0x02e8
        DB 006h, 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h ; 0x02f6 | st2@ (30,0x0580) park @0x0301
        DB 0c7h, 007h, 088h, 005h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x0304 | st3@ (7,0x0303) park @0x0311
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h ; 0x0312
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh, 01fh ; 0x0320 | st3@ (1,0x3f8a) park @0x0325
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x032e | st2@ (57,0x2090) park @0x0332
        DB 00ch, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 0ffh, 036h, 052h, 04fh, 0ffh ; 0x033c | st3@ (1,0x4106) park @0x033f
        DB 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0f8h ; 0x034a | st3@ (40,0x0cad) park @0x034e
        DB 089h, 046h, 0f6h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0358 | st3@ (12,0x07c7) park @0x0362
        DB 083h, 0c4h, 004h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 0c4h, 05eh, 0f2h, 026h, 08bh ; 0x0366
        DB 047h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 01ch, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0374 | st3@ (49,0x0fc8) park @0x037e
        DB 08bh, 0f8h, 033h, 0f6h, 0ebh, 02ch, 056h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0382 | st3@ (49,0x0f9c) park @0x038a
        DB 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 08bh, 046h, 0fah, 005h, 00eh, 000h, 0ffh ; 0x0390
        DB 076h, 0fch, 050h, 06ah, 063h, 06ah, 003h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x039e
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 046h, 03bh, 0f7h, 07ch, 0d0h, 0c4h, 05eh ; 0x03ac | st3@ (7,0x0461) park @0x03ac
        DB 006h, 026h, 08bh, 047h, 01ch, 040h, 050h, 06ah, 003h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x03ba
        DB 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0b8h, 001h, 000h, 05fh, 05eh ; 0x03c8 | st3@ (7,0x0520) park @0x03ca
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh ; 0x03d6 | st3@ (4,0x2908) park @0x03dd
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h ; 0x03e4
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x03f2 | st2@ (57,0x2090) park @0x03fa; st5@ (30,0x03dd) park @0x03f7
        DB 01eh, 08eh, 0d8h, 0b8h, 032h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 08bh ; 0x0400 | st3@ (1,0x4106) park @0x0407
        DB 076h, 00eh, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h ; 0x040e | st3@ (55,0x0000) park @0x0417; st5@ (30,0x03eb) park @0x0414; st2@ (30,0x0000) park @0x0411
        DB 046h, 0dch, 006h, 000h, 066h, 06ah, 000h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh ; 0x041c | st3@ (34,0x0e42) park @0x0429
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 083h, 0feh, 063h, 00fh, 084h, 0d1h, 000h, 0ffh ; 0x042a
        DB 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0438 | st3@ (40,0x2111) park @0x0440
        DB 004h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0446 | st3@ (40,0x0cad) park @0x0450
        DB 083h, 0c4h, 004h, 089h, 056h, 0ceh, 089h, 046h, 0cch, 083h, 0feh, 003h, 00fh, 085h ; 0x0454
        DB 08ah, 000h, 06ah, 001h, 06ah, 003h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x0462 | st3@ (7,0x06ab) park @0x046f
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 048h, 08bh, 0f8h, 00bh, 0ffh, 07ch, 06fh, 057h ; 0x0470
        DB 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x047e | st3@ (12,0x08e6) park @0x0485
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 01ah, 000h, 075h, 006h, 01eh, 068h, 090h, 020h ; 0x048c
        DB 0ebh, 014h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 01ah, 001h, 075h, 006h, 01eh, 068h ; 0x049a
        DB 09bh, 020h, 0ebh, 004h, 01eh, 068h, 0a5h, 020h, 016h, 08dh, 046h, 0eeh, 050h, 09ah ; 0x04a8
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 036h ; 0x04b6 | st3@ (34,0x10a6) park @0x04b6
        DB 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x04c4 | st3@ (40,0x204a) park @0x04cb
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 047h, 01ah, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 01ah ; 0x04d2
        DB 003h, 07ch, 009h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 0ebh, 01ah ; 0x04e0
        DB 083h, 0feh, 002h, 075h, 015h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01ch, 0ffh, 076h ; 0x04ee
        DB 0ceh, 0ffh, 076h, 0cch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h ; 0x04fc | st3@ (12,0x08e6) park @0x0501
        DB 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh ; 0x050a | st3@ (34,0x0f3c) park @0x0510
        DB 046h, 0d0h, 036h, 0a3h, 014h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0518
        DB 0cbh                                            ; 0x0526

SEG30C  ENDS
        END
