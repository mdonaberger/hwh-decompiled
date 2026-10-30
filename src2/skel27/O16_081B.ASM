; O16_081B.ASM - MAIN16.DLL ord-16 cell [0x081b,0x0acc) (689 B of 3503; seg 16 gid 0x1078, fns 14-19 + the 390-B run [0x0926,0x0acc)).
; Segment md5 415b63988e4571d15bf77133385af2f9. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 44: st2 x5, st3 x36, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG16C block in
; S27CUT-A/B.RSP directly after the ord-48 block (after O48_1C38.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG16C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x081b ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w1b, org run 20261023-2124, lane WaveW1b.
; MINTS 004-st3-mint (fn=2, data=4, record-demand asserted):
;   @Op16_0844$qnv@0x0844, @Op16_0867$qnv@0x0867, @Op16_0956$qnv@0x0956
;   @Op16_09b0$qnv@0x09b0, @Op16_09f6$qnv@0x09f6, @Op16_0a3e$qnv@0x0a3e


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op2_1d1a$qnv:FAR
        EXTRN   @Op16_0552$qnv:FAR
        EXTRN   @Op16_05fd$qnv:FAR
        EXTRN   @Op16_0654$qnv:FAR
        EXTRN   @Op16_0681$qnv:FAR
        EXTRN   @Op34_0356$qnv:FAR
        EXTRN   @Op7_099a$qnv:FAR
        EXTRN   @Op7_09bb$qnv:FAR
        EXTRN   @Op7_09dc$qnv:FAR
        EXTRN   @Op7_09ff$qnv:FAR

SEG16C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG16C

        PUBLIC  @Op16_0844$qnv, @Op16_0867$qnv, @Op16_0956$qnv, @Op16_09b0$qnv, @Op16_0926$qnv
        PUBLIC  @Op16_09f6$qnv, @Op16_0a3e$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x081b | st2@ (57,0x087e) park @0x081c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0827 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 001h, 047h, 010h, 0c4h, 05eh, 006h, 08bh; 0x082c
        DB 046h, 00ch, 026h, 001h, 047h, 012h, 01fh, 05dh, 04dh, 0cbh                       ; 0x083a
@Op16_0844$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h                                                           ; 0x0844 | st2@ (57,0x087e) park @0x0845
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x0848
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0850 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h; 0x0855 | st3@ (48,0x1d4a) park @0x085c
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x0863
@Op16_0867$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x0867 | st2@ (57,0x087e) park @0x0868
        DB 033h, 0c0h                                                                        ; 0x0871
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0873 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh; 0x0878 | st3@ (48,0x1d29) park @0x0885
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h; 0x0886
        DB 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh; 0x0894
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh; 0x08a2 | st3@ (21,0x0709) park @0x08a6
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h      ; 0x08b0 | st2@ (57,0x087e) park @0x08b2
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x08bd st3@ (1,0x4106) EMITTED
        DB 08bh, 046h, 00ah, 03dh, 002h, 000h, 074h, 002h, 0ebh, 002h, 0ebh, 00fh, 0ffh, 076h; 0x08c2
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c0h, 0fdh, 083h, 0c4h, 004h, 0ebh, 000h, 01fh; 0x08d0
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h; 0x08de | st2@ (57,0x087e) park @0x08e2
        DB 0c0h                                                                              ; 0x08ec
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x08ed st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h; 0x08f2 | st3@ (48,0x1d80) park @0x08fc
        DB 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 014h, 03dh, 002h, 000h, 074h; 0x0900
        DB 002h, 0ebh, 00fh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 03dh, 0feh, 083h; 0x090e
        DB 0c4h, 004h, 0ebh, 002h, 0ebh, 000h, 01fh, 05dh, 04dh, 0cbh                       ; 0x091c
; MINTS TQ4Ledger16 (dev2 tail-of-queue, ord-16 additive home @0x0926 - the
; 390-B run start, zero image bytes, the 104 sec-2 edit class):
@Op16_0926$qnv:
        DD     FAR PTR @Op16_0956$qnv                                                       ; 0x0926 st3@ (16,0x956) EMITTED
        DB 000h, 000h, 000h, 000h                                                           ; 0x092a
        DD     FAR PTR @Op16_0552$qnv                                                       ; 0x092e st3@ (16,0x552) EMITTED
        DD     FAR PTR @Op16_05fd$qnv                                                       ; 0x0932 st3@ (16,0x5fd) EMITTED
        DD     FAR PTR @Op7_09ff$qnv                                                        ; 0x0936 st3@ (7,0x9ff) EMITTED
        DD     FAR PTR @Op16_0654$qnv                                                       ; 0x093a st3@ (16,0x654) EMITTED
        DD     FAR PTR @Op16_0681$qnv                                                       ; 0x093e st3@ (16,0x681) EMITTED
        DD     FAR PTR @Op7_099a$qnv                                                        ; 0x0942 st3@ (7,0x99a) EMITTED
        DD     FAR PTR @Op7_09bb$qnv                                                        ; 0x0946 st3@ (7,0x9bb) EMITTED
        DD     FAR PTR @Op7_09dc$qnv                                                        ; 0x094a st3@ (7,0x9dc) EMITTED
        DD     FAR PTR @Op16_0867$qnv                                                       ; 0x094e st3@ (16,0x867) EMITTED
        DD     FAR PTR @Op16_0844$qnv                                                       ; 0x0952 st3@ (16,0x844) EMITTED
@Op16_0956$qnv:
        DB 06ch, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02eh, 000h, 03ah, 000h; 0x0956
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 012h, 000h; 0x0964
        DB 012h, 000h                                                                       ; 0x0972
        DD     FAR PTR @Op16_0552$qnv                                                       ; 0x0974 st3@ (16,0x552) EMITTED
        DB 005h, 000h, 03eh, 000h, 045h, 064h, 069h, 074h, 06fh, 072h, 000h, 000h, 0ffh, 0ffh; 0x0978 | st3@ (4,0x2b4f) park @0x0984
        DB 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0986
        DD     FAR PTR @Op16_09b0$qnv                                                       ; 0x0994 st3@ (16,0x9b0) EMITTED
        DB 018h, 000h, 0ffh, 0ffh, 000h, 000h, 03fh, 000h, 0ffh, 0ffh, 000h, 000h, 04eh, 000h; 0x0998 | st3@ (4,0x2a35) park @0x09a0; st3@ (4,0x2a35) park @0x099a
        DB 0ffh, 0ffh, 000h, 000h, 05dh, 000h, 000h, 000h, 000h, 000h                       ; 0x09a6 | st3@ (4,0x2a35) park @0x09a6
@Op16_09b0$qnv:
        DB 026h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 032h, 000h, 03eh, 000h; 0x09b0
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 005h, 000h; 0x09be
        DB 005h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 042h, 000h, 045h, 064h, 069h, 074h; 0x09cc | st3@ (21,0x06a2) park @0x09ce
        DB 06fh, 072h, 046h, 069h, 065h, 06ch, 064h, 000h                                   ; 0x09da
        DD     FAR PTR @Op16_09f6$qnv                                                       ; 0x09e2 st3@ (16,0x9f6) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x09e6
        DB 000h, 000h                                                                       ; 0x09f4
@Op16_09f6$qnv:
        DB 026h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02ch, 000h, 040h, 000h; 0x09f6
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 004h, 000h; 0x0a04
        DB 004h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 044h, 000h, 046h, 069h, 065h, 06ch; 0x0a12 | st3@ (21,0x02f7) park @0x0a14
        DB 064h, 000h                                                                       ; 0x0a20
        DD     FAR PTR @Op16_0a3e$qnv                                                       ; 0x0a22 st3@ (16,0xa3e) EMITTED
        DB 000h, 000h, 003h, 000h                                                           ; 0x0a26
        DD     FAR PTR @Op2_1d1a$qnv                                                         ; 0x0a2a st3@ (2,0x1d1a) EMITTED
        DB 01eh, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0a2e
        DB 000h, 000h                                                                       ; 0x0a3c
@Op16_0a3e$qnv:
        DB 01eh, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 032h, 000h, 03eh, 000h; 0x0a3e
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h; 0x0a4c
        DB 003h, 000h                                                                       ; 0x0a5a
        DD     FAR PTR @Op34_0356$qnv                                                       ; 0x0a5c st3@ (34,0x356) EMITTED
        DB 005h, 000h, 042h, 000h, 053h, 074h, 061h, 074h, 069h, 063h, 054h, 065h, 078h, 074h; 0x0a60
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h; 0x0a6e | st3@ (4,0x2c21) park @0x0a70
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h; 0x0a7c | st3@ (4,0x2908) park @0x0a84
        DB 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h; 0x0a8a | st3@ (4,0x294a) park @0x0a92
        DB 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h; 0x0a98 | st3@ (4,0x294a) park @0x0aa0
        DB 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh; 0x0aa6
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h; 0x0ab4 | st5@ (16,0x0a84) park @0x0aba
        DB 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh                       ; 0x0ac2 | st5@ (16,0x0a92) park @0x0ac2; st5@ (16,0x0aa0) park @0x0aca

SEG16C  ENDS
        END
