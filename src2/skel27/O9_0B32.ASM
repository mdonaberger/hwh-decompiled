; O9_0B32.ASM - MAIN16.DLL ord-9 cell [0x0b32,0x0c86) (340 B of 6003; seg 9 gid 0x1040, fns [0x0b32,0x0b92)/[0x0b92,0x0bb2) + run [0x0bb2,0x0c1a) + fn [0x0c1a,0x0c31) + run [0x0c31,0x0c86)).
; Segment md5 87a46704aaf2d4d7178cd59102bf533e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 39: st2 x3, st3 x33, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG09C block in
; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG09C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0b32 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2c, org run 20261023-2328, lane WaveW2c.
; MINTS 004-st3-mint (fn=2, data=1, record-demand asserted):
;   @Op9_0b32$qnv@0x0b32, @Op9_0c1a$qnv@0x0c1a, @Op9_0c31$qnv@0x0c31
; MINTS 092-mintall16 (fn=0, data=1; the 114-name carrier-vacate mint, iso-true):
;   @MenuAssign9$qnvt1@0x0 (iso-true 0009:0b32)


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op1_4862$qnv:FAR
        EXTRN   @Op29_1963$qnv:FAR
        EXTRN   @Op2_1793$qnv:FAR
        EXTRN   @Op2_17d2$qnv:FAR
        EXTRN   @Op2_17f2$qnv:FAR
        EXTRN   @Op2_18d8$qnv:FAR
        EXTRN   @Op2_18ed$qnv:FAR
        EXTRN   @Op2_1902$qnv:FAR
        EXTRN   @Op2_1919$qnv:FAR
        EXTRN   @Op2_1954$qnv:FAR
        EXTRN   @Op2_1b92$qnv:FAR
        EXTRN   @Op2_1d86$qnv:FAR
        EXTRN   @Op9_0a26$qnv:FAR
        EXTRN   @Op9_0a50$qnv:FAR

SEG09C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG09C

        PUBLIC  @Op9_0b32$qnv, @Op9_0c1a$qnv, @Op9_0c31$qnv, _O9_0c1a
        PUBLIC  @MenuAssign9$qnvt1

@Op9_0b32$qnv:
@MenuAssign9$qnvt1:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h      ; 0x0b32 | st2@ (57,0x050c) park @0x0b33
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b3f st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 00ah, 000h, 075h, 00eh, 01eh, 068h, 00ch, 005h                  ; 0x0b44
        CALL   FAR PTR @Op29_1963$qnv                                                        ; 0x0b4f st3@ (29,0x1963) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 008h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh; 0x0b54
        DB 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh; 0x0b62 | st3@ (21,0x1962) park @0x0b6e
        DB 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 044h, 0c4h; 0x0b70
        DB 05eh, 0fah, 066h, 026h, 089h, 047h, 044h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh; 0x0b7e
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x0b8c | st2@ (57,0x050c) park @0x0b93
        DB 08eh, 0d8h, 033h, 0c0h                                                            ; 0x0b9a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b9e st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 057h, 046h, 026h, 08bh, 047h, 044h, 01fh, 05dh, 04dh; 0x0ba3
        DB 0cbh                                                                             ; 0x0bb1 pre-split piece
; MINTS Tq3Ledger16 (readout 028): @Op9_0bb2$qnv - the additive home AT
; the fixup seat inside the standing DB row; the split is zero-image-byte
; (the 104 sec-2 class, the O35_215F precedent).
        PUBLIC  @Op9_0bb2$qnv
@Op9_0bb2$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                                    ; 0x0bb2 | st3@ (8,0x227d) park @0x0bb2
        DD     FAR PTR @Op9_0a50$qnv                                                         ; 0x0bba st3@ (9,0xa50) EMITTED
        DD     FAR PTR @Op2_1d86$qnv                                                         ; 0x0bbe st3@ (2,0x1d86) EMITTED
        DB 0ffh, 0ffh, 000h, 000h                                                            ; 0x0bc2 | st3@ (51,0x1e72) park @0x0bc2
        DD     FAR PTR @Op2_17d2$qnv                                                         ; 0x0bc6 st3@ (2,0x17d2) EMITTED
        DD     FAR PTR @Op2_1793$qnv                                                         ; 0x0bca st3@ (2,0x1793) EMITTED
        DD     FAR PTR @Op2_17f2$qnv                                                         ; 0x0bce st3@ (2,0x17f2) EMITTED
        DD     FAR PTR @Op2_18d8$qnv                                                         ; 0x0bd2 st3@ (2,0x18d8) EMITTED
        DD     FAR PTR @Op2_18ed$qnv                                                         ; 0x0bd6 st3@ (2,0x18ed) EMITTED
        DD     FAR PTR @Op2_1902$qnv                                                         ; 0x0bda st3@ (2,0x1902) EMITTED
        DD     FAR PTR @Op2_1919$qnv                                                         ; 0x0bde st3@ (2,0x1919) EMITTED
        DD     FAR PTR @Op2_1954$qnv                                                         ; 0x0be2 st3@ (2,0x1954) EMITTED
        DD     FAR PTR @Op9_0b32$qnv                                                         ; 0x0be6 st3@ (9,0xb32) EMITTED
        DD     FAR PTR @Op2_1b92$qnv                                                         ; 0x0bea st3@ (2,0x1b92) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h                                    ; 0x0bee | st3@ (51,0x1784) park @0x0bf2; st3@ (21,0x19ce) park @0x0bee; st3@ (51,0x1821) park @0x0bfa
        DD     FAR PTR @Op1_4862$qnv                                                         ; 0x0bf6 st3@ (1,0x4862) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h                                    ; 0x0bfa | st3@ (51,0x1849) park @0x0bfe; st3@ (51,0x1821) park @0x0bfa
        DD     FAR PTR @Op9_0a26$qnv                                                         ; 0x0c02 st3@ (9,0xa26) EMITTED
        DD     FAR PTR @Op9_0c1a$qnv                                                         ; 0x0c06 st3@ (9,0xc1a) EMITTED
        DD     FAR PTR @Op1_4862$qnv                                                         ; 0x0c0a st3@ (1,0x4862) EMITTED
        DD     FAR PTR @Op1_4862$qnv                                                         ; 0x0c0e st3@ (1,0x4862) EMITTED
        DB 018h, 000h, 05ch, 000h                                                            ; 0x0c12 | st2@ (57,0x050c) park @0x0c1b
        DD     FAR PTR @Op9_0c31$qnv                                                         ; 0x0c16 st3@ (9,0xc31) EMITTED
@Op9_0c1a$qnv:
_O9_0c1a:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0c1a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0c26 st3@ (1,0x4106) EMITTED
        DB 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh                                                ; 0x0c2b
@Op9_0c31$qnv:
        DB 08bh, 0dch, 036h, 083h, 047h, 004h, 0e8h, 0eah, 0ffh, 0ffh, 000h                  ; 0x0c31 | st3@ (9,0x0a50) park @0x0c39
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h ; 0x0c3c | st3@ (4,0x2908) park @0x0c3e
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h ; 0x0c4a | st3@ (4,0x294a) park @0x0c4c
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h ; 0x0c58 | st3@ (4,0x294a) park @0x0c5a
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x0c66
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h ; 0x0c74 | st5@ (9,0x0c4c) park @0x0c7c; st5@ (9,0x0c3e) park @0x0c74
        DB 004h, 000h, 0ffh, 0ffh                          ; 0x0c82 | st5@ (9,0x0c5a) park @0x0c84

SEG09C  ENDS
        END
