; O15_0000.ASM - MAIN16.DLL ord-15 cell [0x0000,0x0235) (565 B of 8028; seg 15 gid 0x1070, fn [0x0000,0x0015) + fn [0x0039,0x0084) + fn [0x0084,0x00ad) + fn [0x00ad,0x015d) + fn [0x015d,0x0235) + run [0x0015,0x0039)).
; Segment md5 aa1aa0490c03dab9228ec23dcaf7a99f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 18: st2 x6, st3 x12; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG15C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG15C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0000 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG15C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG15C

; MINTS T1Ledger16 (readout 021): @Op15_0000$qnv - the seg-15 offset-0 cross anchor home
; (zero image bytes: one PUBLIC + one LABEL line, the O8_0000
; cell-start mint precedent).
        PUBLIC  @Op15_0000$qnv
@Op15_0000$qnv  LABEL   BYTE

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0000 | st3@ (1,0x4106) park @0x000d; st2@ (57,0x07b6) park @0x0001
        DB 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah ; 0x000e | st3@ (14,0x11a2) park @0x0015
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h ; 0x001c
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 015h ; 0x002a
        DB 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0038 | st2@ (57,0x07b6) park @0x003a
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh ; 0x0046 | st3@ (1,0x4106) park @0x0047
        DB 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh ; 0x0054 | st3@ (5,0x0b5b) park @0x0060
        DB 000h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h ; 0x0062
        DB 066h, 083h, 0f8h, 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh ; 0x0070
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x007e | st2@ (57,0x07b6) park @0x0085
        DB 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x008c | st3@ (1,0x4106) park @0x0091
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x009a | st3@ (5,0x0b5b) park @0x00a2
        DB 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x00a8 | st2@ (57,0x07b6) park @0x00ae
        DB 0d8h, 0b8h, 026h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 023h ; 0x00b6 | st2@ (15,0x0000) park @0x00c0; st3@ (1,0x4106) park @0x00bb
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c7h, 046h, 0d8h, 000h, 000h, 000h, 000h ; 0x00c4 | st3@ (55,0x0000) park @0x00c6
        DB 0ebh, 061h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 08bh, 046h, 0d8h, 0c1h, 0e0h ; 0x00d2
        DB 002h, 003h, 0d8h, 026h, 08bh, 047h, 002h, 026h, 08bh, 017h, 089h, 046h, 0fch, 089h ; 0x00e0
        DB 056h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch ; 0x00ee
        DB 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h ; 0x00fc | st3@ (55,0x030b) park @0x0100
        DB 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 06ah, 003h ; 0x010a
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x0118
        DB 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 066h, 0ffh, 046h ; 0x0126
        DB 0d8h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 0d8h, 077h ; 0x0134
        DB 091h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 004h, 000h, 000h, 000h, 000h, 08bh ; 0x0142
        DB 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x0150
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh ; 0x015e | st3@ (1,0x4106) park @0x016b; st2@ (57,0x07b6) park @0x015e
        DB 0ffh, 000h, 000h, 056h, 066h, 08bh, 046h, 00ah, 066h, 03bh, 046h, 006h, 00fh, 084h ; 0x016c
        DB 0abh, 000h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h, 066h ; 0x017a
        DB 026h, 03bh, 047h, 00ch, 076h, 041h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch ; 0x0188
        DB 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x0196
        DB 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h ; 0x01a4 | st3@ (1,0x3f8a) park @0x01aa
        DB 05eh, 006h, 026h, 08bh, 047h, 00ch, 0c1h, 0e0h, 002h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x01b2 | st3@ (1,0x4080) park @0x01bd
        DB 000h, 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h ; 0x01c0
        DB 008h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h ; 0x01ce
        DB 089h, 047h, 004h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 030h, 0c4h ; 0x01dc
        DB 05eh, 00ah, 026h, 0c4h, 05fh, 008h, 08bh, 046h, 0fah, 0c1h, 0e0h, 002h, 003h, 0d8h ; 0x01ea
        DB 026h, 08bh, 047h, 002h, 026h, 08bh, 017h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h ; 0x01f8
        DB 08bh, 076h, 0fah, 0c1h, 0e6h, 002h, 003h, 0deh, 026h, 089h, 047h, 002h, 026h, 089h ; 0x0206
        DB 017h, 066h, 0ffh, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h ; 0x0214
        DB 03bh, 046h, 0fah, 077h, 0c2h, 08bh, 056h, 008h, 08bh, 046h, 006h, 05eh, 08dh, 066h ; 0x0222
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                    ; 0x0230

SEG15C  ENDS
        END
