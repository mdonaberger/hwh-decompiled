; O12_1EF3.ASM - MAIN16.DLL ord-12 cell [0x1ef3,0x1fcb) (216 B of 8139; seg 12 gid 0x1058, fn [0x1ef3,0x1f4f) + fn [0x1f4f,0x1f9c) + fn [0x1f9c,0x1fbb) + tail run [0x1fbb,0x1fcb) - BYTE at the odd seam, segment total 8139 odd).
; Segment md5 cb71a503d44326a33c103b3e897d52cc. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 9: st2 x3, st3 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG12C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG12C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1ef3 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG12C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG12C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1ef3 | st3@ (1,0x4106) park @0x1f00; st2@ (57,0x0794) park @0x1ef4
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 00eh, 000h, 075h, 03dh, 0c4h ; 0x1f01
        DB 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh ; 0x1f0f
        DB 026h, 0ffh, 05fh, 078h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 00ch ; 0x1f1d
        DB 06ah, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h ; 0x1f2b
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 00ch, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h ; 0x1f39
        DB 0c6h, 047h, 00eh, 001h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x1f47 | st2@ (57,0x0794) park @0x1f50
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h ; 0x1f55 | st3@ (1,0x4106) park @0x1f5c
        DB 026h, 080h, 07fh, 00eh, 000h, 074h, 02eh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch ; 0x1f63
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch ; 0x1f71
        DB 04fh, 026h, 0ffh, 05fh, 00ch, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x1f7f
        DB 00ch, 001h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 00eh, 000h, 01fh, 05dh, 04dh ; 0x1f8d
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x1f9b | st2@ (57,0x0794) park @0x1f9d
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 00ch ; 0x1fa9 | st3@ (1,0x4106) park @0x1fa9
        DB 01fh, 05dh, 04dh, 0cbh ; pre-split piece
; MINTS T3Ledger16 (readout 023): @Op12_1fbb$qnv - true-split at the
; additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op12_1fbb$qnv
@Op12_1fbb$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x1fb7
; | st3@ (12,0x1d01) park @0x1fc3; st3@ (4,0x2a35) park @0x1fbb
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h              ; 0x1fc5 | st3@ (12,0x1dfa) park @0x1fc7

SEG12C  ENDS
        END
