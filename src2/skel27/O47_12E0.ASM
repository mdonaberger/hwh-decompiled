; O47_12E0.ASM - MAIN16.DLL ord-47 cell [0x12e0,0x14ca) (490 B of 8698; seg 47 gid 0x1170, fn [0x12e0,0x1307) + fn [0x1307,0x132e) + fn [0x132e,0x1355) + fn [0x1355,0x13b5) + fn [0x13b5,0x1469) + fn [0x1469,0x148e) + fn [0x148e,0x14ca)).
; Segment md5 8446d580863f8479a3a6f84490b25b5d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 22: st2 x9, st3 x11, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG47C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG47C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x12e0 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

        PUBLIC  @Op47_12e0$qnv
        PUBLIC  @Op47_1307$qnv
        PUBLIC  @Op47_132e$qnv
SEG47C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG47C

@Op47_12e0$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah, 0FFh  ; 0x12e0 | 0x12e0 | st3@ (1,0x4106) park @0x12ed; st2@ (57,0x2c8c) park @0x12e1
        DB 0ffh, 000h, 000h, 06ah, 003h, 0ffh, 036h, 08eh, 02ch, 0ffh, 036h, 08ch, 02ch, 090h ; 0x12ee
        DB      00Eh, 0E8h, 0B5h, 000h, 083h, 0C4h, 006h, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x12fc
@Op47_1307$qnv:
        DB      0B8h, 0FFh, 0FFh  ; 0x1307 | 0x12fc | st2@ (57,0x2c8c) park @0x1308
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x130a | st3@ (1,0x4106) park @0x1314
        DB 06ah, 004h, 0ffh, 036h, 08eh, 02ch, 0ffh, 036h, 08ch, 02ch, 090h, 00eh, 0e8h, 08eh ; 0x1318
        DB      000h, 083h, 0C4h, 006h, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x1326
@Op47_132e$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh  ; 0x132e | 0x1326 | st2@ (57,0x2c8c) park @0x132f
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 005h, 0ffh ; 0x1334 | st3@ (1,0x4106) park @0x133b
        DB 036h, 08eh, 02ch, 0ffh, 036h, 08ch, 02ch, 090h, 00eh, 0e8h, 067h, 000h, 083h, 0c4h ; 0x1342
        DB 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1350 | st2@ (57,0x2c8c) park @0x1356
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 010h, 080h, 07eh ; 0x135e | st3@ (1,0x4106) park @0x1362
        DB 00eh, 000h, 074h, 008h, 0c4h, 05eh, 00ah, 026h, 001h, 037h, 0ebh, 006h, 0c4h, 05eh ; 0x136c
        DB 00ah, 026h, 029h, 037h, 0ffh, 05eh, 012h, 099h, 0f7h, 0feh, 0f7h, 0eeh, 0c4h, 05eh ; 0x137a
        DB 00ah, 026h, 03bh, 007h, 07dh, 00eh, 0ffh, 05eh, 012h, 099h, 0f7h, 0feh, 0f7h, 0eeh ; 0x1388
        DB 0c4h, 05eh, 00ah, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 026h, 083h, 03fh, 000h, 07dh ; 0x1396
        DB 008h, 0c4h, 05eh, 00ah, 026h, 0c7h, 007h, 000h, 000h, 0ffh, 05eh, 016h, 05eh, 01fh ; 0x13a4
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x13b2 | st2@ (57,0x2c8c) park @0x13b6
        DB 002h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 08bh, 07eh, 00ah, 057h, 0ffh ; 0x13c0 | st3@ (1,0x4106) park @0x13c3
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 060h, 004h, 083h, 0c4h, 006h, 089h ; 0x13ce
        DB 046h, 0fch, 083h, 07eh, 0fch, 0ffh, 074h, 07ch, 033h, 0f6h, 0ebh, 03fh, 08bh, 0c6h ; 0x13dc
        DB 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh, 0b7h, 0a0h, 000h, 026h ; 0x13ea
        DB 0ffh, 0b7h, 09eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h ; 0x13f8 | st3@ (13,0x05f0) park @0x13fd
        DB 074h, 01eh, 06ah, 000h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h ; 0x1406
        DB 026h, 0ffh, 0b7h, 0a0h, 000h, 026h, 0ffh, 0b7h, 09eh, 000h, 09ah, 0ffh, 0ffh, 000h ; 0x1414 | st3@ (13,0x0563) park @0x141f
        DB 000h, 083h, 0c4h, 006h, 046h, 083h, 0feh, 006h, 07ch, 0bch, 06ah, 001h, 08bh, 0c7h ; 0x1422
        DB 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh, 0b7h, 0a0h, 000h, 026h ; 0x1430
        DB 0ffh, 0b7h, 09eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0ffh, 076h ; 0x143e | st3@ (13,0x0563) park @0x1443
        DB 0fch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh ; 0x144c | st3@ (43,0x0611) park @0x1459
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x145a
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x1468 | st2@ (57,0x2c8c) park @0x146a
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 036h, 08eh, 02ch, 0ffh, 036h, 08ch, 02ch, 090h, 00eh ; 0x1476 | st3@ (1,0x4106) park @0x1476
        DB 0e8h, 007h, 000h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x1484 | st2@ (57,0x2c8c) park @0x148f
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 068h ; 0x1492 | st3@ (1,0x4106) park @0x149b
        DB 0ffh, 0ffh, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 06ah, 006h, 06ah ; 0x14a0 | st5@ (47,0x1876) park @0x14a9; st2@ (47,0x0000) park @0x14a6; st5@ (47,0x154f) park @0x14a3; st2@ (47,0x0000) park @0x14a0
        DB 000h, 08bh, 046h, 006h, 005h, 01ah, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 008h ; 0x14ae
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 092h, 0feh, 083h, 0c4h, 014h, 01fh, 05dh, 04dh, 0cbh ; 0x14bc

SEG47C  ENDS
        END
