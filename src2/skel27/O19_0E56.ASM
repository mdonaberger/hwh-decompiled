; O19_0E56.ASM - MAIN16.DLL ord-19 cell [0x0e56,0x103c) (486 B of 6169; seg 19 gid 0x1090, fn [0x0e56,0x0f0d) + run [0x0f0d,0x0f55) + fn [0x0f55,0x103c)).
; Segment md5 42857ce4f08669c7e2bd4d4cc360fb36. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 27: st2 x4, st2+add x2, st3 x15, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG19C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG19C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0e56 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op19_0e56$qnv@0x0e56, @Op19_0f55$qnv@0x0f55


        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op54_0f2e$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   _sprintf:FAR
        EXTRN   @Op9_0b32$qnv:FAR

SEG19C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG19C

        PUBLIC  @Op19_0e56$qnv, @Op19_0f55$qnv

@Op19_0e56$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h     ; 0x0e56 | st2@ (57,0x12fe) park @0x0e57
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0e63 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0e68 | st5@ (19,0x0e40) park @0x0e6c; st2@ (19,0x0928) park @0x0e69
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0e6e st3@ (55,0x0) EMITTED
        DB 066h, 083h, 07eh, 00ah, 000h, 075h, 054h, 06ah, 04ah                              ; 0x0e73
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0e7c st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 032h, 0c7h; 0x0e81
        DB 046h, 0e8h, 00eh, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 048h, 0c4h, 05eh, 006h; 0x0e8f
        DB 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah; 0x0e9d
        DB 00eh, 0e8h, 0d5h, 0fch, 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h, 000h, 00eh; 0x0eab
        DB 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h; 0x0eb9
        DB 056h, 0dah, 089h, 046h, 0d8h, 0ebh, 008h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h; 0x0ec7
        DB 0d8h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h     ; 0x0ed5
        CALL   FAR PTR @Op9_0b32$qnv                                                        ; 0x0ee2 st3@ (9,0xb32) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 048h, 0c4h, 05eh, 0d8h, 026h; 0x0ee7
        DB 089h, 047h, 048h, 08bh, 056h, 0dah, 08bh, 046h, 0d8h, 08bh, 05eh, 0dch, 036h, 089h; 0x0ef5
        DB 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h; 0x0f03 | st3@ (4,0x2908) park @0x0f0d
        DB 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x0f11 | st3@ (4,0x294a) park @0x0f1b
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x0f1f | st3@ (4,0x294a) park @0x0f29
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0f2d
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0f3b | st5@ (19,0x0f0d) park @0x0f43
        DB 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh           ; 0x0f49 | st5@ (19,0x0f1b) park @0x0f4b
@Op19_0f55$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 0b2h           ; 0x0f55 | st2@ (57,0x12fe) park @0x0f56; st5@ (19,0x0f29) park @0x0f53
        DB 000h                                                                              ; 0x0f61 | st5@ (19,0x0f37) park @0x0f6b; st2@ (19,0x0928) park @0x0f68
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f62 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0f67 | st5@ (19,0x0f37) park @0x0f6b; st2@ (19,0x0928) park @0x0f68
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0f6d st3@ (55,0x0) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 048h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 044h; 0x0f72
        DB 026h, 0ffh, 077h, 015h, 06ah, 013h, 01eh, 068h, 012h, 013h, 016h, 08dh, 086h, 04ch; 0x0f80
        DB 0ffh, 050h                                                                        ; 0x0f8e
        CALL   FAR PTR _sprintf                                                              ; 0x0f90 st3@ (1,0x2bdf) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 046h, 0ceh, 083h, 07eh, 0ceh, 0ffh, 075h, 032h, 066h, 06ah; 0x0f95
        DB 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h; 0x0fa3 | st5@ (8,0x1bf3) park @0x0fae; st2@ (8,0x1bf3) park @0x0fab
        DB 06ah, 000h, 016h, 08dh, 046h, 0cch, 050h                                          ; 0x0fb1
        CALL   FAR PTR @Op54_0f2e$qnv                                                        ; 0x0fb8 st3@ (54,0xf2e) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 046h, 0cch, 016h, 050h, 068h, 000h, 000h, 068h, 0bfh, 01bh; 0x0fbd | st2@ (8,0x1bbf) park @0x0fc6
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x0fcb st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 0c7h, 046h, 0dch, 006h, 000h, 016h, 08dh, 086h, 04ch, 0ffh, 050h; 0x0fd0
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x0fde
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0fe3 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh; 0x0fe8
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x0ff6
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0ffb st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x1000
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x100e
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1017 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x101c
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x102a
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x1038

SEG19C  ENDS
        END
