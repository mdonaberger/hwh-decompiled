; O37_131D.ASM - MAIN16.DLL ord-37 cell [0x131d,0x152a) (525 B of 8463; seg 37 gid 0x1120, fn [0x131d,0x1348) + fn [0x1348,0x13a1) + fn [0x13a1,0x13fa) + fn [0x13fa,0x1436) + fn [0x1436,0x1472) + fn [0x1472,0x152a) - BYTE at the odd seam).
; Segment md5 6adcd4586f0a2a24b5253ec25410c987. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 19: st2 x6, st3 x13; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG37C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG37C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x131d ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG37C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG37C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x131d | st3@ (1,0x4106) park @0x132a; st2@ (57,0x26f0) park @0x131e
        DB 0ffh, 000h, 000h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h ; 0x132b
        DB 0ffh, 077h, 004h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh ; 0x1339 | st3@ (50,0x1388) park @0x133d
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x1347 | st2@ (57,0x26f0) park @0x1349
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 08bh, 07eh, 00ah, 033h, 0f6h, 0c4h, 05eh, 006h ; 0x1355 | st3@ (1,0x4106) park @0x1355
        DB 026h, 0c6h, 087h, 095h, 000h, 000h, 06ah, 001h, 057h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x1363
        DB 0b7h, 098h, 000h, 026h, 0ffh, 0b7h, 096h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1371 | st3@ (11,0x1127) park @0x137a
        DB 0c4h, 008h, 003h, 0f0h, 00bh, 0f6h, 075h, 012h, 057h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x137f
        DB 006h, 090h, 00eh, 0e8h, 07ch, 005h, 083h, 0c4h, 006h, 0beh, 001h, 000h, 08bh, 0c6h ; 0x138d
        DB 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x139b | st2@ (57,0x26f0) park @0x13a2
        DB 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 08bh, 07eh, 00ah ; 0x13a9 | st3@ (1,0x4106) park @0x13ae
        DB 033h, 0f6h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 095h, 000h, 001h, 06ah, 001h, 057h ; 0x13b7
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 098h, 000h, 026h, 0ffh, 0b7h, 096h, 000h, 09ah ; 0x13c5
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 003h, 0f0h, 00bh, 0f6h, 075h, 012h, 057h ; 0x13d3 | st3@ (11,0x0f68) park @0x13d3
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 023h, 005h, 083h, 0c4h, 006h ; 0x13e1
        DB 0beh, 001h, 000h, 08bh, 0c6h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x13ef | st2@ (57,0x26f0) park @0x13fb
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x13fd | st3@ (1,0x4106) park @0x1407
        DB 056h, 033h, 0f6h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 095h, 000h, 000h, 00bh, 0f6h ; 0x140b
        DB 075h, 014h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x1419
        DB 0e6h, 004h, 083h, 0c4h, 006h, 0beh, 001h, 000h, 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh ; 0x1427
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x1435 | st2@ (57,0x26f0) park @0x1437
        DB 0ffh, 0ffh, 000h, 000h, 056h, 033h, 0f6h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 095h ; 0x1443 | st3@ (1,0x4106) park @0x1443
        DB 000h, 000h, 00bh, 0f6h, 075h, 014h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1451
        DB 006h, 090h, 00eh, 0e8h, 0aah, 004h, 083h, 0c4h, 006h, 0beh, 001h, 000h, 08bh, 0c6h ; 0x145f
        DB 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x146d | st2@ (57,0x26f0) park @0x1473
        DB 0d8h, 0b8h, 01ah, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x147b | st3@ (1,0x4106) park @0x1480
        DB 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x1489 | st3@ (40,0x0c72) park @0x1490
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 0c4h, 05fh, 006h, 066h ; 0x1497
        DB 026h, 08bh, 047h, 03eh, 066h, 089h, 046h, 0fah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x14a5
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 056h, 003h, 083h, 0c4h, 008h ; 0x14b3
        DB 089h, 056h, 0f4h, 089h, 046h, 0f2h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 016h, 08dh ; 0x14c1
        DB 046h, 0eah, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ffh, 076h, 0f4h ; 0x14cf | st3@ (11,0x2882) park @0x14d3
        DB 0ffh, 076h, 0f2h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0e8h ; 0x14dd | st3@ (11,0x2855) park @0x14e1
        DB 089h, 046h, 0e6h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x14eb | st3@ (11,0x2933) park @0x14f5
        DB 083h, 0c4h, 004h, 089h, 046h, 0e4h, 08bh, 046h, 0f0h, 02bh, 046h, 0ech, 003h, 046h ; 0x14f9
        DB 0e8h, 02bh, 046h, 0e4h, 029h, 046h, 0fch, 08bh, 046h, 0eeh, 02bh, 046h, 0eah, 003h ; 0x1507
        DB 046h, 0e6h, 029h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 00fh, 0a4h, 0c2h, 010h ; 0x1515
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh        ; 0x1523

SEG37C  ENDS
        END
