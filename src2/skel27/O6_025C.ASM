; O6_025C.ASM - MAIN16.DLL ord-6 cell [0x025c,0x0498) (572 B of 7219; seg 6 gid 0x1028, fn [0x025c,0x02d5) + run [0x02d5,0x0317) + fn [0x0317,0x0438) + run [0x0438,0x0498)).
; Segment md5 dcdf50143ece252c80ca3a5d1d84e88d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 25: st2 x3, st2+add x2, st3 x14, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG06C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG06C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op6_0317$qnv@0x0317
; MINTS 004-recw3b (fn=1, data=0, record-demand asserted):
;   @Op6_025c$qnv@0x025c



        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op7_12dc$qnv:FAR
        EXTRN   @Op7_1334$qnv:FAR
        EXTRN   @Op6_1726$qnv:FAR
        EXTRN   @Op6_1739$qnv:FAR
        EXTRN   @Op6_1749$qnv:FAR
        EXTRN   @Op6_175f$qnv:FAR

SEG06C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG06C

        PUBLIC  @Op6_0317$qnv
        PUBLIC  @Op6_025c$qnv

@Op6_025c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x025c | st2@ (57,0x02b4) park @0x025d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0268 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 015h, 068h, 019h, 001h                        ; 0x026d
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0277 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 03ch, 0ffh; 0x027c
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x028a
        CALL   FAR PTR @Op7_12dc$qnv                                                         ; 0x028f st3@ (7,0x12dc) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0294 | st2@ (6,0x1a1f) park @0x029e
        DB 007h, 027h, 01ah, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 006h, 000h, 000h, 000h; 0x02a2
        DB 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 00ah, 000h, 000h, 000h, 000h, 0c4h; 0x02b0
        DB 05eh, 006h, 026h, 0c6h, 047h, 00eh, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh; 0x02be
        DB 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                             ; 0x02cc
        DD     FAR PTR @Op6_1726$qnv                                                        ; 0x02d5 st3@ (6,0x1726) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                       ; 0x02d9
        DD     FAR PTR @Op6_1739$qnv                                                        ; 0x02e3 st3@ (6,0x1739) EMITTED
        DB 08fh, 040h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x02e7
        DB 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x02f5
        DB 0ffh, 0ffh, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h; 0x0303 | st5@ (6,0x02d5) park @0x0305
        DB 005h, 000h, 0ffh, 0ffh, 0ffh, 0ffh                                               ; 0x0311
@Op6_0317$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh                             ; 0x0317 | st2@ (57,0x02b4) park @0x0318; st5@ (6,0x02e3) park @0x0315
        DB 0d8h, 0b8h, 026h, 000h                                                            ; 0x0320
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0324 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                        ; 0x0329 | st5@ (6,0x02f1) park @0x0331; st2@ (6,0x0000) park @0x032e
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0333 st3@ (55,0x0) EMITTED
        DB 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 00fh, 084h, 0e2h; 0x0338
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 027h; 0x0346 | st2@ (6,0x1a1f) park @0x034e
        DB 01ah, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 006h, 000h, 074h, 04dh, 0c4h, 05eh; 0x0354
        DB 006h, 066h, 026h, 08bh, 047h, 006h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah; 0x0362
        DB 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah                  ; 0x0370
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x037b st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x0380
        DB 046h, 0e4h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh; 0x038e
        DB 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e4h, 006h; 0x039c
        DB 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 00ah, 000h, 074h, 04dh; 0x03aa
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00ah, 066h, 089h, 046h, 0f6h, 066h, 083h; 0x03b8
        DB 07eh, 0f6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h      ; 0x03c6
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x03d3 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x03d8
        DB 046h, 0e4h, 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh; 0x03e6
        DB 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e4h, 016h; 0x03f4
        DB 000h, 0ebh, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0402
        CALL   FAR PTR @Op7_1334$qnv                                                         ; 0x040d st3@ (7,0x1334) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x0412
        DB 006h                                                                              ; 0x0420
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0421 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 046h, 0d8h, 036h, 0a3h, 014h, 000h, 05eh, 08dh, 066h, 0feh; 0x0426
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x0434
        DD     FAR PTR @Op6_1749$qnv                                                        ; 0x0438 st3@ (6,0x1749) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                       ; 0x043c
        DD     FAR PTR @Op6_1749$qnv                                                        ; 0x0446 st3@ (6,0x1749) EMITTED
        DB 087h, 020h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                       ; 0x044a
        DD     FAR PTR @Op6_175f$qnv                                                        ; 0x0454 st3@ (6,0x175f) EMITTED
        DB 087h, 020h, 0f2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0458
        DB 0d4h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0466
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h; 0x0474 | st5@ (6,0x0438) park @0x0476
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0482 | st5@ (6,0x0446) park @0x0486
        DB 026h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh                                   ; 0x0490 | st5@ (6,0x0454) park @0x0496

SEG06C  ENDS
        END
