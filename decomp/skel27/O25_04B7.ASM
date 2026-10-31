; O25_04B7.ASM - MAIN16.DLL ord-25 cell [0x04b7,0x0667) (432 B of 6788; seg 25 gid 0x10c0, run [0x04b7,0x0667)).
; Segment md5 fcd1c562a6203fac8df0f62ab6f6d9ad. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 29: st3 x16, st5 x13.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds).
; The segment carries ZERO alg3 WIN87EM sites (manifest census 0) and 0
; import record(s), ALL PARKED (USER names resolved from IMPORT.LIB IMPDEF):
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG25C block in
; S27CUT-A.RSP directly after the wave-W2A block (after O41_140F.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG25C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x04b7 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2b, org run 20261023-2328, lane WaveW2b.
; MINTS 004-st3-mint (fn=0, data=1, record-demand asserted):
;   @Op25_04b7$qnv@0x04b7


        .286

        EXTRN   @Op25_0a97$qnv:FAR
        EXTRN   @Op25_177a$qnv:FAR
        EXTRN   @Op25_178f$qnv:FAR
        EXTRN   @Op25_17a1$qnv:FAR
        EXTRN   @Op25_17b2$qnv:FAR
        EXTRN   @Op25_17c4$qnv:FAR
        EXTRN   @Op25_17d5$qnv:FAR
        EXTRN   @Op25_17eb$qnv:FAR
        EXTRN   @Op25_1803$qnv:FAR
        EXTRN   @Op25_1819$qnv:FAR
        EXTRN   @Op25_182f$qnv:FAR

SEG25C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG25C

        PUBLIC  @Op25_04b7$qnv

@Op25_04b7$qnv:
        DB 0fah, 0ffh, 004h, 000h                                                            ; 0x04b7 | st3@ (20,0x1cd0) park @0x04bf
        DD     FAR PTR @Op25_0a97$qnv                                                        ; 0x04bb st3@ (25,0xa97) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x04bf | st3@ (20,0x1cd0) park @0x04bf
        DB 000h, 000h                                                                        ; 0x04cd
        DD     FAR PTR @Op25_178f$qnv                                                        ; 0x04cf st3@ (25,0x178f) EMITTED
        DB 087h, 020h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x04d3
        DD     FAR PTR @Op25_17a1$qnv                                                        ; 0x04dd st3@ (25,0x17a1) EMITTED
        DB 087h, 020h, 0f2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x04e1
        DD     FAR PTR @Op25_17b2$qnv                                                        ; 0x04eb st3@ (25,0x17b2) EMITTED
        DB 087h, 020h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x04ef | st3@ (14,0x117e) park @0x04f9
        DB 087h, 020h, 0eah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x04fd | st3@ (14,0x1191) park @0x0507
        DB 087h, 020h, 0e6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x050b
        DD     FAR PTR @Op25_17c4$qnv                                                        ; 0x0515 st3@ (25,0x17c4) EMITTED
        DB 087h, 020h, 0e2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x0519 | st3@ (14,0x11a2) park @0x0523
        DB 087h, 020h, 0deh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x0527
        DD     FAR PTR @Op25_17d5$qnv                                                        ; 0x0531 st3@ (25,0x17d5) EMITTED
        DB 087h, 020h, 0dah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x0535
        DD     FAR PTR @Op25_17eb$qnv                                                        ; 0x053f st3@ (25,0x17eb) EMITTED
        DB 087h, 020h, 0d6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x0543
        DD     FAR PTR @Op25_1803$qnv                                                        ; 0x054d st3@ (25,0x1803) EMITTED
        DB 087h, 020h, 0d2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x0551
        DD     FAR PTR @Op25_1819$qnv                                                        ; 0x055b st3@ (25,0x1819) EMITTED
        DB 087h, 020h, 0ceh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x055f
        DD     FAR PTR @Op25_182f$qnv                                                        ; 0x0569 st3@ (25,0x182f) EMITTED
        DB 087h, 020h, 0cah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x056d
        DD     FAR PTR @Op25_177a$qnv                                                        ; 0x0577 st3@ (25,0x177a) EMITTED
        DB 08fh, 040h, 0c6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x057b
        DB 0a8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0589
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h; 0x0597 | st5@ (25,0x04cf) park @0x0599
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x05a5 | st5@ (25,0x04dd) park @0x05a9
        DB 026h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h; 0x05b3 | st5@ (25,0x04eb) park @0x05b9
        DB 0ffh, 0ffh, 036h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h; 0x05c1 | st5@ (25,0x04f9) park @0x05c9
        DB 000h, 000h, 0ffh, 0ffh, 046h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x05cf | st5@ (25,0x0507) park @0x05d9
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 056h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x05dd | st5@ (25,0x0515) park @0x05e9
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 066h, 000h, 005h, 000h, 000h, 000h; 0x05eb
        DB 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 076h, 000h, 005h, 000h; 0x05f9 | st5@ (25,0x0523) park @0x05f9
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 086h, 000h; 0x0607 | st5@ (25,0x0531) park @0x0609
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0615 | st5@ (25,0x053f) park @0x0619
        DB 096h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h; 0x0623 | st5@ (25,0x054d) park @0x0629
        DB 0ffh, 0ffh, 0a6h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h; 0x0631 | st5@ (25,0x055b) park @0x0639
        DB 000h, 000h, 0ffh, 0ffh, 0b6h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x063f | st5@ (25,0x0569) park @0x0649
        DB 003h, 000h                                                                        ; 0x064d
        DD     FAR PTR @Op25_04b7$qnv                                                        ; 0x064f st3@ (25,0x4b7) EMITTED
        DB 000h, 000h, 004h, 000h, 0ceh, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0d2h, 000h; 0x0653
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh                                                ; 0x0661 | st5@ (25,0x0577) park @0x0665

SEG25C  ENDS
        END
