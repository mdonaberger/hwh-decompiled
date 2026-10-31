; O48_1C38.ASM - MAIN16.DLL ord-48 cell [0x1c38,0x1df2) (442 B of 7666; seg 48 gid 0x1178, fns 36-42 (0x18-class tail) + vt [0x1dc2,0x1df2) (11 fx)).
; SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 31: st2 x7, st2+add x2, st3 x22; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; alg3 WIN87EM sites ride shape-true 9b / 90 9b bytes; they become REAL records only
; via the BCC -f cutover kit (O48F3N.C / O48TW9N.C, hints only from BCC - the
; emission law; probe 20261023-1136 + the live 123-record chain).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG48C group slot in
; S27CUT-A/B.RSP between the ord-39 block (T7907AC) and T50TRIO; SEG27B.ASM's
; SEG48C stub byte retires (empty SEGDEF retained). WORD SEGDEF (start 0x1c38 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-ord48, org run 20261023-1902, lane Ord48.

        .286

SEG48C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG48C
        PUBLIC  @Op48_1dc2$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1c38 | st3@ (1,0x4106) park @0x1c45; st2@ (57,0x2e24) park @0x1c39
        DB 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 018h, 09ah, 0ffh ; 0x1c46 | st3@ (1,0x402a) park @0x1c53
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h ; 0x1c54
        DB 074h, 05ch, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1c62
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x1c70 | st3@ (7,0x0913) park @0x1c71
        DB 002h, 000h, 000h, 026h, 0c7h, 007h, 0cah, 01dh, 0c4h, 05eh, 006h, 08bh, 046h, 00eh ; 0x1c7e | st2@ (48,0x1dc2) park @0x1c7f
        DB 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 08bh, 046h, 010h, 026h, 089h, 047h, 00eh ; 0x1c8c
        DB 0c4h, 05eh, 006h, 08bh, 046h, 012h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 006h, 08bh ; 0x1c9a
        DB 046h, 014h, 026h, 089h, 047h, 012h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 014h, 000h ; 0x1ca8
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 016h, 000h, 000h, 066h, 036h, 0ffh, 006h ; 0x1cb6
        DB 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x1cc4 | st2@ (57,0x2e24) park @0x1cd1
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x1cd2 | st3@ (1,0x4106) park @0x1cdd
        DB 000h, 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh ; 0x1ce0
        DB 006h, 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h ; 0x1cee | st2@ (48,0x1dc2) park @0x1cf9
        DB 0c7h, 007h, 0cah, 01dh, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x1cfc | st3@ (7,0x0876) park @0x1d09
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h ; 0x1d0a
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh, 01fh ; 0x1d18 | st3@ (1,0x3f8a) park @0x1d1d
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x1d26 | st2@ (57,0x2e24) park @0x1d2a
        DB 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h ; 0x1d34 | st3@ (1,0x4106) park @0x1d36
        DB 026h, 089h, 047h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x1d42 | st2@ (57,0x2e24) park @0x1d4b
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h ; 0x1d50 | st3@ (1,0x4106) park @0x1d57
        DB 066h, 026h, 0c7h, 047h, 008h, 000h, 000h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x1d5e
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x1d6c | st3@ (1,0x4106) park @0x1d78; st2@ (57,0x2e24) park @0x1d6c
        DB 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x1d7a | st2@ (57,0x2e24) park @0x1d81
        DB 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x1d88 | st3@ (1,0x4106) park @0x1d8d
        DB 047h, 014h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 016h, 0c4h, 05eh, 006h, 08bh, 046h ; 0x1d96
        DB 00ah, 026h, 089h, 047h, 014h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x1da4 (T6 mint-split lower @ @Op48_1dc2$qnv)
@Op48_1dc2$qnv:
        DB 045h, 055h ; 0x1db0 | st2@ (57,0x2e24) park @0x1dae
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 01fh, 05dh ; 0x1db2 | st3@ (1,0x4106) park @0x1dba
        DB 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1dc0 | st3@ (48,0x1cd0) park @0x1dca; st3@ (4,0x2b4f) park @0x1dc2
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x1dce | st3@ (7,0x0977) park @0x1dda; st3@ (7,0x08f2) park @0x1dd6; st3@ (7,0x09ff) park @0x1dd2; st3@ (7,0x08cf) park @0x1dce
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1ddc | st3@ (7,0x09dc) park @0x1de6; st3@ (7,0x09bb) park @0x1de2; st3@ (7,0x099a) park @0x1dde
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h  ; 0x1dea | st3@ (48,0x1d4a) park @0x1dee; st3@ (48,0x1d29) park @0x1dea

SEG48C  ENDS
        END
