; O12_1199.ASM - MAIN16.DLL ord-12 cell [0x1199,0x13b0) (535 B of 8139; seg 12 gid 0x1058, fn [0x1199,0x11bc) + fn [0x11bc,0x11df) + fn [0x11df,0x11fb) + fn [0x11fb,0x1217) + fn [0x1217,0x1236) + fn [0x1236,0x1271) + fn [0x12de,0x1374) + run [0x1271,0x12de) + tail run [0x1374,0x13b0) - BYTE at the odd seam).
; Segment md5 cb71a503d44326a33c103b3e897d52cc. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 40: st2 x8, st3 x26, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG12C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG12C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1199 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.
; MINTS 004-recw3b (fn=1, data=0, record-demand asserted):
;   @Op12_1236$qnv@0x1236


        .286

        EXTRN   @Op6_1943$qnv:FAR

SEG12C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG12C

        PUBLIC  @Op12_1236$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1199 | st3@ (1,0x4106) park @0x11a6; st2@ (57,0x0620) park @0x119a
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 043h, 026h, 08bh, 047h, 041h ; 0x11a7
        DB 005h, 030h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x11b5 | st2@ (57,0x0620) park @0x11bd
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h ; 0x11c3 | st3@ (1,0x4106) park @0x11c9
        DB 08bh, 057h, 043h, 026h, 08bh, 047h, 041h, 005h, 030h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x11d1
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x11df | st3@ (1,0x4106) park @0x11ec; st2@ (57,0x0620) park @0x11e0
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 037h, 01fh, 05dh, 04dh, 0cbh ; 0x11ed
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x11fb | st3@ (1,0x4106) park @0x1208; st2@ (57,0x0620) park @0x11fc
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 035h, 01fh, 05dh, 04dh, 0cbh ; 0x1209
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1217 | st3@ (1,0x4106) park @0x1224; st2@ (57,0x0620) park @0x1218
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 037h, 01fh ; 0x1225
        DB 05dh, 04dh, 0cbh                                                                  ; 0x1233
@Op12_1236$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h                  ; 0x1236 | st2@ (57,0x0620) park @0x1237
        DB 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 08ah, 046h, 00ah, 026h, 088h ; 0x1241 | st3@ (1,0x4106) park @0x1243
        DB 047h, 03eh, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 03eh, 000h, 075h, 012h, 0c4h, 05eh ; 0x124f
        DB 006h, 026h, 0c7h, 047h, 03bh, 019h, 0fch, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 039h ; 0x125d
        DB 019h, 0fch, 01fh, 05dh, 04dh, 0cbh ; 0x126b
; MINTS T3Ledger16 (readout 023): @Op12_1271$qnv - additive home at
; the standing row start (zero image bytes).
        PUBLIC  @Op12_1271$qnv
@Op12_1271$qnv:
        DD     FAR PTR @Op6_1943$qnv ; 0x1271 st3@ (6,0x1943) EMITTED
        DB 000h, 000h, 000h, 000h ; 0x1275
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x1279 | st3@ (19,0x1777) park @0x1285; st3@ (19,0x167c) park @0x1281; st3@ (19,0x162a) park @0x127d; st3@ (12,0x05d4) park @0x1279
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1287 | st3@ (12,0x0ce3) park @0x1291; st3@ (12,0x0ff0) park @0x128d; st3@ (19,0x1795) park @0x1289
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x1295 | st3@ (4,0x2908) park @0x1296
        DB 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x12a3 | st3@ (4,0x294a) park @0x12a4
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x12b1 | st3@ (4,0x294a) park @0x12b2
        DB 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x12bf | st5@ (12,0x1296) park @0x12cc
        DB 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h ; 0x12cd | st5@ (12,0x12a4) park @0x12d4
        DB 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x12db | st2@ (57,0x073e) park @0x12df; st5@ (12,0x12b2) park @0x12dc
        DB 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah ; 0x12e9 | st5@ (12,0x12c0) park @0x12f4; st2@ (12,0x1296) park @0x12f1; st3@ (1,0x4106) park @0x12ec
        DB 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x12f7 | st3@ (55,0x0000) park @0x12f7
        DB 00ah, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x1305 | st3@ (34,0x0fa8) park @0x130c
        DB 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h ; 0x1313
        DB 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h ; 0x1321 | st3@ (34,0x1486) park @0x1324
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 056h ; 0x132f | st3@ (34,0x0fa8) park @0x1334
        DB 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h, 06ah, 002h, 016h ; 0x133d
        DB 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h ; 0x134b | st3@ (34,0x0f3c) park @0x1350
        DB 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h ; 0x1359
        DB 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh ; 0x1367 | st3@ (4,0x2908) park @0x1374
        DB 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h ; 0x1375 | st3@ (4,0x294a) park @0x137e
        DB 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h ; 0x1383 | st3@ (4,0x294a) park @0x138c
        DB 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h ; 0x1391
        DB 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h ; 0x139f | st5@ (12,0x1374) park @0x13a6
        DB 000h, 0ffh, 0ffh                                ; 0x13ad | st5@ (12,0x138c) park @0x13ae

SEG12C  ENDS
        END
