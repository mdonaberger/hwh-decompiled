; O49_0957.ASM - MAIN16.DLL ord-49 cell [0x0957,0x0a4d) (246 B of 6810; seg 49 gid 0x1180, the 246-B fn [0x0957,0x0a4d)).
; Segment md5 47b33d019e64e39dc07f58979fa3143f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 12: st2 x1, st2+add x1, st3 x10; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG49C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27B.ASM's SEG49C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0957 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op49_0957$qnv@0x0957


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op7_0d36$qnv:FAR

SEG49C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG49C

        PUBLIC  @Op49_0957$qnv

@Op49_0957$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0957 | st2@ (57,0x2e48) park @0x0958
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0963 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0968
        DB 000h, 00fh, 084h, 0cdh, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h; 0x0976 | st2@ (49,0x1034) park @0x0982
        DB 026h, 0c7h, 007h, 03ch, 010h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 01eh, 000h; 0x0984
        DB 074h, 040h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01eh, 026h, 0ffh, 077h, 002h, 026h; 0x0992
        DB 0ffh, 037h                                                                        ; 0x09a0
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x09a2 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01eh, 026h, 0ffh, 077h, 006h; 0x09a7
        DB 026h, 0ffh, 077h, 004h                                                            ; 0x09b5
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x09b9 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 020h, 026h, 0ffh, 077h, 01eh; 0x09be
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x09cc st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 06ah, 002h, 08bh, 046h, 006h, 005h, 08eh, 000h, 0ffh, 076h, 008h; 0x09d1
        DB 050h                                                                              ; 0x09df
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x09e0 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 06ah, 000h, 0ffh, 076h, 008h; 0x09e5
        DB 050h                                                                              ; 0x09f3
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x09f4 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 046h, 000h, 0ffh, 076h, 008h; 0x09f9
        DB 050h                                                                              ; 0x0a07
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0a08 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 022h, 000h, 0ffh, 076h, 008h; 0x0a0d
        DB 050h                                                                              ; 0x0a1b
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0a1c st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                 ; 0x0a21
        CALL   FAR PTR @Op7_0d36$qnv                                                        ; 0x0a2c st3@ (7,0xd36) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x0a31
        DB 006h                                                                             ; 0x0a3f
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0a40 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x0a45

SEG49C  ENDS
        END
