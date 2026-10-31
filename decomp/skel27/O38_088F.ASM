; O38_088F.ASM - MAIN16.DLL ord-38 cell [0x088f,0x0ac5) (566 B of 6947; seg 38 gid 0x1128, fn [0x088f,0x0914) + fn [0x0914,0x094c) + fn [0x094c,0x0968) + fn [0x0968,0x09d6) + fn [0x0a8c,0x0aa1) + run [0x09d6,0x0a8c) + tail run [0x0aa1,0x0ac5) - BYTE at the odd seam).
; Segment md5 ff3d367806f36c7f49224855847bdc6c. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 27: st2 x5, st2+add x1, st3 x21; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG38C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG38C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x088f ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.
; MINTS 004-st3-mint (fn=2, data=2, record-demand asserted):
;   @Op38_088f$qnv@0x088f, @Op38_0968$qnv@0x0968, @Op38_09e6$qnv@0x09e6
;   @Op38_0a44$qnv@0x0a44


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR
        EXTRN   @Op25_1819$qnv:FAR
        EXTRN   @Op38_0b39$qnv:FAR
        EXTRN   @Op38_0cc1$qnv:FAR

SEG38C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG38C

        PUBLIC  @Op38_088f$qnv, @Op38_0968$qnv, @Op38_09e6$qnv, @Op38_0a44$qnv

@Op38_088f$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x088f | st2@ (57,0x28ee) park @0x0890
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x089b st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x08a0
        DB 000h, 074h, 05eh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x08ae | st2@ (38,0x0a38) park @0x08b8
        DB 007h, 040h, 00ah, 08bh, 046h, 006h, 005h, 006h, 000h, 0ffh, 076h, 008h, 050h, 0c4h; 0x08bc
        DB 05eh, 006h, 026h, 0c4h, 05fh, 006h, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 06ah; 0x08ca
        DB 002h, 08bh, 046h, 006h, 005h, 006h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh; 0x08d8 | st3@ (38,0x0cc1) park @0x08e4
        DB 000h, 000h, 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah; 0x08e6
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh; 0x08f4 | st3@ (29,0x191a) park @0x08f4
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x0902
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0907 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x090c | st2@ (57,0x28ee) park @0x0915
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                          ; 0x091a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0921 st3@ (1,0x4106) EMITTED
        DB 066h, 00fh, 0bfh, 046h, 00ah, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 08bh; 0x0926
        DB 046h, 006h, 005h, 006h, 000h, 0ffh, 076h, 008h, 050h                              ; 0x0934
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x093d st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x0942 | st2@ (57,0x28ee) park @0x094d
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x0950
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0958 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h, 01fh, 05dh, 04dh, 0cbh                 ; 0x095d
@Op38_0968$qnv:
        DB 0b8h, 0ffh, 0ffh                                                                 ; 0x0968 | st2@ (57,0x28ee) park @0x0969
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h                        ; 0x096b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0975 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 08bh, 07eh, 00ah, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 033h; 0x097a
        DB 0f6h, 0ebh, 033h, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 07eh, 0ffh; 0x0988
        DB 083h, 0c4h, 006h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 057h, 0ffh, 076h, 0f8h, 0ffh; 0x0996
        DB 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h; 0x09a4 | st3@ (38,0x1482) park @0x09a7
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 002h, 0ebh, 00ah, 046h, 0c4h, 05eh; 0x09b2
        DB 006h, 026h, 039h, 077h, 004h, 07fh, 0c4h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05fh; 0x09c0
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x09ce
; MINTS TQ5B (readout 028): @Op38_09d6$qnv @0x09d6 - the run-start
; additive home (zero image bytes).
        PUBLIC  @Op38_09d6$qnv
@Op38_09d6$qnv  LABEL   BYTE
        DD     FAR PTR @Op38_09e6$qnv                                                       ; 0x09d6 st3@ (38,0x9e6) EMITTED
        DB 000h, 000h, 000h, 000h                                                           ; 0x09da
        DD     FAR PTR @Op38_0cc1$qnv                                                       ; 0x09de st3@ (38,0xcc1) EMITTED
        DD     FAR PTR @Op38_0b39$qnv                                                       ; 0x09e2 st3@ (38,0xb39) EMITTED
@Op38_09e6$qnv:
        DB 010h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 03eh, 000h, 04ah, 000h; 0x09e6
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 006h, 000h; 0x09f4
        DB 006h, 000h                                                                       ; 0x0a02
        DD     FAR PTR @Op38_0cc1$qnv                                                       ; 0x0a04 st3@ (38,0xcc1) EMITTED
        DB 005h, 000h, 04eh, 000h, 044h, 079h, 06eh, 052h, 065h, 066h, 041h, 072h, 072h, 061h; 0x0a08
        DB 079h, 03ch, 053h, 06eh, 064h, 046h, 06fh, 06ch, 064h, 065h, 072h, 03eh, 000h, 000h; 0x0a16
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0a24 | st3@ (4,0x2d35) park @0x0a24
        DB 000h, 000h, 000h, 000h, 000h, 000h                                               ; 0x0a32
; MINTS TQ5B (readout 028): @Op38_0a38$qnv @0x0a38 (zero image bytes).
        PUBLIC  @Op38_0a38$qnv
@Op38_0a38$qnv  LABEL   BYTE
        DD     FAR PTR @Op38_0a44$qnv                                                       ; 0x0a38 st3@ (38,0xa44) EMITTED
        DB 000h, 000h, 000h, 000h                                                           ; 0x0a3c
        DD     FAR PTR @Op38_088f$qnv                                                       ; 0x0a40 st3@ (38,0x88f) EMITTED
@Op38_0a44$qnv:
        DB 016h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02eh, 000h, 03ah, 000h; 0x0a44
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 008h, 000h; 0x0a52
        DB 008h, 000h                                                                       ; 0x0a60
        DD     FAR PTR @Op38_088f$qnv                                                       ; 0x0a62 st3@ (38,0x88f) EMITTED
        DB 005h, 000h, 03eh, 000h, 053h, 06eh, 064h, 04ch, 069h, 073h, 074h, 000h, 0ffh, 0ffh; 0x0a66 | st3@ (4,0x2c69) park @0x0a72
        DB 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0a74
        DD     FAR PTR @Op38_09e6$qnv                                                       ; 0x0a82 st3@ (38,0x9e6) EMITTED
        DB 006h, 000h, 000h, 000h, 000h, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x0a86 | st2@ (57,0x28ee) park @0x0a8d
        DB 08eh, 0d8h, 033h, 0c0h                                                           ; 0x0a94
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a98 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x0a9d
        DD     FAR PTR @Op25_1819$qnv                                                       ; 0x0aa1 st3@ (25,0x1819) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0aa5
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0ab3
        DB 000h, 000h, 0a1h, 00ah                                                           ; 0x0ac1

SEG38C  ENDS
        END
