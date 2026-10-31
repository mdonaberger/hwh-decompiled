; O13_06AA.ASM - MAIN16.DLL ord-13 cell [0x06aa,0x0940) (662 B of 7355; seg 13 gid 0x1060, fn [0x06aa,0x0740) + run [0x0740,0x077c) + fn [0x077c,0x07ff) + run [0x07ff,0x083b) + the 2-fn chain [0x083b..0x0940) (083b/08be)).
; Segment md5 60b82c4f479b3c06838d8dfae787a4b1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 39: st2 x7, st2+add x2, st3 x23, st5 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG13C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG13C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x06aa even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op28_0f96$qnv:FAR

SEG13C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG13C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x06aa | st2@ (57,0x0794) park @0x06ab
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x06b7 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x06bc | st5@ (13,0x068c) park @0x06c0; st2@ (13,0x0662) park @0x06bd
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x06c2 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x06c7
        DB 0eeh, 050h                                                                        ; 0x06d5
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x06d7 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x06dc
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x06ea
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x06ef st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x06f4
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x06ff st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x0704
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x0712
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x071b st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0720
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x072e
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x073c | st3@ (4,0x2908) park @0x0740
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x074a | st3@ (4,0x294a) park @0x074a
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0758 | st3@ (4,0x294a) park @0x0758
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0766 | st5@ (13,0x0740) park @0x0772
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0774 | st5@ (13,0x0758) park @0x077a; st2@ (57,0x0794) park @0x077d
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x0782 | st2@ (13,0x0662) park @0x078f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0789 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x078e | st5@ (13,0x0766) park @0x0792; st2@ (13,0x0662) park @0x078f
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0794 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x0799
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x07a7
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x07af st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x07b4
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x07c2
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x07d0
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x07da st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x07df
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x07ed
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x07fb | st3@ (4,0x2908) park @0x07ff
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0809 | st3@ (4,0x294a) park @0x0809
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0817 | st3@ (4,0x294a) park @0x0817
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0825 | st5@ (13,0x07ff) park @0x0831
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0833 | st2@ (57,0x0794) park @0x083c; st5@ (13,0x0817) park @0x0839
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x0841 | st2@ (13,0x0662) park @0x084e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0848 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x084d | st5@ (13,0x0825) park @0x0851; st2@ (13,0x0662) park @0x084e
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0853 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x0858
        DB 0eeh, 050h                                                                        ; 0x0866
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0868 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x086d
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x087b
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0889
        DB 0eeh, 050h                                                                        ; 0x0897
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0899 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x089e
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x08ac
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x08ba | st2@ (57,0x0794) park @0x08bf
        DB 033h, 0c0h                                                                        ; 0x08c8
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x08ca st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 04ah                              ; 0x08cf
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x08d8 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 046h, 066h; 0x08dd
        DB 06ah, 003h, 06ah, 006h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                       ; 0x08eb
        CALL   FAR PTR @Op28_0f96$qnv                                                       ; 0x08f5 st3@ (28,0xf96) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x08fa | st2@ (13,0x0ce5) park @0x0904
        DB 007h, 0edh, 00ch, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h; 0x0908 | st2@ (13,0x0ce5) park @0x0912
        DB 047h, 018h, 04dh, 00dh, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h; 0x0916
        DB 047h, 046h, 0c4h, 05eh, 006h, 08bh, 046h, 00eh, 026h, 089h, 047h, 044h, 066h, 036h; 0x0924
        DB 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh; 0x0932

SEG13C  ENDS
        END
