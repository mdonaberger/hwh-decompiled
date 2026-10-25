; O45_112E.ASM - MAIN16.DLL ord-45 cell [0x112e,0x133d) (527 B of 6788; seg 45 gid 0x1160, the 527-B run [0x112e,0x133d)).
; Segment md5 0fd5d0b936a6d5a409c951390d4a2cfa. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 24: st3 x17, st5 x7; far-call sites 0; import sites 4.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG45C block in
; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27B.ASM's SEG45C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x112e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2c, org run 20261023-2328, lane WaveW2c.

        .286

        EXTRN   @Op2_0d71$qnv:FAR
        EXTRN   @Op2_0ec1$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   CLOSECLIPBOARD:FAR
        EXTRN   SETCLIPBOARDDATA:FAR
        EXTRN   __MOD_MMEDIA:FAR
        EXTRN   __MOD_TOOLHELP:FAR

SEG45C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG45C

        DB 056h                                                                              ; 0x112e
        CALL   FAR PTR __MOD_TOOLHELP                                                        ; 0x112f st3@ import mr1 ord18 EMITTED (KERNEL!18=__MOD_TOOLHELP via IMPORT.LIB)
        DB 089h, 096h, 07eh, 0ffh, 089h, 086h, 07ch, 0ffh, 066h, 08bh, 046h, 0eah, 066h, 089h; 0x1134
        DB 086h, 06ch, 0ffh, 066h, 0c7h, 086h, 074h, 0ffh, 000h, 000h, 000h, 000h, 0ebh, 04ah; 0x1142
        DB 0c4h, 09eh, 06ch, 0ffh, 026h, 08ah, 007h, 098h, 03dh, 00dh, 000h, 075h, 022h, 0c4h; 0x1150
        DB 09eh, 07ch, 0ffh, 026h, 0c6h, 007h, 00dh, 0ffh, 086h, 07ch, 0ffh, 0c4h, 09eh, 07ch; 0x115e
        DB 0ffh, 026h, 0c6h, 007h, 00ah, 0ffh, 086h, 07ch, 0ffh, 0c4h, 09eh, 06ch, 0ffh, 0ffh; 0x116c
        DB 086h, 06ch, 0ffh, 0ebh, 016h, 0c4h, 09eh, 06ch, 0ffh, 026h, 08ah, 007h, 0c4h, 09eh; 0x117a
        DB 07ch, 0ffh, 026h, 088h, 007h, 0ffh, 086h, 06ch, 0ffh, 0ffh, 086h, 07ch, 0ffh, 066h; 0x1188
        DB 0ffh, 086h, 074h, 0ffh, 066h, 08bh, 086h, 074h, 0ffh, 066h, 03bh, 086h, 078h, 0ffh; 0x1196
        DB 07ch, 0aah, 056h                                                                  ; 0x11a4
        CALL   FAR PTR __MOD_MMEDIA                                                          ; 0x11a7 st3@ import mr1 ord19 EMITTED (KERNEL!19=__MOD_MMEDIA via IMPORT.LIB)
        DB 06ah, 001h, 056h                                                                  ; 0x11ac
        CALL   FAR PTR SETCLIPBOARDDATA                                                      ; 0x11af st3@ import mr2 ord141 EMITTED (USER!141=SETCLIPBOARDDATA via IMPORT.LIB)
        CALL   FAR PTR CLOSECLIPBOARD                                                        ; 0x11b4 st3@ import mr2 ord138 EMITTED (USER!138=CLOSECLIPBOARD via IMPORT.LIB)
        DB 080h, 07eh, 00ah, 000h, 074h, 06fh, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah; 0x11b9
        DB 000h, 066h, 0ffh, 076h, 0fah, 066h, 0ffh, 076h, 0f6h, 066h, 06ah, 000h, 0c4h, 05eh; 0x11c7
        DB 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h                              ; 0x11d5
        CALL   FAR PTR @Op2_0d71$qnv                                                         ; 0x11de st3@ (2,0xd71) EMITTED
        DB 083h, 0c4h, 01ch, 016h, 08dh, 086h, 064h, 0ffh, 050h, 016h, 08dh, 086h, 068h, 0ffh; 0x11e3
        DB 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h            ; 0x11f1
        CALL   FAR PTR @Op2_0ec1$qnv                                                         ; 0x11fd st3@ (2,0xec1) EMITTED
        DB 083h, 0c4h, 00ch, 066h, 0ffh, 0b6h, 064h, 0ffh, 066h, 0ffh, 0b6h, 068h, 0ffh, 0ffh; 0x1202
        DB 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh; 0x1210
        DB 00ch, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 060h, 026h, 0c6h, 047h; 0x121e
        DB 014h, 001h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 090h, 002h, 06ah, 002h, 016h; 0x122c
        DB 08dh, 046h, 0d2h, 050h                                                            ; 0x123a
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x123e st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0e2h, 050h                        ; 0x1243
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x124d st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0f2h, 050h, 09ah, 0ffh, 0ffh, 000h; 0x1252 | st3@ (48,0x0a42) park @0x125d
        DB 000h, 083h, 0c4h, 006h, 08bh, 046h, 0a0h, 036h, 0a3h, 014h, 000h, 05eh, 08dh, 066h; 0x1260
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0f2h, 0ffh, 000h; 0x126e | st3@ (20,0x1e91) park @0x1273
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0e6h, 0ffh, 000h, 000h, 000h, 000h, 000h; 0x127c | st3@ (20,0x1e91) park @0x127d
        DB 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0e2h, 0ffh, 000h, 000h, 000h, 000h, 000h; 0x128a | st3@ (4,0x294a) park @0x128b
        DB 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0deh, 0ffh, 000h, 000h, 000h, 000h, 000h; 0x1298 | st3@ (4,0x294a) park @0x1299
        DB 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0dah, 0ffh, 000h, 000h, 000h, 000h, 000h; 0x12a6 | st3@ (4,0x294a) park @0x12a7
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0c6h, 0ffh, 000h, 000h, 000h, 000h, 000h; 0x12b4 | st3@ (8,0x1b7b) park @0x12b5
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0b2h, 0ffh, 000h, 000h, 000h, 000h, 000h; 0x12c2 | st3@ (8,0x1b7b) park @0x12c3
        DB 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0aeh, 0ffh, 000h, 000h, 000h, 000h, 000h; 0x12d0 | st3@ (4,0x294a) park @0x12d1
        DB 000h, 000h, 000h, 000h, 000h, 090h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh; 0x12de | st5@ (45,0x1273) park @0x12eb
        DB 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h; 0x12ec
        DB 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 01eh, 000h, 005h; 0x12fa | st5@ (45,0x128b) park @0x12fb
        DB 000h, 004h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 02eh; 0x1308 | st5@ (45,0x1299) park @0x130b
        DB 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh; 0x1316 | st5@ (45,0x12b5) park @0x1323; st5@ (45,0x12a7) park @0x131b
        DB 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h; 0x1324 | st5@ (45,0x12c3) park @0x132b
        DB 000h, 0ffh, 0ffh, 04eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh                  ; 0x1332 | st5@ (45,0x12d1) park @0x133b

SEG45C  ENDS
        END
