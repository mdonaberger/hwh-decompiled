; O12_0A2E.ASM - MAIN16.DLL ord-12 cell [0x0a2e,0x0cbf) (657 B of 8139; seg 12 gid 0x1058, fn [0x0a2e,0x0a79) + fn [0x0a79,0x0ad1) + fn [0x0ad1,0x0b27) + fn [0x0b27,0x0b5b) + fn [0x0b5b,0x0b78) + fn [0x0b78,0x0b95) + fn [0x0b95,0x0bb1) + fn [0x0bb1,0x0c1e) + fn [0x0c1e,0x0cbf)).
; Segment md5 cb71a503d44326a33c103b3e897d52cc. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 26: st2 x9, st3 x17; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG12C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG12C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0a2e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.
; MINTS 004-recw3b (fn=2, data=0, record-demand asserted):
;   @Op12_0b27$qnv@0x0b27, @Op12_0b95$qnv@0x0b95
; MINTS 092-mintall16 (fn=0, data=1; the 114-name carrier-vacate mint, iso-true):
;   @EntryBoundedGet$qlus@0x183 (iso-true 000c:0bb1)


        .286

SEG12C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG12C

        PUBLIC  @Op12_0b27$qnv, @Op12_0b95$qnv
        PUBLIC  @EntryBoundedGet$qlus

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0a2e | st3@ (1,0x4106) park @0x0a3b; st2@ (57,0x0620) park @0x0a2f
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h ; 0x0a3c
        DB 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 021h, 0ffh, 076h, 00ah, 0c4h ; 0x0a4a
        DB 05eh, 006h, 026h, 0ffh, 077h, 043h, 026h, 0ffh, 077h, 041h, 09ah, 0ffh, 0ffh, 000h ; 0x0a58 | st3@ (14,0x10e1) park @0x0a63
        DB 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 057h, 026h, 089h, 047h ; 0x0a66
        DB 055h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0a74 | st2@ (57,0x0620) park @0x0a7a
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x0a82 | st3@ (1,0x4106) park @0x0a86
        DB 00ah, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 041h, 005h, 040h, 000h, 026h, 0ffh, 077h ; 0x0a90
        DB 043h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 0f0h, 083h, 0feh ; 0x0a9e | st3@ (14,0x19f3) park @0x0aa1
        DB 0ffh, 075h, 00eh, 01eh, 068h, 0a1h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0aac | st3@ (29,0x1963) park @0x0ab4
        DB 004h, 033h, 0f6h, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 008h ; 0x0aba
        DB 000h, 083h, 0c4h, 006h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x0ac8 | st2@ (57,0x0620) park @0x0ad2
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h ; 0x0ad6 | st3@ (1,0x4106) park @0x0adf
        DB 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 031h, 0c4h, 05eh, 006h, 066h, 026h ; 0x0ae4
        DB 00fh, 0bfh, 047h, 031h, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0c4h, 05eh ; 0x0af2
        DB 006h, 026h, 08bh, 047h, 041h, 005h, 040h, 000h, 026h, 0ffh, 077h, 043h, 050h, 09ah ; 0x0b00
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 053h ; 0x0b0e | st3@ (24,0x0ec1) park @0x0b0e
        DB 026h, 089h, 047h, 051h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                  ; 0x0b1c
@Op12_0b27$qnv:
        DB 0b8h, 0ffh, 0ffh                                                                  ; 0x0b27 | st2@ (57,0x0620) park @0x0b28
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0b2a | st3@ (1,0x4106) park @0x0b34
        DB 056h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 047h ; 0x0b38
        DB 03bh, 0c4h, 05eh, 006h, 006h, 0c4h, 076h, 00ah, 026h, 08bh, 004h, 007h, 026h, 089h ; 0x0b46
        DB 047h, 039h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x0b54 | st2@ (57,0x0620) park @0x0b5c
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h ; 0x0b62 | st3@ (1,0x4106) park @0x0b68
        DB 0c6h, 047h, 03dh, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x0b70 | st2@ (57,0x0620) park @0x0b79
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h ; 0x0b7e | st3@ (1,0x4106) park @0x0b85
        DB 026h, 0c6h, 047h, 03dh, 001h, 01fh, 05dh, 04dh, 0cbh                              ; 0x0b8c
@Op12_0b95$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h                                                      ; 0x0b95 | st2@ (57,0x0620) park @0x0b96
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh ; 0x0b9a | st3@ (1,0x4106) park @0x0ba2
        DB 006h,026h,08ah,047h,03eh,01fh,05dh,04dh,0cbh
@EntryBoundedGet$qlus:
        DB 0b8h,0ffh,0ffh,045h,055h
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h ; 0x0bb6 | st3@ (1,0x4106) park @0x0bbf
        DB 08bh, 076h, 00ah, 00bh, 0f6h, 07ch, 012h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 006h ; 0x0bc4
        DB 026h, 0c4h, 05fh, 041h, 066h, 026h, 03bh, 047h, 044h, 076h, 00ah, 066h, 0c7h, 046h ; 0x0bd2
        DB 0fah, 000h, 000h, 000h, 000h, 0ebh, 029h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h ; 0x0be0
        DB 0f6h, 066h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 041h, 005h, 040h ; 0x0bee
        DB 000h, 026h, 0ffh, 077h, 043h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x0bfc | st3@ (24,0x0ec1) park @0x0c03
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh ; 0x0c0a
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x0c18 | st2@ (57,0x0620) park @0x0c1f
        DB 08eh, 0d8h, 0b8h, 008h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah ; 0x0c26 | st3@ (1,0x4106) park @0x0c2c
        DB 00bh, 0f6h, 07ch, 012h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x0c34
        DB 041h, 066h, 026h, 03bh, 047h, 034h, 076h, 016h, 01eh, 068h, 0b7h, 006h, 09ah, 0ffh ; 0x0c42 | st3@ (29,0x1963) park @0x0c4f
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h ; 0x0c50
        DB 0ebh, 02ah, 08dh, 044h, 0ffh, 066h, 098h, 066h, 089h, 046h, 0f6h, 066h, 0ffh, 076h ; 0x0c5e
        DB 0f6h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 041h, 005h, 030h, 000h, 026h, 0ffh, 077h ; 0x0c6c
        DB 043h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h ; 0x0c7a | st3@ (24,0x0ec1) park @0x0c7d
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 020h, 08dh, 044h, 0ffh, 050h, 01eh ; 0x0c88
        DB 068h, 0d0h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 04ch, 005h, 083h, 0c4h ; 0x0c96
        DB 006h, 01eh, 068h, 0e5h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh ; 0x0ca4 | st3@ (29,0x1a6d) park @0x0caa
        DB 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0cb2

SEG12C  ENDS
        END
