; O32_0B56.ASM - MAIN16.DLL ord-32 cell [0x0b56,0x0d39) (483 B of 7124; seg 32 gid 0x10f8, fn [0x0b56,0x0b9f) + run [0x0b9f,0x0be7) + fn [0x0be7,0x0d39) - BYTE at the odd seam).
; Segment md5 82698bdc39420a84cf068d6ae0824ade. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 25: st2 x3, st3 x18, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG32C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG32C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0b56 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op32_0b56$qnv@0x0b56, @Op32_0be7$qnv@0x0be7


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op25_1510$qnv:FAR
        EXTRN   @Op34_10a6$qnv:FAR

SEG32C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG32C

        PUBLIC  @Op32_0b56$qnv, @Op32_0be7$qnv

@Op32_0b56$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h     ; 0x0b56 | st2@ (57,0x2200) park @0x0b57
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b63 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00ah, 066h, 026h, 0ffh, 077h, 01ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x0b68
        DB 090h, 00eh, 0e8h, 0f2h, 006h, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah; 0x0b76
        DB 066h, 08bh, 046h, 0fah, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 00ah, 066h, 08bh, 046h; 0x0b84
        DB 0f6h, 066h, 026h, 089h, 047h, 01eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh; 0x0b92 | st3@ (4,0x2908) park @0x0b9f
        DB 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh; 0x0ba0 | st3@ (4,0x2908) park @0x0bad
        DB 0ffh, 000h, 000h, 004h, 000h, 0deh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh; 0x0bae | st3@ (4,0x2908) park @0x0bbb
        DB 0ffh, 000h, 000h, 004h, 000h, 0ceh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0bbc
        DB 000h, 000h, 000h, 0b0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h; 0x0bca | st5@ (32,0x0b9f) park @0x0bd5
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh; 0x0bd8 | st5@ (32,0x0bad) park @0x0bdd; st5@ (32,0x0bbb) park @0x0be5
        DB 0ffh                                                                             ; 0x0be6
@Op32_0be7$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 056h, 000h     ; 0x0be7 | st2@ (57,0x2200) park @0x0be8
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0bf4 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                    ; 0x0bf9 | st2@ (32,0x0000) park @0x0bfc; st5@ (32,0x0bc9) park @0x0bff
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0c01 st3@ (55,0x0) EMITTED
        DB 01eh, 068h, 054h, 022h, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h, 008h, 050h; 0x0c06
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x0c14 st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 033h, 0ffh, 0e9h, 001h, 001h, 066h, 00fh, 0bfh, 0c7h, 066h, 050h; 0x0c19
        DB 08bh, 046h, 006h, 005h, 017h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h; 0x0c27 | st3@ (32,0x1aab) park @0x0c32
        DB 000h, 083h, 0c4h, 008h, 089h, 056h, 0aeh, 089h, 046h, 0ach, 033h, 0f6h, 0e9h, 0cdh; 0x0c35
        DB 000h, 0c7h, 046h, 0bch, 006h, 000h, 01eh, 068h, 05ch, 022h, 016h, 08dh, 046h, 0eeh; 0x0c43
        DB 050h                                                                             ; 0x0c51
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0c52 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 046h, 0eeh, 016h, 050h, 08bh, 046h, 006h, 005h, 004h, 000h; 0x0c57
        DB 0ffh, 076h, 008h, 050h                                                            ; 0x0c65
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x0c69 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x0c6e
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0c78 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 016h, 0c7h, 046h, 0bch, 00eh, 000h, 066h, 00fh, 0bfh, 0c6h, 066h; 0x0c7d
        DB 089h, 046h, 0a8h, 066h, 0ffh, 076h, 0a8h, 0ffh, 076h, 0aeh, 0ffh, 076h, 0ach      ; 0x0c8b
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x0c98 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 016h, 08dh, 046h, 0deh, 050h                       ; 0x0c9d
        CALL   FAR PTR @Op25_1510$qnv                                                       ; 0x0ca7 st3@ (25,0x1510) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 046h, 0deh, 050h, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh; 0x0cac
        DB 076h, 008h, 050h                                                                 ; 0x0cba
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x0cbd st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 0deh, 050h                        ; 0x0cc2
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0ccc st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0bch, 016h, 000h, 01eh, 068h, 05fh, 022h, 016h, 08dh; 0x0cd1
        DB 046h, 0ceh, 050h                                                                  ; 0x0cdf
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0ce2 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 046h, 0ceh, 016h, 050h, 08bh, 046h, 006h, 005h, 004h, 000h; 0x0ce7
        DB 0ffh, 076h, 008h, 050h                                                            ; 0x0cf5
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x0cf9 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 0ceh, 050h                        ; 0x0cfe
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0d08 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 046h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 0ach, 066h, 026h, 03bh; 0x0d0d
        DB 047h, 004h, 00fh, 082h, 023h, 0ffh, 047h, 083h, 0ffh, 005h, 00fh, 08ch, 0f8h, 0feh; 0x0d1b
        DB 08bh, 046h, 0b0h, 036h, 0a3h, 014h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh; 0x0d29
        DB 04dh, 0cbh                                                                        ; 0x0d37

SEG32C  ENDS
        END
