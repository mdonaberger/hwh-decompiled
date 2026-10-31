; O21_08CA.ASM - MAIN16.DLL ord-21 cell [0x08ca,0x0a64) (410 B of 7044; seg 21 gid 0x10a0, fn [0x08ca,0x094d) + run [0x094d,0x0989) + the 2-fn chain [0x0989..0x0a64) (0989/0a0c)).
; Segment md5 7d2b556a3c592d1a538cb05751481ec6. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 24: st2 x5, st2+add x1, st3 x14, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG21C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG21C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x08ca even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op21_0c28$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op7_0ca8$qnv:FAR

SEG21C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG21C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x08ca | st2@ (57,0x1ace) park @0x08cb
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x08d7 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x08dc | st5@ (21,0x08b4) park @0x08e0; st2@ (21,0x07b0) park @0x08dd
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x08e2 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x08e7
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x08f5
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x08fd st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x0902
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x0910
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x091e
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0928 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x092d
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x093b
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0949 | st3@ (4,0x2908) park @0x094d
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0957 | st3@ (4,0x294a) park @0x0957
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0965 | st3@ (4,0x294a) park @0x0965
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0973 | st5@ (21,0x094d) park @0x097f
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0981 | st2@ (57,0x1ace) park @0x098a; st5@ (21,0x0965) park @0x0987
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x098f | st2@ (21,0x07b0) park @0x099c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0996 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x099b | st5@ (21,0x0973) park @0x099f; st2@ (21,0x07b0) park @0x099c
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x09a1 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x09a6
        DB 0eeh, 050h                                                                        ; 0x09b4
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x09b6 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x09bb
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x09c9
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x09d7
        DB 0eeh, 050h                                                                        ; 0x09e5
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x09e7 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x09ec
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x09fa
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0a08 | st2@ (57,0x1ace) park @0x0a0d
        DB 033h, 0c0h                                                                        ; 0x0a16
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a18 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 028h                              ; 0x0a1d
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0a26 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 01ch, 0ffh; 0x0a2b
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x0a39
        CALL   FAR PTR @Op7_0ca8$qnv                                                         ; 0x0a3e st3@ (7,0xca8) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h                                                ; 0x0a43
        MOV    WORD PTR ES:[BX+2], SEG @Op21_0c28$qnv                                        ; 0x0a49 st2@ (21,0xc28) EMITTED
        DB 026h, 0c7h                                                                        ; 0x0a4f
        DB 007h, 030h, 00ch, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x0a51
        DB 006h, 01fh, 05dh, 04dh, 0cbh                                                      ; 0x0a5f

SEG21C  ENDS
        END
