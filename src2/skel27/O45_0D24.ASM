; O45_0D24.ASM - MAIN16.DLL ord-45 cell [0x0d24,0x112e) (1034 B of 6788; seg 45 gid 0x1160, the 1034-B fn [0x0d24,0x112e)).
; Segment md5 0fd5d0b936a6d5a409c951390d4a2cfa. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 36: st2 x2, st3 x33, st5 x1; far-call sites 0; import sites 8.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG45C block in
; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27B.ASM's SEG45C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0d24 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2c, org run 20261023-2328, lane WaveW2c.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op45_0d24$qnv@0x0d24


        .286

        EXTRN   @Op1_0f26$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op2_0bde$qnv:FAR
        EXTRN   @Op2_0d05$qnv:FAR
        EXTRN   @Op2_0d38$qnv:FAR
        EXTRN   @Op2_119e$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   EMPTYCLIPBOARD:FAR
        EXTRN   GETACTIVEWINDOW:FAR
        EXTRN   GLOBALALLOC:FAR
        EXTRN   OPENCLIPBOARD:FAR
        EXTRN   SETCLIPBOARDDATA:FAR
        EXTRN   __MOD_MMEDIA:FAR
        EXTRN   __MOD_TOOLHELP:FAR
        EXTRN   @Op34_12cc$qnv:FAR
        EXTRN   @Op34_13e5$qnv:FAR
        EXTRN   @Op34_1668$qnv:FAR

SEG45C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG45C

        PUBLIC  @Op45_0d24$qnv

@Op45_0d24$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 09ah, 000h     ; 0x0d24 | st2@ (57,0x2c66) park @0x0d25
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d31 st3@ (1,0x4106) EMITTED
        DB 056h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                          ; 0x0d36 | st5@ (45,0x0cfe) park @0x0d3b; st2@ (45,0x0a64) park @0x0d38
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0d3d st3@ (55,0x0) EMITTED
        DB 066h, 0c7h, 046h, 09ch, 000h, 000h, 000h, 000h, 0c7h, 046h, 0ach, 006h, 000h, 016h; 0x0d42
        DB 08dh, 046h, 0f2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 01eh; 0x0d50 | st3@ (48,0x09d2) park @0x0d55
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 094h, 002h, 016h, 08dh, 046h, 0fah, 050h, 016h, 08dh; 0x0d5e
        DB 046h, 0f6h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h; 0x0d6c | st3@ (42,0x3be5) park @0x0d76
        DB 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 0fah, 066h, 0ffh, 076h, 0f6h, 066h, 06ah, 0ffh; 0x0d7a
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h                  ; 0x0d88
        CALL   FAR PTR @Op2_119e$qnv                                                         ; 0x0d93 st3@ (2,0x119e) EMITTED
        DB 083h, 0c4h, 010h, 089h, 056h, 09ah, 089h, 046h, 098h, 066h, 0c7h, 046h, 094h, 000h; 0x0d98
        DB 000h, 000h, 000h, 066h, 0c7h, 046h, 090h, 000h, 000h, 000h, 000h, 066h, 08bh, 046h; 0x0da6
        DB 0fah, 066h, 089h, 046h, 08ch, 066h, 08bh, 046h, 08ch, 066h, 02bh, 046h, 0f6h, 066h; 0x0db4
        DB 050h, 016h, 08dh, 046h, 0e2h, 050h                                               ; 0x0dc2
        CALL   FAR PTR @Op34_12cc$qnv                                                       ; 0x0dc8 st3@ (34,0x12cc) EMITTED
        DB 083h, 0c4h, 008h, 066h, 068h, 080h, 000h, 000h, 000h, 016h, 08dh, 046h, 0d2h, 050h; 0x0dcd
        CALL   FAR PTR @Op34_12cc$qnv                                                       ; 0x0ddb st3@ (34,0x12cc) EMITTED
        DB 083h, 0c4h, 008h, 066h, 08bh, 046h, 0dah, 066h, 089h, 046h, 088h, 0ffh, 076h, 09ah; 0x0de0
        DB 0ffh, 076h, 098h, 0c4h, 05eh, 098h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h; 0x0dee
        DB 0c4h, 004h, 089h, 056h, 086h, 089h, 046h, 084h, 066h, 08bh, 046h, 0f6h, 066h, 089h; 0x0dfc
        DB 046h, 090h, 0e9h, 0f0h, 000h, 0ffh, 076h, 09ah, 0ffh, 076h, 098h, 0c4h, 05eh, 098h; 0x0e0a
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 010h, 083h, 0c4h, 004h, 089h, 056h, 096h, 089h; 0x0e18
        DB 046h, 094h, 066h, 08bh, 046h, 094h, 066h, 03bh, 046h, 090h, 07eh, 06ch, 066h, 08bh; 0x0e26
        DB 046h, 094h, 066h, 02bh, 046h, 090h, 066h, 083h, 0c0h, 002h, 066h, 050h, 016h, 08dh; 0x0e34
        DB 046h, 0d2h, 050h                                                                 ; 0x0e42
        CALL   FAR PTR @Op34_13e5$qnv                                                       ; 0x0e45 st3@ (34,0x13e5) EMITTED
        DB 083h, 0c4h, 008h, 066h, 08bh, 046h, 0dah, 066h, 089h, 046h, 088h, 066h, 06ah, 000h; 0x0e4a
        DB 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 094h, 066h, 0ffh, 076h, 090h; 0x0e58
        DB 0ffh, 076h, 08ah, 0ffh, 076h, 088h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h; 0x0e66
        DB 0ffh, 077h, 066h                                                                 ; 0x0e74
        CALL   FAR PTR @Op2_0bde$qnv                                                         ; 0x0e77 st3@ (2,0xbde) EMITTED
        DB 083h, 0c4h, 01ch, 016h, 08dh, 046h, 0d2h, 050h                                   ; 0x0e7c
        CALL   FAR PTR @Op34_1668$qnv                                                       ; 0x0e84 st3@ (34,0x1668) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0d2h, 050h, 016h, 08dh, 046h, 0e2h, 050h     ; 0x0e89
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x0e96 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 016h, 0c7h, 046h, 0ach, 00eh, 000h, 0ffh, 076h, 086h, 0ffh, 076h; 0x0e9b
        DB 084h, 016h, 08dh, 046h, 0c2h, 050h, 0c4h, 05eh, 084h, 026h, 0c4h, 01fh, 026h, 0ffh; 0x0ea9
        DB 05fh, 050h, 083h, 0c4h, 008h, 08dh, 046h, 0c2h, 050h, 016h, 08dh, 046h, 0e2h, 050h; 0x0eb7
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x0ec5 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 0c2h, 050h                        ; 0x0eca
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0ed4 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0ffh, 076h, 09ah, 0ffh, 076h, 098h, 0c4h, 05eh, 098h, 026h, 0c4h; 0x0ed9
        DB 01fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 004h, 089h, 056h, 086h, 089h, 046h, 084h; 0x0ee7
        DB 066h, 08bh, 046h, 094h, 066h, 040h, 066h, 089h, 046h, 090h, 066h, 083h, 07eh, 084h; 0x0ef5
        DB 000h, 00fh, 085h, 007h, 0ffh, 066h, 08bh, 046h, 090h, 066h, 03bh, 046h, 08ch, 07fh; 0x0f03
        DB 06ah, 066h, 08bh, 046h, 08ch, 066h, 02bh, 046h, 090h, 066h, 040h, 066h, 050h, 016h; 0x0f11
        DB 08dh, 046h, 0d2h, 050h                                                           ; 0x0f1f
        CALL   FAR PTR @Op34_13e5$qnv                                                       ; 0x0f23 st3@ (34,0x13e5) EMITTED
        DB 083h, 0c4h, 008h, 066h, 08bh, 046h, 0dah, 066h, 089h, 046h, 088h, 066h, 06ah, 000h; 0x0f28
        DB 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 08ch, 066h, 0ffh, 076h, 090h; 0x0f36
        DB 0ffh, 076h, 08ah, 0ffh, 076h, 088h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h; 0x0f44
        DB 0ffh, 077h, 066h                                                                 ; 0x0f52
        CALL   FAR PTR @Op2_0bde$qnv                                                         ; 0x0f55 st3@ (2,0xbde) EMITTED
        DB 083h, 0c4h, 01ch, 016h, 08dh, 046h, 0d2h, 050h                                   ; 0x0f5a
        CALL   FAR PTR @Op34_1668$qnv                                                       ; 0x0f62 st3@ (34,0x1668) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0d2h, 050h, 016h, 08dh, 046h, 0e2h, 050h     ; 0x0f67
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x0f74 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 066h, 08bh, 046h, 098h, 066h, 089h, 046h, 0beh, 066h, 083h, 07eh; 0x0f79
        DB 0beh, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0c0h, 0ffh, 076h, 0beh            ; 0x0f87
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x0f93 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x0f98
        DB 046h, 0ach, 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0c0h, 0ffh, 076h, 0beh, 0c4h, 05eh; 0x0fa6
        DB 0beh, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0ach, 016h; 0x0fb4
        DB 000h, 0ebh, 000h, 066h, 08bh, 046h, 0e6h, 066h, 040h, 066h, 089h, 046h, 080h, 06ah; 0x0fc2
        DB 042h, 066h, 0ffh, 076h, 080h                                                      ; 0x0fd0
        CALL   FAR PTR GLOBALALLOC                                                           ; 0x0fd5 st3@ import mr1 ord15 EMITTED (KERNEL!15=GLOBALALLOC via IMPORT.LIB)
        DB 08bh, 0f0h, 00bh, 0f6h, 075h, 003h, 0e9h, 005h, 001h, 056h                        ; 0x0fda
        CALL   FAR PTR __MOD_TOOLHELP                                                        ; 0x0fe4 st3@ import mr1 ord18 EMITTED (KERNEL!18=__MOD_TOOLHELP via IMPORT.LIB)
        DB 089h, 096h, 07eh, 0ffh, 089h, 086h, 07ch, 0ffh, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah; 0x0fe9
        DB 0ffh, 0b6h, 07eh, 0ffh, 0ffh, 0b6h, 07ch, 0ffh                                    ; 0x0ff7
        CALL   FAR PTR @Op1_0f26$qnv                                                         ; 0x0fff st3@ (1,0xf26) EMITTED
        DB 083h, 0c4h, 008h, 056h                                                            ; 0x1004
        CALL   FAR PTR __MOD_MMEDIA                                                          ; 0x1008 st3@ import mr1 ord19 EMITTED (KERNEL!19=__MOD_MMEDIA via IMPORT.LIB)
        CALL   FAR PTR GETACTIVEWINDOW                                                       ; 0x100d st3@ import mr2 ord60 EMITTED (USER!60=GETACTIVEWINDOW via IMPORT.LIB)
        DB 050h                                                                              ; 0x1012
        CALL   FAR PTR OPENCLIPBOARD                                                         ; 0x1013 st3@ import mr2 ord137 EMITTED (USER!137=OPENCLIPBOARD via IMPORT.LIB)
        CALL   FAR PTR EMPTYCLIPBOARD                                                        ; 0x1018 st3@ import mr2 ord139 EMITTED (USER!139=EMPTYCLIPBOARD via IMPORT.LIB)
        DB 068h, 019h, 03ah, 056h                                                            ; 0x101d
        CALL   FAR PTR SETCLIPBOARDDATA                                                      ; 0x1021 st3@ import mr2 ord141 EMITTED (USER!141=SETCLIPBOARDDATA via IMPORT.LIB)
        DB 066h, 0ffh, 076h, 0fah, 066h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h; 0x1026
        DB 068h, 026h, 0ffh, 077h, 066h                                                      ; 0x1034
        CALL   FAR PTR @Op2_0d05$qnv                                                         ; 0x1039 st3@ (2,0xd05) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 096h, 07ah, 0ffh, 089h, 086h, 078h, 0ffh, 066h, 08bh, 086h; 0x103e
        DB 078h, 0ffh, 066h, 040h, 066h, 050h, 016h, 08dh, 046h, 0e2h, 050h                 ; 0x104c
        CALL   FAR PTR @Op34_13e5$qnv                                                       ; 0x1057 st3@ (34,0x13e5) EMITTED
        DB 083h, 0c4h, 008h, 066h, 0ffh, 076h, 0fah, 066h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0ech; 0x105c
        DB 0ffh, 076h, 0eah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h; 0x106a
        CALL   FAR PTR @Op2_0d38$qnv                                                         ; 0x1078 st3@ (2,0xd38) EMITTED
        DB 083h, 0c4h, 010h, 066h, 0c7h, 086h, 074h, 0ffh, 000h, 000h, 000h, 000h, 066h, 0c7h; 0x107d
        DB 086h, 070h, 0ffh, 000h, 000h, 000h, 000h, 066h, 08bh, 046h, 0eah, 066h, 089h, 086h; 0x108b
        DB 06ch, 0ffh, 066h, 0c7h, 086h, 074h, 0ffh, 000h, 000h, 000h, 000h, 0ebh, 01bh, 0c4h; 0x1099
        DB 09eh, 06ch, 0ffh, 0ffh, 086h, 06ch, 0ffh, 026h, 08ah, 007h, 098h, 03dh, 00dh, 000h; 0x10a7
        DB 075h, 005h, 066h, 0ffh, 086h, 070h, 0ffh, 066h, 0ffh, 086h, 074h, 0ffh, 066h, 08bh; 0x10b5
        DB 086h, 074h, 0ffh, 066h, 03bh, 086h, 078h, 0ffh, 07ch, 0d9h, 06ah, 042h, 066h, 08bh; 0x10c3
        DB 086h, 078h, 0ffh, 066h, 003h, 086h, 070h, 0ffh, 066h, 040h, 066h, 050h            ; 0x10d1
        CALL   FAR PTR GLOBALALLOC                                                           ; 0x10dd st3@ import mr1 ord15 EMITTED (KERNEL!15=GLOBALALLOC via IMPORT.LIB)
        DB 08bh, 0f0h, 00bh, 0f6h, 075h, 046h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 090h; 0x10e2
        DB 002h, 06ah, 002h, 016h, 08dh, 046h, 0d2h, 050h                                    ; 0x10f0
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x10f8 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0e2h, 050h                        ; 0x10fd
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1107 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0f2h, 050h, 09ah, 0ffh, 0ffh, 000h; 0x110c | st3@ (48,0x0a42) park @0x1117
        DB 000h, 083h, 0c4h, 006h, 08bh, 056h, 0a0h, 036h, 089h, 016h, 014h, 000h, 05eh, 08dh; 0x111a
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                                ; 0x1128

SEG45C  ENDS
        END
