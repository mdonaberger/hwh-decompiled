; O49_0F6C.ASM - MAIN16.DLL ord-49 cell [0x0f6c,0x1094) (296 B of 6810; seg 49 gid 0x1180, the 6-fn stub band [0x0f6c..0x1034) (0f6c/0f81/0f9c/0fc8/0ffc/101c) + run [0x1034,0x1094)).
; Segment md5 47b33d019e64e39dc07f58979fa3143f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 25: st2 x6, st3 x16, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG49C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27B.ASM's SEG49C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0f6c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=4, data=0, record-demand asserted):
;   @Op49_0f6c$qnv@0x0f6c, @Op49_0f81$qnv@0x0f81, @Op49_0f9c$qnv@0x0f9c
;   @Op49_0fc8$qnv@0x0fc8


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0727$qnv:FAR
        EXTRN   @Op24_07a5$qnv:FAR
        EXTRN   @Op25_192e$qnv:FAR
        EXTRN   @Op49_0957$qnv:FAR
        EXTRN   @Op49_0a4d$qnv:FAR

SEG49C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG49C

        PUBLIC  @Op49_0f6c$qnv, @Op49_0f81$qnv, @Op49_0f9c$qnv, @Op49_0fc8$qnv

@Op49_0f6c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0f6c | st2@ (57,0x2e48) park @0x0f6d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f78 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x0f7d
@Op49_0f81$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x0f81 | st2@ (57,0x2e48) park @0x0f82
        DB 033h, 0c0h                                                                        ; 0x0f8b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f8d st3@ (1,0x4106) EMITTED
        DB 0bah, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 01fh, 05dh, 04dh, 0cbh                       ; 0x0f92
@Op49_0f9c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h                                                           ; 0x0f9c | st2@ (57,0x2e48) park @0x0f9d
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x0fa0
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0fa8 st3@ (1,0x4106) EMITTED
        DB 06ah, 000h, 06ah, 004h, 0ffh, 076h, 006h, 0ffh, 036h, 046h, 04fh, 0ffh, 036h, 044h; 0x0fad
        DB 04fh                                                                              ; 0x0fbb
        CALL   FAR PTR @Op24_07a5$qnv                                                        ; 0x0fbc st3@ (24,0x7a5) EMITTED
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh                                         ; 0x0fc1
@Op49_0fc8$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                         ; 0x0fc8 | st2@ (57,0x2e48) park @0x0fc9
        DB 01eh, 08eh, 0d8h, 0b8h, 002h, 000h                                                ; 0x0fcf
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0fd5 st3@ (1,0x4106) EMITTED
        DB 066h, 06ah, 000h, 06ah, 004h, 0ffh, 036h, 046h, 04fh, 0ffh, 036h, 044h, 04fh      ; 0x0fda
        CALL   FAR PTR @Op24_0727$qnv                                                        ; 0x0fe7 st3@ (24,0x727) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 046h, 0fch, 08bh, 046h, 0fch, 08dh, 066h, 0feh, 01fh, 05dh; 0x0fec
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h; 0x0ffa | st2@ (57,0x2e48) park @0x0ffd
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1008 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 057h, 020h, 026h, 08bh, 047h, 01eh, 01fh, 05dh, 04dh; 0x100d
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h      ; 0x101b | st2@ (57,0x2e48) park @0x101d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1028 st3@ (1,0x4106) EMITTED
        DB 0b8h, 003h, 000h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x102d
; MINTS TQ5B (readout 028): @Op49_1034$qnv @0x1034 (zero image bytes).
        PUBLIC  @Op49_1034$qnv
@Op49_1034$qnv  LABEL   BYTE
        DD     FAR PTR @Op25_192e$qnv                                                       ; 0x1034 st3@ (25,0x192e) EMITTED
        DB 000h, 000h, 000h, 000h                                                           ; 0x1038
        DD     FAR PTR @Op49_0957$qnv                                                       ; 0x103c st3@ (49,0x957) EMITTED
        DD     FAR PTR @Op49_0a4d$qnv                                                       ; 0x1040 st3@ (49,0xa4d) EMITTED
        DD     FAR PTR @Op49_0f6c$qnv                                                       ; 0x1044 st3@ (49,0xf6c) EMITTED
        DD     FAR PTR @Op49_0f81$qnv                                                       ; 0x1048 st3@ (49,0xf81) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h; 0x104c | st3@ (4,0x2908) park @0x104c
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x105a | st3@ (4,0x294a) park @0x105a
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1068 | st3@ (4,0x294a) park @0x1068
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x1076 | st5@ (49,0x104c) park @0x1082
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h; 0x1084 | st5@ (49,0x105a) park @0x108a
        DB 0ffh, 0ffh                                                                       ; 0x1092 | st5@ (49,0x1068) park @0x1092

SEG49C  ENDS
        END
