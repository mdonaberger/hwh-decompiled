; O25_1582.ASM - MAIN16.DLL ord-25 cell [0x1582,0x1730) (430 B of 6788; seg 25 gid 0x10c0, fns [0x163a,0x1702) + runs [0x1582,0x163a) + [0x1702,0x1730)).
; Segment md5 fcd1c562a6203fac8df0f62ab6f6d9ad. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 22: st2 x2, st2+add x4, st3 x12, st5 x4.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds).
; The segment carries ZERO alg3 WIN87EM sites (manifest census 0) and 0
; import record(s), ALL PARKED (USER names resolved from IMPORT.LIB IMPDEF):
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG25C block in
; S27CUT-A.RSP directly after the wave-W2A block (after O41_140F.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG25C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1582 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2b, org run 20261023-2328, lane WaveW2b.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op25_163a$qnv@0x163a


        .286

        EXTRN   @Op1_2c65$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op54_0eeb$qnv:FAR
        EXTRN   @Op54_0f2e$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   @Op34_1668$qnv:FAR

SEG25C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG25C

        PUBLIC  @Op25_163a$qnv

        DB 0cah, 0ffh, 075h, 032h, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h; 0x1582
        DB 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 016h, 08dh, 046h, 0c8h, 050h      ; 0x1590 | st5@ (8,0x1bf3) park @0x1593; st2@ (8,0x1bf3) park @0x1590
        CALL   FAR PTR @Op54_0f2e$qnv                                                        ; 0x159d st3@ (54,0xf2e) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 046h, 0c8h, 016h, 050h, 068h, 000h, 000h, 068h, 0bfh, 01bh; 0x15a2 | st2@ (8,0x1bbf) park @0x15ab
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x15b0 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 016h, 08dh, 046h, 0eeh, 050h                                   ; 0x15b5
        CALL   FAR PTR @Op34_1668$qnv                                                       ; 0x15bd st3@ (34,0x1668) EMITTED
        DB 083h, 0c4h, 004h, 0c7h, 046h, 0dch, 00eh, 000h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh; 0x15c2
        DB 076h, 008h, 0ffh, 076h, 006h                                                     ; 0x15d0
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x15d5 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x15da
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x15e8
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x15f1 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x15f6
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x1604
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h; 0x1612 | st3@ (8,0x1c29) park @0x1616
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h; 0x1620
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh           ; 0x162e
@Op25_163a$qnv:
        DB 0b8h, 0ffh                                                                       ; 0x163a | st2@ (57,0x1d6a) park @0x163b; st5@ (25,0x1616) park @0x1638
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 036h, 000h                  ; 0x163c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1647 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x164c | st5@ (25,0x1624) park @0x1650; st2@ (25,0x0000) park @0x164d
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1652 st3@ (55,0x0) EMITTED
        DB 016h, 08dh, 046h, 0d0h, 050h, 016h, 08dh, 046h, 0d2h, 050h, 016h, 08dh, 046h, 0d4h; 0x1657
        DB 050h, 016h, 08dh, 046h, 0d8h, 050h, 01eh, 068h, 09bh, 01dh, 0c4h, 05eh, 006h, 026h; 0x1665
        DB 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h                                          ; 0x1673
        CALL   FAR PTR @Op1_2c65$qnv                                                         ; 0x167a st3@ (1,0x2c65) EMITTED
        DB 083h, 0c4h, 018h, 089h, 046h, 0ceh, 083h, 07eh, 0ceh, 004h, 074h, 032h, 066h, 06ah; 0x167f
        DB 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h; 0x168d | st5@ (8,0x1a05) park @0x1698; st2@ (8,0x1a05) park @0x1695
        DB 06ah, 000h, 016h, 08dh, 046h, 0cch, 050h                                          ; 0x169b
        CALL   FAR PTR @Op54_0eeb$qnv                                                        ; 0x16a2 st3@ (54,0xeeb) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 046h, 0cch, 016h, 050h, 068h, 000h, 000h, 068h, 0d1h, 019h; 0x16a7 | st2@ (8,0x19d1) park @0x16b0
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x16b5 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 06ah, 022h                                                      ; 0x16ba
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x16bf st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 026h, 0c7h; 0x16c4
        DB 046h, 0e8h, 00eh, 000h, 0ffh, 076h, 0d0h, 0ffh, 076h, 0d2h, 0ffh, 076h, 0fch, 0ffh; 0x16d2
        DB 076h, 0fah, 00eh, 0e8h, 06fh, 0f5h, 083h, 0c4h, 008h, 066h, 036h, 083h, 02eh, 010h; 0x16e0
        DB 000h, 003h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h; 0x16ee
        DB 0fah, 089h, 056h, 0cah, 089h, 046h, 0c8h, 0c4h, 05eh, 0c8h, 066h, 08bh, 046h, 0d8h; 0x16fc
        DB 066h, 026h, 089h, 047h, 01eh, 0c4h, 05eh, 0c8h, 066h, 08bh, 046h, 0d4h, 066h, 026h; 0x170a
        DB 089h, 047h, 01ah, 08bh, 056h, 0cah, 08bh, 046h, 0c8h, 08bh, 05eh, 0dch, 036h, 089h; 0x1718
        DB 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                        ; 0x1726

SEG25C  ENDS
        END
