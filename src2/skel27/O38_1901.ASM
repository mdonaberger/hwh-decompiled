; O38_1901.ASM - MAIN16.DLL ord-38 cell [0x1901,0x1b23) (546 B of 6947; seg 38 gid 0x1128, fn [0x1901,0x1943) + fn [0x1962,0x1a49) + fn [0x1a49,0x1aaa) + fn [0x1aaa,0x1b23) + run [0x1943,0x1962) - BYTE at the odd seam, segment total 6947 odd).
; Segment md5 ff3d367806f36c7f49224855847bdc6c. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 13: st2 x4, st2+add x1, st3 x8; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG38C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG38C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1901 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op29_1a6d$qnv:FAR
        EXTRN   @Op16_0059$qnv:FAR

SEG38C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG38C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h      ; 0x1901 | st2@ (57,0x28ee) park @0x1902
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x190e st3@ (1,0x4106) EMITTED
        DB 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 02ah, 0c4h, 05eh, 006h, 026h; 0x1913
        DB 0c4h, 05fh, 00ch, 08bh, 046h, 0fah, 003h, 0c0h, 003h, 0d8h, 026h, 08bh, 007h, 0c4h; 0x1921
        DB 05eh, 00ah, 026h, 03bh, 007h, 075h, 00dh, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh; 0x192f
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 066h, 0ffh, 046h, 0fah, 0c4h, 05eh, 006h, 066h; 0x193d
        DB 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 0fah, 077h, 0c8h, 0bah, 0ffh, 0ffh, 0b8h; 0x194b
        DB 0ffh, 0ffh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h; 0x1959 | st2@ (57,0x28ee) park @0x1963
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h                                    ; 0x1967
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x196f st3@ (1,0x4106) EMITTED
        DB 056h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 00eh, 077h; 0x1974
        DB 00fh, 01eh, 068h, 019h, 029h                                                      ; 0x1982
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x1987 st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 0e9h, 0afh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h; 0x198c
        DB 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 008h, 072h, 013h, 0ffh, 076h, 008h, 0ffh; 0x199a
        DB 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h; 0x19a8
        DB 004h, 066h, 08bh, 046h, 00eh, 066h, 0d1h, 0e0h, 066h, 089h, 046h, 0fah, 066h, 08bh; 0x19b6
        DB 046h, 00eh, 066h, 0d1h, 0e0h, 066h, 083h, 0c0h, 002h, 066h, 089h, 046h, 0f6h, 0c4h; 0x19c4
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 02bh, 046h, 00eh, 066h, 0d1h, 0e0h; 0x19d2
        DB 066h, 089h, 046h, 0f2h, 066h, 0c7h, 046h, 0eeh, 000h, 000h, 000h, 000h, 0ebh, 028h; 0x19e0
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 00ch, 08bh, 046h, 0fah, 003h, 046h, 0eeh, 003h; 0x19ee
        DB 0d8h, 026h, 08ah, 007h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 00ch, 08bh, 056h, 0f6h; 0x19fc
        DB 003h, 056h, 0eeh, 003h, 0dah, 026h, 088h, 007h, 066h, 0ffh, 046h, 0eeh, 066h, 08bh; 0x1a0a
        DB 046h, 0eeh, 066h, 03bh, 046h, 0f2h, 072h, 0ceh, 0c4h, 05eh, 006h, 066h, 026h, 0ffh; 0x1a18
        DB 047h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 00ch, 08bh, 046h, 00eh, 003h, 0c0h; 0x1a26
        DB 003h, 0d8h, 006h, 0c4h, 076h, 00ah, 026h, 08bh, 004h, 007h, 026h, 089h, 007h, 05eh; 0x1a34
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x1a42 | st2@ (57,0x28ee) park @0x1a4a
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x1a50
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1a55 st3@ (1,0x4106) EMITTED
        DB 056h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h; 0x1a5a
        DB 03bh, 047h, 008h, 072h, 013h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h; 0x1a68
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h; 0x1a76
        DB 0c4h, 05fh, 00ch, 006h, 0c4h, 076h, 006h, 026h, 08bh, 044h, 004h, 003h, 0c0h, 003h; 0x1a84
        DB 0d8h, 0c4h, 076h, 00ah, 026h, 08bh, 004h, 007h, 026h, 089h, 007h, 0c4h, 05eh, 006h; 0x1a92
        DB 066h, 026h, 0ffh, 047h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x1aa0 | st2@ (57,0x28ee) park @0x1aab
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x1aae
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1ab6 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x1abb
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x1ac4 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 03dh, 066h; 0x1ac9
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                             ; 0x1ad7
        CALL   FAR PTR @Op16_0059$qnv                                                       ; 0x1ae0 st3@ (16,0x59) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x1ae5 | st2@ (38,0x162d) park @0x1aef
        DB 007h, 035h, 016h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h, 003h, 0c0h, 050h     ; 0x1af3
        CALL   FAR PTR @Op1_4080$qnv                                                         ; 0x1b00 st3@ (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00eh, 026h, 089h, 047h, 00ch; 0x1b05
        DB 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh; 0x1b13
        DB 04dh, 0cbh                                                                        ; 0x1b21

SEG38C  ENDS
        END
