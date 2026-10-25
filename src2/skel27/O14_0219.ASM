; O14_0219.ASM - MAIN16.DLL ord-14 cell [0x0219,0x0402) (489 B of 7953; seg 14 gid 0x1068, fn [0x0219,0x0240) + fn [0x0240,0x0273) + fn [0x0273,0x02a6) + fn [0x02a6,0x02d3) + fn [0x02d3,0x032b) + fn [0x032b,0x0387) + fn [0x0387,0x03b0) + fn [0x03b0,0x03d9) + fn [0x03d9,0x0402) - BYTE at the odd seam).
; Segment md5 54c773c0c859156a9d09401837326f38. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 31: st2 x9, st2+add x2, st3 x20; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op14_02d3$qnv@0x02d3.
; MINT (the landed-EMITTED law; the @Op34_*/O10_14DF/
; O5_0000 precedents): the wired ord-31 cell T0995EB3.ASM
; (S27CUT-A.RSP) carries the live `EXTRN @Op14_02d3$qnv:
; FAR` + 5 EMITTED CALL FAR PTR rows (0x09d1 0x0a13 0x0a55
; 0x0a97 0x0ad9).  The name binds today to the inert
; EXT27AV/EXT27A scaffold public; the landing MINTS the
; real offset-pinned PUBLIC at 0x02d3 (exact scaffold
; spelling; a census6 fn start [0x02d3,0x032b), generator-
; asserted; landed st3 provider = ord 31).  The EXT27AV
; trio (PUBLIC/label/DB, lines ~293-295 as of this
; writing) retires at wiring, name-matched, atomic --
; duplicate-public fatal otherwise.  EXT27A carries the
; identical trio but is LINK-B-ONLY -- stays untouched
; (the W3A law); its retirement joins any future link-B
; re-ticket round.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG14C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0219 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG14C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG14C

        PUBLIC  @Op14_02d3$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0219 | st3@ (1,0x4106) park @0x0226; st2@ (57,0x07b6) park @0x021a
        DB 0ffh, 000h, 000h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x0227
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x0235 | st3@ (5,0x0aa1) park @0x0235; st2@ (57,0x07b6) park @0x0241
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h ; 0x0243 | st3@ (1,0x4106) park @0x024e
        DB 000h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh ; 0x0251
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh ; 0x025f | st3@ (24,0x0ec1) park @0x0265
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x026d | st2@ (57,0x07b6) park @0x0274
        DB 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 08bh, 046h, 00ah ; 0x027b | st3@ (1,0x4106) park @0x0281
        DB 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0289
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0297 | st3@ (24,0x0f0e) park @0x0298
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x02a5 | st2@ (57,0x07b6) park @0x02a7
        DB 0ffh, 0ffh, 000h, 000h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x02b3 | st3@ (1,0x4106) park @0x02b3
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch ; 0x02c1 | st3@ (5,0x09c9) park @0x02c8
        DB 01fh, 05dh, 04dh, 0cbh                          ; 0x02cf
@Op14_02d3$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x02d3 | st3@ (1,0x4106) park @0x02e0; st2@ (57,0x07b6) park @0x02d4
        DB 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h, 09ah, 0ffh ; 0x02e1 | st3@ (1,0x402a) park @0x02ee
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h ; 0x02ef
        DB 074h, 01ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x02fd | st3@ (5,0x06cc) park @0x0306
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h ; 0x030b | st2@ (13,0x12b2) park @0x0314
        DB 0bah, 012h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h ; 0x0319
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0327 | st2@ (57,0x07b6) park @0x032c
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 014h ; 0x0335 | st3@ (1,0x4106) park @0x0338
        DB 06ah, 010h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h ; 0x0343 | st3@ (1,0x402a) park @0x0346
        DB 046h, 006h, 00bh, 0c2h, 074h, 020h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x0351
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h ; 0x035f | st3@ (5,0x075a) park @0x0362
        DB 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0bah, 012h, 066h, 036h, 0ffh, 006h ; 0x036d | st2@ (13,0x12b2) park @0x0370
        DB 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x037b | st2@ (57,0x07b6) park @0x0388
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x0389 | st3@ (1,0x4106) park @0x0394
        DB 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x0397
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x03a5 | st3@ (5,0x0841) park @0x03a5; st2@ (57,0x07b6) park @0x03b1
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x03b3 | st3@ (1,0x4106) park @0x03bd
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x03c1 | st3@ (5,0x090e) park @0x03ce
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x03cf | st2@ (57,0x07b6) park @0x03da
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh ; 0x03dd | st3@ (1,0x4106) park @0x03e6
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh ; 0x03eb | st3@ (5,0x095b) park @0x03f7
        DB 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x03f9

SEG14C  ENDS
        END
