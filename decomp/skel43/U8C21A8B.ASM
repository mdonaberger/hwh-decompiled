; U8C21A8B.ASM - UNLOCK.EXE ord-19 cell [0x18c2,0x1a8b) (457 B of 6795; seg 19 gid 0x1090, census band).
; NEAR TWIN (measured this session): fixup tables identical (79/79); data differs at TWO per-binary immediate sites ([0x089d,0x089f) H=28 13 U=1c 0c; [0x08c5,0x08c7) same pair) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 22 fns (1E-class) 4,130 B + 7 runs 2,665 B = 6,795 checksum-true (both binaries, identical span tables); 79 fixups by-tgt 1:46 15:6 19:6 20:9 40:2 7:10; by-stype st3 73 / st2 2 / st5 4; 71 far-call sites.
; zone md5 d3c7366b72cc906b8a48130d2579f87b fixups 11 span 457 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41b4 NEW EXT43 scaffold mint); (15*)(20*)(7*)(40*) neighbor providers (@Op20_* x6 NEW EXT43 scaffold mints); st2 (19,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG19C group in both EXE RSPs target-offset order (splits S43PB2H around the band); WORD SEGDEF at the 0x18c2 start; mints 4.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 004-exe-opens, org run 20261024-0109, lane ExeOpens. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op7_03cb$qnv:FAR
        EXTRN   @Op7_07b7$qnv:FAR
        EXTRN   @Op7_1f7b$qnv:FAR

        PUBLIC  @Op19_18c2$qnv
        PUBLIC  @Op19_1922$qnv
        PUBLIC  @Op19_19b1$qnv
        PUBLIC  @Op19_1a2e$qnv

SEG19C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG19C

FN18c2:
@Op19_18c2$qnv:                          ; = FN18C2 (the SEG19C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x18c2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x18ce 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h, 066h, 0ffh, 076h, 01eh, 0ffh, 076h, 01ch, 0ffh, 076h, 01ah, 0ffh ; 0x18d3
        DB 076h, 018h, 0ffh, 076h, 016h, 066h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh ; 0x18e0
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 054h, 0ffh, 083h ; 0x18f0; e8 -> 0x1853 cross-cell
        DB 0c4h, 01eh, 01fh, 05dh, 04dh, 0cbh    ; 0x003e (XL1628)
        DD      FAR PTR @Op7_1f7b$qnv         ; 0x1906 DD +st3 (XL1628 X-plane)
        DB 004h, 000h, 0a4h, 0ffh, 000h, 000h    ; 0x0048 (XL1628)
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 086h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x1910
        DB 0ffh, 0ffh                                  ; 0x1920; st5@0x1920 (19,0x1906) RAW/DEBT
FN1922:
@Op19_1922$qnv:                          ; = FN1922 (the SEG19C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 07ch, 000h ; 0x1922
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x192f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh          ; 0x1934; st2@0x1935 (19,0x0000) RAW/DEBT; st5@0x1938 (19,0x1914) RAW/DEBT
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x193a 9a +st3 -> (40,0x0000) EMITTED
        DB 0c7h                                        ; 0x193f
        DB 046h, 092h, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0a4h, 050h ; 0x1940
        CALL    FAR PTR @Op7_03cb$qnv                  ; 0x194f 9a +st3 -> (7,0x03cb) EMITTED
        DB 083h, 0c4h, 008h, 066h, 08bh, 046h, 016h, 066h, 089h, 046h, 082h, 066h ; 0x1954
        DB 08bh, 046h, 082h, 066h, 089h, 046h, 0e4h, 08ah, 046h, 01ah, 050h, 066h, 0ffh, 076h, 016h, 0ffh ; 0x1960
        DB 076h, 014h, 0ffh, 076h, 012h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 0e4h, 016h, 08dh, 046h, 0a4h ; 0x1970
        DB 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c2h ; 0x1980; e8 -> 0x1853 cross-cell
        DB 0feh, 083h, 0c4h, 01eh, 06ah, 002h, 016h, 08dh, 046h, 0a4h, 050h ; 0x1990
        CALL    FAR PTR @Op7_07b7$qnv                  ; 0x199b 9a +st3 -> (7,0x07b7) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 046h, 086h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x19a0
        DB 0cbh                                        ; 0x19b0
FN19b1:
@Op19_19b1$qnv:                          ; = FN19B1 (the SEG19C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 040h, 000h ; 0x19b1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x19be 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c7h, 046h, 0beh, 000h, 000h, 066h, 08bh, 046h, 01eh, 066h, 089h ; 0x19c3
        DB 046h, 0c0h, 066h, 08bh, 046h, 022h, 066h, 089h, 046h, 0c4h, 066h, 0c7h, 046h, 0c8h, 001h, 000h ; 0x19d0
        DB 000h, 000h, 066h, 06ah, 000h, 06ah, 001h, 066h, 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 0ffh, 076h ; 0x19e0
        DB 016h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x19f0
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 046h, 0beh, 050h, 00eh, 0e8h, 03eh, 0f6h ; 0x1a00; e8 -> 0x104e cross-cell
        DB 083h, 0c4h, 022h, 08dh, 076h, 0cch, 08ch, 0d0h, 0c4h, 07eh, 026h, 01eh, 08eh, 0d8h, 0fch, 0b9h ; 0x1a10
        DB 014h, 000h, 0f3h, 0a5h, 01fh, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1a20
FN1a2e:
@Op19_1a2e$qnv:                          ; = FN1A2E (the SEG19C wiring public)
        DB 08ch, 0d0h                                  ; 0x1a2e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 040h, 000h ; 0x1a30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1a3b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c7h, 046h, 0beh, 001h, 000h, 066h, 08bh, 046h, 01eh, 066h, 089h, 046h, 0f4h, 066h, 06ah, 000h ; 0x1a40
        DB 06ah, 001h, 066h, 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0ffh ; 0x1a50
        DB 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x1a60
        DB 076h, 006h, 016h, 08dh, 046h, 0beh, 050h, 00eh, 0e8h, 0d3h, 0f5h, 083h, 0c4h, 022h, 08bh, 056h ; 0x1a70; e8 -> 0x104e cross-cell
        DB 0fah, 08bh, 046h, 0f8h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1a80

; DEBT rows:
;   0x1906 st3 -> (7,0x1f7b)
;   0x1920 st5 -> (19,0x1906)
;   0x1935 st2 -> (19,0x0000)
;   0x1938 st5 -> (19,0x1914)

SEG19C  ENDS
        END
