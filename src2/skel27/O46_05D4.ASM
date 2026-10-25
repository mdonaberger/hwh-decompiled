; O46_05D4.ASM - MAIN16.DLL ord-46 cell [0x05d4,0x088c) (696 B of 3371; seg 46 gid 0x1168, run [0x05d4,0x062f) + fns 7-10 (fn10 = the 309-B [0x0757,0x088c))).
; Segment md5 813aa914f98f79b2db281aedc46130de. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 40: st2 x5, st2+add x6, st3 x23, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG46C block in
; S27CUT-A/B.RSP directly after the ord-48 block (after O48_1C38.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG46C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x05d4 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w1b, org run 20261023-2124, lane WaveW1b.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op46_062f$qnv@0x062f, @Op46_0723$qnv@0x0723


        .286

        EXTRN   @Op1_2c65$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op21_1884$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op54_0eeb$qnv:FAR
        EXTRN   @Op54_0f2e$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   _sprintf:FAR
        EXTRN   @Op34_10a6$qnv:FAR

SEG46C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG46C

        PUBLIC  @Op46_062f$qnv, @Op46_0723$qnv

        DB 056h, 0cch, 000h, 08bh, 046h, 0b0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h; 0x05d4
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h; 0x05e2 | st3@ (4,0x2908) park @0x05e7
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h; 0x05f0 | st3@ (4,0x294a) park @0x05f5
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h; 0x05fe | st3@ (4,0x294a) park @0x0603
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h; 0x060c
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh; 0x061a | st5@ (46,0x05f5) park @0x0625; st5@ (46,0x05e7) park @0x061d
        DB 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh                                         ; 0x0628
@Op46_062f$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                         ; 0x062f | st2@ (57,0x2c66) park @0x0630; st5@ (46,0x0603) park @0x062d
        DB 01eh, 08eh, 0d8h, 0b8h, 0b2h, 000h                                                ; 0x0636 | st2@ (46,0x0000) park @0x0642
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x063c st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0641 | st2@ (46,0x0000) park @0x0642; st5@ (46,0x0611) park @0x0645
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0647 st3@ (55,0x0) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 044h, 06ah, 005h, 01eh, 068h, 071h, 02ch, 016h; 0x064c
        DB 08dh, 086h, 04ch, 0ffh, 050h                                                      ; 0x065a
        CALL   FAR PTR _sprintf                                                              ; 0x065f st3@ (1,0x2bdf) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 046h, 0ceh, 083h, 07eh, 0ceh, 0ffh, 075h, 032h, 066h, 06ah; 0x0664
        DB 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h; 0x0672 | st2@ (8,0x1bf3) park @0x067a; st5@ (8,0x1bf3) park @0x067d
        DB 06ah, 000h, 016h, 08dh, 046h, 0cch, 050h                                          ; 0x0680
        CALL   FAR PTR @Op54_0f2e$qnv                                                        ; 0x0687 st3@ (54,0xf2e) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 046h, 0cch, 016h, 050h, 068h, 000h, 000h, 068h, 0bfh, 01bh; 0x068c | st2@ (8,0x1bbf) park @0x0695
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x069a st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 0c7h, 046h, 0dch, 006h, 000h, 016h, 08dh, 086h, 04ch, 0ffh, 050h; 0x069f
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x06ad
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x06b2 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh; 0x06b7
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x06c5
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x06ca st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x06cf
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x06dd
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x06e6 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x06eb
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x06f9
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0707 | st2@ (57,0x2c66) park @0x070c
        DB 033h, 0c0h                                                                        ; 0x0715
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0717 st3@ (1,0x4106) EMITTED
        DB 0b8h, 001h, 000h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x071c
@Op46_0723$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                         ; 0x0723 | st2@ (57,0x2c66) park @0x0724
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x072a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x072f st3@ (1,0x4106) EMITTED
        DB 00eh, 0e8h, 0d3h, 0ffh, 066h, 098h, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h; 0x0734
        DB 044h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h; 0x0742 | st3@ (44,0x2c56) park @0x074c
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0750 | st2@ (57,0x2c66) park @0x0758
        DB 01eh, 08eh, 0d8h, 0b8h, 012h, 000h                                                ; 0x075e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0764 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 056h                              ; 0x0769
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0772 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 0f3h; 0x0777
        DB 000h, 00eh, 0e8h, 081h, 0ffh, 066h, 098h, 066h, 050h, 06ah, 005h, 0ffh, 076h, 008h; 0x0785
        DB 0ffh, 076h, 006h                                                                  ; 0x0793
        CALL   FAR PTR @Op21_1884$qnv                                                        ; 0x0796 st3@ (21,0x1884) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x079b | st2@ (46,0x088c) park @0x07a5
        DB 007h, 094h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h; 0x07a9 | st2@ (46,0x088c) park @0x07b3
        DB 047h, 018h, 0f0h, 008h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 046h, 000h, 0ffh; 0x07b7
        DB 076h, 008h, 050h                                                                  ; 0x07c5
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x07c8 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h; 0x07cd
        DB 0f6h, 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h, 008h, 050h, 016h, 08dh, 046h; 0x07db
        DB 0fah, 050h, 01eh, 068h, 07fh, 02ch, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h            ; 0x07e9
        CALL   FAR PTR @Op1_2c65$qnv                                                         ; 0x07f5 st3@ (1,0x2c65) EMITTED
        DB 083h, 0c4h, 010h, 089h, 046h, 0fch, 083h, 07eh, 0fch, 002h, 074h, 032h, 066h, 06ah; 0x07fa
        DB 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h; 0x0808 | st2@ (8,0x1a05) park @0x0810; st5@ (8,0x1a05) park @0x0813
        DB 06ah, 000h, 016h, 08dh, 046h, 0f4h, 050h                                          ; 0x0816
        CALL   FAR PTR @Op54_0eeb$qnv                                                        ; 0x081d st3@ (54,0xeeb) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 046h, 0f4h, 016h, 050h, 068h, 000h, 000h, 068h, 0d1h, 019h; 0x0822 | st2@ (8,0x19d1) park @0x082b
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x0830 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 044h, 09ah, 0ffh, 0ffh, 000h; 0x0835 | st3@ (46,0x0cb3) park @0x0840
        DB 000h, 083h, 0c4h, 002h, 089h, 056h, 0f2h, 089h, 046h, 0f0h, 08bh, 046h, 0f2h, 08bh; 0x0843
        DB 056h, 0f0h, 083h, 0c2h, 00eh, 089h, 046h, 0eeh, 089h, 056h, 0ech, 0c4h, 05eh, 0ech; 0x0851
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 08bh, 046h, 006h, 005h, 046h, 000h; 0x085f
        DB 0ffh, 076h, 008h, 050h                                                           ; 0x086d
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x0871 st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x0876
        DB 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x0884

SEG46C  ENDS
        END
