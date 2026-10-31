; U1721555.ASM - UNLOCK.EXE ord-32 cell [0x1172,0x1555) (995 B of 6315; seg 32 gid 0x10f8, census (roster)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 6,315; fixup TABLES DIFFER (262/262 records, identical soffset sets; 7 far-call targets shifted per binary: H -> 0x0c3b, 0x6b4e, 0x6b6f, 0x6b6f, 0x6b6f, 0x31ed, 0x501b, U -> 0x0c32, 0x6a5e, 0x6a7f, 0x6a7f, 0x6a7f, 0x315a, 0x4f2b); data differs at 76 B in 25 clusters of the per-binary DGROUP-immediate class (
;         [0x04b6,0x04b8) [0x04c3,0x04c5) [0x06d7,0x06d9) [0x06ec,0x06ee)
;         [0x0701,0x0703) [0x0716,0x0718) [0x072b,0x072d) [0x0740,0x0742)
;         [0x0755,0x0757) [0x076a,0x076c) [0x077f,0x0781) [0x0794,0x0796)
;         [0x07a9,0x07ab) [0x07f2,0x07f8) [0x080a,0x0810) [0x0837,0x083d)
;         [0x0851,0x085f) [0x0870,0x0876) [0x088a,0x0898) [0x08a9,0x08ab)
;         [0x08b6,0x08be) [0x08c9,0x08cb) [0x090a,0x090c) [0x0925,0x092e)
;         [0x1527,0x152d)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 68 fns (1E-class) 5,743 B + 30 runs 572 B = 6,315 checksum-true (both binaries, identical span tables); 262 fixups by-tgt 1:74 13:42 19:2 20:6 22:16 23:1 29:2 31:6 32:105 37:3 40:4 5:1; by-stype st2 52 / st3 155 / st5 55; 152 far-call sites.
; zone md5 9ef96d962537b9925ba2d5c808af6bc3 fixups 38 span 995 B
; DEBT CLASSES: st3 -> (1,*) CRT x74, (13,*) x42, (20,*) x6, (22,*) x16, (23,*) x1, (29,*) x2, (31,*) x3, (37,*) x3, (40,*) x4, (5,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op32_* set); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x55 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG32C group in both EXE RSPs target-offset order (this chain slots between the S43PB3A pad (SEG31C) and the S43PB3B pad (SEG33C..SEG35C; ticket 001-exe-w7, the S43PB3 split); DEF ordinal 32 by first appearance); WORD SEGDEF at the 0x1172 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op13_2d4e$qnv:FAR
        EXTRN   @Op13_2fcc$qnv:FAR
        EXTRN   @Op13_30b4$qnv:FAR
        EXTRN   @Op13_3686$qnv:FAR
        EXTRN   @Op13_36a6$qnv:FAR
        EXTRN   @Op13_370a$qnv:FAR
        EXTRN   @Op13_39c9$qnv:FAR
        EXTRN   @Op13_3c24$qnv:FAR
        EXTRN   @Op13_3d5e$qnv:FAR
        EXTRN   @Op13_3de1$qnv:FAR
        EXTRN   @Op13_3e03$qnv:FAR
        EXTRN   @Op13_3e56$qnv:FAR
        EXTRN   @Op13_4116$qnv:FAR
        EXTRN   @Op13_415b$qnv:FAR
        EXTRN   @Op13_4675$qnv:FAR
        EXTRN   @Op13_482a$qnv:FAR
        EXTRN   @Op13_483f$qnv:FAR
        EXTRN   @Op13_4856$qnv:FAR
        EXTRN   @Op13_4c63$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR

        PUBLIC  @Op32_150d$qnv
        PUBLIC  @Op32_1172$qnv
        PUBLIC  @Op32_11a8$qnv
        PUBLIC  @Op32_11d6$qnv
        PUBLIC  @Op32_1207$qnv
        PUBLIC  @Op32_123b$qnv
        PUBLIC  @Op32_1269$qnv
        PUBLIC  @Op32_129d$qnv
        PUBLIC  @Op32_12d1$qnv
        PUBLIC  @Op32_1316$qnv
        PUBLIC  @Op32_1359$qnv
        PUBLIC  @Op32_1389$qnv
        PUBLIC  @Op32_13bb$qnv
        PUBLIC  @Op32_13ed$qnv
        PUBLIC  @Op32_141f$qnv
        PUBLIC  @Op32_1451$qnv
        PUBLIC  @Op32_1481$qnv
        PUBLIC  @Op32_14ab$qnv
        PUBLIC  @Op32_14dd$qnv
SEG32C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG32C

@Op32_1172$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x1172)
FN1172:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1172
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000d 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 018h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x1183
        DB 008h, 0ffh, 076h, 006h                      ; 0x1190
        CALL    FAR PTR @Op13_2d4e$qnv            ; 0x0023 9a +st3 -> (13,0x2d4e) X2942
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x1199
        DB 0ebh, 002h, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x11a0
@Op32_11a8$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x11a8)
FN11a8:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x11a8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x11b0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0043 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 012h    ; 0x11b9
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x11c0
        CALL    FAR PTR @Op13_2fcc$qnv            ; 0x0059 9a +st3 -> (13,0x2fcc) X2942
        DB 083h                                        ; 0x11cf
        DB 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh          ; 0x11d0
@Op32_11d6$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x11d6)
FN11d6:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x11d6
        DB 033h, 0c0h                                  ; 0x11e0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0071 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 015h, 0ffh, 076h ; 0x11e7
        DB 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x11f0
        CALL    FAR PTR @Op13_30b4$qnv            ; 0x008a 9a +st3 -> (13,0x30b4) X2942
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh    ; 0x1200
@Op32_1207$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x1207)
FN1207:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1207
        DB 0d8h, 033h, 0c0h                            ; 0x1210
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00a2 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 014h, 0ffh ; 0x1218
        DB 076h, 008h, 0ffh, 076h, 006h                ; 0x1220
        CALL    FAR PTR @Op13_3686$qnv            ; 0x00b4 9a +st3 -> (13,0x3686) X2942
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh          ; 0x122a
        DB 0cbh, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x1230
@Op32_123b$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x123b)
FN123b:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x123b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1240
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00d6 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h                      ; 0x124c
        DB 000h, 074h, 012h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1250
        CALL    FAR PTR @Op13_36a6$qnv            ; 0x00ec 9a +st3 -> (13,0x36a6) X2942
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x1262
@Op32_1269$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x1269)
FN1269:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1269
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x1270
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0104 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h          ; 0x127a
        DB 018h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1280
        DB 006h                                        ; 0x1290
        CALL    FAR PTR @Op13_370a$qnv            ; 0x0120 9a +st3 -> (13,0x370a) X2942
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh    ; 0x1296
@Op32_129d$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x129d)
FN129d:
        DB 08ch, 0d0h, 090h                            ; 0x129d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x12a0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0138 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h                                  ; 0x12ae
        DB 07eh, 006h, 000h, 074h, 018h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh ; 0x12b0
        DB 076h, 008h, 0ffh, 076h, 006h                ; 0x12c0
        CALL    FAR PTR @Op13_39c9$qnv            ; 0x0154 9a +st3 -> (13,0x39c9) X2942
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh          ; 0x12ca
        DB 0cbh                                        ; 0x12d0
@Op32_12d1$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x12d1)
FN12d1:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x12d1
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x016c 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 025h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 066h ; 0x12e2
        DB 00fh, 0bfh, 046h, 00eh, 066h, 050h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x12f0
        CALL    FAR PTR @Op13_3c24$qnv            ; 0x018f 9a +st3 -> (13,0x3c24) X2942
        DB 083h, 0c4h, 010h, 01fh, 05dh, 04dh, 0cbh, 0ebh, 004h, 033h, 0d2h ; 0x1305
        DB 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh          ; 0x1310
@Op32_1316$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x1316)
FN1316:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1316
        DB 033h, 0c0h                                  ; 0x1320
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01b1 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 023h, 066h, 0ffh ; 0x1327
        DB 076h, 010h, 066h, 0ffh, 076h, 00ch, 066h, 00fh, 0bfh, 046h, 00ah, 066h, 050h, 0ffh, 076h, 008h ; 0x1330
        DB 0ffh, 076h, 006h                            ; 0x1340
        CALL    FAR PTR @Op13_3d5e$qnv            ; 0x01d2 9a +st3 -> (13,0x3d5e) X2942
        DB 083h, 0c4h, 010h, 01fh, 05dh, 04dh, 0cbh, 0ebh ; 0x1348
        DB 004h, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x1350
@Op32_1359$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x1359)
FN1359:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1359
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x1360
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01f4 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h          ; 0x136a
        DB 014h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1370
        CALL    FAR PTR @Op13_3de1$qnv            ; 0x020c 9a +st3 -> (13,0x3de1) X2942
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x1382
@Op32_1389$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x1389)
FN1389:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1389
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x1390
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0224 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h          ; 0x139a
        DB 016h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x13a0
        CALL    FAR PTR @Op13_3e03$qnv            ; 0x023e 9a +st3 -> (13,0x3e03) X2942
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh    ; 0x13b4
@Op32_13bb$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x13bb)
FN13bb:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x13bb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x13c0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0256 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h                      ; 0x13cc
        DB 000h, 074h, 016h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x13d0
        DB 006h                                        ; 0x13e0
        CALL    FAR PTR @Op13_3e56$qnv            ; 0x0270 9a +st3 -> (13,0x3e56) X2942
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh    ; 0x13e6
@Op32_13ed$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x13ed)
FN13ed:
        DB 08ch, 0d0h, 090h                            ; 0x13ed
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x13f0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0288 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h                                  ; 0x13fe
        DB 07eh, 006h, 000h, 074h, 014h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1400
        CALL    FAR PTR @Op13_4116$qnv            ; 0x029a 9a +st3 -> (13,0x4116) X2942
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0ebh, 002h, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x1410
@Op32_141f$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x141f)
FN141f:
        DB 08ch                                        ; 0x141f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1420
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02ba 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 016h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh ; 0x1430
        DB 076h, 008h, 0ffh, 076h, 006h                ; 0x1440
        CALL    FAR PTR @Op13_415b$qnv            ; 0x02d4 9a +st3 -> (13,0x415b) X2942
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh          ; 0x144a
        DB 0cbh                                        ; 0x1450
@Op32_1451$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x1451)
FN1451:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1451
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02ec 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 014h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh ; 0x1462
        DB 076h, 008h, 0ffh, 076h, 006h                ; 0x1470
        CALL    FAR PTR @Op13_4675$qnv            ; 0x0304 9a +st3 -> (13,0x4675) X2942
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh          ; 0x147a
        DB 0cbh                                        ; 0x1480
@Op32_1481$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x1481)
FN1481:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1481
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x031c 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1492
        CALL    FAR PTR @Op13_482a$qnv            ; 0x032e 9a +st3 -> (13,0x482a) X2942
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x14a4
@Op32_14ab$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x14ab)
FN14ab:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x14ab
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x14b0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0346 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h                      ; 0x14bc
        DB 000h, 074h, 014h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x14c0
        CALL    FAR PTR @Op13_483f$qnv            ; 0x0358 9a +st3 -> (13,0x483f) X2942
        DB 083h, 0c4h                                  ; 0x14ce
        DB 004h, 01fh, 05dh, 04dh, 0cbh, 0ebh, 002h, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x14d0
@Op32_14dd$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x14dd)
FN14dd:
        DB 08ch, 0d0h, 090h                            ; 0x14dd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x14e0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0378 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h                                  ; 0x14ee
        DB 07eh, 006h, 000h, 074h, 014h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x14f0
        DB 006h                                        ; 0x1500
        CALL    FAR PTR @Op13_4856$qnv            ; 0x0390 9a +st3 -> (13,0x4856) X2942
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x1506
@Op32_150d$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x150d)
FN150d:
        DB 08ch, 0d0h, 090h                            ; 0x150d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1510
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03a8 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h                                  ; 0x151e
        DB 07eh, 006h, 000h, 074h, 028h, 0ffh, 036h, 08eh, 00dh, 0ffh, 036h, 08ch, 00dh, 0ffh, 076h, 010h ; 0x1520
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1530
        CALL    FAR PTR @Op13_4c63$qnv            ; 0x03ce 9a +st3 -> (13,0x4c63) X2942
        DB 083h, 0c4h, 010h, 01fh, 05dh, 04dh, 0cbh, 0ebh, 004h, 033h, 0d2h, 033h ; 0x1544
        DB 0c0h, 01fh, 05dh, 04dh, 0cbh                ; 0x1550

SEG32C  ENDS
        END
