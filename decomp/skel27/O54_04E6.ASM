; O54_04E6.ASM - MAIN16.DLL ord-54 cell [0x04e6,0x074d) (615 B of 3953; seg 54 gid 0x11a8, run [0x04e6,0x05c3) 221 B + fns 4-5).
; Segment md5 cbe3357550aa33e9e0d55de1fbb574c9. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 22: st2 x2, st2+add x1, st3 x19; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG54C block in
; S27CUT-A/B.RSP directly after the ord-48 block (after O48_1C38.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG54C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x04e6 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w1b, org run 20261023-2124, lane WaveW1b.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op54_05c3$qnv@0x05c3, @Op54_06d2$qnv@0x06d2


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op13_00c8$qnv:FAR
        EXTRN   @Op13_0315$qnv:FAR
        EXTRN   @Op13_034b$qnv:FAR
        EXTRN   @Op34_0356$qnv:FAR
        EXTRN   @Op34_0964$qnv:FAR

SEG54C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG54C

        PUBLIC  @Op54_05c3$qnv, @Op54_06d2$qnv

        DB 0c7h, 046h, 0cch, 000h, 000h, 0c7h, 046h, 0ceh, 0ffh, 0ffh, 0c7h, 046h, 0d0h, 0ffh; 0x04e6
        DB 0ffh, 0c7h, 046h, 0d2h, 0ffh, 0ffh, 0c7h, 046h, 0d4h, 000h, 000h, 0c7h, 046h, 0d6h; 0x04f4
        DB 009h, 000h, 0c7h, 046h, 0d8h, 000h, 000h, 0c7h, 046h, 0dah, 000h, 000h, 0c7h, 046h; 0x0502
        DB 0dch, 000h, 000h, 0c7h, 046h, 0deh, 000h, 000h, 0c7h, 046h, 0e4h, 0ffh, 0ffh, 0c7h; 0x0510
        DB 046h, 0e8h, 001h, 000h, 0c7h, 046h, 0e2h, 0ffh, 0ffh, 0c7h, 046h, 0e6h, 001h, 000h; 0x051e
        DB 0c7h, 046h, 0e0h, 000h, 000h, 01eh, 068h, 0fch, 03ch, 016h, 08dh, 046h, 0c8h, 050h; 0x052c
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 038h, 001h, 083h, 0c4h, 008h, 0c7h, 046h; 0x053a
        DB 0d6h, 00eh, 000h, 0c7h, 046h, 0dah, 016h, 000h, 0c7h, 046h, 0dch, 001h, 000h, 083h; 0x0548
        DB 04eh, 0e0h, 010h, 0c7h, 046h, 0c8h, 000h, 0d9h, 0c7h, 046h, 0cah, 000h, 0e7h, 0c7h; 0x0556
        DB 046h, 0cch, 000h, 041h, 068h, 0ffh, 0f3h, 016h, 08dh, 046h, 0c8h, 050h, 08bh, 046h; 0x0564
        DB 006h, 005h, 072h, 000h, 0ffh, 076h, 008h, 050h                                   ; 0x0572
        CALL   FAR PTR @Op34_0964$qnv                                                       ; 0x057a st3@ (34,0x964) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 07ch, 026h, 0ffh, 077h, 07ah; 0x057f
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 068h, 083h, 0c4h, 004h, 0ffh, 076h, 008h; 0x058d
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 015h, 002h, 083h, 0c4h, 004h, 066h, 08bh, 046h; 0x059b
        DB 006h, 066h, 0a3h, 090h, 050h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h; 0x05a9
        DB 08bh, 046h, 006h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh           ; 0x05b7
@Op54_05c3$qnv:
        DB 0b8h, 0ffh, 0ffh                                                                 ; 0x05c3 | st2@ (57,0x3cfc) park @0x05c4
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                              ; 0x05c6
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x05cf st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x05d4
        DB 000h, 00fh, 084h, 0e6h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h; 0x05e2 | st2@ (54,0x0ccf) park @0x05ee
        DB 026h, 0c7h, 007h, 0d7h, 00ch, 06ah, 002h, 08bh, 046h, 006h, 005h, 09ah, 000h, 0ffh; 0x05f0
        DB 076h, 008h, 050h                                                                 ; 0x05fe
        CALL   FAR PTR @Op13_00c8$qnv                                                       ; 0x0601 st3@ (13,0xc8) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 090h, 000h, 0ffh, 076h, 008h; 0x0606
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h; 0x0614 | st3@ (12,0x1916) park @0x0616
        DB 005h, 072h, 000h, 0ffh, 076h, 008h, 050h                                         ; 0x0622
        CALL   FAR PTR @Op34_0356$qnv                                                       ; 0x0629 st3@ (34,0x356) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 063h, 000h, 0ffh, 076h, 008h; 0x062e
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h; 0x063c | st3@ (12,0x1d01) park @0x063e
        DB 005h, 054h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x064a | st3@ (12,0x1d01) park @0x0652
        DB 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 045h, 000h, 0ffh, 076h, 008h, 050h, 09ah; 0x0658
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 036h; 0x0666 | st3@ (12,0x1d01) park @0x0666
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah; 0x0674 | st3@ (12,0x1d01) park @0x067a
        DB 002h, 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh; 0x0682 | st3@ (12,0x1d01) park @0x068e
        DB 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh; 0x0690
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 000h, 0ffh; 0x069e | st3@ (12,0x1d01) park @0x06a2
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h; 0x06ac | st3@ (48,0x1cd0) park @0x06b2
        DB 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h                 ; 0x06ba
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x06c5 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x06ca
@Op54_06d2$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x06d2 | st2@ (57,0x3cfc) park @0x06d3
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x06d8
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x06de st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh; 0x06e3 | st3@ (48,0x1d29) park @0x06f0
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 06ah, 001h, 08bh, 046h, 006h, 005h, 09ah, 000h; 0x06f1
        DB 0ffh, 076h, 008h, 050h                                                           ; 0x06ff
        CALL   FAR PTR @Op13_0315$qnv                                                       ; 0x0703 st3@ (13,0x315) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 001h, 08bh, 046h, 006h, 005h, 090h, 000h, 0ffh, 076h, 008h; 0x0708
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0a0h, 05ch, 04fh, 050h, 08bh; 0x0716 | st3@ (12,0x1a58) park @0x0718
        DB 046h, 006h, 005h, 09ah, 000h, 0ffh, 076h, 008h, 050h                             ; 0x0724
        CALL   FAR PTR @Op13_034b$qnv                                                       ; 0x072d st3@ (13,0x34b) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 001h, 08bh, 046h, 006h, 005h, 090h, 000h, 0ffh, 076h, 008h; 0x0732
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh     ; 0x0740 | st3@ (12,0x1a8e) park @0x0742

SEG54C  ENDS
        END
