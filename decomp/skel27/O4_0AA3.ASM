; O4_0AA3.ASM - MAIN16.DLL ord-4 cell [0x0aa3,0x0daa) (775 B of 11791; seg 4 gid 0x1018, fn [0x0aa3,0x0d07) + tail run [0x0d07,0x0daa) - BYTE at the odd seam).
; Segment md5 1a95d09a1a9be709712cf6ca95b11539. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 18: st2 x2, st2+add x1, st3 x14, st5 x1; far-call sites 0.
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
; BYTE SEGDEF (start 0x0aa3 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG04C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG04C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 032h, 000h, 09ah ; 0x0aa3 | st2@ (57,0x01c6) park @0x0aa4
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 08bh, 076h, 00ah, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh ; 0x0ab1 | st5@ (4,0x0a4d) park @0x0abe; st2@ (4,0x0000) park @0x0abb; st3@ (1,0x4106) park @0x0ab1
        DB 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h ; 0x0abf | st3@ (55,0x0000) park @0x0ac1
        DB 07eh, 006h, 000h, 00fh, 084h, 0c6h, 002h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h ; 0x0acd
        DB 000h, 000h, 026h, 0c7h, 007h, 0c9h, 02ah, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh ; 0x0adb | st2@ (4,0x2ac1) park @0x0adb
        DB 038h, 000h, 074h, 04dh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 038h, 066h, 089h ; 0x0ae9
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch ; 0x0af7
        DB 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h ; 0x0b05 | st3@ (55,0x030b) park @0x0b09
        DB 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0d8h, 00eh, 000h, 06ah, 003h ; 0x0b13
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x0b21
        DB 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d8h, 006h, 000h, 0ebh, 000h, 0c4h, 05eh, 006h ; 0x0b2f
        DB 066h, 026h, 083h, 07fh, 03ch, 000h, 074h, 04dh, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x0b3d
        DB 047h, 03ch, 066h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 03ah, 06ah ; 0x0b4b
        DB 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0b59 | st3@ (55,0x030b) park @0x0b61
        DB 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0d8h ; 0x0b67
        DB 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 0f6h, 026h ; 0x0b75
        DB 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d8h, 016h, 000h, 0ebh ; 0x0b83
        DB 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 04dh, 0c4h, 05eh ; 0x0b91
        DB 006h, 066h, 026h, 08bh, 047h, 040h, 066h, 089h, 046h, 0f2h, 066h, 083h, 07eh, 0f2h ; 0x0b9f
        DB 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 09ah, 0ffh, 0ffh ; 0x0bad | st3@ (55,0x030b) park @0x0bb9
        DB 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h ; 0x0bbb
        DB 000h, 0c7h, 046h, 0d8h, 02eh, 000h, 06ah, 003h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x0bc9
        DB 0c4h, 05eh, 0f2h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h ; 0x0bd7
        DB 0d8h, 026h, 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 044h, 000h ; 0x0be5
        DB 074h, 04dh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 044h, 066h, 089h, 046h, 0eeh ; 0x0bf3
        DB 066h, 083h, 07eh, 0eeh, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f0h, 0ffh, 076h ; 0x0c01
        DB 0eeh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h ; 0x0c0f | st3@ (55,0x030b) park @0x0c11
        DB 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0d8h, 03eh, 000h, 06ah, 003h, 0ffh, 076h ; 0x0c1d
        DB 0f0h, 0ffh, 076h, 0eeh, 0c4h, 05eh, 0eeh, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h ; 0x0c2b
        DB 0c4h, 006h, 0c7h, 046h, 0d8h, 036h, 000h, 0ebh, 000h, 033h, 0ffh, 0e9h, 092h, 000h ; 0x0c39
        DB 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 08bh, 087h, 0a0h ; 0x0c47
        DB 000h, 026h, 08bh, 097h, 09eh, 000h, 089h, 046h, 0ech, 089h, 056h, 0eah, 066h, 083h ; 0x0c55
        DB 07eh, 0eah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 09ah ; 0x0c63
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h ; 0x0c71 | st3@ (55,0x030b) park @0x0c71
        DB 006h, 010h, 000h, 0c7h, 046h, 0d8h, 04eh, 000h, 06ah, 003h, 0ffh, 076h, 0ech, 0ffh ; 0x0c7f
        DB 076h, 0eah, 0c4h, 05eh, 0eah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h ; 0x0c8d
        DB 0c7h, 046h, 0d8h, 046h, 000h, 0ebh, 000h, 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh ; 0x0c9b
        DB 006h, 003h, 0d8h, 026h, 08bh, 087h, 0b6h, 000h, 026h, 00bh, 087h, 0b8h, 000h, 074h ; 0x0ca9
        DB 020h, 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh, 0b7h ; 0x0cb7
        DB 0b8h, 000h, 026h, 0ffh, 0b7h, 0b6h, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh ; 0x0cc5
        DB 064h, 003h, 083h, 0c4h, 004h, 047h, 083h, 0ffh, 004h, 00fh, 08ch, 067h, 0ffh, 0c4h ; 0x0cd3
        DB 05eh, 006h, 026h, 0ffh, 0b7h, 0c8h, 000h, 026h, 0ffh, 0b7h, 0c6h, 000h, 0c4h, 01eh ; 0x0ce1
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 064h, 003h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h ; 0x0cef
        DB 0ffh, 0b7h, 0cch, 000h, 026h, 0ffh, 0b7h, 0cah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x0cfd
        DB 0ffh, 09fh, 064h, 003h, 083h, 0c4h, 004h, 06ah, 002h, 08bh, 046h, 006h, 005h, 0ceh ; 0x0d0b
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah ; 0x0d19 | st3@ (27,0x1706) park @0x0d1f
        DB 002h, 08bh, 046h, 006h, 005h, 073h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x0d27 | st3@ (27,0x1706) park @0x0d33
        DB 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 048h, 000h, 0ffh ; 0x0d35
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh ; 0x0d43 | st3@ (27,0x1706) park @0x0d47
        DB 046h, 006h, 005h, 027h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0d51 | st3@ (12,0x1d01) park @0x0d5b
        DB 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h ; 0x0d5f
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h ; 0x0d6d | st3@ (12,0x1d01) park @0x0d6f
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h ; 0x0d7b | st3@ (48,0x1cd0) park @0x0d7f
        DB 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0d89 | st3@ (1,0x3f8a) park @0x0d93
        DB 083h, 0c4h, 004h, 08bh, 046h, 0cch, 036h, 0a3h, 014h, 000h, 05fh, 05eh, 08dh, 066h ; 0x0d97
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                    ; 0x0da5

SEG04C  ENDS
        END
