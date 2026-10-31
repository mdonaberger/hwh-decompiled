; O13_18F8.ASM - MAIN16.DLL ord-13 cell [0x18f8,0x1b3b) (579 B of 7355; seg 13 gid 0x1060, the 3-fn chain [0x18f8..0x196b) (18f8/1921/1956) + run [0x196b,0x1990) + fn [0x1990,0x19a5) + run [0x19a5,0x19ca) + fn [0x19ca,0x19df) + run [0x19df,0x1a04) + fn [0x1a04,0x1a19) + run [0x1a19,0x1a3e) + fn [0x1a3e,0x1a53) + run [0x1a53,0x1a78) + fn [0x1a78,0x1a8d) + run [0x1a8d,0x1ab2) + fn [0x1ab2,0x1ac7) + run [0x1ac7,0x1aec) + fn [0x1aec,0x1b01) + run [0x1b01,0x1b26) + fn [0x1b26,0x1b3b)).
; Segment md5 60b82c4f479b3c06838d8dfae787a4b1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 32: st2 x11, st3 x21; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG13C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG13C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x18f8 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op5_0b5b$qnv:FAR
        EXTRN   @Op5_0d30$qnv:FAR
        EXTRN   @Op13_1259$qnv:FAR

SEG13C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG13C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x18f8 | st2@ (57,0x07b6) park @0x18f9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1904 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x1909
        CALL   FAR PTR @Op5_0d30$qnv                                                         ; 0x1915 st3@ (5,0xd30) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x191a | st2@ (57,0x07b6) park @0x1922
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                                ; 0x1928
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x192e st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah; 0x1933
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                ; 0x1941
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x1947 st3@ (5,0xb5b) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x194c | st2@ (57,0x07b6) park @0x1957
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x195a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1962 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1967
        DD     FAR PTR @Op13_1259$qnv                                                       ; 0x196b st3@ (13,0x1259) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x196f
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x197d
        DB 000h, 000h, 06bh, 019h, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x198b | st2@ (57,0x0846) park @0x1991
        DB 0d8h, 033h, 0c0h                                                                 ; 0x1999
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x199c st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x19a1
        DD     FAR PTR @Op13_1259$qnv                                                       ; 0x19a5 st3@ (13,0x1259) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x19a9
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x19b7
        DB 000h, 000h, 0a5h, 019h, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x19c5 | st2@ (57,0x087e) park @0x19cb
        DB 0d8h, 033h, 0c0h                                                                 ; 0x19d3
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x19d6 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x19db
        DD     FAR PTR @Op13_1259$qnv                                                       ; 0x19df st3@ (13,0x1259) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x19e3
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x19f1
        DB 000h, 000h, 0dfh, 019h, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x19ff | st2@ (57,0x127c) park @0x1a05
        DB 0d8h, 033h, 0c0h                                                                 ; 0x1a0d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1a10 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1a15
        DD     FAR PTR @Op13_1259$qnv                                                       ; 0x1a19 st3@ (13,0x1259) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1a1d
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x1a2b
        DB 000h, 000h, 019h, 01ah, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x1a39 | st2@ (57,0x1ace) park @0x1a3f
        DB 0d8h, 033h, 0c0h                                                                 ; 0x1a47
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1a4a st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1a4f
        DD     FAR PTR @Op13_1259$qnv                                                       ; 0x1a53 st3@ (13,0x1259) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1a57
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x1a65
        DB 000h, 000h, 053h, 01ah, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x1a73 | st2@ (57,0x1bae) park @0x1a79
        DB 0d8h, 033h, 0c0h                                                                 ; 0x1a81
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1a84 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1a89
        DD     FAR PTR @Op13_1259$qnv                                                       ; 0x1a8d st3@ (13,0x1259) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1a91
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x1a9f
        DB 000h, 000h, 08dh, 01ah, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x1aad | st2@ (57,0x1c9e) park @0x1ab3
        DB 0d8h, 033h, 0c0h                                                                 ; 0x1abb
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1abe st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1ac3
        DD     FAR PTR @Op13_1259$qnv                                                       ; 0x1ac7 st3@ (13,0x1259) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1acb
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x1ad9
        DB 000h, 000h, 0c7h, 01ah, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x1ae7 | st2@ (57,0x1f94) park @0x1aed
        DB 0d8h, 033h, 0c0h                                                                 ; 0x1af5
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1af8 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1afd
        DD     FAR PTR @Op13_1259$qnv                                                       ; 0x1b01 st3@ (13,0x1259) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1b05
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x1b13
        DB 000h, 000h, 001h, 01bh, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x1b21 | st2@ (57,0x2106) park @0x1b27
        DB 0d8h, 033h, 0c0h                                                                 ; 0x1b2f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1b32 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x1b37

SEG13C  ENDS
        END
