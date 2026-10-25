; O41_0921.ASM - MAIN16.DLL ord-41 cell [0x0921,0x0ab5) (404 B of 5595; seg 41 gid 0x1140, fns [0x0921..0x0a91) + run [0x0a91,0x0ab5) - replica band 2 tail).
; Segment md5 e0f850b1988be2ea0e1375c36cf59af1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 27: st2 x9, st3 x18; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG41C block in
; S27CUT-A/B.RSP directly after the wave-W1B block (after O54_0EA8.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG41C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0921 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2a, org run 20261023-2235, lane WaveW2a.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op5_0841$qnv:FAR
        EXTRN   @Op5_090e$qnv:FAR
        EXTRN   @Op5_0aa1$qnv:FAR
        EXTRN   @Op5_0b5b$qnv:FAR
        EXTRN   @Op5_0c72$qnv:FAR
        EXTRN   @Op5_0cd2$qnv:FAR
        EXTRN   @Op5_0d30$qnv:FAR

SEG41C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG41C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0921 | st2@ (57,0x2958) park @0x0922
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x092d st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0932
        CALL   FAR PTR @Op5_0841$qnv                                                         ; 0x093e st3@ (5,0x841) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0943 | st2@ (57,0x2958) park @0x094b
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0951
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0956 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x095b
        CALL   FAR PTR @Op5_090e$qnv                                                         ; 0x0967 st3@ (5,0x90e) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x096c | st2@ (57,0x2958) park @0x0974
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x097a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x097f st3@ (1,0x4106) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x0984
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x098d st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0992 | st2@ (57,0x2958) park @0x099a
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x09a0
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x09a5 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 048h, 066h, 050h, 0ffh, 076h; 0x09aa
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x09b8
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x09bc st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x09c1 | st2@ (57,0x2958) park @0x09c9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x09cf
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x09d4 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x09d9
        CALL   FAR PTR @Op5_0c72$qnv                                                         ; 0x09e5 st3@ (5,0xc72) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x09ea | st2@ (57,0x2958) park @0x09f2
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x09f8
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x09fd st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh; 0x0a02
        DB 076h, 006h                                                                        ; 0x0a10
        CALL   FAR PTR @Op5_0cd2$qnv                                                         ; 0x0a12 st3@ (5,0xcd2) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0a17 | st2@ (57,0x2958) park @0x0a1f
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0a25
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a2a st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0a2f
        CALL   FAR PTR @Op5_0d30$qnv                                                         ; 0x0a3b st3@ (5,0xd30) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0a40 | st2@ (57,0x2958) park @0x0a48
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                                ; 0x0a4e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a54 st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah; 0x0a59
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                ; 0x0a67
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x0a6d st3@ (5,0xb5b) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x0a72 | st2@ (57,0x2958) park @0x0a7d
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x0a80
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a88 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h; 0x0a8d | st3@ (40,0x2666) park @0x0a91
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h; 0x0a9b
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 091h, 00ah            ; 0x0aa9

SEG41C  ENDS
        END
