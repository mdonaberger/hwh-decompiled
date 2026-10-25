; O20_1445.ASM - MAIN16.DLL ord-20 cell [0x1445,0x158f) (330 B of 7893; seg 20 gid 0x1098, fn [0x1445,0x1573) + run [0x1573,0x158f)).
; Segment md5 2572cb20e4eecb9a41a88fbb48292181. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 12: st2 x2, st3 x8, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG20C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG20C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1445 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op6_0b7c$qnv:FAR

SEG20C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG20C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 036h, 000h      ; 0x1445 | st2@ (57,0x139e) park @0x1446
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1452 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1457 | st5@ (20,0x1417) park @0x145b; st2@ (20,0x0000) park @0x1458
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x145d st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0d4h, 006h, 000h, 01eh, 068h, 053h, 016h, 016h, 08dh, 046h, 0eeh, 050h; 0x1462
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1470 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 046h, 0eeh, 016h, 050h, 00eh, 0e8h, 095h, 0f2h, 083h, 0c4h; 0x1475
        DB 004h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x1483
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x148b st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 066h, 083h, 03eh, 048h, 04fh, 000h, 074h, 062h, 0ffh, 036h, 04ah; 0x1490
        DB 04fh, 0ffh, 036h, 048h, 04fh                                                      ; 0x149e
        CALL   FAR PTR @Op6_0b7c$qnv                                                         ; 0x14a3 st3@ (6,0xb7c) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0a1h, 048h, 04fh, 066h, 089h, 046h, 0eah, 066h, 083h, 07eh; 0x14a8
        DB 0eah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah            ; 0x14b6
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x14c2 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x14c7
        DB 046h, 0d4h, 016h, 000h, 06ah, 003h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 0c4h, 05eh; 0x14d5
        DB 0eah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d4h, 00eh; 0x14e3
        DB 000h, 0ebh, 000h, 066h, 0c7h, 006h, 048h, 04fh, 000h, 000h, 000h, 000h, 066h, 083h; 0x14f1
        DB 03eh, 050h, 04fh, 000h, 074h, 053h, 066h, 0a1h, 050h, 04fh, 066h, 089h, 046h, 0e6h; 0x14ff
        DB 066h, 083h, 07eh, 0e6h, 000h, 074h, 03bh, 06ah, 000h, 0ffh, 076h, 0e8h, 0ffh, 076h; 0x150d
        DB 0e6h                                                                              ; 0x151b
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x151c st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x1521
        DB 046h, 0d4h, 026h, 000h, 06ah, 003h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h, 0c4h, 05eh; 0x152f
        DB 0e6h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 014h, 083h, 0c4h, 006h, 0c7h, 046h, 0d4h; 0x153d
        DB 01eh, 000h, 0ebh, 000h, 066h, 0c7h, 006h, 050h, 04fh, 000h, 000h, 000h, 000h, 00eh; 0x154b
        DB 0e8h, 0d4h, 0f2h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 090h, 002h, 08bh, 046h; 0x1559
        DB 0c8h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh; 0x1567 | st3@ (4,0x2908) park @0x1573
        DB 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1575
        DB 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh            ; 0x1583 | st5@ (20,0x1573) park @0x158d

SEG20C  ENDS
        END
