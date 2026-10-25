; O15_19E9.ASM - MAIN16.DLL ord-15 cell [0x19e9,0x1c1e) (565 B of 8028; seg 15 gid 0x1070, fn [0x19e9,0x1bc2) + fn [0x1bc2,0x1bd7) + fn [0x1bd7,0x1bf2) + fn [0x1bf2,0x1c1e) - BYTE at the odd seam).
; Segment md5 aa1aa0490c03dab9228ec23dcaf7a99f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 25: st2 x4, st3 x21; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG15C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG15C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x19e9 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG15C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG15C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah ; 0x19e9 | st2@ (57,0x0846) park @0x19ea
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h ; 0x19f7 | st3@ (1,0x4106) park @0x19f7
        DB 047h, 008h, 06ah, 000h, 066h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x1a05
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 0ffh, 076h, 008h ; 0x1a13 | st3@ (7,0x0dcf) park @0x1a17
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 08bh ; 0x1a21 | st3@ (7,0x0f37) park @0x1a25
        DB 046h, 006h, 005h, 02ch, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1a2f | st3@ (34,0x10a6) park @0x1a39
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1a3d | st3@ (7,0x0e5e) park @0x1a47
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 03ch, 0ffh, 076h, 008h, 0ffh ; 0x1a4b
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 08bh, 046h ; 0x1a59 | st3@ (7,0x0f37) park @0x1a5c
        DB 006h, 005h, 00eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1a67 | st3@ (34,0x10a6) park @0x1a70
        DB 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1a75 | st3@ (7,0x0e5e) park @0x1a7e
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 01eh, 033h, 0f6h, 0e9h, 00fh, 001h ; 0x1a83
        DB 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 08bh, 046h, 006h, 005h, 020h, 000h, 0ffh, 076h ; 0x1a91
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 050h, 052h, 0ffh, 076h ; 0x1a9f | st3@ (15,0x1f1a) park @0x1aa2
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 007h, 05bh ; 0x1aad | st3@ (7,0x0e5e) park @0x1ab2
        DB 026h, 089h, 047h, 004h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 08bh, 046h, 006h, 005h ; 0x1abb
        DB 020h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x1ac9 | st3@ (15,0x1f1a) park @0x1ad0
        DB 050h, 052h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1ad7 | st3@ (7,0x0e5e) park @0x1ae0
        DB 0c4h, 004h, 007h, 05bh, 026h, 089h, 047h, 006h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h ; 0x1ae5
        DB 08bh, 046h, 006h, 005h, 020h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x1af3 | st3@ (15,0x1f1a) park @0x1afe
        DB 000h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 083h, 07fh, 004h, 001h, 075h ; 0x1b01
        DB 008h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 03eh, 001h, 066h, 00fh, 0bfh, 0c6h, 066h ; 0x1b0f
        DB 050h, 08bh, 046h, 006h, 005h, 020h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x1b1d | st3@ (15,0x1f1a) park @0x1b29
        DB 000h, 000h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 083h, 07fh, 004h, 000h ; 0x1b2b
        DB 075h, 064h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 08bh, 046h, 006h, 005h, 020h, 000h ; 0x1b39
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 0d8h ; 0x1b47 | st3@ (15,0x1f1a) park @0x1b4c
        DB 08eh, 0c2h, 026h, 08bh, 07fh, 006h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 008h, 0bbh ; 0x1b55
        DB 064h, 000h, 099h, 0f7h, 0fbh, 069h, 0c0h, 0e8h, 003h, 089h, 046h, 0fch, 08bh, 0c7h ; 0x1b63
        DB 0bbh, 0e8h, 003h, 099h, 0f7h, 0fbh, 003h, 056h, 0fch, 089h, 056h, 0fah, 066h, 00fh ; 0x1b71
        DB 0bfh, 0c6h, 066h, 050h, 08bh, 046h, 006h, 005h, 020h, 000h, 0ffh, 076h, 008h, 050h ; 0x1b7f
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 05eh, 0fah, 08eh, 0c2h, 093h ; 0x1b8d | st3@ (15,0x1f1a) park @0x1b8e
        DB 026h, 089h, 047h, 006h, 046h, 0c4h, 05eh, 006h, 026h, 039h, 077h, 01eh, 00fh, 08fh ; 0x1b9b
        DB 0e6h, 0feh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1ba9 | st3@ (7,0x0da3) park @0x1bb2
        DB 0c4h, 004h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x1bb7 | st2@ (57,0x0846) park @0x1bc3
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1bc5 | st3@ (1,0x4106) park @0x1bcf
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1bd3 | st2@ (57,0x0846) park @0x1bd8
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0bah, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 01fh ; 0x1be1 | st3@ (1,0x4106) park @0x1be4
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x1bef | st2@ (57,0x0846) park @0x1bf3
        DB 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 000h, 06ah, 007h, 0ffh, 076h, 006h, 0ffh ; 0x1bfd | st3@ (1,0x4106) park @0x1bff
        DB 036h, 046h, 04fh, 0ffh, 036h, 044h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1c0b | st3@ (24,0x07a5) park @0x1c13
        DB 00ah, 01fh, 05dh, 04dh, 0cbh                    ; 0x1c19

SEG15C  ENDS
        END
