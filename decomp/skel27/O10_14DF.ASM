; O10_14DF.ASM - MAIN16.DLL ord-10 cell [0x14df,0x1622) (323 B of 5666; seg 10 gid 0x1048, mint fns [0x14df,0x1583)/[0x1599,0x15e2) + run + fn; mints the ord-26 T349A64 inbound anchors (EMITTED) - EXT27AM scaffolds retire at wiring).
; Segment md5 56a9c9d3bca5e6f91792603be698a177. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 10: st2 x3, st3 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op10_14df$qnvt1@0x14df, @Op10_1599$quc@0x1599.
; The landed ord-26 consumer (T349A64.ASM, EMITTED far-call
; fixups at its 0x08c2/0x08f7) binds these through the
; EXT27AM inert scaffolds today - the two EXT27AM scaffold
; rows retire when this cell set wires (the G2 re-bind;
; spelling exact, /ml case-sensitive).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG10C block in
; S27CUT-A/B.RSP directly after the wave-W1B block (after O54_0EA8.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG10C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x14df ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2a, org run 20261023-2235, lane WaveW2a.

        .286

        EXTRN   @Op1_0f52$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_1668$qnv:FAR

SEG10C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG10C

        PUBLIC  @Op10_14df$qnvt1
        PUBLIC  @Op10_1599$quc

@Op10_14df$qnvt1:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00eh, 000h      ; 0x14df | st2@ (57,0x05ea) park @0x14e0
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x14ec st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                ; 0x14f1
        CALL   FAR PTR @Op1_0f52$qnv                                                         ; 0x14f7 st3@ (1,0xf52) EMITTED
        DB 083h, 0c4h, 004h, 066h, 00fh, 0b7h, 0c0h, 066h, 089h, 046h, 0fah, 0ffh, 076h, 00ch; 0x14fc
        DB 0ffh, 076h, 00ah                                                                  ; 0x150a
        CALL   FAR PTR @Op1_0f52$qnv                                                         ; 0x150d st3@ (1,0xf52) EMITTED
        DB 083h, 0c4h, 004h, 066h, 00fh, 0b7h, 0c0h, 066h, 089h, 046h, 0f6h, 0c6h, 046h, 0f1h; 0x1512
        DB 000h, 066h, 08bh, 046h, 0f6h, 066h, 03bh, 046h, 0fah, 07fh, 064h, 0c4h, 05eh, 006h; 0x1520
        DB 003h, 05eh, 0f6h, 026h, 08ah, 007h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x152e | st3@ (10,0x1599) park @0x1536
        DB 002h, 00ah, 0c0h, 074h, 04eh, 066h, 0c7h, 046h, 0f2h, 000h, 000h, 000h, 000h, 0ebh; 0x153c
        DB 004h, 066h, 0ffh, 046h, 0f2h, 066h, 08bh, 046h, 0f2h, 066h, 03bh, 046h, 0f6h, 07dh; 0x154a
        DB 028h, 0c4h, 05eh, 006h, 003h, 05eh, 0f2h, 026h, 08ah, 007h, 050h, 00eh, 0e8h, 02dh; 0x1558
        DB 0fdh, 083h, 0c4h, 002h, 050h, 0c4h, 05eh, 00ah, 003h, 05eh, 0f2h, 026h, 08ah, 007h; 0x1566
        DB 050h, 00eh, 0e8h, 01bh, 0fdh, 083h, 0c4h, 002h, 05ah, 03ah, 0d0h, 074h, 0cah, 066h; 0x1574
        DB 08bh, 046h, 0f2h, 066h, 03bh, 046h, 0f6h, 075h, 004h, 0c6h, 046h, 0f1h, 001h, 08ah; 0x1582
        DB 046h, 0f1h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                              ; 0x1590
@Op10_1599$quc:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x1599 | st2@ (57,0x05ea) park @0x159a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x15a5 st3@ (1,0x4106) EMITTED
        DB 08ah, 046h, 006h, 050h, 00eh, 0e8h, 0feh, 0f7h, 083h, 0c4h, 002h, 00ah, 0c0h, 075h; 0x15aa
        DB 01eh, 08ah, 046h, 006h, 050h, 00eh, 0e8h, 0d7h, 0f8h, 083h, 0c4h, 002h, 00ah, 0c0h; 0x15b8
        DB 075h, 00fh, 08ah, 046h, 006h, 098h, 03dh, 0fah, 0ffh, 074h, 006h, 080h, 07eh, 006h; 0x15c6
        DB 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh; 0x15d4
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h      ; 0x15e2 | st2@ (57,0x05ea) park @0x15e3
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x15ef st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0fah, 0ffh, 076h; 0x15f4
        DB 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 046h, 0f9h, 083h, 0c4h, 004h, 0ffh, 076h, 008h; 0x1602
        DB 0ffh, 076h, 006h                                                                 ; 0x1610
        CALL   FAR PTR @Op34_1668$qnv                                                       ; 0x1613 st3@ (34,0x1668) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                       ; 0x1618

SEG10C  ENDS
        END
