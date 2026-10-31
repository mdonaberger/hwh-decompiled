; O48_0D7C.ASM - MAIN16.DLL ord-48 cell [0x0d7c,0x10ff) (899 B of 7666; seg 48 gid 0x1178, fns 18-24: the 0x46-class sprite + the 446-B loader + count/insert pair).
; SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 43: st2 x7, st2+add x2, st3 x34; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; alg3 WIN87EM sites ride shape-true 9b / 90 9b bytes; they become REAL records only
; via the BCC -f cutover kit (O48F3N.C / O48TW9N.C, hints only from BCC - the
; emission law; probe 20261023-1136 + the live 123-record chain).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG48C group slot in
; S27CUT-A/B.RSP between the ord-39 block (T7907AC) and T50TRIO; SEG27B.ASM's
; SEG48C stub byte retires (empty SEGDEF retained). WORD SEGDEF (start 0x0d7c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-ord48, org run 20261023-1902, lane Ord48.

        .286

SEG48C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG48C
        PUBLIC  @Op48_10ff$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0d7c | st3@ (1,0x4106) park @0x0d89; st2@ (57,0x2cfa) park @0x0d7d
        DB 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 046h, 09ah, 0ffh ; 0x0d8a | st3@ (1,0x402a) park @0x0d97
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h ; 0x0d98
        DB 074h, 04ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0da6 | st3@ (7,0x0ca8) park @0x0daf
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h ; 0x0db4 | st2@ (48,0x10ff) park @0x0dbd
        DB 007h, 011h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 02eh, 000h, 0ffh, 076h, 008h ; 0x0dc2
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x0dd0 | st3@ (34,0x0e42) park @0x0dd2
        DB 047h, 024h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 02ah, 0ffh, 0ffh, 0c4h ; 0x0dde
        DB 05eh, 006h, 026h, 0c7h, 047h, 02ch, 0ffh, 0ffh, 066h, 036h, 0ffh, 006h, 010h, 000h ; 0x0dec
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x0dfa | st2@ (57,0x2cfa) park @0x0e05
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h ; 0x0e08 | st3@ (1,0x4106) park @0x0e11
        DB 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h ; 0x0e16
        DB 074h, 046h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h ; 0x0e24 | st2@ (48,0x10ff) park @0x0e2d
        DB 007h, 011h, 06ah, 002h, 08bh, 046h, 006h, 005h, 02eh, 000h, 0ffh, 076h, 008h, 050h ; 0x0e32
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh ; 0x0e40 | st3@ (34,0x0f3c) park @0x0e41
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h ; 0x0e4e | st3@ (7,0x0d36) park @0x0e51
        DB 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0e5c | st3@ (1,0x3f8a) park @0x0e65
        DB 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x0e6a | st2@ (57,0x2cfa) park @0x0e72
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h ; 0x0e78 | st3@ (1,0x4106) park @0x0e7f
        DB 00ah, 0c4h, 05eh, 006h, 026h, 089h, 077h, 008h, 08ah, 046h, 010h, 050h, 066h, 0ffh ; 0x0e86
        DB 076h, 00ch, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0e94 | st3@ (7,0x0dcf) park @0x0e9e
        DB 083h, 0c4h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0ea2 | st3@ (7,0x0e5e) park @0x0eac
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 01eh, 0ffh, 076h, 008h, 0ffh ; 0x0eb0
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h ; 0x0ebe | st3@ (7,0x0e5e) park @0x0ec1
        DB 089h, 047h, 020h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0ecc | st3@ (7,0x0e5e) park @0x0ed6
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 022h, 0ffh, 076h, 008h, 0ffh ; 0x0eda
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h ; 0x0ee8 | st3@ (7,0x0e5e) park @0x0eeb
        DB 089h, 047h, 024h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 026h, 0ffh, 076h, 008h, 0ffh ; 0x0ef6
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h ; 0x0f04 | st3@ (7,0x0e5e) park @0x0f07
        DB 089h, 047h, 028h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0f12 | st3@ (7,0x0e5e) park @0x0f1c
        DB 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0f20 | st3@ (7,0x0e5e) park @0x0f2a
        DB 083h, 0c4h, 004h, 089h, 046h, 0fch, 083h, 07eh, 0fch, 000h, 074h, 005h, 0b8h, 001h ; 0x0f2e
        DB 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0fbh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0f3c
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0f4a | st3@ (7,0x0e5e) park @0x0f4b
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 08bh, 046h, 006h, 005h ; 0x0f58 | st3@ (7,0x0f37) park @0x0f59
        DB 00eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x0f66 | st3@ (34,0x10a6) park @0x0f6d
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x0f74 | st3@ (7,0x0f37) park @0x0f7b
        DB 052h, 050h, 08bh, 046h, 006h, 005h, 02eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x0f82 | st3@ (34,0x10a6) park @0x0f8f
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x0f90 | st3@ (7,0x0e5e) park @0x0f9d
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 03eh, 0ffh ; 0x0f9e
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h ; 0x0fac | st3@ (7,0x0e5e) park @0x0fb2
        DB 05eh, 006h, 026h, 089h, 047h, 040h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x0fba | st3@ (7,0x0e5e) park @0x0fc7
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 042h, 0ffh ; 0x0fc8
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h ; 0x0fd6 | st3@ (7,0x0e5e) park @0x0fdc
        DB 05eh, 006h, 026h, 089h, 047h, 044h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x0fe4 | st3@ (7,0x0da3) park @0x0ff1
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 008h, 06bh ; 0x0ff2
        DB 0c0h, 00ah, 0c4h, 05eh, 006h, 026h, 089h, 047h, 02ah, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x1000
        DB 047h, 02ch, 001h, 000h, 080h, 07eh, 0fbh, 000h, 074h, 00fh, 0c4h, 05eh, 006h, 026h ; 0x100e
        DB 08bh, 047h, 02ah, 040h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 02ch, 05eh, 08dh, 066h ; 0x101c
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x102a | st2@ (57,0x2cfa) park @0x1030
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x1038 | st2@ (57,0x2cfa) park @0x1045; st3@ (1,0x4106) park @0x103c
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x1046 | st3@ (1,0x4106) park @0x1051
        DB 000h, 0bah, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x1054 | st2@ (57,0x2cfa) park @0x1060
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1062 | st3@ (1,0x4106) park @0x106c
        DB 08ah, 046h, 008h, 050h, 06ah, 002h, 0ffh, 076h, 006h, 0ffh, 036h, 046h, 04fh, 0ffh ; 0x1070
        DB 036h, 044h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh ; 0x107e | st3@ (24,0x07a5) park @0x1082
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x108c | st2@ (57,0x2cfa) park @0x108e
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 033h, 0ffh, 033h, 0f6h, 033h, 0ffh, 0ebh ; 0x109a | st3@ (1,0x4106) park @0x109b
        DB 03ch, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh ; 0x10a8
        DB 036h, 07ah, 050h, 0ffh, 036h, 078h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x10b6 | st3@ (24,0x0ec1) park @0x10be
        DB 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 06ah, 002h ; 0x10c4
        DB 0ffh, 036h, 046h, 04fh, 0ffh, 036h, 044h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x10d2 | st3@ (24,0x0727) park @0x10db
        DB 0c4h, 00ah, 003h, 0f8h, 046h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 01eh, 078h, 050h ; 0x10e0 (T6 mint-split lower @ @Op48_10ff$qnv)
@Op48_10ff$qnv:
        DB 066h ; 0x10ed
        DB 026h, 03bh, 047h, 004h, 072h, 0b5h, 08bh, 0c7h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x10ee
        DB 05dh, 04dh, 0cbh                                ; 0x10fc

SEG48C  ENDS
        END
