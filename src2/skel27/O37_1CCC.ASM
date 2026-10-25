; O37_1CCC.ASM - MAIN16.DLL ord-37 cell [0x1ccc,0x1e0f) (323 B of 8463; seg 37 gid 0x1120, fn [0x1ccc,0x1dde) + fn [0x1dde,0x1e0f)).
; Segment md5 6adcd4586f0a2a24b5253ec25410c987. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 8: st2 x2, st3 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG37C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG37C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1ccc even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG37C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG37C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h, 09ah ; 0x1ccc | st2@ (57,0x26f0) park @0x1ccd
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 08bh, 07eh, 00ah, 057h, 0ffh, 076h, 008h, 0ffh ; 0x1cda | st3@ (1,0x4106) park @0x1cda
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 033h, 0f6h, 0ebh, 034h ; 0x1ce8 | st3@ (48,0x1d80) park @0x1ceb
        DB 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0f6h, 066h, 0ffh, 076h, 0f6h, 08bh, 046h ; 0x1cf6
        DB 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1d04 | st3@ (24,0x0ec1) park @0x1d0d
        DB 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 057h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x1d12
        DB 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 046h, 066h, 00fh, 0bfh, 0c6h ; 0x1d20 | st3@ (11,0x1fa7) park @0x1d22
        DB 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 01ch, 072h, 0beh, 0c4h, 05eh, 006h, 026h ; 0x1d2e
        DB 08bh, 047h, 014h, 03dh, 001h, 000h, 074h, 00dh, 03dh, 002h, 000h, 074h, 008h, 03dh ; 0x1d3c
        DB 003h, 000h, 074h, 04eh, 0e9h, 082h, 000h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 014h ; 0x1d4a
        DB 003h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 0ffh, 076h, 008h ; 0x1d58
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 00ch, 0eeh, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h ; 0x1d66
        DB 083h, 07fh, 016h, 003h, 075h, 020h, 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1d74
        DB 00eh, 0e8h, 066h, 0eeh, 083h, 0c4h, 006h, 06ah, 0f0h, 06ah, 0c5h, 0ffh, 076h, 008h ; 0x1d82
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 09dh, 0eeh, 083h, 0c4h, 008h, 0ebh, 039h, 0c4h, 05eh ; 0x1d90
        DB 006h, 026h, 083h, 07fh, 014h, 003h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h ; 0x1d9e
        DB 0c0h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c1h, 0edh, 083h, 0c4h ; 0x1dac
        DB 006h, 06ah, 010h, 06ah, 03bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 06bh ; 0x1dba
        DB 0eeh, 083h, 0c4h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ebh, 002h, 0ebh, 000h, 05fh ; 0x1dc8 | st3@ (21,0x060a) park @0x1dcd
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x1dd6 | st2@ (57,0x26f0) park @0x1ddf
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 006h ; 0x1de4 | st3@ (1,0x4106) park @0x1deb
        DB 066h, 06ah, 000h, 0ffh, 036h, 086h, 050h, 0ffh, 036h, 084h, 050h, 0c4h, 01eh, 084h ; 0x1df2
        DB 050h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 014h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh ; 0x1e00
        DB 0cbh                                            ; 0x1e0e

SEG37C  ENDS
        END
