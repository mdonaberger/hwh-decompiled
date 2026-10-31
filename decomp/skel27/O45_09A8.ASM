; O45_09A8.ASM - MAIN16.DLL ord-45 cell [0x09a8,0x0aac) (260 B of 6788; seg 45 gid 0x1160, the 5-fn chain [0x09a8..0x0a63) (09a8/09ce/09f7/0a1d/0a40) + run [0x0a63,0x0aac)).
; Segment md5 0fd5d0b936a6d5a409c951390d4a2cfa. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 21: st2 x5, st3 x13, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG45C block in
; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27B.ASM's SEG45C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x09a8 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2c, org run 20261023-2328, lane WaveW2c.
; MINTS 004-st3-mint (fn=5, data=0, record-demand asserted):
;   @Op45_09a8$qnv@0x09a8, @Op45_09ce$qnv@0x09ce, @Op45_09f7$qnv@0x09f7
;   @Op45_0a1d$qnv@0x0a1d, @Op45_0a40$qnv@0x0a40
; MINTS 092-mintall16 (fn=0, data=1; the 114-name carrier-vacate mint, iso-true):
;   @PopupRemove45$qnvlus@0x0 (iso-true 002d:09a8)


        .286

        EXTRN   @Op1_4106$qnv:FAR

SEG45C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG45C

        PUBLIC  @Op45_09a8$qnv, @Op45_09ce$qnv, @Op45_09f7$qnv, @Op45_0a1d$qnv
        PUBLIC  @Op45_0a40$qnv
        PUBLIC  @PopupRemove45$qnvlus

@Op45_09a8$qnv:
@PopupRemove45$qnvlus:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x09a8 | st2@ (57,0x2c3a) park @0x09a9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x09b4 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h; 0x09b9 | st3@ (12,0x0ad1) park @0x09c3
        DB 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x09c7
@Op45_09ce$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                         ; 0x09ce | st2@ (57,0x2c3a) park @0x09cf
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x09d5
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x09da st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh; 0x09df | st3@ (12,0x0b27) park @0x09ec
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh                       ; 0x09ed
@Op45_09f7$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h                                                           ; 0x09f7 | st2@ (57,0x2c3a) park @0x09f8
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x09fb
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a03 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h; 0x0a08 | st3@ (12,0x1217) park @0x0a12
        DB 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x0a16
@Op45_0a1d$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                         ; 0x0a1d | st2@ (57,0x2c3a) park @0x0a1e
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0a24
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a29 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h; 0x0a2e | st3@ (12,0x0b5b) park @0x0a35
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x0a3c
@Op45_0a40$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x0a40 | st2@ (57,0x2c3a) park @0x0a41
        DB 033h, 0c0h                                                                        ; 0x0a4a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a4c st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h; 0x0a51 | st3@ (12,0x0b78) park @0x0a58
        DB 01fh, 05dh, 04dh, 0cbh, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h; 0x0a5f | st3@ (4,0x2908) park @0x0a64
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h; 0x0a6d | st3@ (4,0x294a) park @0x0a72
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h; 0x0a7b | st3@ (4,0x294a) park @0x0a80
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h; 0x0a89
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh; 0x0a97 | st5@ (45,0x0a72) park @0x0aa2; st5@ (45,0x0a64) park @0x0a9a
        DB 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh                                          ; 0x0aa5 | st5@ (45,0x0a80) park @0x0aaa

SEG45C  ENDS
        END
