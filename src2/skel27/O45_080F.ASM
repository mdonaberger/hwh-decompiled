; O45_080F.ASM - MAIN16.DLL ord-45 cell [0x080f,0x0961) (338 B of 6788; seg 45 gid 0x1160, the 338-B fn [0x080f,0x0961)).
; Segment md5 0fd5d0b936a6d5a409c951390d4a2cfa. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 13: st2 x1, st3 x12; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG45C block in
; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27B.ASM's SEG45C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x080f ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2c, org run 20261023-2328, lane WaveW2c.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR

SEG45C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG45C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 018h, 000h      ; 0x080f | st2@ (57,0x2c3a) park @0x0810
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x081c st3@ (1,0x4106) EMITTED
        DB 056h, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h; 0x0821 | st3@ (42,0x1db5) park @0x082c
        DB 000h, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 033h, 0f6h, 0e9h, 0e7h; 0x082f
        DB 000h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0f6h, 066h, 0ffh, 076h, 0f6h, 08bh; 0x083d
        DB 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h                              ; 0x084b
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x0854 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh; 0x0859 | st3@ (35,0x1536) park @0x0865
        DB 000h, 000h, 083h, 0c4h, 008h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0f2h, 066h; 0x0867
        DB 0ffh, 076h, 0f2h, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h      ; 0x0875
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x0882 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh; 0x0887 | st3@ (35,0x15c4) park @0x0893
        DB 000h, 000h, 083h, 0c4h, 008h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0eeh, 066h; 0x0895
        DB 0ffh, 076h, 0eeh, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h      ; 0x08a3
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x08b0 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh; 0x08b5 | st3@ (35,0x1646) park @0x08c1
        DB 000h, 000h, 083h, 0c4h, 008h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0eah, 066h; 0x08c3
        DB 0ffh, 076h, 0eah, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h      ; 0x08d1
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x08de st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh; 0x08e3 | st3@ (35,0x16c8) park @0x08ef
        DB 000h, 000h, 083h, 0c4h, 008h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0e6h, 066h; 0x08f1
        DB 0ffh, 076h, 0e6h, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h      ; 0x08ff
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x090c st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh; 0x0911 | st3@ (35,0x174a) park @0x091d
        DB 000h, 000h, 083h, 0c4h, 008h, 046h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 006h, 066h; 0x091f
        DB 026h, 03bh, 047h, 00ch, 00fh, 082h, 009h, 0ffh, 0c4h, 05eh, 006h, 066h, 026h, 083h; 0x092d
        DB 07fh, 030h, 000h, 074h, 019h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 032h, 026h, 0ffh; 0x093b
        DB 077h, 030h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 00bh, 000h, 083h; 0x0949
        DB 0c4h, 008h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                        ; 0x0957

SEG45C  ENDS
        END
