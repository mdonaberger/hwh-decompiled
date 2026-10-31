; O12_07A4.ASM - MAIN16.DLL ord-12 cell [0x07a4,0x0a2e) (650 B of 8139; seg 12 gid 0x1058, fn [0x07a4,0x07c7) + fn [0x07c7,0x07e7) + fn [0x07e7,0x0874) + fn [0x0874,0x08ad) + fn [0x08ad,0x08e6) + fn [0x08e6,0x091f) + fn [0x091f,0x0942) + fn [0x0942,0x09b8) + fn [0x09b8,0x0a2e)).
; Segment md5 cb71a503d44326a33c103b3e897d52cc. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 26: st2 x9, st3 x17; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG12C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG12C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x07a4 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG12C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG12C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x07a4 | st3@ (1,0x4106) park @0x07b1; st2@ (57,0x0620) park @0x07a5
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 043h, 026h, 08bh, 047h, 041h ; 0x07b2
        DB 005h, 040h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x07c0 | st2@ (57,0x0620) park @0x07c8
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h ; 0x07ce | st3@ (1,0x4106) park @0x07d4
        DB 08bh, 057h, 04fh, 026h, 08bh, 047h, 04dh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x07dc | st2@ (57,0x0620) park @0x07e8
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h, 09ah, 0ffh, 0ffh, 000h ; 0x07ea | st3@ (1,0x4106) park @0x07f5
        DB 000h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 066h, 026h ; 0x07f8
        DB 08bh, 047h, 008h, 066h, 089h, 046h, 0f6h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h ; 0x0806
        DB 05eh, 006h, 026h, 0ffh, 077h, 023h, 026h, 0ffh, 077h, 021h, 09ah, 0ffh, 0ffh, 000h ; 0x0814 | st3@ (1,0x0ef4) park @0x081f
        DB 000h, 083h, 0c4h, 008h, 00bh, 0c0h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h ; 0x0822
        DB 0c0h, 00ah, 0c0h, 074h, 038h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0f2h, 0c4h ; 0x0830
        DB 05eh, 0f2h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 08bh, 046h, 006h, 005h ; 0x083e
        DB 019h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x084c | st3@ (34,0x10a6) park @0x0853
        DB 066h, 06ah, 000h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh ; 0x085a | st3@ (42,0x391e) park @0x0866
        DB 000h, 000h, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x0868 | st2@ (57,0x0620) park @0x0875
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x0876 | st3@ (1,0x4106) park @0x0881
        DB 000h, 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 02bh, 0c4h, 05eh, 006h ; 0x0884
        DB 026h, 0ffh, 077h, 02bh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 0c4h, 05eh ; 0x0892 | st3@ (33,0x0af5) park @0x0897
        DB 006h, 026h, 089h, 057h, 047h, 026h, 089h, 047h, 045h, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x08a0
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x08ae | st3@ (1,0x4106) park @0x08ba; st2@ (57,0x0620) park @0x08ae
        DB 000h, 000h, 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 02dh, 0c4h, 05eh ; 0x08bc
        DB 006h, 026h, 0ffh, 077h, 02dh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 0c4h ; 0x08ca | st3@ (18,0x1d63) park @0x08d0
        DB 05eh, 006h, 026h, 089h, 057h, 04bh, 026h, 089h, 047h, 049h, 01fh, 05dh, 04dh, 0cbh ; 0x08d8
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x08e6 | st3@ (1,0x4106) park @0x08f3; st2@ (57,0x0620) park @0x08e7
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 02fh, 0c4h ; 0x08f4
        DB 05eh, 006h, 026h, 0ffh, 077h, 02fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h ; 0x0902 | st3@ (49,0x0f9c) park @0x0909
        DB 0c4h, 05eh, 006h, 026h, 089h, 057h, 04fh, 026h, 089h, 047h, 04dh, 01fh, 05dh, 04dh ; 0x0910
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x091e | st2@ (57,0x0620) park @0x0920
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 035h, 0c4h, 05eh, 006h ; 0x092c | st3@ (1,0x4106) park @0x092c
        DB 026h, 089h, 047h, 037h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x093a | st2@ (57,0x0620) park @0x0943
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh ; 0x0948 | st3@ (1,0x4106) park @0x0950
        DB 006h, 026h, 0c4h, 05fh, 041h, 026h, 08bh, 047h, 02eh, 0c4h, 05eh, 006h, 026h, 089h ; 0x0956
        DB 047h, 033h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 017h, 000h, 074h, 035h, 0c4h, 05eh ; 0x0964
        DB 006h, 066h, 026h, 00fh, 0bfh, 047h, 033h, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h ; 0x0972
        DB 0fah, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 041h, 005h, 050h, 000h, 026h, 0ffh, 077h ; 0x0980
        DB 043h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h ; 0x098e | st3@ (24,0x0ec1) park @0x0991
        DB 089h, 057h, 057h, 026h, 089h, 047h, 055h, 0ebh, 00ch, 0c4h, 05eh, 006h, 066h, 026h ; 0x099c
        DB 0c7h, 047h, 055h, 000h, 000h, 000h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x09aa
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah ; 0x09b8 | st2@ (57,0x0620) park @0x09b9
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 041h, 026h, 08bh, 047h ; 0x09c6 | st3@ (1,0x4106) park @0x09c6
        DB 02ch, 0c4h, 05eh, 006h, 026h, 089h, 047h, 031h, 0c4h, 05eh, 006h, 026h, 083h, 07fh ; 0x09d4
        DB 017h, 000h, 074h, 035h, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 031h, 066h ; 0x09e2
        DB 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 041h ; 0x09f0
        DB 005h, 040h, 000h, 026h, 0ffh, 077h, 043h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x09fe | st3@ (24,0x0ec1) park @0x0a07
        DB 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 053h, 026h, 089h, 047h, 051h, 0ebh ; 0x0a0c
        DB 00ch, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 051h, 000h, 000h, 000h, 000h, 08dh ; 0x0a1a
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh              ; 0x0a28

SEG12C  ENDS
        END
