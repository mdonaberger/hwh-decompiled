; U00005E2.ASM - UNLOCK.EXE ord-37 cell [0x0000,0x05e2) (1506 B of 8140; seg 37 gid 0x1120, census band).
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
; zone md5 41a9a1e56f60cd6f9923c929f3407ce7 fixups 32 span 1506 B
; DEBT CLASSES: st3 -> (1,*) CRT x102, (20,*) x1, (21,*) x1, (22,*) x2, (25,*) x2, (33,*) x1, (IMP,*) x31 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op37_* set); IMP:x53 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ZERO self 9a far-calls (no fold sites); st5 x22 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w4): TASM /ml /t; SEG37C group in both EXE RSPs target-offset order (this chain slots after the SEG36C chain; the PB3 pad shrinks to SEG29C..SEG35C); WORD SEGDEF at the 0x0000 start; mints 3 (the EXT43 @Op37_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w4, org run 20261024-0705, lane ExeW4. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   GETFREESPACE:FAR
        EXTRN   GLOBALALLOC:FAR
        EXTRN   GLOBALFREE:FAR
        EXTRN   GLOBALHANDLE:FAR
        EXTRN   GLOBALLOCK:FAR
        EXTRN   GLOBALUNLOCK:FAR

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_4598$qnv:FAR
        EXTRN   @Op1_45d6$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR

        PUBLIC  @Op37_0000$qnv
        PUBLIC  @Op37_012f$qnv
        PUBLIC  @Op37_0269$qnv
        PUBLIC  @Op37_0284$qnv
        PUBLIC  @Op37_029c$qnv
        PUBLIC  @Op37_03cc$qnv
        PUBLIC  @Op37_0404$qnv
        PUBLIC  @Op37_0419$qnv
        PUBLIC  @Op37_0436$qnv

SEG37C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG37C

FN0000:
@Op37_0000$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 002h, 066h, 068h, 0f8h, 0ffh, 000h, 000h ; 0x0012
        CALL    FAR PTR GLOBALALLOC               ; 0x001b 9a +st3 -> KERNEL.15 GLOBALALLOC
        DB 050h                                        ; 0x001f
        CALL    FAR PTR GLOBALLOCK                ; 0x0021 9a +st3 -> KERNEL.18 GLOBALLOCK
        DB 089h, 016h, 004h, 034h, 0a3h, 002h, 034h, 0a1h, 004h, 034h, 08bh ; 0x0025
        DB 016h, 002h, 034h, 083h, 0c2h, 0f8h, 0a3h, 09ah, 084h, 089h, 016h, 098h, 084h, 066h, 0a1h, 002h ; 0x0030
        DB 034h, 066h, 0a3h, 09ch, 084h, 066h, 083h, 03eh, 002h, 034h, 000h, 074h, 022h, 066h, 0a1h, 002h ; 0x0040
        DB 034h, 066h, 089h, 046h, 0fah, 0ebh, 00fh, 0c4h, 05eh, 0fah, 066h, 026h, 0c7h, 007h, 0ffh, 0ffh ; 0x0050
        DB 0ffh, 0ffh, 083h, 046h, 0fah, 008h, 08bh, 046h, 0fah, 03bh, 006h, 098h, 084h, 072h, 0e8h, 08ch ; 0x0060; e8 -> 0x-2703 cross-cell
        DB 0d8h, 0bah, 088h, 084h, 0a3h, 096h, 084h, 089h, 016h, 094h, 084h, 0a3h, 092h, 084h, 089h, 016h ; 0x0070
        DB 090h, 084h, 066h, 083h, 03eh, 002h, 034h, 000h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h ; 0x0080
        DB 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0090
FN0098:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0098
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x00a0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00a6 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 0a1h, 094h, 084h, 066h, 089h          ; 0x00aa
        DB 046h, 0fah, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh ; 0x00b0
        DB 006h, 026h, 08ch, 05fh, 00ah, 026h, 0c7h, 047h, 008h, 088h, 084h, 0c4h, 05eh, 0fah, 066h, 08bh ; 0x00c0
        DB 046h, 006h, 066h, 026h, 089h, 047h, 008h, 066h, 08bh, 046h, 006h, 066h, 0a3h, 094h, 084h, 08dh ; 0x00d0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x00e0
FN00e6:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x00e6
        DB 0b8h, 008h, 000h                            ; 0x00f0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00f4 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 008h ; 0x00f8
        DB 066h, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00ch, 066h, 089h, 046h, 0f6h ; 0x0100
        DB 0c4h, 05eh, 0f6h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 0fah, 066h ; 0x0110
        DB 08bh, 046h, 0f6h, 066h, 026h, 089h, 047h, 00ch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0120
FN012f:
@Op37_012f$qnv:
        DB 08ch                                        ; 0x012f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0130
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x013d 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 03eh, 002h, 034h, 000h, 074h, 06eh, 066h, 0a1h, 002h, 034h, 066h, 089h, 046h ; 0x0141
        DB 0fah, 0ebh, 02ah, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 03fh, 0ffh, 074h, 01ch, 0c4h, 05eh, 0fah ; 0x0150
        DB 066h, 026h, 083h, 03fh, 000h, 074h, 012h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 002h, 026h, 0ffh ; 0x0160
        DB 037h, 090h, 00eh, 0e8h, 0bdh, 006h, 083h, 0c4h, 004h, 083h, 046h, 0fah, 008h, 08bh, 046h, 0fah ; 0x0170; e8 -> 0x0833 cross-cell
        DB 03bh, 006h, 098h, 084h, 072h, 0cdh, 066h, 0a1h, 002h, 034h, 066h, 0c1h, 0e8h, 010h, 050h ; 0x0180; e8 -> 0x519f cross-cell
        CALL    FAR PTR GLOBALHANDLE              ; 0x0190 9a +st3 -> KERNEL.21 GLOBALHANDLE
        DB 050h                                        ; 0x0194
        CALL    FAR PTR GLOBALUNLOCK              ; 0x0196 9a +st3 -> KERNEL.19 GLOBALUNLOCK
        DB 066h, 0a1h, 002h, 034h, 066h, 0c1h          ; 0x019a
        DB 0e8h, 010h, 050h                            ; 0x01a0; e8 -> 0x51b3 cross-cell
        CALL    FAR PTR GLOBALHANDLE              ; 0x01a4 9a +st3 -> KERNEL.21 GLOBALHANDLE
        DB 050h                                        ; 0x01a8
        CALL    FAR PTR GLOBALFREE                ; 0x01aa 9a +st3 -> KERNEL.17 GLOBALFREE
        DB 066h, 0c7h                                  ; 0x01ae
        DB 006h, 002h, 034h, 000h, 000h, 000h, 000h, 0ebh, 013h, 0a1h, 090h, 084h, 005h, 010h, 000h, 0ffh ; 0x01b0
        DB 036h, 092h, 084h, 050h, 090h, 00eh, 0e8h, 06ah, 006h, 083h, 0c4h, 004h, 08ch, 0d8h, 039h, 006h ; 0x01c0; e8 -> 0x0833 cross-cell
        DB 092h, 084h, 075h, 0e5h, 081h, 03eh, 090h, 084h, 088h, 084h, 075h, 0ddh, 08dh, 066h, 0feh, 01fh ; 0x01d0
        DB 05dh, 04dh, 0cbh                            ; 0x01e0
FN01e3:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x01e3
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01f1 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 0c7h, 046h, 0f6h, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h ; 0x01f5
        DB 0f2h, 000h, 000h, 000h, 000h, 066h, 083h, 03eh, 002h, 034h, 000h, 074h, 03fh, 066h, 0a1h, 002h ; 0x0200
        DB 034h, 066h, 089h, 046h, 0fah, 0ebh, 02ch, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 03fh, 0ffh, 074h ; 0x0210
        DB 01eh, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 03fh, 000h, 074h, 014h, 066h, 0ffh, 046h, 0f6h, 0c4h ; 0x0220
        DB 05eh, 0fah, 066h, 026h, 08bh, 047h, 004h, 066h, 003h, 046h, 0f2h, 066h, 089h, 046h, 0f2h, 083h ; 0x0230
        DB 046h, 0fah, 008h, 08bh, 046h, 0fah, 03bh, 006h, 098h, 084h, 072h, 0cbh, 0c4h, 05eh, 006h, 066h ; 0x0240
        DB 08bh, 046h, 0f6h, 066h, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 066h, 08bh, 046h, 0f2h, 066h, 026h ; 0x0250
        DB 089h, 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0260
FN0269:
@Op37_0269$qnv:                          ; = FN0269 (the SEG37C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0269
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0270
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0276 9a +st3 -> (1,0x41cb) X2942
        DB 08bh, 046h, 006h, 0a3h, 0f8h, 033h          ; 0x027a
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0280
FN0284:
@Op37_0284$qnv:                          ; = FN0284 (the SEG37C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0284
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0291 9a +st3 -> (1,0x41cb) X2942
        DB 0a1h, 0f8h, 033h, 01fh, 05dh, 04dh, 0cbh    ; 0x0295
FN029c:
@Op37_029c$qnv:                          ; = FN029C (the SEG37C wiring public)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x029c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x02a0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02a9 9a +st3 -> (1,0x41cb) X2942
        DB 0a1h, 0f8h, 033h                            ; 0x02ad
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x02b0
FN02b4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x02b4
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02c1 9a +st3 -> (1,0x41cb) X2942
        DB 0c7h, 006h, 0f8h, 033h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x02c5
FN02cf:
        DB 08ch                                        ; 0x02cf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x02d0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02dc 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 094h, 00eh, 0e8h, 083h, 0ffh, 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh ; 0x02e0; e8 -> 0x0269 intra-cell
FN02ed:
        DB 08ch, 0d0h, 090h                            ; 0x02ed
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x02f0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02fb 9a +st3 -> (1,0x41cb) X2942
        DB 066h                                        ; 0x02ff
        DB 0a1h, 09ch, 084h, 066h, 089h, 046h, 0fah, 0ebh, 012h, 0c4h, 01eh, 09ch, 084h, 066h, 026h, 083h ; 0x0300
        DB 03fh, 0ffh, 075h, 002h, 0ebh, 023h, 083h, 006h, 09ch, 084h, 008h, 0a1h, 09ch, 084h, 03bh, 006h ; 0x0310
        DB 098h, 084h, 072h, 0e5h, 066h, 0a1h, 002h, 034h, 066h, 0a3h, 09ch, 084h, 0ebh, 01eh, 0c4h, 01eh ; 0x0320
        DB 09ch, 084h, 066h, 026h, 083h, 03fh, 0ffh, 075h, 00eh, 08bh, 016h, 09eh, 084h, 0a1h, 09ch, 084h ; 0x0330
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 083h, 006h, 09ch, 084h, 008h, 066h, 0a1h, 09ch, 084h ; 0x0340
        DB 066h, 03bh, 046h, 0fah, 075h, 0d8h, 00eh, 0e8h, 075h, 0ffh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h ; 0x0350; e8 -> 0x02cf intra-cell
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x0360
FN0365:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x0365
        DB 004h, 000h                                  ; 0x0370
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0373 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 0a1h, 002h, 034h, 066h, 089h, 046h, 0fah, 0ebh ; 0x0377
        DB 01eh, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h, 03bh, 046h, 006h, 075h, 00dh, 08bh, 056h ; 0x0380
        DB 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 083h, 046h, 0fah, 008h, 08bh ; 0x0390
        DB 046h, 0fah, 03bh, 006h, 098h, 084h, 072h, 0d9h, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh ; 0x03a0
        DB 05dh, 04dh, 0cbh                            ; 0x03b0
FN03b3:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x03b3
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03c0 9a +st3 -> (1,0x41cb) X2942
        DB 00eh, 0e8h, 0ech, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x03c4; e8 -> 0x02b4 intra-cell
FN03cc:
@Op37_03cc$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x03cc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x03d0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03d9 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h                                  ; 0x03dd
        CALL    FAR PTR GETFREESPACE              ; 0x03e0 9a +st3 -> KERNEL.169 GETFREESPACE
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x03e4
FN03e8:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x03e8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x03f0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03f5 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h                                  ; 0x03f9
        CALL    FAR PTR GETFREESPACE              ; 0x03fc 9a +st3 -> KERNEL.169 GETFREESPACE
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0400
FN0404:
@Op37_0404$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0404
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0411 9a +st3 -> (1,0x41cb) X2942
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0415
FN0419:
@Op37_0419$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0419
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0420
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0426 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 08bh, 046h, 006h, 066h, 0a3h          ; 0x042a
        DB 0fah, 033h, 01fh, 05dh, 04dh, 0cbh          ; 0x0430
FN0436:
@Op37_0436$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0436
        DB 033h, 0c0h                                  ; 0x0440
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0443 9a +st3 -> (1,0x41cb) X2942
        DB 08bh, 016h, 000h, 034h, 0a1h, 0feh, 033h, 01fh, 05dh ; 0x0447
        DB 04dh, 0cbh                                  ; 0x0450
FN0452:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0452
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x045f 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 03eh, 0fah, 033h, 000h, 074h, 015h, 066h, 0ffh, 076h, 006h, 0ffh ; 0x0463
        DB 01eh, 0fah, 033h, 083h, 0c4h, 004h, 00bh, 0c2h, 074h, 006h, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh ; 0x0470
        DB 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh          ; 0x0480
FN0486:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0486
        DB 0b8h, 006h, 000h                            ; 0x0490
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0494 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 0c6h, 046h, 0f9h, 000h, 066h, 083h, 046h ; 0x0498
        DB 006h, 010h, 080h, 07eh, 00ch, 000h, 075h, 00fh, 066h, 081h, 07eh, 006h, 0ffh, 0ffh, 000h, 000h ; 0x04a0
        DB 077h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0f9h, 080h, 07eh, 0f9h, 000h ; 0x04b0
        DB 074h, 022h, 080h, 07eh, 00ah, 000h, 074h, 00fh, 0ffh, 076h, 006h, 06ah, 001h ; 0x04c0
        CALL    FAR PTR @Op1_45d6$qnv             ; 0x04ce 9a +st3 -> (1,0x45d6) X2942
        DB 083h, 0c4h, 004h, 0ebh, 00bh, 0ffh, 076h, 006h ; 0x04d2
        CALL    FAR PTR @Op1_4598$qnv             ; 0x04db 9a +st3 -> (1,0x4598) X2942
        DB 083h                                        ; 0x04df
        DB 0c4h, 002h, 0ebh, 03dh, 080h, 07eh, 00ah, 000h, 074h, 005h, 0b8h, 040h, 000h, 0ebh, 002h, 033h ; 0x04e0
        DB 0c0h, 00dh, 002h, 000h, 050h, 080h, 07eh, 00ch, 000h, 074h, 005h, 0b8h, 000h, 020h, 0ebh, 002h ; 0x04f0
        DB 033h, 0c0h, 05ah, 00bh, 0d0h, 052h, 066h, 0ffh, 076h, 006h ; 0x0500
        CALL    FAR PTR GLOBALALLOC               ; 0x050b 9a +st3 -> KERNEL.15 GLOBALALLOC
        DB 08bh                                        ; 0x050f
        DB 0f0h, 00bh, 0f6h, 074h, 008h, 056h          ; 0x0510
        CALL    FAR PTR GLOBALLOCK                ; 0x0517 9a +st3 -> KERNEL.18 GLOBALLOCK
        DB 0ebh, 004h, 033h, 0d2h, 033h                ; 0x051b
        DB 0c0h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 011h, 066h, 0ffh ; 0x0520
        DB 076h, 006h, 00eh, 0e8h, 01ch, 0ffh, 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 085h, 063h, 0ffh, 066h ; 0x0530; e8 -> 0x0452 intra-cell
        DB 083h, 07eh, 0fah, 000h, 074h, 006h, 00eh, 0e8h, 06ah, 0fdh, 0ebh, 004h, 00eh, 0e8h, 07fh, 0fdh ; 0x0540; e8 -> 0x02b4 intra-cell; e8 -> 0x02cf intra-cell
        DB 066h, 083h, 07eh, 0fah, 000h, 074h, 07dh, 080h, 07eh, 00ch, 000h, 074h, 008h, 066h, 0b8h, 033h ; 0x0550
        DB 033h, 033h, 033h, 0ebh, 014h, 080h, 07eh, 0f9h, 000h, 074h, 008h, 066h, 0b8h, 011h, 011h, 011h ; 0x0560
        DB 011h, 0ebh, 006h, 066h, 0b8h, 022h, 022h, 022h, 022h, 0c4h, 05eh, 0fah, 066h, 026h, 089h, 007h ; 0x0570
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 00eh, 0fbh, 083h, 0c4h, 004h, 0c4h, 05eh, 0fah ; 0x0580; e8 -> 0x0098 intra-cell
        DB 066h, 08bh, 046h, 006h, 066h, 026h, 089h, 047h, 004h, 066h, 0a1h, 0ech, 033h, 066h, 003h, 046h ; 0x0590
        DB 006h, 066h, 0a3h, 0ech, 033h, 066h, 0a1h, 0ech, 033h, 066h, 03bh, 006h, 0f4h, 033h, 07eh, 008h ; 0x05a0
        DB 066h, 0a1h, 0ech, 033h, 066h, 0a3h, 0f4h, 033h, 066h, 0ffh, 006h, 0e8h, 033h, 066h, 0a1h, 0e8h ; 0x05b0; e8 -> 0x6bf1 cross-cell; e8 -> 0x6bf5 cross-cell
        DB 033h, 066h, 03bh, 006h, 0f0h, 033h, 07eh, 008h, 066h, 0a1h, 0e8h, 033h, 066h, 0a3h, 0f0h, 033h ; 0x05c0; e8 -> 0x6c00 cross-cell
        DB 083h, 046h, 0fah, 010h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x05d0
        DB 04dh, 0cbh                                  ; 0x05e0

SEG37C  ENDS
        END
