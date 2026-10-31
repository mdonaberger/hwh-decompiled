; O12_1A8E.ASM - MAIN16.DLL ord-12 cell [0x1a8e,0x1d01) (627 B of 8139; seg 12 gid 0x1058, fn [0x1a8e,0x1ac4) + fn [0x1ac4,0x1b29) + fn [0x1b29,0x1b6f) + fn [0x1b6f,0x1bb9) + fn [0x1bb9,0x1c03) + fn [0x1c58,0x1d01) + run [0x1c03,0x1c58)).
; MINTS 085-mint16 (fn=1, EXT27AM carrier row retired atomic): _Ord12Pair@0x1c58
;   (the fn 0x1c58 seam; the O48F3N H2 far-call demand re-homes off the
;   0035:1DCB carrier).
; Segment md5 cb71a503d44326a33c103b3e897d52cc. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 21: st2 x6, st2+add x1, st3 x14; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG12C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG12C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1a8e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG12C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG12C

        PUBLIC  _Ord12Pair

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1a8e | st3@ (1,0x4106) park @0x1a9b; st2@ (57,0x0794) park @0x1a8f
        DB 0ffh, 000h, 000h, 080h, 07eh, 00ah, 000h, 074h, 00dh, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1a9c
        DB 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ebh, 00bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1aaa | st3@ (12,0x1b6f) park @0x1aac
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x1ab8 | st2@ (57,0x0794) park @0x1ac5; st3@ (12,0x1bb9) park @0x1ab9
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x1ac6 | st3@ (1,0x4106) park @0x1ad1
        DB 000h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 008h, 000h, 075h, 046h, 0c4h, 05eh, 006h ; 0x1ad4
        DB 026h, 0c6h, 047h, 008h, 001h, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 008h, 050h, 0c4h ; 0x1ae2
        DB 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 0c4h, 01eh, 00ch, 04fh ; 0x1af0
        DB 026h, 0ffh, 09fh, 06ch, 003h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 08ah, 047h ; 0x1afe
        DB 009h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 0c4h ; 0x1b0c
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 068h, 003h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh ; 0x1b1a
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x1b28 | st2@ (57,0x0794) park @0x1b2a
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 008h, 000h, 074h, 027h ; 0x1b36 | st3@ (1,0x4106) park @0x1b36
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 008h, 000h, 0c4h, 05eh, 006h, 026h, 08ah, 047h ; 0x1b44
        DB 008h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 0c4h ; 0x1b52
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 06ch, 003h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh ; 0x1b60
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x1b6e | st2@ (57,0x0794) park @0x1b70
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 008h, 000h, 074h, 023h ; 0x1b7c | st3@ (1,0x4106) park @0x1b7c
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 009h, 000h, 075h, 019h, 06ah, 001h, 0c4h, 05eh ; 0x1b8a
        DB 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x1b98
        DB 0ffh, 09fh, 068h, 003h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 009h ; 0x1ba6
        DB 001h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1bb4 | st2@ (57,0x0794) park @0x1bba
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 07fh ; 0x1bc2 | st3@ (1,0x4106) park @0x1bc6
        DB 008h, 000h, 074h, 023h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 009h, 000h, 074h, 019h ; 0x1bd0
        DB 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 0c4h ; 0x1bde
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 068h, 003h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h ; 0x1bec
        DB 026h, 0c6h, 047h, 009h, 000h, 01fh, 05dh, 04dh, 0cbh ; pre-split piece
; MINTS T3Ledger16 (readout 023): @Op12_1c03$qnv - true-split at the
; additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op12_1c03$qnv
@Op12_1c03$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h ; 0x1bfa
; | st3@ (12,0x1c0f) park @0x1c03
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 00ah, 000h, 003h, 000h, 026h, 000h, 000h ; 0x1c08 | st3@ (12,0x1916) park @0x1c0b
        DB 000h, 077h, 010h, 034h, 000h, 040h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1c16
        DB 000h, 000h, 000h, 000h, 000h, 002h, 000h, 002h, 000h, 0ffh, 0ffh, 000h, 000h, 005h ; 0x1c24 | st3@ (12,0x1916) park @0x1c2d
        DB 000h, 044h, 000h, 045h, 06eh, 067h, 069h, 06eh, 065h, 042h, 075h, 074h, 074h, 06fh ; 0x1c32
        DB 06eh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h ; 0x1c40 | st3@ (4,0x2c69) park @0x1c43
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1c4e | the fn [0x1c58,0x1d01) seam park run
_Ord12Pair:
        DB 0b8h, 0ffh, 0ffh, 045h ; 0x1c58 | st2@ (57,0x0794) park @0x1c59
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h ; 0x1c5c | st3@ (1,0x4106) park @0x1c65
        DB 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 00fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1c6a | st3@ (1,0x402a) park @0x1c73
        DB 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 06dh, 0ffh, 076h ; 0x1c78
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h ; 0x1c86 | st3@ (22,0x0a1c) park @0x1c91
        DB 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h ; 0x1c94 | st2@ (12,0x1fbb) park @0x1c9f
        DB 0c7h, 007h, 0c3h, 01fh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 06ah, 001h, 0c4h, 01eh ; 0x1ca2
        DB 00ch, 04fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 089h ; 0x1cb0
        DB 057h, 00ah, 026h, 089h, 047h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh ; 0x1cbe
        DB 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x1ccc
        DB 0ffh, 05fh, 060h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 00ch, 001h ; 0x1cda
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 00eh, 001h, 066h, 036h, 0ffh, 006h, 010h ; 0x1ce8
        DB 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x1cf6

SEG12C  ENDS
        END
