; O52_0D82.ASM - MAIN16.DLL ord-52 cell [0x0d82,0x105e) (732 B of 6693; seg 52 gid 0x1198, run [0x0d82,0x0dbe) + fns [0x0dbe,0x0e41)/[0x0e7d,0x0f00) + run [0x0f00,0x0f1c) + fn [0x0f1c,0x105e)).
; Segment md5 98cdf2aee0256818e57b678eceea9484. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 38: st2 x6, st2+add x1, st3 x23, st5 x8; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG52C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG52C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0d82 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op34_10a6$qnv:FAR

SEG52C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG52C

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x0d82 | st3@ (4,0x294a) park @0x0d8c; st3@ (4,0x2908) park @0x0d82
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x0d90 | st3@ (4,0x294a) park @0x0d9a
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0d9e
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0dac | st5@ (52,0x0d82) park @0x0db4
        DB 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0dba | st2@ (57,0x3820) park @0x0dbf; st5@ (52,0x0d9a) park @0x0dbc
        DB 0b8h, 02eh, 000h                                                                  ; 0x0dc8 | st5@ (52,0x0da8) park @0x0dd4; st2@ (52,0x0ca4) park @0x0dd1
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0dcb st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0dd0 | st5@ (52,0x0da8) park @0x0dd4; st2@ (52,0x0ca4) park @0x0dd1
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0dd6 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x0ddb
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x0de9
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0df1 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x0df6
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x0e04
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x0e12
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0e1c st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0e21
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0e2f
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0e3d | st3@ (4,0x2908) park @0x0e41
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0e4b | st3@ (4,0x294a) park @0x0e4b
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0e59 | st3@ (4,0x294a) park @0x0e59
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0e67 | st5@ (52,0x0e41) park @0x0e73
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0e75 | st5@ (52,0x0e59) park @0x0e7b; st2@ (57,0x3820) park @0x0e7e
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x0e83 | st2@ (52,0x0ca4) park @0x0e90
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0e8a st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0e8f | st5@ (52,0x0e67) park @0x0e93; st2@ (52,0x0ca4) park @0x0e90
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0e95 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x0e9a
        DB 0eeh, 050h                                                                        ; 0x0ea8
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0eaa st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x0eaf
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x0ebd
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0ecb
        DB 0eeh, 050h                                                                        ; 0x0ed9
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0edb st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0ee0
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0eee
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 00eh, 000h, 000h, 000h; 0x0efc | st3@ (4,0x2908) park @0x0f00
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0e0h, 0ffh, 000h, 000h, 005h, 000h; 0x0f0a
        DB 0fch, 0ffh, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0f18 | st2@ (57,0x3820) park @0x0f1d; st5@ (52,0x0f00) park @0x0f1a
        DB 0b8h, 01eh, 000h                                                                  ; 0x0f26 | st2@ (52,0x0ca4) park @0x0f33
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f29 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 026h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                        ; 0x0f2e | st2@ (52,0x0ca4) park @0x0f33; st5@ (52,0x0f0e) park @0x0f36
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0f38 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0ech, 006h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 02bh; 0x0f3d
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0f4b st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 0e4h; 0x0f50
        DB 000h, 066h, 0ffh, 076h, 022h, 066h, 0ffh, 076h, 01eh, 0ffh, 076h, 00ch, 0ffh, 076h; 0x0f5e
        DB 00ah, 083h, 0feh, 003h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 066h; 0x0f6c
        DB 098h, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0d4h, 0f2h; 0x0f7a
        DB 083h, 0c4h, 014h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0f88 | st2@ (52,0x117f) park @0x0f92
        DB 007h, 087h, 011h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 019h, 000h, 0ffh, 076h; 0x0f96
        DB 008h, 050h                                                                        ; 0x0fa4
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0fa6 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 077h, 029h, 0c4h, 05eh, 006h, 026h; 0x0fab
        DB 0ffh, 077h, 029h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 066h, 098h, 0c4h; 0x0fb9 | st3@ (52,0x1147) park @0x0fbd
        DB 05eh, 006h, 066h, 026h, 089h, 047h, 010h, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 08bh; 0x0fc7
        DB 046h, 006h, 005h, 019h, 000h, 0ffh, 076h, 008h, 050h                             ; 0x0fd5
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x0fde st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 029h, 03dh, 001h, 000h, 074h; 0x0fe3
        DB 00ch, 03dh, 002h, 000h, 074h, 029h, 03dh, 003h, 000h, 074h, 02eh, 0ebh, 036h, 0c4h; 0x0ff1
        DB 05eh, 006h, 026h, 0c6h, 047h, 014h, 001h, 08bh, 046h, 006h, 005h, 019h, 000h, 0ffh; 0x0fff
        DB 076h, 008h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h; 0x100d | st3@ (52,0x10cb) park @0x1017
        DB 083h, 0c4h, 008h, 0ebh, 014h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 014h, 000h, 0ebh; 0x101b
        DB 00ah, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 014h, 000h, 0ebh, 000h, 06ah, 002h, 016h; 0x1029
        DB 08dh, 046h, 00eh, 050h                                                           ; 0x1037
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x103b st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 046h, 0e0h, 036h, 0a3h; 0x1040
        DB 014h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh; 0x104e
        DB 04dh, 0cbh                                                                        ; 0x105c

SEG52C  ENDS
        END
