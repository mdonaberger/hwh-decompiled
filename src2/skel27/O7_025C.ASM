; O7_025C.ASM - MAIN16.DLL ord-7 cell [0x025c,0x03ae) (338 B of 6316; seg 7 gid 0x1030, the 4-fn chain [0x025c..0x03ae) (025c/0303/035c/0399)).
; Segment md5 481e9c5ec6e1e05b08a1bfacbe2032eb. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 14: st2 x4, st2+add x2, st3 x8; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG07C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG07C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=4, data=0, record-demand asserted):
;   @Op7_025c$qnv@0x025c, @Op7_0303$qnv@0x0303, @Op7_035c$qnv@0x035c
;   @Op7_0399$qnv@0x0399
; MINTS 092-mintall16 (fn=0, data=5; the 114-name carrier-vacate mint, iso-true):
;   @PoseInit7$qnvt1ususus@0x0 (iso-true 0007:025c)
;   @PoseInit7$qnvusususus@0x0 (iso-true 0007:025c)
;   @DynListDtor$qnvus@0xa7 (iso-true 0007:0303)
;   @PoseCleanup7$qnvus@0xa7 (iso-true 0007:0303)
;   @CachePut$qnvt1@0x100 (iso-true 0007:035c)


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR

SEG07C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG07C

        PUBLIC  @Op7_025c$qnv, @Op7_0303$qnv, @Op7_035c$qnv, @Op7_0399$qnv
        PUBLIC  @PoseInit7$qnvt1ususus
        PUBLIC  @PoseInit7$qnvusususus
        PUBLIC  @DynListDtor$qnvus
        PUBLIC  @PoseCleanup7$qnvus
        PUBLIC  @CachePut$qnvt1

        PUBLIC  _O7_025c                    ; T32MINT T2 re-home mint (readout 102): iso-true 7:0x025c = base 0x025c + idx 0x0 (cell base; iso demand records x11)
_O7_025c:
@Op7_025c$qnv:
@PoseInit7$qnvusususus:
@PoseInit7$qnvt1ususus:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x025c | st2@ (57,0x0392) park @0x025d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0268 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 016h                              ; 0x026d
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0276 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 06bh, 0ffh; 0x027b
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h; 0x0289 | st3@ (29,0x18d0) park @0x028f
        DB 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 062h, 008h, 0c4h; 0x0297 | st2@ (7,0x085a) park @0x029d
        DB 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h; 0x02a5
        DB 047h, 006h, 032h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 008h, 032h, 000h, 0c4h; 0x02b3
        DB 05eh, 006h, 08bh, 046h, 00ch, 026h, 089h, 047h, 00ah, 0c4h, 05eh, 006h, 08bh, 046h; 0x02c1
        DB 00eh, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 08bh, 046h, 010h, 026h, 089h, 047h; 0x02cf
        DB 00eh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 010h, 001h, 000h, 0c4h, 05eh, 006h, 066h; 0x02dd
        DB 026h, 0c7h, 047h, 012h, 000h, 000h, 000h, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h; 0x02eb
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                       ; 0x02f9
        PUBLIC  _O7_0303                    ; T32MINT T2 re-home mint (readout 102): iso-true 7:0x0303 = base 0x025c + idx 0xa7 (iso demand records x13)
_O7_0303:
@Op7_0303$qnv:
@PoseCleanup7$qnvus:
@DynListDtor$qnvus:
        DB 0b8h, 0ffh, 0ffh, 045h                                                           ; 0x0303 | st2@ (57,0x0392) park @0x0304
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x0307
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x030f st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0314
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0322 | st2@ (7,0x085a) park @0x032c
        DB 007h, 062h, 008h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh; 0x0330 | st3@ (29,0x191a) park @0x033c
        DB 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x033e
        DB 0ffh, 076h, 006h                                                                  ; 0x034c
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x034f st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x0354
@Op7_035c$qnv:
@CachePut$qnvt1:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x035c | st2@ (57,0x0392) park @0x035d
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x0362
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0368 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h; 0x036d
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 004h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh; 0x037b
        DB 0e0h, 003h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 010h, 01fh, 05dh; 0x0389
        DB 04dh, 0cbh                                                                       ; 0x0397
@Op7_0399$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0399 | st2@ (57,0x0392) park @0x039a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03a5 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x03aa

SEG07C  ENDS
        END
