; O25_0BC8.ASM - MAIN16.DLL ord-25 cell [0x0bc8,0x0d11) (329 B of 6788; seg 25 gid 0x10c0, fns [0x0bc8,0x0c55)/[0x0c55,0x0ced) + run [0x0ced,0x0d11)).
; Segment md5 fcd1c562a6203fac8df0f62ab6f6d9ad. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 12: st2 x3, st2+add x1, st3 x6, st5 x2.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds).
; The segment carries ZERO alg3 WIN87EM sites (manifest census 0) and 0
; import record(s), ALL PARKED (USER names resolved from IMPORT.LIB IMPDEF):
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG25C block in
; S27CUT-A.RSP directly after the wave-W2A block (after O41_140F.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG25C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0bc8 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2b, org run 20261023-2328, lane WaveW2b.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op25_0c55$qnv@0x0c55


        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op25_183f$qnv:FAR

SEG25C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG25C

        PUBLIC  @Op25_0c55$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h, 000h      ; 0x0bc8 | st2@ (57,0x1d6a) park @0x0bc9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0bd5 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0bda | st5@ (25,0x0bb2) park @0x0bde; st2@ (25,0x0000) park @0x0bdb
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0be0 st3@ (55,0x0) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 010h, 001h, 000h, 0c4h, 05eh, 006h, 066h, 026h; 0x0be5
        DB 08bh, 047h, 018h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah; 0x0bf3
        DB 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah                                    ; 0x0c01
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x0c09 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x0c0e
        DB 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh; 0x0c1c
        DB 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h; 0x0c2a
        DB 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 018h, 000h, 000h, 000h; 0x0c38
        DB 000h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh; 0x0c46
        DB 0cbh                                                                             ; 0x0c54
@Op25_0c55$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0c55 | st2@ (57,0x1d6a) park @0x0c56
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0c61 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 022h                              ; 0x0c66
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0c6f st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 05ch, 0ffh; 0x0c74
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0d1h, 0f5h, 083h, 0c4h, 004h, 0c4h, 05eh; 0x0c82
        DB 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 01eh, 01ah, 0c4h, 05eh; 0x0c90 | st2@ (25,0x1a16) park @0x0c95
        DB 006h, 026h, 0c7h, 047h, 010h, 001h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h; 0x0c9e
        DB 016h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 01eh, 0ffh; 0x0cac
        DB 0ffh, 0ffh, 0ffh, 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 012h, 0c4h; 0x0cba
        DB 05eh, 006h, 08bh, 046h, 00ch, 026h, 089h, 047h, 014h, 0c4h, 05eh, 006h, 066h, 026h; 0x0cc8
        DB 0c7h, 047h, 01ah, 000h, 000h, 000h, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh; 0x0cd6
        DB 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                             ; 0x0ce4
        DD     FAR PTR @Op25_183f$qnv                                                       ; 0x0ced st3@ (25,0x183f) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0cf1
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0cff
        DB 000h, 000h, 0ffh, 0ffh                                                           ; 0x0d0d | st5@ (25,0x0ced) park @0x0d0f

SEG25C  ENDS
        END
