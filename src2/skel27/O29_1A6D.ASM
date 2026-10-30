; O29_1A6D.ASM - MAIN16.DLL ord-29 cell [0x1a6d,0x1aec) (127 B of 6892; seg 29 gid 0x10e0, fn [0x1a6d,0x1a98) + fn [0x1a98,0x1ae0) + tail run [0x1ae0,0x1aec) - BYTE at the odd seam, segment total 6892 even).
; Segment md5 82cf222ac3d6b440c9afd31f38195e2e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 7: st2 x2, st3 x5; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op29_1a6d$qnv@0x1a6d.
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
; BYTE SEGDEF (start 0x1a6d ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4c, org run 20261024-0705, lane W4c.

        .286

SEG29C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG29C

        PUBLIC  @Op29_1a6d$qnv

@Op29_1a6d$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1a6d | st3@ (1,0x4106) park @0x1a7a; st2@ (57,0x2046) park @0x1a6e
        DB 0ffh, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 01eh, 068h, 073h, 020h, 0c4h ; 0x1a7b
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 054h, 005h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh ; 0x1a89
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 080h, 000h ; 0x1a97 | st2@ (57,0x2046) park @0x1a99
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 006h, 00bh, 0f6h, 074h, 026h, 0ffh ; 0x1aa5 | st3@ (1,0x4106) park @0x1aa6
        DB 076h, 00ah, 0ffh, 076h, 008h, 056h, 01eh, 068h, 080h, 020h, 016h, 08dh, 086h, 07eh ; 0x1ab3
        DB 0ffh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00eh, 016h, 08dh, 086h, 07eh ; 0x1ac1 | st3@ (1,0x2bdf) park @0x1ac4
        DB 0ffh, 050h, 00eh, 0e8h, 08eh, 0feh, 083h, 0c4h, 004h, 05eh, 08dh, 066h, 0feh, 01fh ; 0x1acf
        DB 05dh, 04dh, 0cbh ; pre-split piece
; MINTS T4T5Ledger16 (readout 024/025): @Op29_1ae0$qnv - true-split at the
; additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op29_1ae0$qnv
@Op29_1ae0$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x1add | st3@ (29,0x191a) park @0x1ae8; st3@ (4,0x2c69) park @0x1ae0

        DB 000h                                            ; 0x1aeb

SEG29C  ENDS
        END
