; O15_1C90.ASM - MAIN16.DLL ord-15 cell [0x1c90,0x1e33) (419 B of 8028; seg 15 gid 0x1070, fn [0x1d34,0x1d49) + fn [0x1d91,0x1e33) + head run [0x1c90,0x1d34) + run [0x1d49,0x1d91)).
; Segment md5 aa1aa0490c03dab9228ec23dcaf7a99f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 25: st2 x3, st2+add x2, st3 x19, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG15C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG15C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1c90 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG15C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG15C

        DB 004h, 000h, 010h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 049h, 06eh, 073h, 074h ; 0x1c90 | st3@ (15,0x1cad) park @0x1c96
        DB 072h, 075h, 063h, 074h, 069h, 06fh, 06eh, 020h, 028h, 020h, 02ah, 029h, 05bh, 05dh ; 0x1c9e
        DB 000h, 000h, 000h, 000h, 004h, 00eh, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x1cac | st3@ (15,0x1ced) park @0x1cb3
        DB 000h, 049h, 06eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06fh, 06eh, 05bh, 05dh ; 0x1cba
        DB 000h ; pre-split piece
; MINTS T3Ledger16 (readout 023): @Op15_1cc9$qnv - true-split at the
; additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op15_1cc9$qnv
@Op15_1cc9$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; pre-split piece
; MINTS T3Ledger16 (readout 023): @Op15_1cd5$qnv - true-split at the
; additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op15_1cd5$qnv
@Op15_1cd5$qnv:
        DB 0ffh ; 0x1cc8 | st3@ (15,0x1d91) park @0x1cd1; st3@ (14,0x1413) park @0x1cc9; st3@ (14,0x123f) park @0x1cd5

        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x1cd6 | st3@ (15,0x19e9) park @0x1ce1; st3@ (15,0x1968) park @0x1cdd
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 008h, 000h, 003h, 000h, 026h ; 0x1ce4 | st3@ (15,0x1bd7) park @0x1ce9; st3@ (15,0x1bc2) park @0x1ce5
        DB 000h, 000h, 000h, 077h, 010h, 032h, 000h, 03eh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1cf2
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 002h, 000h, 002h, 000h, 0ffh, 0ffh, 000h ; 0x1d00 | st3@ (16,0x0d4a) park @0x1d0b
        DB 000h, 005h, 000h, 042h, 000h, 049h, 06eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h ; 0x1d0e
        DB 06fh, 06eh, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h ; 0x1d1c | st3@ (4,0x2c69) park @0x1d1f
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0b8h, 0ffh, 0ffh, 045h ; 0x1d2a | st2@ (57,0x0846) park @0x1d35
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 01fh ; 0x1d38 | st3@ (1,0x4106) park @0x1d41
        DB 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 0c7h, 020h, 0fah, 0ffh, 000h, 000h, 000h ; 0x1d46 | st3@ (15,0x1c90) park @0x1d49
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h ; 0x1d54
        DB 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 049h, 01dh, 0ffh, 0ffh, 000h ; 0x1d62 | st3@ (15,0x1c90) park @0x1d6d
        DB 000h, 0cfh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1d70
        DB 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h ; 0x1d7e
        DB 000h, 0ffh, 0ffh, 06dh, 01dh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1d8c | st2@ (57,0x0846) park @0x1d92
        DB 0d8h, 0b8h, 022h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 0b8h ; 0x1d9a | st3@ (1,0x4106) park @0x1d9f
        DB 0ffh, 0ffh, 0bbh, 07bh, 01dh, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 036h, 0ffh, 00eh ; 0x1da8 | st3@ (55,0x0000) park @0x1dae; st2@ (15,0x1d34) park @0x1da8
        DB 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h, 065h, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x1db6
        DB 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0d1h, 01ch, 0c4h, 05eh, 006h, 066h, 026h ; 0x1dc4 | st2@ (15,0x1cc9) park @0x1dc6
        DB 08bh, 047h, 008h, 066h, 089h, 046h, 0fah, 0c7h, 046h, 0e8h, 00eh, 000h, 068h, 000h ; 0x1dd2 | st2@ (16,0x0d4a) park @0x1ddf
        DB 000h, 068h, 0ffh, 0ffh, 06ah, 01dh, 066h, 06ah, 000h, 06ah, 008h, 06ah, 002h, 0ffh ; 0x1de0 | st5@ (16,0x0d4a) park @0x1de2
        DB 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 012h, 0c7h ; 0x1dee | st3@ (1,0x3bea) park @0x1df4
        DB 046h, 0e8h, 006h, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x1dfc | st3@ (51,0x0122) park @0x1e09
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h ; 0x1e0a
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h ; 0x1e18 | st3@ (1,0x3f8a) park @0x1e1d
        DB 0dch, 036h, 0a3h, 014h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1e26

SEG15C  ENDS
        END
