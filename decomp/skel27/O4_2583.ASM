; O4_2583.ASM - MAIN16.DLL ord-4 cell [0x2583,0x26db) (344 B of 11791; seg 4 gid 0x1018, fn [0x2583,0x25b2) + fn [0x269c,0x26db) + run [0x25b2,0x269c) - BYTE at the odd seam).
; Segment md5 1a95d09a1a9be709712cf6ca95b11539. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 17: st2 x3, st3 x11, st5 x3; far-call sites 0.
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
; BYTE SEGDEF (start 0x2583 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG04C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG04C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah ; 0x2583 | st2@ (57,0x01c6) park @0x2584
        DB 0ffh, 0ffh, 000h, 000h, 056h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah ; 0x2591 | st3@ (1,0x4106) park @0x2591
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 008h, 05eh, 08dh, 066h ; 0x259f | st3@ (44,0x2a1c) park @0x259f
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah ; 0x25ad
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x25bb | st3@ (40,0x0cad) park @0x25bb
        DB 083h, 07eh, 0fah, 000h, 00fh, 084h, 081h, 000h, 0c4h, 05eh, 0fah, 026h, 083h, 07fh ; 0x25c9
        DB 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h ; 0x25d7
        DB 06ch, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x25e5 | st3@ (12,0x11df) park @0x25ed
        DB 004h, 08bh, 0f0h, 0c4h, 01eh, 04ch, 04fh, 026h, 08bh, 047h, 014h, 03dh, 001h, 000h ; 0x25f3
        DB 074h, 027h, 03dh, 002h, 000h, 074h, 002h, 0ebh, 046h, 083h, 0feh, 001h, 075h, 005h ; 0x2601
        DB 0b8h, 002h, 000h, 0ebh, 003h, 0b8h, 001h, 000h, 050h, 0ffh, 036h, 052h, 04fh, 0ffh ; 0x260f
        DB 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0ebh, 028h, 083h ; 0x261d | st3@ (42,0x2dee) park @0x2621
        DB 0feh, 001h, 075h, 005h, 0b8h, 002h, 000h, 0ebh, 003h, 0b8h, 001h, 000h, 050h, 0ffh ; 0x262b
        DB 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah ; 0x2639
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0ebh, 002h, 0ebh, 000h, 05eh, 08dh, 066h ; 0x2647 | st3@ (43,0x057f) park @0x2647
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h ; 0x2655 | st3@ (4,0x2973) park @0x265a
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0f6h, 0ffh, 000h ; 0x2663 | st3@ (4,0x298c) park @0x2668
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d8h, 0ffh, 000h, 000h, 005h ; 0x2671
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x267f | st5@ (4,0x265a) park @0x268a
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x268d | st5@ (4,0x2668) park @0x269a
        DB 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h ; 0x269b | st2@ (57,0x01c6) park @0x269d
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh ; 0x26a9 | st3@ (55,0x0000) park @0x26b5; st5@ (4,0x2676) park @0x26b2; st2@ (4,0x0000) park @0x26af; st3@ (1,0x4106) park @0x26aa
        DB 000h, 000h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h ; 0x26b7 | st3@ (44,0x2a1c) park @0x26c2
        DB 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 00eh, 08bh, 046h, 0d8h, 036h, 0a3h, 014h ; 0x26c5
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh  ; 0x26d3

SEG04C  ENDS
        END
