; O18_04C2.ASM - MAIN16.DLL ord-18 cell [0x04c2,0x070c) (586 B of 7962; seg 18 gid 0x1088, the 3-fn chain [0x04c2..0x054d) (04c2/04ef/0518) + run [0x054d,0x054e) + fn [0x054e,0x0563) + run [0x0563,0x0588) + fn [0x0588,0x059d) + run [0x059d,0x05c1) + the 2-fn chain [0x05c1..0x0609) (05c1/05f4) + run [0x0609,0x0676) + fn [0x0676,0x070c)).
; Segment md5 e4133980c8da009cce8bf5fd64226851. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 36: st2 x9, st3 x23, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG18C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG18C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x04c2 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op5_0b5b$qnv:FAR
        EXTRN   @Op5_0cd2$qnv:FAR
        EXTRN   @Op5_0d30$qnv:FAR
        EXTRN   @Op6_1749$qnv:FAR

SEG18C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG18C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x04c2 | st2@ (57,0x087e) park @0x04c3
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x04ce st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh; 0x04d3
        DB 076h, 006h                                                                        ; 0x04e1
        CALL   FAR PTR @Op5_0cd2$qnv                                                         ; 0x04e3 st3@ (5,0xcd2) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x04e8 | st2@ (57,0x087e) park @0x04f0
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x04f6
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x04fb st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0500
        CALL   FAR PTR @Op5_0d30$qnv                                                         ; 0x050c st3@ (5,0xd30) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0511 | st2@ (57,0x087e) park @0x0519
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                                ; 0x051f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0525 st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah; 0x052a
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                ; 0x0538
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x053e st3@ (5,0xb5b) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 000h, 0b8h, 0ffh, 0ffh; 0x0543 | st2@ (57,0x2c14) park @0x054f
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                              ; 0x0551
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x055a st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x055f
        DD     FAR PTR @Op6_1749$qnv                                                        ; 0x0563 st3@ (6,0x1749) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0567
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0575
        DB 000h, 000h, 063h, 005h, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x0583 | st2@ (57,0x2cfa) park @0x0589
        DB 0d8h, 033h, 0c0h                                                                 ; 0x0591
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0594 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x0599
        DD     FAR PTR @Op6_1749$qnv                                                        ; 0x059d st3@ (6,0x1749) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x05a1
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x05af
        DB 000h, 000h, 09dh, 005h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x05bd | st2@ (57,0x2cfa) park @0x05c2
        DB 0b8h, 004h, 000h                                                                 ; 0x05cb
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x05ce st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh, 076h; 0x05d3
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x05e1
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x05e5 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x05ea | st2@ (57,0x37fc) park @0x05f5
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x05f8
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0600 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x0605
        DD     FAR PTR @Op6_1749$qnv                                                        ; 0x0609 st3@ (6,0x1749) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x060d
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x061b
        DB 000h, 000h, 009h, 006h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h; 0x0629 | st3@ (4,0x2908) park @0x062e
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h; 0x0637 | st3@ (4,0x294a) park @0x063c
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h; 0x0645 | st3@ (4,0x294a) park @0x064a
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h; 0x0653
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh; 0x0661 | st5@ (18,0x062e) park @0x0664; st5@ (18,0x063c) park @0x066c
        DB 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x066f | st5@ (18,0x064a) park @0x0674; st2@ (57,0x0f0a) park @0x0677
        DB 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                               ; 0x067d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0683 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0688 | st5@ (18,0x0658) park @0x068c; st2@ (18,0x062e) park @0x0689
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x068e st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x0693
        DB 0eeh, 050h                                                                        ; 0x06a1
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x06a3 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x06a8
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x06b6
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x06bb st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x06c0
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x06cb st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x06d0
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x06de
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x06e7 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x06ec
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x06fa
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0708

SEG18C  ENDS
        END
