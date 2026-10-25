; O52_0857.ASM - MAIN16.DLL ord-52 cell [0x0857,0x0b5a) (771 B of 6693; seg 52 gid 0x1198, the 747-B run [0x0857,0x0a41) + fn [0x0a41,0x0b5a)).
; Segment md5 98cdf2aee0256818e57b678eceea9484. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 18: st2 x1, st2+add x1, st3 x16; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG52C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG52C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0857 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR
        EXTRN   @Op5_095b$qnv:FAR
        EXTRN   @Op18_0315$qnv:FAR

SEG52C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG52C

        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 089h, 046h, 0f6h, 0b9h, 009h; 0x0857
        DB 000h, 0bbh, 00bh, 00ah, 066h, 02eh, 08bh, 007h, 066h, 03bh, 046h, 0f6h, 074h, 008h; 0x0865
        DB 083h, 0c3h, 004h, 0e2h, 0f1h, 0e9h, 089h, 001h, 003h, 0c9h, 003h, 0d9h, 02eh, 0ffh; 0x0873
        DB 067h, 012h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 010h, 0c4h, 05eh, 006h, 026h, 0ffh; 0x0881
        DB 077h, 01bh, 026h, 0ffh, 077h, 019h, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh; 0x088f
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0e9h, 05ch, 001h, 0c4h, 05eh, 006h; 0x089d | st3@ (50,0x2125) park @0x089e
        DB 026h, 0ffh, 077h, 010h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01bh, 026h, 0ffh, 077h; 0x08ab
        DB 019h, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h; 0x08b9 | st3@ (50,0x1419) park @0x08c3
        DB 083h, 0c4h, 00ah, 0e9h, 037h, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 010h, 0c4h; 0x08c7
        DB 05eh, 006h, 026h, 0ffh, 077h, 01bh, 026h, 0ffh, 077h, 019h, 09ah, 0ffh, 0ffh, 000h; 0x08d5 | st3@ (12,0x071c) park @0x08e0
        DB 000h, 083h, 0c4h, 004h, 052h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01bh, 026h; 0x08e3
        DB 0ffh, 077h, 019h, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh; 0x08f1 | st3@ (50,0x1113) park @0x08fd
        DB 000h, 000h, 083h, 0c4h, 00eh, 0e9h, 0fdh, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h; 0x08ff
        DB 010h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 019h, 005h, 039h, 000h, 026h, 0ffh, 077h; 0x090d
        DB 01bh, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01bh, 026h, 0ffh, 077h, 019h, 0ffh; 0x091b
        DB 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x0929 | st3@ (50,0x1cf9) park @0x0931
        DB 00eh, 0e9h, 0c9h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 010h, 0c4h, 05eh, 006h; 0x0937
        DB 026h, 0ffh, 077h, 01bh, 026h, 0ffh, 077h, 019h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x0945 | st3@ (12,0x0764) park @0x094e
        DB 0c4h, 004h, 052h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01bh, 026h, 0ffh, 077h; 0x0953
        DB 019h, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h; 0x0961 | st3@ (50,0x0d9c) park @0x096b
        DB 083h, 0c4h, 00eh, 0e9h, 08fh, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 010h, 0c4h; 0x096f
        DB 05eh, 006h, 026h, 0ffh, 077h, 01bh, 026h, 0ffh, 077h, 019h, 09ah, 0ffh, 0ffh, 000h; 0x097d | st3@ (12,0x11df) park @0x0988
        DB 000h, 083h, 0c4h, 004h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01bh, 026h, 0ffh; 0x098b
        DB 077h, 019h, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h; 0x0999 | st3@ (50,0x1e96) park @0x09a4
        DB 000h, 083h, 0c4h, 00ch, 0ebh, 057h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 010h, 0c4h; 0x09a7
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 019h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah; 0x09b5
        DB 026h, 080h, 07fh, 03dh, 000h, 074h, 01ah, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 017h; 0x09c3
        DB 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 005h; 0x09d1
        DB 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h; 0x09df
        DB 01bh, 026h, 0ffh, 077h, 019h, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 09ah; 0x09ed
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 0ebh, 000h, 08dh, 066h, 0feh, 01fh, 05dh; 0x09fb | st3@ (50,0x1ec4) park @0x09fb
        DB 04dh, 0cbh, 0ffh, 0ffh, 0ffh, 0ffh, 002h, 000h, 000h, 000h, 003h, 000h, 000h, 000h; 0x0a09
        DB 004h, 000h, 000h, 000h, 007h, 000h, 000h, 000h, 00eh, 000h, 000h, 000h, 00fh, 000h; 0x0a17
        DB 000h, 000h, 010h, 000h, 000h, 000h, 013h, 000h, 000h, 000h, 083h, 008h, 0cdh, 008h; 0x0a25
        DB 007h, 009h, 03bh, 009h, 0a8h, 008h, 0adh, 009h, 007h, 009h, 007h, 009h, 075h, 009h; 0x0a33
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h      ; 0x0a41 | st2@ (57,0x37fc) park @0x0a42
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a4e st3@ (1,0x4106) EMITTED
        DB 056h, 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 031h                        ; 0x0a53
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0a5d st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 0d5h; 0x0a62
        DB 000h, 0c4h, 05eh, 00ah, 066h, 026h, 083h, 07fh, 004h, 000h, 076h, 013h, 066h, 06ah; 0x0a70
        DB 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah                                          ; 0x0a7e
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x0a85 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 052h, 050h, 0ffh, 076h, 008h; 0x0a8a
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0dbh, 0fbh, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h; 0x0a98
        DB 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 07ch, 00ch, 08bh, 046h, 006h, 005h; 0x0aa6 | st2@ (52,0x0c74) park @0x0aa9
        DB 01dh, 000h, 0ffh, 076h, 008h, 050h                                               ; 0x0ab4
        CALL   FAR PTR @Op18_0315$qnv                                                       ; 0x0aba st3@ (18,0x315) EMITTED
        DB 083h, 0c4h, 004h, 033h, 0f6h, 0ebh, 039h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h; 0x0abf
        DB 0fah, 066h, 0ffh, 076h, 0fah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah                 ; 0x0acd
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x0ad8 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0ffh, 076h, 0f8h, 0ffh, 076h; 0x0add
        DB 0f6h, 08bh, 046h, 006h, 005h, 01dh, 000h, 0ffh, 076h, 008h, 050h                  ; 0x0aeb
        CALL   FAR PTR @Op5_095b$qnv                                                         ; 0x0af6 st3@ (5,0x95b) EMITTED
        DB 083h, 0c4h, 008h, 046h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 00ah, 066h, 026h, 03bh; 0x0afb
        DB 047h, 004h, 072h, 0b9h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00eh, 066h, 026h, 089h; 0x0b09
        DB 047h, 02dh, 0c4h, 05eh, 00ah, 066h, 026h, 083h, 07fh, 004h, 001h, 076h, 022h, 0c4h; 0x0b17
        DB 05eh, 006h, 066h, 026h, 083h, 07fh, 02dh, 000h, 07eh, 017h, 0c4h, 05eh, 006h, 066h; 0x0b25
        DB 026h, 083h, 07fh, 02dh, 012h, 074h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h; 0x0b33
        DB 02dh, 0ffh, 0ffh, 0ffh, 0ffh, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h; 0x0b41
        DB 08bh, 046h, 006h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                  ; 0x0b4f

SEG52C  ENDS
        END
