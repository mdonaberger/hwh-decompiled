; O12_025C.ASM - MAIN16.DLL ord-12 cell [0x025c,0x054d) (753 B of 8139; seg 12 gid 0x1058, fn [0x025c,0x054d)).
; Segment md5 cb71a503d44326a33c103b3e897d52cc. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 14: st2 x1, st2+add x1, st3 x12; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG12C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG12C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG12C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG12C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h, 09ah ; 0x025c | st2@ (57,0x0620) park @0x025d
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 08bh, 07eh, 00ah, 066h, 083h, 07eh, 006h, 000h ; 0x026a | st3@ (1,0x4106) park @0x026a
        DB 075h, 016h, 06ah, 059h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h ; 0x0278 | st3@ (1,0x402a) park @0x027d
        DB 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 0a8h, 002h, 0ffh, 076h, 008h, 0ffh ; 0x0286
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h ; 0x0294 | st3@ (19,0x1518) park @0x0297
        DB 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 079h, 012h, 066h, 06ah, 000h, 08bh ; 0x02a2 | st2@ (12,0x1271) park @0x02a5
        DB 046h, 006h, 005h, 019h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x02b0 | st3@ (34,0x0e42) park @0x02ba
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 07fh, 017h, 057h, 09ah, 0ffh, 0ffh ; 0x02be | st3@ (14,0x0dfc) park @0x02ca
        DB 000h, 000h, 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 043h, 026h, 089h ; 0x02cc
        DB 047h, 041h, 0beh, 001h, 000h, 0ebh, 07dh, 06ah, 000h, 08bh, 0c7h, 069h, 0c0h, 0e8h ; 0x02da
        DB 003h, 08bh, 0d6h, 06bh, 0d2h, 064h, 003h, 0c2h, 005h, 006h, 000h, 050h, 0c4h, 01eh ; 0x02e8
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 004h, 001h, 083h, 0c4h, 004h, 06ah, 000h, 08bh, 0c7h ; 0x02f6
        DB 069h, 0c0h, 0e8h, 003h, 08bh, 0d6h, 06bh, 0d2h, 064h, 003h, 0c2h, 005h, 007h, 000h ; 0x0304
        DB 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 004h, 001h, 083h, 0c4h, 004h, 06ah ; 0x0312
        DB 000h, 08bh, 0c7h, 069h, 0c0h, 0e8h, 003h, 08bh, 0d6h, 06bh, 0d2h, 064h, 003h, 0c2h ; 0x0320
        DB 005h, 038h, 000h, 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 004h, 001h, 083h ; 0x032e
        DB 0c4h, 004h, 06ah, 000h, 08bh, 0c7h, 069h, 0c0h, 0e8h, 003h, 08bh, 0d6h, 06bh, 0d2h ; 0x033c
        DB 064h, 003h, 0c2h, 005h, 039h, 000h, 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh ; 0x034a
        DB 004h, 001h, 083h, 0c4h, 004h, 046h, 083h, 0feh, 004h, 00fh, 08eh, 07ch, 0ffh, 0c4h ; 0x0358
        DB 05eh, 006h, 026h, 08bh, 047h, 043h, 026h, 08bh, 057h, 041h, 083h, 0c2h, 00eh, 089h ; 0x0366
        DB 046h, 0fch, 089h, 056h, 0fah, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh ; 0x0374
        DB 077h, 008h, 08bh, 046h, 006h, 005h, 019h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x0382 | st3@ (34,0x10a6) park @0x038f
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 041h, 026h ; 0x0390
        DB 08bh, 047h, 020h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 029h, 0c4h, 05eh, 006h, 026h ; 0x039e
        DB 0c4h, 05fh, 041h, 026h, 08bh, 047h, 022h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 02bh ; 0x03ac
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02bh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x03ba | st3@ (33,0x0af5) park @0x03c2
        DB 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 047h, 026h, 089h, 047h, 045h, 0c4h, 05eh ; 0x03c8
        DB 006h, 026h, 0c4h, 05fh, 041h, 026h, 08bh, 047h, 024h, 0c4h, 05eh, 006h, 026h, 089h ; 0x03d6
        DB 047h, 02dh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02dh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x03e4 | st3@ (18,0x1d63) park @0x03ee
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 04bh, 026h, 089h, 047h, 049h ; 0x03f2
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 041h, 026h, 08bh, 047h, 026h, 0c4h, 05eh, 006h ; 0x0400
        DB 026h, 089h, 047h, 02fh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02fh, 09ah, 0ffh, 0ffh ; 0x040e | st3@ (49,0x0f9c) park @0x041a
        DB 000h, 000h, 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 04fh, 026h, 089h ; 0x041c
        DB 047h, 04dh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 041h, 026h, 08bh, 047h, 02ch, 0c4h ; 0x042a
        DB 05eh, 006h, 026h, 089h, 047h, 031h, 00bh, 0ffh, 074h, 035h, 0c4h, 05eh, 006h, 066h ; 0x0438
        DB 026h, 00fh, 0bfh, 047h, 031h, 066h, 089h, 046h, 0f6h, 066h, 0ffh, 076h, 0f6h, 0c4h ; 0x0446
        DB 05eh, 006h, 026h, 08bh, 047h, 041h, 005h, 040h, 000h, 026h, 0ffh, 077h, 043h, 050h ; 0x0454
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 057h ; 0x0462 | st3@ (24,0x0ec1) park @0x0463
        DB 053h, 026h, 089h, 047h, 051h, 0ebh, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h ; 0x0470
        DB 051h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 041h, 026h, 08bh ; 0x047e
        DB 047h, 02eh, 0c4h, 05eh, 006h, 026h, 089h, 047h, 033h, 00bh, 0ffh, 074h, 035h, 0c4h ; 0x048c
        DB 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 033h, 066h, 089h, 046h, 0f2h, 066h, 0ffh ; 0x049a
        DB 076h, 0f2h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 041h, 005h, 050h, 000h, 026h, 0ffh ; 0x04a8
        DB 077h, 043h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h ; 0x04b6 | st3@ (24,0x0ec1) park @0x04ba
        DB 026h, 089h, 057h, 057h, 026h, 089h, 047h, 055h, 0ebh, 00ch, 0c4h, 05eh, 006h, 066h ; 0x04c4
        DB 026h, 0c7h, 047h, 055h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x04d2
        DB 03bh, 038h, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 039h, 000h, 000h, 0c4h, 05eh ; 0x04e0
        DB 006h, 026h, 0c7h, 047h, 037h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 041h ; 0x04ee
        DB 026h, 08bh, 047h, 01eh, 0c4h, 05eh, 006h, 026h, 089h, 047h, 035h, 0c4h, 05eh, 006h ; 0x04fc
        DB 026h, 0c6h, 047h, 03dh, 001h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 03fh, 000h, 000h ; 0x050a
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 03eh, 000h, 06ah, 001h, 0ffh, 076h, 008h, 0ffh ; 0x0518
        DB 076h, 006h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh, 09ah, 0ffh, 0ffh, 000h ; 0x0526 | st3@ (6,0x05a0) park @0x0531
        DB 000h, 083h, 0c4h, 00ah, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh ; 0x0534
        DB 046h, 006h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0542

SEG12C  ENDS
        END
