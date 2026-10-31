; O34_025C.ASM - MAIN16.DLL ord-34 cell [0x025c,0x0491) (565 B of 7659; seg 34 gid 0x1108, fn [0x025c,0x0332) + fn [0x0356,0x043f) + fn [0x043f,0x0491) + run [0x0332,0x0356)).
; Segment md5 c0cfcdfd1814d7f22e10398efc2b0c8f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 18: st2 x4, st2+add x2, st3 x10, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG34C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG34C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.
; MINTS 004-st3-mint (fn=3, data=0, record-demand asserted):
;   @Op34_025c$qnv@0x025c, @Op34_0356$qnv@0x0356, @Op34_043f$qnv@0x043f


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op22_0a1c$qnv:FAR
        EXTRN   @Op22_0a80$qnv:FAR
        EXTRN   @Op2_1c54$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR

SEG34C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG34C

        PUBLIC  @Op34_025c$qnv, @Op34_0356$qnv, @Op34_043f$qnv

@Op34_025c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x025c | st2@ (57,0x2396) park @0x025d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0268 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 01eh                              ; 0x026d
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0276 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 098h; 0x027b
        DB 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h      ; 0x0289
        CALL   FAR PTR @Op22_0a1c$qnv                                                        ; 0x0296 st3@ (22,0xa1c) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x029b | st2@ (34,0x0bd9) park @0x02a5
        DB 007h, 0e1h, 00bh, 0c4h, 05eh, 006h, 08bh, 046h, 00eh, 026h, 089h, 047h, 00eh, 0c4h; 0x02a9
        DB 05eh, 006h, 08bh, 046h, 010h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 006h, 08bh, 046h; 0x02b7
        DB 012h, 026h, 089h, 047h, 012h, 0c4h, 05eh, 006h, 08bh, 046h, 014h, 026h, 089h, 047h; 0x02c5
        DB 014h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 016h, 00bh, 000h, 0c4h, 05eh, 006h, 066h; 0x02d3
        DB 026h, 0c7h, 047h, 008h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h; 0x02e1
        DB 00ch, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 018h, 000h, 0c4h, 05eh, 006h; 0x02ef
        DB 026h, 0c6h, 047h, 01dh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 019h, 000h; 0x02fd
        DB 000h, 000h, 000h, 080h, 07eh, 016h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x030b
        DB 006h, 090h, 00eh, 0e8h, 048h, 003h, 083h, 0c4h, 004h, 066h, 036h, 0ffh, 006h, 010h; 0x0319
        DB 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                  ; 0x0327
        DD     FAR PTR @Op2_1c54$qnv                                                         ; 0x0332 st3@ (2,0x1c54) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0336
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0344
        DB 0ffh, 0ffh, 0ffh, 0ffh                                                           ; 0x0352
@Op34_0356$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x0356 | st2@ (57,0x2396) park @0x0357; st5@ (34,0x0332) park @0x0354
        DB 0b8h, 022h, 000h                                                                  ; 0x0360 | st2@ (34,0x0000) park @0x036d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0363 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                        ; 0x0368 | st5@ (34,0x0340) park @0x0370; st2@ (34,0x0000) park @0x036d
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0372 st3@ (55,0x0) EMITTED
        DB 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 00fh, 084h, 0aah; 0x0377
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0e1h; 0x0385 | st2@ (34,0x0bd9) park @0x038d
        DB 00bh, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 018h, 000h, 074h, 06eh, 0c4h, 05eh, 006h; 0x0393
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh; 0x03a1
        DB 05fh, 008h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 019h, 000h; 0x03af
        DB 074h, 04dh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 019h, 066h, 089h, 046h, 0fah; 0x03bd
        DB 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h; 0x03cb
        DB 0fah                                                                              ; 0x03d9
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x03da st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x03df
        DB 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh; 0x03ed
        DB 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h; 0x03fb
        DB 000h, 0ebh, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0409
        CALL   FAR PTR @Op22_0a80$qnv                                                        ; 0x0414 st3@ (22,0xa80) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x0419
        DB 006h                                                                              ; 0x0427
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0428 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 05eh, 08dh, 066h, 0feh; 0x042d
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x043b
@Op34_043f$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x043f | st2@ (57,0x2396) park @0x0440
        DB 0b8h, 004h, 000h                                                                  ; 0x0449
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x044c st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh; 0x0451
        DB 078h, 001h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h, 00ch; 0x045f
        DB 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 0fah, 066h, 06ah, 000h, 0c4h, 05eh, 006h, 026h; 0x046d
        DB 0ffh, 077h, 00ch, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 080h, 001h, 083h, 0c4h; 0x047b
        DB 00eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x0489

SEG34C  ENDS
        END
