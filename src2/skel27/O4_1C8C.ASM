; O4_1C8C.ASM - MAIN16.DLL ord-4 cell [0x1c8c,0x1eb6) (554 B of 11791; seg 4 gid 0x1018, fn [0x1c8c,0x1cb1) + fn [0x1cb1,0x1d7f) + tail run [0x1d7f,0x1eb6)).
; Segment md5 1a95d09a1a9be709712cf6ca95b11539. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 11: st2 x2, st3 x9; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op4_ rows in any
; skel27 cell; the landed inbound demand is 1037
; records from 39 LANDED sources (by-st st3 1037;
; distinct target offsets 18; top 0x294a x587, 0x2908 x384, 0x2d35 x12, 0x2c69 x12) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O4_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; the
; SEG08C block then the SEG04C block as the wave-W4A group AFTER
; the wave-W3E group (uniform cost-rank order: ord 8 rank 42, then
; ord 4 rank 44; after the W1/W2/W3A/W3B/W3C/W3D/W3E groups - all
; between the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ in
; S27CUT-A.RSP); LINK A ONLY; SEG27A.ASM's SEG08C/SEG04C stub
; bytes retire (empty SEGDEFs retained - the stub-byte retirement
; law).  See src2/target/w4a-manifest.md for the full
; choreography, census reconciliation, and the hub verdicts.
; WORD SEGDEF (start 0x1c8c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG04C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG04C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1c8c | st3@ (1,0x4106) park @0x1c99; st2@ (57,0x01c6) park @0x1c8d
        DB 0ffh, 000h, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x1c9a
        DB 007h, 000h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x1ca8 | st2@ (57,0x01c6) park @0x1cb2
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h ; 0x1cb6 | st3@ (1,0x4106) park @0x1cbf
        DB 066h, 083h, 03eh, 050h, 04fh, 000h, 075h, 00bh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x1cc4
        DB 036h, 086h, 003h, 0ebh, 01fh, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah ; 0x1cd2
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1ce0 | st3@ (40,0x0cad) park @0x1ce0
        DB 006h, 00eh, 0e8h, 0e9h, 0f1h, 083h, 0c4h, 008h, 080h, 07eh, 00ah, 000h, 075h, 02fh ; 0x1cee
        DB 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 018h, 089h, 046h, 0fch, 089h, 056h ; 0x1cfc
        DB 0fah, 06ah, 001h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h ; 0x1d0a
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0fah ; 0x1d18
        DB 026h, 0c6h, 047h, 00eh, 000h, 080h, 07eh, 00ah, 000h, 074h, 005h, 0b8h, 0a9h, 003h ; 0x1d26
        DB 0ebh, 003h, 0b8h, 001h, 000h, 089h, 046h, 0f8h, 08bh, 046h, 008h, 08bh, 056h, 006h ; 0x1d34
        DB 083h, 0c2h, 027h, 089h, 046h, 0f6h, 089h, 056h, 0f4h, 0ffh, 076h, 0f8h, 0c4h, 05eh ; 0x1d42
        DB 0f4h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x1d50
        DB 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0f4h, 026h, 0c6h, 047h, 00eh, 000h ; 0x1d5e
        DB 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0fah, 000h, 000h, 074h, 008h, 05eh, 08dh, 066h ; 0x1d6c
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 06ah, 000h, 08bh, 046h, 006h, 005h, 048h, 000h, 0ffh ; 0x1d7a
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 000h, 08bh ; 0x1d88 | st3@ (27,0x1a68) park @0x1d8c
        DB 046h, 006h, 005h, 073h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1d96 | st3@ (27,0x1a68) park @0x1da0
        DB 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 03ah, 026h, 0ffh, 077h, 038h ; 0x1da4
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x1db2 | st3@ (2,0x0ab9) park @0x1db3
        DB 03eh, 026h, 0ffh, 077h, 03ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h ; 0x1dc0 | st3@ (2,0x0ab9) park @0x1dc6
        DB 05eh, 006h, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h, 09ah, 0ffh, 0ffh, 000h ; 0x1dce | st3@ (2,0x0ab9) park @0x1dd9
        DB 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h ; 0x1ddc
        DB 044h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 033h, 0f6h, 0ebh, 073h, 08bh ; 0x1dea | st3@ (2,0x0ab9) park @0x1dec
        DB 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 08bh, 087h, 0a0h, 000h ; 0x1df8
        DB 026h, 08bh, 097h, 09eh, 000h, 089h, 046h, 0f2h, 089h, 056h, 0f0h, 06ah, 001h, 0c4h ; 0x1e06
        DB 05eh, 0f0h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh ; 0x1e14
        DB 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0f0h, 026h, 0c6h, 047h, 00eh ; 0x1e22
        DB 000h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 08bh, 087h ; 0x1e30
        DB 0b6h, 000h, 026h, 00bh, 087h, 0b8h, 000h, 074h, 022h, 06ah, 000h, 08bh, 0c6h, 0c1h ; 0x1e3e
        DB 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh, 0b7h, 0b8h, 000h, 026h, 0ffh ; 0x1e4c
        DB 0b7h, 0b6h, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 06ch, 003h, 083h, 0c4h ; 0x1e5a
        DB 006h, 046h, 083h, 0feh, 004h, 07ch, 088h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x1e68
        DB 0b7h, 0c8h, 000h, 026h, 0ffh, 0b7h, 0c6h, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x1e76
        DB 09fh, 06ch, 003h, 083h, 0c4h, 006h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h ; 0x1e84
        DB 0cch, 000h, 026h, 0ffh, 0b7h, 0cah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh ; 0x1e92
        DB 06ch, 003h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0fah, 000h, 001h ; 0x1ea0
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh  ; 0x1eae

SEG04C  ENDS
        END
