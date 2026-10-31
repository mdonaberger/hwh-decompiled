; O32_0978.ASM - MAIN16.DLL ord-32 cell [0x0978,0x0b56) (478 B of 7124; seg 32 gid 0x10f8, fn [0x0978,0x0a29) + run [0x0a29,0x0a4d) + fns [0x0a4d,0x0b16)/[0x0b16,0x0b56)).
; Segment md5 82698bdc39420a84cf068d6ae0824ade. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 17: st2 x4, st3 x11, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG32C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG32C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0978 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op32_0a4d$qnv@0x0a4d


        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0f0e$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op5_095b$qnv:FAR
        EXTRN   @Op25_0dd0$qnv:FAR

SEG32C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG32C

        PUBLIC  @Op32_0a4d$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h      ; 0x0978 | st2@ (57,0x2200) park @0x0979
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0985 st3@ (1,0x4106) EMITTED
        DB 01eh, 068h, 020h, 022h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 04ch, 005h, 083h; 0x098a
        DB 0c4h, 004h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 060h, 066h, 08bh; 0x0998
        DB 046h, 0fah, 066h, 089h, 046h, 0f2h, 066h, 0ffh, 076h, 0f2h, 08bh, 046h, 006h, 005h; 0x09a6
        DB 027h, 000h, 0ffh, 076h, 008h, 050h                                                ; 0x09b4
        CALL   FAR PTR @Op24_0f0e$qnv                                                        ; 0x09ba st3@ (24,0xf0e) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 066h, 026h; 0x09bf
        DB 0ffh, 077h, 004h, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 0f6h; 0x09cd
        DB 066h, 026h, 003h, 047h, 004h, 066h, 048h, 066h, 050h, 0c4h, 05eh, 0f6h, 066h, 026h; 0x09db
        DB 0ffh, 077h, 008h, 066h, 0ffh, 076h, 0fah, 01eh, 068h, 029h, 022h, 0c4h, 01eh, 00ch; 0x09e9
        DB 04fh, 026h, 0ffh, 09fh, 04ch, 005h, 083h, 0c4h, 014h, 066h, 0ffh, 046h, 0fah, 0c4h; 0x09f7
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 02bh, 066h, 03bh, 046h, 0fah, 077h, 092h, 01eh; 0x0a05
        DB 068h, 052h, 022h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 04ch, 005h, 083h, 0c4h; 0x0a13
        DB 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h; 0x0a21 | st3@ (8,0x1c29) park @0x0a29
        DB 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh; 0x0a2f
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h; 0x0a3d
        DB 0ffh, 0ffh                                                                       ; 0x0a4b
@Op32_0a4d$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh           ; 0x0a4d | st2@ (57,0x2200) park @0x0a4e; st5@ (32,0x0a29) park @0x0a4b
        DB 000h                                                                              ; 0x0a59 | st2@ (32,0x0000) park @0x0a65
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a5a st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 08bh, 076h, 00eh, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                  ; 0x0a5f | st2@ (32,0x0000) park @0x0a65; st5@ (32,0x0a37) park @0x0a68
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0a6a st3@ (55,0x0) EMITTED
        DB 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 08bh, 046h, 006h, 005h, 017h, 000h, 0ffh, 076h; 0x0a6f
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0dah, 089h; 0x0a7d | st3@ (32,0x1aab) park @0x0a80
        DB 046h, 0d8h, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 07dh, 000h; 0x0a8b
        DB 083h, 0c4h, 006h, 08bh, 0f8h, 06ah, 022h                                          ; 0x0a99
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0aa0 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 029h, 0c7h; 0x0aa5
        DB 046h, 0e8h, 00eh, 000h, 056h, 057h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h; 0x0ab3
        DB 0fch, 0ffh, 076h, 0fah                                                           ; 0x0ac1
        CALL   FAR PTR @Op25_0dd0$qnv                                                       ; 0x0ac5 st3@ (25,0xdd0) EMITTED
        DB 083h, 0c4h, 00ch, 066h, 036h, 083h, 02eh, 010h, 000h, 003h, 0c7h, 046h, 0e8h, 006h; 0x0aca
        DB 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0d6h, 089h, 046h; 0x0ad8
        DB 0d4h, 066h, 08bh, 046h, 0d4h, 066h, 089h, 046h, 0d0h, 0ffh, 076h, 0d2h, 0ffh, 076h; 0x0ae6
        DB 0d0h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h                                         ; 0x0af4
        CALL   FAR PTR @Op5_095b$qnv                                                         ; 0x0afb st3@ (5,0x95b) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0c7h, 08bh, 056h, 0dch, 036h, 089h, 016h, 014h, 000h, 05fh; 0x0b00
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0b0e | st2@ (57,0x2200) park @0x0b17
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                          ; 0x0b1c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b23 st3@ (1,0x4106) EMITTED
        DB 066h, 00fh, 0bfh, 046h, 00ah, 066h, 050h, 08bh, 046h, 006h, 005h, 017h, 000h, 0ffh; 0x0b28
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0fch; 0x0b36 | st3@ (32,0x1aab) park @0x0b3a
        DB 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 004h, 08dh, 066h, 0feh; 0x0b44
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0b52

SEG32C  ENDS
        END
