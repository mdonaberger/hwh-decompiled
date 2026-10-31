; O12_1834.ASM - MAIN16.DLL ord-12 cell [0x1834,0x1a8e) (602 B of 8139; seg 12 gid 0x1058, fn [0x1834,0x1916) + fn [0x1916,0x1986) + fn [0x1986,0x1a58) + fn [0x1a58,0x1a8e)).
; Segment md5 cb71a503d44326a33c103b3e897d52cc. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 19: st2 x4, st2+add x3, st3 x12; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG12C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG12C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1834 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG12C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG12C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah ; 0x1834 | st2@ (57,0x0794) park @0x1835
        DB 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 00ah, 09ah ; 0x1842 | st3@ (1,0x4106) park @0x1842
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh ; 0x1850 | st3@ (1,0x402a) park @0x1850
        DB 0c2h, 00fh, 084h, 0a0h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh ; 0x185e | st3@ (29,0x18d0) park @0x186a
        DB 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h ; 0x186c | st2@ (12,0x1c03) park @0x1878
        DB 026h, 0c7h, 007h, 00bh, 01ch, 08bh, 046h, 00ah, 089h, 046h, 0fch, 08bh, 046h, 00ch ; 0x187a
        DB 089h, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 008h, 000h, 0c4h, 05eh, 006h ; 0x1888
        DB 026h, 0c6h, 047h, 009h, 000h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0ffh, 076h, 012h ; 0x1896
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 0fah, 0c4h, 01eh, 00ch, 04fh ; 0x18a4
        DB 026h, 0ffh, 09fh, 060h, 003h, 083h, 0c4h, 00eh, 0c4h, 05eh, 006h, 026h, 089h, 057h ; 0x18b2
        DB 006h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 009h, 050h, 0c4h ; 0x18c0
        DB 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 0c4h, 01eh, 00ch, 04fh ; 0x18ce
        DB 026h, 0ffh, 09fh, 068h, 003h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 08ah, 047h ; 0x18dc
        DB 008h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 0c4h ; 0x18ea
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 06ch, 003h, 083h, 0c4h, 006h, 066h, 036h, 0ffh ; 0x18f8
        DB 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x1906
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1914 | st2@ (57,0x0794) park @0x1917
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h ; 0x1922 | st3@ (1,0x4106) park @0x1923
        DB 000h, 066h, 083h, 07eh, 006h, 000h, 074h, 049h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x1930
        DB 002h, 000h, 000h, 026h, 0c7h, 007h, 00bh, 01ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x193e | st2@ (12,0x1c03) park @0x193f
        DB 006h, 026h, 0ffh, 077h, 004h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 064h, 003h ; 0x194c
        DB 083h, 0c4h, 004h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh ; 0x195a | st3@ (29,0x191a) park @0x1966
        DB 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h ; 0x1968
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh ; 0x1976 | st3@ (1,0x3f8a) park @0x197a
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1984 | st2@ (57,0x0794) park @0x1987
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 00ah ; 0x1992 | st3@ (1,0x4106) park @0x1993
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h ; 0x19a0 | st3@ (1,0x402a) park @0x19a1
        DB 00bh, 0c2h, 00fh, 084h, 094h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x19ae | st3@ (29,0x18d0) park @0x19bb
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h ; 0x19bc | st2@ (12,0x1c03) park @0x19c9
        DB 000h, 026h, 0c7h, 007h, 00bh, 01ch, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 008h, 000h ; 0x19ca
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 009h, 000h, 0ffh, 076h, 016h, 0ffh, 076h, 014h ; 0x19d8
        DB 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0c4h ; 0x19e6
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 060h, 003h, 083h, 0c4h, 00eh, 0c4h, 05eh, 006h ; 0x19f4
        DB 026h, 089h, 057h, 006h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 026h, 08ah, 047h ; 0x1a02
        DB 009h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 0c4h ; 0x1a10
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 068h, 003h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h ; 0x1a1e
        DB 026h, 08ah, 047h, 008h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh ; 0x1a2c
        DB 077h, 004h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 06ch, 003h, 083h, 0c4h, 006h ; 0x1a3a
        DB 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh ; 0x1a48
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1a56 | st2@ (57,0x0794) park @0x1a59
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 080h, 07eh, 00ah, 000h, 074h, 00dh, 0ffh, 076h, 008h ; 0x1a64 | st3@ (1,0x4106) park @0x1a65
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ebh, 00bh, 0ffh, 076h, 008h, 0ffh ; 0x1a72 | st3@ (12,0x1ac4) park @0x1a76
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x1a80 | st3@ (12,0x1b29) park @0x1a83

SEG12C  ENDS
        END
