; UC7D104E.ASM - UNLOCK.EXE ord-19 cell [0x0c7d,0x104e) (977 B of 6795; seg 19 gid 0x1090, census band).
; NEAR TWIN (measured this session): fixup tables identical (79/79); data differs at TWO per-binary immediate sites ([0x089d,0x089f) H=28 13 U=1c 0c; [0x08c5,0x08c7) same pair) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 22 fns (1E-class) 4,130 B + 7 runs 2,665 B = 6,795 checksum-true (both binaries, identical span tables); 79 fixups by-tgt 1:46 15:6 19:6 20:9 40:2 7:10; by-stype st3 73 / st2 2 / st5 4; 71 far-call sites.
; zone md5 fa7befd2ea5154f0eb60880e3416bf11 fixups 13 span 977 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41b4 NEW EXT43 scaffold mint); (15*)(20*)(7*)(40*) neighbor providers (@Op20_* x6 NEW EXT43 scaffold mints); st2 (19,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG19C group in both EXE RSPs target-offset order (splits S43PB2H around the band); BYTE SEGDEF at the 0x0c7d start; mints 3.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 004-exe-opens, org run 20261024-0109, lane ExeOpens. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op7_03cb$qnv:FAR
        EXTRN   @Op7_07b7$qnv:FAR
        EXTRN   @Op7_1f7b$qnv:FAR

        PUBLIC  @Op19_0c7d$qnv
        PUBLIC  @Op19_0cdf$qnv
        PUBLIC  @Op19_0d5d$qnv

SEG19C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG19C

FN0c7d:
@Op19_0c7d$qnv:                          ; = FN0C7D (the SEG19C wiring public)
        DB 08ch, 0d0h, 090h                            ; 0x0c7d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0c80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c89 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h                                  ; 0x0c8e
        DB 014h, 0ffh, 076h, 012h, 06ah, 001h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0c90
        DB 08bh, 046h, 006h, 005h, 050h, 000h, 0ffh, 076h, 008h, 050h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh ; 0x0ca0
        DB 077h, 040h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0a4h, 0fbh, 083h, 0c4h, 01ah, 01fh ; 0x0cb0; e8 -> 0x0860 cross-cell
        DB 05dh, 04dh, 0cbh    ; 0x0043 (XL1628)
        DD      FAR PTR @Op7_1f7b$qnv         ; 0x0cc3 DD +st3 (XL1628 X-plane)
        DB 004h, 000h, 0a4h, 0ffh, 000h, 000h, 000h, 000h, 000h    ; 0x004a (XL1628)
        DB 000h, 000h, 000h, 000h, 000h, 086h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0cd0; st5@0x0cdd (19,0x0cc3) RAW/DEBT
FN0cdf:
@Op19_0cdf$qnv:                          ; = FN0CDF (the SEG19C wiring public)
        DB 08ch                                        ; 0x0cdf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 07ch, 000h ; 0x0ce0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0cec 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh          ; 0x0cf1; st2@0x0cf2 (19,0x0000) RAW/DEBT; st5@0x0cf5 (19,0x0cd1) RAW/DEBT
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x0cf7 9a +st3 -> (40,0x0000) EMITTED
        DB 0c7h, 046h, 092h, 006h                      ; 0x0cfc
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 046h, 0a4h, 050h ; 0x0d00
        CALL    FAR PTR @Op7_03cb$qnv                  ; 0x0d0c 9a +st3 -> (7,0x03cb) EMITTED
        DB 083h, 0c4h, 008h, 066h, 08bh, 046h, 00eh, 066h, 089h, 046h, 082h, 066h, 08bh, 046h, 082h ; 0x0d11
        DB 066h, 089h, 046h, 0e4h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x0d20
        DB 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0a4h, 050h, 00eh, 0e8h, 040h, 0ffh, 083h, 0c4h, 010h ; 0x0d30; e8 -> 0x0c7d intra-cell
        DB 06ah, 002h, 016h, 08dh, 046h, 0a4h, 050h    ; 0x0d40
        CALL    FAR PTR @Op7_07b7$qnv                  ; 0x0d47 9a +st3 -> (7,0x07b7) EMITTED
        DB 083h, 0c4h, 006h, 08bh                      ; 0x0d4c
        DB 046h, 086h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0d50
FN0d5d:
@Op19_0d5d$qnv:                          ; = FN0D5D (the SEG19C wiring public)
        DB 08ch, 0d0h, 090h                            ; 0x0d5d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 014h, 000h ; 0x0d60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d6a 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x0d6f
        DB 08bh, 076h, 01ah, 016h, 08dh, 046h, 0f6h, 050h, 06ah, 001h, 066h, 0ffh, 076h, 016h, 0ffh, 076h ; 0x0d70
        DB 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x0d80
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c8h, 0fah, 083h, 0c4h, 01ah, 039h, 076h, 0f6h, 00fh, 08eh ; 0x0d90; e8 -> 0x0860 cross-cell
        DB 0cbh, 000h, 066h, 083h, 07eh, 016h, 001h, 075h, 00ch, 033h, 0d2h, 033h, 0c0h, 05eh, 08dh, 066h ; 0x0da0
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 066h, 0c7h, 046h, 0f2h, 000h, 000h, 000h, 000h, 066h, 08bh, 046h ; 0x0db0
        DB 016h, 066h, 089h, 046h, 0eeh, 066h, 08bh, 046h, 0eeh, 066h, 003h, 046h, 0f2h, 066h, 0bbh, 002h ; 0x0dc0
        DB 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 066h, 089h, 046h, 0eah, 016h, 08dh, 046h, 0f6h ; 0x0dd0
        DB 050h, 06ah, 000h, 066h, 0ffh, 076h, 0eah, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h ; 0x0de0
        DB 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 05fh ; 0x0df0; e8 -> 0x0860 cross-cell
        DB 0fah, 083h, 0c4h, 01ah, 039h, 076h, 0f6h, 07eh, 00ah, 066h, 08bh, 046h, 0eah, 066h, 089h, 046h ; 0x0e00
        DB 0eeh, 0ebh, 008h, 066h, 08bh, 046h, 0eah, 066h, 089h, 046h, 0f2h, 066h, 08bh, 046h, 0f2h, 066h ; 0x0e10
        DB 040h, 066h, 03bh, 046h, 0eeh, 074h, 007h, 066h, 083h, 07eh, 0eah, 000h, 075h, 00eh, 08bh, 056h ; 0x0e20
        DB 0f4h, 08bh, 046h, 0f2h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 066h, 083h, 07eh, 01ch ; 0x0e30
        DB 000h, 074h, 027h, 0c4h, 05eh, 01ch, 08bh, 046h, 0f6h, 026h, 089h, 007h, 0c4h, 05eh, 01ch, 08bh ; 0x0e40
        DB 046h, 0f8h, 026h, 089h, 047h, 002h, 0c4h, 05eh, 01ch, 08bh, 046h, 0fah, 026h, 089h, 047h, 004h ; 0x0e50
        DB 0c4h, 05eh, 01ch, 08bh, 046h, 0fch, 026h, 089h, 047h, 006h, 0e9h, 058h, 0ffh, 066h, 083h, 07eh ; 0x0e60
        DB 01ch, 000h, 074h, 027h, 0c4h, 05eh, 01ch, 08bh, 046h, 0f6h, 026h, 089h, 007h, 0c4h, 05eh, 01ch ; 0x0e70
        DB 08bh, 046h, 0f8h, 026h, 089h, 047h, 002h, 0c4h, 05eh, 01ch, 08bh, 046h, 0fah, 026h, 089h, 047h ; 0x0e80
        DB 004h, 0c4h, 05eh, 01ch, 08bh, 046h, 0fch, 026h, 089h, 047h, 006h, 08bh, 056h, 018h, 08bh, 046h ; 0x0e90
        DB 016h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0ea0
FN0ea9:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0ea9
        DB 01eh, 08eh, 0d8h, 0b8h, 016h, 000h          ; 0x0eb0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0eb6 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 01ah                ; 0x0ebb
        DB 016h, 08dh, 046h, 0f6h, 050h, 06ah, 001h, 066h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0ffh, 076h ; 0x0ec0
        DB 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0ed0
        DB 006h, 00eh, 0e8h, 07bh, 0f9h, 083h, 0c4h, 01ah, 039h, 076h, 0f6h, 00fh, 08eh, 0dbh, 000h, 066h ; 0x0ee0; e8 -> 0x0860 cross-cell
        DB 083h, 07eh, 016h, 001h, 075h, 01ah, 08bh, 0c6h, 003h, 0c6h, 03bh, 046h, 0f6h, 07dh, 004h, 033h ; 0x0ef0
        DB 0c0h, 0ebh, 003h, 0b8h, 001h, 000h, 099h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0f00
        DB 066h, 0c7h, 046h, 0f2h, 000h, 000h, 000h, 000h, 066h, 08bh, 046h, 016h, 066h, 089h, 046h, 0eeh ; 0x0f10
        DB 033h, 0ffh, 08bh, 046h, 0f6h, 089h, 046h, 0e8h, 066h, 08bh, 046h, 0eeh, 066h, 003h, 046h, 0f2h ; 0x0f20; e8 -> 0x-6570 cross-cell
        DB 066h, 0bbh, 002h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 066h, 089h, 046h, 0eah, 016h ; 0x0f30
        DB 08dh, 046h, 0f6h, 050h, 06ah, 000h, 066h, 0ffh, 076h, 0eah, 0ffh, 076h, 014h, 0ffh, 076h, 012h ; 0x0f40
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0f50
        DB 00eh, 0e8h, 0fch, 0f8h, 083h, 0c4h, 01ah, 039h, 076h, 0f6h, 07eh, 010h, 066h, 08bh, 046h, 0eah ; 0x0f60; e8 -> 0x0860 cross-cell
        DB 066h, 089h, 046h, 0eeh, 08bh, 046h, 0f6h, 089h, 046h, 0e8h, 0ebh, 00bh, 066h, 08bh, 046h, 0eah ; 0x0f70; e8 -> 0x1b67 cross-cell
        DB 066h, 089h, 046h, 0f2h, 08bh, 07eh, 0f6h, 066h, 08bh, 046h, 0f2h, 066h, 040h, 066h, 03bh, 046h ; 0x0f80
        DB 0eeh, 074h, 007h, 066h, 083h, 07eh, 0eah, 000h, 075h, 02dh, 08bh, 0c7h, 003h, 046h, 0e8h, 08bh ; 0x0f90; e8 -> 0x-19d4 cross-cell
        DB 0d6h, 003h, 0d6h, 03bh, 0c2h, 07eh, 011h, 08bh, 056h, 0f4h, 08bh, 046h, 0f2h, 05fh, 05eh, 08dh ; 0x0fa0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ebh, 00fh, 08bh, 056h, 0f0h, 08bh, 046h, 0eeh, 05fh, 05eh ; 0x0fb0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0e9h, 05eh, 0ffh, 08bh, 056h, 018h, 08bh, 046h, 016h ; 0x0fc0
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0fd0
FN0fd9:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0fd9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0fe0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0fe5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 0b8h, 001h          ; 0x0fea
        DB 080h, 0ffh, 0ffh, 066h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 00ch ; 0x0ff0
        DB 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 004h ; 0x1000
        DB 0c4h, 05eh, 006h, 066h, 026h, 089h, 007h, 01fh, 05dh, 04dh, 0cbh ; 0x1010
FN101b:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x101b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1020
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1027 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh                      ; 0x102c
        DB 076h, 006h, 00eh, 0e8h, 0a3h, 0ffh, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 014h, 000h, 0ffh ; 0x1030; e8 -> 0x0fd9 intra-cell
        DB 076h, 008h, 050h, 00eh, 0e8h, 092h, 0ffh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x1040; e8 -> 0x0fd9 intra-cell

; DEBT rows:
;   0x0cc3 st3 -> (7,0x1f7b)
;   0x0cdd st5 -> (19,0x0cc3)
;   0x0cf2 st2 -> (19,0x0000)
;   0x0cf5 st5 -> (19,0x0cd1)

SEG19C  ENDS
        END
