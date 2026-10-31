; O32_025C.ASM - MAIN16.DLL ord-32 cell [0x025c,0x044d) (497 B of 7124; seg 32 gid 0x10f8, the 4-fn chain [0x025c..0x0427) (025c/02f0/03cc/03fd) + run [0x0427,0x044d)).
; Segment md5 82698bdc39420a84cf068d6ae0824ade. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 24: st2 x4, st2+add x2, st3 x17, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG32C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG32C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op32_025c$qnv@0x025c, @Op32_02f0$qnv@0x02f0


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op19_1518$qnv:FAR
        EXTRN   @Op19_1596$qnv:FAR
        EXTRN   @Op6_0602$qnv:FAR
        EXTRN   @Op6_06c4$qnv:FAR

SEG32C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG32C

        PUBLIC  @Op32_025c$qnv, @Op32_02f0$qnv

@Op32_025c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x025c | st2@ (57,0x2200) park @0x025d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0268 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 037h                              ; 0x026d
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0276 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 058h, 0ffh; 0x027b
        DB 076h, 008h, 0ffh, 076h, 006h                                                     ; 0x0289
        CALL   FAR PTR @Op19_1518$qnv                                                       ; 0x028e st3@ (19,0x1518) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0293 | st2@ (32,0x1988) park @0x029d
        DB 007h, 090h, 019h, 066h, 06ah, 005h, 08bh, 046h, 006h, 005h, 017h, 000h, 0ffh, 076h; 0x02a1
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 046h, 006h, 005h; 0x02af | st3@ (32,0x1aed) park @0x02b2
        DB 027h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h; 0x02bd | st3@ (33,0x028e) park @0x02c4
        DB 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 023h, 080h, 000h, 000h, 000h, 0c4h, 05eh; 0x02cb
        DB 006h, 026h, 0c7h, 047h, 015h, 000h, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh; 0x02d9
        DB 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                             ; 0x02e7
@Op32_02f0$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh                             ; 0x02f0 | st2@ (57,0x2200) park @0x02f1
        DB 0d8h, 0b8h, 004h, 000h                                                            ; 0x02f9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x02fd st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh; 0x0302
        DB 006h, 000h, 00fh, 084h, 0adh, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h; 0x0310 | st2@ (32,0x1988) park @0x031d
        DB 000h, 026h, 0c7h, 007h, 090h, 019h, 033h, 0ffh, 0ebh, 032h, 066h, 00fh, 0bfh, 0c7h; 0x031e
        DB 066h, 050h, 08bh, 046h, 006h, 005h, 017h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh; 0x032c | st3@ (32,0x1aab) park @0x0339
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h; 0x033a
        DB 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h; 0x0348
        DB 083h, 0c4h, 004h, 047h, 083h, 0ffh, 005h, 07ch, 0c9h, 08bh, 046h, 006h, 005h, 027h; 0x0356
        DB 000h, 0ffh, 076h, 008h, 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 027h, 026h, 0ffh; 0x0364
        DB 05fh, 004h, 083h, 0c4h, 004h, 06ah, 002h, 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh; 0x0372
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh; 0x0380 | st3@ (33,0x0039) park @0x0384
        DB 046h, 006h, 005h, 017h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h; 0x038e | st3@ (32,0x1a09) park @0x0398
        DB 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                 ; 0x039c
        CALL   FAR PTR @Op19_1596$qnv                                                       ; 0x03a7 st3@ (19,0x1596) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x03ac
        DB 006h                                                                             ; 0x03ba
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x03bb st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh; 0x03c0 | st2@ (57,0x2200) park @0x03cd
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h                  ; 0x03ce
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03d9 st3@ (1,0x4106) EMITTED
        DB 06ah, 004h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh                       ; 0x03de
        CALL   FAR PTR @Op6_0602$qnv                                                        ; 0x03e8 st3@ (6,0x602) EMITTED
        DB 083h, 0c4h, 006h, 089h, 046h, 0fch, 08bh, 046h, 0fch, 08dh, 066h, 0feh, 01fh, 05dh; 0x03ed
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h; 0x03fb | st2@ (57,0x2200) park @0x03fe
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0409 st3@ (1,0x4106) EMITTED
        DB 06ah, 004h, 0ffh, 076h, 006h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh     ; 0x040e
        CALL   FAR PTR @Op6_06c4$qnv                                                        ; 0x041b st3@ (6,0x6c4) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eah; 0x0420 | st3@ (8,0x1b7b) park @0x0427
        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0dah, 0ffh, 000h, 000h, 000h; 0x042e | st3@ (4,0x2908) park @0x0431
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0bch, 0ffh, 000h, 000h, 005h, 000h, 000h; 0x043c
        DB 000h, 0ffh, 0ffh                                                                 ; 0x044a | st5@ (32,0x0427) park @0x044b

SEG32C  ENDS
        END
