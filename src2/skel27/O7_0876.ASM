; O7_0876.ASM - MAIN16.DLL ord-7 cell [0x0876,0x0a23) (429 B of 6316; seg 7 gid 0x1030, the 9-fn chain [0x0876..0x0a23) (0876/08cf/08f2/0913/0977/099a/09bb/09dc/09ff)).
; Segment md5 481e9c5ec6e1e05b08a1bfacbe2032eb. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 31: st2 x9, st2+add x2, st3 x20; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG07C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG07C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0876 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=8, data=0, record-demand asserted):
;   @Op7_0876$qnv@0x0876, @Op7_08cf$qnv@0x08cf, @Op7_08f2$qnv@0x08f2
;   @Op7_0977$qnv@0x0977, @Op7_099a$qnv@0x099a, @Op7_09bb$qnv@0x09bb
;   @Op7_09dc$qnv@0x09dc, @Op7_09ff$qnv@0x09ff


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op29_1963$qnv:FAR

SEG07C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG07C

        PUBLIC  @Op7_0876$qnv, @Op7_08cf$qnv, @Op7_08f2$qnv, @Op7_0977$qnv
        PUBLIC  @Op7_099a$qnv, @Op7_09bb$qnv, @Op7_09dc$qnv, @Op7_09ff$qnv

@Op7_0876$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0876 | st2@ (57,0x0392) park @0x0877
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0882 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0887
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0895 | st2@ (7,0x0a23) park @0x089f
        DB 007h, 02bh, 00ah, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh; 0x08a3 | st3@ (29,0x191a) park @0x08af
        DB 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x08b1
        DB 0ffh, 076h, 006h                                                                  ; 0x08bf
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x08c2 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x08c7
@Op7_08cf$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x08cf | st2@ (57,0x0392) park @0x08d0
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x08d5
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x08db st3@ (1,0x4106) EMITTED
        DB 01eh, 068h, 092h, 003h                                                            ; 0x08e0
        CALL   FAR PTR @Op29_1963$qnv                                                        ; 0x08e4 st3@ (29,0x1963) EMITTED
        DB 083h, 0c4h, 004h, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh                             ; 0x08e9
@Op7_08f2$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h                                                     ; 0x08f2 | st2@ (57,0x0392) park @0x08f3
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                          ; 0x08f7
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x08fe st3@ (1,0x4106) EMITTED
        DB 01eh, 068h, 0bfh, 003h                                                            ; 0x0903
        CALL   FAR PTR @Op29_1963$qnv                                                        ; 0x0907 st3@ (29,0x1963) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x090c | st2@ (57,0x0392) park @0x0914
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x091a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x091f st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 008h                              ; 0x0924
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x092d st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 028h, 0ffh; 0x0932
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h; 0x0940 | st3@ (29,0x18d0) park @0x0946
        DB 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 02bh, 00ah, 0c4h; 0x094e | st2@ (7,0x0a23) park @0x0954
        DB 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 004h, 066h, 036h, 0ffh; 0x095c
        DB 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh     ; 0x096a
@Op7_0977$qnv:
        DB 0b8h                                                                             ; 0x0977
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x0978 | st2@ (57,0x0392) park @0x0978
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0983 st3@ (1,0x4106) EMITTED
        DB 01eh, 068h, 0f1h, 003h                                                            ; 0x0988
        CALL   FAR PTR @Op29_1963$qnv                                                        ; 0x098c st3@ (29,0x1963) EMITTED
        DB 083h, 0c4h, 004h, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh                             ; 0x0991
@Op7_099a$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h                                                     ; 0x099a | st2@ (57,0x0392) park @0x099b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                          ; 0x099f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x09a6 st3@ (1,0x4106) EMITTED
        DB 01eh, 068h, 022h, 004h                                                            ; 0x09ab
        CALL   FAR PTR @Op29_1963$qnv                                                        ; 0x09af st3@ (29,0x1963) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x09b4
@Op7_09bb$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                         ; 0x09bb | st2@ (57,0x0392) park @0x09bc
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x09c2
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x09c7 st3@ (1,0x4106) EMITTED
        DB 01eh, 068h, 052h, 004h                                                            ; 0x09cc
        CALL   FAR PTR @Op29_1963$qnv                                                        ; 0x09d0 st3@ (29,0x1963) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x09d5
@Op7_09dc$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                         ; 0x09dc | st2@ (57,0x0392) park @0x09dd
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x09e3
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x09e8 st3@ (1,0x4106) EMITTED
        DB 01eh, 068h, 087h, 004h                                                            ; 0x09ed
        CALL   FAR PTR @Op29_1963$qnv                                                        ; 0x09f1 st3@ (29,0x1963) EMITTED
        DB 083h, 0c4h, 004h, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh                             ; 0x09f6
@Op7_09ff$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h                                                     ; 0x09ff | st2@ (57,0x0392) park @0x0a00
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                          ; 0x0a04
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a0b st3@ (1,0x4106) EMITTED
        DB 01eh, 068h, 0b3h, 004h                                                            ; 0x0a10
        CALL   FAR PTR @Op29_1963$qnv                                                        ; 0x0a14 st3@ (29,0x1963) EMITTED
        DB 083h, 0c4h, 004h, 0b8h, 0ffh, 0ffh, 01fh, 05dh, 04dh, 0cbh                        ; 0x0a19

SEG07C  ENDS
        END
