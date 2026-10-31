; O15_0E25.ASM - MAIN16.DLL ord-15 cell [0x0e25,0x1073) (590 B of 8028; seg 15 gid 0x1070, fn [0x0ee2,0x0f78) + fn [0x0fb4,0x1037) + head run [0x0e25,0x0ee2) + run [0x0f78,0x0fb4) + tail run [0x1037,0x1073) - BYTE at the odd seam).
; Segment md5 aa1aa0490c03dab9228ec23dcaf7a99f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 57: st2 x4, st3 x44, st5 x9; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG15C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG15C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0e25 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

        EXTRN   @Op2_1d86$qnv:FAR

SEG15C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG15C

; MINTS T3Ledger16 (readout 023): @Op15_0e25$qnv - additive home at
; the standing row start (zero image bytes).
        PUBLIC  @Op15_0e25$qnv
@Op15_0e25$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0e25 | st3@ (8,0x1f99) park @0x0e25
        DB 0ffh, 0ffh, 000h, 000h ; 0x0e2d | st3@ (15,0x0816) park @0x0e2d
        DD     FAR PTR @Op2_1d86$qnv ; 0x0e31 st3@ (2,0x1d86) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0e35 | st3@ (2,0x1793) park @0x0e3d; st3@ (2,0x17d2) park @0x0e39; st3@ (51,0x1e72) park @0x0e35
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x0e41 | st3@ (2,0x1902) park @0x0e4d; st3@ (2,0x18ed) park @0x0e49; st3@ (2,0x18d8) park @0x0e45; st3@ (2,0x17f2) park @0x0e41
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0e4f | st3@ (15,0x08a2) park @0x0e59; st3@ (2,0x1954) park @0x0e55; st3@ (2,0x1919) park @0x0e51
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x0e5d | st3@ (15,0x0ca9) park @0x0e69; st3@ (51,0x1784) park @0x0e65; st3@ (21,0x19ce) park @0x0e61; st3@ (2,0x1b92) park @0x0e5d
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0e6b | st3@ (9,0x0a26) park @0x0e75; st3@ (15,0x0c81) park @0x0e71; st3@ (51,0x1821) park @0x0e6d
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 018h, 000h ; 0x0e79 | st3@ (15,0x09bf) park @0x0e81; st3@ (15,0x0b37) park @0x0e7d; st3@ (9,0x0c1a) park @0x0e79
        DB 05ch, 000h, 0ffh, 0ffh, 000h, 000h, 08bh, 0dch, 036h, 083h, 047h, 004h, 0e8h, 0eah ; 0x0e87 | st3@ (15,0x0e8d) park @0x0e89
        DB 0ffh, 0ffh, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h ; 0x0e95 | st3@ (15,0x0816) park @0x0e95; st3@ (4,0x2908) park @0x0e9a
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h ; 0x0ea3 | st3@ (4,0x294a) park @0x0ea8
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h ; 0x0eb1 | st3@ (4,0x294a) park @0x0eb6
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h ; 0x0ebf
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh ; 0x0ecd | st5@ (15,0x0ea8) park @0x0ed8; st5@ (15,0x0e9a) park @0x0ed0
        DB 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x0edb | st2@ (57,0x07f4) park @0x0ee3; st5@ (15,0x0eb6) park @0x0ee0
        DB 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh ; 0x0ee9 | st2@ (15,0x0e9a) park @0x0ef5; st3@ (1,0x4106) park @0x0ef0
        DB 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh ; 0x0ef7 | st3@ (55,0x0000) park @0x0efb; st5@ (15,0x0ec4) park @0x0ef8
        DB 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0f05 | st3@ (34,0x0fa8) park @0x0f10
        DB 000h, 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h ; 0x0f13
        DB 00eh, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x0f21 | st3@ (34,0x1486) park @0x0f28
        DB 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0f2f | st3@ (34,0x0fa8) park @0x0f38
        DB 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h, 052h ; 0x0f3d
        DB 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0f4b | st3@ (34,0x0f3c) park @0x0f54
        DB 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech ; 0x0f59
        DB 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh ; 0x0f67
        DB 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh ; 0x0f75 | st3@ (4,0x294a) park @0x0f82; st3@ (4,0x2908) park @0x0f78
        DB 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh ; 0x0f83 | st3@ (4,0x294a) park @0x0f90
        DB 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0f91
        DB 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h ; 0x0f9f | st5@ (15,0x0f78) park @0x0faa
        DB 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x0fad | st2@ (57,0x07f4) park @0x0fb5; st5@ (15,0x0f90) park @0x0fb2
        DB 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh ; 0x0fbb | st2@ (15,0x0e9a) park @0x0fc7; st3@ (1,0x4106) park @0x0fc2
        DB 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh ; 0x0fc9 | st3@ (55,0x0000) park @0x0fcd; st5@ (15,0x0f9e) park @0x0fca
        DB 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h ; 0x0fd7
        DB 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h ; 0x0fe5 | st3@ (34,0x0e42) park @0x0fe8
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h ; 0x0ff3
        DB 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh ; 0x1001
        DB 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch ; 0x100f | st3@ (34,0x0f3c) park @0x1013
        DB 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h ; 0x101d
        DB 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh ; 0x102b | st3@ (4,0x2908) park @0x1037
        DB 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h ; 0x1039 | st3@ (4,0x294a) park @0x1041
        DB 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h ; 0x1047 | st3@ (4,0x294a) park @0x104f
        DB 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh ; 0x1055
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h ; 0x1063 | st5@ (15,0x1037) park @0x1069
        DB 0ffh, 0ffh                                      ; 0x1071 | st5@ (15,0x104f) park @0x1071

SEG15C  ENDS
        END
