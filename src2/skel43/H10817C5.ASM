; H10817C5.ASM - HH16.EXE ord-2 cell [0x1108,0x17c5) (1725 B of 6085; seg 2 gid 0x1008, variant band; the H-side chain, per-binary content).
; ; VARIANT BAND (re-measured this round, the exe_twin.py law): len HH16
;         6,085 / UNLOCK 179; fn walks 48/3 (the variant class - fn counts
;         EXPECTED to differ, NO relay correspondence); per-binary
;         DB-verbatim chains, each gated against its OWN binary (obj_gate
;         0-drift + chain-length equality).
; ord-2 SPEC NOTE (readout 003-bespoke-scope sec 2, re-measured): HH16 seg 2 = 6,085-B live exported code (entry-table law T ENTRY 1 = (2,0x0289) WINNETSETUPDIALOGPROC; the seg carries 63 cb and 45 family-prologue occurrences); UNLOCK seg 2 = the 179-B stub trio: 3 retf-terminated blocks, each opening with the 10-B family prologue 8c d0 90 45 55 8b ec 1e 8e d8, 4 fixdelta rows (3 x (1,0x41cb) CRT + 1 x (4,0x717)); NO H==U byte correspondence - H bodies from HH16 bytes, U bodies from UNLOCK bytes.
; Segment census (per binary): fns 48 H (4,220 B in fns) / 3 U (179 B in fns); fixups 182 H / 4 U; by-stype H st2 2 / st3 178 / st5 2; U st3 4. THE VARIANT LAW (readout 003-bespoke-scope sec 2): per-binary content, per-side cells, per-side gates (chain length + obj_gate 0-drift); the H chain mints EXACTLY the entry-table public @Op2_0289$qnv; the U trio mints none.
; zone md5 ad904f45c9c9be46b881d0605a26e4a2 fixups 31 span 1725 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x74, (22,*) x4, (25,*) x1, (33,*) x3, (38,*) x1, (4,*) x1, (IMP,*) x63 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; the entry-table public @Op2_0289$qnv is this chain's only mint (no @Op2_* EXT43 scaffolds exist)); IMP:x63 -> @OpIMP umbrellas (IMPORT#0/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; 31 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x2 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING HANDOFF (NOT applied this round - ticket 006-exe-f4-2; wiring is the CEO round): TASM /ml /t; SEG02C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PA2A pad sits - the first OBJ after EXT43.OBJ in both RSPs, S43H16.RSP line 4 / S43UNL.RSP line 3; the S43PA2AH/S43PA2AU pads RETIRE in that round; DEF entry-table row for the HH16 side: WINNETSETUPDIALOGPROC @1 = (2,0x0289), served by this chain's public @Op2_0289$qnv; UNLOCK.DEF carries NO seg-2 export - entry table 3 movable, none in seg 2; ticket 006-exe-f4-2, wiring is the CEO round); WORD SEGDEF at the 0x1108 start; mints 0 (the entry-table mint law).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 006-exe-f4-2, org run 20261027-1100, lane ExeF4. THE VARIANT LAW: per-binary chains (HH16 live exported code vs UNLOCK stub trio), per-side obj_gate 0-drift + chain-length equality; wired by the CEO round (RSPs + S43.BAT + STAGE43.SH + DEF rows).

        .286

        EXTRN   @Op1_156c$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op22_0afe$qnv:FAR
        EXTRN   @Op22_0c76$qnv:FAR
        EXTRN   @Op33_095d$qnv:FAR
        EXTRN   @Op4_0717$qnv:FAR

SEG02C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG02C

FN1108:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1108
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x1110
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1115 9a +st3 -> (1,0x41cb) EMITTED
        DB 083h, 03eh, 070h, 007h, 003h, 07ch          ; 0x111a
        DB 009h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0a1h, 070h, 007h, 069h, 0c0h, 0d0h ; 0x1120
        DB 006h, 08bh, 016h, 06eh, 007h, 08bh, 01eh, 06ch, 007h, 003h, 0d8h, 089h, 056h, 0fch, 089h, 05eh ; 0x1130
        DB 0fah, 0ffh, 006h, 070h, 007h, 0c4h, 05eh, 0fah, 026h, 0c7h, 007h, 000h, 000h, 0c4h, 05eh, 0fah ; 0x1140
        DB 026h, 0c7h, 047h, 002h, 000h, 000h, 0c4h, 05eh, 0fah, 08bh, 046h, 006h, 026h, 089h, 047h, 004h ; 0x1150
        DB 0c4h, 05eh, 0fah, 08bh, 046h, 008h, 026h, 089h, 047h, 006h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x1160
        DB 08bh, 046h, 0fah, 005h, 008h, 000h, 0ffh, 076h, 0fch, 050h ; 0x1170
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x117a 9a +st3 -> (1,0x156c) EMITTED
        DB 083h                                        ; 0x117f
        DB 0c4h, 008h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 08bh, 046h, 0fah, 005h, 008h, 001h, 0ffh, 076h ; 0x1180
        DB 0fch, 050h                                  ; 0x1190
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x1192 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 0b8h, 001h, 000h, 08dh, 066h, 0feh ; 0x1197
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x11a0
FN11a4:
        DB 055h, 08bh, 0ech, 0b8h, 004h, 000h          ; 0x11a4
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x11aa 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x11af
        DB 08bh, 076h, 004h, 066h, 0a1h, 06ch, 007h, 066h, 089h, 046h, 0fch, 033h, 0c9h, 0ebh, 018h, 0c4h ; 0x11b0
        DB 05eh, 0fch, 026h, 039h, 077h, 006h, 075h, 009h, 08bh, 056h, 0feh, 08bh, 046h, 0fch, 05eh, 0c9h ; 0x11c0
        DB 0c3h, 081h, 046h, 0fch, 0d0h, 006h, 041h, 03bh, 00eh, 070h, 007h, 07ch, 0e2h, 033h, 0d2h, 033h ; 0x11d0
        DB 0c0h, 05eh, 0c9h, 0c3h                      ; 0x11e0
FN11e4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x11e4
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x11f0 9a +st3 -> (1,0x41cb) EMITTED
        DB 083h, 03eh, 070h, 007h, 000h, 07eh, 00ch, 0c4h, 01eh, 06ch, 007h ; 0x11f5
        DB 026h, 08bh, 047h, 004h, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x1200
FN120e:
        DB 08ch, 0d0h                                  ; 0x120e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1210
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x121b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 0e8h, 07eh, 0ffh, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x1220; e8 -> 0x11a4 intra-cell
        DB 083h, 07eh, 0fah, 000h, 074h, 00eh, 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 002h, 08dh, 066h, 0feh ; 0x1230
        DB 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1240
FN124d:
        DB 08ch, 0d0h, 090h                            ; 0x124d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1250
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x125a 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh                                        ; 0x125f
        DB 04eh, 006h, 066h, 0a1h, 06ch, 007h, 066h, 089h, 046h, 0fah, 033h, 0d2h, 0ebh, 01dh, 0c4h, 05eh ; 0x1260
        DB 0fah, 026h, 039h, 04fh, 004h, 075h, 00eh, 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 006h, 08dh, 066h ; 0x1270
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 081h, 046h, 0fah, 0d0h, 006h, 042h, 03bh, 016h, 070h, 007h, 07ch ; 0x1280
        DB 0ddh, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1290
FN129a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x129a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x12a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x12a6 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0c9h, 033h, 0f6h                ; 0x12ab
        DB 0e9h, 086h, 000h, 0c4h, 05eh, 006h, 026h, 08ah, 007h, 098h, 03dh, 030h, 000h, 07ch, 01ah, 0c4h ; 0x12b0
        DB 05eh, 006h, 026h, 08ah, 007h, 098h, 03dh, 039h, 000h, 07fh, 00eh, 0c4h, 05eh, 006h, 026h, 08ah ; 0x12c0
        DB 007h, 098h, 005h, 0d0h, 0ffh, 08bh, 0d0h, 0ebh, 053h, 0c4h, 05eh, 006h, 026h, 08ah, 007h, 098h ; 0x12d0
        DB 03dh, 041h, 000h, 07ch, 01ah, 0c4h, 05eh, 006h, 026h, 08ah, 007h, 098h, 03dh, 046h, 000h, 07fh ; 0x12e0
        DB 00eh, 0c4h, 05eh, 006h, 026h, 08ah, 007h, 098h, 005h, 0c9h, 0ffh, 08bh, 0d0h, 0ebh, 02dh, 0c4h ; 0x12f0
        DB 05eh, 006h, 026h, 08ah, 007h, 098h, 03dh, 061h, 000h, 07ch, 01ah, 0c4h, 05eh, 006h, 026h, 08ah ; 0x1300
        DB 007h, 098h, 03dh, 066h, 000h, 07fh, 00eh, 0c4h, 05eh, 006h, 026h, 08ah, 007h, 098h, 005h, 0a9h ; 0x1310
        DB 0ffh, 08bh, 0d0h, 0ebh, 007h, 08bh, 0c1h, 05eh, 01fh, 05dh, 04dh, 0cbh, 08bh, 0c1h, 0c1h, 0e0h ; 0x1320
        DB 004h, 003h, 0c2h, 08bh, 0c8h, 0ffh, 046h, 006h, 046h, 083h, 0feh, 004h, 00fh, 08ch, 073h, 0ffh ; 0x1330
        DB 08bh, 0c1h, 05eh, 01fh, 05dh, 04dh, 0cbh    ; 0x1340
FN1347:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1347
        DB 0d8h, 0b8h, 004h, 000h                      ; 0x1350
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1354 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 04eh, 006h, 08bh, 076h, 008h    ; 0x1359
        DB 033h, 0d2h, 066h, 0a1h, 06ch, 007h, 066h, 089h, 046h, 0fah, 0ebh, 026h, 0c4h, 05eh, 0fah, 026h ; 0x1360
        DB 039h, 04fh, 004h, 075h, 017h, 0c4h, 05eh, 0fah, 026h, 039h, 077h, 006h, 075h, 00eh, 0c4h, 05eh ; 0x1370
        DB 0fah, 026h, 08bh, 007h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 042h, 081h, 046h, 0fah ; 0x1380
        DB 0d0h, 006h, 03bh, 016h, 070h, 007h, 07ch, 0d4h, 0b8h, 001h, 000h, 05eh, 08dh, 066h, 0feh, 01fh ; 0x1390
        DB 05dh, 04dh, 0cbh                            ; 0x13a0
FN13a3:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x13a3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x13b0 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 04eh, 006h, 066h, 0a1h, 06ch, 007h, 066h, 089h, 046h, 0fah ; 0x13b5
        DB 033h, 0d2h, 0ebh, 019h, 0c4h, 05eh, 0fah, 026h, 039h, 04fh, 004h, 075h, 00ah, 0b8h, 001h, 000h ; 0x13c0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 081h, 046h, 0fah, 0d0h, 006h, 042h, 03bh, 016h, 070h ; 0x13d0
        DB 007h, 07ch, 0e1h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x13e0
FN13ec:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x13ec
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x13f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x13f9 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h                                  ; 0x13fe
        DB 08bh, 076h, 006h, 08bh, 07eh, 008h, 066h, 0a1h, 06ch, 007h, 066h, 089h, 046h, 0fah, 033h, 0d2h ; 0x1400
        DB 0ebh, 01ah, 0c4h, 05eh, 0fah, 026h, 039h, 077h, 004h, 075h, 00bh, 0c4h, 05eh, 0fah, 026h, 039h ; 0x1410
        DB 07fh, 006h, 075h, 002h, 0ebh, 00ch, 081h, 046h, 0fah, 0d0h, 006h, 042h, 03bh, 016h, 070h, 007h ; 0x1420
        DB 07ch, 0e0h, 03bh, 016h, 070h, 007h, 07ch, 002h, 0ebh, 015h, 033h, 0d2h, 066h, 0a1h, 06ch, 007h ; 0x1430
        DB 066h, 089h, 046h, 0f6h, 0ebh, 019h, 042h, 08bh, 0c2h, 03bh, 006h, 070h, 007h, 07ch, 00bh, 033h ; 0x1440
        DB 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 081h, 046h, 0f6h, 0d0h, 006h, 066h ; 0x1450
        DB 08bh, 046h, 0f6h, 066h, 03bh, 046h, 0fah, 075h, 0ddh, 0ebh, 01dh, 0ffh, 076h, 0f8h, 0ffh, 076h ; 0x1460
        DB 0f6h, 08bh, 046h, 0f6h, 005h, 0d0h, 006h, 0ffh, 076h, 0f8h, 050h, 0b9h, 0d0h, 006h ; 0x1470
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x147e 9a +st3 -> (1,0x480f) EMITTED
        DB 081h, 046h, 0f6h, 0d0h, 006h, 042h, 08bh, 0c2h, 03bh, 006h, 070h, 007h, 07ch ; 0x1483
        DB 0dah, 0ffh, 00eh, 070h, 007h, 0b8h, 001h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1490
        DB 0cbh                                        ; 0x14a0
FN14a1:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x14a1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x14ae 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 04eh, 006h, 08bh, 076h, 008h, 033h, 0d2h, 066h, 0a1h, 06ch, 007h ; 0x14b3
        DB 066h, 089h, 046h, 0fah, 0ebh, 030h, 0c4h, 05eh, 0fah, 026h, 039h, 04fh, 004h, 075h, 021h, 0c4h ; 0x14c0
        DB 05eh, 0fah, 026h, 039h, 077h, 006h, 075h, 018h, 0c4h, 05eh, 0fah, 026h, 0c7h, 007h, 001h, 000h ; 0x14d0
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x14e0
        DB 042h, 081h, 046h, 0fah, 0d0h, 006h, 03bh, 016h, 070h, 007h, 07ch, 0cah, 05eh, 08dh, 066h, 0feh ; 0x14f0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1500
FN1504:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x1504
        DB 000h                                        ; 0x1510
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1511 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 0e8h, 088h, 0fch, 083h, 0c4h, 002h, 089h ; 0x1516; e8 -> 0x11a4 intra-cell
        DB 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 00ah, 0c4h, 05eh, 0fah, 08bh ; 0x1520
        DB 046h, 008h, 026h, 089h, 047h, 002h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 000h ; 0x1530
FN153e:
@Op2_153e$qnv LABEL BYTE
        PUBLIC @Op2_153e$qnv
        DB 08ch    ; 0x153e (mint @Op2_153e$qnv)
        DB 0d0h    ; 0x153f
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 001h ; 0x1540
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x154b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 046h, 0fdh, 000h, 066h, 068h, 004h, 001h, 000h, 000h, 016h, 08dh, 086h, 0f8h, 0feh, 050h ; 0x1550
        DB 068h, 080h, 000h, 066h, 068h, 055h, 052h, 04ch, 073h ; 0x1560
        CALL    FAR PTR @Op33_095d$qnv                 ; 0x1569 9a +st3 -> (33,0x095d) EMITTED
        DB 083h, 0c4h                                  ; 0x156e
        DB 00eh, 080h, 0beh, 0f8h, 0feh, 000h, 074h, 004h, 0c6h, 046h, 0fdh, 001h, 08ah, 046h, 0fdh, 08dh ; 0x1570
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x1580
FN1586:
@Op2_1586$qnv LABEL BYTE
        PUBLIC @Op2_1586$qnv
        DB 08ch    ; 0x1586 (mint @Op2_1586$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h    ; 0x1587
        DB 033h, 0c0h                                  ; 0x1590
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1592 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1597
        DB 090h, 00eh, 0e8h, 049h, 0ebh, 083h, 0c4h, 004h, 08bh, 0f0h, 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh ; 0x15a0
        DB 0cbh                                        ; 0x15b0
FN15b1:
@Op2_15b1$qnv LABEL BYTE
        PUBLIC @Op2_15b1$qnv
        DB 08ch    ; 0x15b1 (mint @Op2_15b1$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x15b2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x15bd 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 00fh, 0bfh, 046h, 00ch, 066h, 050h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x15c2
        DB 076h, 006h, 066h, 068h, 055h, 052h, 04ch, 073h ; 0x15d0
        CALL    FAR PTR @Op33_095d$qnv                 ; 0x15d8 9a +st3 -> (33,0x095d) EMITTED
        DB 083h, 0c4h, 00eh                            ; 0x15dd
        DB 0c4h, 05eh, 008h, 026h, 080h, 03fh, 000h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h ; 0x15e0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x15f0
FN15f4:
@Op2_15f4$qnv LABEL BYTE
        PUBLIC @Op2_15f4$qnv
        DB 08ch    ; 0x15f4 (mint @Op2_15f4$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h    ; 0x15f5
        DB 001h                                        ; 0x1600
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1601 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 066h, 068h, 004h, 001h, 000h, 000h, 016h ; 0x1606
        DB 08dh, 086h, 0fah, 0feh, 050h, 0ffh, 076h, 006h, 066h, 068h, 055h, 052h, 04ch, 073h ; 0x1610
        CALL    FAR PTR @Op33_095d$qnv                 ; 0x161e 9a +st3 -> (33,0x095d) EMITTED
        DB 083h, 0c4h, 00eh, 080h, 0beh, 0fah, 0feh, 000h, 074h, 010h, 016h, 08dh, 086h ; 0x1623
        DB 0fah, 0feh, 050h, 090h, 00eh, 0e8h, 0b6h, 0eah, 083h, 0c4h, 004h, 08bh, 0f0h, 08bh, 0c6h, 05eh ; 0x1630
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x1640
FN1647:
@Op2_1647$qnv LABEL BYTE
        PUBLIC @Op2_1647$qnv
        DB 08ch    ; 0x1647 (mint @Op2_1647$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh    ; 0x1648
        DB 0d8h, 033h, 0c0h                            ; 0x1650
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1653 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 090h, 00eh, 0e8h, 09ah, 0ebh ; 0x1658
        DB 08bh, 0f0h, 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x1660
FN1669:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1669
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x1670
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1675 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 090h, 00eh, 0e8h          ; 0x167a
        DB 078h, 0ebh, 08bh, 0f0h, 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x1680
FN168b:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x168b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1690
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1697 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 066h                      ; 0x169c
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0c9h, 0eah, 083h, 0c4h ; 0x16a0
        DB 008h, 08bh, 0f0h, 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x16b0
FN16ba:
@Op2_16ba$qnv LABEL BYTE
        PUBLIC @Op2_16ba$qnv
        DB 08ch    ; 0x16ba (mint @Op2_16ba$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh    ; 0x16bb
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x16c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x16c6 9a +st3 -> (1,0x41cb) EMITTED
        DB 01eh, 068h, 0a4h, 007h, 0ffh                ; 0x16cb
        DB 076h, 008h, 0ffh, 076h, 006h                ; 0x16d0
        CALL    FAR PTR @Op22_0c76$qnv                 ; 0x16d5 9a +st3 -> (22,0x0c76) EMITTED
        DB 083h, 0c4h, 008h, 0a3h, 0a2h, 007h          ; 0x16da
        DB 083h, 03eh, 0a2h, 007h, 000h, 074h, 044h, 06ah, 031h, 01eh, 068h, 0ach, 007h, 0ffh, 036h, 0a2h ; 0x16e0
        DB 007h, 0ffh, 076h, 008h, 0ffh, 076h, 006h    ; 0x16f0
        CALL    FAR PTR @Op22_0afe$qnv                 ; 0x16f7 9a +st3 -> (22,0x0afe) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h                      ; 0x16fc
        DB 05eh, 00ah, 026h, 089h, 057h, 002h, 026h, 089h, 007h, 06ah, 032h, 01eh, 068h, 0c1h, 007h, 0ffh ; 0x1700
        DB 036h, 0a2h, 007h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1710
        CALL    FAR PTR @Op22_0afe$qnv                 ; 0x1719 9a +st3 -> (22,0x0afe) EMITTED
        DB 083h, 0c4h                                  ; 0x171e
        DB 00ch, 0c4h, 05eh, 00eh, 026h, 089h, 057h, 002h, 026h, 089h, 007h, 0a1h, 0a2h, 007h, 01fh, 05dh ; 0x1720
        DB 04dh, 0cbh                                  ; 0x1730
FN1732:
@Op2_1732$qnv LABEL BYTE
        PUBLIC @Op2_1732$qnv
        DB 08ch    ; 0x1732 (mint @Op2_1732$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1733
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x173e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 007h, 002h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x1743
        DB 047h, 002h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 004h, 000h, 000h, 0c4h, 05eh, 006h ; 0x1750
        DB 026h, 0c6h, 047h, 006h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 007h, 000h, 01fh, 05dh, 04dh ; 0x1760
        DB 0cbh                                        ; 0x1770
FN1771:
@Op2_1771$qnv LABEL BYTE
        PUBLIC @Op2_1771$qnv
        DB 08ch    ; 0x1771 (mint @Op2_1771$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 044h, 000h    ; 0x1772
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x177e 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 0bah, 050h, 00eh, 0e8h, 0a6h, 0ffh, 083h, 0c4h, 004h, 0c7h ; 0x1783; e8 -> 0x1732 intra-cell
        DB 046h, 0bch, 001h, 000h, 0c7h, 046h, 0beh, 00fh, 027h, 08ah, 046h, 012h, 088h, 046h, 0c0h, 016h ; 0x1790
        DB 08dh, 046h, 0bah, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x17a0
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x17b0
        CALL    FAR PTR @Op4_0717$qnv                  ; 0x17b6 9a +st3 -> (4,0x0717) EMITTED
        DB 083h, 0c4h, 010h, 08dh, 066h                ; 0x17bb
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x17c0

SEG02C  ENDS
        END
