; O14_0000.ASM - MAIN16.DLL ord-14 cell [0x0000,0x0219) (537 B of 7953; seg 14 gid 0x1068, fn [0x0000,0x0015) + fn [0x0015,0x0060) + fn [0x0060,0x0089) + fn [0x0089,0x00e8) + fn [0x00e8,0x01c0) + fn [0x01c0,0x0219)).
; Segment md5 54c773c0c859156a9d09401837326f38. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 20: st2 x6, st2+add x1, st3 x13; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG14C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0000 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG14C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG14C

; MINTS T2Ledger16 (readout 022): @Op14_0000$qnv - the seg-14 offset-0 fold base
; (zero image bytes: PUBLIC + LABEL at the cell start).
        PUBLIC  @Op14_0000$qnv
@Op14_0000$qnv  LABEL   BYTE

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0000 | st3@ (1,0x4106) park @0x000d; st2@ (57,0x07b6) park @0x0001
        DB 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x000e | st2@ (57,0x07b6) park @0x0016
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 08bh, 046h ; 0x001c | st3@ (1,0x4106) park @0x0023
        DB 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h ; 0x002a
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh ; 0x0038 | st3@ (5,0x0b5b) park @0x003c
        DB 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 083h, 0f8h, 0ffh, 074h, 005h, 0b8h, 001h ; 0x0046
        DB 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x0054 | st2@ (57,0x07b6) park @0x0061
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x0062 | st3@ (1,0x4106) park @0x006d
        DB 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x0070
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x007e | st3@ (5,0x0b5b) park @0x007e; st2@ (57,0x07b6) park @0x008a
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h ; 0x008c | st3@ (1,0x4106) park @0x0097
        DB 000h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 022h, 0c4h, 05eh, 006h ; 0x009a
        DB 026h, 0c4h, 05fh, 008h, 08bh, 046h, 0fah, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h, 0ffh ; 0x00a8
        DB 077h, 002h, 026h, 0ffh, 037h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h ; 0x00b6 | st3@ (1,0x3f8a) park @0x00bc
        DB 0ffh, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h ; 0x00c4
        DB 0fah, 077h, 0d0h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 004h, 000h, 000h, 000h ; 0x00d2
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x00e0 | st2@ (57,0x07b6) park @0x00e9
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 066h ; 0x00ee | st3@ (1,0x4106) park @0x00f6
        DB 08bh, 046h, 00ah, 066h, 03bh, 046h, 006h, 00fh, 084h, 0abh, 000h, 0c4h, 05eh, 00ah ; 0x00fc
        DB 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 00ch, 076h ; 0x010a
        DB 041h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h, 066h, 026h ; 0x0118
        DB 089h, 047h, 00ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h ; 0x0126
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; 0x0134 | st3@ (1,0x3f8a) park @0x0135
        DB 00ch, 0c1h, 0e0h, 002h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 0c4h ; 0x0142 | st3@ (1,0x4080) park @0x0148
        DB 05eh, 006h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h, 0c4h, 05eh, 00ah, 066h ; 0x0150
        DB 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 004h, 066h, 0c7h ; 0x015e
        DB 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 030h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh ; 0x016c
        DB 008h, 08bh, 046h, 0fah, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h, 08bh, 047h, 002h, 026h ; 0x017a
        DB 08bh, 017h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 08bh, 076h, 0fah, 0c1h, 0e6h ; 0x0188
        DB 002h, 003h, 0deh, 026h, 089h, 047h, 002h, 026h, 089h, 017h, 066h, 0ffh, 046h, 0fah ; 0x0196
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 0fah, 077h, 0c2h ; 0x01a4
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x01b2
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x01c0 | st3@ (1,0x4106) park @0x01cd; st2@ (57,0x07b6) park @0x01c1
        DB 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h ; 0x01ce
        DB 083h, 07eh, 006h, 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h ; 0x01dc | st2@ (13,0x12b2) park @0x01e9
        DB 000h, 026h, 0c7h, 007h, 0bah, 012h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x01ea
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh ; 0x01f8 | st3@ (5,0x07e8) park @0x01f9
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x0206 | st3@ (1,0x3f8a) park @0x020d
        DB 05eh, 01fh, 05dh, 04dh, 0cbh                    ; 0x0214

SEG14C  ENDS
        END
