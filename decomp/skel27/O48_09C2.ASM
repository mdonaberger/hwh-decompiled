; O48_09C2.ASM - MAIN16.DLL ord-48 cell [0x09c2,0x0d7c) (954 B of 7666; seg 48 gid 0x1178, vt [0x09c2,0x09d2) + fns 12-17 (0xc-class pair + the 0x2cfa trio-2) + vt [0x0b13,0x0b68)).
; SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 59: st2 x9, st2+add x3, st3 x37, st5 x10; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; alg3 WIN87EM sites ride shape-true 9b / 90 9b bytes; they become REAL records only
; via the BCC -f cutover kit (O48F3N.C / O48TW9N.C, hints only from BCC - the
; emission law; probe 20261023-1136 + the live 123-record chain).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG48C group slot in
; S27CUT-A/B.RSP between the ord-39 block (T7907AC) and T50TRIO; SEG27B.ASM's
; SEG48C stub byte retires (empty SEGDEF retained). WORD SEGDEF (start 0x09c2 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-ord48, org run 20261023-1902, lane Ord48.

        .286

SEG48C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG48C

_O48Vt         LABEL BYTE
        PUBLIC  _O48Vt, @Op48_0b13$qnv

        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x09c2 | st3@ (48,0x0361) park @0x09ce; st3@ (48,0x0308) park @0x09ca; st3@ (11,0x2a14) park @0x09c2
        DB 000h, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x09d0 | st2@ (57,0x2cfa) park @0x09d3
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 00ch ; 0x09de | st3@ (1,0x4106) park @0x09df
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h ; 0x09ec | st3@ (1,0x402a) park @0x09ed
        DB 00bh, 0c2h, 074h, 034h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h ; 0x09fa | st3@ (29,0x18d0) park @0x0a05
        DB 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h ; 0x0a08 | st2@ (48,0x0b13) park @0x0a13
        DB 0c7h, 007h, 01bh, 00bh, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 004h, 000h, 000h ; 0x0a16
        DB 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 008h, 0ffh, 0ffh, 0ffh, 0ffh ; 0x0a24
        DB 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh ; 0x0a32
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0a40 | st2@ (57,0x2cfa) park @0x0a43
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h ; 0x0a4e | st3@ (1,0x4106) park @0x0a4f
        DB 000h, 066h, 083h, 07eh, 006h, 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x0a5c
        DB 002h, 000h, 000h, 026h, 0c7h, 007h, 01bh, 00bh, 06ah, 000h, 0ffh, 076h, 008h, 0ffh ; 0x0a6a | st2@ (48,0x0b13) park @0x0a6b
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h ; 0x0a78 | st3@ (29,0x191a) park @0x0a7b
        DB 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0a86 | st3@ (1,0x3f8a) park @0x0a8f
        DB 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x0a94 | st2@ (57,0x2cfa) park @0x0a9c
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h ; 0x0aa2 | st3@ (1,0x4106) park @0x0aa8
        DB 000h, 075h, 014h, 06ah, 00ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h ; 0x0ab0 | st3@ (1,0x402a) park @0x0ab6
        DB 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 03ch, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0abe
        DB 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x0acc | st3@ (29,0x18d0) park @0x0ace
        DB 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 01bh, 00bh, 0c4h, 05eh, 00ah, 066h, 026h ; 0x0ada | st2@ (48,0x0b13) park @0x0adc
        DB 08bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 00ah ; 0x0ae8
        DB 066h, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 089h ; 0x0af6 (T6 mint-split lower @ @Op48_0b13$qnv)
@Op48_0b13$qnv:
        DB 047h, 008h, 066h ; 0x0b01
        DB 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh ; 0x0b04
        DB 0cbh, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h ; 0x0b12 | st3@ (48,0x0a42) park @0x0b1b; st3@ (20,0x1e91) park @0x0b13
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0b20 | st3@ (4,0x2908) park @0x0b20
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0b2e | st3@ (4,0x294a) park @0x0b2e
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0b3c | st3@ (4,0x294a) park @0x0b3c
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0b4a | st5@ (48,0x0b20) park @0x0b56
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h ; 0x0b58 | st5@ (48,0x0b2e) park @0x0b5e
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh ; 0x0b66 | st2@ (57,0x2cfa) park @0x0b69; st5@ (48,0x0b3c) park @0x0b66
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh ; 0x0b74 | st3@ (55,0x0000) park @0x0b81; st5@ (48,0x0b4a) park @0x0b7e; st2@ (48,0x0b20) park @0x0b7b; st3@ (1,0x4106) park @0x0b76
        DB 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0b82
        DB 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c7h ; 0x0b90 | st3@ (34,0x0fa8) park @0x0b96
        DB 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eeh ; 0x0b9e
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h ; 0x0bac | st3@ (34,0x1486) park @0x0bae
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 056h, 008h ; 0x0bba | st3@ (34,0x0fa8) park @0x0bbe
        DB 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh ; 0x0bc8
        DB 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch ; 0x0bd6 | st3@ (34,0x0f3c) park @0x0bda
        DB 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h ; 0x0be4
        DB 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh ; 0x0bf2 | st3@ (4,0x2908) park @0x0bfe
        DB 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h ; 0x0c00 | st3@ (4,0x294a) park @0x0c08
        DB 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h ; 0x0c0e | st3@ (4,0x294a) park @0x0c16
        DB 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh ; 0x0c1c
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h ; 0x0c2a | st5@ (48,0x0bfe) park @0x0c30
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh ; 0x0c38 | st2@ (57,0x2cfa) park @0x0c3b; st5@ (48,0x0c16) park @0x0c38
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh ; 0x0c46 | st3@ (55,0x0000) park @0x0c53; st5@ (48,0x0c24) park @0x0c50; st2@ (48,0x0b20) park @0x0c4d; st3@ (1,0x4106) park @0x0c48
        DB 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x0c54
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh ; 0x0c62 | st3@ (34,0x0e42) park @0x0c6e
        DB 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x0c70
        DB 0e8h, 0e7h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h ; 0x0c7e
        DB 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh ; 0x0c8c | st3@ (34,0x0f3c) park @0x0c99
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah ; 0x0c9a
        DB 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah ; 0x0ca8
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh ; 0x0cb6 | st3@ (4,0x2908) park @0x0cbd
        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h ; 0x0cc4 | st3@ (4,0x294a) park @0x0cc7
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h ; 0x0cd2 | st3@ (4,0x294a) park @0x0cd5
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h ; 0x0ce0
        DB 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh ; 0x0cee | st2@ (57,0x2cfa) park @0x0cfa; st5@ (48,0x0cd5) park @0x0cf7; st5@ (48,0x0cbd) park @0x0cef
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h ; 0x0cfc | st3@ (1,0x4106) park @0x0d07
        DB 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h ; 0x0d0a | st3@ (55,0x0000) park @0x0d12; st5@ (48,0x0ce3) park @0x0d0f; st2@ (48,0x0b20) park @0x0d0c
        DB 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eeh, 050h ; 0x0d18
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh ; 0x0d26 | st3@ (34,0x0e42) park @0x0d27
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h ; 0x0d34
        DB 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h ; 0x0d42
        DB 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0d50 | st3@ (34,0x0f3c) park @0x0d58
        DB 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h ; 0x0d5e
        DB 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0d6c
        DB 04dh, 0cbh                                      ; 0x0d7a

SEG48C  ENDS
        END
