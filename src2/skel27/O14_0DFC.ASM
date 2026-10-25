; O14_0DFC.ASM - MAIN16.DLL ord-14 cell [0x0dfc,0x10b1) (693 B of 7953; seg 14 gid 0x1068, fn [0x0dfc,0x0e28) + fn [0x0e28,0x0e9a) + fn [0x0e9a,0x10b1)).
; Segment md5 54c773c0c859156a9d09401837326f38. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 31: st2 x3, st3 x28; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG14C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0dfc even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG14C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG14C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0dfc | st3@ (1,0x4106) park @0x0e09; st2@ (57,0x07b6) park @0x0dfd
        DB 0ffh, 000h, 000h, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 006h, 0ffh, 036h, 046h, 04fh ; 0x0e0a
        DB 0ffh, 036h, 044h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 01fh, 05dh ; 0x0e18 | st3@ (24,0x07a5) park @0x0e1d
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x0e26 | st2@ (57,0x07b6) park @0x0e29
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 033h, 0ffh, 033h, 0f6h, 033h, 0ffh ; 0x0e34 | st3@ (1,0x4106) park @0x0e36
        DB 0ebh, 03ch, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah ; 0x0e42
        DB 0ffh, 036h, 06ah, 050h, 0ffh, 036h, 068h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0e50 | st3@ (24,0x0ec1) park @0x0e59
        DB 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 06ah ; 0x0e5e
        DB 000h, 0ffh, 036h, 046h, 04fh, 0ffh, 036h, 044h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0e6c | st3@ (24,0x0727) park @0x0e76
        DB 083h, 0c4h, 00ah, 003h, 0f8h, 046h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 01eh, 068h, 050h ; 0x0e7a
        DB 066h, 026h, 03bh, 047h, 004h, 072h, 0b5h, 08bh, 0c7h, 05fh, 05eh, 08dh, 066h, 0feh ; 0x0e88
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0e96 | st2@ (57,0x07b6) park @0x0e9b
        DB 0b8h, 006h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 0c4h, 05eh, 006h, 08bh ; 0x0ea4 | st3@ (1,0x4106) park @0x0ea8
        DB 046h, 00ah, 026h, 089h, 047h, 008h, 06ah, 000h, 066h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x0eb2
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0ec0 | st3@ (7,0x0dcf) park @0x0ec8
        DB 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0ece | st3@ (7,0x0f37) park @0x0ed6
        DB 004h, 052h, 050h, 08bh, 046h, 006h, 005h, 00eh, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x0edc
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x0eea | st3@ (34,0x10a6) park @0x0eea
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 020h ; 0x0ef8 | st3@ (7,0x0e5e) park @0x0ef8
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x0f06 | st3@ (7,0x0e5e) park @0x0f0d
        DB 0c4h, 05eh, 006h, 026h, 089h, 047h, 022h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x0f14
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 024h ; 0x0f22 | st3@ (7,0x0e5e) park @0x0f22
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x0f30 | st3@ (7,0x0e5e) park @0x0f37
        DB 0c4h, 05eh, 006h, 026h, 089h, 047h, 026h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x0f3e
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 028h ; 0x0f4c | st3@ (7,0x0e5e) park @0x0f4c
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x0f5a | st3@ (7,0x0e5e) park @0x0f61
        DB 0c4h, 05eh, 006h, 026h, 089h, 047h, 02ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x0f68
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 02ch ; 0x0f76 | st3@ (7,0x0e5e) park @0x0f76
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x0f84 | st3@ (7,0x0e5e) park @0x0f8b
        DB 0c4h, 05eh, 006h, 026h, 089h, 047h, 02eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x0f92
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 0f8h, 08bh, 046h, 00ah, 06bh, 0c0h ; 0x0fa0 | st3@ (7,0x0e5e) park @0x0fa0
        DB 064h, 089h, 046h, 0fch, 0beh, 001h, 000h, 0ebh, 02dh, 08bh, 046h, 0fch, 003h, 0c6h ; 0x0fae
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fah, 089h, 046h ; 0x0fbc | st3@ (15,0x1bf2) park @0x0fbe
        DB 0f8h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 08bh, 046h, 006h, 005h, 030h, 000h, 0ffh ; 0x0fca
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 046h, 03bh, 0f7h ; 0x0fd8 | st3@ (5,0x095b) park @0x0fdc
        DB 07eh, 0cfh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0fe6 | st3@ (7,0x0e5e) park @0x0fef
        DB 0c4h, 004h, 08bh, 0f8h, 08bh, 046h, 00ah, 06bh, 0c0h, 064h, 089h, 046h, 0fch, 033h ; 0x0ff4
        DB 0f6h, 0ebh, 02dh, 08bh, 046h, 0fch, 003h, 0c6h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1002 | st3@ (27,0x12ae) park @0x100c
        DB 083h, 0c4h, 002h, 089h, 056h, 0fah, 089h, 046h, 0f8h, 0ffh, 076h, 0fah, 0ffh, 076h ; 0x1010
        DB 0f8h, 08bh, 046h, 006h, 005h, 040h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x101e | st3@ (5,0x095b) park @0x102a
        DB 000h, 000h, 083h, 0c4h, 008h, 046h, 03bh, 0f7h, 07ch, 0cfh, 0ffh, 076h, 008h, 0ffh ; 0x102c
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 0f8h, 08bh, 046h ; 0x103a | st3@ (7,0x0e5e) park @0x103d
        DB 00ah, 06bh, 0c0h, 064h, 089h, 046h, 0fch, 0beh, 001h, 000h, 0ebh, 02dh, 08bh, 046h ; 0x1048
        DB 0fch, 003h, 0c6h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h ; 0x1056 | st3@ (21,0x0bfc) park @0x105b
        DB 0fah, 089h, 046h, 0f8h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 08bh, 046h, 006h, 005h ; 0x1064
        DB 050h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x1072 | st3@ (5,0x095b) park @0x1079
        DB 046h, 03bh, 0f7h, 07eh, 0cfh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh ; 0x1080 | st3@ (7,0x0e5e) park @0x108c
        DB 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 01eh, 0ffh, 076h ; 0x108e
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05fh, 05eh ; 0x109c | st3@ (7,0x0da3) park @0x10a1
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh        ; 0x10aa

SEG14C  ENDS
        END
