; O10_078B.ASM - MAIN16.DLL ord-10 cell [0x078b,0x0967) (476 B of 5666; seg 10 gid 0x1048, fns [0x078b,0x086b)/[0x086b,0x0895)/[0x0895,0x08ad)/[0x08ad,0x08dd)/[0x08dd,0x091d)/[0x091d,0x0967)).
; Segment md5 56a9c9d3bca5e6f91792603be698a177. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 27: st2 x7, st2+add x2, st3 x16, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG10C block in
; S27CUT-A/B.RSP directly after the wave-W1B block (after O54_0EA8.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG10C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x078b ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2a, org run 20261023-2235, lane WaveW2a.
; MINTS 004-st3-mint (fn=5, data=0, record-demand asserted):
;   @Op10_078b$qnv@0x078b, @Op10_086b$qnv@0x086b, @Op10_0895$qnv@0x0895
;   @Op10_08ad$qnv@0x08ad, @Op10_08dd$qnv@0x08dd


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op54_0f2e$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   _sprintf:FAR
        EXTRN   @Op45_0961$qnv:FAR

SEG10C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG10C

        PUBLIC  @Op10_078b$qnv, @Op10_086b$qnv, @Op10_0895$qnv, @Op10_08ad$qnv
        PUBLIC  @Op10_08dd$qnv

@Op10_078b$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 0b2h, 000h     ; 0x078b | st2@ (57,0x05ba) park @0x078c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0798 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x079d | st5@ (10,0x076d) park @0x07a1; st2@ (10,0x0000) park @0x079e
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x07a3 st3@ (55,0x0) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 044h, 026h, 0ffh, 077h, 015h, 06ah, 007h, 01eh; 0x07a8
        DB 068h, 0d3h, 005h, 016h, 08dh, 086h, 04ch, 0ffh, 050h                              ; 0x07b6
        CALL   FAR PTR _sprintf                                                              ; 0x07bf st3@ (1,0x2bdf) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 046h, 0ceh, 083h, 07eh, 0ceh, 0ffh, 075h, 032h, 066h, 06ah; 0x07c4
        DB 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h; 0x07d2 | st5@ (8,0x1bf3) park @0x07dd; st2@ (8,0x1bf3) park @0x07da
        DB 06ah, 000h, 016h, 08dh, 046h, 0cch, 050h                                          ; 0x07e0
        CALL   FAR PTR @Op54_0f2e$qnv                                                        ; 0x07e7 st3@ (54,0xf2e) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 046h, 0cch, 016h, 050h, 068h, 000h, 000h, 068h, 0bfh, 01bh; 0x07ec | st2@ (8,0x1bbf) park @0x07f5
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x07fa st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 0c7h, 046h, 0dch, 006h, 000h, 016h, 08dh, 086h, 04ch, 0ffh, 050h; 0x07ff
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x080d
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0812 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh; 0x0817
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x0825
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x082a st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x082f
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x083d
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0846 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x084b
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0859
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x0867
@Op10_086b$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x086b | st2@ (57,0x05ba) park @0x086c
        DB 033h, 0c0h                                                                        ; 0x0875
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0877 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 044h, 066h, 03bh, 046h, 00ah, 075h, 005h; 0x087c
        DB 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh                 ; 0x088a
@Op10_0895$qnv:
        DB 0b8h, 0ffh, 0ffh                                                                 ; 0x0895 | st2@ (57,0x05ba) park @0x0896
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                              ; 0x0898
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x08a1 st3@ (1,0x4106) EMITTED
        DB 0b8h, 002h, 000h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x08a6
@Op10_08ad$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                         ; 0x08ad | st2@ (57,0x05ba) park @0x08ae
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x08b4
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x08b9 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 0ffh, 036h, 052h; 0x08be
        DB 04fh, 0ffh, 036h, 050h, 04fh                                                     ; 0x08cc
        CALL   FAR PTR @Op45_0961$qnv                                                       ; 0x08d1 st3@ (45,0x961) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x08d6
@Op10_08dd$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h                 ; 0x08dd | st2@ (57,0x05ba) park @0x08de
        DB 0c0h                                                                              ; 0x08e8
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x08e9 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 0ffh, 036h, 052h; 0x08ee
        DB 04fh, 0ffh, 036h, 050h, 04fh                                                     ; 0x08fc
        CALL   FAR PTR @Op45_0961$qnv                                                       ; 0x0901 st3@ (45,0x961) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh; 0x0906 | st3@ (44,0x2ac0) park @0x0912
        DB 000h, 000h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h; 0x0914 | st2@ (57,0x05ba) park @0x091e
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                         ; 0x0922
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0929 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 08ah, 046h, 00ah, 026h, 088h, 047h, 048h, 0c4h, 05eh, 006h, 026h; 0x092e
        DB 0c4h, 05fh, 044h, 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh; 0x093c
        DB 002h, 033h, 0c0h, 00ah, 0c0h, 074h, 004h, 0b0h, 001h, 0ebh, 007h, 0c4h, 05eh, 006h; 0x094a
        DB 026h, 08ah, 047h, 048h, 0c4h, 05eh, 006h, 026h, 088h, 047h, 048h, 01fh, 05dh, 04dh; 0x0958
        DB 0cbh                                                                              ; 0x0966

SEG10C  ENDS
        END
