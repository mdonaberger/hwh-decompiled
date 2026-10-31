; O25_0ED7.ASM - MAIN16.DLL ord-25 cell [0x0ed7,0x0ff3) (284 B of 6788; seg 25 gid 0x10c0, run [0x0ed7,0x0ff3)).
; Segment md5 fcd1c562a6203fac8df0f62ab6f6d9ad. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 20: st3 x13, st5 x7.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds).
; The segment carries ZERO alg3 WIN87EM sites (manifest census 0) and 0
; import record(s), ALL PARKED (USER names resolved from IMPORT.LIB IMPDEF):
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG25C block in
; S27CUT-A.RSP directly after the wave-W2A block (after O41_140F.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG25C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0ed7 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2b, org run 20261023-2328, lane WaveW2b.
; MINTS 004-st3-mint (fn=0, data=1, record-demand asserted):
;   @Op25_0ed7$qnv@0x0ed7


        .286

        EXTRN   @Op25_11df$qnv:FAR
        EXTRN   @Op25_1245$qnv:FAR
        EXTRN   @Op25_12ab$qnv:FAR
        EXTRN   @Op25_183f$qnv:FAR
        EXTRN   @Op6_1726$qnv:FAR
        EXTRN   @Op6_1739$qnv:FAR
        EXTRN   @Op6_1749$qnv:FAR
        EXTRN   @Op6_175f$qnv:FAR

SEG25C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG25C

        PUBLIC  @Op25_0ed7$qnv

@Op25_0ed7$qnv:
        DB 0fah, 0ffh, 004h, 000h                                                            ; 0x0ed7 | st3@ (20,0x1c96) park @0x0edf
        DD     FAR PTR @Op25_11df$qnv                                                        ; 0x0edb st3@ (25,0x11df) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h            ; 0x0edf | st3@ (20,0x1c96) park @0x0edf
        DD     FAR PTR @Op25_1245$qnv                                                        ; 0x0eeb st3@ (25,0x1245) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h            ; 0x0eef | st3@ (20,0x1c6b) park @0x0eef
        DD     FAR PTR @Op25_12ab$qnv                                                        ; 0x0efb st3@ (25,0x12ab) EMITTED
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0eff
        DB 000h, 000h                                                                        ; 0x0f0d
        DD     FAR PTR @Op6_1749$qnv                                                         ; 0x0f0f st3@ (6,0x1749) EMITTED
        DB 087h, 020h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x0f13
        DD     FAR PTR @Op6_175f$qnv                                                         ; 0x0f1d st3@ (6,0x175f) EMITTED
        DB 087h, 020h, 0f2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x0f21
        DD     FAR PTR @Op6_1726$qnv                                                         ; 0x0f2b st3@ (6,0x1726) EMITTED
        DB 087h, 020h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x0f2f
        DD     FAR PTR @Op6_1739$qnv                                                         ; 0x0f39 st3@ (6,0x1739) EMITTED
        DB 087h, 020h, 0eah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x0f3d
        DD     FAR PTR @Op25_183f$qnv                                                        ; 0x0f47 st3@ (25,0x183f) EMITTED
        DB 08fh, 040h, 0e6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x0f4b
        DD     FAR PTR @Op25_183f$qnv                                                        ; 0x0f55 st3@ (25,0x183f) EMITTED
        DB 08fh, 040h, 0e2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x0f59
        DD     FAR PTR @Op25_183f$qnv                                                        ; 0x0f63 st3@ (25,0x183f) EMITTED
        DB 08fh, 040h, 0deh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0f67
        DB 0c0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0f75
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h; 0x0f83 | st5@ (25,0x0f0f) park @0x0f85
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0f91 | st5@ (25,0x0f1d) park @0x0f95
        DB 026h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h; 0x0f9f | st5@ (25,0x0f2b) park @0x0fa5
        DB 0ffh, 0ffh, 036h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 003h, 000h; 0x0fad | st5@ (25,0x0f39) park @0x0fb5
        DD     FAR PTR @Op25_0ed7$qnv                                                        ; 0x0fbb st3@ (25,0xed7) EMITTED
        DB 000h, 000h, 004h, 000h, 04eh, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 052h, 000h; 0x0fbf
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 04eh, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0fcd | st5@ (25,0x0f47) park @0x0fd1
        DB 062h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 04eh, 000h, 005h, 000h, 000h, 000h; 0x0fdb | st5@ (25,0x0f55) park @0x0fe1
        DB 0ffh, 0ffh, 072h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh                        ; 0x0fe9 | st5@ (25,0x0f63) park @0x0ff1

SEG25C  ENDS
        END
