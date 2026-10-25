; O23_0903.ASM - MAIN16.DLL ord-23 cell [0x0903,0x0b6c) (617 B of 6552; seg 23 gid 0x10b0, fns [0x0981,0x0a07)/[0x0a07,0x0a43)/[0x0a43,0x0a74)/[0x0a74,0x0afe)/[0x0afe,0x0b6c) + run [0x0903,0x0981)).
; Segment md5 d7e65a301d5ccd202b8fe651ca18ad00. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 18: st2 x5, st3 x13.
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
; BYTE SEGDEF (start 0x0903 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2b, org run 20261023-2328, lane WaveW2b.

        .286

        EXTRN   @Op1_4106$qnv:FAR

SEG23C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG23C

        DB 0c6h, 046h, 0fdh, 001h, 066h, 083h, 03eh, 050h, 04fh, 000h, 074h, 068h, 0ffh, 036h; 0x0903
        DB 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h; 0x0911 | st3@ (44,0x2a1c) park @0x0918
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 052h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh; 0x091f
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 088h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0fah, 089h; 0x092d
        DB 046h, 0f8h, 066h, 083h, 07eh, 0f8h, 000h, 074h, 033h, 066h, 08bh, 046h, 00ah, 066h; 0x093b
        DB 089h, 046h, 0f4h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0fah, 0ffh, 076h; 0x0949
        DB 0f8h, 0c4h, 05eh, 0f8h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 0c4h, 05eh; 0x0957
        DB 0f8h, 026h, 0c4h, 05fh, 004h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h; 0x0965
        DB 00ch, 088h, 046h, 0fdh, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh; 0x0973
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h      ; 0x0981 | st2@ (57,0x1bae) park @0x0982
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x098e st3@ (1,0x4106) EMITTED
        DB 056h, 033h, 0f6h, 066h, 083h, 03eh, 050h, 04fh, 000h, 074h, 05fh, 0ffh, 036h, 052h; 0x0993
        DB 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah; 0x09a1 | st3@ (44,0x2a1c) park @0x09a7
        DB 0c0h, 075h, 04bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h; 0x09af
        DB 0ffh, 09fh, 088h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h; 0x09bd
        DB 083h, 07eh, 0fah, 000h, 074h, 02ch, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0f6h; 0x09cb
        DB 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 006h, 026h; 0x09d9
        DB 0ffh, 077h, 004h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0c4h, 01fh, 026h; 0x09e7
        DB 0ffh, 05fh, 008h, 083h, 0c4h, 008h, 08bh, 0f0h, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh; 0x09f5
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0a03 | st2@ (57,0x1bae) park @0x0a08
        DB 0b8h, 002h, 000h                                                                  ; 0x0a11
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a14 st3@ (1,0x4106) EMITTED
        DB 0c6h, 046h, 0fdh, 001h, 066h, 083h, 03eh, 050h, 04fh, 000h, 074h, 014h, 0ffh, 036h; 0x0a19
        DB 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h; 0x0a27 | st3@ (44,0x2a1c) park @0x0a2e
        DB 00ah, 0c0h, 074h, 000h, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh; 0x0a35
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0a43 | st2@ (57,0x1bae) park @0x0a44
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a4f st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 03eh, 050h, 04fh, 000h, 074h, 014h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h; 0x0a54
        DB 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 000h; 0x0a62 | st3@ (44,0x2a1c) park @0x0a65
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0a70 | st2@ (57,0x1bae) park @0x0a75
        DB 0b8h, 006h, 000h                                                                  ; 0x0a7e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a81 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 03eh, 04ch, 04fh, 000h, 074h, 069h, 066h, 083h, 03eh, 050h, 04fh, 000h; 0x0a86
        DB 074h, 061h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h; 0x0a94 | st3@ (40,0x0c38) park @0x0a9f
        DB 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 04dh, 0ffh, 036h, 052h, 04fh, 0ffh, 036h; 0x0aa2
        DB 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 075h, 039h; 0x0ab0 | st3@ (40,0x0c1b) park @0x0ab3
        DB 08bh, 046h, 006h, 089h, 046h, 0fch, 0c4h, 01eh, 04ch, 04fh, 066h, 026h, 08bh, 047h; 0x0abe
        DB 01ch, 066h, 089h, 046h, 0f8h, 0c4h, 05eh, 0f8h, 066h, 026h, 083h, 0bfh, 096h, 000h; 0x0acc
        DB 000h, 074h, 01ah, 0ffh, 076h, 0fch, 0c4h, 05eh, 0f8h, 026h, 0ffh, 0b7h, 098h, 000h; 0x0ada
        DB 026h, 0ffh, 0b7h, 096h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0ebh; 0x0ae8 | st3@ (11,0x06c1) park @0x0aee
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0af6 | st2@ (57,0x1bae) park @0x0aff
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h                                          ; 0x0b04
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b0b st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 03eh, 04ch, 04fh, 000h, 074h, 04dh, 066h, 083h, 03eh, 058h, 04fh, 000h; 0x0b10
        DB 075h, 045h, 08bh, 046h, 00ah, 089h, 046h, 0fch, 066h, 08bh, 046h, 006h, 066h, 089h; 0x0b1e
        DB 046h, 0f8h, 0c4h, 01eh, 04ch, 04fh, 066h, 026h, 08bh, 047h, 01ch, 066h, 089h, 046h; 0x0b2c
        DB 0f4h, 0c4h, 05eh, 0f4h, 066h, 026h, 083h, 0bfh, 096h, 000h, 000h, 074h, 01eh, 0ffh; 0x0b3a
        DB 076h, 0fch, 066h, 0ffh, 076h, 0f8h, 0c4h, 05eh, 0f4h, 026h, 0ffh, 0b7h, 098h, 000h; 0x0b48
        DB 026h, 0ffh, 0b7h, 096h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0ebh; 0x0b56 | st3@ (11,0x06ac) park @0x0b5c
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x0b64

SEG23C  ENDS
        END
