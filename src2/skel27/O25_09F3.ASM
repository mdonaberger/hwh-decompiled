; O25_09F3.ASM - MAIN16.DLL ord-25 cell [0x09f3,0x0bc8) (469 B of 6788; seg 25 gid 0x10c0, run [0x09f3,0x0bc8)).
; Segment md5 fcd1c562a6203fac8df0f62ab6f6d9ad. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 7: st3 x6, st5 x1.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds).
; The segment carries ZERO alg3 WIN87EM sites (manifest census 0) and 0
; import record(s), ALL PARKED (USER names resolved from IMPORT.LIB IMPDEF):
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG25C block in
; S27CUT-A.RSP directly after the wave-W2A block (after O41_140F.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG25C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x09f3 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2b, org run 20261023-2328, lane WaveW2b.
; MINTS 004-st3-mint (fn=0, data=1, record-demand asserted):
;   @Op25_0a97$qnv@0x0a97


        .286

        EXTRN   @Op29_1a6d$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op25_177a$qnv:FAR
        EXTRN   @Op46_0b5c$qnv:FAR
        EXTRN   @Op55_1921$qnv:FAR
        EXTRN   @Op55_20b2$qnv:FAR

SEG25C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG25C

        PUBLIC  @Op25_0a97$qnv

        DB 074h, 021h, 0c7h, 046h, 0b4h, 0beh, 000h, 0ffh, 076h, 0cch, 0ffh, 076h, 0cah     ; 0x09f3
        CALL   FAR PTR @Op46_0b5c$qnv                                                       ; 0x0a00 st3@ (46,0xb5c) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 007h, 0c7h, 046h, 0b4h, 0b6h; 0x0a05
        DB 000h, 0ebh, 000h, 08bh, 056h, 0cch, 08bh, 046h, 0cah, 0c4h, 05eh, 006h, 026h, 089h; 0x0a13
        DB 057h, 01ah, 026h, 089h, 047h, 018h, 0ebh, 01ah, 01eh, 068h, 06ah, 01dh           ; 0x0a21
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x0a2d st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 018h, 000h, 000h, 000h; 0x0a32
        DB 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 018h, 000h, 00fh, 084h; 0x0a40
        DB 0f0h, 000h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 010h, 001h, 00fh, 085h, 0adh, 000h; 0x0a4e
        DB 0c7h, 046h, 0b4h, 0c6h, 000h, 08ah, 046h, 00ah, 050h, 0c4h, 05eh, 006h, 066h, 026h; 0x0a5c
        DB 0ffh, 077h, 014h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 012h, 0c4h, 05eh, 006h, 026h; 0x0a6a
        DB 0ffh, 077h, 01ah, 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 018h; 0x0a78
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 00ch, 0c7h, 046h, 0b4h, 000h; 0x0a86
        DB 000h, 0ebh, 070h                                                                 ; 0x0a94
@Op25_0a97$qnv:
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 018h, 066h, 089h, 046h                 ; 0x0a97
        DB 0c6h, 066h, 083h, 07eh, 0c6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0c8h, 0ffh; 0x0aa2
        DB 076h, 0c6h                                                                        ; 0x0ab0
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x0ab2 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x0ab7
        DB 046h, 0b4h, 0dah, 000h, 06ah, 003h, 0ffh, 076h, 0c8h, 0ffh, 076h, 0c6h, 0c4h, 05eh; 0x0ac5
        DB 0c6h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0b4h, 0d2h; 0x0ad3
        DB 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 018h, 000h, 000h, 000h; 0x0ae1
        DB 000h, 066h, 06ah, 000h, 06ah, 000h                                               ; 0x0aef
        CALL   FAR PTR @Op55_1921$qnv                                                       ; 0x0af5 st3@ (55,0x1921) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0b4h, 0ceh, 000h                                   ; 0x0afa
        CALL   FAR PTR @Op55_20b2$qnv                                                       ; 0x0b02 st3@ (55,0x20b2) EMITTED
        DB 0ebh, 02eh, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 010h, 002h, 075h, 024h, 0c4h, 05eh; 0x0b07
        DB 006h, 066h, 026h, 0ffh, 077h, 00ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01ah, 026h; 0x0b15
        DB 0ffh, 077h, 018h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 018h, 026h, 0c4h, 01fh, 026h; 0x0b23
        DB 0ffh, 05fh, 008h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 010h, 000h; 0x0b31
        DB 000h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 01ah, 026h, 08bh, 047h, 018h, 08bh, 05eh; 0x0b3f
        DB 0a8h, 036h, 089h, 01eh, 014h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh; 0x0b4d
        DB 0cbh, 056h, 04fh, 058h, 020h, 073h, 06eh, 064h, 020h, 04dh, 04fh, 04fh, 044h, 052h; 0x0b5b
        DB 04fh, 04ch, 045h, 053h, 043h, 04eh, 045h, 050h, 04fh, 053h, 045h, 073h, 06eh, 064h; 0x0b69
        DB 046h, 041h, 043h, 054h, 04eh, 045h, 058h, 050h, 052h, 041h, 043h, 054h, 052h, 041h; 0x0b77
        DB 04dh, 042h, 054h, 048h, 042h, 042h, 059h, 0bdh, 008h, 0e1h, 009h, 02bh, 008h, 007h; 0x0b85
        DB 007h, 050h, 009h, 0e2h, 007h, 099h, 009h, 099h, 007h, 074h, 008h, 0beh, 006h, 007h; 0x0b93
        DB 009h, 050h, 007h                                                                 ; 0x0ba1
        DD     FAR PTR @Op25_177a$qnv                                                       ; 0x0ba4 st3@ (25,0x177a) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0ba8
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0bb6
        DB 000h, 000h, 0ffh, 0ffh                                                           ; 0x0bc4 | st5@ (25,0x0ba4) park @0x0bc6

SEG25C  ENDS
        END
