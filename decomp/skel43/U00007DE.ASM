; U00007DE.ASM - UNLOCK.EXE ord-14 cell [0x0000,0x07de) (2014 B of 26256; seg 14 gid 0x1068, census band).
; NEAR TWIN (measured this session): fixup tables identical (272/272); data differs at SEVEN per-binary immediate sites (14 B in 7 clusters of 2 B: [0x19c7,0x19c9) H=44 61 U=2c 58; [0x65e0,0x65e2) H=48 61 U=30 58; [0x65e4,0x65e6) same pair; [0x65ee,0x65f0) H=50 61 U=38 58; [0x65f2,0x65f4) H=4c 61 U=34 58; [0x65f7,0x65f9) H=54 61 U=3c 58; [0x6600,0x6602) H=58 61 U=40 58) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 57 fns (1E-class) 11,715 B + 36 runs 14,541 B = 26,256 checksum-true (both binaries, identical span tables); 272 fixups by-tgt 1:90 13:15 16:6 25:7 28:24 7:36 d:18 e:72 f:4; by-stype st2 19 / st3 216 / st5 37; 182 far-call sites.
; zone md5 920c3eaacf08b01c77c1577bf19e2872 fixups 38 span 2014 B
; DEBT CLASSES: st3 -> (13,{690f,6944,69cb,6a59}) + (22,03b1) neighbor providers (NEW EXT43 scaffold mints); (7,*)(15,*)(19,*)(22,03dd)(37,0ddd)(37,103c)(40,*)(1,*) real providers (landed); st2 (14,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C group in both EXE RSPs target-offset order (the S43PA4 split: SEG11C..SEG13C cushions S43PA4A slot between the SEG10C/SEG14C bands); WORD SEGDEF at the 0x0000 start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w2, org run 20261024-0252, lane ExeW2. PARKED UNWIRED.

        .286

        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op40_030b$qnv:FAR
        EXTRN   @Op7_007a$qnv:FAR
        EXTRN   @Op7_00d0$qnv:FAR
        EXTRN   @Op13_690f$qnv:FAR
        EXTRN   @Op14_6684$qnv:FAR

        PUBLIC  @Op14_0000$qnv
        PUBLIC  @Op14_00fc$qnv
        PUBLIC  @Op14_010a$qnv
        PUBLIC  @Op14_0120$qnv
        PUBLIC  @Op14_0238$qnv
        PUBLIC  @Op14_0246$qnv
        PUBLIC  @Op14_0254$qnv
        PUBLIC  @Op14_0262$qnv
        PUBLIC  @Op14_05ff$qnv
        PUBLIC  @Op14_060d$qnv
        PUBLIC  @Op14_07ba$qnv
        PUBLIC  @Op14_07c8$qnv
SEG14C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG14C

FN0000:
@Op14_0000$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000c 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 047h ; 0x0011
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x001a 9a +st3 -> (1,0x415e) EMITTED
        DB 083h                                        ; 0x001f
        DB 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 0beh, 000h, 0ffh, 076h ; 0x0020
        DB 008h, 0ffh, 076h, 006h                      ; 0x0030
        CALL    FAR PTR @Op7_007a$qnv                  ; 0x0034 9a +st3 -> (7,0x007a) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h ; 0x0039
        MOV     WORD PTR ES:[BX+2], SEG @Op14_6684$qnv   ; 0x0043 +st2a1 -> (14,0x6684) EMITTED
        DB 026h, 0c7h, 007h, 08ch, 066h, 0c4h, 05eh, 006h, 066h, 033h, 0c0h ; 0x0045
        DB 066h, 026h, 089h, 047h, 014h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 006h ; 0x0050
        DB 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 006h ; 0x0060
        DB 026h, 0c6h, 047h, 018h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 019h, 000h, 000h, 000h ; 0x0070
        DB 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 043h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h ; 0x0080
        DB 066h, 026h, 0c7h, 047h, 01dh, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h ; 0x0090
        DB 021h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 033h, 0c0h, 066h, 026h, 089h, 047h, 029h ; 0x00a0
        DB 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 025h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 02dh ; 0x00b0
        DB 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 031h, 000h, 000h, 000h, 000h ; 0x00c0
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 03dh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 03eh ; 0x00d0
        DB 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 042h, 000h, 066h, 036h, 0ffh, 006h ; 0x00e0
        DB 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x00f0
@Op14_00fc$qnv LABEL BYTE                        ; = 0x00fc (XL0715 mint)
        DD      FAR PTR @Op13_690f$qnv                  ; 0x00fc +st3 -> (13,0x690f) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0100
@Op14_010a$qnv LABEL BYTE                        ; = 0x010a (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh ; 0x010a
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 0ffh, 0ffh, 0ffh, 0ffh ; 0x0110; st5@0x011e (14,0x00fc) RAW/DEBT
FN0120:
@Op14_0120$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h ; 0x0120
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x012d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 0b8h ; 0x0132
        DB      0ffh, 0ffh              ; 0x0137 +st2 -> (14,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op14_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x0139
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x013c 9a +st3 -> (40,0x0000) EMITTED
        DB 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 00fh, 084h, 0d9h, 000h ; 0x0141
        DB 0c4h, 05eh, 006h ; 0x0150
        MOV     WORD PTR ES:[BX+2], SEG @Op14_6684$qnv   ; 0x0157 +st2a1 -> (14,0x6684) EMITTED
        DB 026h, 0c7h, 007h, 08ch, 066h, 0ebh, 057h ; 0x0159
        DB 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 090h, 00eh, 0e8h, 0d2h, 010h, 083h, 0c4h, 004h, 066h, 08bh ; 0x0160; e8 -> 0x123d cross-cell
        DB 046h, 0d8h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh ; 0x0170
        DB 076h, 0fch, 0ffh, 076h, 0fah                ; 0x0180
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x0185 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h          ; 0x018a
        DB 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h ; 0x0190; e8 -> 0x01aa intra-cell
        DB 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h ; 0x01a0
        DB 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 014h, 066h ; 0x01b0; e8 -> 0x01bb intra-cell
        DB 089h, 046h, 0d8h, 066h, 083h, 0f8h, 000h, 075h, 097h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh ; 0x01c0
        DB 031h, 000h, 074h, 013h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 033h, 026h, 0ffh, 077h, 031h ; 0x01d0
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x01df 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 043h, 000h ; 0x01e4
        DB 074h, 013h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 045h, 026h, 0ffh, 077h, 043h ; 0x01f0
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x01fd 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0202
        CALL    FAR PTR @Op7_00d0$qnv                  ; 0x020d 9a +st3 -> (7,0x00d0) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0212
        DB 006h                                        ; 0x0220
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x0221 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h ; 0x0226
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0230
@Op14_0238$qnv LABEL BYTE                        ; = 0x0238 (XL0715 mint)
        DD      FAR PTR @Op13_690f$qnv                  ; 0x0238 +st3 -> (13,0x690f) EMITTED
        DB 087h, 020h, 0fah, 0ffh ; 0x023c
        DB 000h, 000h, 000h, 000h, 000h, 000h ; 0x0240
@Op14_0246$qnv LABEL BYTE                        ; = 0x0246 (XL0715 mint)
        DD      FAR PTR @Op13_690f$qnv                  ; 0x0246 +st3 -> (13,0x690f) EMITTED
        DB 087h, 020h, 0f6h, 0ffh, 000h, 000h ; 0x024a
        DB 000h, 000h, 000h, 000h ; 0x0250
@Op14_0254$qnv LABEL BYTE                        ; = 0x0254 (XL0715 mint)
        DD      FAR PTR @Op13_690f$qnv                  ; 0x0254 +st3 -> (13,0x690f) EMITTED
        DB 087h, 020h, 0f2h, 0ffh, 000h, 000h, 000h, 000h ; 0x0258
        DB 000h, 000h ; 0x0260
@Op14_0262$qnv LABEL BYTE                        ; = 0x0262 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0d4h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0262
        DB 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0270; st5@0x0276 (14,0x0238) RAW/DEBT
        DB 016h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0280; st5@0x0286 (14,0x0246) RAW/DEBT; st5@0x028e (14,0x0254) RAW/DEBT
FN0290:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 042h, 000h ; 0x0290
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x029d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x02a2
        DB      0ffh, 0ffh              ; 0x02a3 +st2 -> (14,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op14_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x02a5
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x02a8 9a +st3 -> (40,0x0000) EMITTED
        DB 0c4h, 05eh, 006h                            ; 0x02ad
        DB 026h, 080h, 07fh, 018h, 000h, 00fh, 084h, 06fh, 001h, 06ah, 047h ; 0x02b0
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x02bb 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 020h, 0c7h, 046h, 0e0h ; 0x02c0
        DB 00eh, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 024h, 0fdh, 083h, 0c4h, 004h, 066h ; 0x02d0; e8 -> 0x0000 intra-cell
        DB 036h, 083h, 02eh, 010h, 000h, 002h, 0c7h, 046h, 0e0h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch ; 0x02e0
        DB 08bh, 046h, 0fah, 089h, 056h, 0c2h, 089h, 046h, 0c0h, 0c4h, 05eh, 0c0h, 026h, 0c6h, 047h, 018h ; 0x02f0
        DB 001h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 014h, 066h, 089h, 046h, 0d0h, 066h, 0c7h, 046h ; 0x0300
        DB 0cch, 000h, 000h, 000h, 000h, 0ebh, 010h, 0c4h, 05eh, 0d0h, 066h, 026h, 08bh, 047h, 010h, 066h ; 0x0310
        DB 089h, 046h, 0d0h, 066h, 0ffh, 046h, 0cch, 066h, 083h, 07eh, 0cch, 002h, 07ch, 0e9h, 0c4h, 05eh ; 0x0320
        DB 006h, 066h, 026h, 08bh, 047h, 019h, 066h, 083h, 0c0h, 0feh, 0c4h, 05eh, 0c0h, 066h, 026h, 089h ; 0x0330
        DB 047h, 019h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 019h, 002h, 000h, 000h, 000h, 0c4h, 05eh ; 0x0340
        DB 0d0h, 026h, 0c4h, 05fh, 00ch, 026h, 0c7h, 047h, 012h, 000h, 000h, 026h, 0c7h, 047h, 010h, 000h ; 0x0350
        DB 000h, 0c4h, 05eh, 0d0h, 066h, 026h, 0c7h, 047h, 00ch, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h ; 0x0360
        DB 066h, 026h, 08bh, 047h, 01dh, 066h, 089h, 046h, 0c8h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h ; 0x0370
        DB 021h, 066h, 089h, 046h, 0c4h, 0c4h, 05eh, 0c0h, 066h, 08bh, 046h, 0d0h, 066h, 026h, 089h, 047h ; 0x0380
        DB 014h, 0ebh, 050h, 0c4h, 05eh, 0d0h, 066h, 026h, 08bh, 047h, 01dh, 066h, 029h, 046h, 0c8h, 0c4h ; 0x0390
        DB 05eh, 0d0h, 066h, 026h, 08bh, 047h, 01dh, 0c4h, 05eh, 0c0h, 066h, 026h, 001h, 047h, 01dh, 0c4h ; 0x03a0
        DB 05eh, 0d0h, 066h, 026h, 08bh, 047h, 021h, 066h, 029h, 046h, 0c4h, 0c4h, 05eh, 0d0h, 066h, 026h ; 0x03b0
        DB 08bh, 047h, 021h, 0c4h, 05eh, 0c0h, 066h, 026h, 001h, 047h, 021h, 0c4h, 05eh, 0d0h, 066h, 08bh ; 0x03c0
        DB 046h, 0c0h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 0d0h, 066h, 026h, 08bh, 047h, 010h, 066h ; 0x03d0
        DB 089h, 046h, 0d0h, 066h, 083h, 07eh, 0d0h, 000h, 075h, 0a9h, 066h, 0ffh, 076h, 0c8h, 0ffh, 076h ; 0x03e0
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0bfh, 013h, 083h, 0c4h, 008h, 066h, 0ffh, 076h, 0c4h ; 0x03f0; e8 -> 0x17b8 cross-cell
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 00dh, 014h, 083h, 0c4h, 008h, 0ffh, 076h ; 0x0400; e8 -> 0x1818 cross-cell
        DB 0c2h, 0ffh, 076h, 0c0h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 07bh, 00bh, 083h ; 0x0410; e8 -> 0x0f9a cross-cell
        DB 0c4h, 008h, 0e9h, 0cch, 001h, 0e9h, 0c9h, 001h, 06ah, 047h ; 0x0420
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x042a 9a +st3 -> (1,0x415e) EMITTED
        DB 083h                                        ; 0x042f
        DB 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 074h, 020h, 0c7h, 046h, 0e0h, 01eh ; 0x0430
        DB 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 00eh, 0e8h, 0b5h, 0fbh, 083h, 0c4h, 004h, 066h, 036h ; 0x0440; e8 -> 0x0000 intra-cell
        DB 083h, 02eh, 010h, 000h, 002h, 0c7h, 046h, 0e0h, 016h, 000h, 0ebh, 000h, 08bh, 056h, 0f8h, 08bh ; 0x0450
        DB 046h, 0f6h, 089h, 056h, 0c2h, 089h, 046h, 0c0h, 06ah, 047h ; 0x0460
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x046a 9a +st3 -> (1,0x415e) EMITTED
        DB 083h                                        ; 0x046f
        DB 0c4h, 002h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 00bh, 0c2h, 074h, 020h, 0c7h, 046h, 0e0h, 026h ; 0x0470
        DB 000h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 00eh, 0e8h, 075h, 0fbh, 083h, 0c4h, 004h, 066h, 036h ; 0x0480; e8 -> 0x0000 intra-cell
        DB 083h, 02eh, 010h, 000h, 002h, 0c7h, 046h, 0e0h, 016h, 000h, 0ebh, 000h, 08bh, 056h, 0f4h, 08bh ; 0x0490
        DB 046h, 0f2h, 089h, 056h, 0beh, 089h, 046h, 0bch, 0c4h, 05eh, 0bch, 0b0h, 001h, 026h, 088h, 047h ; 0x04a0
        DB 018h, 0c4h, 05eh, 0c0h, 026h, 088h, 047h, 018h, 0c4h, 05eh, 0bch, 066h, 08bh, 046h, 006h, 066h ; 0x04b0
        DB 026h, 089h, 047h, 008h, 0c4h, 05eh, 0c0h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 006h, 066h ; 0x04c0
        DB 026h, 08bh, 047h, 014h, 066h, 089h, 046h, 0d0h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 014h ; 0x04d0
        DB 0c4h, 05eh, 0c0h, 066h, 026h, 089h, 047h, 014h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0c0h, 066h ; 0x04e0
        DB 026h, 089h, 047h, 014h, 0c4h, 05eh, 0c0h, 066h, 08bh, 046h, 0bch, 066h, 026h, 089h, 047h, 010h ; 0x04f0
        DB 0c4h, 05eh, 0bch, 066h, 08bh, 046h, 0c0h, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 0c0h, 066h ; 0x0500
        DB 026h, 0c7h, 047h, 019h, 002h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 019h ; 0x0510
        DB 066h, 083h, 0c0h, 0feh, 0c4h, 05eh, 0bch, 066h, 026h, 089h, 047h, 019h, 0c4h, 05eh, 006h, 066h ; 0x0520
        DB 026h, 0c7h, 047h, 019h, 002h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0cch, 000h, 000h, 000h, 000h ; 0x0530
        DB 0ebh, 03ch, 0c4h, 05eh, 0d0h, 066h, 08bh, 046h, 0c0h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh ; 0x0540
        DB 0d0h, 066h, 026h, 08bh, 047h, 01dh, 0c4h, 05eh, 0c0h, 066h, 026h, 001h, 047h, 01dh, 0c4h, 05eh ; 0x0550
        DB 0d0h, 066h, 026h, 08bh, 047h, 021h, 0c4h, 05eh, 0c0h, 066h, 026h, 001h, 047h, 021h, 0c4h, 05eh ; 0x0560
        DB 0d0h, 066h, 026h, 08bh, 047h, 010h, 066h, 089h, 046h, 0d0h, 066h, 0ffh, 046h, 0cch, 066h, 083h ; 0x0570
        DB 07eh, 0cch, 002h, 07ch, 0bdh, 0c4h, 05eh, 0d0h, 026h, 0c4h, 05fh, 00ch, 026h, 0c7h, 047h, 012h ; 0x0580
        DB 000h, 000h, 026h, 0c7h, 047h, 010h, 000h, 000h, 0c4h, 05eh, 0d0h, 066h, 026h, 0c7h, 047h, 00ch ; 0x0590
        DB 000h, 000h, 000h, 000h, 0c4h, 05eh, 0bch, 066h, 08bh, 046h, 0d0h, 066h, 026h, 089h, 047h, 014h ; 0x05a0
        DB 0ebh, 038h, 0c4h, 05eh, 0d0h, 066h, 08bh, 046h, 0bch, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh ; 0x05b0
        DB 0d0h, 066h, 026h, 08bh, 047h, 01dh, 0c4h, 05eh, 0bch, 066h, 026h, 001h, 047h, 01dh, 0c4h, 05eh ; 0x05c0
        DB 0d0h, 066h, 026h, 08bh, 047h, 021h, 0c4h, 05eh, 0bch, 066h, 026h, 001h, 047h, 021h, 0c4h, 05eh ; 0x05d0
        DB 0d0h, 066h, 026h, 08bh, 047h, 010h, 066h, 089h, 046h, 0d0h, 066h, 083h, 07eh, 0d0h, 000h, 075h ; 0x05e0
        DB 0c1h, 08bh, 046h, 0d4h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x05f0
@Op14_05ff$qnv LABEL BYTE                        ; = 0x05ff (XL0715 mint)
        DD      FAR PTR @Op13_690f$qnv                  ; 0x05ff +st3 -> (13,0x690f) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0603
@Op14_060d$qnv LABEL BYTE                        ; = 0x060d (XL0715 mint)
        DB 000h, 000h, 000h ; 0x060d
        DB 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h ; 0x0610
        DB 000h, 0ffh, 0ffh                            ; 0x0620; st5@0x0621 (14,0x05ff) RAW/DEBT
FN0623:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02ah, 000h ; 0x0623
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0630 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x0635
        DB      0ffh, 0ffh              ; 0x0636 +st2 -> (14,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op14_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x0638
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x063b 9a +st3 -> (40,0x0000) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 093h, 001h, 083h, 0c4h, 004h, 0c4h, 05eh ; 0x0640; e8 -> 0x07de cross-cell
        DB 006h, 066h, 026h, 08bh, 047h, 00ch, 066h, 089h, 046h, 0d8h, 066h, 083h, 07eh, 0d8h, 000h, 074h ; 0x0650
        DB 012h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 090h, 00eh, 0e8h, 072h, 001h, 083h, 0c4h, 004h, 00ah ; 0x0660; e8 -> 0x07de cross-cell
        DB 0c0h, 075h, 008h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0d8h, 0c4h, 05eh, 0d8h, 066h, 026h ; 0x0670
        DB 083h, 07fh, 008h, 000h, 074h, 02fh, 0c4h, 05eh, 0d8h, 026h, 0c4h, 05fh, 008h, 026h, 080h, 07fh ; 0x0680
        DB 018h, 000h, 074h, 021h, 0c4h, 05eh, 0d8h, 026h, 0c4h, 05fh, 008h, 066h, 026h, 083h, 07fh, 019h ; 0x0690
        DB 002h, 07fh, 012h, 0c4h, 05eh, 0d8h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 00eh, 0e8h ; 0x06a0; e8 -> 0x0623 intra-cell
        DB 071h, 0ffh, 083h, 0c4h, 004h, 0c4h, 05eh, 0d8h, 066h, 026h, 083h, 07fh, 008h, 000h, 00fh, 084h ; 0x06b0
        DB 0eah, 000h, 0c4h, 05eh, 0d8h, 026h, 0c4h, 05fh, 008h, 066h, 026h, 083h, 07fh, 019h, 001h, 00fh ; 0x06c0
        DB 085h, 0d9h, 000h, 0c4h, 05eh, 0d8h, 066h, 026h, 08bh, 047h, 014h, 066h, 089h, 046h, 0d4h, 0c4h ; 0x06d0
        DB 05eh, 0d8h, 026h, 0c4h, 05fh, 008h, 08bh, 046h, 0d6h, 08bh, 056h, 0d4h, 026h, 089h, 047h, 016h ; 0x06e0
        DB 026h, 089h, 057h, 014h, 0c4h, 05eh, 0d8h, 066h, 026h, 08bh, 047h, 019h, 0c4h, 05eh, 0d8h, 026h ; 0x06f0
        DB 0c4h, 05fh, 008h, 066h, 026h, 089h, 047h, 019h, 0ebh, 01ch, 0c4h, 05eh, 0d8h, 066h, 026h, 08bh ; 0x0700
        DB 047h, 008h, 0c4h, 05eh, 0d4h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 0d4h, 066h, 026h, 08bh ; 0x0710
        DB 047h, 010h, 066h, 089h, 046h, 0d4h, 066h, 083h, 07eh, 0d4h, 000h, 075h, 0ddh, 0c4h, 05eh, 0d8h ; 0x0720
        DB 066h, 033h, 0c0h, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 0d8h, 066h, 026h, 089h, 047h, 010h ; 0x0730
        DB 0c4h, 05eh, 0d8h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 0d8h, 066h, 026h, 089h, 047h, 014h ; 0x0740
        DB 0c4h, 05eh, 0d8h, 066h, 033h, 0c0h, 066h, 026h, 089h, 047h, 021h, 0c4h, 05eh, 0d8h, 066h, 026h ; 0x0750
        DB 089h, 047h, 01dh, 066h, 08bh, 046h, 0d8h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h ; 0x0760
        DB 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0770
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x077a 9a +st3 -> (40,0x030b) EMITTED
        DB 083h                                        ; 0x077f
        DB 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h, 00eh ; 0x0780; e8 -> 0x079f intra-cell
        DB 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h ; 0x0790
        DB 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 046h, 0dch, 036h ; 0x07a0; e8 -> 0x07b0 intra-cell
        DB 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x07b0
@Op14_07ba$qnv LABEL BYTE                        ; = 0x07ba (XL0715 mint)
        DD      FAR PTR @Op13_690f$qnv                  ; 0x07ba +st3 -> (13,0x690f) EMITTED
        DB 08fh, 040h ; 0x07be
        DB 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x07c0
@Op14_07c8$qnv LABEL BYTE                        ; = 0x07c8 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h ; 0x07c8
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x07d0; st5@0x07dc (14,0x07ba) RAW/DEBT

; DEBT rows:
;   0x0043 st2 -> (14,0x6684)
;   0x00fc st3 -> (13,0x690f)
;   0x011e st5 -> (14,0x00fc)
;   0x0137 st2 -> (14,0x0000)
;   0x013a st5 -> (14,0x010a)
;   0x0157 st2 -> (14,0x6684)
;   0x0238 st3 -> (13,0x690f)
;   0x0246 st3 -> (13,0x690f)
;   0x0254 st3 -> (13,0x690f)
;   0x0276 st5 -> (14,0x0238)
;   0x0286 st5 -> (14,0x0246)
;   0x028e st5 -> (14,0x0254)
;   0x02a3 st2 -> (14,0x0000)
;   0x02a6 st5 -> (14,0x0262)
;   0x05ff st3 -> (13,0x690f)
;   0x0621 st5 -> (14,0x05ff)
;   0x0636 st2 -> (14,0x0000)
;   0x0639 st5 -> (14,0x060d)
;   0x07ba st3 -> (13,0x690f)
;   0x07dc st5 -> (14,0x07ba)

SEG14C  ENDS
        END
