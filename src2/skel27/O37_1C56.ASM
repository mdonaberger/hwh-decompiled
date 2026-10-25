; O37_1C56.ASM - MAIN16.DLL ord-37 cell [0x1c56,0x1ccc) (118 B of 8463; seg 37 gid 0x1120, fn [0x1c56,0x1c81) + fn [0x1c81,0x1ccc)).
; Segment md5 6adcd4586f0a2a24b5253ec25410c987. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 4: st2 x2, st3 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG37C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG37C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1c56 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG37C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG37C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1c56 | st3@ (1,0x4106) park @0x1c63; st2@ (57,0x26f0) park @0x1c57
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 044h, 026h, 0ffh, 077h, 042h ; 0x1c64
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 070h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh ; 0x1c72
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x1c80 | st2@ (57,0x26f0) park @0x1c82
        DB 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 08bh, 0c6h, 03dh, 001h, 000h, 074h ; 0x1c8e | st3@ (1,0x4106) park @0x1c8e
        DB 00ch, 03dh, 002h, 000h, 074h, 007h, 03dh, 003h, 000h, 074h, 002h, 0ebh, 002h, 0ebh ; 0x1c9c
        DB 01ch, 083h, 0feh, 003h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h ; 0x1caa
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 006h, 0eeh, 083h, 0c4h, 006h, 0ebh ; 0x1cb8
        DB 000h, 05eh, 01fh, 05dh, 04dh, 0cbh              ; 0x1cc6

SEG37C  ENDS
        END
