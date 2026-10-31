; O15_0959.ASM - MAIN16.DLL ord-15 cell [0x0959,0x0c1e) (709 B of 8028; seg 15 gid 0x1070, fn [0x09bf,0x0aef) + fn [0x0b37,0x0c1e) + head run [0x0959,0x09bf) + run [0x0aef,0x0b37) - BYTE at the odd seam).
; Segment md5 aa1aa0490c03dab9228ec23dcaf7a99f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 40: st2 x4, st2+add x2, st3 x25, st5 x9; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG15C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG15C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0959 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG15C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG15C

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0959 | st3@ (4,0x2908) park @0x0963; st3@ (4,0x2908) park @0x0959
        DB 004h, 000h, 0deh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0ceh, 0ffh ; 0x0967 | st3@ (4,0x2908) park @0x096d
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0beh, 0ffh, 000h, 000h, 000h, 000h ; 0x0975 | st3@ (4,0x2908) park @0x0977
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h ; 0x0983 | st3@ (4,0x294a) park @0x0985
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h ; 0x0991 | st3@ (4,0x294a) park @0x0993
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0a0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x099f
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 010h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h ; 0x09ad | st5@ (15,0x0985) park @0x09b5; st5@ (15,0x0959) park @0x09ad
        DB 010h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x09bb | st2@ (57,0x07d4) park @0x09c0; st5@ (15,0x0993) park @0x09bd
        DB 0b8h, 062h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh ; 0x09c9 | st5@ (15,0x09a1) park @0x09d5; st2@ (15,0x0524) park @0x09d2; st3@ (1,0x4106) park @0x09cd
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 048h, 0c4h, 05eh ; 0x09d7 | st3@ (55,0x0000) park @0x09d8
        DB 00ah, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x09e5 | st3@ (12,0x0c1e) park @0x09ef
        DB 083h, 0c4h, 006h, 089h, 056h, 09eh, 089h, 046h, 09ch, 0c7h, 046h, 0ach, 006h, 000h ; 0x09f3
        DB 08bh, 046h, 00ah, 005h, 02ch, 000h, 0ffh, 076h, 00ch, 050h, 016h, 08bh, 046h, 09ch ; 0x0a01
        DB 005h, 00eh, 000h, 0ffh, 076h, 09eh, 050h, 016h, 01eh, 068h, 0d4h, 007h, 016h, 0c4h ; 0x0a0f
        DB 05eh, 00ah, 026h, 08bh, 047h, 044h, 005h, 019h, 000h, 026h, 0ffh, 077h, 046h, 050h ; 0x0a1d
        DB 08bh, 046h, 00ah, 005h, 01ch, 000h, 0ffh, 076h, 00ch, 050h, 016h, 08dh, 046h, 0eeh ; 0x0a2b
        DB 050h, 00eh, 0e8h, 02eh, 0fbh, 083h, 0c4h, 00ch, 08dh, 046h, 0eeh, 050h, 016h, 08dh ; 0x0a39
        DB 046h, 0deh, 050h, 00eh, 0e8h, 0afh, 0fch, 083h, 0c4h, 00ch, 08dh, 046h, 0deh, 050h ; 0x0a47
        DB 016h, 08dh, 046h, 0ceh, 050h, 00eh, 0e8h, 00eh, 0fbh, 083h, 0c4h, 00ch, 08dh, 046h ; 0x0a55
        DB 0ceh, 050h, 016h, 08dh, 046h, 0beh, 050h, 00eh, 0e8h, 0feh, 0fah, 083h, 0c4h, 00ch ; 0x0a63
        DB 06ah, 002h, 016h, 08dh, 046h, 0ceh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0a71 | st3@ (34,0x0f3c) park @0x0a79
        DB 006h, 06ah, 002h, 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0a7f | st3@ (34,0x0f3c) park @0x0a88
        DB 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0a8d | st3@ (34,0x0f3c) park @0x0a97
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0ach, 00eh, 000h, 016h, 08dh, 046h, 0beh, 050h, 0ffh ; 0x0a9b
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh ; 0x0aa9 | st3@ (34,0x0fa8) park @0x0aaf
        DB 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0ach, 016h, 000h, 052h, 050h, 06ah, 002h ; 0x0ab7
        DB 016h, 08dh, 046h, 0beh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h ; 0x0ac5 | st3@ (34,0x0f3c) park @0x0acb
        DB 046h, 0ach, 00eh, 000h, 083h, 046h, 0bah, 004h, 083h, 056h, 0bch, 000h, 08bh, 046h ; 0x0ad3
        DB 0a0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0ae1
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0aef | st3@ (4,0x2908) park @0x0aef
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0afd | st3@ (4,0x294a) park @0x0afd
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0b0b | st3@ (4,0x294a) park @0x0b0b
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0b19 | st5@ (15,0x0aef) park @0x0b25
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h ; 0x0b27 | st5@ (15,0x0afd) park @0x0b2d
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 0b2h ; 0x0b35 | st2@ (57,0x07d4) park @0x0b38; st5@ (15,0x0b0b) park @0x0b35
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh ; 0x0b43 | st3@ (55,0x0000) park @0x0b50; st5@ (15,0x0b19) park @0x0b4d; st2@ (15,0x0524) park @0x0b4a; st3@ (1,0x4106) park @0x0b45
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 048h, 0c4h, 05eh, 00ah, 026h ; 0x0b51
        DB 0c4h, 05fh, 044h, 026h, 0ffh, 077h, 015h, 06ah, 001h, 01eh, 068h, 0d6h, 007h, 016h ; 0x0b5f
        DB 08dh, 086h, 04ch, 0ffh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00eh, 089h ; 0x0b6d | st3@ (1,0x2bdf) park @0x0b73
        DB 046h, 0ceh, 083h, 07eh, 0ceh, 0ffh, 075h, 032h, 066h, 06ah, 000h, 06ah, 000h, 06ah ; 0x0b7b
        DB 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 016h, 08dh ; 0x0b89 | st5@ (8,0x1bf3) park @0x0b90; st2@ (8,0x1bf3) park @0x0b8d
        DB 046h, 0cch, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08dh, 046h, 0cch ; 0x0b97 | st3@ (54,0x0f2e) park @0x0b9b
        DB 016h, 050h, 068h, 000h, 000h, 068h, 0bfh, 01bh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0ba5 | st3@ (55,0x18c9) park @0x0bae; st2@ (8,0x1bbf) park @0x0ba8
        DB 0c4h, 01ah, 0c7h, 046h, 0dch, 006h, 000h, 016h, 08dh, 086h, 04ch, 0ffh, 050h, 016h ; 0x0bb3
        DB 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c7h, 046h ; 0x0bc1 | st3@ (34,0x0e42) park @0x0bc6
        DB 0dch, 00eh, 000h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0bcf
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h ; 0x0bdd | st3@ (34,0x0fa8) park @0x0bde
        DB 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h ; 0x0beb
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h ; 0x0bf9 | st3@ (34,0x0f3c) park @0x0bfa
        DB 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h ; 0x0c07
        DB 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0c15

SEG15C  ENDS
        END
