; O38_0CC1.ASM - MAIN16.DLL ord-38 cell [0x0cc1,0x0efc) (571 B of 6947; seg 38 gid 0x1128, fn [0x0cc1,0x0d1a) + fn [0x0d1a,0x0d41) + fn [0x0d41,0x0d74) + fn [0x0d74,0x0da1) + fn [0x0da1,0x0df9) + fn [0x0df9,0x0e55) + fn [0x0e55,0x0e7e) + fn [0x0e7e,0x0ea7) + fn [0x0ea7,0x0ecd) + fn [0x0ecd,0x0efc) - BYTE at the odd seam).
; Segment md5 ff3d367806f36c7f49224855847bdc6c. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 36: st2 x10, st2+add x3, st3 x23; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG38C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG38C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0cc1 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op38_0cc1$qnv@0x0cc1


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0f0e$qnv:FAR
        EXTRN   @Op5_06cc$qnv:FAR
        EXTRN   @Op5_075a$qnv:FAR
        EXTRN   @Op5_07e8$qnv:FAR
        EXTRN   @Op5_0841$qnv:FAR
        EXTRN   @Op5_090e$qnv:FAR
        EXTRN   @Op5_09c9$qnv:FAR
        EXTRN   @Op5_0aa1$qnv:FAR

SEG38C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG38C

        PUBLIC  @Op38_0cc1$qnv

@Op38_0cc1$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0cc1 | st2@ (57,0x28ee) park @0x0cc2
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ccd st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0cd2
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0ce0 | st2@ (38,0x09d6) park @0x0cea
        DB 007h, 0deh, 009h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0cee
        CALL   FAR PTR @Op5_07e8$qnv                                                         ; 0x0cf9 st3@ (5,0x7e8) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x0cfe
        DB 006h                                                                              ; 0x0d0c
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0d0d st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0d12 | st2@ (57,0x28ee) park @0x0d1b
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x0d20
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d26 st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                        ; 0x0d2b
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x0d35 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0d3a | st2@ (57,0x28ee) park @0x0d42
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                                ; 0x0d48
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d4e st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh, 076h; 0x0d53
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x0d61
        CALL   FAR PTR @Op24_0f0e$qnv                                                        ; 0x0d65 st3@ (24,0xf0e) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x0d6a | st2@ (57,0x28ee) park @0x0d75
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x0d78
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d80 st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh; 0x0d85
        DB 076h, 006h                                                                        ; 0x0d93
        CALL   FAR PTR @Op5_09c9$qnv                                                         ; 0x0d95 st3@ (5,0x9c9) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0d9a | st2@ (57,0x28ee) park @0x0da2
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0da8
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0dad st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x0db2
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0dbb st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 01ch, 0ffh; 0x0dc0
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x0dce
        CALL   FAR PTR @Op5_06cc$qnv                                                         ; 0x0dd3 st3@ (5,0x6cc) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0dd8 | st2@ (38,0x09d6) park @0x0de2
        DB 007h, 0deh, 009h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x0de6
        DB 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x0df4 | st2@ (57,0x28ee) park @0x0dfa
        DB 0d8h, 033h, 0c0h                                                                  ; 0x0e02
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0e05 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x0e0a
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0e13 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 020h, 066h; 0x0e18
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x0e26
        CALL   FAR PTR @Op5_075a$qnv                                                         ; 0x0e2f st3@ (5,0x75a) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0e34 | st2@ (38,0x09d6) park @0x0e3e
        DB 007h, 0deh, 009h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x0e42
        DB 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x0e50 | st2@ (57,0x28ee) park @0x0e56
        DB 0d8h, 033h, 0c0h                                                                  ; 0x0e5e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0e61 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0e66
        CALL   FAR PTR @Op5_0841$qnv                                                         ; 0x0e72 st3@ (5,0x841) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0e77 | st2@ (57,0x28ee) park @0x0e7f
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0e85
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0e8a st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0e8f
        CALL   FAR PTR @Op5_090e$qnv                                                         ; 0x0e9b st3@ (5,0x90e) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0ea0 | st2@ (57,0x28ee) park @0x0ea8
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0eae
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0eb3 st3@ (1,0x4106) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x0eb8
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x0ec1 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0ec6 | st2@ (57,0x28ee) park @0x0ece
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0ed4
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ed9 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 048h, 066h, 050h, 0ffh, 076h; 0x0ede
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x0eec
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x0ef0 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh                                          ; 0x0ef5

SEG38C  ENDS
        END
