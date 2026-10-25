; O4_16B2.ASM - MAIN16.DLL ord-4 cell [0x16b2,0x187e) (460 B of 11791; seg 4 gid 0x1018, fn [0x16b2,0x177a) + fn [0x177a,0x17bc) + fn [0x17bc,0x187e)).
; Segment md5 1a95d09a1a9be709712cf6ca95b11539. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 18: st2 x3, st3 x15; far-call sites 0.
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
; WORD SEGDEF (start 0x16b2 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG04C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG04C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h, 09ah ; 0x16b2 | st2@ (57,0x01c6) park @0x16b3
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh ; 0x16c0 | st3@ (18,0x1e42) park @0x16cd; st3@ (1,0x4106) park @0x16c0
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x16ce | st3@ (34,0x1595) park @0x16d7
        DB 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x16dc
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 0f8h, 0c6h, 046h, 0f9h, 001h ; 0x16ea | st3@ (1,0x0f52) park @0x16eb
        DB 033h, 0f6h, 0ebh, 039h, 0c4h, 05eh, 0fah, 003h, 0deh, 026h, 08ah, 007h, 098h, 03dh ; 0x16f8
        DB 020h, 000h, 075h, 006h, 0c6h, 046h, 0f9h, 001h, 0ebh, 024h, 080h, 07eh, 0f9h, 000h ; 0x1706
        DB 074h, 01eh, 0c4h, 05eh, 0fah, 003h, 0deh, 026h, 08ah, 007h, 098h, 050h, 09ah, 0ffh ; 0x1714 | st3@ (1,0x3212) park @0x1721
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 0c4h, 05eh, 0fah, 003h, 0deh, 026h, 088h, 007h ; 0x1722
        DB 0c6h, 046h, 0f9h, 000h, 046h, 03bh, 0f7h, 07ch, 0c3h, 066h, 06ah, 000h, 066h, 06ah ; 0x1730
        DB 000h, 066h, 06ah, 000h, 066h, 06ah, 0ffh, 066h, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh ; 0x173e
        DB 076h, 0fah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h, 09ah ; 0x174c
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah ; 0x175a | st3@ (2,0x0d71) park @0x175a
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh ; 0x1768 | st3@ (1,0x3f8a) park @0x1768
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1776 | st2@ (57,0x01c6) park @0x177b
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 033h, 0f6h, 0ffh, 076h, 00ah, 0c4h ; 0x1784 | st3@ (1,0x4106) park @0x1787
        DB 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h ; 0x1792 | st3@ (40,0x0cad) park @0x179d
        DB 000h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x17a0
        DB 07bh, 0f7h, 083h, 0c4h, 00ah, 003h, 0f0h, 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x17ae
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h, 09ah ; 0x17bc | st2@ (57,0x01c6) park @0x17bd
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 08bh, 046h, 00ah, 005h, 00eh, 000h, 0ffh, 076h ; 0x17ca | st3@ (1,0x4106) park @0x17ca
        DB 00ch, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h ; 0x17d8 | st3@ (34,0x1595) park @0x17db
        DB 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x17e6 | st3@ (1,0x0f52) park @0x17ef
        DB 0c4h, 004h, 08bh, 0f8h, 0c6h, 046h, 0f9h, 001h, 033h, 0f6h, 0ebh, 039h, 0c4h, 05eh ; 0x17f4
        DB 0fah, 003h, 0deh, 026h, 08ah, 007h, 098h, 03dh, 020h, 000h, 075h, 006h, 0c6h, 046h ; 0x1802
        DB 0f9h, 001h, 0ebh, 024h, 080h, 07eh, 0f9h, 000h, 074h, 01eh, 0c4h, 05eh, 0fah, 003h ; 0x1810
        DB 0deh, 026h, 08ah, 007h, 098h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h ; 0x181e | st3@ (1,0x3212) park @0x1825
        DB 0c4h, 05eh, 0fah, 003h, 0deh, 026h, 088h, 007h, 0c6h, 046h, 0f9h, 000h, 046h, 03bh ; 0x182c
        DB 0f7h, 07ch, 0c3h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah ; 0x183a
        DB 0ffh, 066h, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 006h, 026h ; 0x1848
        DB 0ffh, 077h, 03eh, 026h, 0ffh, 077h, 03ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1856 | st3@ (2,0x0d71) park @0x185e
        DB 01ch, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1864 | st3@ (1,0x3f8a) park @0x186c
        DB 004h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1872

SEG04C  ENDS
        END
