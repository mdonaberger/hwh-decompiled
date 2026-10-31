; O52_025C.ASM - MAIN16.DLL ord-52 cell [0x025c,0x0466) (522 B of 6693; seg 52 gid 0x1198, the 6-fn chain [0x025c..0x040e) (025c/0325/037e/039f/03bf/03db) + run [0x040e,0x0466)).
; Segment md5 98cdf2aee0256818e57b678eceea9484. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 28: st2 x6, st2+add x2, st3 x17, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG52C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG52C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op52_025c$qnv@0x025c, @Op52_0325$qnv@0x0325


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op1_4862$qnv:FAR

        PUBLIC  @O52_025c$qnvlususll
        PUBLIC  @O52_0325$qnvus
SEG52C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG52C

        PUBLIC  @Op52_025c$qnv, @Op52_0325$qnv, _O52_025c, _O52_0325

@Op52_025c$qnv:
_O52_025c:
@O52_025c$qnvlususll:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h  ; 0x025c | 0x025c | st2@ (57,0x37fc) park @0x025d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0268 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 019h                              ; 0x026d
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0276 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 08bh; 0x027b
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x0289 | st3@ (29,0x18d0) park @0x0291
        DB 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 016h; 0x0297 | st2@ (52,0x040e) park @0x029f
        DB 004h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 015h, 0c4h; 0x02a5
        DB 05eh, 006h, 066h, 08bh, 046h, 012h, 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h; 0x02b3
        DB 066h, 08bh, 046h, 016h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 006h, 026h, 0c6h; 0x02c1
        DB 047h, 014h, 000h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00eh, 066h, 026h, 089h, 047h; 0x02cf
        DB 00ch, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 00ch, 000h, 074h, 020h, 0c4h, 05eh; 0x02dd
        DB 006h, 026h, 0ffh, 077h, 00eh, 026h, 0ffh, 077h, 00ch, 09ah, 0ffh, 0ffh, 000h, 000h; 0x02eb | st3@ (51,0x1dfe) park @0x02f5
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 012h, 026h, 089h, 047h, 010h; 0x02f9
        DB 0ebh, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 010h, 003h, 000h, 000h, 000h; 0x0307
        DB 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh; 0x0315
        DB 04dh, 0cbh                                                                       ; 0x0323
@Op52_0325$qnv:
_O52_0325:
@O52_0325$qnvus:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h  ; 0x0325 | 0x0325 | st2@ (57,0x37fc) park @0x0326
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0331 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0336
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0344 | st2@ (52,0x040e) park @0x034e
        DB 007h, 016h, 004h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh; 0x0352 | st3@ (29,0x191a) park @0x035e
        DB 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x0360
        DB 0ffh, 076h, 006h                                                                  ; 0x036e
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0371 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0376 | st2@ (57,0x37fc) park @0x037f
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x0384
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x038a st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 010h, 01fh, 05dh; 0x038f
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h; 0x039d | st2@ (57,0x37fc) park @0x03a0
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03ab st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 01fh, 05dh, 04dh; 0x03b0
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h      ; 0x03be | st2@ (57,0x37fc) park @0x03c0
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03cb st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08ah, 047h, 014h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh; 0x03d0 | st2@ (57,0x37fc) park @0x03dc
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                              ; 0x03de
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03e7 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00ah, 066h, 026h, 089h; 0x03ec
        DB 007h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 00eh, 066h, 026h; 0x03fa
; MINTS TQ1 (readout 026): @Op52_040e$qnv (additive home at the standing row start; zero image bytes)
; FMWave boot-33: home CORRECTED to the iso additive target 0x040e (the
; row-start placement rendered 0x0408, six low); label rides after the
; 6-byte row. Zero image bytes.
        PUBLIC  @Op52_040e$qnv
        DB 089h, 007h, 01fh, 05dh, 04dh, 0cbh ; 0x0408 | st3@ (35,0x226a) park @0x040e
@Op52_040e$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x040e (fm home)
        DD     FAR PTR @Op52_0325$qnv                                                       ; 0x0416 st3@ (52,0x325) EMITTED
        DD     FAR PTR @Op1_4862$qnv                                                        ; 0x041a st3@ (1,0x4862) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h; 0x041e | st3@ (4,0x2908) park @0x041e
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x042c | st3@ (4,0x294a) park @0x042c
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x043a | st3@ (4,0x294a) park @0x043a
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0448 | st5@ (52,0x041e) park @0x0454
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h; 0x0456 | st5@ (52,0x042c) park @0x045c
        DB 0ffh, 0ffh                                                                       ; 0x0464 | st5@ (52,0x043a) park @0x0464

SEG52C  ENDS
        END
