; U07DED30.ASM - UNLOCK.EXE ord-14 cell [0x07de,0x0d30) (1362 B of 26256; seg 14 gid 0x1068, census band).
; NEAR TWIN (measured this session): fixup tables identical (272/272); data differs at SEVEN per-binary immediate sites (14 B in 7 clusters of 2 B: [0x19c7,0x19c9) H=44 61 U=2c 58; [0x65e0,0x65e2) H=48 61 U=30 58; [0x65e4,0x65e6) same pair; [0x65ee,0x65f0) H=50 61 U=38 58; [0x65f2,0x65f4) H=4c 61 U=34 58; [0x65f7,0x65f9) H=54 61 U=3c 58; [0x6600,0x6602) H=58 61 U=40 58) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 57 fns (1E-class) 11,715 B + 36 runs 14,541 B = 26,256 checksum-true (both binaries, identical span tables); 272 fixups by-tgt 1:90 13:15 16:6 25:7 28:24 7:36 d:18 e:72 f:4; by-stype st2 19 / st3 216 / st5 37; 182 far-call sites.
; zone md5 80a691f086be6f429bebd8a3762c2f7f fixups 10 span 1362 B
; DEBT CLASSES: st3 -> (13,{690f,6944,69cb,6a59}) + (22,03b1) neighbor providers (NEW EXT43 scaffold mints); (7,*)(15,*)(19,*)(22,03dd)(37,0ddd)(37,103c)(40,*)(1,*) real providers (landed); st2 (14,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C group in both EXE RSPs target-offset order (the S43PA4 split: SEG11C..SEG13C cushions S43PA4A slot between the SEG10C/SEG14C bands); WORD SEGDEF at the 0x07de start; mints 2.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w2, org run 20261024-0252, lane ExeW2. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op40_030b$qnv:FAR
        EXTRN   @Op14_0000$qnv:FAR

        PUBLIC  @Op14_0b6d$qnv
        PUBLIC  @Op14_0bad$qnv
        PUBLIC  @Op14_0bf7$qnv
        PUBLIC  @Op14_0c92$qnv

SEG14C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG14C

FN07de:
        DB 08ch, 0d0h                                  ; 0x07de
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h ; 0x07e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x07eb 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x07f0
        DB      0ffh, 0ffh              ; 0x07f1 +st2 -> (14,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op14_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x07f3
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x07f6 9a +st3 -> (40,0x0000) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h                ; 0x07fb
        DB 083h, 07fh, 010h, 000h, 00fh, 084h, 02dh, 002h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 014h ; 0x0800
        DB 000h, 074h, 04bh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 010h, 026h, 08bh, 047h, 014h, 026h, 00bh ; 0x0810
        DB 047h, 016h, 074h, 03ah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 019h, 0c4h, 05eh, 006h, 026h ; 0x0820
        DB 0c4h, 05fh, 010h, 066h, 026h, 003h, 047h, 019h, 066h, 083h, 0f8h, 004h, 00fh, 08fh, 0f5h, 001h ; 0x0830
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 014h, 026h, 08ah, 047h, 018h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0840
        DB 05fh, 010h, 026h, 0c4h, 05fh, 014h, 026h, 03ah, 047h, 018h, 00fh, 085h, 0d7h, 001h, 0c4h, 05eh ; 0x0850
        DB 006h, 026h, 0c4h, 05fh, 010h, 066h, 026h, 08bh, 047h, 01dh, 0c4h, 05eh, 006h, 066h, 026h, 001h ; 0x0860
        DB 047h, 01dh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 010h, 066h, 026h, 08bh, 047h, 021h, 0c4h, 05eh ; 0x0870
        DB 006h, 066h, 026h, 001h, 047h, 021h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 010h, 066h, 026h, 08bh ; 0x0880
        DB 047h, 019h, 0c4h, 05eh, 006h, 066h, 026h, 001h, 047h, 019h, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x0890
        DB 047h, 014h, 066h, 089h, 046h, 0d8h, 066h, 083h, 07eh, 0d8h, 000h, 075h, 024h, 0c4h, 05eh, 006h ; 0x08a0
        DB 026h, 0c4h, 05fh, 010h, 026h, 08bh, 047h, 016h, 026h, 08bh, 057h, 014h, 0c4h, 05eh, 006h, 026h ; 0x08b0
        DB 089h, 047h, 016h, 026h, 089h, 057h, 014h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 014h, 0ebh ; 0x08c0
        DB 05bh, 0ebh, 00ch, 0c4h, 05eh, 0d8h, 066h, 026h, 08bh, 047h, 010h, 066h, 089h, 046h, 0d8h, 0c4h ; 0x08d0
        DB 05eh, 0d8h, 066h, 026h, 083h, 07fh, 010h, 000h, 075h, 0e9h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x08e0
        DB 010h, 026h, 08bh, 047h, 016h, 026h, 08bh, 057h, 014h, 0c4h, 05eh, 0d8h, 026h, 089h, 047h, 012h ; 0x08f0
        DB 026h, 089h, 057h, 010h, 0c4h, 05eh, 0d8h, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 015h, 0c4h ; 0x0900
        DB 05eh, 0d8h, 026h, 0c4h, 05fh, 010h, 08bh, 046h, 0dah, 08bh, 056h, 0d8h, 026h, 089h, 047h, 00eh ; 0x0910
        DB 026h, 089h, 057h, 00ch, 0c4h, 05eh, 0d8h, 066h, 026h, 08bh, 047h, 010h, 066h, 089h, 046h, 0d8h ; 0x0920
        DB 0ebh, 018h, 0c4h, 05eh, 0d8h, 066h, 08bh, 046h, 006h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh ; 0x0930
        DB 0d8h, 066h, 026h, 08bh, 047h, 010h, 066h, 089h, 046h, 0d8h, 066h, 083h, 07eh, 0d8h, 000h, 075h ; 0x0940
        DB 0e1h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 010h, 066h, 089h, 046h, 0d8h, 0c4h, 05eh, 006h ; 0x0950
        DB 026h, 0c4h, 05fh, 010h, 026h, 08bh, 047h, 012h, 026h, 08bh, 057h, 010h, 0c4h, 05eh, 006h, 026h ; 0x0960
        DB 089h, 047h, 012h, 026h, 089h, 057h, 010h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 010h, 000h ; 0x0970
        DB 074h, 015h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 010h, 08bh, 046h, 008h, 08bh, 056h, 006h, 026h ; 0x0980
        DB 089h, 047h, 00eh, 026h, 089h, 057h, 00ch, 0c4h, 05eh, 0d8h, 066h, 033h, 0c0h, 066h, 026h, 089h ; 0x0990
        DB 047h, 00ch, 0c4h, 05eh, 0d8h, 066h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 0d8h, 066h, 026h, 089h ; 0x09a0
        DB 047h, 008h, 0c4h, 05eh, 0d8h, 066h, 026h, 089h, 047h, 014h, 0c4h, 05eh, 0d8h, 066h, 033h, 0c0h ; 0x09b0
        DB 066h, 026h, 089h, 047h, 021h, 0c4h, 05eh, 0d8h, 066h, 026h, 089h, 047h, 01dh, 066h, 08bh, 046h ; 0x09c0
        DB 0d8h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h ; 0x09d0
        DB 0fch, 0ffh, 076h, 0fah                      ; 0x09e0
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x09e4 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h    ; 0x09e9
        DB 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch ; 0x09f0; e8 -> 0x0a09 intra-cell
        DB 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h ; 0x0a00
        DB 046h, 0e8h, 006h, 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 066h, 026h, 0ffh ; 0x0a10; e8 -> 0x0a1a intra-cell
        DB 04fh, 019h, 0b0h, 001h, 08bh, 056h, 0dch, 036h, 089h, 016h, 014h, 000h, 08dh, 066h, 0feh, 01fh ; 0x0a20
        DB 05dh, 04dh, 0cbh, 0ebh, 00ah, 0b0h, 000h, 08bh, 056h, 0dch, 036h, 089h, 016h, 014h, 000h, 08dh ; 0x0a30
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x0a40
FN0a46:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0a46
        DB 0b8h, 00ch, 000h                            ; 0x0a50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a53 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah ; 0x0a58
        DB 066h, 0c7h, 046h, 0f6h, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0f2h, 000h, 000h, 000h, 000h ; 0x0a60
        DB 080h, 07eh, 00eh, 000h, 075h, 06fh, 0c4h, 05eh, 00ah, 066h, 026h, 083h, 07fh, 014h, 000h, 074h ; 0x0a70
        DB 064h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 014h, 066h, 089h, 046h, 0f6h, 0ebh, 02ch, 0c4h ; 0x0a80
        DB 05eh, 0f6h, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0f6h, 026h, 08bh, 057h ; 0x0a90
        DB 012h, 026h, 08bh, 047h, 010h, 0ebh, 00eh, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 090h, 00eh, 0e8h ; 0x0aa0; e8 -> 0x0c92 intra-cell
        DB 0e0h, 001h, 083h, 0c4h, 004h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 066h, 026h ; 0x0ab0
        DB 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0f6h, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h ; 0x0ac0
        DB 010h, 0ebh, 00eh, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 090h, 00eh, 0e8h, 0b4h, 001h, 083h, 0c4h ; 0x0ad0; e8 -> 0x0c92 intra-cell
        DB 004h, 00bh, 0c2h, 075h, 0aah, 0ebh, 078h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 010h, 000h ; 0x0ae0
        DB 074h, 00dh, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00eh, 0ffh ; 0x0af0
        DB 076h, 0fch, 0ffh, 076h, 0fah, 090h, 00eh, 0e8h, 088h, 001h, 083h, 0c4h, 004h, 089h, 056h, 0f4h ; 0x0b00; e8 -> 0x0c92 intra-cell
        DB 089h, 046h, 0f2h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 090h, 00eh, 0e8h, 01fh, 007h, 083h, 0c4h ; 0x0b10; e8 -> 0x123d cross-cell
        DB 004h, 066h, 083h, 07eh, 0f6h, 000h, 075h, 013h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h ; 0x0b20
        DB 00ch, 0ffh, 076h, 00ah, 090h, 00eh, 0e8h, 047h, 006h, 0ebh, 011h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x0b30; e8 -> 0x1180 cross-cell
        DB 0fah, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 090h, 00eh, 0e8h, 04eh, 004h, 083h, 0c4h, 008h, 066h ; 0x0b40; e8 -> 0x0f9a cross-cell
        DB 08bh, 046h, 0fah, 066h, 089h, 046h, 0f6h, 066h, 08bh, 046h, 0f2h, 066h, 089h, 046h, 0fah, 066h ; 0x0b50
        DB 083h, 07eh, 0fah, 000h, 075h, 081h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0b60
FN0b6d:
@Op14_0b6d$qnv:                          ; = FN0B6D (the SEG14C wiring public)
        DB 08ch, 0d0h, 090h                            ; 0x0b6d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0b70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b7a 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h                                        ; 0x0b7f
        DB 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 0ebh, 00ch, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h ; 0x0b80
        DB 008h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 008h, 000h, 075h, 0e9h ; 0x0b90
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0ba0
FN0bad:
@Op14_0bad$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x0bad
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0bb0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0bba 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h                                        ; 0x0bbf
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0fah, 0ebh, 00ch, 0c4h, 05eh, 0fah ; 0x0bc0
        DB 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 00ah ; 0x0bd0
        DB 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 018h, 000h, 075h, 0e3h, 08bh, 056h, 0fch, 08bh, 046h, 0fah ; 0x0be0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0bf0
FN0bf7:
@Op14_0bf7$qnv:                          ; = FN0BF7 (the SEG14C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0bf7
        DB 0d8h, 0b8h, 004h, 000h                      ; 0x0c00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c04 9a +st3 -> (1,0x41cb) EMITTED
        DB 033h, 0c9h, 066h, 08bh, 046h, 006h, 066h    ; 0x0c09
        DB 089h, 046h, 0fah, 0ebh, 024h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 008h, 000h, 075h, 002h ; 0x0c10
        DB 0ebh, 03bh, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0fah, 0c4h, 05eh ; 0x0c20
        DB 0fah, 026h, 080h, 07fh, 018h, 000h, 075h, 001h, 041h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh ; 0x0c30
        DB 010h, 000h, 074h, 0d1h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 010h, 066h, 089h, 046h, 0fah ; 0x0c40
        DB 0ebh, 022h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 014h, 000h, 075h, 00bh, 033h, 0d2h, 033h ; 0x0c50
        DB 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 014h ; 0x0c60
        DB 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 018h, 000h, 075h, 0d4h, 08bh, 0c1h ; 0x0c70
        DB 049h, 00bh, 0c0h, 075h, 0cdh, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0c80
        DB 04dh, 0cbh                                  ; 0x0c90
FN0c92:
@Op14_0c92$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0c92
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c9f 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 0ebh, 030h, 0c4h, 05eh ; 0x0ca4
        DB 0fah, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 00eh, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 008h ; 0x0cb0
        DB 026h, 080h, 07fh, 018h, 000h, 075h, 00bh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0cc0
        DB 04dh, 0cbh, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0fah, 0c4h, 05eh ; 0x0cd0
        DB 0fah, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 0c5h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h ; 0x0ce0
        DB 010h, 066h, 089h, 046h, 0fah, 0ebh, 022h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 014h, 000h ; 0x0cf0
        DB 075h, 00bh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 0fah ; 0x0d00
        DB 066h, 026h, 08bh, 047h, 014h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 018h ; 0x0d10
        DB 000h, 075h, 0d4h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0d20

; DEBT rows:
;   0x07f1 st2 -> (14,0x0000)
;   0x07f4 st5 -> (14,0x07c8)

SEG14C  ENDS
        END
