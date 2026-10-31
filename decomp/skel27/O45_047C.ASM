; O45_047C.ASM - MAIN16.DLL ord-45 cell [0x047c,0x05e8) (364 B of 6788; seg 45 gid 0x1160, fn [0x047c,0x04d9) + run [0x04d9,0x0536) + fns [0x0536,0x05a9)/[0x05a9,0x05e8)).
; Segment md5 0fd5d0b936a6d5a409c951390d4a2cfa. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 8: st2 x3, st3 x5; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG45C block in
; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27B.ASM's SEG45C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x047c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2c, org run 20261023-2328, lane WaveW2c.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op45_047c$qnv@0x047c, @Op45_0536$qnv@0x0536


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op5_095b$qnv:FAR
        EXTRN   @Op5_0b5b$qnv:FAR

SEG45C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG45C

        PUBLIC  @Op45_047c$qnv, @Op45_0536$qnv

@Op45_047c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x047c | st2@ (57,0x2c3a) park @0x047d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0488 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 088h, 000h, 000h, 07dh, 040h, 0c4h, 05eh; 0x048d
        DB 006h, 066h, 026h, 083h, 0bfh, 088h, 000h, 012h, 074h, 007h, 066h, 083h, 07eh, 00ah; 0x049b
        DB 012h, 075h, 00dh, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 088h, 000h, 0feh, 0ffh; 0x04a9
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 088h, 000h, 066h, 03bh, 046h; 0x04b7
        DB 00ah, 07eh, 00dh, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 087h; 0x04c5
        DB 088h, 000h, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 088h; 0x04d3
        DB 000h, 000h, 074h, 040h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 088h, 000h, 066h; 0x04e1
        DB 03bh, 046h, 00ah, 074h, 031h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 088h, 000h; 0x04ef
        DB 012h, 074h, 007h, 066h, 083h, 07eh, 00ah, 012h, 075h, 00fh, 0c4h, 05eh, 006h, 066h; 0x04fd
        DB 026h, 0c7h, 087h, 088h, 000h, 0feh, 0ffh, 0ffh, 0ffh, 0ebh, 00dh, 0c4h, 05eh, 006h; 0x050b
        DB 066h, 026h, 0c7h, 087h, 088h, 000h, 0ffh, 0ffh, 0ffh, 0ffh, 0ebh, 00dh, 0c4h, 05eh; 0x0519
        DB 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 087h, 088h, 000h, 01fh, 05dh, 04dh; 0x0527
        DB 0cbh                                                                             ; 0x0535
@Op45_0536$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h     ; 0x0536 | st2@ (57,0x2c3a) park @0x0537
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0543 st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah; 0x0548
        DB 08bh, 046h, 006h, 005h, 038h, 000h, 0ffh, 076h, 008h, 050h                        ; 0x0556
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x0560 st3@ (5,0xb5b) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 083h; 0x0565
        DB 0f8h, 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h; 0x0573
        DB 020h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0f6h, 0ffh, 076h, 0f8h, 0ffh, 076h; 0x0581
        DB 0f6h, 08bh, 046h, 006h, 005h, 038h, 000h, 0ffh, 076h, 008h, 050h                  ; 0x058f
        CALL   FAR PTR @Op5_095b$qnv                                                         ; 0x059a st3@ (5,0x95b) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x059f | st2@ (57,0x2c3a) park @0x05aa
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 034h, 000h                              ; 0x05ad
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x05b6 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 08bh, 076h, 00eh, 08bh, 07eh, 010h, 066h, 0c7h, 046h, 0f6h, 000h, 000h; 0x05bb
        DB 000h, 000h, 083h, 0ffh, 003h, 00fh, 085h, 0efh, 000h, 066h, 0c7h, 046h, 0d2h, 000h; 0x05c9
        DB 000h, 000h, 000h, 066h, 0c7h, 046h, 0ceh, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h; 0x05d7
        DB 0cah, 000h, 000h                                                                  ; 0x05e5

SEG45C  ENDS
        END
