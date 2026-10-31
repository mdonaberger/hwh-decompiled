; O51_1821.ASM - MAIN16.DLL ord-51 cell [0x1821,0x1a8a) (617 B of 8014; seg 51 gid 0x1190, fn [0x1821,0x1849) + fn [0x1849,0x1871) + fn [0x1871,0x1888) + fn [0x1888,0x191c) + fn [0x194e,0x1a5a) + fn [0x1a5a,0x1a8a) + run [0x191c,0x194e) - BYTE at the odd seam).
; Segment md5 77bea988b5c883a046c51464f2bf1f22. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 27: st2 x7, st3 x17, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and 5 import records, ALL PARKED RAW
; (G2 debt ledger; zero EMITTED import fixups -- the [KERNEL, USER, WIN87EM]
; modref census is untouched by construction; census reconciled vs
; segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG51C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG51C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1821 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.
; MINTS 004-recw3b (fn=3, data=0, record-demand asserted):
;   @Op51_1821$qnv@0x1821, @Op51_1849$qnv@0x1849, @Op51_1871$qnv@0x1871


        .286

SEG51C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG51C

        PUBLIC  @Op51_1821$qnv, @Op51_1849$qnv, @Op51_1871$qnv, _O51_1821, _O51_1849, _O51_1871

@Op51_1821$qnv:
_O51_1821:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1821 | st3@ (1,0x4106) park @0x182e; st2@ (57,0x3784) park @0x1822
        DB 0ffh, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x182f
        DB 01fh, 026h, 0ffh, 05fh, 03ch, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh            ; 0x183d
@Op51_1849$qnv:
_O51_1849:
        DB 0b8h, 0ffh                                                                        ; 0x1849 | st2@ (57,0x3784) park @0x184a
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x184b | st3@ (1,0x4106) park @0x1856
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h ; 0x1859
        DB 0ffh, 05fh, 040h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh                        ; 0x1867
@Op51_1871$qnv:
_O51_1871:
        DB 0b8h, 0ffh, 0ffh, 045h                                                            ; 0x1871 | st2@ (57,0x3784) park @0x1872
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b0h ; 0x1875 | st3@ (1,0x4106) park @0x187e
        DB 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1883 | st2@ (57,0x3784) park @0x1889
        DB 0d8h, 0b8h, 00ah, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c6h, 046h, 0f9h, 000h, 080h ; 0x1891 | st3@ (1,0x4106) park @0x1896
        DB 07eh, 00ah, 000h, 074h, 00ah, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 0c0h, 037h, 0ebh ; 0x189f
        DB 018h, 080h, 07eh, 00ch, 000h, 074h, 00ah, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 0c2h ; 0x18ad
        DB 037h, 0ebh, 008h, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 0c3h, 037h, 066h, 08bh, 046h ; 0x18bb
        DB 0fah, 066h, 089h, 046h, 0f4h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h, 0c4h, 05eh, 006h ; 0x18c9
        DB 026h, 0ffh, 077h, 026h, 026h, 0ffh, 077h, 024h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x18d7 | st3@ (1,0x0ef4) park @0x18e0
        DB 0c4h, 008h, 00bh, 0c0h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah ; 0x18e5
        DB 0c0h, 074h, 01ch, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 08bh, 046h, 006h, 005h, 01ch ; 0x18f3
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c6h ; 0x1901 | st3@ (34,0x10a6) park @0x1907
        DB 046h, 0f9h, 001h, 08ah, 046h, 0f9h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh ; 0x190f | st3@ (4,0x2908) park @0x191c
        DB 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh ; 0x191d | st3@ (4,0x2908) park @0x192a
        DB 0ffh, 000h, 000h, 004h, 000h, 0deh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x192b
        DB 000h, 000h, 000h, 0c0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x1939 | st5@ (51,0x191c) park @0x1944
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x1947 | st2@ (57,0x3784) park @0x194f; st5@ (51,0x192a) park @0x194c
        DB 01eh, 08eh, 0d8h, 0b8h, 050h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh ; 0x1955 | st2@ (51,0x1282) park @0x1961; st3@ (1,0x4106) park @0x195c
        DB 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c6h, 046h, 0bbh, 000h, 080h, 07eh ; 0x1963 | st3@ (55,0x0000) park @0x1967; st5@ (51,0x1938) park @0x1964
        DB 00ah, 000h, 074h, 00ah, 08ch, 05eh, 0beh, 0c7h, 046h, 0bch, 0c5h, 037h, 0ebh, 018h ; 0x1971
        DB 080h, 07eh, 00ch, 000h, 074h, 00ah, 08ch, 05eh, 0beh, 0c7h, 046h, 0bch, 0c9h, 037h ; 0x197f
        DB 0ebh, 008h, 08ch, 05eh, 0beh, 0c7h, 046h, 0bch, 0cch, 037h, 0c7h, 046h, 0cch, 006h ; 0x198d
        DB 000h, 0ffh, 076h, 0beh, 0ffh, 076h, 0bch, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh ; 0x199b | st3@ (34,0x0e42) park @0x19a8
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0b8h, 089h, 046h, 0b6h, 0c4h, 05eh ; 0x19a9
        DB 0b6h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0b2h, 0ffh, 076h, 0b4h, 0ffh ; 0x19b7
        DB 076h, 0b2h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 036h, 026h, 0ffh, 077h, 034h, 09ah ; 0x19c5
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00bh, 0c0h, 074h, 005h, 0b8h, 001h, 000h ; 0x19d3 | st3@ (1,0x0ef4) park @0x19d3
        DB 0ebh, 002h, 033h, 0c0h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh ; 0x19e1 | st3@ (34,0x0f3c) park @0x19ee
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 058h, 00ah, 0c0h, 074h, 04eh, 0c7h, 046h, 0cch ; 0x19ef
        DB 00eh, 000h, 0ffh, 076h, 0beh, 0ffh, 076h, 0bch, 016h, 08dh, 046h, 0deh, 050h, 09ah ; 0x19fd
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0b0h, 089h, 046h, 0aeh, 0c4h ; 0x1a0b | st3@ (34,0x0e42) park @0x1a0b
        DB 05eh, 0aeh, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 08bh, 046h, 006h, 005h ; 0x1a19
        DB 02ch, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x1a27 | st3@ (34,0x10a6) park @0x1a2e
        DB 06ah, 002h, 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1a35 | st3@ (34,0x0f3c) park @0x1a3d
        DB 006h, 0c6h, 046h, 0bbh, 001h, 08ah, 046h, 0bbh, 08bh, 056h, 0c0h, 036h, 089h, 016h ; 0x1a43
        DB 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x1a51 | st2@ (57,0x3784) park @0x1a5b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh ; 0x1a5f | st3@ (1,0x4106) park @0x1a68
        DB 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x1a6d
        DB 04ch, 083h, 0c4h, 004h, 00ah, 0c0h, 075h, 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1a7b
        DB 0cbh                                            ; 0x1a89

SEG51C  ENDS
        END
