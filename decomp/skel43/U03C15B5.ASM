; U03C15B5.ASM - UNLOCK.EXE ord-37 cell [0x103c,0x15b5) (1401 B of 8140; seg 37 gid 0x1120, census band).
; NEAR TWIN (re-measured this round, the exe_twin.py law): equal len 8,140; fixup tables IDENTICAL (162/162); data differs at 188 B in 43 clusters of the per-binary DGROUP-immediate class (
;         [0x0027,0x0051) [0x006b,0x0087) [0x00ac,0x00ae) [0x00c9,0x00cb)
;         [0x00dd,0x00df) [0x0144,0x014d) [0x0182,0x018a) [0x019c,0x019e)
;         [0x01b1,0x01c3) [0x01d0,0x01da) [0x0208,0x0211) [0x0248,0x024a)
;         [0x027e,0x0280) [0x0296,0x0298) [0x02ae,0x02b0) [0x02c7,0x02c9)
;         [0x0301,0x0303) [0x030b,0x030d) [0x0318,0x0332) [0x033b,0x0340)
;         [0x0349,0x0350) [0x0379,0x037b) [0x03a4,0x03a6) [0x0430,0x0432)
;         [0x0449,0x044e) [0x0466,0x0468) [0x0471,0x0473) [0x059b,0x05d0)
;         [0x073c,0x073e) [0x08aa,0x08bc) [0x09e9,0x09f4) [0x0bab,0x0bc8)
;         [0x0dcb,0x0dcd) [0x0e84,0x0e86) [0x0eb4,0x0eb6) [0x0ed3,0x0ed5)
;         [0x0ef7,0x0ef9) [0x0f66,0x0f68) [0x14bd,0x14bf) [0x1516,0x1518)
;         [0x15ce,0x15d0) [0x15ec,0x15fb) [0x16a6,0x16a8)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 87 fns (1E-class) 7,208 B + 22 runs 932 B = 8,140 checksum-true (both binaries, identical span tables); 162 fixups by-tgt 1:102 20:1 21:1 22:2 25:2 33:1 IMP:53; by-stype st3 140 / st5 22; 140 far-call sites.; 53 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 2ddbbd79f33e913290c25c5d9b57e8a4 fixups 27 span 1401 B
; DEBT CLASSES: st3 -> (1,*) CRT x102, (20,*) x1, (21,*) x1, (22,*) x2, (25,*) x2, (33,*) x1, (IMP,*) x31 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op37_* set); IMP:x53 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ZERO self 9a far-calls (no fold sites); st5 x22 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w4): TASM /ml /t; SEG37C group in both EXE RSPs target-offset order (this chain slots after the SEG36C chain; the PB3 pad shrinks to SEG29C..SEG35C); WORD SEGDEF at the 0x103c start; mints 2 (the EXT43 @Op37_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w4, org run 20261024-0705, lane ExeW4. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   HMEMCPY:FAR
        EXTRN   MESSAGEBEEP:FAR
        EXTRN   __AHSHIFT:FAR

        EXTRN   @Op1_148f$qnv:FAR
        EXTRN   @Op1_15dc$qnv:FAR
        EXTRN   @Op1_32f7$qnv:FAR
        EXTRN   @Op1_337d$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op25_0e35$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op37_103c$qnv
        PUBLIC  @Op37_1349$qnv
        PUBLIC  @Op37_147c$qnv
        PUBLIC  @Op37_1498$qnv
        PUBLIC  @Op37_153d$qnv

SEG37C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG37C

FN103c:
@Op37_103c$qnv:                          ; = FN103C (the SEG37C wiring public)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x103c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 018h, 000h ; 0x1040
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 08bh                                  ; 0x104e
        DB 046h, 006h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0f6h, 08bh, 046h ; 0x1050
        DB 0fah, 089h, 046h, 0f4h, 08bh, 046h, 0f6h, 089h, 046h, 0f2h, 066h, 00fh, 0b7h, 046h, 0f4h, 066h ; 0x1060
        DB 003h, 046h, 00eh, 066h, 03dh, 000h, 000h, 001h, 000h, 073h, 02bh, 066h, 00fh, 0b7h, 046h, 0f2h ; 0x1070
        DB 066h, 003h, 046h, 00eh, 066h, 03dh, 000h, 000h, 001h, 000h, 073h, 01ah, 0ffh, 076h, 00eh, 0ffh ; 0x1080
        DB 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x1090
        CALL    FAR PTR @Op1_148f$qnv             ; 0x0060 9a +st3 -> (1,0x148f) X2942
        DB 083h, 0c4h, 00ah, 0e9h, 04bh, 001h, 066h, 08bh, 046h, 0fah, 066h, 089h, 046h, 0eeh, 066h, 08bh ; 0x10a0
        DB 046h, 0f6h, 066h, 089h, 046h, 0eah, 066h, 08bh, 046h, 00eh, 066h, 089h, 046h, 0e6h, 08bh, 04eh ; 0x10b0
        DB 0ech, 08bh, 05eh, 0eah, 08bh, 056h, 0f0h, 08bh, 046h, 0eeh, 03bh, 0d1h, 00fh, 087h, 0a3h, 000h ; 0x10c0
        DB 072h, 006h, 03bh, 0c3h, 00fh, 083h, 09bh, 000h, 08bh, 056h, 0e8h, 08bh, 046h, 0e6h, 003h, 046h ; 0x10d0; e8 -> 0x5768 cross-cell
        DB 0eeh, 083h, 0d2h, 000h, 0b9h           ; 0x10e0
        DB      0ffh, 0ffh                     ; 0x00a9 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e2h, 003h, 056h, 0f0h, 08bh, 04eh, 0ech, 08bh  ; 0x10e7
        DB 05eh, 0eah, 03bh, 0d1h, 072h, 07bh, 077h, 004h, 03bh, 0c3h, 076h, 075h, 066h, 08bh, 046h, 0e6h ; 0x10f0
        DB 066h, 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh, 001h, 046h, 0eeh, 013h, 0dah, 0b9h  ; 0x1100
        DB      0ffh, 0ffh                     ; 0x00d1 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h                                   ; 0x110f
        DB 0e3h, 001h, 05eh, 0f0h, 066h, 08bh, 046h, 0e6h, 066h, 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh, 001h ; 0x1110
        DB 046h, 0eah, 013h, 0dah, 0b9h           ; 0x1120
        DB      0ffh, 0ffh                     ; 0x00e9 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e3h, 001h, 05eh, 0ech, 0ebh, 02eh, 033h, 0c0h  ; 0x1127
        DB 083h, 06eh, 0eah, 001h, 01dh, 000h, 000h, 0b9h  ; 0x1130
        DB      0ffh, 0ffh                     ; 0x00fc +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h, 001h, 046h, 0ech, 033h     ; 0x113a
        DB 0c0h, 083h, 06eh, 0eeh, 001h, 01dh, 000h, 000h, 0b9h  ; 0x1140
        DB      0ffh, 0ffh                     ; 0x010d +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h, 001h, 046h, 0f0h           ; 0x114b
        DB 0c4h, 05eh, 0eeh, 026h, 08ah, 007h, 0c4h, 05eh, 0eah, 026h, 088h, 007h, 066h, 08bh, 046h, 0e6h ; 0x1150
        DB 066h, 0ffh, 04eh, 0e6h, 066h, 083h, 0f8h, 000h, 077h, 0c4h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1160
        DB 0cbh, 0ebh, 069h, 08bh, 056h, 0e8h, 08bh, 046h, 0e6h, 003h, 046h, 0eah, 083h, 0d2h, 000h, 0b9h ; 0x1170; e8 -> 0x5803 cross-cell
        DB      0ffh, 0ffh                     ; 0x0144 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e2h, 003h, 056h, 0ech, 08bh, 04eh, 0f0h, 08bh, 05eh, 0eeh, 03bh, 0d1h, 072h  ; 0x1182
        DB 04bh, 077h, 004h, 03bh, 0c3h, 076h, 045h, 0ebh, 02eh, 0c4h, 05eh, 0eeh, 026h, 08ah, 007h, 0c4h ; 0x1190
        DB 05eh, 0eah, 026h, 088h, 007h, 033h, 0c0h, 083h, 046h, 0eeh, 001h, 015h, 000h, 000h, 0b9h  ; 0x11a0
        DB      0ffh, 0ffh                     ; 0x0173 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h, 001h, 046h, 0f0h, 033h, 0c0h, 083h, 046h, 0eah, 001h, 015h, 000h, 000h, 0b9h  ; 0x11b1
        DB      0ffh, 0ffh                     ; 0x0184 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h, 001h, 046h, 0ech, 066h, 08bh, 046h, 0e6h, 066h, 0ffh, 04eh, 0e6h, 066h  ; 0x11c2
        DB 083h, 0f8h, 000h, 077h, 0c4h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 076h, 0ech, 0ffh ; 0x11d0
        DB 076h, 0eah, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 066h, 0ffh, 076h, 0e6h ; 0x11e0
        CALL    FAR PTR HMEMCPY                   ; 0x01b1 9a +st3 -> KERNEL.348 HMEMCPY
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x11f1
FN11f8:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x11f8
        DB 08eh, 0d8h, 0b8h, 012h, 000h                ; 0x1200
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01ca 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 08bh, 046h, 006h, 066h, 089h          ; 0x120a
        DB 046h, 0fah, 08bh, 046h, 0fah, 089h, 046h, 0f8h, 066h, 00fh, 0b7h, 046h, 0f8h, 066h, 003h, 046h ; 0x1210
        DB 00ch, 066h, 03dh, 000h, 000h, 001h, 000h, 00fh, 083h, 0ddh, 000h, 066h, 08bh, 046h, 0fah, 066h ; 0x1220
        DB 089h, 046h, 0f4h, 066h, 08bh, 046h, 00ch, 066h, 089h, 046h, 0f0h, 08bh, 046h, 0f0h, 001h, 046h ; 0x1230
        DB 0f4h, 066h, 00fh, 0bfh, 046h, 00ah, 066h, 089h, 046h, 0ech, 066h, 08bh, 046h, 0ech, 066h, 0c1h ; 0x1240
        DB 0e0h, 018h, 066h, 08bh, 056h, 0ech, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 066h, 08bh, 056h ; 0x1250
        DB 0ech, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 066h, 009h, 046h, 0ech, 066h, 083h, 07eh, 0f0h ; 0x1260
        DB 003h, 076h, 077h, 0f6h, 046h, 0f4h, 002h, 074h, 012h, 083h, 06eh, 0f4h, 002h, 0c4h, 05eh, 0f4h ; 0x1270
        DB 08bh, 046h, 0ech, 026h, 089h, 007h, 066h, 083h, 06eh, 0f0h, 002h, 0f6h, 046h, 0f4h, 001h, 074h ; 0x1280
        DB 010h, 0ffh, 04eh, 0f4h, 0c4h, 05eh, 0f4h, 08ah, 046h, 0ech, 026h, 088h, 007h, 066h, 0ffh, 04eh ; 0x1290
        DB 0f0h, 066h, 08bh, 046h, 0f0h, 066h, 0c1h, 0e8h, 002h, 08bh, 0c8h, 0ebh, 00fh, 083h, 06eh, 0f4h ; 0x12a0; e8 -> 0x-6254 cross-cell
        DB 004h, 0c4h, 05eh, 0f4h, 066h, 08bh, 046h, 0ech, 066h, 026h, 089h, 007h, 08bh, 0c1h, 049h, 00bh ; 0x12b0
        DB 0c0h, 07fh, 0eah, 0f6h, 046h, 0f0h, 002h, 074h, 00dh, 083h, 06eh, 0f4h, 002h, 0c4h, 05eh, 0f4h ; 0x12c0
        DB 08bh, 046h, 0ech, 026h, 089h, 007h, 0f6h, 046h, 0f0h, 001h, 074h, 00ch, 0ffh, 04eh, 0f4h, 0c4h ; 0x12d0
        DB 05eh, 0f4h, 08ah, 046h, 0ech, 026h, 088h, 007h, 0ebh, 01ch, 0ebh, 00ch, 0ffh, 04eh, 0f4h, 0c4h ; 0x12e0
        DB 05eh, 0f4h, 08ah, 046h, 00ah, 026h, 088h, 007h, 066h, 08bh, 046h, 0f0h, 066h, 0ffh, 04eh, 0f0h ; 0x12f0
        DB 066h, 083h, 0f8h, 000h, 077h, 0e6h, 0ebh, 03ah, 066h, 08bh, 046h, 0fah, 066h, 089h, 046h, 0f4h ; 0x1300
        DB 066h, 08bh, 046h, 00ch, 066h, 089h, 046h, 0f0h, 0ebh, 01ah, 0c4h, 05eh, 0f4h, 08ah, 046h, 00ah ; 0x1310
        DB 026h, 088h, 007h, 033h, 0c0h, 083h, 046h, 0f4h, 001h, 015h, 000h, 000h, 0b9h  ; 0x1320
        DB      0ffh, 0ffh                     ; 0x02f1 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h                                   ; 0x132f
        DB 0e0h, 001h, 046h, 0f6h, 066h, 08bh, 046h, 0f0h, 066h, 0ffh, 04eh, 0f0h, 066h, 083h, 0f8h, 000h ; 0x1330
        DB 077h, 0d8h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1340
FN1349:
@Op37_1349$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1349
        DB 01eh, 08eh, 0d8h, 0b8h, 008h, 000h          ; 0x1350
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x031b 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 026h, 0ffh                ; 0x135b
        DB 077h, 002h, 026h, 0ffh, 037h, 00eh, 0e8h, 0cah, 0fah, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach ; 0x1360; e8 -> 0x0e33 cross-cell
        DB 0d0h, 010h, 083h, 0c4h, 004h, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 00eh, 0e8h, 082h ; 0x1370; e8 -> 0x0d03 cross-cell
        DB 0f9h, 083h, 0c4h, 004h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h ; 0x1380
        DB 036h, 066h, 0ffh, 076h, 0fah, 0c4h, 05eh, 0f6h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 0c4h ; 0x1390
        DB 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 00eh, 0e8h, 08ch, 0fch ; 0x13a0; e8 -> 0x103c intra-cell
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0f6h, 066h, 026h, 089h, 007h, 033h, 0c0h ; 0x13b0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 094h, 0ffh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x13c0
        DB 0cbh                                        ; 0x13d0
FN13d1:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x13d1
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03a2 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 0ffh, 076h, 00eh, 00eh, 0e8h, 019h, 0f9h, 083h, 0c4h, 004h, 0c4h, 05eh, 00ah ; 0x13e2; e8 -> 0x0d03 cross-cell
        DB 026h, 089h, 057h, 002h, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 066h, 026h, 083h, 03fh, 000h, 074h ; 0x13f0
        DB 024h, 066h, 0ffh, 076h, 00eh, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 0ffh, 077h, 002h, 026h ; 0x1400
        DB 0ffh, 037h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 020h, 0fch, 083h, 0c4h, 00ch, 033h ; 0x1410; e8 -> 0x103c intra-cell
        DB 0c0h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 094h, 0ffh, 01fh, 05dh, 04dh, 0cbh ; 0x1420
FN142c:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x142c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1430
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03fd 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 066h, 0ffh                            ; 0x143d
        DB 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h, 020h, 0fah, 083h, 0c4h, 008h, 00eh ; 0x1440; e8 -> 0x0e6c cross-cell
        DB 0e8h, 049h, 0eeh, 08bh, 0f0h, 00bh, 0f6h, 075h, 01bh, 066h, 0ffh, 076h, 00eh, 0c4h, 05eh, 00ah ; 0x1450; e8 -> 0x029c cross-cell
        DB 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0cbh ; 0x1460; e8 -> 0x103c intra-cell
        DB 0fbh, 083h, 0c4h, 00ch, 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh, 000h ; 0x1470
FN147c:
@Op37_147c$qnv:                          ; = FN147C (the SEG37C wiring public)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x147c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1480
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x044d 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h                                  ; 0x148d
        CALL    FAR PTR MESSAGEBEEP               ; 0x0454 9a +st3 -> USER.104 MESSAGEBEEP
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1494
FN1498:
@Op37_1498$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1498
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x14a0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x046a 9a +st3 -> (1,0x41cb) X2942
        DB 08bh, 046h, 00ch, 08bh, 056h, 00ah          ; 0x14aa
        DB 042h, 089h, 046h, 0fch, 089h, 056h, 0fah, 066h, 0ffh, 076h, 006h, 01eh, 068h, 00ah, 034h, 0ffh ; 0x14b0
        DB 076h, 0fch, 0ffh, 076h, 0fah                ; 0x14c0
        CALL    FAR PTR @Op1_32f7$qnv             ; 0x048a 9a +st3 -> (1,0x32f7) X2942
        DB 083h, 0c4h, 00ch, 0ffh, 076h, 0fch          ; 0x14ca
        DB 0ffh, 076h, 0fah                            ; 0x14d0
        CALL    FAR PTR @Op1_15dc$qnv             ; 0x0498 9a +st3 -> (1,0x15dc) X2942
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 00ah, 026h, 088h ; 0x14d8
        DB 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x14e0
FN14e8:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x14e8
        DB 08eh, 0d8h, 0b8h, 000h, 001h                ; 0x14f0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x04ba 9a +st3 -> (1,0x41cb) X2942
        DB 016h, 08dh, 086h, 0feh, 0feh, 050h          ; 0x14fa
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x1500
        CALL    FAR PTR @Op25_0e35$qnv                 ; 0x1506 9a +st3 -> (25,0x0e35) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h                ; 0x150b
        DB 00ch, 0ffh, 076h, 00ah, 01eh, 068h, 00eh, 034h, 016h, 08dh, 086h, 0feh, 0feh, 050h ; 0x1510
        CALL    FAR PTR @Op1_337d$qnv             ; 0x04e3 9a +st3 -> (1,0x337d) X2942
        DB 083h, 0c4h, 00ch, 03dh, 001h, 000h, 074h, 00bh, 0c4h, 05eh, 00ah, 066h, 026h ; 0x1523
        DB 0c7h, 007h, 000h, 000h, 000h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1530
FN153d:
@Op37_153d$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x153d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x1540
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x050f 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h                                        ; 0x154f
        DB 05eh, 006h, 026h, 08ah, 007h, 0b4h, 000h, 040h, 066h, 098h, 066h, 089h, 046h, 0fah, 066h, 0ffh ; 0x1550
        DB 076h, 0fah                                  ; 0x1560
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x1562 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0f8h, 089h, 046h, 0f6h ; 0x1567
        DB 066h, 083h, 07eh, 0f6h, 000h, 074h, 01ch, 066h, 0ffh, 076h, 0fah, 0c4h, 05eh, 0f6h, 026h, 0ffh ; 0x1570
        DB 077h, 002h, 026h, 0ffh, 037h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0ach, 0fah ; 0x1580; e8 -> 0x103c intra-cell
        DB 083h, 0c4h, 00ch, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1590
FN15a0:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x15a0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0571 9a +st3 -> (1,0x41cb) X2942
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x15b1

; DEBT rows:
;   0x10e5 st5 -> IMPORT#2:113
;   0x110d st5 -> IMPORT#2:113
;   0x1125 st5 -> IMPORT#2:113
;   0x1138 st5 -> IMPORT#2:113
;   0x1149 st5 -> IMPORT#2:113
;   0x1180 st5 -> IMPORT#2:113
;   0x11af st5 -> IMPORT#2:113
;   0x11c0 st5 -> IMPORT#2:113
;   0x132d st5 -> IMPORT#2:113

SEG37C  ENDS
        END
