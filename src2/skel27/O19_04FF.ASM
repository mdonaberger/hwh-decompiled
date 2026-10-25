; O19_04FF.ASM - MAIN16.DLL ord-19 cell [0x04ff,0x074f) (592 B of 6169; seg 19 gid 0x1090, fn [0x04ff,0x05a7) + run [0x05a7,0x05c3) + fn [0x05c3,0x0657) + run [0x0657,0x074f)).
; Segment md5 42857ce4f08669c7e2bd4d4cc360fb36. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 37: st2 x3, st2+add x8, st3 x20, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG19C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG19C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x04ff ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op19_04ff$qnv@0x04ff, @Op19_05c3$qnv@0x05c3


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op54_0eeb$qnv:FAR
        EXTRN   @Op54_0f2e$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   _sprintf:FAR
        EXTRN   @Op34_13e5$qnv:FAR
        EXTRN   @Op34_1668$qnv:FAR

SEG19C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG19C

        PUBLIC  @Op19_04ff$qnv, @Op19_05c3$qnv

@Op19_04ff$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h     ; 0x04ff | st2@ (57,0x127c) park @0x0500
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x050c st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 017h, 06eh, 07eh, 032h, 066h, 06ah, 000h, 06ah; 0x0511
        DB 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h; 0x051f | st5@ (8,0x1a05) park @0x0528; st2@ (8,0x1a05) park @0x0525
        DB 016h, 08dh, 046h, 0fch, 050h                                                      ; 0x052d
        CALL   FAR PTR @Op54_0eeb$qnv                                                        ; 0x0532 st3@ (54,0xeeb) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 046h, 0fch, 016h, 050h, 068h, 000h, 000h, 068h, 0d1h, 019h; 0x0537 | st2@ (8,0x19d1) park @0x0540
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x0545 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 019h, 000h, 07eh, 016h; 0x054a
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 025h, 000h, 076h, 00bh, 0c4h, 05eh, 006h; 0x0558
        DB 066h, 026h, 083h, 07fh, 01dh, 000h, 07fh, 032h, 066h, 06ah, 000h, 06ah, 000h, 06ah; 0x0566
        DB 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 016h, 08dh; 0x0574 | st5@ (8,0x1a05) park @0x057b; st2@ (8,0x1a05) park @0x0578
        DB 046h, 0fah, 050h                                                                  ; 0x0582
        CALL   FAR PTR @Op54_0eeb$qnv                                                        ; 0x0585 st3@ (54,0xeeb) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 046h, 0fah, 016h, 050h, 068h, 000h, 000h, 068h, 0d1h, 019h; 0x058a | st2@ (8,0x19d1) park @0x0593
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x0598 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h; 0x059d | st3@ (4,0x2908) park @0x05a7
        DB 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x05ab
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh                       ; 0x05b9 | st5@ (19,0x05a7) park @0x05c1; st2@ (57,0x127c) park @0x05c4
@Op19_05c3$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h                                                           ; 0x05c3
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 046h, 000h                              ; 0x05c7
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x05d0 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                    ; 0x05d5 | st5@ (19,0x05b5) park @0x05db; st2@ (19,0x0000) park @0x05d8
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x05dd st3@ (55,0x0) EMITTED
        DB 066h, 068h, 080h, 000h, 000h, 000h, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h; 0x05e2
        DB 008h, 050h                                                                       ; 0x05f0
        CALL   FAR PTR @Op34_13e5$qnv                                                       ; 0x05f2 st3@ (34,0x13e5) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00ch, 066h, 089h, 046h; 0x05f7
        DB 0cch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 025h, 050h, 0c4h, 05eh, 006h, 066h; 0x0605
        DB 026h, 0ffh, 077h, 01dh, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 019h, 0c4h, 05eh; 0x0613
        DB 006h, 026h, 0ffh, 077h, 017h, 01eh, 068h, 0a8h, 012h, 0ffh, 076h, 0ceh, 0ffh, 076h; 0x0621
        DB 0cch                                                                             ; 0x062f
        CALL   FAR PTR _sprintf                                                              ; 0x0630 st3@ (1,0x2bdf) EMITTED
        DB 083h, 0c4h, 014h, 08bh, 0f8h, 083h, 0ffh, 0ffh, 075h, 032h, 066h, 06ah, 000h, 06ah; 0x0635
        DB 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h; 0x0643 | st5@ (8,0x1bf3) park @0x064c; st2@ (8,0x1bf3) park @0x0649
        DB 016h, 08dh, 046h, 0cah, 050h                                                      ; 0x0651
        CALL   FAR PTR @Op54_0f2e$qnv                                                        ; 0x0656 st3@ (54,0xf2e) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 046h, 0cah, 016h, 050h, 068h, 000h, 000h, 068h, 0bfh, 01bh; 0x065b | st2@ (8,0x1bbf) park @0x0664
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x0669 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h, 008h, 050h     ; 0x066e
        CALL   FAR PTR @Op34_1668$qnv                                                       ; 0x067b st3@ (34,0x1668) EMITTED
        DB 083h, 0c4h, 004h, 033h, 0f6h, 0e9h, 0a7h, 000h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h; 0x0680
        DB 08bh, 046h, 006h, 005h, 021h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h; 0x068e | st3@ (19,0x085b) park @0x0699
        DB 000h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 0ffh, 037h, 01eh, 068h, 0c1h; 0x069c
        DB 012h, 016h, 08dh, 046h, 0b8h, 050h                                               ; 0x06aa
        CALL   FAR PTR _sprintf                                                              ; 0x06b0 st3@ (1,0x2bdf) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 0f8h, 083h, 0ffh, 0ffh, 075h, 032h, 066h, 06ah, 000h, 06ah; 0x06b5
        DB 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h; 0x06c3 | st5@ (8,0x1bf3) park @0x06cc; st2@ (8,0x1bf3) park @0x06c9
        DB 016h, 08dh, 046h, 0c8h, 050h                                                      ; 0x06d1
        CALL   FAR PTR @Op54_0f2e$qnv                                                        ; 0x06d6 st3@ (54,0xf2e) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 046h, 0c8h, 016h, 050h, 068h, 000h, 000h, 068h, 0bfh, 01bh; 0x06db | st2@ (8,0x1bbf) park @0x06e4
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x06e9 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 0c7h, 046h, 0dch, 006h, 000h, 016h, 08dh, 046h, 0b8h, 050h, 016h; 0x06ee
        DB 08dh, 046h, 0eeh, 050h                                                            ; 0x06fc
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0700 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 046h, 0eeh, 016h, 050h, 08bh, 046h, 006h, 005h, 004h, 000h; 0x0705
        DB 0ffh, 076h, 008h, 050h                                                            ; 0x0713
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x0717 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x071c
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0726 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 046h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 006h, 066h, 026h, 03bh; 0x072b
        DB 047h, 025h, 00fh, 082h, 049h, 0ffh, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 05fh; 0x0739
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x0747

SEG19C  ENDS
        END
