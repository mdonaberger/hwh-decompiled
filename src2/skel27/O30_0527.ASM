; O30_0527.ASM - MAIN16.DLL ord-30 cell [0x0527,0x0739) (530 B of 7351; seg 30 gid 0x10e8, fn [0x0527,0x0580) + fn [0x05e4,0x067a) + fn [0x06b6,0x0739) + run [0x0580,0x05e4) + run [0x067a,0x06b6) - BYTE at the odd seam).
; Segment md5 573da7af315231748d5fd070225afaed. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 38: st2 x5, st3 x26, st5 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG30C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG30C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0527 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

        EXTRN   @Op7_03ae$qnv:FAR

SEG30C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG30C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah ; 0x0527 | st2@ (57,0x2090) park @0x0528
        DB 0ffh, 0ffh, 000h, 000h, 056h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah ; 0x0535 | st3@ (1,0x4106) park @0x0535
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 06ah ; 0x0543 | st3@ (40,0x0cad) park @0x0543
        DB 001h, 06ah, 003h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0551 | st3@ (7,0x06ab) park @0x055b
        DB 083h, 0c4h, 008h, 048h, 08bh, 0f0h, 00bh, 0f6h, 07ch, 00fh, 056h, 0ffh, 076h, 0fch ; 0x055f
        DB 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 05eh, 08dh, 066h ; 0x056d | st3@ (12,0x08e6) park @0x0571
        DB 0feh, 01fh, 05dh, 04dh, 0cbh ; tail of the split row
; MINTS T1Ledger16 (readout 021): @Op30_0580$qnv - the seg-30 additive home (true-split at the standing row
; start, zero image bytes, the 104 sec-2 edit class).
        PUBLIC  @Op30_0580$qnv
@Op30_0580$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh ; 0x0580 | st3@ (30,0x02d8) park @0x0588; st3@ (29,0x1779) park @0x0580
        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0589 | st3@ (30,0x0331) park @0x058c; st3@ (30,0x03f9) park @0x0590
        DD     FAR PTR @Op7_03ae$qnv ; 0x0594 st3@ (7,0x03ae) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h ; 0x0598 | st3@ (30,0x0527) park @0x0598; st3@ (4,0x2908) park @0x059c
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h ; 0x05a5 | st3@ (4,0x294a) park @0x05aa
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h ; 0x05b3 | st3@ (4,0x294a) park @0x05b8
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h ; 0x05c1
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh ; 0x05cf | st5@ (30,0x05aa) park @0x05da; st5@ (30,0x059c) park @0x05d2
        DB 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x05dd | st2@ (57,0x20b2) park @0x05e5; st5@ (30,0x05b8) park @0x05e2
        DB 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh ; 0x05eb | st2@ (30,0x059c) park @0x05f7; st3@ (1,0x4106) park @0x05f2
        DB 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh ; 0x05f9 | st3@ (55,0x0000) park @0x05fd; st5@ (30,0x05c6) park @0x05fa
        DB 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0607 | st3@ (34,0x0fa8) park @0x0612
        DB 000h, 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h ; 0x0615
        DB 00eh, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x0623 | st3@ (34,0x1486) park @0x062a
        DB 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0631 | st3@ (34,0x0fa8) park @0x063a
        DB 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h, 052h ; 0x063f
        DB 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x064d | st3@ (34,0x0f3c) park @0x0656
        DB 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech ; 0x065b
        DB 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh ; 0x0669
        DB 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh ; 0x0677 | st3@ (4,0x294a) park @0x0684; st3@ (4,0x2908) park @0x067a
        DB 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh ; 0x0685 | st3@ (4,0x294a) park @0x0692
        DB 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0693
        DB 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h ; 0x06a1 | st5@ (30,0x067a) park @0x06ac
        DB 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x06af | st2@ (57,0x20b2) park @0x06b7; st5@ (30,0x0692) park @0x06b4
        DB 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh ; 0x06bd | st2@ (30,0x059c) park @0x06c9; st3@ (1,0x4106) park @0x06c4
        DB 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh ; 0x06cb | st3@ (55,0x0000) park @0x06cf; st5@ (30,0x06a0) park @0x06cc
        DB 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h ; 0x06d9
        DB 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h ; 0x06e7 | st3@ (34,0x0e42) park @0x06ea
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h ; 0x06f5
        DB 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh ; 0x0703
        DB 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch ; 0x0711 | st3@ (34,0x0f3c) park @0x0715
        DB 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h ; 0x071f
        DB 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x072d

SEG30C  ENDS
        END
