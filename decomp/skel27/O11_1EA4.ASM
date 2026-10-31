; O11_1EA4.ASM - MAIN16.DLL ord-11 cell [0x1ea4,0x2248) (932 B of 10840; seg 11 gid 0x1050, fn [0x1ea4,0x1fa7) + fn [0x1fa7,0x1fd7) + fn [0x1fd7,0x2019) + fn [0x2019,0x2056) + fn [0x2056,0x2095) + tail run [0x2095,0x2248)).
; Segment md5 a77fbb1e18e28511befce8f6fac653e1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 16: st2 x5, st3 x11; far-call sites 0.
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
; WORD SEGDEF (start 0x1ea4 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG11C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG11C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah ; 0x1ea4 | st2@ (57,0x05ea) park @0x1ea5
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 050h, 026h, 0ffh, 077h ; 0x1eb2 | st3@ (1,0x4106) park @0x1eb2
        DB 04eh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 070h, 083h, 0c4h, 004h, 0c4h, 05eh ; 0x1ec0
        DB 006h, 026h, 0ffh, 077h, 06eh, 026h, 0ffh, 077h, 06ch, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x1ece
        DB 0ffh, 05fh, 070h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 08ch, 000h ; 0x1edc
        DB 026h, 0ffh, 0b7h, 08ah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 070h, 083h ; 0x1eea
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 07dh, 026h, 0ffh, 077h, 07bh, 0c4h ; 0x1ef8
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 070h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h ; 0x1f06
        DB 0ffh, 077h, 05fh, 026h, 0ffh, 077h, 05dh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh ; 0x1f14
        DB 070h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 017h, 000h, 0ffh, 076h, 008h, 050h ; 0x1f22
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 008h, 000h ; 0x1f30 | st3@ (48,0x056e) park @0x1f31
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh ; 0x1f3e | st3@ (12,0x1e34) park @0x1f43
        DB 006h, 066h, 026h, 08bh, 087h, 095h, 000h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah ; 0x1f4c
        DB 026h, 080h, 07fh, 03dh, 000h, 074h, 02ch, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah ; 0x1f5a
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 01ah, 0c4h, 05eh, 0fah ; 0x1f68 | st3@ (12,0x0b95) park @0x1f68
        DB 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h ; 0x1f76
        DB 00ah, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 074h ; 0x1f84
        DB 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 077h, 0fdh, 083h, 0c4h, 004h ; 0x1f92
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x1fa0 | st2@ (57,0x05ea) park @0x1fa8
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h ; 0x1fae | st3@ (1,0x4106) park @0x1fb4
        DB 08bh, 087h, 0a0h, 000h, 0c4h, 05eh, 006h, 026h, 089h, 087h, 0a2h, 000h, 0c4h, 05eh ; 0x1fbc
        DB 006h, 08bh, 046h, 00ah, 026h, 089h, 087h, 0a0h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x1fca
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x1fd8 | st3@ (1,0x4106) park @0x1fe4; st2@ (57,0x05ea) park @0x1fd8
        DB 000h, 000h, 056h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1fe6 | st3@ (12,0x11df) park @0x1ff0
        DB 083h, 0c4h, 004h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h ; 0x1ff4 | st3@ (12,0x11fb) park @0x1fff
        DB 000h, 083h, 0c4h, 004h, 05ah, 03bh, 0d0h, 075h, 004h, 033h, 0f6h, 0ebh, 003h, 0beh ; 0x2002
        DB 032h, 000h, 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x2010 | st2@ (57,0x05ea) park @0x201a
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh ; 0x201e | st3@ (1,0x4106) park @0x2026
        DB 006h, 026h, 0ffh, 077h, 050h, 026h, 0ffh, 077h, 04eh, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x202c
        DB 0ffh, 05fh, 078h, 083h, 0c4h, 004h, 0bbh, 00ah, 000h, 099h, 0f7h, 0fbh, 083h, 0fah ; 0x203a
        DB 003h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x2048
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01eh, 000h, 09ah ; 0x2056 | st2@ (57,0x05ea) park @0x2057
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 095h, 000h, 000h ; 0x2064 | st3@ (1,0x4106) park @0x2064
        DB 074h, 01ah, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 095h, 000h, 026h, 083h, 07fh, 017h ; 0x2072
        DB 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 074h, 007h ; 0x2080
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 06ah, 001h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x208e
        DB 0b7h, 097h, 000h, 026h, 0ffh, 0b7h, 095h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x209c
        DB 00eh, 0e8h, 04fh, 0fdh, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 09dh ; 0x20aa
        DB 000h, 000h, 074h, 040h, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh, 000h, 005h, 003h ; 0x20b8
        DB 000h, 089h, 046h, 0fch, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 046h, 089h ; 0x20c6
        DB 046h, 0fah, 089h, 056h, 0f8h, 0ffh, 076h, 0fch, 0c4h, 05eh, 0f8h, 026h, 0ffh, 077h ; 0x20d4
        DB 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 00ch, 083h ; 0x20e2
        DB 0c4h, 006h, 0c4h, 05eh, 0f8h, 026h, 0c6h, 047h, 00eh, 000h, 0ebh, 01eh, 0c4h, 05eh ; 0x20f0
        DB 006h, 026h, 08bh, 087h, 09bh, 000h, 005h, 003h, 000h, 050h, 08bh, 046h, 006h, 005h ; 0x20fe
        DB 046h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x210c | st3@ (12,0x1f9c) park @0x2113
        DB 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh, 000h, 005h, 004h, 000h, 089h, 046h, 0f6h ; 0x211a
        DB 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 064h, 089h, 046h, 0f4h, 089h, 056h ; 0x2128
        DB 0f2h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 0f2h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h ; 0x2136
        DB 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 00ch, 083h, 0c4h, 006h, 0c4h, 05eh ; 0x2144
        DB 0f2h, 026h, 0c6h, 047h, 00eh, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh, 000h ; 0x2152
        DB 005h, 005h, 000h, 089h, 046h, 0f0h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h ; 0x2160
        DB 055h, 089h, 046h, 0eeh, 089h, 056h, 0ech, 0ffh, 076h, 0f0h, 0c4h, 05eh, 0ech, 026h ; 0x216e
        DB 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh ; 0x217c
        DB 00ch, 083h, 0c4h, 006h, 0c4h, 05eh, 0ech, 026h, 0c6h, 047h, 00eh, 000h, 0c4h, 05eh ; 0x218a
        DB 006h, 026h, 08bh, 087h, 09bh, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 095h, 000h ; 0x2198
        DB 026h, 0c4h, 05fh, 055h, 026h, 003h, 047h, 022h, 005h, 00ah, 000h, 089h, 046h, 0eah ; 0x21a6
        DB 08bh, 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h, 082h, 000h, 089h, 046h, 0e8h, 089h ; 0x21b4
        DB 056h, 0e6h, 0ffh, 076h, 0eah, 0c4h, 05eh, 0e6h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh ; 0x21c2
        DB 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 00ch, 083h, 0c4h, 006h, 0c4h ; 0x21d0
        DB 05eh, 0e6h, 026h, 0c6h, 047h, 00eh, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh ; 0x21de
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 095h, 000h, 026h, 0c4h, 05fh, 055h, 026h ; 0x21ec
        DB 08bh, 057h, 020h, 06bh, 0d2h, 005h, 003h, 0c2h, 005h, 01eh, 000h, 089h, 046h, 0e4h ; 0x21fa
        DB 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 073h, 089h, 046h, 0e2h, 089h, 056h ; 0x2208
        DB 0e0h, 0ffh, 076h, 0e4h, 0c4h, 05eh, 0e0h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h ; 0x2216
        DB 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 00ch, 083h, 0c4h, 006h, 0c4h, 05eh ; 0x2224
        DB 0e0h, 026h, 0c6h, 047h, 00eh, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0a4h, 000h ; 0x2232
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh  ; 0x2240

SEG11C  ENDS
        END
