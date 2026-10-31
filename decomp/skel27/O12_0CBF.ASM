; O12_0CBF.ASM - MAIN16.DLL ord-12 cell [0x0cbf,0x0f45) (646 B of 8139; seg 12 gid 0x1058, fn [0x0ce3,0x0f45) + head run [0x0cbf,0x0ce3) - BYTE at the odd seam).
; Segment md5 cb71a503d44326a33c103b3e897d52cc. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 23: st2 x2, st2+add x2, st3 x16, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG12C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG12C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0cbf ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG12C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG12C

        DB 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0cbf | st3@ (4,0x294a) park @0x0cbf
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0ccd
        DB 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x0cdb | st2@ (57,0x0620) park @0x0ce4; st5@ (12,0x0cbf) park @0x0ce1
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 0b8h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h ; 0x0ce9 | st3@ (1,0x4106) park @0x0cf1
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0beh, 020h, 006h ; 0x0cf7 | st3@ (55,0x0000) park @0x0cfe; st5@ (12,0x0ccd) park @0x0cfb; st2@ (12,0x0000) park @0x0cf8
        DB 08dh, 0beh, 046h, 0ffh, 016h, 007h, 0fch, 0b9h, 040h, 000h, 0f3h, 0a5h, 08bh, 046h ; 0x0d05
        DB 006h, 005h, 033h, 000h, 0ffh, 076h, 008h, 050h, 08bh, 046h, 006h, 005h, 031h, 000h ; 0x0d13
        DB 0ffh, 076h, 008h, 050h, 08bh, 046h, 006h, 005h, 02fh, 000h, 0ffh, 076h, 008h, 050h ; 0x0d21
        DB 08bh, 046h, 006h, 005h, 02dh, 000h, 0ffh, 076h, 008h, 050h, 08bh, 046h, 006h, 005h ; 0x0d2f
        DB 02bh, 000h, 0ffh, 076h, 008h, 050h, 016h, 08dh, 046h, 0d8h, 050h, 016h, 08dh, 086h ; 0x0d3d
        DB 046h, 0ffh, 050h, 08bh, 046h, 006h, 005h, 017h, 000h, 0ffh, 076h, 008h, 050h, 08bh ; 0x0d4b
        DB 046h, 006h, 005h, 015h, 000h, 0ffh, 076h, 008h, 050h, 01eh, 068h, 0e7h, 006h, 0c4h ; 0x0d59
        DB 05eh, 006h, 026h, 0ffh, 077h, 00eh, 026h, 0ffh, 077h, 00ch, 09ah, 0ffh, 0ffh, 000h ; 0x0d67 | st3@ (1,0x2c65) park @0x0d72
        DB 000h, 083h, 0c4h, 02ch, 089h, 046h, 0dah, 083h, 07eh, 0dah, 009h, 074h, 032h, 066h ; 0x0d75
        DB 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh ; 0x0d83 | st5@ (8,0x1a05) park @0x0d8f; st2@ (8,0x1a05) park @0x0d8c
        DB 066h, 06ah, 000h, 016h, 08dh, 046h, 0d6h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0d91 | st3@ (54,0x0eeb) park @0x0d9a
        DB 0c4h, 004h, 08dh, 046h, 0d6h, 016h, 050h, 068h, 000h, 000h, 068h, 0d1h, 019h, 09ah ; 0x0d9f | st2@ (8,0x19d1) park @0x0da7
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ah, 0c4h, 01eh, 048h, 04fh, 026h, 083h, 0bfh ; 0x0dad | st3@ (55,0x18c9) park @0x0dad
        DB 017h, 001h, 064h, 075h, 05ah, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 017h, 000h, 075h ; 0x0dbb
        DB 014h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 02bh, 01ah, 000h, 0c4h, 05eh, 006h, 026h ; 0x0dc9
        DB 0c7h, 047h, 02dh, 002h, 000h, 0ebh, 034h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02bh ; 0x0dd7
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 047h ; 0x0de5 | st3@ (33,0x0bf2) park @0x0de6
        DB 02bh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02dh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0df3 | st3@ (18,0x1e60) park @0x0dfc
        DB 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 02dh, 0c4h, 05eh, 006h, 026h, 083h ; 0x0e01
        DB 047h, 017h, 00ch, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 014h, 001h, 0c4h, 05eh, 006h ; 0x0e0f
        DB 026h, 0ffh, 077h, 017h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 0c4h, 05eh ; 0x0e1d | st3@ (14,0x0dfc) park @0x0e22
        DB 006h, 026h, 089h, 057h, 043h, 026h, 089h, 047h, 041h, 016h, 08dh, 086h, 046h, 0ffh ; 0x0e2b
        DB 050h, 08bh, 046h, 006h, 005h, 019h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x0e39 | st3@ (34,0x10a6) park @0x0e45
        DB 000h, 000h, 083h, 0c4h, 008h, 08bh, 046h, 006h, 005h, 019h, 000h, 0ffh, 076h, 008h ; 0x0e47
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0d4h, 089h, 046h ; 0x0e55 | st3@ (34,0x1c0f) park @0x0e57
        DB 0d2h, 066h, 08bh, 046h, 0d2h, 066h, 089h, 046h, 0ceh, 0c4h, 05eh, 0ceh, 026h, 0ffh ; 0x0e63
        DB 077h, 00ah, 026h, 0ffh, 077h, 008h, 08bh, 046h, 006h, 005h, 019h, 000h, 0ffh, 076h ; 0x0e71
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 08bh, 046h, 0d2h ; 0x0e7f | st3@ (34,0x10a6) park @0x0e82
        DB 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh ; 0x0e8d
        DB 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h ; 0x0e9b | st3@ (55,0x030b) park @0x0ea1
        DB 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h ; 0x0ea9
        DB 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh ; 0x0eb7
        DB 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 0c4h ; 0x0ec5
        DB 05eh, 006h, 08bh, 046h, 0d8h, 026h, 089h, 047h, 029h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x0ed3
        DB 077h, 02bh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h ; 0x0ee1 | st3@ (33,0x0af5) park @0x0ee4
        DB 089h, 057h, 047h, 026h, 089h, 047h, 045h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02dh ; 0x0eef
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h ; 0x0efd | st3@ (18,0x1d63) park @0x0efe
        DB 04bh, 026h, 089h, 047h, 049h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02fh, 09ah, 0ffh ; 0x0f0b | st3@ (49,0x0f9c) park @0x0f18
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 04fh, 026h ; 0x0f19
        DB 089h, 047h, 04dh, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 017h, 000h, 00fh, 084h, 086h ; 0x0f27
        DB 000h, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 031h, 066h, 089h, 046h, 0cah ; 0x0f35
        DB 066h, 0ffh                                      ; 0x0f43

SEG12C  ENDS
        END
