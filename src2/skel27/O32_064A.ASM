; O32_064A.ASM - MAIN16.DLL ord-32 cell [0x064a,0x07d1) (391 B of 7124; seg 32 gid 0x10f8, the 4-fn chain [0x064a..0x07d1) (064a/06e2/078e/07bc)).
; Segment md5 82698bdc39420a84cf068d6ae0824ade. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 13: st2 x4, st3 x9; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG32C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG32C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x064a even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=3, data=0, record-demand asserted):
;   @Op32_064a$qnv@0x064a, @Op32_06e2$qnv@0x06e2, @Op32_07bc$qnv@0x07bc


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR
        EXTRN   @Op6_0e3e$qnv:FAR

SEG32C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG32C

        PUBLIC  @Op32_064a$qnv, @Op32_06e2$qnv, @Op32_07bc$qnv

@Op32_064a$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h     ; 0x064a | st2@ (57,0x2200) park @0x064b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0657 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 033h, 0ffh, 0ebh, 072h, 066h, 00fh, 0bfh, 0c7h, 066h, 050h, 08bh, 046h; 0x065c
        DB 006h, 005h, 017h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x066a | st3@ (32,0x1aab) park @0x0673
        DB 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 033h, 0f6h, 0ebh, 041h, 066h, 00fh; 0x0678
        DB 0bfh, 0c6h, 066h, 089h, 046h, 0f2h, 066h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0fch, 0ffh; 0x0686
        DB 076h, 0fah                                                                        ; 0x0694
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x0696 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h; 0x069b
        DB 074h, 019h, 0c4h, 05eh, 0f6h, 066h, 026h, 083h, 07fh, 016h, 000h, 074h, 00eh, 0c4h; 0x06a9
        DB 05eh, 0f6h, 026h, 0c4h, 05fh, 016h, 026h, 0c6h, 047h, 014h, 000h, 0ebh, 000h, 046h; 0x06b7
        DB 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 0fah, 066h, 026h, 03bh, 047h, 004h, 072h, 0b1h; 0x06c5
        DB 047h, 083h, 0ffh, 005h, 07ch, 089h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh; 0x06d3
        DB 0cbh                                                                             ; 0x06e1
@Op32_06e2$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00eh, 000h     ; 0x06e2 | st2@ (57,0x2200) park @0x06e3
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x06ef st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 0c6h, 046h, 0fdh, 000h, 033h, 0ffh, 0ebh, 07dh, 066h, 00fh, 0bfh, 0c7h; 0x06f4
        DB 066h, 050h, 08bh, 046h, 006h, 005h, 017h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh; 0x0702 | st3@ (32,0x1aab) park @0x070f
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0fah, 089h, 046h, 0f8h, 033h, 0f6h; 0x0710
        DB 0ebh, 04ch, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0f0h, 066h, 0ffh, 076h, 0f0h; 0x071e
        DB 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h                                                ; 0x072c
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x0732 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0f6h, 089h, 046h, 0f4h, 066h, 083h, 07eh, 0f4h, 000h; 0x0737
        DB 074h, 024h, 0c4h, 05eh, 0f4h, 066h, 026h, 083h, 07fh, 016h, 000h, 074h, 00dh, 0c4h; 0x0745
        DB 05eh, 0f4h, 026h, 0c4h, 05fh, 016h, 026h, 08ah, 047h, 014h, 0ebh, 002h, 0b0h, 000h; 0x0753
        DB 00ah, 0c0h, 074h, 006h, 0c6h, 046h, 0fdh, 001h, 0ebh, 00fh, 046h, 066h, 00fh, 0bfh; 0x0761
        DB 0c6h, 0c4h, 05eh, 0f8h, 066h, 026h, 03bh, 047h, 004h, 072h, 0a6h, 047h, 083h, 0ffh; 0x076f
        DB 005h, 00fh, 08ch, 07ch, 0ffh, 08ah, 046h, 0fdh, 05fh, 05eh, 08dh, 066h, 0feh, 01fh; 0x077d
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h; 0x078b | st2@ (57,0x2200) park @0x078f
        DB 0c0h                                                                              ; 0x0799
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x079a st3@ (1,0x4106) EMITTED
        DB 06ah, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 015h, 0ffh, 036h, 04ah, 04fh, 0ffh; 0x079f
        DB 036h, 048h, 04fh                                                                 ; 0x07ad
        CALL   FAR PTR @Op6_0e3e$qnv                                                        ; 0x07b0 st3@ (6,0xe3e) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x07b5
@Op32_07bc$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x07bc | st2@ (57,0x2200) park @0x07bd
        CALL   FAR PTR @Op1_4106$qnv                                                        ; 0x07c8 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x07cd

SEG32C  ENDS
        END
