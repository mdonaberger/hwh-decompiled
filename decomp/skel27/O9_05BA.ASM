; O9_05BA.ASM - MAIN16.DLL ord-9 cell [0x05ba,0x0798) (478 B of 6003; seg 9 gid 0x1040, fn [0x05ba,0x05cf) + the 21-B stub-fn band (05f4..072b, 7 fns with inter-run pads) + run [0x072b,0x0798)).
; Segment md5 87a46704aaf2d4d7178cd59102bf533e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 27: st2 x7, st3 x17, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG09C block in
; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG09C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x05ba even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2c, org run 20261023-2328, lane WaveW2c.

        .286

        EXTRN   @Op1_4106$qnv:FAR

SEG09C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG09C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x05ba | st2@ (57,0x127c) park @0x05bb
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x05c6 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h; 0x05cb | st3@ (8,0x1c29) park @0x05cf
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h; 0x05d9
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0cfh, 005h, 000h, 0b8h; 0x05e7
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x05f5 | st2@ (57,0x1330) park @0x05f5
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0600 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h; 0x0605 | st3@ (8,0x1c29) park @0x0609
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h; 0x0613
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 009h, 006h, 000h, 0b8h; 0x0621
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x062f | st2@ (57,0x139e) park @0x062f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x063a st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h; 0x063f | st3@ (8,0x1c29) park @0x0643
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h; 0x064d
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 043h, 006h, 000h, 0b8h; 0x065b
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x0669 | st2@ (57,0x1bae) park @0x0669
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0674 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h; 0x0679 | st3@ (8,0x1c29) park @0x067d
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h; 0x0687
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 07dh, 006h, 000h, 0b8h; 0x0695
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x06a3 | st2@ (57,0x1d6a) park @0x06a3
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x06ae st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h; 0x06b3 | st3@ (8,0x1c29) park @0x06b7
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h; 0x06c1
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0b7h, 006h, 000h, 0b8h; 0x06cf
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x06dd | st2@ (57,0x2200) park @0x06dd
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x06e8 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h; 0x06ed | st3@ (8,0x1c29) park @0x06f1
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h; 0x06fb
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0f1h, 006h, 000h, 0b8h; 0x0709
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x0717 | st2@ (57,0x2958) park @0x0717
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0722 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h; 0x0727 | st3@ (8,0x1c29) park @0x072b
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h; 0x0735
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 02bh, 007h, 000h, 0ffh; 0x0743 | st3@ (4,0x2908) park @0x0750
        DB 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh; 0x0751 | st3@ (4,0x294a) park @0x075e
        DB 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh; 0x075f | st3@ (4,0x294a) park @0x076c
        DB 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x076d
        DB 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h; 0x077b | st5@ (9,0x0750) park @0x0786
        DB 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh; 0x0789 | st5@ (9,0x075e) park @0x078e; st5@ (9,0x076c) park @0x0796
        DB 0ffh                                                                              ; 0x0797

SEG09C  ENDS
        END
