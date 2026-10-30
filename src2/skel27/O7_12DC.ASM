; O7_12DC.ASM - MAIN16.DLL ord-7 cell [0x12dc,0x1406) (298 B of 6316; seg 7 gid 0x1030, THE MINT CELL - fns [0x12dc,0x1334) @Op7_12dc/[0x1334,0x138d) @Op7_1334/[0x138d,0x13a2) @Op7_138d + run [0x13a2,0x13ae) + fn [0x13ae,0x1406) @Op7_13ae).
; Segment md5 481e9c5ec6e1e05b08a1bfacbe2032eb. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 19: st2 x4, st2+add x3, st3 x12; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op7_12dc$qnv@0x12dc, @Op7_1334$qnv@0x1334, @Op7_138d$qnv@0x138d, @Op7_13ae$qnv@0x13ae.
; MINTS (the landed-EMITTED law; the O10_14DF/O5_0000 precedents): the landed
; ord-24 T-cells carry five real CALL FAR PTR rows into this segment --
; T025C575 @0x0290 -> (7,0x12dc), T025C575 @0x052c -> (7,0x1334),
; T0575878 @0x0800 -> (7,0x138d), T0878D13 @0x0c94 -> (7,0x13ae),
; T0878D13 @0x0cf2 -> (7,0x1406) -- which bind today to the inert EXT27A/EXT27AV
; scaffold PUBLICs.  The landing MINTS the real offset-pinned PUBLICs at those
; exact offsets (exact scaffold spellings); the five scaffold trios retire at
; wiring (EXT27A.ASM 302-316, EXT27AV.ASM 284-298) -- duplicate-public fatal
; otherwise.  The other 405 inbound records are parked-debt / not-yet-landed
; sources (G2 ledger, zero demand today).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG07C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG07C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x12dc even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.

        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op6_1a6f$qnv:FAR

SEG07C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG07C

        PUBLIC  @Op7_12dc$qnv
        PUBLIC  @Op7_1334$qnv
        PUBLIC  @Op7_138d$qnv
        PUBLIC  @Op7_13ae$qnv

@Op7_12dc$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x12dc | st2@ (57,0x04e4) park @0x12dd
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x12e8 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 006h                              ; 0x12ed
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x12f6 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 01ch, 0ffh; 0x12fb
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h; 0x1309 | st3@ (29,0x18d0) park @0x130f
        DB 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0aah, 013h, 066h; 0x1317 | st2@ (7,0x13a2) park @0x131d
        DB 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh; 0x1325
        DB 0cbh                                                                              ; 0x1333
@Op7_1334$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x1334 | st2@ (57,0x04e4) park @0x1335
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1340 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x1345
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x1353 | st2@ (7,0x13a2) park @0x135d
        DB 007h, 0aah, 013h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh; 0x1361 | st3@ (29,0x191a) park @0x136d
        DB 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x136f
        DB 0ffh, 076h, 006h                                                                  ; 0x137d
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x1380 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x1385
@Op7_138d$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x138d | st2@ (57,0x04e4) park @0x138e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1399 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x139e
; MINTS TQ2Ledger16 (readout 027): @Op7_13a2$qnv - additive home at
; the standing row start (zero image bytes).
        PUBLIC  @Op7_13a2$qnv
@Op7_13a2$qnv:
        DD     FAR PTR @Op6_1a6f$qnv                                                        ; 0x13a2 st3@ (6,0x1a6f) EMITTED
        DB 000h, 000h, 000h, 000h                                                           ; 0x13a6
        DD     FAR PTR @Op7_1334$qnv                                                        ; 0x13aa st3@ (7,0x1334) EMITTED
@Op7_13ae$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x13ae | st2@ (57,0x04e4) park @0x13af
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x13ba st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 008h                              ; 0x13bf
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x13c8 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 01ch, 0ffh; 0x13cd
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h; 0x13db | st3@ (29,0x18d0) park @0x13e1
        DB 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 067h, 014h, 066h; 0x13e9 | st2@ (7,0x145f) park @0x13ef
        DB 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh; 0x13f7
        DB 0cbh                                                                              ; 0x1405

SEG07C  ENDS
        END
