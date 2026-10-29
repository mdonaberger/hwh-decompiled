; O7_03AE.ASM - MAIN16.DLL ord-7 cell [0x03ae,0x0584) (470 B of 6316; seg 7 gid 0x1030, the 7-fn chain [0x03ae..0x0584) (03ae/044c/0461/04a9/04db/0520/0552)).
; Segment md5 481e9c5ec6e1e05b08a1bfacbe2032eb. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 14: st2 x7, st3 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG07C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG07C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x03ae even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=5, data=0, record-demand asserted):
;   @Op7_03ae$qnv@0x03ae, @Op7_044c$qnv@0x044c, @Op7_0461$qnv@0x0461
;   @Op7_04db$qnv@0x04db, @Op7_0520$qnv@0x0520
; MINTS 092-mintall16 (fn=0, data=3; the 114-name carrier-vacate mint, iso-true):
;   @DynListOp$qnvt1us@0x12d (iso-true 0007:04db)
;   @PoseField7$qnvust1@0x12d (iso-true 0007:04db)
;   @DynListFill$qnvusus@0x172 (iso-true 0007:0520)


        .286

        EXTRN   @Op1_4106$qnv:FAR

SEG07C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG07C

        PUBLIC  @Op7_03ae$qnv, @Op7_044c$qnv, @Op7_0461$qnv, @Op7_04db$qnv
        PUBLIC  @Op7_0520$qnv
        PUBLIC  @DynListOp$qnvt1us
        PUBLIC  @PoseField7$qnvust1
        PUBLIC  @DynListFill$qnvusus

        PUBLIC  _O7_03ae                    ; T32MINT T2 re-home mint (readout 102): iso-true 7:0x03ae = base 0x03ae + idx 0x0 (cell base; iso demand records x13)
_O7_03ae:
@Op7_03ae$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x03ae | st2@ (57,0x0392) park @0x03af
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03ba st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 012h, 026h, 08bh, 047h, 026h, 0c4h, 05eh, 006h; 0x03bf
        DB 026h, 03bh, 047h, 00ah, 075h, 01eh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h; 0x03cd
        DB 0ffh, 077h, 012h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h; 0x03db
        DB 01fh, 026h, 0ffh, 05fh, 010h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh; 0x03e9
        DB 012h, 026h, 08bh, 047h, 026h, 0c4h, 05eh, 006h, 026h, 03bh, 047h, 00ah, 075h, 009h; 0x03f7
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 010h, 002h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h; 0x0405
        DB 05fh, 012h, 026h, 08bh, 047h, 026h, 0c4h, 05eh, 006h, 026h, 03bh, 047h, 00ch, 075h; 0x0413
        DB 009h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 010h, 001h, 000h, 0c4h, 05eh, 006h, 026h; 0x0421
        DB 0c4h, 05fh, 012h, 026h, 08bh, 047h, 026h, 0c4h, 05eh, 006h, 026h, 03bh, 047h, 00eh; 0x042f
        DB 075h, 009h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 010h, 003h, 000h, 01fh, 05dh, 04dh; 0x043d
        DB 0cbh                                                                             ; 0x044b
@Op7_044c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x044c | st2@ (57,0x0392) park @0x044d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0458 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x045d
@Op7_0461$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x0461 | st2@ (57,0x0392) park @0x0462
        DB 0b8h, 004h, 000h                                                                  ; 0x046b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x046e st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0fah, 0ffh, 076h; 0x0473
        DB 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h; 0x0481
        DB 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh; 0x048f
        DB 024h, 004h, 083h, 0c4h, 00ch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh; 0x049d | st2@ (57,0x0392) park @0x04aa
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                        ; 0x04ab
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x04b5 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h; 0x04ba
        DB 0ffh, 077h, 012h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 028h, 004h, 083h, 0c4h; 0x04c8
        DB 008h, 01fh, 05dh, 04dh, 0cbh                                                     ; 0x04d6
        PUBLIC  _O7_04db                    ; T32MINT T2 re-home mint (readout 102): iso-true 7:0x04db = base 0x03ae + idx 0x12d (iso demand records x9)
_O7_04db:
@Op7_04db$qnv:
@PoseField7$qnvust1:
@DynListOp$qnvt1us:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh                             ; 0x04db | st2@ (57,0x0392) park @0x04dc
        DB 0d8h, 0b8h, 004h, 000h                                                            ; 0x04e4
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x04e8 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00ch, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0fah, 0ffh, 076h; 0x04ed
        DB 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h; 0x04fb
        DB 026h, 0ffh, 077h, 012h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 000h, 004h, 083h; 0x0509
        DB 0c4h, 00ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                             ; 0x0517
        PUBLIC  _O7_0520                    ; T32MINT T2 re-home mint (readout 102): iso-true 7:0x0520 = base 0x03ae + idx 0x172 (iso demand records x10)
_O7_0520:
@Op7_0520$qnv:
@DynListFill$qnvusus:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h                                                     ; 0x0520 | st2@ (57,0x0392) park @0x0521
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                          ; 0x0525
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x052c st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h; 0x0531
        DB 0ffh, 077h, 012h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 014h, 004h, 083h, 0c4h; 0x053f
        DB 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x054d | st2@ (57,0x0392) park @0x0553
        DB 0d8h, 033h, 0c0h                                                                  ; 0x055b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x055e st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h; 0x0563
        DB 0ffh, 077h, 012h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 008h, 004h, 083h, 0c4h; 0x0571
        DB 008h, 01fh, 05dh, 04dh, 0cbh                                                      ; 0x057f

SEG07C  ENDS
        END
