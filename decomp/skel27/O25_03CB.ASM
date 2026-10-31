; O25_03CB.ASM - MAIN16.DLL ord-25 cell [0x03cb,0x04b7) (236 B of 6788; seg 25 gid 0x10c0, fns [0x03ef,0x04b7) + run [0x03cb,0x03ef)).
; Segment md5 fcd1c562a6203fac8df0f62ab6f6d9ad. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 10: st2 x2, st2+add x1, st3 x5, st5 x2.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds).
; The segment carries ZERO alg3 WIN87EM sites (manifest census 0) and 0
; import record(s), ALL PARKED (USER names resolved from IMPORT.LIB IMPDEF):
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG25C block in
; S27CUT-A.RSP directly after the wave-W2A block (after O41_140F.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG25C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x03cb ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2b, org run 20261023-2328, lane WaveW2b.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op25_03ef$qnv@0x03ef


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op25_177a$qnv:FAR

SEG25C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG25C

        PUBLIC  @Op25_03ef$qnv

        DD     FAR PTR @Op25_177a$qnv                                                       ; 0x03cb st3@ (25,0x177a) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x03cf
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x03dd
        DB 0ffh, 0ffh, 0ffh, 0ffh                                                           ; 0x03eb
@Op25_03ef$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x03ef | st2@ (57,0x1d6a) park @0x03f0; st5@ (25,0x03cb) park @0x03ed
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h, 000h                                          ; 0x03f5
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03fc st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                        ; 0x0401 | st5@ (25,0x03d9) park @0x0409; st2@ (25,0x0000) park @0x0406
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x040b st3@ (55,0x0) EMITTED
        DB 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 00fh, 084h, 089h; 0x0410
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 02ah; 0x041e | st2@ (25,0x1a22) park @0x0426
        DB 01ah, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 018h, 000h, 074h, 04dh, 0c4h, 05eh; 0x042c
        DB 006h, 066h, 026h, 08bh, 047h, 018h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah; 0x043a
        DB 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah                  ; 0x0448
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x0453 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x0458
        DB 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh; 0x0466
        DB 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h; 0x0474
        DB 000h, 0ebh, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 047h; 0x0482
        DB 0feh, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh; 0x0490
        DB 076h, 006h                                                                        ; 0x049e
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x04a0 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 05eh, 08dh, 066h, 0feh; 0x04a5
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x04b3

SEG25C  ENDS
        END
