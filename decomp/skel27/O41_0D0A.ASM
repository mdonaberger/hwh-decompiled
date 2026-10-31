; O41_0D0A.ASM - MAIN16.DLL ord-41 cell [0x0d0a,0x0ffc) (754 B of 5595; seg 41 gid 0x1140, fns [0x0d0a..0x0ffc) - replica band 3 tail (15 fns)).
; Segment md5 e0f850b1988be2ea0e1375c36cf59af1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 49: st2 x15, st2+add x2, st3 x32; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG41C block in
; S27CUT-A/B.RSP directly after the wave-W1B block (after O54_0EA8.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG41C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0d0a even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2a, org run 20261023-2235, lane WaveW2a.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR
        EXTRN   @Op24_0f0e$qnv:FAR
        EXTRN   @Op5_06cc$qnv:FAR
        EXTRN   @Op5_075a$qnv:FAR
        EXTRN   @Op5_0841$qnv:FAR
        EXTRN   @Op5_090e$qnv:FAR
        EXTRN   @Op5_095b$qnv:FAR
        EXTRN   @Op5_09c9$qnv:FAR
        EXTRN   @Op5_0aa1$qnv:FAR
        EXTRN   @Op5_0b5b$qnv:FAR
        EXTRN   @Op5_0c72$qnv:FAR
        EXTRN   @Op5_0cd2$qnv:FAR
        EXTRN   @Op5_0d30$qnv:FAR

SEG41C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG41C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0d0a | st2@ (57,0x2958) park @0x0d0b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d16 st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                        ; 0x0d1b
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x0d25 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0d2a | st2@ (57,0x2958) park @0x0d32
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                                ; 0x0d38
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d3e st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh, 076h; 0x0d43
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x0d51
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x0d55 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x0d5a | st2@ (57,0x2958) park @0x0d65
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                              ; 0x0d68
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d71 st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh, 076h; 0x0d76
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x0d84
        CALL   FAR PTR @Op24_0f0e$qnv                                                        ; 0x0d88 st3@ (24,0xf0e) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x0d8d | st2@ (57,0x2958) park @0x0d98
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x0d9b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0da3 st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh; 0x0da8
        DB 076h, 006h                                                                        ; 0x0db6
        CALL   FAR PTR @Op5_09c9$qnv                                                         ; 0x0db8 st3@ (5,0x9c9) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0dbd | st2@ (57,0x2958) park @0x0dc5
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0dcb
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0dd0 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x0dd5
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0dde st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 01ch, 0ffh; 0x0de3
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x0df1
        CALL   FAR PTR @Op5_06cc$qnv                                                         ; 0x0df6 st3@ (5,0x6cc) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0dfb | st2@ (40,0x2693) park @0x0e05
        DB 007h, 09bh, 026h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x0e09
        DB 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x0e17 | st2@ (57,0x2958) park @0x0e1d
        DB 0d8h, 033h, 0c0h                                                                  ; 0x0e25
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0e28 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x0e2d
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0e36 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 020h, 066h; 0x0e3b
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x0e49
        CALL   FAR PTR @Op5_075a$qnv                                                         ; 0x0e52 st3@ (5,0x75a) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0e57 | st2@ (40,0x2693) park @0x0e61
        DB 007h, 09bh, 026h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x0e65
        DB 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x0e73 | st2@ (57,0x2958) park @0x0e79
        DB 0d8h, 033h, 0c0h                                                                  ; 0x0e81
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0e84 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0e89
        CALL   FAR PTR @Op5_0841$qnv                                                         ; 0x0e95 st3@ (5,0x841) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0e9a | st2@ (57,0x2958) park @0x0ea2
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0ea8
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ead st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0eb2
        CALL   FAR PTR @Op5_090e$qnv                                                         ; 0x0ebe st3@ (5,0x90e) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0ec3 | st2@ (57,0x2958) park @0x0ecb
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0ed1
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ed6 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0edb
        CALL   FAR PTR @Op5_095b$qnv                                                         ; 0x0ee7 st3@ (5,0x95b) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0eec | st2@ (57,0x2958) park @0x0ef4
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0efa
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0eff st3@ (1,0x4106) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x0f04
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x0f0d st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0f12 | st2@ (57,0x2958) park @0x0f1a
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0f20
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f25 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 048h, 066h, 050h, 0ffh, 076h; 0x0f2a
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x0f38
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x0f3c st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0f41 | st2@ (57,0x2958) park @0x0f49
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0f4f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f54 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0f59
        CALL   FAR PTR @Op5_0c72$qnv                                                         ; 0x0f65 st3@ (5,0xc72) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0f6a | st2@ (57,0x2958) park @0x0f72
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0f78
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f7d st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh; 0x0f82
        DB 076h, 006h                                                                        ; 0x0f90
        CALL   FAR PTR @Op5_0cd2$qnv                                                         ; 0x0f92 st3@ (5,0xcd2) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0f97 | st2@ (57,0x2958) park @0x0f9f
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0fa5
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0faa st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0faf
        CALL   FAR PTR @Op5_0d30$qnv                                                         ; 0x0fbb st3@ (5,0xd30) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0fc0 | st2@ (57,0x2958) park @0x0fc8
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                                ; 0x0fce
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0fd4 st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah; 0x0fd9
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                ; 0x0fe7
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x0fed st3@ (5,0xb5b) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                        ; 0x0ff2

SEG41C  ENDS
        END
