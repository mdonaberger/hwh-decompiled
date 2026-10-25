; O20_12C9.ASM - MAIN16.DLL ord-20 cell [0x12c9,0x1445) (380 B of 7893; seg 20 gid 0x1098, fn [0x12c9,0x13ed) + run [0x13ed,0x1445)).
; Segment md5 2572cb20e4eecb9a41a88fbb48292181. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 17: st2 x2, st3 x11, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG20C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG20C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x12c9 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.
; MINTS 004-recw3b (fn=0, data=7, record-demand asserted):
;   @Op20_133a$qnv@0x133a, @Op20_134e$qnv@0x134e, @Op20_1360$qnv@0x1360
;   @Op20_1372$qnv@0x1372, @Op20_1384$qnv@0x1384, @Op20_13a8$qnv@0x13a8
;   @Op20_13ba$qnv@0x13ba


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op20_1c45$qnv:FAR
        EXTRN   @Op20_1c5a$qnv:FAR
        EXTRN   @Op29_1a6d$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_1921$qnv:FAR
        EXTRN   @Op55_20b2$qnv:FAR

SEG20C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG20C

        PUBLIC  @Op20_133a$qnv, @Op20_134e$qnv, @Op20_1360$qnv, @Op20_1372$qnv
        PUBLIC  @Op20_1384$qnv, @Op20_13a8$qnv, @Op20_13ba$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 032h, 000h      ; 0x12c9 | st2@ (57,0x139e) park @0x12ca
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x12d6 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                    ; 0x12db | st5@ (20,0x12af) park @0x12e1; st2@ (20,0x0000) park @0x12de
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x12e3 st3@ (55,0x0) EMITTED
        DB 066h, 083h, 07eh, 00ah, 001h, 07eh, 031h, 0c7h, 046h, 0d8h, 006h, 000h, 01eh, 068h; 0x12e8
        DB 0bfh, 015h, 016h, 08dh, 046h, 0eah, 050h                                          ; 0x12f6
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x12fd st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0eah, 050h, 00eh, 0e8h, 008h, 0f4h, 083h, 0c4h; 0x1302
        DB 004h, 06ah, 002h, 016h, 08dh, 046h, 0eah, 050h                                    ; 0x1310
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1318 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0d8h, 00eh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x131d
        DB 00eh, 0e8h, 015h, 0fah, 083h, 0c4h, 004h, 0c7h, 046h, 0d8h, 000h, 000h, 0e9h, 0a3h; 0x132b
        DB 000h                                                                              ; 0x1339
@Op20_133a$qnv:
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 090h, 00eh, 0e8h, 000h, 001h, 083h, 0c4h      ; 0x133a
        DB 004h, 0e9h, 088h, 000h, 0e9h, 085h, 000h                                          ; 0x1347
@Op20_134e$qnv:
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 090h                                          ; 0x134e
        DB 00eh, 0e8h, 036h, 002h, 083h, 0c4h, 004h, 0ebh, 075h, 0ebh, 073h                  ; 0x1355
@Op20_1360$qnv:
        DB 0ffh, 076h, 0fch                                                                  ; 0x1360
        DB 0ffh, 076h, 0fah, 090h, 00eh, 0e8h, 001h, 003h, 083h, 0c4h, 004h, 0ebh, 063h, 0ebh ; 0x1363
        DB 061h                                                                              ; 0x1371
@Op20_1372$qnv:
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 090h, 00eh, 0e8h, 087h, 004h, 083h, 0c4h      ; 0x1372
        DB 004h, 0ebh, 051h, 0ebh, 04fh                                                      ; 0x137f
@Op20_1384$qnv:
        DB 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 001h, 01eh, 068h, 0f3h, 015h, 0c4h, 01eh, 00ch; 0x1384
        DB 04fh, 026h, 0ffh, 09fh, 04ch, 005h, 083h, 0c4h, 006h, 066h, 06ah, 000h, 06ah, 000h; 0x1392
        CALL   FAR PTR @Op55_1921$qnv                                                        ; 0x13a0 st3@ (55,0x1921) EMITTED
        DB 083h, 0c4h, 006h                                                                  ; 0x13a5
@Op20_13a8$qnv:
        DB 0ffh                                                                              ; 0x13a8
        DB 076h, 0fch, 0ffh, 076h, 0fah, 090h, 00eh, 0e8h, 05fh, 007h, 083h, 0c4h, 004h, 0ebh ; 0x13a9
        DB 01bh, 0ebh, 019h                                                                  ; 0x13b7
@Op20_13ba$qnv:
        DB 01eh, 068h, 025h, 016h                                                            ; 0x13ba
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x13be st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 066h, 06ah, 000h, 06ah, 000h                                    ; 0x13c3
        CALL   FAR PTR @Op55_1921$qnv                                                        ; 0x13cb st3@ (55,0x1921) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0d8h, 016h, 000h                                    ; 0x13d0
        CALL   FAR PTR @Op55_20b2$qnv                                                        ; 0x13d8 st3@ (55,0x20b2) EMITTED
        DB 08bh, 046h, 0cch, 036h, 0a3h, 014h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh; 0x13dd
        DB 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h; 0x13eb | st3@ (4,0x2908) park @0x13ed
        DB 000h, 000h                                                                        ; 0x13f9
        DD     FAR PTR @Op20_1c45$qnv                                                        ; 0x13fb st3@ (20,0x1c45) EMITTED
        DB 08fh, 040h, 0eah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x13ff
        DD     FAR PTR @Op20_1c5a$qnv                                                        ; 0x1409 st3@ (20,0x1c5a) EMITTED
        DB 08fh, 040h, 0e6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x140d
        DB 0c8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h; 0x141b | st5@ (20,0x13ed) park @0x1423
        DB 000h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x1429 | st5@ (20,0x13fb) park @0x1433
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 01eh, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x1437 | st5@ (20,0x1409) park @0x1443

SEG20C  ENDS
        END
