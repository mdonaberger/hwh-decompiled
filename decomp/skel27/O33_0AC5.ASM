; O33_0AC5.ASM - MAIN16.DLL ord-33 cell [0x0ac5,0x0c48) (387 B of 7496; seg 33 gid 0x1100, the 8-fn chain [0x0ac5..0x0c48) (0ac5/0ada/0af5/0b21/0b98/0bb6/0bd4/0bf2)).
; Segment md5 70c9bfd28c5d425107145d9e2e3cddb5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 19: st2 x8, st3 x11; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG33C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's SEG33C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0ac5 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.
; MINTS 004-recw3b (fn=2, data=0, record-demand asserted):
;   @Op33_0ac5$qnv@0x0ac5, @Op33_0ada$qnv@0x0ada


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0727$qnv:FAR
        EXTRN   @Op24_07a5$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR

SEG33C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG33C

        PUBLIC  @Op33_0ac5$qnv, @Op33_0ada$qnv

@Op33_0ac5$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0ac5 | st2@ (57,0x22bc) park @0x0ac6
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ad1 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0ad6
@Op33_0ada$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0ada | st2@ (57,0x22bc) park @0x0adb
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ae6 st3@ (1,0x4106) EMITTED
        DB 0bah, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x0aeb | st2@ (57,0x22bc) park @0x0af6
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x0af9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b01 st3@ (1,0x4106) EMITTED
        DB 06ah, 000h, 06ah, 005h, 0ffh, 076h, 006h, 0ffh, 036h, 046h, 04fh, 0ffh, 036h, 044h; 0x0b06
        DB 04fh                                                                              ; 0x0b14
        CALL   FAR PTR @Op24_07a5$qnv                                                        ; 0x0b15 st3@ (24,0x7a5) EMITTED
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0b1a | st2@ (57,0x22bc) park @0x0b22
        DB 01eh, 08eh, 0d8h, 0b8h, 008h, 000h                                                ; 0x0b28
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b2e st3@ (1,0x4106) EMITTED
        DB 056h, 033h, 0f6h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 03fh, 066h; 0x0b33
        DB 08bh, 046h, 0fah, 066h, 089h, 046h, 0f6h, 066h, 0ffh, 076h, 0f6h, 0ffh, 036h, 07eh; 0x0b41
        DB 050h, 0ffh, 036h, 07ch, 050h                                                      ; 0x0b4f
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x0b54 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h; 0x0b59
        DB 06ah, 005h, 0ffh, 036h, 046h, 04fh, 0ffh, 036h, 044h, 04fh                        ; 0x0b67
        CALL   FAR PTR @Op24_0727$qnv                                                        ; 0x0b71 st3@ (24,0x727) EMITTED
        DB 083h, 0c4h, 00ah, 003h, 0f0h, 066h, 0ffh, 046h, 0fah, 0c4h, 01eh, 07ch, 050h, 066h; 0x0b76
        DB 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 0fah, 077h, 0b2h, 08bh, 0c6h, 05eh, 08dh; 0x0b84
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x0b92 | st2@ (57,0x22bc) park @0x0b99
        DB 08eh, 0d8h, 033h, 0c0h                                                            ; 0x0ba0
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ba4 st3@ (1,0x4106) EMITTED
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 005h, 00eh, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h; 0x0ba9
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x0bb7 | st2@ (57,0x22bc) park @0x0bb7
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0bc2 st3@ (1,0x4106) EMITTED
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 005h, 01eh, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h; 0x0bc7
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x0bd5 | st2@ (57,0x22bc) park @0x0bd5
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0be0 st3@ (1,0x4106) EMITTED
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 005h, 02eh, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h; 0x0be5
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h            ; 0x0bf3 | st2@ (57,0x22bc) park @0x0bf3
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0bff st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 033h, 0ffh, 00eh, 0e8h, 015h, 0ffh, 089h, 046h, 0fch, 0beh, 001h, 000h; 0x0c04
        DB 0ebh, 024h, 056h, 00eh, 0e8h, 0dch, 0feh, 083h, 0c4h, 002h, 089h, 056h, 0fah, 089h; 0x0c12
        DB 046h, 0f8h, 0c4h, 05eh, 0f8h, 026h, 08bh, 047h, 040h, 03bh, 046h, 006h, 075h, 009h; 0x0c20
        DB 0c4h, 05eh, 0f8h, 026h, 08bh, 07fh, 008h, 0ebh, 006h, 046h, 03bh, 076h, 0fch, 07eh; 0x0c2e
        DB 0d7h, 08bh, 0c7h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh            ; 0x0c3c

SEG33C  ENDS
        END
