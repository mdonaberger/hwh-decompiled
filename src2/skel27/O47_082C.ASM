; O47_082C.ASM - MAIN16.DLL ord-47 cell [0x082c,0x0a60) (564 B of 8698; seg 47 gid 0x1170, fn [0x082c,0x0941) + fn [0x0941,0x0a60)).
; Segment md5 8446d580863f8479a3a6f84490b25b5d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 23: st2 x2, st3 x21; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG47C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG47C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x082c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG47C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG47C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x082c | st3@ (1,0x4106) park @0x0839; st2@ (57,0x2c8c) park @0x082d
        DB 0ffh, 000h, 000h, 056h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x083a
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh ; 0x0848 | st3@ (48,0x1d29) park @0x084b
        DB 076h, 006h, 090h, 00eh, 0e8h, 02ah, 008h, 083h, 0c4h, 004h, 06ah, 001h, 08bh, 046h ; 0x0856
        DB 006h, 005h, 05ah, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0864 | st3@ (12,0x1a8e) park @0x086d
        DB 0c4h, 006h, 06ah, 001h, 08bh, 046h, 006h, 005h, 064h, 000h, 0ffh, 076h, 008h, 050h ; 0x0872
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 001h, 08bh, 046h, 006h, 005h ; 0x0880 | st3@ (12,0x1a8e) park @0x0881
        DB 06eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x088e | st3@ (12,0x1a8e) park @0x0895
        DB 06ah, 001h, 08bh, 046h, 006h, 005h, 078h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x089c | st3@ (12,0x1a8e) park @0x08a9
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 033h, 0f6h, 0ebh, 03dh, 06ah, 001h, 08bh, 0c6h ; 0x08aa
        DB 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh, 0b7h, 0a0h, 000h, 026h ; 0x08b8
        DB 0ffh, 0b7h, 09eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 001h ; 0x08c6 | st3@ (13,0x034b) park @0x08cb
        DB 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh, 0b7h, 0a0h ; 0x08d4
        DB 000h, 026h, 0ffh, 0b7h, 09eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x08e2 | st3@ (13,0x0315) park @0x08e9
        DB 046h, 083h, 0feh, 006h, 07ch, 0beh, 033h, 0f6h, 0ebh, 03dh, 06ah, 001h, 08bh, 0c6h ; 0x08f0
        DB 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh, 0b7h, 084h, 000h, 026h ; 0x08fe
        DB 0ffh, 0b7h, 082h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 001h ; 0x090c | st3@ (13,0x034b) park @0x0911
        DB 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh, 0b7h, 084h ; 0x091a
        DB 000h, 026h, 0ffh, 0b7h, 082h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x0928 | st3@ (13,0x0315) park @0x092f
        DB 046h, 083h, 0feh, 007h, 07ch, 0beh, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x0936 | st2@ (57,0x2c8c) park @0x0942
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0944 | st3@ (1,0x4106) park @0x094e
        DB 056h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 014h, 001h, 075h, 00eh, 0ffh, 076h, 008h ; 0x0952
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0abh, 007h, 083h, 0c4h, 004h, 01eh, 068h, 0c5h ; 0x0960
        DB 02ch, 08bh, 046h, 006h, 005h, 01ch, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x096e | st3@ (34,0x10a6) park @0x097a
        DB 000h, 000h, 083h, 0c4h, 008h, 08bh, 046h, 006h, 005h, 05ah, 000h, 0ffh, 076h, 008h ; 0x097c
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 064h ; 0x098a | st3@ (12,0x1bb9) park @0x098c
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh ; 0x0998 | st3@ (12,0x1bb9) park @0x099e
        DB 046h, 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x09a6 | st3@ (12,0x1bb9) park @0x09b0
        DB 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 078h, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x09b4
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 033h, 0f6h, 0ebh, 039h, 08bh, 0c6h, 0c1h ; 0x09c2 | st3@ (12,0x1bb9) park @0x09c2
        DB 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh, 0b7h, 0a0h, 000h, 026h, 0ffh ; 0x09d0
        DB 0b7h, 09eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 0c6h, 0c1h ; 0x09de | st3@ (13,0x04f1) park @0x09e2
        DB 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh, 0b7h, 0a0h, 000h, 026h, 0ffh ; 0x09ec
        DB 0b7h, 09eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 046h, 083h, 0feh ; 0x09fa | st3@ (13,0x040f) park @0x09fe
        DB 006h, 07ch, 0c2h, 033h, 0f6h, 0ebh, 039h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh ; 0x0a08
        DB 006h, 003h, 0d8h, 026h, 0ffh, 0b7h, 084h, 000h, 026h, 0ffh, 0b7h, 082h, 000h, 09ah ; 0x0a16
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh ; 0x0a24 | st3@ (13,0x04f1) park @0x0a24
        DB 006h, 003h, 0d8h, 026h, 0ffh, 0b7h, 084h, 000h, 026h, 0ffh, 0b7h, 082h, 000h, 09ah ; 0x0a32
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 046h, 083h, 0feh, 007h, 07ch, 0c2h, 0ffh ; 0x0a40 | st3@ (13,0x040f) park @0x0a40
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh ; 0x0a4e | st3@ (48,0x1d4a) park @0x0a54
        DB 01fh, 05dh, 04dh, 0cbh                          ; 0x0a5c

SEG47C  ENDS
        END
