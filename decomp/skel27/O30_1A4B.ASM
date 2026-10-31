; O30_1A4B.ASM - MAIN16.DLL ord-30 cell [0x1a4b,0x1cb7) (620 B of 7351; seg 30 gid 0x10e8, fn [0x1a4b,0x1ace) + fn [0x1ace,0x1b26) + fn [0x1b26,0x1b7f) + fn [0x1b7f,0x1c0f) + fn [0x1c0f,0x1c24) + fn [0x1c24,0x1c3f) + fn [0x1c3f,0x1c73) + fn [0x1c73,0x1c9f) + tail run [0x1c9f,0x1cb7) - BYTE at the odd seam, segment total 7351 odd).
; Segment md5 573da7af315231748d5fd070225afaed. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 40: st2 x9, st2+add x2, st3 x28, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG30C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG30C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1a4b ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.
; MINTS 004-recw3b (fn=1, data=0, record-demand asserted):
;   @Op30_1c73$qnv@0x1c73


        .286

SEG30C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG30C

        PUBLIC  @Op30_1c73$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah ; 0x1a4b | st2@ (57,0x2106) park @0x1a4c
        DB 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x1a59 | st3@ (55,0x0000) park @0x1a64; st5@ (30,0x1a35) park @0x1a61; st2@ (30,0x1872) park @0x1a5e; st3@ (1,0x4106) park @0x1a59
        DB 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh ; 0x1a67
        DB 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh ; 0x1a75 | st3@ (34,0x0e42) park @0x1a79
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 028h ; 0x1a83
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh ; 0x1a91
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x1a9f | st3@ (34,0x0f3c) park @0x1aaa
        DB 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h ; 0x1aad
        DB 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h ; 0x1abb
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1ac9 | st2@ (57,0x2106) park @0x1acf
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h ; 0x1ad7 | st3@ (1,0x4106) park @0x1adb
        DB 014h, 06ah, 022h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h ; 0x1ae5 | st3@ (1,0x402a) park @0x1ae9
        DB 089h, 046h, 006h, 00bh, 0c2h, 074h, 01ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x1af3
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h ; 0x1b01 | st3@ (7,0x0ca8) park @0x1b01
        DB 000h, 000h, 026h, 0c7h, 007h, 0a7h, 01ch, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh ; 0x1b0f | st2@ (30,0x1c9f) park @0x1b0f
        DB 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x1b1d | st2@ (57,0x2106) park @0x1b27
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh ; 0x1b2b | st3@ (1,0x4106) park @0x1b33
        DB 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h ; 0x1b39
        DB 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0a7h ; 0x1b47 | st2@ (30,0x1c9f) park @0x1b4f
        DB 01ch, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1b55 | st3@ (7,0x0d36) park @0x1b5f
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1b63
        DB 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x1b71 | st3@ (1,0x3f8a) park @0x1b73
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1b7f | st3@ (1,0x4106) park @0x1b8c; st2@ (57,0x2106) park @0x1b80
        DB 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 089h, 077h, 008h ; 0x1b8d
        DB 06ah, 000h, 066h, 0ffh, 076h, 00ch, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x1b9b
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x1ba9 | st3@ (7,0x0dcf) park @0x1ba9
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 08bh, 046h, 006h, 005h, 00eh ; 0x1bb7 | st3@ (7,0x0f37) park @0x1bb7
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ffh ; 0x1bc5 | st3@ (34,0x10a6) park @0x1bcb
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h ; 0x1bd3 | st3@ (7,0x0e5e) park @0x1bd9
        DB 05eh, 006h, 026h, 089h, 047h, 020h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x1be1 | st3@ (7,0x0e5e) park @0x1bee
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 01eh, 0ffh ; 0x1bef
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh ; 0x1bfd | st3@ (7,0x0da3) park @0x1c03
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1c0b | st2@ (57,0x2106) park @0x1c10
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x1c19 | st2@ (57,0x2106) park @0x1c25; st3@ (1,0x4106) park @0x1c1c
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1c27 | st3@ (1,0x4106) park @0x1c31
        DB 0bah, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x1c35 | st2@ (57,0x2106) park @0x1c40
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1c43 | st3@ (1,0x4106) park @0x1c4d
        DB 066h, 06ah, 000h, 06ah, 009h, 0ffh, 036h, 046h, 04fh, 0ffh, 036h, 044h, 04fh, 09ah ; 0x1c51
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 089h, 046h, 0fch, 08bh, 046h, 0fch, 08dh ; 0x1c5f | st3@ (24,0x0727) park @0x1c5f
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                                ; 0x1c6d
@Op30_1c73$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh                                    ; 0x1c73 | st2@ (57,0x2106) park @0x1c74
        DB 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 000h, 06ah, 009h, 0ffh ; 0x1c7b | st3@ (1,0x4106) park @0x1c80
        DB 076h, 006h, 0ffh, 036h, 046h, 04fh, 0ffh, 036h, 044h, 04fh, 09ah, 0ffh, 0ffh, 000h ; 0x1c89 | st3@ (24,0x07a5) park @0x1c94
        DB 000h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; tail of the split row
; MINTS T1Ledger16 (readout 021): @Op30_1c9f$qnv - the seg-30 additive home (true-split at the standing row
; start, zero image bytes, the 104 sec-2 edit class).
        PUBLIC  @Op30_1c9f$qnv
@Op30_1c9f$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h ; 0x1c9f | st3@ (25,0x198a) park @0x1c9f
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1ca5 | st3@ (30,0x1c0f) park @0x1caf; st3@ (30,0x1b7f) park @0x1cab; st3@ (30,0x1b26) park @0x1ca7
        DB 0ffh, 0ffh, 000h, 000h                          ; 0x1cb3 | st3@ (30,0x1c24) park @0x1cb3

SEG30C  ENDS
        END
