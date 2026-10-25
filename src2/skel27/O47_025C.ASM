; O47_025C.ASM - MAIN16.DLL ord-47 cell [0x025c,0x04f9) (669 B of 8698; seg 47 gid 0x1170, fn [0x025c,0x04f9)).
; Segment md5 8446d580863f8479a3a6f84490b25b5d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 22: st2 x5, st2+add x1, st3 x12, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG47C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG47C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG47C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG47C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah ; 0x025c | st2@ (57,0x2c8c) park @0x025d
        DB 0ffh, 0ffh, 000h, 000h, 056h, 066h, 083h, 07eh, 006h, 000h, 075h, 017h, 068h, 0eah ; 0x026a | st3@ (1,0x4106) park @0x026a
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h ; 0x0278 | st3@ (1,0x402a) park @0x027a
        DB 006h, 00bh, 0c2h, 00fh, 084h, 037h, 003h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh ; 0x0286
        DB 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x0294
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 0c4h, 05eh, 006h ; 0x02a2 | st3@ (48,0x1c38) park @0x02a6
        DB 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 062h, 021h, 066h, 06ah, 000h ; 0x02b0 | st2@ (47,0x215a) park @0x02b4
        DB 08bh, 046h, 006h, 005h, 01ch, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x02be | st3@ (34,0x0e42) park @0x02c9
        DB 000h, 083h, 0c4h, 008h, 08bh, 046h, 006h, 005h, 030h, 000h, 0ffh, 076h, 008h, 050h ; 0x02cc
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 06ah, 000h, 06ah, 000h, 0ffh, 076h ; 0x02da | st3@ (48,0x09d2) park @0x02db
        DB 008h, 0ffh, 076h, 006h, 08bh, 046h, 006h, 005h, 03ch, 000h, 0ffh, 076h, 008h, 050h ; 0x02e8
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 06ah, 000h, 06ah, 000h, 0ffh, 076h ; 0x02f6 | st3@ (12,0x1c58) park @0x02f7
        DB 008h, 0ffh, 076h, 006h, 08bh, 046h, 006h, 005h, 04bh, 000h, 0ffh, 076h, 008h, 050h ; 0x0304
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh ; 0x0312 | st5@ (47,0x1469) park @0x031e; st2@ (47,0x0000) park @0x031b; st3@ (12,0x1c58) park @0x0313
        DB 068h, 0e1h, 003h, 068h, 0e0h, 003h, 068h, 0dfh, 003h, 068h, 04dh, 001h, 068h, 05ch ; 0x0320
        DB 002h, 08bh, 046h, 006h, 005h, 05ah, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x032e | st3@ (12,0x1834) park @0x033a
        DB 000h, 000h, 083h, 0c4h, 012h, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 068h, 0e4h, 003h ; 0x033c | st5@ (47,0x14ca) park @0x0345; st2@ (47,0x0000) park @0x0342
        DB 068h, 0e3h, 003h, 068h, 0e2h, 003h, 068h, 06ch, 001h, 068h, 05ch, 002h, 08bh, 046h ; 0x034a
        DB 006h, 005h, 064h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0358 | st3@ (12,0x1834) park @0x0361
        DB 0c4h, 012h, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 068h, 0e1h, 003h, 068h, 0e0h, 003h ; 0x0366 | st5@ (47,0x1bd5) park @0x036c; st2@ (47,0x0000) park @0x0369
        DB 068h, 0dfh, 003h, 068h, 090h, 001h, 068h, 05ch, 002h, 08bh, 046h, 006h, 005h, 06eh ; 0x0374
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 012h, 068h ; 0x0382 | st3@ (12,0x1834) park @0x0388
        DB 0ffh, 0ffh, 068h, 0ffh, 0ffh, 068h, 0e4h, 003h, 068h, 0e3h, 003h, 068h, 0e2h, 003h ; 0x0390 | st5@ (47,0x1c36) park @0x0393; st2@ (47,0x0000) park @0x0390
        DB 068h, 0afh, 001h, 068h, 05ch, 002h, 08bh, 046h, 006h, 005h, 078h, 000h, 0ffh, 076h ; 0x039e
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 012h, 066h, 08bh, 046h, 006h ; 0x03ac | st3@ (12,0x1834) park @0x03af
        DB 066h, 0a3h, 08ch, 02ch, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 018h, 000h, 000h, 0c4h ; 0x03ba
        DB 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 01eh, 068h, 0c4h, 02ch, 08bh, 046h ; 0x03c8
        DB 006h, 005h, 01ch, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x03d6 | st3@ (34,0x10a6) park @0x03df
        DB 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 02ch, 004h, 000h, 0c4h, 05eh, 006h ; 0x03e4
        DB 026h, 0c6h, 047h, 02fh, 000h, 0c4h, 05eh, 006h, 066h, 033h, 0c0h, 066h, 026h, 089h ; 0x03f2
        DB 047h, 038h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 034h, 0c4h, 05eh, 006h, 026h ; 0x0400
        DB 0c7h, 087h, 0d4h, 000h, 00fh, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0d2h, 000h ; 0x040e
        DB 01ch, 001h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0d8h, 000h, 070h, 000h, 0c4h, 05eh ; 0x041c
        DB 006h, 026h, 0c7h, 087h, 0d6h, 000h, 01ch, 001h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x042a
        DB 0dch, 000h, 0d1h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0dah, 000h, 01ch, 001h ; 0x0438
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0e0h, 000h, 032h, 001h, 0c4h, 05eh, 006h, 026h ; 0x0446
        DB 0c7h, 087h, 0deh, 000h, 01ch, 001h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0e4h, 000h ; 0x0454
        DB 093h, 001h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0e2h, 000h, 01ch, 001h, 0c4h, 05eh ; 0x0462
        DB 006h, 026h, 0c7h, 087h, 0e8h, 000h, 0f4h, 001h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x0470
        DB 0e6h, 000h, 01ch, 001h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0b8h, 000h, 00eh, 000h ; 0x047e
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0b6h, 000h, 05fh, 001h, 0c4h, 05eh, 006h, 026h ; 0x048c
        DB 0c7h, 087h, 0bch, 000h, 061h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0bah, 000h ; 0x049a
        DB 05fh, 001h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0c0h, 000h, 0b4h, 000h, 0c4h, 05eh ; 0x04a8
        DB 006h, 026h, 0c7h, 087h, 0beh, 000h, 05fh, 001h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x04b6
        DB 0c4h, 000h, 007h, 001h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0c2h, 000h, 05fh, 001h ; 0x04c4
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0c8h, 000h, 05ah, 001h, 0c4h, 05eh, 006h, 026h ; 0x04d2
        DB 0c7h, 087h, 0c6h, 000h, 05fh, 001h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0cch, 000h ; 0x04e0
        DB 0adh, 001h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0cah, 000h, 05fh ; 0x04ee

SEG47C  ENDS
        END
