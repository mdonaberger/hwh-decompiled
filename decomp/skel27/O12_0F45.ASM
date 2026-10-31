; O12_0F45.ASM - MAIN16.DLL ord-12 cell [0x0f45,0x1199) (596 B of 8139; seg 12 gid 0x1058, fn [0x0ff0,0x1148) + fn [0x1148,0x1176) + fn [0x1176,0x1199) + head run [0x0f45,0x0ff0) - BYTE at the odd seam).
; Segment md5 cb71a503d44326a33c103b3e897d52cc. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 24: st2 x4, st2+add x2, st3 x15, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG12C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG12C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0f45 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG12C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG12C

        DB 076h, 0cah, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 041h, 005h, 040h, 000h, 026h, 0ffh ; 0x0f45
        DB 077h, 043h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h ; 0x0f53 | st3@ (24,0x0ec1) park @0x0f57
        DB 026h, 089h, 057h, 053h, 026h, 089h, 047h, 051h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x0f61
        DB 041h, 026h, 08bh, 047h, 01eh, 0c4h, 05eh, 006h, 026h, 089h, 047h, 035h, 0c4h, 05eh ; 0x0f6f
        DB 006h, 026h, 08bh, 047h, 035h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 037h, 0c4h, 05eh ; 0x0f7d
        DB 006h, 066h, 026h, 00fh, 0bfh, 047h, 033h, 066h, 089h, 046h, 0c6h, 066h, 0ffh, 076h ; 0x0f8b
        DB 0c6h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 041h, 005h, 050h, 000h, 026h, 0ffh, 077h ; 0x0f99
        DB 043h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h ; 0x0fa7 | st3@ (24,0x0ec1) park @0x0faa
        DB 089h, 057h, 057h, 026h, 089h, 047h, 055h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h ; 0x0fb5
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh ; 0x0fc3 | st3@ (4,0x294a) park @0x0fcc
        DB 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch ; 0x0fd1
        DB 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h ; 0x0fdf
        DB 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x0fed | st2@ (57,0x0620) park @0x0ff1; st5@ (12,0x0fcc) park @0x0fee
        DB 030h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah ; 0x0ffb | st5@ (12,0x0fda) park @0x1006; st2@ (12,0x0000) park @0x1003; st3@ (1,0x4106) park @0x0ffe
        DB 0ffh, 0ffh, 000h, 000h, 08bh, 046h, 006h, 005h, 019h, 000h, 0ffh, 076h, 008h, 050h ; 0x1009 | st3@ (55,0x0000) park @0x1009
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0dah, 089h, 046h, 0d8h ; 0x1017 | st3@ (34,0x1a28) park @0x1018
        DB 066h, 068h, 080h, 000h, 000h, 000h, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h ; 0x1025
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 066h ; 0x1033 | st3@ (34,0x13e5) park @0x1036
        DB 026h, 08bh, 047h, 00ch, 066h, 089h, 046h, 0d4h, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; 0x1041
        DB 029h, 089h, 046h, 0d2h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 033h, 0c4h, 05eh, 006h ; 0x104f
        DB 026h, 0ffh, 077h, 031h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02fh, 0c4h, 05eh, 006h ; 0x105d
        DB 026h, 0ffh, 077h, 02dh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02bh, 0ffh, 076h, 0d2h ; 0x106b
        DB 0c4h, 05eh, 0d8h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 05eh, 006h ; 0x1079
        DB 026h, 0ffh, 077h, 017h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 015h, 01eh, 068h, 013h ; 0x1087
        DB 007h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1095 | st3@ (1,0x2bdf) park @0x109d
        DB 01ch, 089h, 046h, 0d0h, 083h, 07eh, 0d0h, 0ffh, 075h, 032h, 066h, 06ah, 000h, 06ah ; 0x10a3
        DB 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h ; 0x10b1 | st5@ (8,0x1bf3) park @0x10ba; st2@ (8,0x1bf3) park @0x10b7
        DB 016h, 08dh, 046h, 0ceh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08dh ; 0x10bf | st3@ (54,0x0f2e) park @0x10c5
        DB 046h, 0ceh, 016h, 050h, 068h, 000h, 000h, 068h, 0bfh, 01bh, 09ah, 0ffh, 0ffh, 000h ; 0x10cd | st3@ (55,0x18c9) park @0x10d8; st2@ (8,0x1bbf) park @0x10d2
        DB 000h, 083h, 0c4h, 01ah, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h, 008h, 050h ; 0x10db
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h, 08bh, 046h, 0d8h, 066h, 089h ; 0x10e9 | st3@ (34,0x1668) park @0x10ea
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch ; 0x10f7
        DB 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h ; 0x1105 | st3@ (55,0x030b) park @0x1109
        DB 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 06ah, 003h ; 0x1113
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x1121
        DB 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 046h, 0dch ; 0x112f
        DB 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x113d | st2@ (57,0x0620) park @0x1149
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x114b | st3@ (1,0x4106) park @0x1155
        DB 06ah, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 015h, 0ffh, 036h, 04ah, 04fh, 0ffh ; 0x1159
        DB 036h, 048h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh ; 0x1167 | st3@ (6,0x0e3e) park @0x116b
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x1175 | st2@ (57,0x0620) park @0x1177
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 043h, 026h, 08bh, 047h ; 0x1183 | st3@ (1,0x4106) park @0x1183
        DB 041h, 005h, 040h, 000h, 01fh, 05dh, 04dh, 0cbh  ; 0x1191

SEG12C  ENDS
        END
