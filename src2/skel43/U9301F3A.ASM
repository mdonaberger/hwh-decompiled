; U9301F3A.ASM - UNLOCK.EXE ord-14 cell [0x1930,0x1f3a) (1546 B of 26256; seg 14 gid 0x1068, census band).
; NEAR TWIN (measured this session): fixup tables identical (272/272); data differs at SEVEN per-binary immediate sites (14 B in 7 clusters of 2 B: [0x19c7,0x19c9) H=44 61 U=2c 58; [0x65e0,0x65e2) H=48 61 U=30 58; [0x65e4,0x65e6) same pair; [0x65ee,0x65f0) H=50 61 U=38 58; [0x65f2,0x65f4) H=4c 61 U=34 58; [0x65f7,0x65f9) H=54 61 U=3c 58; [0x6600,0x6602) H=58 61 U=40 58) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 57 fns (1E-class) 11,715 B + 36 runs 14,541 B = 26,256 checksum-true (both binaries, identical span tables); 272 fixups by-tgt 1:90 13:15 16:6 25:7 28:24 7:36 d:18 e:72 f:4; by-stype st2 19 / st3 216 / st5 37; 182 far-call sites.
; zone md5 051b216515ec218183fba88a1afb60ee fixups 14 span 1546 B
; DEBT CLASSES: st3 -> (13,{690f,6944,69cb,6a59}) + (22,03b1) neighbor providers (NEW EXT43 scaffold mints); (7,*)(15,*)(19,*)(22,03dd)(37,0ddd)(37,103c)(40,*)(1,*) real providers (landed); st2 (14,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C group in both EXE RSPs target-offset order (the S43PA4 split: SEG11C..SEG13C cushions S43PA4A slot between the SEG10C/SEG14C bands); WORD SEGDEF at the 0x1930 start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w2, org run 20261024-0252, lane ExeW2. PARKED UNWIRED.

        .286

        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op37_103c$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op14_0000$qnv:FAR
        EXTRN   @Op14_660a$qnv:FAR

        PUBLIC  @Op14_1930$qnv
        PUBLIC  @Op14_1980$qnv
        PUBLIC  @Op14_1ac6$qnv
        PUBLIC  @Op14_1ad4$qnv
        PUBLIC  @Op14_1aea$qnv
        PUBLIC  @Op14_1d72$qnv
SEG14C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG14C

FN1930:
@Op14_1930$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1930
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x193d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 02bh, 047h, 029h, 066h, 089h ; 0x1942
        DB 046h, 0fah, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 029h, 0c4h, 05eh ; 0x1950
        DB 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 003h, 046h, 0fah, 066h, 050h, 0ffh, 076h, 008h, 0ffh ; 0x1960
        DB 076h, 006h, 00eh, 0e8h, 0a2h, 0feh, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1970; e8 -> 0x1818 cross-cell
FN1980:
@Op14_1980$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1980
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x198c 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 080h, 07eh, 00eh, 000h, 074h, 02dh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh ; 0x1991
        DB 008h, 000h, 074h, 022h, 08ah, 046h, 00eh, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x19a0
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0f5h, 0f1h, 083h, 0c4h, 004h, 052h, 050h, 00eh, 0e8h, 0bfh ; 0x19b0; e8 -> 0x0bad cross-cell; e8 -> 0x1980 intra-cell
        DB 0ffh, 083h, 0c4h, 00ah, 0ebh, 00ch, 0beh, 02ch, 058h, 0c4h, 07eh, 00ah, 0fch, 0b9h, 00ch, 000h ; 0x19c0
        DB 0f3h, 0a5h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 031h, 000h, 00fh, 084h, 0e1h, 000h, 0c4h ; 0x19d0
        DB 05eh, 006h, 026h, 0c4h, 05fh, 031h, 066h, 026h, 081h, 03fh, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 012h ; 0x19e0
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 031h, 066h, 026h, 08bh, 007h, 0c4h, 05eh, 00ah, 066h, 026h ; 0x19f0
        DB 089h, 007h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 031h, 066h, 026h, 081h, 07fh, 004h, 0f0h, 0d8h ; 0x1a00
        DB 0ffh, 0ffh, 074h, 014h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 031h, 066h, 026h, 08bh, 047h, 004h ; 0x1a10
        DB 0c4h, 05eh, 00ah, 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 031h, 066h ; 0x1a20
        DB 026h, 081h, 07fh, 008h, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 014h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x1a30
        DB 031h, 066h, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 00ah, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh ; 0x1a40
        DB 006h, 026h, 0c4h, 05fh, 031h, 066h, 026h, 081h, 07fh, 00ch, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 014h ; 0x1a50
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 031h, 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 00ah, 066h ; 0x1a60
        DB 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 031h, 066h, 026h, 081h, 07fh, 010h ; 0x1a70
        DB 0f0h, 0d8h, 0ffh, 0ffh, 074h, 014h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 031h, 066h, 026h, 08bh ; 0x1a80
        DB 047h, 010h, 0c4h, 05eh, 00ah, 066h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x1a90
        DB 031h, 066h, 026h, 081h, 07fh, 014h, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 014h, 0c4h, 05eh, 006h, 026h ; 0x1aa0
        DB 0c4h, 05fh, 031h, 066h, 026h, 08bh, 047h, 014h, 0c4h, 05eh, 00ah, 066h, 026h, 089h, 047h, 014h ; 0x1ab0
        DB 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x1ac0
@Op14_1ac6$qnv LABEL BYTE                        ; = 0x1ac6 (XL0715 mint)
        DD      FAR PTR @Op14_660a$qnv                  ; 0x1ac6 +st3 -> (14,0x660a) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h ; 0x1aca
        DB 000h, 000h, 000h, 000h ; 0x1ad0
@Op14_1ad4$qnv LABEL BYTE                        ; = 0x1ad4 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x1ad4
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x1ae0; st5@0x1ae8 (14,0x1ac6) RAW/DEBT
FN1aea:
@Op14_1aea$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x1aea
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 04ah, 000h    ; 0x1af0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1af7 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x1afc
        DB      0ffh, 0ffh              ; 0x1afd +st2 -> (14,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op14_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh ; 0x1aff
        DB 0ffh, 0ffh                                  ; 0x1b00; st5@0x1b00 (14,0x1ad4) RAW/DEBT
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x1b02 9a +st3 -> (40,0x0000) EMITTED
        DB 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h, 046h ; 0x1b07
        DB 0b8h, 066h, 089h, 046h, 0b4h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h, 046h, 0c0h, 066h ; 0x1b10
        DB 089h, 046h, 0bch, 066h, 0c7h, 046h, 0c4h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 0c7h, 046h, 0c8h, 0f0h ; 0x1b20
        DB 0d8h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 031h, 000h, 00fh, 085h, 0a9h, 000h ; 0x1b30
        DB 06ah, 018h                                  ; 0x1b40
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x1b42 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x1b47
        DB 00bh, 0c2h, 00fh, 084h, 082h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 066h, 08bh, 046h, 0fah, 066h ; 0x1b50; e8 -> 0x1b69 intra-cell
        DB 089h, 046h, 0d4h, 066h, 083h, 07eh, 0d4h, 000h, 074h, 008h, 08bh, 056h, 0d6h, 08bh, 046h, 0d4h ; 0x1b60
        DB 0ebh, 010h, 06ah, 018h                      ; 0x1b70
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x1b74 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0d6h, 089h    ; 0x1b79
        DB 046h, 0d4h, 00bh, 0c2h, 074h, 045h, 0c4h, 05eh, 0d4h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h ; 0x1b80
        DB 026h, 089h, 047h, 004h, 0c4h, 05eh, 0d4h, 066h, 026h, 089h, 007h, 0c4h, 05eh, 0d4h, 066h, 0b8h ; 0x1b90
        DB 0f0h, 0d8h, 0ffh, 0ffh, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 0d4h, 066h, 026h, 089h, 047h ; 0x1ba0
        DB 008h, 0c4h, 05eh, 0d4h, 066h, 026h, 0c7h, 047h, 010h, 0f0h, 0d8h, 0ffh, 0ffh, 0c4h, 05eh, 0d4h ; 0x1bb0
        DB 066h, 026h, 0c7h, 047h, 014h, 0f0h, 0d8h, 0ffh, 0ffh, 0ebh, 000h, 08bh, 056h, 0d6h, 08bh, 046h ; 0x1bc0
        DB 0d4h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 0c4h, 05eh ; 0x1bd0; e8 -> 0x1bdc intra-cell
        DB 006h, 026h, 089h, 057h, 033h, 026h, 089h, 047h, 031h, 066h, 083h, 07eh, 00ah, 000h, 074h, 01bh ; 0x1be0
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 033h, 026h, 0ffh, 077h, 031h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x1bf0
        DB 00ah, 0b9h, 018h, 000h                      ; 0x1c00
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x1c04 9a +st3 -> (1,0x480f) EMITTED
        DB 0ebh, 01fh, 0c4h, 05eh, 006h, 026h, 0ffh    ; 0x1c09
        DB 077h, 033h, 026h, 0ffh, 077h, 031h          ; 0x1c10
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x1c16 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh                ; 0x1c1b
        DB 006h, 066h, 026h, 0c7h, 047h, 031h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h ; 0x1c20
        DB 07fh, 043h, 000h, 00fh, 085h, 0e0h, 000h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 0ffh ; 0x1c30
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 071h, 0f8h, 083h, 0c4h, 00eh, 052h, 050h, 00eh, 0e8h ; 0x1c40; e8 -> 0x14ba cross-cell; e8 -> 0x0bad cross-cell
        DB 05bh, 0efh, 083h, 0c4h, 004h, 089h, 056h, 0dah, 089h, 046h, 0d8h, 0e9h, 097h, 000h, 06ah, 001h ; 0x1c50
        DB 016h, 08dh, 046h, 0b4h, 050h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 00eh, 0e8h, 011h, 0fdh, 083h ; 0x1c60; e8 -> 0x1980 intra-cell
        DB 0c4h, 00ah, 066h, 081h, 07eh, 0b4h, 0f0h, 0d8h, 0ffh, 0ffh, 075h, 005h, 066h, 033h, 0c0h, 0ebh ; 0x1c70
        DB 004h, 066h, 08bh, 046h, 0b4h, 066h, 089h, 046h, 0d0h, 066h, 081h, 07eh, 0b8h, 0f0h, 0d8h, 0ffh ; 0x1c80
        DB 0ffh, 075h, 005h, 066h, 033h, 0c0h, 0ebh, 004h, 066h, 08bh, 046h, 0b8h, 066h, 089h, 046h, 0cch ; 0x1c90
        DB 066h, 0ffh, 076h, 0d0h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 00eh, 0e8h, 032h, 0fch, 083h, 0c4h ; 0x1ca0; e8 -> 0x18e0 cross-cell
        DB 008h, 066h, 0ffh, 076h, 0cch, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 00eh, 0e8h, 071h, 0fch, 083h ; 0x1cb0; e8 -> 0x1930 intra-cell
        DB 0c4h, 008h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah ; 0x1cc0
        DB 000h, 066h, 06ah, 000h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 090h, 00eh, 0e8h, 0bah, 007h, 083h ; 0x1cd0; e8 -> 0x2499 cross-cell
        DB 0c4h, 018h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 00eh, 0e8h, 00bh, 0efh, 083h, 0c4h, 004h, 089h ; 0x1ce0; e8 -> 0x0bf7 cross-cell
        DB 056h, 0dah, 089h, 046h, 0d8h, 066h, 083h, 07eh, 0d8h, 000h, 074h, 019h, 0ffh, 076h, 008h, 0ffh ; 0x1cf0
        DB 076h, 006h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 00eh, 0e8h, 025h, 0f1h, 083h, 0c4h, 008h, 00ah ; 0x1d00; e8 -> 0x0e31 cross-cell
        DB 0c0h, 00fh, 085h, 049h, 0ffh, 0ebh, 04dh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 031h, 000h ; 0x1d10
        DB 074h, 01dh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 031h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h ; 0x1d20
        DB 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 031h, 066h, 026h, 089h, 007h, 0ffh ; 0x1d30
        DB 076h, 010h, 0ffh, 076h, 00eh, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah ; 0x1d40
        DB 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 090h, 00eh, 0e8h, 038h ; 0x1d50; e8 -> 0x2499 cross-cell
        DB 007h, 083h, 0c4h, 018h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x1d60
        DB 04dh, 0cbh                                  ; 0x1d70
FN1d72:
@Op14_1d72$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x1d72
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1d7f 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 043h, 000h, 00fh, 084h ; 0x1d84
        DB 099h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh, 046h, 00eh, 07fh, 013h ; 0x1d90
        DB 0c4h, 05eh, 00ah, 026h, 0c6h, 007h, 000h, 033h, 0d2h, 033h, 0c0h, 05eh, 08dh, 066h, 0feh, 01fh ; 0x1da0
        DB 05dh, 04dh, 0cbh, 066h, 083h, 07eh, 012h, 0ffh, 075h, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x1db0
        DB 047h, 01dh, 066h, 02bh, 046h, 00eh, 0ebh, 008h, 066h, 08bh, 046h, 012h, 066h, 02bh, 046h, 00eh ; 0x1dc0
        DB 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 00eh, 066h, 003h, 046h, 0fah, 0c4h, 05eh, 006h, 066h ; 0x1dd0
        DB 026h, 03bh, 047h, 01dh, 07eh, 010h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 02bh ; 0x1de0
        DB 046h, 00eh, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x1df0
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 043h, 026h, 08bh, 007h, 003h, 046h, 00eh, 026h, 0ffh, 077h ; 0x1e00
        DB 002h, 050h                                  ; 0x1e10
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x1e12 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 08bh, 056h, 0fch, 08bh, 046h, 0fah ; 0x1e17
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0e9h, 001h, 001h, 0c4h, 05eh, 006h, 066h, 026h ; 0x1e20
        DB 08bh, 047h, 014h, 066h, 089h, 046h, 0f6h, 0ebh, 02bh, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h ; 0x1e30
        DB 01dh, 066h, 029h, 046h, 00eh, 066h, 083h, 07eh, 012h, 0ffh, 074h, 00ch, 0c4h, 05eh, 0f6h, 066h ; 0x1e40
        DB 026h, 08bh, 047h, 01dh, 066h, 029h, 046h, 012h, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 010h ; 0x1e50
        DB 066h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 00eh, 0c4h, 05eh, 0f6h, 066h, 026h ; 0x1e60
        DB 08bh, 047h, 01dh, 066h, 03bh, 046h, 00eh, 07eh, 0c0h, 066h, 083h, 07eh, 0f6h, 000h, 075h, 013h ; 0x1e70
        DB 0c4h, 05eh, 00ah, 026h, 0c6h, 007h, 000h, 033h, 0d2h, 033h, 0c0h, 05eh, 08dh, 066h, 0feh, 01fh ; 0x1e80
        DB 05dh, 04dh, 0cbh, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 076h, 066h, 083h, 07eh ; 0x1e90
        DB 012h, 0ffh, 074h, 00eh, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh, 046h, 012h ; 0x1ea0
        DB 07dh, 00ch, 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 01dh, 02bh, 046h, 00eh, 0ebh, 006h, 08bh, 046h ; 0x1eb0
        DB 012h, 02bh, 046h, 00eh, 08bh, 0f0h, 066h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x1ec0
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 00eh, 0e8h, 094h, 0feh, 083h, 0c4h ; 0x1ed0; e8 -> 0x1d72 intra-cell
        DB 010h, 066h, 00fh, 0bfh, 0c6h, 066h, 001h, 046h, 0fah, 001h, 076h, 00ah, 066h, 083h, 07eh, 012h ; 0x1ee0
        DB 0ffh, 074h, 00ch, 066h, 00fh, 0bfh, 0c6h, 066h, 003h, 046h, 00eh, 066h, 029h, 046h, 012h, 066h ; 0x1ef0
        DB 0c7h, 046h, 00eh, 000h, 000h, 000h, 000h, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 010h, 066h ; 0x1f00
        DB 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 012h, 066h, 083h, 07eh, 012h, 0ffh, 00fh ; 0x1f10
        DB 084h, 07ah, 0ffh, 066h, 083h, 07eh, 012h, 000h, 00fh, 08fh, 071h, 0ffh, 08bh, 056h, 0fch, 08bh ; 0x1f20
        DB 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1f30

; DEBT rows:
;   0x1ac6 st3 -> (14,0x660a)
;   0x1ae8 st5 -> (14,0x1ac6)
;   0x1afd st2 -> (14,0x0000)
;   0x1b00 st5 -> (14,0x1ad4)

SEG14C  ENDS
        END
