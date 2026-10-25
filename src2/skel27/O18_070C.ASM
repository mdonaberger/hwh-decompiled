; O18_070C.ASM - MAIN16.DLL ord-18 cell [0x070c,0x0957) (587 B of 7962; seg 18 gid 0x1088, run [0x070c,0x0748) + fn [0x0748,0x07cb) + run [0x07cb,0x0807) + the 3-fn chain [0x0807..0x0957) (0807/088a/08fe)).
; Segment md5 e4133980c8da009cce8bf5fd64226851. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 34: st2 x6, st2+add x2, st3 x20, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG18C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG18C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x070c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op18_08fe$qnv@0x08fe


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op7_025c$qnv:FAR
        EXTRN   @Op7_0303$qnv:FAR

SEG18C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG18C

        PUBLIC  @Op18_08fe$qnv

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x070c | st3@ (4,0x294a) park @0x0716; st3@ (4,0x2908) park @0x070c
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x071a | st3@ (4,0x294a) park @0x0724
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0728
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0736 | st5@ (18,0x070c) park @0x073e
        DB 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0744 | st2@ (57,0x0f0a) park @0x0749; st5@ (18,0x0724) park @0x0746
        DB 0b8h, 02eh, 000h                                                                  ; 0x0752 | st5@ (18,0x0732) park @0x075e; st2@ (18,0x062e) park @0x075b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0755 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x075a | st5@ (18,0x0732) park @0x075e; st2@ (18,0x062e) park @0x075b
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0760 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x0765
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x0773
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x077b st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x0780
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x078e
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x079c
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x07a6 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x07ab
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x07b9
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x07c7 | st3@ (4,0x2908) park @0x07cb
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x07d5 | st3@ (4,0x294a) park @0x07d5
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x07e3 | st3@ (4,0x294a) park @0x07e3
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x07f1 | st5@ (18,0x07cb) park @0x07fd
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x07ff | st5@ (18,0x07e3) park @0x0805; st2@ (57,0x0f0a) park @0x0808
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x080d | st2@ (18,0x062e) park @0x081a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0814 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0819 | st5@ (18,0x07f1) park @0x081d; st2@ (18,0x062e) park @0x081a
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x081f st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x0824
        DB 0eeh, 050h                                                                        ; 0x0832
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0834 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x0839
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x0847
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0855
        DB 0eeh, 050h                                                                        ; 0x0863
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0865 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x086a
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0878
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0886 | st2@ (57,0x0f0a) park @0x088b
        DB 033h, 0c0h                                                                        ; 0x0894
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0896 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 015h, 068h, 0e9h, 007h                        ; 0x089b
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x08a5 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 037h, 06ah; 0x08aa
        DB 0ffh, 06ah, 002h, 06ah, 001h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x08b8
        CALL   FAR PTR @Op7_025c$qnv                                                        ; 0x08c6 st3@ (7,0x25c) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x08cb | st2@ (18,0x0cc5) park @0x08d5
        DB 007h, 0cdh, 00ch, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 006h, 00eh, 000h, 0c4h, 05eh; 0x08d9
        DB 006h, 026h, 0c7h, 047h, 008h, 00dh, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh; 0x08e7
        DB 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                             ; 0x08f5
@Op18_08fe$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x08fe | st2@ (57,0x0f0a) park @0x08ff
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x090a st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x090f
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x091d | st2@ (18,0x0cc5) park @0x0927
        DB 007h, 0cdh, 00ch, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                 ; 0x092b
        CALL   FAR PTR @Op7_0303$qnv                                                        ; 0x0936 st3@ (7,0x303) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x093b
        DB 006h                                                                             ; 0x0949
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x094a st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x094f

SEG18C  ENDS
        END
