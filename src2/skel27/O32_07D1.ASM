; O32_07D1.ASM - MAIN16.DLL ord-32 cell [0x07d1,0x0978) (423 B of 7124; seg 32 gid 0x10f8, fns [0x07d1,0x08b6)/[0x08b6,0x0978)).
; Segment md5 82698bdc39420a84cf068d6ae0824ade. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 14: st2 x2, st2+add x2, st3 x9, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG32C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG32C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x07d1 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op32_07d1$qnv@0x07d1


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   @Op54_0e5b$qnv:FAR

SEG32C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG32C

        PUBLIC  @Op32_07d1$qnv

@Op32_07d1$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 018h, 000h     ; 0x07d1 | st2@ (57,0x2200) park @0x07d2
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x07de st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 08bh, 07eh, 00ah, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 066h; 0x07e3
        DB 00fh, 0bfh, 046h, 00ch, 066h, 050h, 08bh, 046h, 006h, 005h, 017h, 000h, 0ffh, 076h; 0x07f1
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h; 0x07ff | st3@ (32,0x1aab) park @0x0802
        DB 046h, 0f6h, 033h, 0f6h, 0ebh, 04ch, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0eeh; 0x080d
        DB 066h, 0ffh, 076h, 0eeh, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h                        ; 0x081b
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x0825 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0ech, 089h, 046h, 0eah, 0c4h, 05eh, 0eah, 026h, 039h; 0x082a
        DB 07fh, 012h, 075h, 022h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0e6h, 066h, 0ffh; 0x0838
        DB 076h, 0e6h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h                                    ; 0x0846
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x084e st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ebh, 00fh, 046h, 066h, 00fh; 0x0853
        DB 0bfh, 0c6h, 0c4h, 05eh, 0f6h, 066h, 026h, 03bh, 047h, 004h, 072h, 0a6h, 066h, 083h; 0x0861
        DB 07eh, 0fah, 000h, 075h, 033h, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h; 0x086f
        DB 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 057h, 016h, 08dh, 046h, 0f2h; 0x087d | st5@ (32,0x1897) park @0x0881; st2@ (32,0x1897) park @0x087e
        DB 050h                                                                             ; 0x088b
        CALL   FAR PTR @Op54_0e5b$qnv                                                       ; 0x088c st3@ (54,0xe5b) EMITTED
        DB 083h, 0c4h, 006h, 08dh, 046h, 0f2h, 016h, 050h, 068h, 000h, 000h, 068h, 0e5h, 01ch; 0x0891 | st2@ (20,0x1ce5) park @0x089a
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x089f st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05fh, 05eh, 08dh, 066h, 0feh; 0x08a4
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x08b2 | st2@ (57,0x2200) park @0x08b7
        DB 0b8h, 00ch, 000h                                                                  ; 0x08c0
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x08c3 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 033h, 0ffh, 0e9h, 089h, 000h, 066h, 00fh, 0bfh, 0c7h, 066h, 050h, 08bh; 0x08c8
        DB 046h, 006h, 005h, 017h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h; 0x08d6 | st3@ (32,0x1aab) park @0x08e0
        DB 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 033h, 0f6h, 0ebh, 058h, 066h; 0x08e4
        DB 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0f2h, 066h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0fch; 0x08f2
        DB 0ffh, 076h, 0fah                                                                  ; 0x0900
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x0903 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h; 0x0908
        DB 074h, 030h, 0c4h, 05eh, 0f6h, 066h, 026h, 083h, 07fh, 016h, 000h, 074h, 00dh, 0c4h; 0x0916
        DB 05eh, 0f6h, 026h, 0c4h, 05fh, 016h, 026h, 08ah, 047h, 014h, 0ebh, 002h, 0b0h, 000h; 0x0924
        DB 00ah, 0c0h, 074h, 012h, 056h, 057h, 01eh, 068h, 000h, 022h, 0c4h, 01eh, 00ch, 04fh; 0x0932
        DB 026h, 0ffh, 09fh, 04ch, 005h, 083h, 0c4h, 008h, 046h, 066h, 00fh, 0bfh, 0c6h, 0c4h; 0x0940
        DB 05eh, 0fah, 066h, 026h, 03bh, 047h, 004h, 072h, 09ah, 047h, 083h, 0ffh, 005h, 00fh; 0x094e
        DB 08ch, 070h, 0ffh, 01eh, 068h, 01dh, 022h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh; 0x095c
        DB 04ch, 005h, 083h, 0c4h, 004h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh; 0x096a

SEG32C  ENDS
        END
