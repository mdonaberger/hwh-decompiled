; O54_074D.ASM - MAIN16.DLL ord-54 cell [0x074d,0x0a20) (723 B of 3953; seg 54 gid 0x11a8, fns 6-13 + the 28-B run [0x0998,0x09b4)).
; Segment md5 cbe3357550aa33e9e0d55de1fbb574c9. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 45: st2 x8, st3 x35, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG54C block in
; S27CUT-A/B.RSP directly after the ord-48 block (after O48_1C38.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG54C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x074d ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w1b, org run 20261023-2124, lane WaveW1b.
; MINTS 004-st3-mint (fn=3, data=0, record-demand asserted):
;   @Op54_074d$qnv@0x074d, @Op54_0930$qnv@0x0930, @Op54_0947$qnv@0x0947


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op13_0315$qnv:FAR
        EXTRN   @Op13_034b$qnv:FAR
        EXTRN   @Op13_040f$qnv:FAR
        EXTRN   @Op13_04f1$qnv:FAR
        EXTRN   @Op13_0563$qnv:FAR
        EXTRN   @Op34_05b9$qnv:FAR
        EXTRN   @Op34_05fe$qnv:FAR

SEG54C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG54C

        PUBLIC  @Op54_074d$qnv, @Op54_0930$qnv, @Op54_0947$qnv

@Op54_074d$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x074d | st2@ (57,0x3cfc) park @0x074e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0759 st3@ (1,0x4106) EMITTED
        DB 08bh, 046h, 006h, 005h, 09ah, 000h, 0ffh, 076h, 008h, 050h                       ; 0x075e
        CALL   FAR PTR @Op13_04f1$qnv                                                       ; 0x0768 st3@ (13,0x4f1) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 090h, 000h, 0ffh, 076h, 008h, 050h, 09ah; 0x076d
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 09ah, 000h, 0ffh; 0x077b | st3@ (12,0x1bb9) park @0x077b
        DB 076h, 008h, 050h                                                                 ; 0x0789
        CALL   FAR PTR @Op13_040f$qnv                                                       ; 0x078c st3@ (13,0x40f) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 090h, 000h, 0ffh, 076h, 008h, 050h, 09ah; 0x0791
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah; 0x079f | st3@ (12,0x1b29) park @0x079f
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh; 0x07ad | st3@ (48,0x1d4a) park @0x07ad; st2@ (57,0x3cfc) park @0x07b9
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                             ; 0x07bb
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x07c4 st3@ (1,0x4106) EMITTED
        DB 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h; 0x07c9 | st3@ (12,0x1e34) park @0x07d4
        DB 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 036h, 000h, 0ffh, 076h, 008h, 050h; 0x07d7
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 045h, 000h; 0x07e5 | st3@ (12,0x1e34) park @0x07e6
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h; 0x07f3 | st3@ (12,0x1e34) park @0x07f8
        DB 006h, 005h, 054h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x0801 | st3@ (12,0x1e34) park @0x080a
        DB 0c4h, 004h, 08bh, 046h, 006h, 005h, 063h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh; 0x080f | st3@ (12,0x1e34) park @0x081c
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 09ah, 000h, 0ffh, 076h; 0x081d
        DB 008h, 050h                                                                       ; 0x082b
        CALL   FAR PTR @Op13_040f$qnv                                                       ; 0x082d st3@ (13,0x40f) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 090h, 000h, 0ffh, 076h, 008h, 050h, 09ah; 0x0832
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 072h, 000h, 0ffh; 0x0840 | st3@ (12,0x1b29) park @0x0840
        DB 076h, 008h, 050h                                                                 ; 0x084e
        CALL   FAR PTR @Op34_05b9$qnv                                                       ; 0x0851 st3@ (34,0x5b9) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0856 | st2@ (57,0x3cfc) park @0x085e
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                     ; 0x0864
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0869 st3@ (1,0x4106) EMITTED
        DB 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h; 0x086e | st3@ (12,0x1ea6) park @0x0879
        DB 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 036h, 000h, 0ffh, 076h, 008h, 050h; 0x087c
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 045h, 000h; 0x088a | st3@ (12,0x1ea6) park @0x088b
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h; 0x0898 | st3@ (12,0x1ea6) park @0x089d
        DB 006h, 005h, 054h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x08a6 | st3@ (12,0x1ea6) park @0x08af
        DB 0c4h, 004h, 08bh, 046h, 006h, 005h, 063h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh; 0x08b4 | st3@ (12,0x1ea6) park @0x08c1
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 06ah, 001h, 08bh, 046h, 006h, 005h, 09ah, 000h; 0x08c2
        DB 0ffh, 076h, 008h, 050h                                                           ; 0x08d0
        CALL   FAR PTR @Op13_0315$qnv                                                       ; 0x08d4 st3@ (13,0x315) EMITTED
        DB 083h, 0c4h, 006h, 0a0h, 05ch, 04fh, 050h, 08bh, 046h, 006h, 005h, 09ah, 000h, 0ffh; 0x08d9
        DB 076h, 008h, 050h                                                                 ; 0x08e7
        CALL   FAR PTR @Op13_034b$qnv                                                       ; 0x08ea st3@ (13,0x34b) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 000h, 08bh, 046h, 006h, 005h, 09ah, 000h, 0ffh, 076h, 008h; 0x08ef
        DB 050h                                                                             ; 0x08fd
        CALL   FAR PTR @Op13_0563$qnv                                                       ; 0x08fe st3@ (13,0x563) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 001h, 08bh, 046h, 006h, 005h, 090h, 000h, 0ffh, 076h, 008h; 0x0903
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 046h, 006h, 005h, 072h; 0x0911 | st3@ (12,0x1a58) park @0x0913
        DB 000h, 0ffh, 076h, 008h, 050h                                                     ; 0x091f
        CALL   FAR PTR @Op34_05fe$qnv                                                       ; 0x0924 st3@ (34,0x5fe) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x0929 | st2@ (57,0x3cfc) park @0x0931
@Op54_0930$qnv:
        DB 0b8h, 0ffh                                                                       ; 0x0930
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                        ; 0x0932
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x093c st3@ (1,0x4106) EMITTED
        DB 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh                                               ; 0x0941
@Op54_0947$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh                                   ; 0x0947 | st2@ (57,0x3cfc) park @0x0948
        DB 08eh, 0d8h, 033h, 0c0h                                                            ; 0x094f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0953 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 007h, 000h; 0x0958
        DB 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0966 | st2@ (57,0x3cfc) park @0x096e
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0974
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0979 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h; 0x097e
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh; 0x098c | st3@ (4,0x2908) park @0x0998; st3@ (50,0x1388) park @0x098d
        DB 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x099a
        DB 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh; 0x09a8 | st5@ (54,0x0998) park @0x09b2; st2@ (57,0x3cfc) park @0x09b5
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                  ; 0x09b6
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x09c1 st3@ (1,0x4106) EMITTED
        DB 056h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                          ; 0x09c6 | st5@ (54,0x09a6) park @0x09cb; st2@ (54,0x0000) park @0x09c8
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x09cd st3@ (55,0x0) EMITTED
        DB 033h, 0f6h, 0ffh, 076h, 00ah, 0c7h, 046h, 0dch, 006h, 000h, 01eh, 068h, 002h, 03dh; 0x09d2
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x09e0
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x09e5 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h; 0x09ea
        DB 026h, 000h, 083h, 0c4h, 00ah, 003h, 0f0h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h; 0x09f8
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0a06 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 0c6h, 08bh, 056h, 0d0h, 036h, 089h, 016h, 014h, 000h, 05eh; 0x0a0b
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                          ; 0x0a19

SEG54C  ENDS
        END
