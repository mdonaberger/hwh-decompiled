; O11_0BCA.ASM - MAIN16.DLL ord-11 cell [0x0bca,0x0f68) (926 B of 10840; seg 11 gid 0x1050, fn [0x0bca,0x0d78) + fn [0x0d78,0x0eb8) + fn [0x0eb8,0x0f68)).
; Segment md5 a77fbb1e18e28511befce8f6fac653e1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 20: st2 x3, st2+add x3, st3 x11, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op11_ rows in any
; skel27 cell; the landed inbound demand is 47
; records from 3 LANDED sources (by-st st3 47;
; distinct target offsets 28; top 0x2855 x6, 0x2882 x6, 0x098f x5, 0x2933 x4) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O11_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; the
; SEG17C block then the SEG11C block as the wave-W4B group AFTER
; the wave-W4A group (uniform cost-rank order: ord 17 rank 39,
; then ord 11 rank 41; after the W1/W2/W3A/W3B/W3C/W3D/W3E/W4A
; groups - all between the wave-W1B block at O54_0EA8.OBJ+ and
; T50TRIO.OBJ in S27CUT-A.RSP); LINK A ONLY; SEG27A.ASM's
; SEG17C/SEG11C stub bytes retire (empty SEGDEFs retained - the
; stub-byte retirement law).  See src2/target/w4b-manifest.md for
; the full choreography, census reconciliation, and the hub
; verdicts.
; WORD SEGDEF (start 0x0bca even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG11C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG11C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h, 09ah ; 0x0bca | st2@ (57,0x05ea) park @0x0bcb
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 095h, 000h, 026h, 083h ; 0x0bd8 | st3@ (1,0x4106) park @0x0bd8
        DB 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h ; 0x0be6
        DB 00fh, 085h, 04fh, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 097h, 000h, 026h, 0ffh ; 0x0bf4
        DB 0b7h, 095h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h ; 0x0c02
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0fah, 089h, 046h, 0f8h ; 0x0c10 | st3@ (37,0x1472) park @0x0c11
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 097h, 000h, 026h, 0ffh, 0b7h, 095h, 000h, 0c4h ; 0x0c1e
        DB 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 09ah, 0ffh, 0ffh, 000h ; 0x0c2c | st3@ (37,0x152a) park @0x0c37
        DB 000h, 083h, 0c4h, 008h, 089h, 056h, 0f6h, 089h, 046h, 0f4h, 0c4h, 05eh, 00ah, 026h ; 0x0c3a
        DB 08bh, 047h, 002h, 03bh, 046h, 0fah, 07ch, 011h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h ; 0x0c48
        DB 002h, 03bh, 046h, 0f6h, 07fh, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h ; 0x0c56
        DB 046h, 0f3h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 097h, 000h, 026h, 0ffh, 0b7h, 095h ; 0x0c64
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 03ah, 046h, 0f3h, 074h, 019h ; 0x0c72 | st3@ (12,0x0b95) park @0x0c74
        DB 08ah, 046h, 0f3h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 097h, 000h, 026h, 0ffh ; 0x0c80
        DB 0b7h, 095h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0ffh, 076h, 00ch ; 0x0c8e | st3@ (12,0x1236) park @0x0c92
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0d4h, 019h ; 0x0c9c
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 095h, 000h, 066h, 089h ; 0x0caa
        DB 046h, 0eeh, 0c4h, 05eh, 0eeh, 026h, 080h, 07fh, 03dh, 000h, 074h, 02ch, 0ffh, 076h ; 0x0cb8
        DB 0f0h, 0ffh, 076h, 0eeh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h ; 0x0cc6 | st3@ (12,0x0b95) park @0x0ccb
        DB 074h, 01ah, 0c4h, 05eh, 0eeh, 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h ; 0x0cd4
        DB 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x0ce2
        DB 033h, 0c0h, 00ah, 0c0h, 074h, 035h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x0cf0
        DB 0e8h, 084h, 00ah, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 097h, 000h ; 0x0cfe
        DB 026h, 0ffh, 0b7h, 095h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h ; 0x0d0c | st3@ (12,0x0764) park @0x0d12
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 030h, 013h, 083h, 0c4h ; 0x0d1a
        DB 008h, 0ebh, 01ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0a4h, 009h ; 0x0d28
        DB 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 004h, 015h ; 0x0d36
        DB 083h, 0c4h, 004h, 08bh, 046h, 00eh, 089h, 046h, 0fch, 0ffh, 076h, 0fch, 068h, 000h ; 0x0d44 | st2@ (12,0x1dab) park @0x0d51
        DB 000h, 068h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 08ch, 000h, 026h, 0ffh ; 0x0d52 | st5@ (12,0x1dab) park @0x0d54
        DB 0b7h, 08ah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 02ch, 083h, 0c4h, 00ah ; 0x0d60
        DB 0b8h, 001h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x0d6e | st2@ (57,0x05ea) park @0x0d79
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 012h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0d7c | st3@ (1,0x4106) park @0x0d86
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 095h, 000h, 066h, 089h, 046h, 0fah, 0c4h ; 0x0d8a
        DB 05eh, 0fah, 026h, 080h, 07fh, 03dh, 000h, 074h, 02ch, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x0d98
        DB 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 01ah, 0c4h ; 0x0da6 | st3@ (12,0x0b95) park @0x0da8
        DB 05eh, 0fah, 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x0db4
        DB 033h, 0c0h, 00ah, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah ; 0x0dc2
        DB 0c0h, 00fh, 084h, 0a4h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh, 000h, 0c4h ; 0x0dd0
        DB 05eh, 006h, 026h, 0c4h, 09fh, 095h, 000h, 026h, 0c4h, 05fh, 055h, 026h, 003h, 047h ; 0x0dde
        DB 022h, 005h, 00ah, 000h, 089h, 046h, 0f8h, 08bh, 046h, 008h, 08bh, 056h, 006h, 081h ; 0x0dec
        DB 0c2h, 082h, 000h, 089h, 046h, 0f6h, 089h, 056h, 0f4h, 0ffh, 076h, 0f8h, 0c4h, 05eh ; 0x0dfa
        DB 0f4h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x0e08
        DB 0ffh, 05fh, 00ch, 083h, 0c4h, 006h, 0c4h, 05eh, 0f4h, 026h, 0c6h, 047h, 00eh, 000h ; 0x0e16
        DB 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh ; 0x0e24
        DB 095h, 000h, 026h, 0c4h, 05fh, 055h, 026h, 08bh, 057h, 020h, 06bh, 0d2h, 005h, 003h ; 0x0e32
        DB 0c2h, 005h, 01eh, 000h, 089h, 046h, 0f2h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h ; 0x0e40
        DB 0c2h, 073h, 089h, 046h, 0f0h, 089h, 056h, 0eeh, 0ffh, 076h, 0f2h, 0c4h, 05eh, 0eeh ; 0x0e4e
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x0e5c
        DB 05fh, 00ch, 083h, 0c4h, 006h, 0c4h, 05eh, 0eeh, 026h, 0c6h, 047h, 00eh, 000h, 0ebh ; 0x0e6a
        DB 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0c4h, 013h, 083h, 0c4h ; 0x0e78
        DB 004h, 08bh, 046h, 00eh, 089h, 046h, 0ech, 0ffh, 076h, 0ech, 068h, 000h, 000h, 068h ; 0x0e86 | st2@ (12,0x1dab) park @0x0e91
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 08ch, 000h, 026h, 0ffh, 0b7h, 08ah ; 0x0e94 | st5@ (12,0x1dab) park @0x0e94
        DB 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 02ch, 083h, 0c4h, 00ah, 0b8h, 001h ; 0x0ea2
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x0eb0 | st2@ (57,0x05ea) park @0x0eb9
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh ; 0x0ebe | st3@ (1,0x4106) park @0x0ec6
        DB 006h, 066h, 026h, 08bh, 087h, 095h, 000h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah ; 0x0ecc
        DB 026h, 080h, 07fh, 03dh, 000h, 074h, 02ch, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah ; 0x0eda
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 01ah, 0c4h, 05eh, 0fah ; 0x0ee8 | st3@ (12,0x0b95) park @0x0ee8
        DB 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h ; 0x0ef6
        DB 00ah, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 074h ; 0x0f04
        DB 016h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x0f12
        DB 00eh, 0e8h, 032h, 011h, 083h, 0c4h, 008h, 0ebh, 00eh, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0f20
        DB 006h, 090h, 00eh, 0e8h, 014h, 013h, 083h, 0c4h, 004h, 08bh, 046h, 00eh, 089h, 046h ; 0x0f2e
        DB 0f8h, 0ffh, 076h, 0f8h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x0f3c | st5@ (12,0x1dab) park @0x0f44; st2@ (12,0x1dab) park @0x0f41
        DB 0ffh, 0b7h, 08ch, 000h, 026h, 0ffh, 0b7h, 08ah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x0f4a
        DB 0ffh, 05fh, 02ch, 083h, 0c4h, 00ah, 0b8h, 001h, 000h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0f58
        DB 04dh, 0cbh                                      ; 0x0f66

SEG11C  ENDS
        END
