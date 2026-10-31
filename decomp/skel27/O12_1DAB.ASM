; O12_1DAB.ASM - MAIN16.DLL ord-12 cell [0x1dab,0x1ef3) (328 B of 8139; seg 12 gid 0x1058, fn [0x1dab,0x1dfa) + fn [0x1dfa,0x1e34) + fn [0x1e34,0x1ea6) + fn [0x1ea6,0x1ef3) - BYTE at the odd seam).
; Segment md5 cb71a503d44326a33c103b3e897d52cc. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 8: st2 x4, st3 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG12C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG12C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1dab ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG12C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG12C

; MINTS T4T5Ledger16 (readout 024/025): @Op12_1dab$qnv - additive home at
; the standing row start (zero image bytes).
        PUBLIC  @Op12_1dab$qnv
@Op12_1dab$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 016h, 000h, 09ah ; 0x1dab | st2@ (57,0x0794) park @0x1dac
        DB 0ffh, 0ffh, 000h, 000h, 016h, 08dh, 046h, 0e8h, 050h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x1db9 | st3@ (1,0x4106) park @0x1db9
        DB 0ffh, 09fh, 0b0h, 002h, 083h, 0c4h, 004h, 066h, 08bh, 046h, 0eeh, 066h, 089h, 046h ; 0x1dc7
        DB 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 016h, 0ffh, 076h, 006h, 0ffh, 076h, 0fch ; 0x1dd5
        DB 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h ; 0x1de3
        DB 0c4h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x1df1 | st2@ (57,0x0794) park @0x1dfb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h ; 0x1dff | st3@ (1,0x4106) park @0x1e07
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h ; 0x1e0d
        DB 026h, 0ffh, 077h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 004h, 026h, 0c4h, 01fh ; 0x1e1b
        DB 026h, 0ffh, 05fh, 014h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x1e29 | st2@ (57,0x0794) park @0x1e35
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1e37 | st3@ (1,0x4106) park @0x1e41
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 00eh, 000h, 075h, 053h, 0c4h, 05eh, 006h, 026h ; 0x1e45
        DB 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh ; 0x1e53
        DB 070h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h ; 0x1e61
        DB 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 078h, 083h, 0c4h, 004h, 0c4h, 05eh ; 0x1e6f
        DB 006h, 026h, 089h, 047h, 00ch, 06ah, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah ; 0x1e7d
        DB 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h ; 0x1e8b
        DB 006h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 00eh, 001h, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x1e99
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x1ea7 | st3@ (1,0x4106) park @0x1eb3; st2@ (57,0x0794) park @0x1ea7
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 00eh, 000h, 074h, 02eh, 0c4h, 05eh ; 0x1eb5
        DB 006h, 026h, 0ffh, 077h, 00ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh ; 0x1ec3
        DB 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h ; 0x1ed1
        DB 05eh, 006h, 026h, 0c7h, 047h, 00ch, 001h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h ; 0x1edf
        DB 00eh, 000h, 01fh, 05dh, 04dh, 0cbh              ; 0x1eed

SEG12C  ENDS
        END
