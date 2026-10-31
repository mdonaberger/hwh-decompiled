; O33_1B5D.ASM - MAIN16.DLL ord-33 cell [0x1b5d,0x1d48) (491 B of 7496; seg 33 gid 0x1100, the 4-fn chain [0x1b5d..0x1d38) (1b5d/1bf2/1c24/1ca0) + the 16-B tail run [0x1d38,0x1d48)).
; Segment md5 70c9bfd28c5d425107145d9e2e3cddb5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 17: st2 x4, st2+add x1, st3 x12; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG33C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's SEG33C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1b5d ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.
; MINTS 002-s2bconv (fn=0, data=1, record-demand asserted; probe s2b boot-3 EMITTABLE):
;   @Op33_1d38$qnv@0x1d38

        .286

        EXTRN   @Op1_0fb0$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op29_1a6d$qnv:FAR
        EXTRN   @Op33_136b$qnv:FAR
        EXTRN   @Op33_13c4$qnv:FAR
        EXTRN   @Op51_0000$qnv:FAR

SEG33C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG33C

        PUBLIC  @Op33_1d38$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x1b5d | st2@ (57,0x22bc) park @0x1b5e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1b69 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 010h, 066h, 003h, 046h, 00ah, 0c4h, 05eh; 0x1b6e
        DB 006h, 026h, 0c4h, 05fh, 008h, 066h, 026h, 03bh, 047h, 004h, 077h, 05ah, 0c4h, 05eh; 0x1b7c
        DB 006h, 066h, 026h, 08bh, 047h, 010h, 066h, 003h, 046h, 00ah, 066h, 083h, 0f8h, 000h; 0x1b8a
        DB 076h, 048h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 001h, 047h, 010h; 0x1b98
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 010h, 0c4h, 05eh, 006h, 066h, 026h, 03bh; 0x1ba6
        DB 047h, 00ch, 073h, 010h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh; 0x1bb4
        DB 006h, 066h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 010h; 0x1bc2
        DB 0c4h, 05eh, 006h, 066h, 026h, 02bh, 047h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 089h; 0x1bd0
        DB 047h, 004h, 0ebh, 00ch, 01eh, 068h, 05dh, 023h                                    ; 0x1bde
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x1be6 st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x1beb | st2@ (57,0x22bc) park @0x1bf3
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x1bf9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1bfe st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00ch, 066h, 003h, 046h, 00ah, 0c4h, 05eh; 0x1c03
        DB 006h, 066h, 026h, 03bh, 047h, 010h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h; 0x1c11
        DB 0c0h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x1c1f | st2@ (57,0x22bc) park @0x1c25
        DB 0d8h, 0b8h, 004h, 000h                                                            ; 0x1c2d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1c31 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h, 040h, 050h                              ; 0x1c36
        CALL   FAR PTR @Op1_4080$qnv                                                         ; 0x1c3f st3@ (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 0ffh; 0x1c44
        DB 077h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 08bh, 047h, 008h, 053h; 0x1c52
        DB 006h, 0c4h, 05eh, 006h, 026h, 003h, 047h, 00ch, 007h, 05bh, 026h, 0ffh, 077h, 00ah; 0x1c60
        DB 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah                                          ; 0x1c6e
        CALL   FAR PTR @Op1_0fb0$qnv                                                         ; 0x1c75 st3@ (1,0xfb0) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 006h, 0c4h, 046h, 0fah, 08ch, 0c2h, 007h, 026h; 0x1c7a
        DB 003h, 047h, 004h, 08bh, 0d8h, 08eh, 0c2h, 026h, 0c6h, 007h, 000h, 08bh, 056h, 0fch; 0x1c88
        DB 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x1c96 | st2@ (57,0x22bc) park @0x1ca1
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x1ca4
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1cac st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 014h                              ; 0x1cb1
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x1cba st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 05ch, 0ffh; 0x1cbf
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x1ccd
        CALL   FAR PTR @Op51_0000$qnv                                                        ; 0x1cd2 st3@ (51,0x0) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x1cd7 | st2@ (33,0x1d38) park @0x1ce1
        DB 007h, 040h, 01dh, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h; 0x1ce5
        DB 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 008h, 0c4h; 0x1cf3
        DB 05eh, 006h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h; 0x1d01
        DB 00ch, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 00ah, 066h, 026h; 0x1d0f
        DB 08bh, 047h, 010h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 010h, 066h, 036h, 0ffh; 0x1d1d
        DB 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh      ; 0x1d2b
@Op33_1d38$qnv:
        DB 0ffh                                                                              ; 0x1d38 | st3@ (8,0x1b7b) park @0x1d38
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                                          ; 0x1d39
        DD     FAR PTR @Op33_136b$qnv                                                        ; 0x1d40 st3@ (33,0x136b) EMITTED
        DD     FAR PTR @Op33_13c4$qnv                                                        ; 0x1d44 st3@ (33,0x13c4) EMITTED

SEG33C  ENDS
        END
