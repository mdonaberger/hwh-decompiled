; O37_025C.ASM - MAIN16.DLL ord-37 cell [0x025c,0x0425) (457 B of 8463; seg 37 gid 0x1120, fn [0x0280,0x0425) + head run [0x025c,0x0280)).
; Segment md5 6adcd4586f0a2a24b5253ec25410c987. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 15: st2 x2, st2+add x1, st3 x10, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG37C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG37C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG37C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG37C

        DB 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x025c | st3@ (37,0x2000) park @0x025c
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x026a
        DB 006h, 000h, 005h, 000h, 017h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x0278 | st2@ (57,0x26f0) park @0x0281; st5@ (37,0x025c) park @0x027e
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 04ch, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 0b8h ; 0x0286 | st3@ (1,0x4106) park @0x028e
        DB 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h ; 0x0294 | st3@ (55,0x0000) park @0x029a; st5@ (37,0x026a) park @0x0297; st2@ (37,0x0000) park @0x0294
        DB 000h, 075h, 017h, 068h, 0a6h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h ; 0x02a2 | st3@ (1,0x402a) park @0x02a9
        DB 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 017h, 003h, 0ffh, 076h ; 0x02b0
        DB 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh ; 0x02be
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x02cc | st3@ (48,0x1c38) park @0x02d5
        DB 0c4h, 010h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h ; 0x02da | st2@ (37,0x2081) park @0x02e3
        DB 089h, 020h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x02e8 | st3@ (38,0x02e2) park @0x02f5
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh ; 0x02f6
        DB 076h, 006h, 08bh, 046h, 006h, 005h, 028h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x0304 | st3@ (36,0x0536) park @0x0311
        DB 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh ; 0x0312
        DB 076h, 006h, 08bh, 046h, 006h, 005h, 03ah, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x0320 | st3@ (12,0x1c58) park @0x032d
        DB 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 06ah, 001h, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; 0x032e
        DB 012h, 005h, 040h, 000h, 050h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 010h, 005h, 024h ; 0x033c
        DB 000h, 050h, 068h, 087h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00ch, 005h, 0b8h ; 0x034a
        DB 0ffh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h, 006h, 005h, 049h, 000h ; 0x0358
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 012h, 06ah, 001h ; 0x0366 | st3@ (21,0x025c) park @0x036b
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 012h, 005h, 03ch, 000h, 050h, 0c4h, 05eh, 006h ; 0x0374
        DB 026h, 08bh, 047h, 010h, 005h, 022h, 000h, 050h, 068h, 087h, 000h, 0c4h, 05eh, 006h ; 0x0382
        DB 026h, 08bh, 047h, 00ch, 005h, 0b8h, 0ffh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0390
        DB 08bh, 046h, 006h, 005h, 06fh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x039e | st3@ (21,0x025c) park @0x03a9
        DB 000h, 083h, 0c4h, 012h, 06ah, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 044h, 026h ; 0x03ac
        DB 0ffh, 077h, 042h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 050h, 083h, 0c4h, 006h ; 0x03ba
        DB 066h, 08bh, 046h, 006h, 066h, 0a3h, 084h, 050h, 0c7h, 046h, 0b2h, 000h, 000h, 0c7h ; 0x03c8
        DB 046h, 0b4h, 000h, 000h, 0c7h, 046h, 0b6h, 000h, 000h, 0c7h, 046h, 0b8h, 0ffh, 0ffh ; 0x03d6
        DB 0c7h, 046h, 0bah, 0ffh, 0ffh, 0c7h, 046h, 0bch, 0ffh, 0ffh, 0c7h, 046h, 0beh, 000h ; 0x03e4
        DB 000h, 0c7h, 046h, 0c0h, 009h, 000h, 0c7h, 046h, 0c2h, 000h, 000h, 0c7h, 046h, 0c4h ; 0x03f2
        DB 000h, 000h, 0c7h, 046h, 0c6h, 000h, 000h, 0c7h, 046h, 0c8h, 000h, 000h, 0c7h, 046h ; 0x0400
        DB 0ceh, 0ffh, 0ffh, 0c7h, 046h, 0d2h, 001h, 000h, 0c7h, 046h, 0cch, 0ffh, 0ffh, 0c7h ; 0x040e
        DB 046h, 0d0h, 001h, 000h, 0c7h, 046h, 0cah, 000h, 000h ; 0x041c

SEG37C  ENDS
        END
