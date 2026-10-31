; O29_0A51.ASM - MAIN16.DLL ord-29 cell [0x0a51,0x0dc5) (884 B of 6892; seg 29 gid 0x10e0, fn [0x0a51,0x0d39) + fn [0x0d39,0x0d50) + fn [0x0d50,0x0d65) + tail run [0x0d65,0x0dc5) - BYTE at the odd seam).
; Segment md5 82cf222ac3d6b440c9afd31f38195e2e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 36: st2 x3, st3 x30, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; MINT x2 (the landed-EMITTED law; the w3e ord-51 nine-mint
; precedent): the live EXTRN sweep (record-type-checked,
; exact scaffold spelling) demands:
;   @Op29_1963$qnv  x9: O23_0442, O32_0D39, O34_1BEB,
;                   O45_05E8, O52_1662, O6_1005, O7_0876,
;                   O9_0B32, TF9613C4
;   @Op29_1a6d$qnv  x18: O19_074F, O19_1603, O23_025C,
;                   O23_129C, O25_09F3, O32_1A09, O34_0F3C,
;                   O34_14FA, O38_1786, O38_1901, O5_0000,
;                   O6_0726, O6_09CB, O6_0DCB, O6_1207,
;                   T0575878, T0878D13, T0D13F6B
; All demanding rows are EMITTED CALL FAR PTR st3 records
; ((29,0x1963) / (29,0x1a6d)) from the record-parity mint
; program in wired cells.  Both offsets are census6 fn
; starts (generator-asserted).  The names bind today to
; inert retf scaffold publics; the landing MINTS the real
; offset-pinned PUBLICs and the EXT27AV trios retire at
; wiring, name-matched, ATOMIC -- duplicate-public fatal
; otherwise: EXT27AV.ASM x2 (PUBLIC/label/DB at lines
; 331-333 1a6d, 368-370 1963).  EXT27A carries the
; identical 2 trios but is LINK-B-ONLY -- stays untouched
; (the W3A law); its retirement joins any future link-B
; re-ticket round.  The demanding EMITTED rows re-resolve
; from the inert scaffold to REAL ord-29 code (consuming
; bytes untouched; only the provider side re-binds).
; WIRING (documented, NOT applied - CEO routes; lane WireW4 owns
; the wire files): TASM /ml /t; the SEG29C block then the SEG50C
; block as the wave-W4C group AFTER the wave-W4B group (uniform
; cost-rank order: ord 29 rank 24, then ord 50 rank 38; after the
; W1/W2/W3A/W3B/W3C/W3D/W3E/W4A/W4B groups - all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ in
; S27CUT-A.RSP); LINK A ONLY; SEG27B.ASM's SEG29C stub byte
; retires (empty SEGDEF retained - the stub-byte retirement law)
; and PQ0E6E.OBJ retires from the link-A RSP TAIL (its 5,011-B
; -zCSEG50C partial landing is absorbed by the O50 cells).  See
; src2/target/w4c-manifest.md for the full choreography, the
; per-ord DD-flags note, census reconciliation, and the hub
; verdicts.
; BYTE SEGDEF (start 0x0a51 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4c, org run 20261024-0705, lane W4c.

        .286

SEG29C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG29C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h, 09ah ; 0x0a51 | st2@ (57,0x2046) park @0x0a52
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x0a5f | st3@ (1,0x4106) park @0x0a5f
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 014h ; 0x0a6d | st3@ (48,0x1d80) park @0x0a6d
        DB 003h, 00fh, 084h, 0d6h, 000h, 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh, 076h, 008h ; 0x0a7b
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 039h ; 0x0a89 | st3@ (36,0x0788) park @0x0a8b
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh ; 0x0a97 | st3@ (36,0x0788) park @0x0a9d
        DB 046h, 006h, 005h, 04bh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0aa5 | st3@ (36,0x0788) park @0x0aaf
        DB 083h, 0c4h, 004h, 06ah, 001h, 08bh, 046h, 006h, 005h, 07bh, 000h, 0ffh, 076h, 008h ; 0x0ab3
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 001h, 08bh, 046h, 006h ; 0x0ac1 | st3@ (12,0x1a58) park @0x0ac3
        DB 005h, 071h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0acf | st3@ (12,0x1a58) park @0x0ad7
        DB 006h, 06ah, 001h, 08bh, 046h, 006h, 005h, 08fh, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x0add
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 001h, 08bh, 046h, 006h, 005h, 099h ; 0x0aeb | st3@ (12,0x1a58) park @0x0aeb
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah ; 0x0af9 | st3@ (12,0x1a58) park @0x0aff
        DB 001h, 08bh, 046h, 006h, 005h, 0a3h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x0b07 | st3@ (12,0x1a58) park @0x0b13
        DB 000h, 000h, 083h, 0c4h, 006h, 06ah, 001h, 08bh, 046h, 006h, 005h, 0adh, 000h, 0ffh ; 0x0b15
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 001h, 08bh ; 0x0b23 | st3@ (12,0x1a58) park @0x0b27
        DB 046h, 006h, 005h, 0b7h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0b31 | st3@ (12,0x1a58) park @0x0b3b
        DB 083h, 0c4h, 006h, 06ah, 001h, 08bh, 046h, 006h, 005h, 0c1h, 000h, 0ffh, 076h, 008h ; 0x0b3f
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 083h ; 0x0b4d | st3@ (12,0x1a58) park @0x0b4f
        DB 07fh, 014h, 002h, 075h, 014h, 06ah, 001h, 08bh, 046h, 006h, 005h, 05dh, 000h, 0ffh ; 0x0b5b
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h ; 0x0b69 | st3@ (12,0x1a58) park @0x0b6d
        DB 026h, 083h, 07fh, 014h, 001h, 075h, 014h, 06ah, 001h, 08bh, 046h, 006h, 005h, 067h ; 0x0b77
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h ; 0x0b85 | st3@ (12,0x1a58) park @0x0b8b
        DB 05eh, 006h, 026h, 083h, 07fh, 014h, 002h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x0b93
        DB 033h, 0c0h, 050h, 08bh, 046h, 006h, 005h, 05dh, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x0ba1
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 014h ; 0x0baf | st3@ (12,0x1a8e) park @0x0baf
        DB 001h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 08bh, 046h, 006h ; 0x0bbd
        DB 005h, 067h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0bcb | st3@ (12,0x1a8e) park @0x0bd3
        DB 006h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 014h, 002h, 075h, 005h, 0b8h, 001h, 000h ; 0x0bd9
        DB 0ebh, 002h, 033h, 0c0h, 050h, 08bh, 046h, 006h, 005h, 07bh, 000h, 0ffh, 076h, 008h ; 0x0be7
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 083h ; 0x0bf5 | st3@ (12,0x1a8e) park @0x0bf7
        DB 07fh, 014h, 003h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 08bh ; 0x0c03
        DB 046h, 006h, 005h, 071h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0c11 | st3@ (12,0x1a8e) park @0x0c1b
        DB 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 014h, 002h, 075h, 00ch, 080h ; 0x0c1f
        DB 03eh, 05ch, 04fh, 000h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h ; 0x0c2d
        DB 08bh, 046h, 006h, 005h, 08fh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0c3b | st3@ (12,0x1a8e) park @0x0c46
        DB 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 014h, 002h, 075h, 005h ; 0x0c49
        DB 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 08bh, 046h, 006h, 005h, 099h, 000h ; 0x0c57
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh ; 0x0c65 | st3@ (12,0x1a8e) park @0x0c6a
        DB 006h, 026h, 083h, 07fh, 014h, 002h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h ; 0x0c73
        DB 0c0h, 050h, 08bh, 046h, 006h, 005h, 0a3h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x0c81 | st3@ (12,0x1a8e) park @0x0c8e
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 014h, 002h ; 0x0c8f
        DB 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 08bh, 046h, 006h, 005h ; 0x0c9d
        DB 0adh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x0cab | st3@ (12,0x1a8e) park @0x0cb2
        DB 0c6h, 046h, 0fdh, 000h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 014h, 001h, 075h, 019h ; 0x0cb9
        DB 066h, 083h, 03eh, 08ch, 02ch, 000h, 074h, 00fh, 0c4h, 01eh, 08ch, 02ch, 026h, 080h ; 0x0cc7
        DB 07fh, 02fh, 000h, 075h, 004h, 0c6h, 046h, 0fdh, 001h, 0ebh, 00eh, 0c4h, 05eh, 006h ; 0x0cd5
        DB 026h, 083h, 07fh, 014h, 002h, 075h, 004h, 0c6h, 046h, 0fdh, 001h, 08ah, 046h, 0fdh ; 0x0ce3
        DB 050h, 08bh, 046h, 006h, 005h, 0b7h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x0cf1 | st3@ (12,0x1a8e) park @0x0cfd
        DB 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 014h, 002h, 075h ; 0x0cff
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 08bh, 046h, 006h, 005h, 0c1h ; 0x0d0d
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h ; 0x0d1b | st3@ (12,0x1a8e) park @0x0d21
        DB 05eh, 006h, 026h, 083h, 07fh, 014h, 003h, 075h, 000h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0d29
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0d37 | st2@ (57,0x2046) park @0x0d3a
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x0d45 | st2@ (57,0x2046) park @0x0d51; st3@ (1,0x4106) park @0x0d46
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0d53 | st3@ (1,0x4106) park @0x0d5d
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h ; 0x0d61 | st3@ (29,0x1673) park @0x0d65
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0f6h, 0ffh, 000h, 000h ; 0x0d6f | st3@ (29,0x168e) park @0x0d73
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0f2h, 0ffh, 000h, 000h ; 0x0d7d | st3@ (4,0x298c) park @0x0d81
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d4h, 0ffh, 000h, 000h, 005h, 000h ; 0x0d8b
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0d99 | st5@ (29,0x0d65) park @0x0da3
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0da7 | st5@ (29,0x0d73) park @0x0db3
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 026h, 000h, 005h, 000h, 000h, 000h ; 0x0db5
        DB 0ffh, 0ffh                                      ; 0x0dc3 | st5@ (29,0x0d81) park @0x0dc3

SEG29C  ENDS
        END
