; O7_0584.ASM - MAIN16.DLL ord-7 cell [0x0584,0x070c) (392 B of 6316; seg 7 gid 0x1030, the 6-fn chain [0x0584..0x070c) (0584/05b7/05e6/0635/06ab/06dd)).
; Segment md5 481e9c5ec6e1e05b08a1bfacbe2032eb. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 18: st2 x7, st3 x9, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG07C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG07C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0584 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op7_0635$qnv@0x0635, @Op7_06ab$qnv@0x06ab
; MINTS 092-mintall16 (fn=0, data=3; the 114-name carrier-vacate mint, iso-true):
;   @PoseMode7$qnvusus@0x0 (iso-true 0007:0584)
;   @DynListSet$qnvusus@0x62 (iso-true 0007:05e6)
;   @DynListAdd$qnvt1ususus@0xb1 (iso-true 0007:0635)


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG07C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG07C

        PUBLIC  @Op7_0635$qnv, @Op7_06ab$qnv
        PUBLIC  @PoseMode7$qnvusus
        PUBLIC  @DynListSet$qnvusus
        PUBLIC  @DynListAdd$qnvt1ususus

@PoseMode7$qnvusus:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0584 | st2@ (57,0x0392) park @0x0585
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0590 st3@ (1,0x4106) EMITTED
        DB 08ah, 046h, 00ch, 050h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h; 0x0595
        DB 026h, 0ffh, 077h, 012h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0f4h, 003h, 083h; 0x05a3
        DB 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x05b1 | st2@ (57,0x0392) park @0x05b8
        DB 08eh, 0d8h, 033h, 0c0h                                                            ; 0x05bf
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x05c3 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h; 0x05c8
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 010h, 004h, 083h, 0c4h, 006h, 01fh, 05dh; 0x05d6
        DB 04dh,0cbh
@DynListSet$qnvusus:
        DB 0b8h,0ffh,0ffh,045h,055h,08bh,0ech,01eh,08eh,0d8h,033h,0c0h
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x05f2 st3@ (1,0x4106) EMITTED
        DB 08ah, 046h, 00ch, 050h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h; 0x05f7
        DB 026h, 0ffh, 077h, 012h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0ech, 003h, 083h; 0x0605
        DB 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h; 0x0613 | st3@ (4,0x294a) park @0x0619
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0e0h, 0ffh, 000h, 000h; 0x0621
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh                                               ; 0x062f
        PUBLIC  _O7_0635                    ; T32MINT T2 re-home mint (readout 102): iso-true 7:0x0635 = base 0x0584 + idx 0xb1 (iso demand records x5)
_O7_0635:
@Op7_0635$qnv:
@DynListAdd$qnvt1ususus:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh                                   ; 0x0635 | st2@ (57,0x0392) park @0x0636; st5@ (7,0x0619) park @0x0633
        DB 08eh, 0d8h, 0b8h, 01eh, 001h                                                      ; 0x063d | st2@ (7,0x0000) park @0x0648
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0642 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0647 | st5@ (7,0x0627) park @0x064b; st2@ (7,0x0000) park @0x0648
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x064d st3@ (55,0x0) EMITTED
        DB 068h, 0ffh, 000h, 016h, 08dh, 086h, 0e0h, 0feh, 050h, 0ffh, 076h, 00eh, 0c4h, 05eh; 0x0652
        DB 00ah, 026h, 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h, 0c4h, 01eh, 00ch, 04fh, 026h; 0x0660
        DB 0ffh, 09fh, 0f8h, 003h, 083h, 0c4h, 00ch, 0c7h, 046h, 0ech, 006h, 000h, 016h, 08dh; 0x066e
        DB 086h, 0e0h, 0feh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                        ; 0x067c
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0686 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 083h, 046h, 0fah, 004h, 083h; 0x068b
        DB 056h, 0fch, 000h, 08bh, 05eh, 0e0h, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh; 0x0699
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x06a7
        PUBLIC  _O7_06ab                    ; T32MINT T2 re-home mint (readout 102): iso-true 7:0x06ab = base 0x0584 + idx 0x127 (iso demand records x14)
_O7_06ab:
@Op7_06ab$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x06ab | st2@ (57,0x0392) park @0x06ac
        DB 033h, 0c0h                                                                        ; 0x06b5
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x06b7 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h; 0x06bc
        DB 0ffh, 077h, 012h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 018h, 004h, 083h, 0c4h; 0x06ca
        DB 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x06d8 | st2@ (57,0x0392) park @0x06de
        DB 0d8h, 033h, 0c0h                                                                  ; 0x06e6
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x06e9 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h; 0x06ee
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 01ch, 004h, 083h, 0c4h, 006h, 01fh, 05dh; 0x06fc
        DB 04dh, 0cbh                                                                        ; 0x070a

SEG07C  ENDS
        END
