; O21_1204.ASM - MAIN16.DLL ord-21 cell [0x1204,0x1479) (629 B of 7044; seg 21 gid 0x10a0, the 4-fn chain [0x1204..0x1479) (1204/12ee/13f0/1451)).
; Segment md5 7d2b556a3c592d1a538cb05751481ec6. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 28: st2 x5, st2+add x2, st3 x19, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG21C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG21C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1204 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.
; MINTS 004-recw3b (fn=4, data=0, record-demand asserted):
;   @Op21_1204$qnv@0x1204, @Op21_12ee$qnv@0x12ee, @Op21_13f0$qnv@0x13f0
;   @Op21_1451$qnv@0x1451


        .286

        EXTRN   @Op12_0b27$qnv:FAR
        EXTRN   @Op12_0b95$qnv:FAR
        EXTRN   @Op12_1236$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op37_15dc$qnv:FAR
        EXTRN   @Op37_165f$qnv:FAR
        EXTRN   @Op54_0f2e$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   @Op8_1bbf$qnv:FAR
        EXTRN   @Op8_1bf3$qnv:FAR
        EXTRN   _sprintf:FAR

SEG21C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG21C

        PUBLIC  @Op21_1204$qnv, @Op21_12ee$qnv, @Op21_13f0$qnv, @Op21_1451$qnv

@Op21_1204$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 0b2h, 000h      ; 0x1204 | st2@ (57,0x1ace) park @0x1205
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1211 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1216 | st5@ (21,0x11e6) park @0x121a; st2@ (21,0x0c40) park @0x1217
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x121c st3@ (55,0x0) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 08ah, 047h, 048h, 0b4h, 000h, 050h, 0c4h, 05eh, 00ah, 026h; 0x1221
        DB 0c4h, 05fh, 044h, 026h, 0ffh, 077h, 015h, 06ah, 010h, 01eh, 068h, 0e7h, 01ah, 016h; 0x122f
        DB 08dh, 086h, 04ch, 0ffh, 050h                                                      ; 0x123d
        CALL   FAR PTR _sprintf                                                              ; 0x1242 st3@ (1,0x2bdf) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 046h, 0ceh, 083h, 07eh, 0ceh, 0ffh, 075h, 032h, 066h, 06ah; 0x1247
        DB 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h                                          ; 0x1255
        PUSH   SEG @Op8_1bf3$qnv                                                             ; 0x125c st2@ (8,0x1bf3) EMITTED
        DB 068h, 0ffh, 0ffh, 066h                                                            ; 0x125f | st5@ (8,0x1bf3) park @0x1260
        DB 06ah, 000h, 016h, 08dh, 046h, 0cch, 050h                                          ; 0x1263
        CALL   FAR PTR @Op54_0f2e$qnv                                                        ; 0x126a st3@ (54,0xf2e) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 046h, 0cch, 016h, 050h                                    ; 0x126f
        PUSH   SEG @Op8_1bbf$qnv                                                             ; 0x1277 st2@ (8,0x1bbf) EMITTED
        DB 068h, 0bfh, 01bh                                                                  ; 0x127a
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x127d st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 0c7h, 046h, 0dch, 006h, 000h, 016h, 08dh, 086h, 04ch, 0ffh, 050h; 0x1282
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x1290
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1295 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh; 0x129a
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x12a8
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x12ad st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x12b2
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x12c0
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x12c9 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x12ce
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x12dc
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x12ea
@Op21_12ee$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h      ; 0x12ee | st2@ (57,0x1ace) park @0x12ef
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x12fb st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 048h, 000h, 074h, 025h, 0c4h, 05eh, 006h, 066h; 0x1300
        DB 026h, 08bh, 047h, 044h, 066h, 089h, 046h, 0f6h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h; 0x130e
        DB 0c4h, 01eh, 04ch, 04fh, 026h, 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch            ; 0x131c
        CALL   FAR PTR @Op37_15dc$qnv                                                        ; 0x1328 st3@ (37,0x15dc) EMITTED
        DB 0ebh, 023h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 044h, 066h, 089h, 046h, 0f2h; 0x132d
        DB 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0c4h, 01eh, 04ch, 04fh, 026h, 0ffh, 077h, 01eh; 0x133b
        DB 026h, 0ffh, 077h, 01ch                                                            ; 0x1349
        CALL   FAR PTR @Op37_165f$qnv                                                        ; 0x134d st3@ (37,0x165f) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 089h; 0x1352
        DB 046h, 0fah, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 044h, 066h, 026h, 08bh, 047h, 039h; 0x1360
        DB 066h, 089h, 046h, 0eeh, 08bh, 046h, 0eeh, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 026h; 0x136e
        DB 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h                                          ; 0x137c
        CALL   FAR PTR @Op12_0b95$qnv                                                        ; 0x1383 st3@ (12,0xb95) EMITTED
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 075h, 008h, 066h, 08bh, 046h, 0eeh, 066h, 089h, 046h; 0x1388
        DB 0fah, 016h, 08dh, 046h, 0fah, 050h, 016h, 08dh, 046h, 0eeh, 050h, 0c4h, 05eh, 006h; 0x1396
        DB 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h; 0x13a4
        DB 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 06ah, 000h, 0c4h, 05eh; 0x13b2 | st3@ (44,0x2bba) park @0x13b5
        DB 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h                              ; 0x13c0
        CALL   FAR PTR @Op12_1236$qnv                                                        ; 0x13c9 st3@ (12,0x1236) EMITTED
        DB 083h, 0c4h, 006h, 016h, 08dh, 046h, 0fah, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h; 0x13ce
        DB 046h, 026h, 0ffh, 077h, 044h                                                      ; 0x13dc
        CALL   FAR PTR @Op12_0b27$qnv                                                        ; 0x13e1 st3@ (12,0xb27) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                        ; 0x13e6
@Op21_13f0$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h      ; 0x13f0 | st2@ (57,0x1ace) park @0x13f1
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x13fd st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 048h, 000h, 074h, 007h, 0c7h, 046h, 0fch, 019h; 0x1402
        DB 0fch, 0ebh, 005h, 0c7h, 046h, 0fch, 0e7h, 003h, 0c7h, 046h, 0fah, 019h, 0fch, 06ah; 0x1410
        DB 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h            ; 0x141e
        CALL   FAR PTR @Op12_1236$qnv                                                        ; 0x142a st3@ (12,0x1236) EMITTED
        DB 083h, 0c4h, 006h, 016h, 08dh, 046h, 0fah, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h; 0x142f
        DB 046h, 026h, 0ffh, 077h, 044h                                                      ; 0x143d
        CALL   FAR PTR @Op12_0b27$qnv                                                        ; 0x1442 st3@ (12,0xb27) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                        ; 0x1447
@Op21_1451$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x1451 | st2@ (57,0x1ace) park @0x1452
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x145d st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh; 0x1462
        DB 05fh, 03ch, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh                              ; 0x1470

SEG21C  ENDS
        END
