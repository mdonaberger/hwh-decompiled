; O11_0F68.ASM - MAIN16.DLL ord-11 cell [0x0f68,0x121b) (691 B of 10840; seg 11 gid 0x1050, fn [0x0f68,0x1127) + fn [0x1127,0x121b)).
; Segment md5 a77fbb1e18e28511befce8f6fac653e1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 10: st2 x2, st2+add x2, st3 x4, st5 x2; far-call sites 0.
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
; WORD SEGDEF (start 0x0f68 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG11C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG11C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h, 09ah ; 0x0f68 | st2@ (57,0x05ea) park @0x0f69
        DB 0ffh, 0ffh, 000h, 000h, 056h, 033h, 0f6h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 09dh ; 0x0f76 | st3@ (1,0x4106) park @0x0f76
        DB 000h, 000h, 00fh, 085h, 093h, 001h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 095h ; 0x0f84
        DB 000h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 03dh, 000h, 074h ; 0x0f92
        DB 02ch, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0fa0 | st3@ (12,0x0b95) park @0x0fa8
        DB 004h, 00ah, 0c0h, 074h, 01ah, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 017h, 000h, 075h ; 0x0fae
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 005h, 0b8h, 001h ; 0x0fbc
        DB 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 074h, 01dh, 06ah, 001h, 0c4h, 05eh, 006h ; 0x0fca
        DB 026h, 0ffh, 0b7h, 097h, 000h, 026h, 0ffh, 0b7h, 095h, 000h, 0ffh, 076h, 008h, 0ffh ; 0x0fd8
        DB 076h, 006h, 090h, 00eh, 0e8h, 010h, 00eh, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 066h ; 0x0fe6
        DB 026h, 08bh, 087h, 095h, 000h, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 080h ; 0x0ff4
        DB 07fh, 03dh, 000h, 074h, 02ch, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh ; 0x1002 | st3@ (12,0x0b95) park @0x100e
        DB 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 01ah, 0c4h, 05eh, 0f6h, 026h, 083h ; 0x1010
        DB 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h ; 0x101e
        DB 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 074h, 04fh, 080h ; 0x102c
        DB 07eh, 00ch, 000h, 074h, 049h, 0c4h, 05eh, 006h, 026h, 083h, 0bfh, 0a0h, 000h, 003h ; 0x103a
        DB 074h, 03eh, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh, 000h, 005h, 003h, 000h, 089h ; 0x1048
        DB 046h, 0f4h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 046h, 089h, 046h, 0f2h ; 0x1056
        DB 089h, 056h, 0f0h, 0ffh, 076h, 0f4h, 0c4h, 05eh, 0f0h, 026h, 0ffh, 077h, 00ah, 026h ; 0x1064
        DB 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 00ch, 083h, 0c4h, 006h ; 0x1072
        DB 0c4h, 05eh, 0f0h, 026h, 0c6h, 047h, 00eh, 000h, 0c4h, 05eh, 006h, 08ah, 046h, 00ch ; 0x1080
        DB 026h, 088h, 087h, 09dh, 000h, 08bh, 046h, 00ah, 089h, 046h, 0eeh, 0ffh, 076h, 0eeh ; 0x108e
        DB 068h, 000h, 000h, 068h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 050h, 026h ; 0x109c | st5@ (12,0x1dab) park @0x10a0; st2@ (12,0x1dab) park @0x109d
        DB 0ffh, 077h, 04eh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 02ch, 083h, 0c4h, 00ah ; 0x10aa
        DB 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 05fh, 026h, 0ffh, 077h, 05dh, 0c4h ; 0x10b8
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 006h, 06ah, 000h, 0c4h, 05eh ; 0x10c6
        DB 006h, 026h, 0ffh, 077h, 06eh, 026h, 0ffh, 077h, 06ch, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x10d4
        DB 0ffh, 05fh, 024h, 083h, 0c4h, 006h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x10e2
        DB 07dh, 026h, 0ffh, 077h, 07bh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 024h, 083h ; 0x10f0
        DB 0c4h, 006h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 08ch, 000h, 026h, 0ffh ; 0x10fe
        DB 0b7h, 08ah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 006h ; 0x110c
        DB 0beh, 001h, 000h, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x111a
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h, 09ah, 0ffh ; 0x1128 | st3@ (1,0x4106) park @0x1135; st2@ (57,0x05ea) park @0x1128
        DB 0ffh, 000h, 000h, 056h, 033h, 0f6h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 09dh, 000h ; 0x1136
        DB 000h, 00fh, 084h, 0c8h, 000h, 080h, 07eh, 00ch, 000h, 074h, 02fh, 08bh, 046h, 008h ; 0x1144
        DB 08bh, 056h, 006h, 083h, 0c2h, 046h, 089h, 046h, 0fch, 089h, 056h, 0fah, 06ah, 001h ; 0x1152
        DB 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch ; 0x1160
        DB 04fh, 026h, 0ffh, 05fh, 00ch, 083h, 0c4h, 006h, 0c4h, 05eh, 0fah, 026h, 0c6h, 047h ; 0x116e
        DB 00eh, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 09dh, 000h, 000h, 08bh, 046h, 00ah ; 0x117c
        DB 089h, 046h, 0f8h, 0ffh, 076h, 0f8h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 0c4h, 05eh ; 0x118a | st5@ (12,0x1dab) park @0x1194; st2@ (12,0x1dab) park @0x1191
        DB 006h, 026h, 0ffh, 077h, 050h, 026h, 0ffh, 077h, 04eh, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x1198
        DB 0ffh, 05fh, 02ch, 083h, 0c4h, 00ah, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x11a6
        DB 05fh, 026h, 0ffh, 077h, 05dh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 024h, 083h ; 0x11b4
        DB 0c4h, 006h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 06eh, 026h, 0ffh, 077h ; 0x11c2
        DB 06ch, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 006h, 06ah, 000h ; 0x11d0
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 07dh, 026h, 0ffh, 077h, 07bh, 0c4h, 01eh, 00ch ; 0x11de
        DB 04fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 006h, 06ah, 000h, 0c4h, 05eh, 006h, 026h ; 0x11ec
        DB 0ffh, 0b7h, 08ch, 000h, 026h, 0ffh, 0b7h, 08ah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x11fa
        DB 0ffh, 05fh, 024h, 083h, 0c4h, 006h, 0beh, 001h, 000h, 08bh, 0c6h, 05eh, 08dh, 066h ; 0x1208
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                    ; 0x1216

SEG11C  ENDS
        END
