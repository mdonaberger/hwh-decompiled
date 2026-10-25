; O23_0B6C.ASM - MAIN16.DLL ord-23 cell [0x0b6c,0x0eb0) (836 B of 6552; seg 23 gid 0x10b0, fns [0x0b6c,0x0bee)/[0x0bee,0x0c13)/[0x0c13,0x0c73)/[0x0c73,0x0d26)/[0x0d26,0x0d8b)/[0x0d8b,0x0eb0)).
; Segment md5 d7e65a301d5ccd202b8fe651ca18ad00. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 20: st2 x6, st3 x14.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds).
; The segment carries ZERO alg3 WIN87EM sites (manifest census 0) and 4
; import record(s), ALL PARKED (USER names resolved from IMPORT.LIB IMPDEF):
;   0x03a9 USER.160 (mr2) park
;   0x039e USER.60 (mr2) park
;   0x14fa USER.171 (mr2) park
;   0x14eb USER.60 (mr2) park
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG23C block in
; S27CUT-A.RSP directly after the wave-W2A block (after O41_140F.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG23C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0b6c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2b, org run 20261023-2328, lane WaveW2b.

        .286

        EXTRN   @Op1_4106$qnv:FAR

SEG23C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG23C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h      ; 0x0b6c | st2@ (57,0x1bae) park @0x0b6d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b79 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 03eh, 050h, 04fh, 000h, 074h, 029h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h; 0x0b7e
        DB 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 015h; 0x0b8c | st3@ (40,0x0c1b) park @0x0b8f
        DB 066h, 06ah, 000h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh; 0x0b9a | st3@ (40,0x1e2a) park @0x0ba6
        DB 000h, 000h, 083h, 0c4h, 008h, 0ebh, 038h, 066h, 083h, 03eh, 04ch, 04fh, 000h, 074h; 0x0ba8
        DB 030h, 0c4h, 01eh, 04ch, 04fh, 066h, 026h, 08bh, 047h, 01ch, 066h, 089h, 046h, 0fah; 0x0bb6
        DB 0c4h, 05eh, 0fah, 066h, 026h, 083h, 0bfh, 096h, 000h, 000h, 074h, 017h, 0c4h, 05eh; 0x0bc4
        DB 0fah, 026h, 0ffh, 0b7h, 098h, 000h, 026h, 0ffh, 0b7h, 096h, 000h, 09ah, 0ffh, 0ffh; 0x0bd2 | st3@ (11,0x0734) park @0x0bde
        DB 000h, 000h, 083h, 0c4h, 004h, 0ebh, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh; 0x0be0
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0bee | st2@ (57,0x1bae) park @0x0bef
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0bfa st3@ (1,0x4106) EMITTED
        DB 01eh, 068h, 01bh, 01ch, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 04ch, 005h, 083h; 0x0bff
        DB 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x0c0d | st2@ (57,0x1bae) park @0x0c14
        DB 08eh, 0d8h, 033h, 0c0h                                                            ; 0x0c1b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0c1f st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 03eh, 050h, 04fh, 000h, 074h, 043h, 066h, 083h, 03eh, 050h, 04fh, 000h; 0x0c24
        DB 074h, 03bh, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h; 0x0c32 | st3@ (40,0x0c38) park @0x0c3d
        DB 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 027h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h; 0x0c40
        DB 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 075h, 013h; 0x0c4e | st3@ (40,0x0c1b) park @0x0c51
        DB 066h, 06ah, 008h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh; 0x0c5c | st3@ (40,0x1e2a) park @0x0c68
        DB 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h; 0x0c6a | st2@ (57,0x1bae) park @0x0c74
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h                                    ; 0x0c78
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0c80 st3@ (1,0x4106) EMITTED
        DB 0c6h, 046h, 0fdh, 000h, 066h, 083h, 03eh, 050h, 04fh, 000h, 00fh, 084h, 089h, 000h; 0x0c85
        DB 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x0c93 | st3@ (44,0x2a1c) park @0x0c9c
        DB 0c4h, 004h, 00ah, 0c0h, 074h, 006h, 0c6h, 046h, 0fdh, 001h, 0ebh, 06fh, 0c4h, 01eh; 0x0ca1
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 0a4h, 001h, 089h, 056h, 0fah, 089h, 046h, 0f8h, 066h; 0x0caf
        DB 083h, 07eh, 0f8h, 000h, 074h, 059h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 0c4h, 01eh; 0x0cbd
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 088h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0f6h, 089h; 0x0ccb
        DB 046h, 0f4h, 08ah, 046h, 00ah, 088h, 046h, 0f3h, 08bh, 046h, 008h, 089h, 046h, 0f0h; 0x0cd9
        DB 08bh, 046h, 006h, 089h, 046h, 0eeh, 08ah, 046h, 0f3h, 050h, 0ffh, 076h, 0f0h, 0ffh; 0x0ce7
        DB 076h, 0eeh, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h, 0c4h, 05eh, 0f4h, 026h, 0ffh, 077h; 0x0cf5
        DB 006h, 026h, 0ffh, 077h, 004h, 0c4h, 05eh, 0f4h, 026h, 0c4h, 05fh, 004h, 026h, 0c4h; 0x0d03
        DB 01fh, 026h, 0ffh, 05fh, 010h, 083h, 0c4h, 00eh, 088h, 046h, 0fdh, 08ah, 046h, 0fdh; 0x0d11
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0d1f | st2@ (57,0x1bae) park @0x0d27
        DB 01eh, 08eh, 0d8h, 0b8h, 002h, 000h                                                ; 0x0d2d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d33 st3@ (1,0x4106) EMITTED
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 048h, 003h, 00ah, 0c0h, 074h, 01dh, 01eh; 0x0d38
        DB 068h, 0b2h, 01bh, 01eh, 068h, 0aeh, 01bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h; 0x0d46
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 04ch, 003h, 083h, 0c4h, 00ch, 089h, 046h, 0fch; 0x0d54
        DB 06ah, 000h, 01eh, 068h, 031h, 01ch, 068h, 02ch, 001h, 0ffh, 076h, 008h, 0ffh, 076h; 0x0d62
        DB 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 068h, 002h, 083h, 0c4h, 00ch, 089h; 0x0d70
        DB 016h, 0beh, 01bh, 0a3h, 0bch, 01bh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h; 0x0d7e
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x0d8c | st2@ (57,0x1bae) park @0x0d8c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d97 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 060h; 0x0d9c
        DB 002h, 083h, 0c4h, 004h, 080h, 03eh, 0bah, 01bh, 000h, 075h, 020h, 066h, 083h, 03eh; 0x0daa
        DB 050h, 04fh, 000h, 00fh, 084h, 0c6h, 001h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h; 0x0db8
        DB 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 084h, 0b0h; 0x0dc6 | st3@ (44,0x2a1c) park @0x0dc8
        DB 001h, 066h, 068h, 065h, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h; 0x0dd4
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 070h, 002h, 083h, 0c4h, 008h, 066h, 068h, 066h; 0x0de2
        DB 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h; 0x0df0
        DB 0ffh, 09fh, 070h, 002h, 083h, 0c4h, 008h, 066h, 068h, 001h, 032h, 000h, 000h, 0ffh; 0x0dfe
        DB 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 070h, 002h; 0x0e0c
        DB 083h, 0c4h, 008h, 066h, 068h, 067h, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h; 0x0e1a
        DB 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 070h, 002h, 083h, 0c4h, 008h, 066h; 0x0e28
        DB 068h, 069h, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch; 0x0e36
        DB 04fh, 026h, 0ffh, 09fh, 070h, 002h, 083h, 0c4h, 008h, 066h, 068h, 06ah, 032h, 000h; 0x0e44
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh; 0x0e52
        DB 070h, 002h, 083h, 0c4h, 008h, 066h, 068h, 06ch, 032h, 000h, 000h, 0ffh, 076h, 008h; 0x0e60
        DB 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 070h, 002h, 083h, 0c4h; 0x0e6e
        DB 008h, 066h, 068h, 06dh, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h; 0x0e7c
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 070h, 002h, 083h, 0c4h, 008h, 066h, 068h, 0c9h; 0x0e8a
        DB 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h; 0x0e98
        DB 0ffh, 09fh, 070h, 002h, 083h, 0c4h, 008h, 066h, 068h, 0cbh                        ; 0x0ea6

SEG23C  ENDS
        END
