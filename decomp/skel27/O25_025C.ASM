; O25_025C.ASM - MAIN16.DLL ord-25 cell [0x025c,0x03cb) (367 B of 6788; seg 25 gid 0x10c0, fns [0x025c,0x02d8)/[0x02d8,0x0331)/[0x0331,0x03cb)).
; Segment md5 fcd1c562a6203fac8df0f62ab6f6d9ad. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 14: st2 x3, st2+add x3, st3 x8.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds).
; The segment carries ZERO alg3 WIN87EM sites (manifest census 0) and 0
; import record(s), ALL PARKED (USER names resolved from IMPORT.LIB IMPDEF):
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op25_0331$qnv@0x0331.
; The landed ord-24 consumer (T0575878.ASM, EMITTED far-call
; fixups at its 0x0666/0x07da) binds these through the EXT27A/
; EXT27AV inert scaffolds (EXT27A.ASM 344-349, EXT27AV.ASM
; 326-331) today - those scaffold rows retire when this cell
; set wires (the G2 re-bind; spelling exact, /ml
; case-sensitive).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG25C block in
; S27CUT-A.RSP directly after the wave-W2A block (after O41_140F.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG25C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2b, org run 20261023-2328, lane WaveW2b.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op25_02d8$qnv@0x02d8


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR

SEG25C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG25C

        PUBLIC  @Op25_0331$qnv
        PUBLIC  @Op25_02d8$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x025c | st2@ (57,0x1d6a) park @0x025d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0268 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 014h                              ; 0x026d
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0276 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 040h, 0ffh; 0x027b
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h; 0x0289 | st3@ (29,0x18d0) park @0x028f
        DB 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 036h, 01ah, 0c4h; 0x0297 | st2@ (25,0x1a2e) park @0x029d
        DB 05eh, 006h, 066h, 026h, 0c7h, 047h, 00ch, 0ffh, 0ffh, 0ffh, 0ffh, 0c4h, 05eh, 006h; 0x02a5
        DB 066h, 026h, 0c7h, 047h, 008h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h; 0x02b3
        DB 0c7h, 047h, 004h, 000h, 000h, 000h, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh; 0x02c1
        DB 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                             ; 0x02cf
@Op25_02d8$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h                                                     ; 0x02d8 | st2@ (57,0x1d6a) park @0x02d9
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                          ; 0x02dd
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x02e4 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x02e9
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x02f7 | st2@ (25,0x1a2e) park @0x0301
        DB 007h, 036h, 01ah, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh; 0x0305 | st3@ (29,0x191a) park @0x0311
        DB 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x0313
        DB 0ffh, 076h, 006h                                                                  ; 0x0321
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0324 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x0329
@Op25_0331$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0331 | st2@ (57,0x1d6a) park @0x0332
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x033d st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 01ch                              ; 0x0342
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x034b st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 05eh, 0ffh; 0x0350
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0f5h, 0feh, 083h, 0c4h, 004h, 0c4h, 05eh; 0x035e
        DB 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 02ah, 01ah, 0c4h, 05eh; 0x036c | st2@ (25,0x1a22) park @0x0371
        DB 006h, 026h, 0c7h, 047h, 010h, 001h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h; 0x037a
        DB 004h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 008h, 000h; 0x0388
        DB 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 018h, 000h, 000h, 000h; 0x0396
        DB 000h, 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 012h, 0c4h, 05eh, 006h; 0x03a4
        DB 066h, 08bh, 046h, 00ch, 066h, 026h, 089h, 047h, 014h, 066h, 036h, 0ffh, 006h, 010h; 0x03b2
        DB 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                  ; 0x03c0

SEG25C  ENDS
        END
