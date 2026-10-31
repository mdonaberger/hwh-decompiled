; O37_1E0F.ASM - MAIN16.DLL ord-37 cell [0x1e0f,0x210f) (768 B of 8463; seg 37 gid 0x1120, fn [0x1e0f,0x1ebc) + fn [0x1ebc,0x1f74) + fn [0x1f74,0x2000) + tail run [0x2000,0x210f) - BYTE at the odd seam, segment total 8463 odd).
; Segment md5 6adcd4586f0a2a24b5253ec25410c987. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 39: st2 x3, st3 x36; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG37C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG37C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1e0f ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

        EXTRN   @Op7_09ff$qnv:FAR

SEG37C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG37C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h, 09ah ; 0x1e0f | st2@ (57,0x26f0) park @0x1e10
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 08bh, 07eh, 00ah, 033h, 0f6h, 057h, 0c4h, 05eh ; 0x1e1d | st3@ (1,0x4106) park @0x1e1d
        DB 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1e2b | st3@ (40,0x0cad) park @0x1e35
        DB 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 03ch ; 0x1e39
        DB 0efh, 083h, 0c4h, 00ah, 003h, 0f0h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h ; 0x1e47
        DB 0ebh, 04ch, 066h, 08bh, 046h, 0fah, 066h, 089h, 046h, 0f2h, 066h, 0ffh, 076h, 0f2h ; 0x1e55
        DB 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x1e63 | st3@ (24,0x0ec1) park @0x1e6e
        DB 000h, 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 066h ; 0x1e71
        DB 026h, 08bh, 087h, 095h, 000h, 066h, 089h, 046h, 0eeh, 057h, 0ffh, 076h, 0f0h, 0ffh ; 0x1e7f
        DB 076h, 0eeh, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1e8d | st3@ (11,0x098f) park @0x1e96
        DB 0c4h, 00ah, 003h, 0f0h, 066h, 0ffh, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x1e9b
        DB 047h, 01ch, 066h, 03bh, 046h, 0fah, 077h, 0a6h, 08bh, 0c6h, 05fh, 05eh, 08dh, 066h ; 0x1ea9
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1eb7 | st2@ (57,0x26f0) park @0x1ebd
        DB 0d8h, 0b8h, 010h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 08bh, 07eh, 00eh ; 0x1ec5 | st3@ (1,0x4106) park @0x1eca
        DB 033h, 0f6h, 057h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h ; 0x1ed3
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 008h, 0ffh ; 0x1ee1 | st3@ (40,0x0cad) park @0x1ee2
        DB 076h, 006h, 00eh, 0e8h, 08fh, 0eeh, 083h, 0c4h, 00ah, 003h, 0f0h, 066h, 0c7h, 046h ; 0x1eef
        DB 0fah, 000h, 000h, 000h, 000h, 0ebh, 057h, 066h, 08bh, 046h, 0fah, 066h, 089h, 046h ; 0x1efd
        DB 0f2h, 066h, 0ffh, 076h, 0f2h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh ; 0x1f0b | st3@ (24,0x0f0e) park @0x1f17
        DB 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x1f19
        DB 0e8h, 0eah, 0f8h, 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh ; 0x1f27
        DB 0f6h, 066h, 026h, 08bh, 087h, 095h, 000h, 066h, 089h, 046h, 0eeh, 057h, 0ffh, 076h ; 0x1f35
        DB 0f0h, 0ffh, 076h, 0eeh, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h ; 0x1f43 | st3@ (11,0x098f) park @0x1f4e
        DB 000h, 083h, 0c4h, 00ah, 003h, 0f0h, 066h, 0ffh, 046h, 0fah, 0c4h, 05eh, 00ah, 066h ; 0x1f51
        DB 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 0fah, 077h, 09bh, 08bh, 0c6h, 05fh, 05eh ; 0x1f5f
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x1f6d | st2@ (57,0x26f0) park @0x1f75
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 08bh ; 0x1f7b | st3@ (1,0x4106) park @0x1f82
        DB 07eh, 00eh, 033h, 0f6h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x1f89
        DB 076h, 006h, 00eh, 0e8h, 077h, 0f8h, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h ; 0x1f97
        DB 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 00ch, 01eh, 068h, 0d0h, 028h, 09ah, 0ffh ; 0x1fa5 | st3@ (29,0x1a6d) park @0x1fb2
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 057h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah ; 0x1fb3
        DB 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h ; 0x1fc1 | st3@ (40,0x0cad) park @0x1fc6
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0abh, 0edh, 083h, 0c4h, 00ah, 003h ; 0x1fcf
        DB 0f0h, 057h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x1fdd
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 003h, 0f0h, 08bh, 0c6h, 05fh, 05eh ; 0x1feb | st3@ (11,0x098f) park @0x1fec
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh ; 0x1ff9 | st3@ (11,0x29a0) park @0x2006
        DB 0ffh, 000h, 000h, 043h, 068h, 061h, 072h, 061h, 063h, 074h, 065h, 072h, 049h, 06dh ; 0x2007
        DB 061h, 067h, 065h, 020h, 02ah, 000h                                               ; 0x2015 | st3@ (37,0x202b) park @0x201b
; MINTS TQ5B (readout 028): @Op37_201b$qnv @0x201b (true-split home;
; zero image bytes - the tail stays DB-verbatim).
        PUBLIC  @Op37_201b$qnv
@Op37_201b$qnv  LABEL   BYTE
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                                   ; 0x201b (split tail)
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 010h, 000h, 003h, 000h, 026h, 000h ; 0x2023 | st3@ (38,0x00ad) park @0x2027; st3@ (38,0x0235) park @0x2023
        DB 000h, 000h, 077h, 010h, 042h, 000h, 04eh, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2031
        DB 000h, 000h, 000h, 000h, 000h, 000h, 006h, 000h, 006h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x203f | st3@ (38,0x0235) park @0x2049
        DB 005h, 000h, 052h, 000h, 044h, 079h, 06eh, 052h, 065h, 066h, 041h, 072h, 072h, 061h ; 0x204d
        DB 079h, 03ch, 043h, 068h, 061h, 072h, 061h, 063h, 074h, 065h, 072h, 049h, 06dh, 061h ; 0x205b
        DB 067h, 065h, 03eh, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h ; 0x2069 | st3@ (4,0x2d35) park @0x206d
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; pre-split piece
; MINTS T4T5Ledger16 (readout 024/025): @Op37_2081$qnv - true-split at the
; additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op37_2081$qnv
@Op37_2081$qnv:
        DB 0ffh, 0ffh, 000h, 000h ; 0x2077 | st3@ (37,0x20b1) park @0x2081

        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x2085 | st3@ (37,0x05ee) park @0x2089; st3@ (37,0x1120) park @0x208d
        DD     FAR PTR @Op7_09ff$qnv ; 0x2091 st3@ (7,0x09ff) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x2095 | st3@ (37,0x18ea) park @0x209d; st3@ (7,0x0977) park @0x2099; st3@ (37,0x1981) park @0x2095
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x20a1 | st3@ (37,0x0a16) park @0x20ad; st3@ (37,0x0a9f) park @0x20a9; st3@ (7,0x09dc) park @0x20a5; st3@ (7,0x09bb) park @0x20a1
        DB 000h, 000h, 0a6h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02ch, 000h ; 0x20af
        DB 038h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x20bd
        DB 018h, 000h, 018h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 03ch, 000h, 053h, 074h ; 0x20cb | st3@ (37,0x05ee) park @0x20cf
        DB 061h, 067h, 065h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h ; 0x20d9 | st3@ (4,0x2b4f) park @0x20dd
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 018h, 000h, 0ffh, 0ffh ; 0x20e7 | st3@ (29,0x188d) park @0x20f3; st3@ (37,0x202b) park @0x20ed
        DB 000h, 000h, 028h, 000h, 0ffh, 0ffh, 000h, 000h, 03ah, 000h, 0ffh, 0ffh, 000h, 000h ; 0x20f5 | st3@ (16,0x09f6) park @0x20ff; st3@ (4,0x2a35) park @0x20f9
        DB 049h, 000h, 0ffh, 0ffh, 000h, 000h, 06fh, 000h, 000h, 000h, 000h, 000h ; 0x2103 | st3@ (16,0x09f6) park @0x2105

SEG37C  ENDS
        END
