; O4_28B9.ASM - MAIN16.DLL ord-4 cell [0x28b9,0x2e0f) (1366 B of 11791; seg 4 gid 0x1018, fn [0x28b9,0x28da) + tail run [0x28da,0x2e0f) - BYTE at the odd seam, segment total 11791 odd).
; Segment md5 1a95d09a1a9be709712cf6ca95b11539. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 55: st2 x1, st3 x54; far-call sites 0.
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
; BYTE SEGDEF (start 0x28b9 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

        PUBLIC  @Op4_2908$qnv
        PUBLIC  @Op4_294a$qnv
        PUBLIC  _O4_2908
        PUBLIC  _O4_294a
SEG04C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG04C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x28b9 | st3@ (1,0x4106) park @0x28c6; st2@ (57,0x01c6) park @0x28ba
        DB 0ffh, 000h, 000h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 0cch, 000h, 026h ; 0x28c7
        DB 0ffh, 0b7h, 0cah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 068h, 003h, 083h ; 0x28d5
        DB 0c4h, 006h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h ; 0x28e3 | st3@ (40,0x0cad) park @0x28ee
        DB 000h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x28f1
        DB      0DBh, 0E5h, 083h, 0C4h, 008h, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x28ff | 0x28ff
@Op4_2908$qnv:
_O4_2908:
        DB      010h, 000h, 003h, 000h, 026h  ; 0x2908 | 0x2908
        DB 000h, 000h, 000h, 077h, 010h, 02eh, 000h, 03ah, 000h, 000h, 000h, 000h, 000h, 000h ; 0x290d
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 004h, 000h, 004h, 000h, 0ffh, 0ffh, 000h ; 0x291b | st3@ (34,0x0f3c) park @0x2926
        DB 000h, 005h, 000h, 03eh, 000h, 053h, 074h, 072h, 069h, 06eh, 067h, 000h, 000h, 0ffh ; 0x2929 | st3@ (4,0x2a79) park @0x2936
        DB 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2937
        DB      000h, 000h, 000h, 000h, 000h  ; 0x2945
@Op4_294a$qnv:
_O4_294a:
        DB      004h, 000h, 090h, 020h, 00Ah, 000h, 0FFh, 0FFh, 000h  ; 0x294a | 0x294a | 0x2945 | st3@ (4,0x2908) park @0x2950
        DB 000h, 053h, 074h, 072h, 069h, 06eh, 067h, 020h, 02ah, 000h, 004h, 000h, 090h, 020h ; 0x2953
        DB 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 041h, 06eh, 069h, 06dh, 061h, 074h, 069h, 06fh ; 0x2961 | st3@ (4,0x2a35) park @0x2963
        DB 06eh, 020h, 02ah, 000h, 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h ; 0x296f | st3@ (4,0x29ed) park @0x2979
        DB 041h, 063h, 074h, 069h, 06fh, 06eh, 044h, 069h, 061h, 06ch, 06fh, 067h, 020h, 02ah ; 0x297d
        DB 000h, 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 044h, 069h, 061h ; 0x298b | st3@ (4,0x29a5) park @0x2992
        DB 06ch, 06fh, 067h, 04fh, 062h, 06ah, 065h, 063h, 074h, 020h, 02ah, 000h, 016h, 000h ; 0x2999
        DB 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 034h, 000h, 040h, 000h, 000h, 000h ; 0x29a7
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 002h, 000h, 002h, 000h ; 0x29b5
        DB 0ffh, 0ffh, 000h, 000h, 005h, 000h, 044h, 000h, 044h, 069h, 061h, 06ch, 06fh, 067h ; 0x29c3 | st3@ (7,0x0303) park @0x29c3
        DB 04fh, 062h, 06ah, 065h, 063h, 074h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h ; 0x29d1 | st3@ (4,0x2c69) park @0x29d9
        DB 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x29df
        DB 026h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 034h, 000h, 040h, 000h ; 0x29ed
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h ; 0x29fb
        DB 003h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 044h, 000h, 041h, 063h, 074h, 069h ; 0x2a09 | st3@ (15,0x1169) park @0x2a0b
        DB 06fh, 06eh, 044h, 069h, 061h, 06ch, 06fh, 067h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x2a17 | st3@ (4,0x29a5) park @0x2a21
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2a25
        DB 000h, 000h, 00fh, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h, 000h ; 0x2a33
        DB 03ch, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2a41
        DB 003h, 000h, 003h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 040h, 000h, 041h, 06eh ; 0x2a4f | st3@ (12,0x1d01) park @0x2a53
        DB 069h, 06dh, 061h, 074h, 069h, 06fh, 06eh, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h ; 0x2a5d | st3@ (4,0x2c21) park @0x2a65
        DB 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2a6b
        DB 008h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 034h, 000h, 040h, 000h ; 0x2a79
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h ; 0x2a87
        DB 003h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 044h, 000h, 056h, 061h, 06ch, 043h ; 0x2a95 | st3@ (51,0x0058) park @0x2a97
        DB 06fh, 06ch, 06ch, 065h, 063h, 074h, 069h, 06fh, 06eh, 000h, 0ffh, 0ffh, 000h, 000h ; 0x2aa3 | st3@ (4,0x2bdb) park @0x2aad
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2ab1
        DB 000h, 000h ; pre-split piece
; MINTS T3Ledger16 (readout 023): @Op4_2ac1$qnv - true-split at the
; additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op4_2ac1$qnv
@Op4_2ac1$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x2abf | st3@ (4,0x0aa3) park @0x2ac9; st3@ (4,0x2af1) park @0x2ac1

        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x2acd | st3@ (7,0x0977) park @0x2ad9; st3@ (7,0x08f2) park @0x2ad5; st3@ (7,0x09ff) park @0x2ad1; st3@ (4,0x1a29) park @0x2acd
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x2adb | st3@ (7,0x09dc) park @0x2ae5; st3@ (7,0x09bb) park @0x2ae1; st3@ (7,0x099a) park @0x2add
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 001h, 003h, 000h, 026h, 000h ; 0x2ae9 | st3@ (4,0x1a40) park @0x2aed; st3@ (4,0x1b1a) park @0x2ae9
        DB 000h, 000h, 077h, 010h, 02ch, 000h, 038h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2af7
        DB 000h, 000h, 000h, 000h, 000h, 000h, 022h, 000h, 022h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x2b05 | st3@ (4,0x0aa3) park @0x2b0f
        DB 005h, 000h, 03ch, 000h, 053h, 074h, 072h, 069h, 070h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x2b13 | st3@ (4,0x2b4f) park @0x2b1d
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x2b21 | st3@ (4,0x2a35) park @0x2b2d
        DB 000h, 000h, 018h, 000h, 0ffh, 0ffh, 000h, 000h, 027h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x2b2f | st3@ (4,0x2b91) park @0x2b39; st3@ (4,0x2a35) park @0x2b33
        DB 048h, 000h, 0ffh, 0ffh, 000h, 000h, 073h, 000h, 0ffh, 0ffh, 000h, 000h, 0ceh, 000h ; 0x2b3d | st3@ (4,0x2b91) park @0x2b45; st3@ (4,0x2b91) park @0x2b3f
        DB 000h, 000h, 000h, 000h, 018h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h ; 0x2b4b
        DB 02eh, 000h, 03ah, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2b59
        DB 000h, 000h, 003h, 000h, 003h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 03eh, 000h ; 0x2b67 | st3@ (48,0x1cd0) park @0x2b6d
        DB 053h, 075h, 062h, 056h, 069h, 065h, 077h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h ; 0x2b75 | st3@ (4,0x2cf1) park @0x2b7d
        DB 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2b83
        DB 02bh, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h, 000h, 03ch, 000h ; 0x2b91
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 008h, 000h ; 0x2b9f
        DB 008h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 040h, 000h, 050h, 06fh, 070h, 075h ; 0x2bad | st3@ (27,0x1706) park @0x2baf
        DB 070h, 04dh, 065h, 06eh, 075h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h ; 0x2bbb | st3@ (4,0x2c69) park @0x2bc1
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h ; 0x2bc9 | st3@ (4,0x2ca3) park @0x2bd1
        DB 000h, 000h, 000h, 000h, 008h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h ; 0x2bd7
        DB 032h, 000h, 03eh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2be5
        DB 000h, 000h, 002h, 000h, 002h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 042h, 000h ; 0x2bf3 | st3@ (7,0x1406) park @0x2bf9
        DB 043h, 06fh, 06ch, 06ch, 065h, 063h, 074h, 069h, 06fh, 06eh, 000h, 000h, 0ffh, 0ffh ; 0x2c01 | st3@ (4,0x2c69) park @0x2c0d
        DB 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2c0f
        DB 000h, 000h, 000h, 000h, 008h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h ; 0x2c1d
        DB 034h, 000h, 040h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2c2b
        DB 000h, 000h, 002h, 000h, 002h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 044h, 000h ; 0x2c39 | st3@ (22,0x0a80) park @0x2c3f
        DB 045h, 06eh, 067h, 069h, 06eh, 065h, 04fh, 062h, 06ah, 065h, 063h, 074h, 000h, 000h ; 0x2c47
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2c55 | st3@ (4,0x2c69) park @0x2c55
        DB 000h, 000h, 000h, 000h, 000h, 000h, 004h, 000h, 003h, 000h, 026h, 000h, 000h, 000h ; 0x2c63
        DB 073h, 010h, 02eh, 000h, 032h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2c71
        DB 000h, 000h, 000h, 000h, 001h, 000h, 001h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h ; 0x2c7f | st3@ (29,0x191a) park @0x2c87
        DB 036h, 000h, 04fh, 062h, 06ah, 065h, 063h, 074h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2c8d
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 010h, 000h, 003h, 000h, 026h, 000h ; 0x2c9b
        DB 000h, 000h, 077h, 010h, 03ah, 000h, 046h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2ca9
        DB 000h, 000h, 000h, 000h, 000h, 000h, 006h, 000h, 006h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x2cb7 | st3@ (28,0x0039) park @0x2cc1
        DB 005h, 000h, 04ah, 000h, 044h, 079h, 06eh, 052h, 065h, 066h, 041h, 072h, 072h, 061h ; 0x2cc5
        DB 079h, 03ch, 053h, 074h, 072h, 069h, 06eh, 067h, 03eh, 000h, 0ffh, 0ffh, 000h, 000h ; 0x2cd3 | st3@ (4,0x2d35) park @0x2cdd
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2ce1
        DB 000h, 000h, 008h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h, 000h ; 0x2cef
        DB 03ch, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2cfd
        DB 002h, 000h, 002h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 040h, 000h, 044h, 069h ; 0x2d0b | st3@ (7,0x0876) park @0x2d0f
        DB 072h, 065h, 063h, 074h, 06fh, 072h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h ; 0x2d19 | st3@ (4,0x2c69) park @0x2d21
        DB 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2d27
        DB 010h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 036h, 000h, 042h, 000h ; 0x2d35
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 005h, 000h ; 0x2d43
        DB 005h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 046h, 000h, 044h, 079h, 06eh, 052h ; 0x2d51 | st3@ (5,0x07e8) park @0x2d53
        DB 065h, 066h, 041h, 072h, 072h, 061h, 079h, 042h, 061h, 073h, 065h, 000h, 0ffh, 0ffh ; 0x2d5f | st3@ (4,0x2d7f) park @0x2d6b
        DB 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2d6d
        DB 000h, 000h, 000h, 000h, 00ch, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h ; 0x2d7b
        DB 034h, 000h, 040h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2d89
        DB 000h, 000h, 004h, 000h, 004h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 044h, 000h ; 0x2d97 | st3@ (24,0x0d78) park @0x2d9d
        DB 052h, 065h, 066h, 041h, 072h, 072h, 061h, 079h, 042h, 061h, 073h, 065h, 000h, 000h ; 0x2da5
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2db3 | st3@ (4,0x2dc7) park @0x2db3
        DB 000h, 000h, 000h, 000h, 000h, 000h, 008h, 000h, 003h, 000h, 026h, 000h, 000h, 000h ; 0x2dc1
        DB 077h, 010h, 034h, 000h, 040h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2dcf
        DB 000h, 000h, 000h, 000h, 003h, 000h, 003h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h ; 0x2ddd | st3@ (24,0x0cba) park @0x2de5
        DB 044h, 000h, 052h, 065h, 066h, 043h, 06fh, 06ch, 06ch, 065h, 063h, 074h, 069h, 06fh ; 0x2deb
        DB 06eh, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h ; 0x2df9 | st3@ (4,0x2bdb) park @0x2dfb
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x2e07

SEG04C  ENDS
        END
