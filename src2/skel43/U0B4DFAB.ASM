; U0B4DFAB.ASM - UNLOCK.EXE ord-28 cell [0x0b4d,0x0fab) (1118 B of 4011; seg 28 gid 0x10d8, census band).
; NEAR TWIN (measured this session): fixup tables identical (176/176); data differs at 44 B in 15 clusters of the per-binary DGROUP-immediate class ([0x05eb,0x05ed) H=08 20 U=f4 18; [0x05f6,0x05f8); [0x06fc,0x06fe); [0x0707,0x0709); [0x097b,0x097d) H=0c 20 U=f8 18; [0x09cb,0x09cd) H=1c 34 U=04 2d; [0x0e68,0x0e6e) H=76 75 U=5e 6c; [0x0ec9,0x0ecb); [0x0ed3,0x0ed5); [0x0ede,0x0eec); [0x0efb,0x0efd); [0x0f1b,0x0f37); [0x0f4f,0x0f59); [0x0f61,0x0f63); [0x0f6e,0x0f70)) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 36 fns (1E-class) 3,708 B + 3 runs 303 B = 4,011 checksum-true (both binaries, identical span tables); 176 fixups by-tgt 1:51 11:2 14:2 19:1 1c:47 1d:4 26:2 IMP:66 b:1; by-stype st2 4 / st3 118 / st5 54; 65 far-call sites.; 66 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 e4e0f033ec2340b53451f9945cfb3d81 fixups 84 span 1118 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (landed); (38,*) real providers (landed); (11,*)(17,*)(20,*)(25,*)(29,*) neighbor providers (NEW EXT43 scaffold mints this round); IMP:66 -> @OpIMP umbrellas (landed, no IMPORT.LIB rows); zero self 9a far-calls (no fold sites); st2 (28,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG28C group in both EXE RSPs target-offset order (the PB3 pad shrinks to SEG29C..SEG37C; this chain slots before it); BYTE SEGDEF at the 0x0b4d start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w3, org run 20261024-0401, lane ExeW3. WIRED-READY (parked pending the CEO's boot).

        .286

        PUBLIC  @Op28_0d45$qnv, @Op28_0d22$qnv, @Op28_0cff$qnv, @Op28_0cae$qnv, @Op28_0c1d$qnv, @Op28_0bf9$qnv, @Op28_0bc9$qnv, @Op28_0b80$qnv, @Op28_0b4d$qnv
        PUBLIC  @Op28_0e48$qnv
        PUBLIC  @Op28_0e75$qnv
        PUBLIC  @Op28_0e8f$qnv
        PUBLIC  @Op28_0f01$qnv
        PUBLIC  @Op28_0f7d$qnv
        PUBLIC  @Op28_0d6c$qnv

        EXTRN   @Op11_1260$qnv:FAR
        EXTRN   @Op17_1ce6$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op1_488c$qnv:FAR
        EXTRN   @Op20_11f8$qnv:FAR
        EXTRN   @Op25_17af$qnv:FAR
        EXTRN   @Op28_0090$qnv:FAR
        EXTRN   @Op28_00d9$qnv:FAR
        EXTRN   @Op28_00fa$qnv:FAR
        EXTRN   @Op28_011a$qnv:FAR
        EXTRN   @Op28_015a$qnv:FAR
        EXTRN   @Op28_01c3$qnv:FAR
        EXTRN   @Op28_0219$qnv:FAR
        EXTRN   @Op28_031e$qnv:FAR
        EXTRN   @Op28_03b8$qnv:FAR
        EXTRN   @Op28_03ed$qnv:FAR
        EXTRN   @Op28_045d$qnv:FAR
        EXTRN   @Op28_04a8$qnv:FAR
        EXTRN   @Op28_0506$qnv:FAR
        EXTRN   @Op28_0617$qnv:FAR
        EXTRN   @Op28_0728$qnv:FAR
        EXTRN   @Op28_07cd$qnv:FAR
        EXTRN   @Op28_086e$qnv:FAR
        EXTRN   @Op28_0a68$qnv:FAR
        EXTRN   @Op28_0ad6$qnv:FAR
        EXTRN   @Op29_0a76$qnv:FAR
        EXTRN   @Op29_2890$qnv:FAR
        EXTRN   @Op29_28f5$qnv:FAR
        EXTRN   @Op29_2970$qnv:FAR
        EXTRN   ENABLEWINDOW:FAR
        EXTRN   GETSCROLLPOS:FAR
        EXTRN   GETSCROLLRANGE:FAR
        EXTRN   GETWINDOWRECT:FAR
        EXTRN   MOVEWINDOW:FAR
        EXTRN   SETSCROLLPOS:FAR
        EXTRN   SETSCROLLRANGE:FAR
        EXTRN   SHOWWINDOW:FAR

SEG28C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG28C

FN0b4d:
@Op28_0b4d$qnv:                         ; mint @ 0x0b4d (XL1628 provider round)
        DB 08ch, 0d0h, 090h    ; 0x0000 (XL1628)
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0b50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b59 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh                                  ; 0x0b5e
        DB 006h, 026h, 0ffh, 077h, 023h, 06ah, 002h, 0ffh, 076h, 00ah, 0ffh, 076h, 00eh, 0c4h, 05eh, 006h ; 0x0b60
        DB 026h, 08ah, 047h, 025h, 0b4h, 000h, 050h    ; 0x0b70
        CALL    FAR PTR SETSCROLLRANGE                ; 0x0b77 9a +st3 -> IMPORT#3:64 EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0b7c
FN0b80:
@Op28_0b80$qnv:                         ; mint @ 0x0b80 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h    ; 0x0033 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b8d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 023h, 06ah, 002h, 016h, 08dh, 046h, 0fch, 050h ; 0x0b92
        DB 016h, 08dh, 046h, 0fah, 050h                ; 0x0ba0
        CALL    FAR PTR GETSCROLLRANGE                ; 0x0ba5 9a +st3 -> IMPORT#3:65 EMITTED
        DB 066h, 00fh, 0bfh, 046h, 0fch, 0c4h          ; 0x0baa
        DB 05eh, 00ah, 066h, 026h, 089h, 007h, 066h, 00fh, 0bfh, 046h, 0fah, 0c4h, 05eh, 00eh, 066h, 026h ; 0x0bb0
        DB 089h, 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0bc0
FN0bc9:
@Op28_0bc9$qnv:                         ; mint @ 0x0bc9 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x007c (XL1628)
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0bd0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0bd5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h          ; 0x0bda
        DB 023h, 06ah, 002h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 025h, 0b4h, 000h, 050h ; 0x0be0
        CALL    FAR PTR SETSCROLLPOS                ; 0x0bf0 9a +st3 -> IMPORT#3:62 EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0bf5
FN0bf9:
@Op28_0bf9$qnv:                         ; mint @ 0x0bf9 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x00ac (XL1628)
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0c00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c05 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h          ; 0x0c0a
        DB 023h, 06ah, 002h                            ; 0x0c10
        CALL    FAR PTR GETSCROLLPOS                ; 0x0c13 9a +st3 -> IMPORT#3:63 EMITTED
        DB 099h, 01fh, 05dh, 04dh, 0cbh                ; 0x0c18
FN0c1d:
@Op28_0c1d$qnv:                         ; mint @ 0x0c1d (XL1628 provider round)
        DB 08ch, 0d0h, 090h    ; 0x00d0 (XL1628)
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0c20
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c2a 9a +st3 -> (1,0x41cb) EMITTED
        DB 08dh                                        ; 0x0c2f
        DB 046h, 0f6h, 016h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0b9h, 008h, 000h ; 0x0c30
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0c3d 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 026h, 000h, 074h, 030h, 016h, 08dh, 046h ; 0x0c42
        DB 0f6h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 028h, 026h, 0ffh, 077h, 026h ; 0x0c50
        CALL    FAR PTR @Op20_11f8$qnv                 ; 0x0c5d 9a +st3 -> (20,0x11f8) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0fah, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x0c62
        DB 028h, 026h, 0ffh, 077h, 026h                ; 0x0c70
        CALL    FAR PTR @Op20_11f8$qnv                 ; 0x0c75 9a +st3 -> (20,0x11f8) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h          ; 0x0c7a
        DB 026h, 0ffh, 077h, 023h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 08bh, 046h, 0fch, 02bh, 046h, 0f8h ; 0x0c80
        DB 050h, 08bh, 046h, 0fah, 02bh, 046h, 0f6h, 050h, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 025h, 0b4h ; 0x0c90
        DB 000h, 050h                                  ; 0x0ca0
        CALL    FAR PTR MOVEWINDOW                ; 0x0ca2 9a +st3 -> IMPORT#3:56 EMITTED
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0ca7
FN0cae:
@Op28_0cae$qnv:                         ; mint @ 0x0cae (XL1628 provider round)
        DB 08ch, 0d0h    ; 0x0161 (XL1628)
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0cb0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0cbb 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 023h, 016h, 08dh, 046h, 0f6h, 050h ; 0x0cc0
        CALL    FAR PTR GETWINDOWRECT                ; 0x0ccc 9a +st3 -> IMPORT#3:32 EMITTED
        DB 0c4h, 05eh, 00ah, 08bh, 046h, 0f6h, 026h, 089h, 047h, 002h, 0c4h, 05eh, 00ah, 08bh, 046h ; 0x0cd1
        DB 0fah, 026h, 089h, 047h, 006h, 0c4h, 05eh, 00ah, 08bh, 046h, 0f8h, 026h, 089h, 007h, 0c4h, 05eh ; 0x0ce0
        DB 00ah, 08bh, 046h, 0fch, 026h, 089h, 047h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0cf0
FN0cff:
@Op28_0cff$qnv:                         ; mint @ 0x0cff (XL1628 provider round)
        DB 08ch    ; 0x01b2 (XL1628)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0d00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d0b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 023h, 06ah, 004h ; 0x0d10
        CALL    FAR PTR SHOWWINDOW                ; 0x0d19 9a +st3 -> IMPORT#3:42 EMITTED
        DB 01fh, 05dh                                  ; 0x0d1e
        DB 04dh, 0cbh                                  ; 0x0d20
FN0d22:
@Op28_0d22$qnv:                         ; mint @ 0x0d22 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x01d5 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d2e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 023h, 06ah, 000h ; 0x0d33
        CALL    FAR PTR SHOWWINDOW                ; 0x0d3c 9a +st3 -> IMPORT#3:42 EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0d41
FN0d45:
@Op28_0d45$qnv:                         ; mint @ 0x0d45 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h    ; 0x01f8 (XL1628)
        DB 0c0h                                        ; 0x0d50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d51 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 023h, 08ah, 046h, 00ah ; 0x0d56
        DB 0b4h, 000h, 050h                            ; 0x0d60
        CALL    FAR PTR ENABLEWINDOW                ; 0x0d63 9a +st3 -> IMPORT#3:34 EMITTED
        DB 01fh, 05dh, 04dh, 0cbh    ; 0x021b (XL1628)
@Op28_0d6c$qnv:                         ; mint @ 0x0d6c (U-C pubdef re-pin)
        DD      FAR PTR @Op17_1ce6$qnv        ; 0x0d6c DD +st3 (XL1628 X-plane)
        DB 000h, 000h, 000h, 000h    ; 0x0223 (XL1628)
        DD      FAR PTR @Op28_0a68$qnv        ; 0x0d74 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_00d9$qnv        ; 0x0d78 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_00fa$qnv        ; 0x0d7c DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_011a$qnv        ; 0x0d80 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_015a$qnv        ; 0x0d84 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_01c3$qnv        ; 0x0d88 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_0219$qnv        ; 0x0d8c DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_031e$qnv        ; 0x0d90 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_03b8$qnv        ; 0x0d94 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_03ed$qnv        ; 0x0d98 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_0ad6$qnv        ; 0x0d9c DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_04a8$qnv        ; 0x0da0 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_0506$qnv        ; 0x0da4 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_0617$qnv        ; 0x0da8 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_0728$qnv        ; 0x0dac DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_07cd$qnv        ; 0x0db0 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_086e$qnv        ; 0x0db4 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_0b4d$qnv        ; 0x0db8 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_0b80$qnv        ; 0x0dbc DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_0bc9$qnv        ; 0x0dc0 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_0bf9$qnv        ; 0x0dc4 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_0c1d$qnv        ; 0x0dc8 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_0cae$qnv        ; 0x0dcc DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_0cff$qnv        ; 0x0dd0 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_0d22$qnv        ; 0x0dd4 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_0d45$qnv        ; 0x0dd8 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op11_1260$qnv        ; 0x0ddc DD +st3 (XL1628 X-plane)
        DB 000h, 000h, 000h, 000h    ; 0x0293 (XL1628)
        DD      FAR PTR @Op28_0090$qnv        ; 0x0de4 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_00d9$qnv        ; 0x0de8 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_00fa$qnv        ; 0x0dec DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_011a$qnv        ; 0x0df0 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_015a$qnv        ; 0x0df4 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_01c3$qnv        ; 0x0df8 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_0219$qnv        ; 0x0dfc DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_031e$qnv        ; 0x0e00 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_03b8$qnv        ; 0x0e04 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_03ed$qnv        ; 0x0e08 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_045d$qnv        ; 0x0e0c DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_04a8$qnv        ; 0x0e10 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_0506$qnv        ; 0x0e14 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_0617$qnv        ; 0x0e18 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_0728$qnv        ; 0x0e1c DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_07cd$qnv        ; 0x0e20 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op28_086e$qnv        ; 0x0e24 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op1_488c$qnv         ; 0x0e28 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op1_488c$qnv         ; 0x0e2c DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op1_488c$qnv         ; 0x0e30 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op1_488c$qnv         ; 0x0e34 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op1_488c$qnv         ; 0x0e38 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op1_488c$qnv         ; 0x0e3c DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op1_488c$qnv         ; 0x0e40 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op1_488c$qnv         ; 0x0e44 DD +st3 (XL1628 X-plane)
FN0e48:
@Op28_0e48$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0e48
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0e50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e54 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h                            ; 0x0e59
        CALL    FAR PTR @Op29_2890$qnv                 ; 0x0e5c 9a +st3 -> (29,0x2890) EMITTED
        DB 08bh, 0f0h, 066h, 033h, 0c0h, 066h, 0a3h, 05eh, 06ch, 066h, 0a3h, 05ah, 06ch, 08bh, 0c6h ; 0x0e61
        DB 05eh, 01fh, 05dh, 04dh, 0cbh                ; 0x0e70
FN0e75:
@Op28_0e75$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0e75
        DB 0c0h                                        ; 0x0e80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e81 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op29_28f5$qnv                 ; 0x0e86 9a +st3 -> (29,0x28f5) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0e8b
FN0e8f:
@Op28_0e8f$qnv:
        DB 08ch                                        ; 0x0e8f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0e90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e9b 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 056h, 0c4h, 05eh, 006h, 026h, 0c7h, 007h, 000h, 000h, 0c4h ; 0x0ea0
        DB 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 008h ; 0x0eb0
        DB 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 0a1h, 05eh, 06ch, 066h, 026h, 089h, 047h, 00ch ; 0x0ec0
        DB 066h, 083h, 03eh, 05ah, 06ch, 000h, 075h, 008h, 066h, 08bh, 046h, 006h, 066h, 0a3h, 05ah, 06ch ; 0x0ed0
        DB 066h, 083h, 03eh, 05eh, 06ch, 000h, 074h, 00dh, 0c4h, 01eh, 05eh, 06ch, 066h, 08bh, 046h, 006h ; 0x0ee0
        DB 066h, 026h, 089h, 047h, 008h, 066h, 08bh, 046h, 006h, 066h, 0a3h, 05eh, 06ch, 01fh, 05dh, 04dh ; 0x0ef0
        DB 0cbh                                        ; 0x0f00
FN0f01:
@Op28_0f01$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0f01
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f0e 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op29_0a76$qnv                 ; 0x0f13 9a +st3 -> (29,0x0a76) EMITTED
        DB 066h, 083h, 03eh, 05ah, 06ch, 000h, 074h, 056h ; 0x0f18
        DB 0ebh, 04ah, 066h, 0a1h, 05ah, 06ch, 066h, 089h, 046h, 0fah, 0c4h, 01eh, 05ah, 06ch, 066h, 026h ; 0x0f20
        DB 08bh, 047h, 008h, 066h, 0a3h, 05ah, 06ch, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 002h, 066h, 068h ; 0x0f30
        DB 057h, 041h, 056h, 045h                      ; 0x0f40
        CALL    FAR PTR @Op25_17af$qnv                 ; 0x0f44 9a +st3 -> (25,0x17af) EMITTED
        DB 083h, 0c4h, 006h, 066h, 083h, 03eh, 05ah    ; 0x0f49
        DB 06ch, 000h, 075h, 00bh, 066h, 0c7h, 006h, 05eh, 06ch, 000h, 000h, 000h, 000h, 0ebh, 017h, 0c4h ; 0x0f50
        DB 01eh, 05ah, 06ch, 066h, 026h, 0c7h, 047h, 00ch, 000h, 000h, 000h, 000h, 0c4h, 01eh, 05ah, 06ch ; 0x0f60
        DB 026h, 083h, 03fh, 001h, 074h, 0ach, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0f70
FN0f7d:
@Op28_0f7d$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x0f7d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0f80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f89 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh                                  ; 0x0f8e
        DB 076h, 010h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0f90
        CALL    FAR PTR @Op29_2970$qnv                 ; 0x0f9f 9a +st3 -> (29,0x2970) EMITTED
        DB 083h, 0c4h, 00eh, 01fh, 05dh, 04dh, 0cbh    ; 0x0fa4

; DEBT rows:
;   0x0d6c st3 -> (17,0x1ce6)
;   0x0d74 st3 -> (28,0x0a68)
;   0x0d78 st3 -> (28,0x00d9)
;   0x0d7c st3 -> (28,0x00fa)
;   0x0d80 st3 -> (28,0x011a)
;   0x0d84 st3 -> (28,0x015a)
;   0x0d88 st3 -> (28,0x01c3)
;   0x0d8c st3 -> (28,0x0219)
;   0x0d90 st3 -> (28,0x031e)
;   0x0d94 st3 -> (28,0x03b8)
;   0x0d98 st3 -> (28,0x03ed)
;   0x0d9c st3 -> (28,0x0ad6)
;   0x0da0 st3 -> (28,0x04a8)
;   0x0da4 st3 -> (28,0x0506)
;   0x0da8 st3 -> (28,0x0617)
;   0x0dac st3 -> (28,0x0728)
;   0x0db0 st3 -> (28,0x07cd)
;   0x0db4 st3 -> (28,0x086e)
;   0x0db8 st3 -> (28,0x0b4d)
;   0x0dbc st3 -> (28,0x0b80)
;   0x0dc0 st3 -> (28,0x0bc9)
;   0x0dc4 st3 -> (28,0x0bf9)
;   0x0dc8 st3 -> (28,0x0c1d)
;   0x0dcc st3 -> (28,0x0cae)
;   0x0dd0 st3 -> (28,0x0cff)
;   0x0dd4 st3 -> (28,0x0d22)
;   0x0dd8 st3 -> (28,0x0d45)
;   0x0ddc st3 -> (11,0x1260)
;   0x0de4 st3 -> (28,0x0090)
;   0x0de8 st3 -> (28,0x00d9)
;   0x0dec st3 -> (28,0x00fa)
;   0x0df0 st3 -> (28,0x011a)
;   0x0df4 st3 -> (28,0x015a)
;   0x0df8 st3 -> (28,0x01c3)
;   0x0dfc st3 -> (28,0x0219)
;   0x0e00 st3 -> (28,0x031e)
;   0x0e04 st3 -> (28,0x03b8)
;   0x0e08 st3 -> (28,0x03ed)
;   0x0e0c st3 -> (28,0x045d)
;   0x0e10 st3 -> (28,0x04a8)
;   0x0e14 st3 -> (28,0x0506)
;   0x0e18 st3 -> (28,0x0617)
;   0x0e1c st3 -> (28,0x0728)
;   0x0e20 st3 -> (28,0x07cd)
;   0x0e24 st3 -> (28,0x086e)
;   0x0e28 st3 -> (1,0x488c)
;   0x0e2c st3 -> (1,0x488c)
;   0x0e30 st3 -> (1,0x488c)
;   0x0e34 st3 -> (1,0x488c)
;   0x0e38 st3 -> (1,0x488c)
;   0x0e3c st3 -> (1,0x488c)
;   0x0e40 st3 -> (1,0x488c)
;   0x0e44 st3 -> (1,0x488c)

SEG28C  ENDS
        END
