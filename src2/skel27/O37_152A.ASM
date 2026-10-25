; O37_152A.ASM - MAIN16.DLL ord-37 cell [0x152a,0x1780) (598 B of 8463; seg 37 gid 0x1120, fn [0x152a,0x15dc) + fn [0x15dc,0x165f) + fn [0x165f,0x16e6) + fn [0x16e6,0x1780)).
; Segment md5 6adcd4586f0a2a24b5253ec25410c987. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 19: st2 x4, st3 x15; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG37C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG37C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x152a even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.
; MINTS 004-recw3b (fn=2, data=0, record-demand asserted):
;   @Op37_15dc$qnv@0x15dc, @Op37_165f$qnv@0x165f


        .286

SEG37C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG37C

        PUBLIC  @Op37_15dc$qnv, @Op37_165f$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01ah, 000h, 09ah ; 0x152a | st2@ (57,0x26f0) park @0x152b
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h ; 0x1538 | st3@ (1,0x4106) park @0x1538
        DB 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0f8h, 089h, 046h ; 0x1546 | st3@ (40,0x0c72) park @0x1548
        DB 0f6h, 0c4h, 05eh, 0f6h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 042h, 066h ; 0x1554
        DB 089h, 046h, 0fah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1562
        DB 006h, 090h, 00eh, 0e8h, 09eh, 002h, 083h, 0c4h, 008h, 089h, 056h, 0f4h, 089h, 046h ; 0x1570
        DB 0f2h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 016h, 08dh, 046h, 0eah, 050h, 09ah, 0ffh ; 0x157e | st3@ (11,0x2882) park @0x158b
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 09ah, 0ffh ; 0x158c | st3@ (11,0x2855) park @0x1599
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0e8h, 089h, 046h, 0e6h, 0ffh, 076h ; 0x159a
        DB 0f4h, 0ffh, 076h, 0f2h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 046h ; 0x15a8 | st3@ (11,0x2933) park @0x15ad
        DB 0e4h, 08bh, 046h, 0e8h, 003h, 046h, 0e4h, 029h, 046h, 0fch, 08bh, 046h, 0eeh, 02bh ; 0x15b6
        DB 046h, 0eah, 003h, 046h, 0e6h, 029h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 00fh ; 0x15c4
        DB 0a4h, 0c2h, 010h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                        ; 0x15d2
@Op37_15dc$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h                                                            ; 0x15dc | st2@ (57,0x26f0) park @0x15dd
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 014h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x15e0 | st3@ (1,0x4106) park @0x15ea
        DB 066h, 0a1h, 0f0h, 026h, 066h, 089h, 046h, 0fah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x15ee
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 00dh, 002h, 083h, 0c4h, 008h ; 0x15fc
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 016h, 08dh ; 0x160a
        DB 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ffh, 076h, 0f8h ; 0x1618 | st3@ (11,0x2882) park @0x161c
        DB 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0ech ; 0x1626 | st3@ (11,0x2855) park @0x162a
        DB 089h, 046h, 0eah, 08bh, 046h, 0f4h, 02bh, 046h, 0f0h, 003h, 046h, 0ech, 029h, 046h ; 0x1634
        DB 0fch, 08bh, 046h, 0f2h, 02bh, 046h, 0eeh, 003h, 046h, 0eah, 029h, 046h, 0fah, 066h ; 0x1642
        DB 08bh, 046h, 0fah, 066h, 00fh, 0a4h, 0c2h, 010h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1650
        DB 0cbh                                                                              ; 0x165e
@Op37_165f$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 014h, 000h      ; 0x165f | st2@ (57,0x26f0) park @0x1660
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0a1h, 0f4h, 026h, 066h, 089h, 046h, 0fah, 0c4h ; 0x166c | st3@ (1,0x4106) park @0x166d
        DB 05eh, 006h, 026h, 08bh, 047h, 00ch, 001h, 046h, 0fch, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x167a
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 080h, 001h, 083h, 0c4h ; 0x1688
        DB 008h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 016h ; 0x1696
        DB 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ffh, 076h ; 0x16a4 | st3@ (11,0x2882) park @0x16a9
        DB 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h ; 0x16b2 | st3@ (11,0x2855) park @0x16b7
        DB 0ech, 089h, 046h, 0eah, 08bh, 046h, 0ech, 029h, 046h, 0fch, 08bh, 046h, 0f2h, 02bh ; 0x16c0
        DB 046h, 0eeh, 003h, 046h, 0eah, 029h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 00fh ; 0x16ce
        DB 0a4h, 0c2h, 010h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x16dc | st2@ (57,0x26f0) park @0x16e7
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 016h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x16ea | st3@ (1,0x4106) park @0x16f4
        DB 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 0ffh, 076h, 00ch ; 0x16f8
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 000h, 001h ; 0x1706
        DB 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0ffh, 076h, 0f8h, 0ffh, 076h ; 0x1714
        DB 0f6h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x1722 | st3@ (11,0x2882) park @0x1729
        DB 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x1730 | st3@ (11,0x2855) park @0x1737
        DB 089h, 056h, 0ech, 089h, 046h, 0eah, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh ; 0x173e | st3@ (11,0x2933) park @0x174b
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 046h, 0e8h, 08bh, 046h, 0f4h, 02bh, 046h ; 0x174c
        DB 0f0h, 003h, 046h, 0ech, 02bh, 046h, 0e8h, 001h, 046h, 0fch, 08bh, 046h, 0f2h, 02bh ; 0x175a
        DB 046h, 0eeh, 003h, 046h, 0eah, 001h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 00fh ; 0x1768
        DB 0a4h, 0c2h, 010h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1776

SEG37C  ENDS
        END
