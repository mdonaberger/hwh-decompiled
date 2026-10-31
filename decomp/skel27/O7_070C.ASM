; O7_070C.ASM - MAIN16.DLL ord-7 cell [0x070c,0x0876) (362 B of 6316; seg 7 gid 0x1030, run [0x070c,0x0728) + the 5-fn chain [0x0728..0x085a) (0728/07a1/07d0/07ff/082b) + run [0x085a,0x0876)).
; Segment md5 481e9c5ec6e1e05b08a1bfacbe2032eb. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 22: st2 x6, st3 x14, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG07C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG07C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x070c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 092-mintall16 (fn=0, data=1; the 114-name carrier-vacate mint, iso-true):
;   @DynListOp$qnvus@0x11f (iso-true 0007:082b)

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op1_4862$qnv:FAR
        EXTRN   @Op7_0303$qnv:FAR
        EXTRN   @Op7_0399$qnv:FAR
        EXTRN   @Op7_03ae$qnv:FAR
        EXTRN   @Op7_044c$qnv:FAR

SEG07C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG07C
        PUBLIC  @DynListOp$qnvus

        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x070c | st3@ (4,0x294a) park @0x070c
        DB 000h, 000h, 000h, 000h, 0e0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x071a | st5@ (7,0x070c) park @0x0726
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01eh, 001h      ; 0x0728 | st2@ (57,0x0392) park @0x0729
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0735 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x073a | st5@ (7,0x071a) park @0x073e; st2@ (7,0x0000) park @0x073b
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0740 st3@ (55,0x0) EMITTED
        DB 068h, 0ffh, 000h, 016h, 08dh, 086h, 0e0h, 0feh, 050h, 0ffh, 076h, 010h, 0ffh, 076h; 0x0745
        DB 00eh, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h, 0c4h, 01eh; 0x0753
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 020h, 004h, 083h, 0c4h, 00eh, 0c7h, 046h, 0ech, 006h; 0x0761
        DB 000h, 016h, 08dh, 086h, 0e0h, 0feh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h      ; 0x076f
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x077c st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 083h, 046h, 0fah, 004h, 083h; 0x0781
        DB 056h, 0fch, 000h, 08bh, 05eh, 0e0h, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh; 0x078f
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x079d | st2@ (57,0x0392) park @0x07a2
        DB 033h, 0c0h                                                                        ; 0x07ab
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x07ad st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h; 0x07b2
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 004h, 004h, 083h, 0c4h, 006h, 01fh, 05dh; 0x07c0
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h; 0x07ce | st2@ (57,0x0392) park @0x07d1
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x07dc st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h; 0x07e1
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0f0h, 003h, 083h, 0c4h, 006h, 01fh, 05dh; 0x07ef
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h; 0x07fd | st2@ (57,0x0392) park @0x0800
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x080b st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h, 0c4h, 01eh, 00ch; 0x0810
        DB 04fh,026h,0ffh,09fh,00ch,004h,083h,0c4h,004h,01fh,05dh,04dh,0cbh
@DynListOp$qnvus:
        DB 0b8h
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x082c | st2@ (57,0x0392) park @0x082c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0837 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h; 0x083c
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0e8h, 003h, 083h, 0c4h, 006h, 01fh, 05dh; 0x084a
        DB 04dh, 0cbh ; pre-split piece
; MINTS TQ2Ledger16 (readout 027): @Op7_085a$qnv - true-split at the
; additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op7_085a$qnv
@Op7_085a$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0858 | st3@ (4,0x29a5) park @0x085a

        DD     FAR PTR @Op7_0303$qnv                                                        ; 0x0862 st3@ (7,0x303) EMITTED
        DD     FAR PTR @Op1_4862$qnv                                                        ; 0x0866 st3@ (1,0x4862) EMITTED
        DD     FAR PTR @Op7_0399$qnv                                                        ; 0x086a st3@ (7,0x399) EMITTED
        DD     FAR PTR @Op7_03ae$qnv                                                        ; 0x086e st3@ (7,0x3ae) EMITTED
        DD     FAR PTR @Op7_044c$qnv                                                        ; 0x0872 st3@ (7,0x44c) EMITTED

SEG07C  ENDS
        END
