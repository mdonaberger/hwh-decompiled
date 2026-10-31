; O48_1A2E.ASM - MAIN16.DLL ord-48 cell [0x1a2e,0x1c38) (522 B of 7666; seg 48 gid 0x1178, fns 32-35 + vt [0x1ba4,0x1c38) (28 fx)).
; SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 50: st2 x5, st3 x40, st5 x5; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; alg3 WIN87EM sites ride shape-true 9b / 90 9b bytes; they become REAL records only
; via the BCC -f cutover kit (O48F3N.C / O48TW9N.C, hints only from BCC - the
; emission law; probe 20261023-1136 + the live 123-record chain).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG48C group slot in
; S27CUT-A/B.RSP between the ord-39 block (T7907AC) and T50TRIO; SEG27B.ASM's
; SEG48C stub byte retires (empty SEGDEF retained). WORD SEGDEF (start 0x1a2e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-ord48, org run 20261023-1902, lane Ord48.

        .286

SEG48C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG48C
        PUBLIC  @Op48_1bc0$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h, 09ah ; 0x1a2e | st2@ (57,0x2cfa) park @0x1a2f
        DB 0ffh, 0ffh, 000h, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x1a3c | st3@ (48,0x1b53) park @0x1a49; st3@ (1,0x4106) park @0x1a3c
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1a4a | st3@ (48,0x105f) park @0x1a52
        DB 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 028h ; 0x1a58
        DB 089h, 046h, 0f8h, 08bh, 046h, 0f8h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x1a66
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x1a74 | st3@ (1,0x4106) park @0x1a80; st2@ (57,0x2cfa) park @0x1a74
        DB 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh ; 0x1a82 | st3@ (4,0x2908) park @0x1a88
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h ; 0x1a90 | st3@ (4,0x294a) park @0x1a96
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h ; 0x1a9e | st3@ (4,0x294a) park @0x1aa4
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h ; 0x1aac
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh ; 0x1aba | st5@ (48,0x1a96) park @0x1ac6; st5@ (48,0x1a88) park @0x1abe
        DB 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x1ac8 | st2@ (57,0x2cfa) park @0x1ad1; st5@ (48,0x1aa4) park @0x1ace
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh ; 0x1ad6 | st2@ (48,0x1118) park @0x1ae3; st3@ (1,0x4106) park @0x1ade
        DB 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h ; 0x1ae4 | st3@ (55,0x0000) park @0x1ae9; st5@ (48,0x1ab2) park @0x1ae6
        DB 066h, 06ah, 000h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1af2 | st3@ (34,0x0e42) park @0x1afb
        DB 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 076h ; 0x1b00
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 056h ; 0x1b0e | st3@ (34,0x0fa8) park @0x1b13
        DB 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h, 06ah, 002h, 016h ; 0x1b1c
        DB 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h ; 0x1b2a | st3@ (34,0x0f3c) park @0x1b2f
        DB 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h ; 0x1b38
        DB 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x1b46
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x1b54 | st3@ (1,0x4106) park @0x1b60; st2@ (57,0x2cfa) park @0x1b54
        DB 000h, 000h, 066h, 083h, 03eh, 006h, 021h, 02ch, 075h, 026h, 0c4h, 05eh, 006h, 026h ; 0x1b62
        DB 083h, 07fh, 044h, 01eh, 07ch, 018h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 044h, 022h ; 0x1b70
        DB 07fh, 00eh, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 044h, 005h, 00dh, 000h, 08bh, 0d0h ; 0x1b7e
        DB 0ebh, 002h, 033h, 0d2h, 0ebh, 00ch, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 044h, 005h ; 0x1b8c
        DB 020h, 000h, 08bh, 0d0h, 08bh, 0c2h, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h ; 0x1b9a | st3@ (4,0x294a) park @0x1ba4
        DB 094h, 000h, 006h, 000h, 000h, 000h ; 0x1ba8 (T6 mint-split lower @ @Op48_1bc0$qnv)
@Op48_1bc0$qnv:
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1bae
        DB 0e0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0ffh, 0ffh, 000h, 000h ; 0x1bb6 | st5@ (48,0x1ba4) park @0x1bbe; st3@ (8,0x2075) park @0x1bc0
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x1bc4 | st3@ (51,0x1e72) park @0x1bd0; st3@ (2,0x1d86) park @0x1bcc; st3@ (48,0x1374) park @0x1bc8
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1bd2 | st3@ (2,0x17f2) park @0x1bdc; st3@ (2,0x1793) park @0x1bd8; st3@ (2,0x17d2) park @0x1bd4
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x1be0 | st3@ (28,0x1304) park @0x1bec; st3@ (2,0x1902) park @0x1be8; st3@ (2,0x18ed) park @0x1be4; st3@ (28,0x131b) park @0x1be0
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1bee | st3@ (2,0x1b92) park @0x1bf8; st3@ (28,0x1074) park @0x1bf4; st3@ (2,0x1954) park @0x1bf0
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x1bfc | st3@ (51,0x1821) park @0x1c08; st3@ (48,0x1a73) park @0x1c04; st3@ (51,0x1784) park @0x1c00; st3@ (48,0x14fd) park @0x1bfc
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1c0a | st3@ (10,0x0adf) park @0x1c14; st3@ (51,0x1871) park @0x1c10; st3@ (51,0x1849) park @0x1c0c
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 018h, 000h ; 0x1c18 | st3@ (10,0x0af6) park @0x1c20; st3@ (48,0x1ad0) park @0x1c1c; st3@ (48,0x147a) park @0x1c18
        DB 060h, 000h, 0ffh, 0ffh, 000h, 000h, 08bh, 0dch, 036h, 083h, 047h, 004h, 0e8h, 0eah ; 0x1c26 | st3@ (48,0x1c2c) park @0x1c28
        DB 0ffh, 0ffh, 000h, 000h                          ; 0x1c34 | st3@ (48,0x1374) park @0x1c34

SEG48C  ENDS
        END
