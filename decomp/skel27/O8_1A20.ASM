; O8_1A20.ASM - MAIN16.DLL ord-8 cell [0x1a20,0x1c0e) (494 B of 9192; seg 8 gid 0x1038, fn [0x1bf3,0x1c0e) + head run [0x1a20,0x1bf3)).
; Segment md5 3e49b65f8d6b0e534a71e5f2c45879f4. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 20: st2 x1, st3 x19; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op8_ rows in any
; skel27 cell; the landed inbound demand is 197
; records from 27 LANDED sources (by-st st2 87 / st3 68 / st5 42;
; distinct target offsets 47; top 0x1a05 x50, 0x1bf3 x34, 0x19d1 x26, 0x1bbf x18) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O8_ cells take the provider PUBLICs at that round).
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
; WORD SEGDEF (start 0x1a20 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.
; MINTS 002-s2bconv (fn=0, data=2, record-demand asserted; probe s2b boot-3 EMITTABLE):
;   @Op8_1bbf$qnv@0x1bbf, @Op8_1bf3$qnv@0x1bf3

        .286

        PUBLIC  @Op8_1a52$qnv, _O8_1a52
SEG08C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG08C

        PUBLIC  @Op8_1bbf$qnv, @Op8_1bf3$qnv, _O8_1bf3, _O8_1bbf

        DB 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 053h, 063h, 065h, 06eh ; 0x1a20 | st3@ (8,0x2075) park @0x1a26
        DB 065h, 054h, 06fh, 06bh, 065h, 06eh, 020h, 02ah, 000h, 004h, 000h, 090h, 020h, 00ah ; 0x1a2e
        DB 000h, 0ffh, 0ffh, 000h, 000h, 043h, 068h, 061h, 072h, 061h, 063h, 074h, 065h, 072h ; 0x1a3c | st3@ (8,0x202b) park @0x1a3d
        DB      054h, 06Fh, 06Bh, 065h, 06Eh, 020h, 02Ah, 000h  ; 0x1a4a | 0x1a4a
@Op8_1a52$qnv:
_O8_1a52:
        DB      004h, 000h, 090h, 020h, 00Ah, 000h  ; 0x1a52
        DB 0ffh, 0ffh, 000h, 000h, 054h, 069h, 074h, 06ch, 065h, 054h, 06fh, 06bh, 065h, 06eh ; 0x1a58 | st3@ (8,0x1fdf) park @0x1a58
        DB 020h, 02ah, 000h, 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 041h ; 0x1a66 | st3@ (8,0x1f99) park @0x1a6f
        DB 063h, 074h, 069h, 06fh, 06eh, 054h, 06fh, 06bh, 065h, 06eh, 020h, 02ah, 000h, 004h ; 0x1a74
        DB 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 04dh, 06fh, 06fh, 064h, 054h ; 0x1a82 | st3@ (8,0x1f55) park @0x1a87
        DB 06fh, 06bh, 065h, 06eh, 020h, 02ah, 000h, 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh ; 0x1a90 | st3@ (8,0x1f11) park @0x1a9d
        DB 0ffh, 000h, 000h, 04dh, 06fh, 076h, 065h, 054h, 06fh, 06bh, 065h, 06eh, 020h, 02ah ; 0x1a9e
        DB 000h, 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 050h, 06fh, 073h ; 0x1aac | st3@ (8,0x1ecd) park @0x1ab3
        DB 065h, 054h, 06fh, 06bh, 065h, 06eh, 020h, 02ah, 000h, 004h, 000h, 090h, 020h, 00ah ; 0x1aba
        DB 000h, 0ffh, 0ffh, 000h, 000h, 046h, 06ch, 069h, 070h, 054h, 06fh, 06bh, 065h, 06eh ; 0x1ac8 | st3@ (8,0x1e89) park @0x1ac9
        DB 020h, 02ah, 000h, 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 053h ; 0x1ad6 | st3@ (8,0x1e3f) park @0x1adf
        DB 046h, 058h, 054h, 06fh, 06bh, 065h, 06eh, 020h, 02ah, 000h, 004h, 000h, 090h, 020h ; 0x1ae4
        DB 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 045h, 06eh, 074h, 065h, 072h, 054h, 06fh, 06bh ; 0x1af2 | st3@ (8,0x1df9) park @0x1af4
        DB 065h, 06eh, 020h, 02ah, 000h, 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h ; 0x1b00 | st3@ (8,0x1db5) park @0x1b0b
        DB 000h, 045h, 078h, 069h, 074h, 054h, 06fh, 06bh, 065h, 06eh, 020h, 02ah, 000h, 004h ; 0x1b0e
        DB 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 056h, 069h, 073h, 054h, 06fh ; 0x1b1c | st3@ (8,0x1d71) park @0x1b21
        DB 06bh, 065h, 06eh, 020h, 02ah, 000h, 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh ; 0x1b2a | st3@ (8,0x1d2b) park @0x1b36
        DB 000h, 000h, 050h, 061h, 075h, 073h, 065h, 054h, 06fh, 06bh, 065h, 06eh, 020h, 02ah ; 0x1b38
        DB 000h, 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 050h, 072h, 06fh ; 0x1b46 | st3@ (8,0x1cd5) park @0x1b4d
        DB 06eh, 06fh, 075h, 06eh, 063h, 065h, 054h, 06fh, 06bh, 065h, 06eh, 020h, 02ah, 000h ; 0x1b54
        DB 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 053h, 065h, 074h, 074h ; 0x1b62 | st3@ (8,0x1c81) park @0x1b68
        DB 069h, 06eh, 067h, 054h, 06fh, 06bh, 065h, 06eh, 020h, 02ah, 000h, 014h, 000h, 003h ; 0x1b70
        DB 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h, 000h, 03ch, 000h, 000h, 000h, 000h ; 0x1b7e
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 004h, 000h, 004h, 000h, 0ffh ; 0x1b8c | st3@ (33,0x136b) park @0x1b99
        DB 0ffh, 000h, 000h, 005h, 000h, 040h, 000h, 053h, 075h, 062h, 053h, 074h, 072h, 069h ; 0x1b9a
        DB 06eh, 067h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h ; 0x1ba8 | st3@ (4,0x2a79) park @0x1bab
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h                               ; 0x1bb6
@Op8_1bbf$qnv:
_O8_1bbf:
        DB 001h, 000h, 003h, 000h, 01ah                                                       ; 0x1bbf
        DB 000h, 0ffh, 0ffh, 005h, 000h, 024h, 000h, 030h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1bc4
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 058h, 050h, 061h, 072h, 073h, 065h, 04fh ; 0x1bd2
        DB 075h, 074h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h ; 0x1be0 | st3@ (6,0x189f) park @0x1be3
        DB 000h, 000h, 000h, 000h, 000h                                                       ; 0x1bee
@Op8_1bf3$qnv:
_O8_1bf3:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh                               ; 0x1bf3 | st2@ (57,0x04e4) park @0x1bf4
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h ; 0x1bfc | st3@ (1,0x4106) park @0x1c00
        DB 01fh, 05dh, 04dh, 0cbh                          ; 0x1c0a

SEG08C  ENDS
        END
