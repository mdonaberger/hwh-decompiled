; O29_06E3.ASM - MAIN16.DLL ord-29 cell [0x06e3,0x0a51) (878 B of 6892; seg 29 gid 0x10e0, fn [0x06e3,0x07cc) + fn [0x07cc,0x08dd) + fn [0x08dd,0x0928) + fn [0x0928,0x0951) + fn [0x0951,0x0a51) - BYTE at the odd seam).
; Segment md5 82cf222ac3d6b440c9afd31f38195e2e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 50: st2 x5, st3 x45; far-call sites 0.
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
; BYTE SEGDEF (start 0x06e3 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4c, org run 20261024-0705, lane W4c.

        .286

SEG29C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG29C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x06e3 | st3@ (1,0x4106) park @0x06f0; st2@ (57,0x2046) park @0x06e4
        DB 0ffh, 000h, 000h, 08bh, 046h, 006h, 005h, 067h, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x06f1
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 05dh, 000h, 0ffh ; 0x06ff | st3@ (12,0x1bb9) park @0x06ff
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h ; 0x070d | st3@ (12,0x1bb9) park @0x0711
        DB 005h, 071h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x071b | st3@ (12,0x1bb9) park @0x0723
        DB 004h, 08bh, 046h, 006h, 005h, 07bh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x0729 | st3@ (12,0x1bb9) park @0x0735
        DB 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 08fh, 000h, 0ffh, 076h, 008h ; 0x0737
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 085h ; 0x0745 | st3@ (12,0x1bb9) park @0x0747
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh ; 0x0753 | st3@ (12,0x1bb9) park @0x0759
        DB 046h, 006h, 005h, 099h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0761 | st3@ (12,0x1bb9) park @0x076b
        DB 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 0a3h, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x076f
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 0adh, 000h, 0ffh ; 0x077d | st3@ (12,0x1bb9) park @0x077d
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h ; 0x078b | st3@ (12,0x1bb9) park @0x078f
        DB 005h, 0b7h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0799 | st3@ (12,0x1bb9) park @0x07a1
        DB 004h, 08bh, 046h, 006h, 005h, 0c1h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x07a7 | st3@ (12,0x1bb9) park @0x07b3
        DB 000h, 000h, 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh ; 0x07b5 | st3@ (48,0x1d4a) park @0x07c1
        DB 000h, 000h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x07c3 | st2@ (57,0x2046) park @0x07cd
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 08bh, 046h ; 0x07d1 | st3@ (1,0x4106) park @0x07d9
        DB 006h, 005h, 027h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x07df | st3@ (36,0x071c) park @0x07e8
        DB 0c4h, 004h, 08bh, 046h, 006h, 005h, 039h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x07ed | st3@ (36,0x071c) park @0x07fa
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 04bh, 000h, 0ffh, 076h ; 0x07fb
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h ; 0x0809 | st3@ (36,0x071c) park @0x080c
        DB 067h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x0817 | st3@ (12,0x1b29) park @0x081e
        DB 08bh, 046h, 006h, 005h, 05dh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0825 | st3@ (12,0x1b29) park @0x0830
        DB 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 071h, 000h, 0ffh, 076h, 008h, 050h ; 0x0833
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 07bh, 000h ; 0x0841 | st3@ (12,0x1b29) park @0x0842
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h ; 0x084f | st3@ (12,0x1b29) park @0x0854
        DB 006h, 005h, 08fh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x085d | st3@ (12,0x1b29) park @0x0866
        DB 0c4h, 004h, 08bh, 046h, 006h, 005h, 085h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x086b | st3@ (12,0x1b29) park @0x0878
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 099h, 000h, 0ffh, 076h ; 0x0879
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h ; 0x0887 | st3@ (12,0x1b29) park @0x088a
        DB 0a3h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x0895 | st3@ (12,0x1b29) park @0x089c
        DB 08bh, 046h, 006h, 005h, 0adh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x08a3 | st3@ (12,0x1b29) park @0x08ae
        DB 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 0b7h, 000h, 0ffh, 076h, 008h, 050h ; 0x08b1
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 0c1h, 000h ; 0x08bf | st3@ (12,0x1b29) park @0x08c0
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 01fh, 05dh ; 0x08cd | st3@ (12,0x1b29) park @0x08d2
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x08db | st2@ (57,0x2046) park @0x08de
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh, 076h, 008h ; 0x08e9 | st3@ (1,0x4106) park @0x08ea
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 039h ; 0x08f7 | st3@ (36,0x0788) park @0x08f9
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh ; 0x0905 | st3@ (36,0x0788) park @0x090b
        DB 046h, 006h, 005h, 04bh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0913 | st3@ (36,0x0788) park @0x091d
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x0921 | st2@ (57,0x2046) park @0x0929
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 08bh ; 0x092f | st3@ (1,0x4106) park @0x0935
        DB 046h, 00ah, 026h, 001h, 047h, 010h, 0c4h, 05eh, 006h, 08bh, 046h, 00ch, 026h, 001h ; 0x093d
        DB 047h, 012h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x094b | st2@ (57,0x2046) park @0x0952
        DB 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 083h ; 0x0959 | st3@ (1,0x4106) park @0x095e
        DB 0feh, 003h, 075h, 000h, 083h, 0feh, 003h, 00fh, 085h, 0a2h, 000h, 08bh, 046h, 006h ; 0x0967
        DB 005h, 07bh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0975 | st3@ (12,0x1b29) park @0x097d
        DB 004h, 08bh, 046h, 006h, 005h, 071h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x0983 | st3@ (12,0x1b29) park @0x098f
        DB 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 08fh, 000h, 0ffh, 076h, 008h ; 0x0991
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 099h ; 0x099f | st3@ (12,0x1b29) park @0x09a1
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh ; 0x09ad | st3@ (12,0x1b29) park @0x09b3
        DB 046h, 006h, 005h, 0a3h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x09bb | st3@ (12,0x1b29) park @0x09c5
        DB 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 0adh, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x09c9
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 0b7h, 000h, 0ffh ; 0x09d7 | st3@ (12,0x1b29) park @0x09d7
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h ; 0x09e5 | st3@ (12,0x1b29) park @0x09e9
        DB 005h, 0c1h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x09f3 | st3@ (12,0x1b29) park @0x09fb
        DB 004h, 08bh, 046h, 006h, 005h, 085h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x0a01 | st3@ (12,0x1b29) park @0x0a0d
        DB 000h, 000h, 083h, 0c4h, 004h, 083h, 0feh, 002h, 074h, 012h, 08bh, 046h, 006h, 005h ; 0x0a0f
        DB 05dh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x0a1d | st3@ (12,0x1b29) park @0x0a24
        DB 083h, 0feh, 001h, 074h, 012h, 08bh, 046h, 006h, 005h, 067h, 000h, 0ffh, 076h, 008h ; 0x0a2b
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 083h ; 0x0a39 | st3@ (12,0x1b29) park @0x0a3b
        DB 07fh, 014h, 003h, 075h, 000h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0a47

SEG29C  ENDS
        END
