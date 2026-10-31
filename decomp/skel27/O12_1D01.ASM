; O12_1D01.ASM - MAIN16.DLL ord-12 cell [0x1d01,0x1dab) (170 B of 8139; seg 12 gid 0x1058, fn [0x1d01,0x1d70) + fn [0x1d70,0x1dab) - BYTE at the odd seam).
; Segment md5 cb71a503d44326a33c103b3e897d52cc. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 7: st2 x2, st2+add x1, st3 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG12C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG12C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1d01 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG12C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG12C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1d01 | st3@ (1,0x4106) park @0x1d0e; st2@ (57,0x0794) park @0x1d02
        DB 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h ; 0x1d0f
        DB 083h, 07eh, 006h, 000h, 074h, 048h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h ; 0x1d1d | st2@ (12,0x1fbb) park @0x1d2a
        DB 000h, 026h, 0c7h, 007h, 0c3h, 01fh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h ; 0x1d2b
        DB 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 004h ; 0x1d39
        DB 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1d47 | st3@ (22,0x0a80) park @0x1d50
        DB 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1d55
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x1d63 | st3@ (1,0x3f8a) park @0x1d64
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh ; 0x1d71 | st3@ (1,0x4106) park @0x1d7e; st2@ (57,0x0794) park @0x1d71
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h ; 0x1d7f
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 088h, 000h, 083h, 0c4h, 004h, 089h, 056h ; 0x1d8d
        DB 0fch, 089h, 046h, 0fah, 08ch, 0d2h, 08dh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh ; 0x1d9b
        DB 04dh, 0cbh                                      ; 0x1da9

SEG12C  ENDS
        END
