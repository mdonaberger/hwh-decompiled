; O14_07D7.ASM - MAIN16.DLL ord-14 cell [0x07d7,0x09c2) (491 B of 7953; seg 14 gid 0x1068, fn [0x07d7,0x085a) + fn [0x085a,0x08ad) + fn [0x08f9,0x092a) + fn [0x0966,0x0998) + fn [0x0998,0x09ad) + fn [0x09ad,0x09c2) + run [0x08ad,0x08f9) + run [0x092a,0x0966) - BYTE at the odd seam).
; Segment md5 54c773c0c859156a9d09401837326f38. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 27: st2 x7, st2+add x2, st3 x17, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG14C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x07d7 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.
; MINTS 004-recw3b (fn=1, data=0, record-demand asserted):
;   @Op14_085a$qnv@0x085a


        .286

SEG14C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG14C

        PUBLIC  @Op14_085a$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah ; 0x07d7 | st2@ (57,0x07b6) park @0x07d8
        DB 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x07e5 | st3@ (55,0x0000) park @0x07f0; st5@ (14,0x07c1) park @0x07ed; st2@ (14,0x05fe) park @0x07ea; st3@ (1,0x4106) park @0x07e5
        DB 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh ; 0x07f3
        DB 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh ; 0x0801 | st3@ (34,0x0e42) park @0x0805
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 028h ; 0x080f
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh ; 0x081d
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x082b | st3@ (34,0x0f3c) park @0x0836
        DB 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h ; 0x0839
        DB 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h ; 0x0847
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                                                      ; 0x0855
@Op14_085a$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh                              ; 0x085a | st2@ (57,0x07b6) park @0x085b
        DB 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h ; 0x0863 | st3@ (1,0x4106) park @0x0868
        DB 075h, 014h, 06ah, 026h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h ; 0x0871 | st3@ (1,0x402a) park @0x0876
        DB 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 05fh, 06ah, 0ffh, 06ah, 001h, 06ah, 001h ; 0x087f
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x088d | st3@ (7,0x025c) park @0x0897
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h ; 0x089b | st2@ (14,0x09c2) park @0x08a5
        DB 007h, 0cah, 009h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 016h, 000h, 0ffh, 076h ; 0x08a9
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 08bh, 046h, 00ch ; 0x08b7 | st3@ (34,0x0e42) park @0x08ba
        DB 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h ; 0x08c5
        DB 008h, 08bh, 046h, 006h, 005h, 016h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x08d3 | st3@ (34,0x10a6) park @0x08df
        DB 000h, 000h, 083h, 0c4h, 008h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h ; 0x08e1
        DB 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x08ef | st2@ (57,0x07b6) park @0x08fa
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h ; 0x08fd | st3@ (1,0x4106) park @0x0906
        DB 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h ; 0x090b
        DB 074h, 046h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h ; 0x0919 | st2@ (14,0x09c2) park @0x0922
        DB 0cah, 009h, 06ah, 002h, 08bh, 046h, 006h, 005h, 016h, 000h, 0ffh, 076h, 008h, 050h ; 0x0927
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh ; 0x0935 | st3@ (34,0x0f3c) park @0x0936
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h ; 0x0943 | st3@ (7,0x0303) park @0x0946
        DB 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0951 | st3@ (1,0x3f8a) park @0x095a
        DB 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x095f | st2@ (57,0x07b6) park @0x0967
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 08bh, 046h, 006h, 005h ; 0x096d | st3@ (1,0x4106) park @0x0973
        DB 016h, 000h, 0ffh, 076h, 008h, 050h, 06ah, 003h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x097b
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0b8h, 001h, 000h, 01fh, 05dh, 04dh ; 0x0989 | st3@ (7,0x04db) park @0x098a
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x0997 | st2@ (57,0x07b6) park @0x0999
        DB 0ffh, 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x09a5 | st2@ (57,0x07b6) park @0x09ae; st3@ (1,0x4106) park @0x09a5
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 01fh, 05dh, 04dh ; 0x09b3 | st3@ (1,0x4106) park @0x09ba
        DB 0cbh                                            ; 0x09c1

SEG14C  ENDS
        END
