; O13_1B3B.ASM - MAIN16.DLL ord-13 cell [0x1b3b,0x1cbb) (384 B of 7355; seg 13 gid 0x1060, run [0x1b3b,0x1b60) + fn [0x1b60,0x1b75) + run [0x1b75,0x1b9a) + fn [0x1b9a,0x1baf) + run [0x1baf,0x1bd4) + fn [0x1bd4,0x1be9) + run [0x1be9,0x1c0e) + fn [0x1c0e,0x1c23) + run [0x1c23,0x1c48) + fn [0x1c48,0x1c5d) + run [0x1c5d,0x1c82) + fn [0x1c82,0x1c97) + the 36-B tail run [0x1c97,0x1cbb)).
; Segment md5 60b82c4f479b3c06838d8dfae787a4b1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 19: st2 x6, st3 x13; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG13C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG13C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1b3b ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op13_1259$qnv:FAR

SEG13C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG13C

        DD     FAR PTR @Op13_1259$qnv                                                       ; 0x1b3b st3@ (13,0x1259) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1b3f
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x1b4d
        DB 000h, 000h, 03bh, 01bh, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x1b5b | st2@ (57,0x22bc) park @0x1b61
        DB 0d8h, 033h, 0c0h                                                                 ; 0x1b69
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1b6c st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1b71
        DD     FAR PTR @Op13_1259$qnv                                                       ; 0x1b75 st3@ (13,0x1259) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1b79
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x1b87
        DB 000h, 000h, 075h, 01bh, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x1b95 | st2@ (57,0x28ee) park @0x1b9b
        DB 0d8h, 033h, 0c0h                                                                 ; 0x1ba3
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1ba6 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1bab
        DD     FAR PTR @Op13_1259$qnv                                                       ; 0x1baf st3@ (13,0x1259) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1bb3
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x1bc1
        DB 000h, 000h, 0afh, 01bh, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x1bcf | st2@ (57,0x28ee) park @0x1bd5
        DB 0d8h, 033h, 0c0h                                                                 ; 0x1bdd
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1be0 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1be5
        DD     FAR PTR @Op13_1259$qnv                                                       ; 0x1be9 st3@ (13,0x1259) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1bed
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x1bfb
        DB 000h, 000h, 0e9h, 01bh, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x1c09 | st2@ (57,0x2c88) park @0x1c0f
        DB 0d8h, 033h, 0c0h                                                                 ; 0x1c17
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1c1a st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1c1f
        DD     FAR PTR @Op13_1259$qnv                                                       ; 0x1c23 st3@ (13,0x1259) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1c27
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x1c35
        DB 000h, 000h, 023h, 01ch, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x1c43 | st2@ (57,0x2cfa) park @0x1c49
        DB 0d8h, 033h, 0c0h                                                                 ; 0x1c51
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1c54 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1c59
        DD     FAR PTR @Op13_1259$qnv                                                       ; 0x1c5d st3@ (13,0x1259) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1c61
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x1c6f
        DB 000h, 000h, 05dh, 01ch, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x1c7d | st2@ (57,0x2e48) park @0x1c83
        DB 0d8h, 033h, 0c0h                                                                 ; 0x1c8b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1c8e st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1c93
        DD     FAR PTR @Op13_1259$qnv                                                       ; 0x1c97 st3@ (13,0x1259) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1c9b
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x1ca9
        DB 000h, 000h, 097h, 01ch                                                           ; 0x1cb7

SEG13C  ENDS
        END
