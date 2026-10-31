; O14_1E5D.ASM - MAIN16.DLL ord-14 cell [0x1e5d,0x1f11) (180 B of 7953; seg 14 gid 0x1068, fn [0x1e5d,0x1e86) + fn [0x1e86,0x1eb3) + fn [0x1eb3,0x1edc) + fn [0x1edc,0x1f11) - BYTE at the odd seam, segment total 7953 odd).
; Segment md5 54c773c0c859156a9d09401837326f38. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 12: st2 x4, st3 x8; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG14C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1e5d ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG14C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG14C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1e5d | st3@ (1,0x4106) park @0x1e6a; st2@ (57,0x07b6) park @0x1e5e
        DB 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1e6b
        DB 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x1e79 | st3@ (5,0x0c72) park @0x1e7b
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x1e87 | st3@ (1,0x4106) park @0x1e93; st2@ (57,0x07b6) park @0x1e87
        DB 000h, 000h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x1e95
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 01fh, 05dh ; 0x1ea3 | st3@ (5,0x0cd2) park @0x1ea8
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1eb1 | st2@ (57,0x07b6) park @0x1eb4
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x1ebf | st3@ (1,0x4106) park @0x1ec0
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh ; 0x1ecd | st3@ (5,0x0d30) park @0x1ed1
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1edb | st2@ (57,0x07b6) park @0x1edd
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh ; 0x1ee9 | st3@ (1,0x4106) park @0x1eea
        DB 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh ; 0x1ef7 | st3@ (5,0x0b5b) park @0x1f03
        DB 000h, 000h, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1f05

SEG14C  ENDS
        END
