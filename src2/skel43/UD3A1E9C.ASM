; UD3A1E9C.ASM - UNLOCK.EXE ord-10 cell [0x1d3a,0x1e9c) (354 B of 7836; seg 10 gid 0x1048, census band).
; NEAR TWIN (measured this session): fixup tables identical (185/185); data differs at EIGHT per-binary immediate sites (16 B in 8 clusters of 2 B: [0x1535,0x1537) H=32 12 U=26 0b; [0x157a,0x157c) same pair; [0x1dcf,0x1dd1) H=1c 34 U=04 2d; [0x1dd3,0x1dd5) H=38 12 U=2c 0b; [0x1dea,0x1dec) same pair; [0x1dee,0x1df0) H=45 12 U=39 0b; [0x1e40,0x1e42) H=36 12 U=2a 0b; [0x1e65,0x1e67) same pair) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 64 fns (1E-class) 7,017 B + 17 runs 819 B = 7,836 checksum-true (both binaries, identical span tables); 185 fixups by-tgt 1:70 12:1 14:6 24:1 25:19 28:5 8:5 9:6 IMP:8 a:64; by-stype st2 7 / st3 170 / st5 8; 118 far-call sites.; 8 of the st5/st3 rows are IMPORT-band imm/call sites (@OpIMP_0003 umbrella; parked RAW where not 9a)
; zone md5 1ff68dfe71c4814af17a8bb35d03cd3a fixups 10 span 354 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41b4 class, landed); (18,12f7)(20,0e39)(20,10bd)(20,19ce)(20,1e01)(37,0269)(37,0284)(37,147c)(8,0352)(8,0b95)(8,0c2a)(8,0d9a) neighbor providers (NEW EXT43 scaffold mints); (9,*)(40,*)(36,0de0)(37,0ddd)(37,103c) real providers (landed); IMP:8 -> @OpIMP_0003 umbrella (landed, no IMPORT.LIB rows); st2 (10,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG10C group in both EXE RSPs target-offset order (the S43PA4 split: SEG11C..SEG13C cushions S43PA4A slot between the SEG10C/SEG14C bands); WORD SEGDEF at the 0x1d3a start; mints 1.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w2, org run 20261024-0252, lane ExeW2. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op10_1e29$qnv

SEG10C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG10C

FN1d3a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x1d3a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h    ; 0x1d40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1d47 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 033h, 0f6h                      ; 0x1d4c
        DB 033h, 0ffh, 0c7h, 046h, 0fch, 000h, 000h, 0c7h, 046h, 0fah, 000h, 000h, 0c7h, 046h, 0f8h, 000h ; 0x1d50
        DB 000h, 0c7h, 046h, 0f6h, 000h, 000h, 08bh, 05eh, 006h, 083h, 0ebh, 002h, 083h, 0fbh, 005h, 00fh ; 0x1d60
        DB 087h, 08ah, 000h, 003h, 0dbh, 02eh, 0ffh, 0a7h, 01dh, 01eh, 00bh, 0ffh, 075h, 00fh, 06ah, 000h ; 0x1d70
        DB 066h, 068h, 000h, 07fh, 000h, 000h          ; 0x1d80
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1d86 9a +st3 -> IMPORT#3:173 EMITTED
        DB 08bh, 0f8h, 08bh, 0f7h, 0ebh                ; 0x1d8b
        DB 077h, 083h, 07eh, 0fch, 000h, 075h, 010h, 06ah, 000h, 066h, 068h, 001h, 07fh, 000h, 000h ; 0x1d90
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1d9f 9a +st3 -> IMPORT#3:173 EMITTED
        DB 089h, 046h, 0fch, 08bh, 076h, 0fch, 0ebh, 05ch, 083h, 07eh, 0fah, 000h ; 0x1da4
        DB 075h, 010h, 06ah, 000h, 066h, 068h, 002h, 07fh, 000h, 000h ; 0x1db0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1dba 9a +st3 -> IMPORT#3:173 EMITTED
        DB 089h                                        ; 0x1dbf
        DB 046h, 0fah, 08bh, 076h, 0fah, 0ebh, 041h, 083h, 07eh, 0f8h, 000h, 075h, 010h, 0ffh, 036h, 004h ; 0x1dc0
        DB 02dh, 01eh, 068h, 02ch, 00bh                ; 0x1dd0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1dd5 9a +st3 -> IMPORT#3:173 EMITTED
        DB 089h, 046h, 0f8h, 08bh, 076h, 0f8h          ; 0x1dda
        DB 0ebh, 026h, 083h, 07eh, 0f6h, 000h, 075h, 010h, 0ffh, 036h, 004h, 02dh, 01eh, 068h, 039h, 00bh ; 0x1de0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1df0 9a +st3 -> IMPORT#3:173 EMITTED
        DB 089h, 046h, 0f6h, 08bh, 076h, 0f6h, 0ebh, 00bh, 0b0h, 000h, 05fh ; 0x1df5
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 00bh, 0f6h, 074h, 006h, 056h ; 0x1e00
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1e0d 9a +st3 -> IMPORT#3:69 EMITTED
        DB 0b0h, 001h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 07ah, 01dh, 091h ; 0x1e12
        DB 01dh, 0c7h, 01dh, 0ach, 01dh, 0fdh, 01dh, 0e2h, 01dh ; 0x1e20
FN1e29:
@Op10_1e29$qnv:                          ; = FN1E29 (the SEG10C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1e29
        DB 01eh, 08eh, 0d8h, 0b8h, 002h, 000h          ; 0x1e30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1e36 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 0a1h                ; 0x1e3b
        DB 02ah, 00bh, 089h, 046h, 0fch, 056h, 00eh, 0e8h, 0f0h, 0feh, 083h, 0c4h, 002h, 00ah, 0c0h, 075h ; 0x1e40; e8 -> 0x1d3a intra-cell
        DB 012h, 083h, 0feh, 006h, 07ch, 004h, 06ah, 005h, 0ebh, 002h, 06ah, 002h, 00eh, 0e8h, 0dah, 0feh ; 0x1e50; e8 -> 0x1d3a intra-cell
        DB 083h, 0c4h, 002h, 089h, 036h, 02ah, 00bh, 08bh, 046h, 0fch, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x1e60
        DB 04dh, 0cbh                                  ; 0x1e70
FN1e72:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1e72
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1e7e 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1e83
FN1e87:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1e87
        DB 0d8h, 033h, 0c0h                            ; 0x1e90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1e93 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1e98

SEG10C  ENDS
        END
