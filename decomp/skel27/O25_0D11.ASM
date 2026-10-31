; O25_0D11.ASM - MAIN16.DLL ord-25 cell [0x0d11,0x0ed7) (454 B of 6788; seg 25 gid 0x10c0, fns [0x0d11,0x0dd0)/[0x0dd0,0x0e7f)/[0x0e7f,0x0ed7)).
; Segment md5 fcd1c562a6203fac8df0f62ab6f6d9ad. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 14: st2 x4, st2+add x2, st3 x7, st5 x1.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds).
; The segment carries ZERO alg3 WIN87EM sites (manifest census 0) and 0
; import record(s), ALL PARKED (USER names resolved from IMPORT.LIB IMPDEF):
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG25C block in
; S27CUT-A.RSP directly after the wave-W2A block (after O41_140F.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG25C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0d11 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2b, org run 20261023-2328, lane WaveW2b.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op25_0dd0$qnv@0x0dd0, @Op25_0e7f$qnv@0x0e7f


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR

SEG25C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG25C

        PUBLIC  @Op25_0dd0$qnv, @Op25_0e7f$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h, 000h      ; 0x0d11 | st2@ (57,0x1d6a) park @0x0d12
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d1e st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0d23 | st5@ (25,0x0cfb) park @0x0d27; st2@ (25,0x0000) park @0x0d24
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0d29 st3@ (55,0x0) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 016h, 026h, 080h, 07fh, 014h, 000h, 074h, 024h; 0x0d2e
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 018h, 026h; 0x0d3c
        DB 0ffh, 077h, 016h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 016h, 026h, 0c4h, 01fh, 026h; 0x0d4a
        DB 0ffh, 05fh, 010h, 083h, 0c4h, 008h, 0ebh, 009h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h; 0x0d58
        DB 010h, 001h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 016h, 066h, 089h, 046h; 0x0d66
        DB 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh; 0x0d74
        DB 076h, 0fah                                                                        ; 0x0d82
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x0d84 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x0d89
        DB 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh; 0x0d97
        DB 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h; 0x0da5
        DB 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 016h, 000h, 000h, 000h; 0x0db3
        DB 000h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh; 0x0dc1
        DB 0cbh                                                                             ; 0x0dcf
@Op25_0dd0$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h     ; 0x0dd0 | st2@ (57,0x1d6a) park @0x0dd1
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ddd st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00eh, 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 022h      ; 0x0de2
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0def st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 06ah, 0ffh; 0x0df4
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 051h, 0f4h, 083h, 0c4h, 004h, 0c4h, 05eh; 0x0e02
        DB 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 01eh, 01ah, 0c4h, 05eh; 0x0e10 | st2@ (25,0x1a16) park @0x0e15
        DB 006h, 026h, 0c7h, 047h, 010h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah; 0x0e1e
        DB 066h, 026h, 089h, 047h, 016h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 01eh, 0ffh; 0x0e2c
        DB 0ffh, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 089h, 077h, 012h, 0c4h, 05eh, 006h, 08bh; 0x0e3a
        DB 046h, 010h, 026h, 089h, 047h, 014h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 01ah; 0x0e48
        DB 000h, 000h, 000h, 000h, 089h, 076h, 0fch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 016h; 0x0e56
        DB 08bh, 046h, 0fch, 026h, 089h, 047h, 015h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh; 0x0e64
        DB 056h, 008h, 08bh, 046h, 006h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh     ; 0x0e72
@Op25_0e7f$qnv:
        DB 0b8h                                                                             ; 0x0e7f
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x0e80 | st2@ (57,0x1d6a) park @0x0e80
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0e8b st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0e90
        DB 000h, 074h, 031h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0e9e | st2@ (25,0x1a16) park @0x0ea8
        DB 007h, 01eh, 01ah, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 01dh; 0x0eac
        DB 0f4h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh; 0x0eba
        DB 076h, 006h                                                                        ; 0x0ec8
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0eca st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x0ecf

SEG25C  ENDS
        END
