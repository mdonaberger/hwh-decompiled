; O6_09CB.ASM - MAIN16.DLL ord-6 cell [0x09cb,0x0b7c) (433 B of 7219; seg 6 gid 0x1028, fns [0x09cb,0x0a4f)/[0x0a4f,0x0b04)/[0x0b04,0x0b3a) + run [0x0b3a,0x0b7c)).
; Segment md5 dcdf50143ece252c80ca3a5d1d84e88d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 20: st2 x3, st2+add x2, st3 x12, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG06C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG06C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x09cb ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-recw3b (fn=2, data=0, record-demand asserted):
;   @Op6_09cb$qnv@0x09cb, @Op6_0b04$qnv@0x0b04


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR
        EXTRN   @Op29_1a6d$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   @Op19_085b$qnv:FAR
        EXTRN   @Op25_1422$qnv:FAR
        EXTRN   @Op32_1aab$qnv:FAR
        EXTRN   @Op54_0d9c$qnv:FAR
        EXTRN   @Op6_1726$qnv:FAR
        EXTRN   @Op6_1739$qnv:FAR

SEG06C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG06C

        PUBLIC  @Op6_09cb$qnv, @Op6_0b04$qnv

@Op6_09cb$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 001h     ; 0x09cb | st2@ (57,0x02b4) park @0x09cc
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x09d8 st3@ (1,0x4106) EMITTED
        DB 056h, 0c6h, 046h, 0fdh, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00fh, 0c4h, 01eh; 0x09dd
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 008h, 005h, 083h, 0c4h, 002h, 08bh, 0f0h, 00bh, 0f6h; 0x09eb
        DB 074h, 049h, 080h, 07eh, 00ah, 000h, 074h, 03fh, 066h, 06ah, 000h, 06ah, 000h, 06ah; 0x09f9
        DB 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 056h, 08bh; 0x0a07 | st5@ (6,0x185a) park @0x0a0e; st2@ (6,0x185a) park @0x0a0b
        DB 046h, 006h, 005h, 011h, 000h, 0ffh, 076h, 008h, 050h, 016h, 08dh, 086h, 0f2h, 0feh; 0x0a15
        DB 050h                                                                             ; 0x0a23
        CALL   FAR PTR @Op54_0d9c$qnv                                                       ; 0x0a24 st3@ (54,0xd9c) EMITTED
        DB 083h, 0c4h, 00ah, 08dh, 086h, 0f2h, 0feh, 016h, 050h, 068h, 000h, 000h, 068h, 02ah; 0x0a29 | st2@ (6,0x182a) park @0x0a33
        DB 018h                                                                             ; 0x0a37
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x0a38 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 0c6h, 046h, 0fdh, 000h, 08ah, 046h, 0fdh, 05eh, 08dh, 066h, 0feh; 0x0a3d
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0a4b | st2@ (57,0x02b4) park @0x0a50
        DB 0b8h, 00ah, 000h                                                                  ; 0x0a59
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a5c st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 00eh, 000h, 075h, 00ch, 01eh, 068h; 0x0a61
        DB 0dch, 002h                                                                        ; 0x0a6f
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x0a71 st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 033h, 0ffh, 0ebh, 079h, 066h, 00fh, 0bfh, 0c7h, 066h, 050h, 0c4h; 0x0a76
        DB 05eh, 006h, 026h, 08bh, 047h, 00ah, 005h, 017h, 000h, 026h, 0ffh, 077h, 00ch, 050h; 0x0a84
        CALL   FAR PTR @Op32_1aab$qnv                                                       ; 0x0a92 st3@ (32,0x1aab) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 00fh, 0bfh, 0c7h, 066h; 0x0a97
        DB 050h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 006h, 005h, 021h, 000h, 026h, 0ffh, 077h; 0x0aa5
        DB 008h, 050h                                                                       ; 0x0ab3
        CALL   FAR PTR @Op19_085b$qnv                                                       ; 0x0ab5 st3@ (19,0x85b) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08bh, 007h, 089h, 046h, 0f8h, 033h; 0x0aba
        DB 0f6h, 0ebh, 025h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0f4h, 066h, 0ffh, 076h; 0x0ac8
        DB 0f4h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah                                         ; 0x0ad6
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x0add st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h                                                     ; 0x0ae2
        CALL   FAR PTR @Op25_1422$qnv                                                       ; 0x0ae7 st3@ (25,0x1422) EMITTED
        DB 083h, 0c4h, 004h, 046h, 03bh, 076h, 0f8h, 07ch, 0d6h, 047h, 083h, 0ffh, 005h, 07ch; 0x0aec
        DB 082h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                       ; 0x0afa
@Op6_0b04$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h                                                           ; 0x0b04 | st2@ (57,0x02b4) park @0x0b05
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                   ; 0x0b08
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b10 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 00eh, 000h, 074h, 017h, 06ah, 000h, 0ffh, 076h; 0x0b15
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0a0h, 0feh, 083h, 0c4h, 006h, 0c4h, 05eh, 006h; 0x0b23
        DB 026h, 0c6h, 047h, 00eh, 000h, 01fh, 05dh, 04dh, 0cbh                             ; 0x0b31
        DD     FAR PTR @Op6_1726$qnv                                                        ; 0x0b3a st3@ (6,0x1726) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                       ; 0x0b3e
        DD     FAR PTR @Op6_1739$qnv                                                        ; 0x0b48 st3@ (6,0x1739) EMITTED
        DB 08fh, 040h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0b4c
        DB 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0b5a
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h; 0x0b68 | st5@ (6,0x0b3a) park @0x0b6a
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh                                               ; 0x0b76 | st5@ (6,0x0b48) park @0x0b7a

SEG06C  ENDS
        END
