; UBD71158.ASM - UNLOCK.EXE ord-10 cell [0x0bd7,0x1158) (1409 B of 7836; seg 10 gid 0x1048, census band).
; NEAR TWIN (measured this session): fixup tables identical (185/185); data differs at EIGHT per-binary immediate sites (16 B in 8 clusters of 2 B: [0x1535,0x1537) H=32 12 U=26 0b; [0x157a,0x157c) same pair; [0x1dcf,0x1dd1) H=1c 34 U=04 2d; [0x1dd3,0x1dd5) H=38 12 U=2c 0b; [0x1dea,0x1dec) same pair; [0x1dee,0x1df0) H=45 12 U=39 0b; [0x1e40,0x1e42) H=36 12 U=2a 0b; [0x1e65,0x1e67) same pair) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 64 fns (1E-class) 7,017 B + 17 runs 819 B = 7,836 checksum-true (both binaries, identical span tables); 185 fixups by-tgt 1:70 12:1 14:6 24:1 25:19 28:5 8:5 9:6 IMP:8 a:64; by-stype st2 7 / st3 170 / st5 8; 118 far-call sites.; 8 of the st5/st3 rows are IMPORT-band imm/call sites (@OpIMP_0003 umbrella; parked RAW where not 9a)
; zone md5 3a2aba5d64df8f908e338b094a509baf fixups 25 span 1409 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41b4 class, landed); (18,12f7)(20,0e39)(20,10bd)(20,19ce)(20,1e01)(37,0269)(37,0284)(37,147c)(8,0352)(8,0b95)(8,0c2a)(8,0d9a) neighbor providers (NEW EXT43 scaffold mints); (9,*)(40,*)(36,0de0)(37,0ddd)(37,103c) real providers (landed); IMP:8 -> @OpIMP_0003 umbrella (landed, no IMPORT.LIB rows); st2 (10,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG10C group in both EXE RSPs target-offset order (the S43PA4 split: SEG11C..SEG13C cushions S43PA4A slot between the SEG10C/SEG14C bands); BYTE SEGDEF at the 0x0bd7 start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w2, org run 20261024-0252, lane ExeW2. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op37_0269$qnv:FAR
        EXTRN   @Op37_0284$qnv:FAR

SEG10C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG10C

FN0bd7:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0bd7
        DB 0d8h, 0b8h, 004h, 000h                      ; 0x0be0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0be4 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h                                  ; 0x0be9
        CALL    FAR PTR @Op37_0269$qnv                 ; 0x0beb 9a +st3 -> (37,0x0269) EMITTED
        DB 083h, 0c4h, 002h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x0bf0
        DB 006h, 026h, 0ffh, 077h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 004h, 026h, 0c4h, 01fh, 026h ; 0x0c00
        DB 0ffh, 09fh, 0c0h, 000h, 083h, 0c4h, 00ah, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x0c10
        CALL    FAR PTR @Op37_0284$qnv                 ; 0x0c1d 9a +st3 -> (37,0x0284) EMITTED
        DB 00bh, 0c0h, 074h, 007h                      ; 0x0c22
        CALL    FAR PTR @Op37_0284$qnv                 ; 0x0c26 9a +st3 -> (37,0x0284) EMITTED
        DB 0ebh, 003h, 0b8h, 040h, 0ffh                ; 0x0c2b
        DB 0c4h, 05eh, 006h, 026h, 089h, 047h, 011h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh ; 0x0c30
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0c40
FN0c44:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h ; 0x0c44
        DB 000h                                        ; 0x0c50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c51 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h                                  ; 0x0c56
        CALL    FAR PTR @Op37_0269$qnv                 ; 0x0c58 9a +st3 -> (37,0x0269) EMITTED
        DB 083h, 0c4h, 002h                            ; 0x0c5d
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 089h, 046h, 0fah, 0ebh, 05ah, 0ffh, 076h ; 0x0c60
        DB 010h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh ; 0x0c70
        DB 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0c4h, 000h, 083h, 0c4h, 00ch, 089h, 056h, 0f8h, 089h ; 0x0c80
        DB 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 016h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 011h ; 0x0c90
        DB 000h, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh ; 0x0ca0
        DB 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 054h, 083h ; 0x0cb0
        DB 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 09fh ; 0x0cc0
        CALL    FAR PTR @Op37_0284$qnv                 ; 0x0ccf 9a +st3 -> (37,0x0284) EMITTED
        DB 00bh, 0c0h, 074h, 007h                      ; 0x0cd4
        CALL    FAR PTR @Op37_0284$qnv                 ; 0x0cd8 9a +st3 -> (37,0x0284) EMITTED
        DB 0ebh, 003h, 0b8h                            ; 0x0cdd
        DB 040h, 0ffh, 0c4h, 05eh, 006h, 026h, 089h, 047h, 011h, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh ; 0x0ce0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0cf0
FN0cf4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x0cf4
        DB 000h                                        ; 0x0d00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d01 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h                                  ; 0x0d06
        CALL    FAR PTR @Op37_0269$qnv                 ; 0x0d08 9a +st3 -> (37,0x0269) EMITTED
        DB 083h, 0c4h, 002h                            ; 0x0d0d
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x0d10
        DB 006h, 026h, 0ffh, 077h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 004h, 026h, 0c4h, 01fh, 026h ; 0x0d20
        DB 0ffh, 09fh, 0c4h, 000h, 083h, 0c4h, 00ch, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x0d30
        CALL    FAR PTR @Op37_0284$qnv                 ; 0x0d3d 9a +st3 -> (37,0x0284) EMITTED
        DB 00bh, 0c0h, 074h, 007h                      ; 0x0d42
        CALL    FAR PTR @Op37_0284$qnv                 ; 0x0d46 9a +st3 -> (37,0x0284) EMITTED
        DB 0ebh, 003h, 0b8h, 040h, 0ffh                ; 0x0d4b
        DB 0c4h, 05eh, 006h, 026h, 089h, 047h, 011h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh ; 0x0d50
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0d60
FN0d64:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h ; 0x0d64
        DB 000h                                        ; 0x0d70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d71 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 00eh, 06ah, 000h    ; 0x0d76
        CALL    FAR PTR @Op37_0269$qnv                 ; 0x0d7d 9a +st3 -> (37,0x0269) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 089h, 046h ; 0x0d82
        DB 0fah, 0ebh, 078h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah ; 0x0d90
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 070h, 083h, 0c4h, 008h, 08bh, 0f8h, 03bh, 0f7h, 07fh, 040h ; 0x0da0
        DB 056h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h ; 0x0db0
        DB 01fh, 026h, 0ffh, 09fh, 0c8h, 000h, 083h, 0c4h, 00ah, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h ; 0x0dc0
        DB 083h, 07eh, 0f6h, 000h, 074h, 018h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 011h, 000h, 000h, 08bh ; 0x0dd0
        DB 056h, 0f8h, 08bh, 046h, 0f6h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ebh, 002h ; 0x0de0
        DB 02bh, 0f7h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x0df0
        DB 05fh, 054h, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h ; 0x0e00
        DB 075h, 081h                                  ; 0x0e10
        CALL    FAR PTR @Op37_0284$qnv                 ; 0x0e12 9a +st3 -> (37,0x0284) EMITTED
        DB 00bh, 0c0h, 074h, 007h                      ; 0x0e17
        CALL    FAR PTR @Op37_0284$qnv                 ; 0x0e1b 9a +st3 -> (37,0x0284) EMITTED
        DB 0ebh, 003h, 0b8h, 040h, 0ffh, 0c4h, 05eh, 006h, 026h, 089h, 047h, 011h, 033h, 0d2h, 033h, 0c0h ; 0x0e20
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0e30
FN0e39:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0e39
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x0e40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e46 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h                                  ; 0x0e4b
        CALL    FAR PTR @Op37_0269$qnv                 ; 0x0e4d 9a +st3 -> (37,0x0269) EMITTED
        DB 083h, 0c4h, 002h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h ; 0x0e52
        DB 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 004h, 026h, 0c4h ; 0x0e60
        DB 01fh, 026h, 0ffh, 09fh, 0c8h, 000h, 083h, 0c4h, 00ah, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x0e70
        DB 083h, 07eh, 0fah, 000h, 074h, 004h, 033h, 0c0h, 0ebh, 013h ; 0x0e80
        CALL    FAR PTR @Op37_0284$qnv                 ; 0x0e8a 9a +st3 -> (37,0x0284) EMITTED
        DB 00bh                                        ; 0x0e8f
        DB 0c0h, 074h, 007h                            ; 0x0e90
        CALL    FAR PTR @Op37_0284$qnv                 ; 0x0e93 9a +st3 -> (37,0x0284) EMITTED
        DB 0ebh, 003h, 0b8h, 040h, 0ffh, 0c4h, 05eh, 006h ; 0x0e98
        DB 026h, 089h, 047h, 011h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0ea0
        DB 0cbh                                        ; 0x0eb0
FN0eb1:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0eb1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ebe 9a +st3 -> (1,0x41cb) EMITTED
        DB 080h, 07eh, 00eh, 000h, 074h, 00dh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 00ah ; 0x0ec3
        DB 026h, 08bh, 047h, 008h, 0ebh, 00bh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 006h, 026h, 08bh, 047h ; 0x0ed0
        DB 004h, 0ebh, 069h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh ; 0x0ee0
        DB 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 080h, 000h ; 0x0ef0
        DB 083h, 0c4h, 00ch, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 08bh, 046h, 0f6h, 00bh, 046h, 0f8h, 074h ; 0x0f00
        DB 028h, 066h, 083h, 07eh, 010h, 000h, 074h, 00bh, 0c4h, 05eh, 010h, 066h, 08bh, 046h, 0fah, 066h ; 0x0f10
        DB 026h, 089h, 007h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 011h, 000h, 000h, 08bh, 056h, 0f8h, 08bh ; 0x0f20
        DB 046h, 0f6h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h ; 0x0f30
        DB 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 054h, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h ; 0x0f40
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 08ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 011h ; 0x0f50
        DB 040h, 0ffh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0f60
FN0f6d:
        DB 08ch, 0d0h, 090h                            ; 0x0f6d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0f70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f7a 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h                                        ; 0x0f7f
        DB 06ah, 000h, 016h, 08dh, 046h, 0fah, 050h, 06ah, 001h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh ; 0x0f80
        DB 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 078h, 083h ; 0x0f90
        DB 0c4h, 012h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 08bh, 046h, 0f6h, 00bh, 046h, 0f8h, 074h, 01ah ; 0x0fa0
        DB 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h ; 0x0fb0
        DB 0c4h, 01fh, 026h, 0ffh, 09fh, 0ach, 000h, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0fc0
        DB 0cbh                                        ; 0x0fd0
FN0fd1:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0fd1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0fde 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 016h, 08dh, 046h, 0fah, 050h, 06ah, 001h, 0ffh, 076h, 00ch ; 0x0fe3
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h ; 0x0ff0
        DB 0ffh, 05fh, 078h, 083h, 0c4h, 012h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 08bh, 046h, 0f6h, 00bh ; 0x1000
        DB 046h, 0f8h, 074h, 00bh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 011h, 03eh, 0ffh, 0ebh, 037h, 0ffh ; 0x1010
        DB 076h, 016h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh ; 0x1020
        DB 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 0c4h, 05eh, 006h ; 0x1030
        DB 026h, 0c4h, 05fh, 004h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0e0h, 000h, 083h, 0c4h, 012h, 0c4h ; 0x1040
        DB 05eh, 006h, 026h, 089h, 047h, 011h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1050
FN105d:
        DB 08ch, 0d0h, 090h                            ; 0x105d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x1060
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x106a 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h                                        ; 0x106f
        DB 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h, 0fah, 050h, 06ah, 001h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x1070
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x1080
        DB 078h, 083h, 0c4h, 012h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 08bh, 046h, 0f2h, 00bh, 046h, 0f4h ; 0x1090
        DB 074h, 027h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0ffh, 076h ; 0x10a0
        DB 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0b0h, 000h, 083h ; 0x10b0
        DB 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 089h, 047h, 011h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x10c0
FN10d0:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x10d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x10dd 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 016h, 08dh, 046h, 0fah, 050h, 06ah, 001h, 0ffh, 076h, 00ch, 0ffh ; 0x10e2
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x10f0
        DB 05fh, 078h, 083h, 0c4h, 012h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 08bh, 046h, 0f2h, 00bh, 046h ; 0x1100
        DB 0f4h, 074h, 026h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0ffh, 076h ; 0x1110
        DB 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 098h, 000h, 083h ; 0x1120
        DB 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 089h, 047h, 011h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 011h ; 0x1130
        DB 000h, 075h, 008h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 0ebh, 006h, 0bah, 0ffh, 0ffh, 0b8h, 0ffh ; 0x1140
        DB 0ffh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1150

SEG10C  ENDS
        END
