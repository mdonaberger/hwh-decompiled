; O25_0667.ASM - MAIN16.DLL ord-25 cell [0x0667,0x09f3) (908 B of 6788; seg 25 gid 0x10c0, fns [0x0667,0x09f3)).
; Segment md5 fcd1c562a6203fac8df0f62ab6f6d9ad. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 28: st2 x2, st3 x25, st5 x1.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds).
; The segment carries ZERO alg3 WIN87EM sites (manifest census 0) and 0
; import record(s), ALL PARKED (USER names resolved from IMPORT.LIB IMPDEF):
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op25_0667$qnv@0x0667.
; The landed ord-24 consumer (T0575878.ASM, EMITTED far-call
; fixups at its 0x0666/0x07da) binds these through the EXT27A/
; EXT27AV inert scaffolds (EXT27A.ASM 344-349, EXT27AV.ASM
; 326-331) today - those scaffold rows retire when this cell
; set wires (the G2 re-bind; spelling exact, /ml
; case-sensitive).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG25C block in
; S27CUT-A.RSP directly after the wave-W2A block (after O41_140F.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG25C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0667 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2b, org run 20261023-2328, lane WaveW2b.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op13_10d4$qnv:FAR
        EXTRN   @Op18_1b5c$qnv:FAR
        EXTRN   @Op38_120c$qnv:FAR
        EXTRN   @Op49_0786$qnv:FAR

SEG25C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG25C

        PUBLIC  @Op25_0667$qnv

@Op25_0667$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 05ah, 000h      ; 0x0667 | st2@ (57,0x1d6a) park @0x0668
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0674 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                    ; 0x0679 | st5@ (25,0x0585) park @0x067f; st2@ (25,0x0000) park @0x067c
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0681 st3@ (55,0x0) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 010h, 000h, 00fh, 084h, 0aeh, 004h, 0c4h, 05eh; 0x0686
        DB 006h, 066h, 026h, 08bh, 047h, 014h, 066h, 089h, 046h, 0a4h, 0b9h, 00ch, 000h, 0bbh; 0x0694
        DB 05ch, 00bh, 066h, 02eh, 08bh, 007h, 066h, 03bh, 046h, 0a4h, 074h, 008h, 083h, 0c3h; 0x06a2
        DB 004h, 0e2h, 0f1h, 0e9h, 073h, 003h, 003h, 0c9h, 003h, 0d9h, 02eh, 0ffh, 067h, 018h; 0x06b0
        DB 06ah, 060h                                                                        ; 0x06be
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x06c0 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 074h, 021h, 0c7h; 0x06c5
        DB 046h, 0b4h, 00eh, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h; 0x06d3 | st3@ (14,0x0c86) park @0x06de
        DB 000h, 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 019h, 0c7h, 046h, 0b4h; 0x06e1
        DB 006h, 000h, 0ebh, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 0c4h, 05eh, 006h, 026h; 0x06ef
        DB 089h, 057h, 01ah, 026h, 089h, 047h, 018h, 0e9h, 03ch, 003h, 06ah, 042h            ; 0x06fd
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0709 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 00bh, 0c2h, 074h, 021h, 0c7h; 0x070e
        DB 046h, 0b4h, 01eh, 000h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 09ah, 0ffh, 0ffh, 000h; 0x071c | st3@ (33,0x08ee) park @0x0727
        DB 000h, 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 00fh, 0c7h, 046h, 0b4h; 0x072a
        DB 016h, 000h, 0ebh, 000h, 08bh, 056h, 0f4h, 08bh, 046h, 0f2h, 0c4h, 05eh, 006h, 026h; 0x0738
        DB 089h, 057h, 01ah, 026h, 089h, 047h, 018h, 0e9h, 0f3h, 002h, 06ah, 042h            ; 0x0746
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0752 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 00bh, 0c2h, 074h, 021h, 0c7h; 0x0757
        DB 046h, 0b4h, 02eh, 000h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh                       ; 0x0765
        CALL   FAR PTR @Op18_1b5c$qnv                                                       ; 0x076f st3@ (18,0x1b5c) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 00fh, 0c7h, 046h, 0b4h, 026h; 0x0774
        DB 000h, 0ebh, 000h, 08bh, 056h, 0f0h, 08bh, 046h, 0eeh, 0c4h, 05eh, 006h, 026h, 089h; 0x0782
        DB 057h, 01ah, 026h, 089h, 047h, 018h, 0e9h, 0aah, 002h, 06ah, 03fh                 ; 0x0790
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x079b st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0ech, 089h, 046h, 0eah, 00bh, 0c2h, 074h, 021h, 0c7h; 0x07a0
        DB 046h, 0b4h, 03eh, 000h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 09ah, 0ffh, 0ffh, 000h; 0x07ae | st3@ (15,0x18de) park @0x07b9
        DB 000h, 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 010h, 0c7h, 046h, 0b4h; 0x07bc
        DB 036h, 000h, 0ebh, 000h, 08bh, 056h, 0ech, 08bh, 046h, 0eah, 0c4h, 05eh, 006h, 026h; 0x07ca
        DB 089h, 057h, 01ah, 026h, 089h, 047h, 018h, 0e9h, 061h, 002h, 06ah, 020h            ; 0x07d8
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x07e4 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0e8h, 089h, 046h, 0e6h, 00bh, 0c2h, 074h, 021h, 0c7h; 0x07e9
        DB 046h, 0b4h, 04eh, 000h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h, 09ah, 0ffh, 0ffh, 000h; 0x07f7 | st3@ (27,0x10a4) park @0x0802
        DB 000h, 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 007h, 0c7h, 046h, 0b4h; 0x0805
        DB 046h, 000h, 0ebh, 000h, 08bh, 056h, 0e8h, 08bh, 046h, 0e6h, 0c4h, 05eh, 006h, 026h; 0x0813
        DB 089h, 057h, 01ah, 026h, 089h, 047h, 018h, 0e9h, 018h, 002h, 06ah, 022h            ; 0x0821
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x082d st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0e4h, 089h, 046h, 0e2h, 00bh, 0c2h, 074h, 021h, 0c7h; 0x0832
        DB 046h, 0b4h, 05eh, 000h, 0ffh, 076h, 0e4h, 0ffh, 076h, 0e2h, 09ah, 0ffh, 0ffh, 000h; 0x0840 | st3@ (30,0x1ace) park @0x084b
        DB 000h, 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 007h, 0c7h, 046h, 0b4h; 0x084e
        DB 056h, 000h, 0ebh, 000h, 08bh, 056h, 0e4h, 08bh, 046h, 0e2h, 0c4h, 05eh, 006h, 026h; 0x085c
        DB 089h, 057h, 01ah, 026h, 089h, 047h, 018h, 0e9h, 0cfh, 001h, 06ah, 028h            ; 0x086a
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0876 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0e0h, 089h, 046h, 0deh, 00bh, 0c2h, 074h, 021h, 0c7h; 0x087b
        DB 046h, 0b4h, 06eh, 000h, 0ffh, 076h, 0e0h, 0ffh, 076h, 0deh, 09ah, 0ffh, 0ffh, 000h; 0x0889 | st3@ (21,0x0a0c) park @0x0894
        DB 000h, 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 007h, 0c7h, 046h, 0b4h; 0x0897
        DB 066h, 000h, 0ebh, 000h, 08bh, 056h, 0e0h, 08bh, 046h, 0deh, 0c4h, 05eh, 006h, 026h; 0x08a5
        DB 089h, 057h, 01ah, 026h, 089h, 047h, 018h, 0e9h, 086h, 001h, 068h, 0b2h, 000h      ; 0x08b3
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x08c0 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0dch, 089h, 046h, 0dah, 00bh, 0c2h, 074h, 021h, 0c7h; 0x08c5
        DB 046h, 0b4h, 07eh, 000h, 0ffh, 076h, 0dch, 0ffh, 076h, 0dah                       ; 0x08d3
        CALL   FAR PTR @Op49_0786$qnv                                                       ; 0x08dd st3@ (49,0x786) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 017h, 0c7h, 046h, 0b4h, 076h; 0x08e2
        DB 000h, 0ebh, 000h, 08bh, 056h, 0dch, 08bh, 046h, 0dah, 0c4h, 05eh, 006h, 026h, 089h; 0x08f0
        DB 057h, 01ah, 026h, 089h, 047h, 018h, 0e9h, 03ch, 001h, 06ah, 022h                 ; 0x08fe
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0909 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0d8h, 089h, 046h, 0d6h, 00bh, 0c2h, 074h, 021h, 0c7h; 0x090e
        DB 046h, 0b4h, 08eh, 000h, 0ffh, 076h, 0d8h, 0ffh, 076h, 0d6h                       ; 0x091c
        CALL   FAR PTR @Op13_10d4$qnv                                                       ; 0x0926 st3@ (13,0x10d4) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 007h, 0c7h, 046h, 0b4h, 086h; 0x092b
        DB 000h, 0ebh, 000h, 08bh, 056h, 0d8h, 08bh, 046h, 0d6h, 0c4h, 05eh, 006h, 026h, 089h; 0x0939
        DB 057h, 01ah, 026h, 089h, 047h, 018h, 0e9h, 0f3h, 000h, 06ah, 046h                 ; 0x0947
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0952 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0d4h, 089h, 046h, 0d2h, 00bh, 0c2h, 074h, 021h, 0c7h; 0x0957
        DB 046h, 0b4h, 09eh, 000h, 0ffh, 076h, 0d4h, 0ffh, 076h, 0d2h, 09ah, 0ffh, 0ffh, 000h; 0x0965 | st3@ (48,0x0d7c) park @0x0970
        DB 000h, 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 00bh, 0c7h, 046h, 0b4h; 0x0973
        DB 096h, 000h, 0ebh, 000h, 08bh, 056h, 0d4h, 08bh, 046h, 0d2h, 0c4h, 05eh, 006h, 026h; 0x0981
        DB 089h, 057h, 01ah, 026h, 089h, 047h, 018h, 0e9h, 0aah, 000h, 06ah, 040h            ; 0x098f
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x099b st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0d0h, 089h, 046h, 0ceh, 00bh, 0c2h, 074h, 021h, 0c7h; 0x09a0
        DB 046h, 0b4h, 0aeh, 000h, 0ffh, 076h, 0d0h, 0ffh, 076h, 0ceh                       ; 0x09ae
        CALL   FAR PTR @Op38_120c$qnv                                                       ; 0x09b8 st3@ (38,0x120c) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 013h, 0c7h, 046h, 0b4h, 0a6h; 0x09bd
        DB 000h, 0ebh, 000h, 08bh, 056h, 0d0h, 08bh, 046h, 0ceh, 0c4h, 05eh, 006h, 026h, 089h; 0x09cb
        DB 057h, 01ah, 026h, 089h, 047h, 018h, 0ebh, 062h, 06ah, 01eh                       ; 0x09d9
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x09e3 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0cch, 089h, 046h, 0cah, 00bh, 0c2h                  ; 0x09e8

SEG25C  ENDS
        END
