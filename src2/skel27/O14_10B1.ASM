; O14_10B1.ASM - MAIN16.DLL ord-14 cell [0x10b1,0x1462) (945 B of 7953; seg 14 gid 0x1068, fn [0x10b1,0x10c6) + fn [0x10c6,0x10e1) + fn [0x10e1,0x1154) + tail run [0x1154,0x1462) - BYTE at the odd seam).
; Segment md5 54c773c0c859156a9d09401837326f38. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 47: st2 x3, st3 x44; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG14C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x10b1 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.
; MINTS 004-recw3b (fn=0, data=1, record-demand asserted):
;   @Op14_11b9$qnv@0x11b9


        .286

SEG14C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG14C

        PUBLIC  @Op14_11b9$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x10b1 | st3@ (1,0x4106) park @0x10be; st2@ (57,0x07b6) park @0x10b2
        DB 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x10bf | st2@ (57,0x07b6) park @0x10c7
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0bah, 0ffh, 0ffh, 0b8h ; 0x10cd | st3@ (1,0x4106) park @0x10d3
        DB 0ffh, 0ffh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x10db | st2@ (57,0x07b6) park @0x10e2
        DB 08eh, 0d8h, 0b8h, 010h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah ; 0x10e9 | st3@ (1,0x4106) park @0x10ef
        DB 066h, 0c7h, 046h, 0f6h, 000h, 000h, 000h, 000h, 0ebh, 057h, 066h, 08bh, 046h, 0f6h ; 0x10f7
        DB 066h, 089h, 046h, 0f2h, 066h, 0ffh, 076h, 0f2h, 08bh, 046h, 006h, 005h, 050h, 000h ; 0x1105
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h ; 0x1113 | st3@ (24,0x0ec1) park @0x1118
        DB 0f0h, 089h, 046h, 0eeh, 0c4h, 05eh, 0eeh, 026h, 039h, 077h, 01eh, 075h, 026h, 066h ; 0x1121
        DB 08bh, 046h, 0f6h, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 08bh, 046h, 006h ; 0x112f
        DB 005h, 050h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x113d | st3@ (24,0x0ec1) park @0x1145
        DB 008h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 066h, 0ffh, 046h, 0f6h, 0c4h ; 0x114b
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 054h, 066h, 03bh, 046h, 0f6h, 077h, 09bh, 01eh ; 0x1159
        DB 068h, 0b6h, 007h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 033h, 0d2h, 033h ; 0x1167 | st3@ (29,0x1a6d) park @0x116b
        DB 0c0h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 004h, 000h, 090h, 020h, 00ah ; 0x1175
        DB 000h, 0ffh, 0ffh, 000h, 000h, 041h, 063h, 074h, 069h, 06fh, 06eh, 020h, 02ah, 000h ; 0x1183 | st3@ (14,0x123f) park @0x1184
        DB 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 050h, 06fh, 073h, 065h ; 0x1191 | st3@ (14,0x11ff) park @0x1197
        DB 020h, 02ah, 000h, 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 045h ; 0x119f | st3@ (14,0x11b9) park @0x11a8
        DB 078h, 070h, 072h, 065h, 073h, 073h, 069h, 06fh, 06eh, 020h, 02ah, 000h            ; 0x11ad
@Op14_11b9$qnv:
        DB 028h, 000h                                                                        ; 0x11b9
        DB 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 032h, 000h, 03eh, 000h, 000h, 000h ; 0x11bb
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 007h, 000h, 007h, 000h ; 0x11c9
        DB 0ffh, 0ffh, 000h, 000h, 005h, 000h, 042h, 000h, 045h, 078h, 070h, 072h, 065h, 073h ; 0x11d7 | st3@ (21,0x0a64) park @0x11d7
        DB 073h, 069h, 06fh, 06eh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h ; 0x11e5 | st3@ (7,0x1036) park @0x11eb
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 020h, 000h ; 0x11f3
        DB 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02ch, 000h, 038h, 000h, 000h, 000h ; 0x1201
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 007h, 000h, 007h, 000h ; 0x120f
        DB 0ffh, 0ffh, 000h, 000h, 005h, 000h, 03ch, 000h, 050h, 06fh, 073h, 065h, 000h, 000h ; 0x121d | st3@ (27,0x1105) park @0x121d
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x122b | st3@ (7,0x1036) park @0x122b
        DB 000h, 000h, 000h, 000h, 000h, 000h, 03fh, 000h, 003h, 000h, 026h, 000h, 000h, 000h ; 0x1239
        DB 077h, 010h, 02eh, 000h, 03ah, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1247
        DB 000h, 000h, 000h, 000h, 010h, 000h, 010h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h ; 0x1255 | st3@ (15,0x1968) park @0x125d
        DB 03eh, 000h, 041h, 063h, 074h, 069h, 06fh, 06eh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1263 | st3@ (7,0x1036) park @0x126d
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x1271 | st3@ (14,0x1413) park @0x127d
        DB 000h, 000h, 020h, 000h, 0ffh, 0ffh, 000h, 000h, 02ch, 000h, 000h, 000h, 000h, 000h ; 0x127f | st3@ (4,0x2908) park @0x1283
; MINTS T3Ledger16 (readout 023): @Op14_128d$qnv - additive home at
; the standing row start (zero image bytes).
        PUBLIC  @Op14_128d$qnv
@Op14_128d$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x128d | st3@ (15,0x00ad) park @0x1299; st3@ (15,0x0235) park @0x1295; st3@ (14,0x129d) park @0x128d
        DB 000h, 000h, 010h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 03eh, 000h ; 0x129b
        DB 04ah, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x12a9
        DB 006h, 000h, 006h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 04eh, 000h, 044h, 079h ; 0x12b7 | st3@ (15,0x0235) park @0x12bb
        DB 06eh, 052h, 065h, 066h, 041h, 072h, 072h, 061h, 079h, 03ch, 045h, 078h, 070h, 072h ; 0x12c5
        DB 065h, 073h, 073h, 069h, 06fh, 06eh, 03eh, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h ; 0x12d3 | st3@ (4,0x2d35) park @0x12db
        DB 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x12e1
; MINTS T2Ledger16 (readout 022): @Op14_12ef$qnv - true-split at
; the additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op14_12ef$qnv
@Op14_12ef$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x12ef
; | st3@ (14,0x1a67) park @0x12fb; st3@ (14,0x1bef) park @0x12f7; st3@ (14,0x12ff) park @0x12ef
        DB 000h, 000h, 010h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 038h, 000h ; 0x12fd
        DB 044h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x130b
        DB 006h, 000h, 006h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 048h, 000h, 044h, 079h ; 0x1319 | st3@ (14,0x1bef) park @0x131d
        DB 06eh, 052h, 065h, 066h, 041h, 072h, 072h, 061h, 079h, 03ch, 050h, 06fh, 073h, 065h ; 0x1327
        DB 03eh, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h ; 0x1335 | st3@ (4,0x2d35) park @0x1337
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; pre-split piece
; MINTS T2Ledger16 (readout 022): @Op14_134b$qnv - true-split at
; the additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op14_134b$qnv
@Op14_134b$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h ; 0x1343
; | st3@ (14,0x135b) park @0x134b
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 010h, 000h, 003h, 000h ; 0x1351 | st3@ (14,0x150f) park @0x1357; st3@ (14,0x1697) park @0x1353
        DB 026h, 000h, 000h, 000h, 077h, 010h, 03ah, 000h, 046h, 000h, 000h, 000h, 000h, 000h ; 0x135f
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 006h, 000h, 006h, 000h, 0ffh, 0ffh ; 0x136d | st3@ (14,0x1697) park @0x1379
        DB 000h, 000h, 005h, 000h, 04ah, 000h, 044h, 079h, 06eh, 052h, 065h, 066h, 041h, 072h ; 0x137b
        DB 072h, 061h, 079h, 03ch, 041h, 063h, 074h, 069h, 06fh, 06eh, 03eh, 000h, 0ffh, 0ffh ; 0x1389 | st3@ (4,0x2d35) park @0x1395
        DB 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1397
        DB 000h, 000h, 000h, 000h ; pre-split piece
; MINTS T2Ledger16 (readout 022): @Op14_13a9$qnv - true-split at
; the additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op14_13a9$qnv
@Op14_13a9$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x13a5
; | st3@ (14,0x0d67) park @0x13b1; st3@ (14,0x13c1) park @0x13a9
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x13b3 | st3@ (14,0x10c6) park @0x13bd; st3@ (14,0x10b1) park @0x13b9; st3@ (14,0x0e9a) park @0x13b5
        DB 060h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02ch, 000h, 038h, 000h ; 0x13c1
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 019h, 000h ; 0x13cf
        DB 019h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 03ch, 000h, 041h, 063h, 074h, 06fh ; 0x13dd | st3@ (14,0x0d67) park @0x13df
        DB 072h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h ; 0x13eb | st3@ (7,0x1036) park @0x13ed
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 030h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x13f9 | st3@ (14,0x12ff) park @0x1403; st3@ (14,0x135b) park @0x13fd
        DB 040h, 000h, 0ffh, 0ffh, 000h, 000h, 050h, 000h, 000h, 000h, 000h, 000h, 00ch, 000h ; 0x1407 | st3@ (14,0x129d) park @0x1409
        DB 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 03ah, 000h, 046h, 000h, 000h, 000h ; 0x1415
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 005h, 000h, 005h, 000h ; 0x1423
        DB 0ffh, 0ffh, 000h, 000h, 005h, 000h, 04ah, 000h, 041h, 072h, 072h, 061h, 079h, 03ch ; 0x1431 | st3@ (15,0x1d91) park @0x1431
        DB 049h, 06eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06fh, 06eh, 03eh, 000h, 000h ; 0x143f
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x144d | st3@ (6,0x1beb) park @0x144d
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h        ; 0x145b

SEG14C  ENDS
        END
