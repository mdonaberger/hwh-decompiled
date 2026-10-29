; U9F.ASM (was U1AB120A7.ASM - 8.3 rename at wiring, ticket 003-task-wire9-exe) - UNLOCK.EXE ord-9 cell [0x1ab1,0x20a7) (1526 B of 11903; seg 9 gid 0x1040, actor_manager band (atlas 3 files)).
; NEAR TWIN (measured this session): fixup tables identical (228/228); data differs at ONE cluster [0x0634,0x0639) (6 B, inside the 28-B fn @0x0622) - H bodies from HH16 bytes, U bodies from UNLOCK bytes.
; Segment census: 51 fns (1E-class) 11,077 B + 13 runs 826 B = 11,903 checksum-true; 228 fixups by-tgt 1:59 10:2 22:10 25:2 37:49 8:41 9:50(self) IMP:15 (DDEML modref-2 ord 113 x15); 125 far-call sites (masked 500).
; zone md5 731d2f0110803f1491d61c4cffe2bc1e fixups 14 span 1526 B
; DEBT CLASSES: st3 -> (1,*)x59 CRT scaffold; (37,*)x49 (8,*)x41 (22,*)x10 (25,*)(10,*) neighbor providers; IMP -> @OpIMP_0002$qnv umbrella (DDEML ord 113 x15; per-ord public mints from IMPORT.LIB at wiring); (9,*)x50 SELF = PUBLIC @Op9_<off>$qnv; st2/st5 -> DGROUP rebinds.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG09C group in both EXE RSPs target-offset order (retires the SEG09C cushion row); BYTE SEGDEF, odd-start law.
; 001-ptr-restore (2026-10-29): +4 @Op9_ provider mints (LABEL BYTE + PUBLIC, 0 image bytes) - the seg-8 DD-table seats in H/U0581BD9 demand @Op9_1d11/1dc9/2047/2068.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op37_0cea$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR
        EXTRN   @Op37_0ee0$qnv:FAR

        PUBLIC  @Op9_1ab1$qnv
        PUBLIC  @Op9_1aec$qnv
        PUBLIC  @Op9_1bf5$qnv
        PUBLIC  @Op9_1d11$qnv
        PUBLIC  @Op9_1d92$qnv
        PUBLIC  @Op9_1dc9$qnv
        PUBLIC  @Op9_2047$qnv
        PUBLIC  @Op9_2068$qnv

SEG09C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG09C

FN1ab1:
@Op9_1ab1$qnv:                          ; = FN1ab1 (far entry: seg 8)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1ab1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1abd 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh ; 0x1ac2
        DB 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 09ch, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 00eh, 026h ; 0x1ad0
        DB 089h, 057h, 002h, 026h, 089h, 007h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x1ae0
FN1aec:
@Op9_1aec$qnv:                          ; = FN1aec (far entry: seg 8)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x1aec
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h ; 0x1af0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1af9 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h                                  ; 0x1afe
        DB 07eh, 012h, 0ffh, 00fh, 084h, 0c4h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 066h ; 0x1b00
        DB 026h, 08bh, 007h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh, 006h ; 0x1b10
        DB 026h, 0c4h, 09fh, 00ch, 001h, 066h, 026h, 08bh, 017h, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h ; 0x1b20
        DB 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x1b30
        DB 09fh, 00ch, 001h, 066h, 026h, 08bh, 017h, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h ; 0x1b40
        DB 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch ; 0x1b50
        DB 001h, 066h, 026h, 08bh, 017h, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h ; 0x1b60
        DB 066h, 00bh, 0c2h, 066h, 089h, 046h, 0f8h, 0c4h, 05eh, 00ah, 066h, 026h, 00fh, 0b6h, 047h, 005h ; 0x1b70
        DB 066h, 0c1h, 0e0h, 010h, 0c4h, 05eh, 00ah, 066h, 026h, 00fh, 0b6h, 057h, 006h, 066h, 0c1h, 0e2h ; 0x1b80
        DB 008h, 066h, 00bh, 0c2h, 0c4h, 05eh, 00ah, 066h, 026h, 00fh, 0b6h, 057h, 007h, 066h, 00bh, 0c2h ; 0x1b90
        DB 066h, 089h, 046h, 0f4h, 06ah, 001h, 066h, 08bh, 046h, 0f8h, 066h, 003h, 046h, 0f4h, 066h, 003h ; 0x1ba0
        DB 046h, 012h, 066h, 083h, 0c0h, 004h, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh ; 0x1bb0
        DB 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 00ah, 066h, 0ffh, 076h, 01ah, 0ffh ; 0x1bc0
        DB 076h, 018h, 0ffh, 076h, 016h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x1bd0
        DB 01fh, 026h, 0ffh, 05fh, 030h, 083h, 0c4h, 00ch, 089h, 046h, 0fch, 08bh, 046h, 0fch, 08dh, 066h ; 0x1be0
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x1bf0
FN1bf5:
@Op9_1bf5$qnv:                          ; = FN1bf5 (far entry: seg 8)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x1bf5
        DB 004h, 000h                                  ; 0x1c00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c02 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 00ch ; 0x1c07
        DB 001h, 000h, 00fh, 084h, 0f3h, 000h, 016h, 08dh, 046h, 0fah, 050h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x1c10
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh ; 0x1c20
        DB 098h, 000h, 083h, 0c4h, 00ch, 08bh, 0f0h, 00bh, 0f6h, 00fh, 085h, 0a1h, 000h, 0c4h, 05eh, 012h ; 0x1c30
        DB 066h, 026h, 083h, 03fh, 000h, 074h, 018h, 066h, 0ffh, 076h, 0fah, 0c4h, 05eh, 012h, 026h, 0ffh ; 0x1c40
        DB 077h, 002h, 026h, 0ffh, 037h                ; 0x1c50
        CALL    FAR PTR @Op37_0ee0$qnv                 ; 0x1c55 9a +st3 -> (37,0x0ee0) EMITTED
        DB 083h, 0c4h, 008h, 0ebh, 016h, 066h          ; 0x1c5a
        DB 0ffh, 076h, 0fah                            ; 0x1c60
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x1c63 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 012h, 026h, 089h ; 0x1c68
        DB 057h, 002h, 026h, 089h, 007h, 0c4h, 05eh, 012h, 066h, 026h, 083h, 03fh, 000h, 074h, 05fh, 066h ; 0x1c70
        DB 0ffh, 076h, 0fah, 0c4h, 05eh, 012h, 026h, 0c4h, 01fh, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h ; 0x1c80
        DB 066h, 06ah, 000h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x1c90
        DB 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0a0h, 000h, 083h, 0c4h ; 0x1ca0
        DB 018h, 08bh, 0f0h, 00bh, 0f6h, 075h, 027h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 010h, 001h ; 0x1cb0
        DB 000h, 074h, 01bh, 066h, 0ffh, 076h, 00eh, 0c4h, 05eh, 012h, 026h, 0ffh, 077h, 002h, 026h, 0ffh ; 0x1cc0
        DB 037h, 06ah, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 09fh, 010h, 001h, 083h, 0c4h, 00ah, 00bh, 0f6h ; 0x1cd0
        DB 074h, 027h, 0c4h, 05eh, 012h, 066h, 026h, 083h, 03fh, 000h, 074h, 01dh, 0c4h, 05eh, 012h, 026h ; 0x1ce0
        DB 0ffh, 077h, 002h, 026h, 0ffh, 037h          ; 0x1cf0
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x1cf6 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh                ; 0x1cfb
        DB 012h, 066h, 026h, 0c7h, 007h, 000h, 000h, 000h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1d00
        DB 0cbh                                        ; 0x1d10
FN1d11:
@Op9_1d11$qnv LABEL BYTE                        ; = 0x1d11 (XL0715 mint)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1d11
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1d1d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 014h, 001h, 026h, 080h, 03fh, 000h, 074h, 043h ; 0x1d22
        DB 0c4h, 05eh, 00ah, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 00eh, 0c4h, 05eh, 00ah, 026h, 0c4h ; 0x1d30
        DB 05fh, 008h, 066h, 026h, 083h, 03fh, 000h, 075h, 028h, 08bh, 046h, 00ah, 005h, 008h, 000h, 0ffh ; 0x1d40
        DB 076h, 00ch, 050h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x1d50
        DB 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0a4h, 000h, 083h, 0c4h ; 0x1d60
        DB 010h, 0ebh, 01bh, 0c4h, 05eh, 00ah, 066h, 026h, 083h, 07fh, 008h, 000h, 075h, 010h ; 0x1d70
        CALL    FAR PTR @Op37_0cea$qnv                 ; 0x1d7e 9a +st3 -> (37,0x0cea) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h, 01fh, 05dh ; 0x1d83
        DB 04dh, 0cbh                                  ; 0x1d90
FN1d92:
@Op9_1d92$qnv:                          ; = FN1d92 (far entry: seg 8)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1d92
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1d9e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 080h, 04fh, 004h, 002h, 0c4h, 05eh, 006h, 066h, 026h ; 0x1da3
        DB 083h, 0bfh, 00ch, 001h, 000h, 074h, 00eh, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h ; 0x1db0
        DB 081h, 04fh, 016h, 000h, 020h, 01fh, 05dh, 04dh, 0cbh ; 0x1dc0
FN1dc9:
@Op9_1dc9$qnv LABEL BYTE                        ; = 0x1dc9 (XL0715 mint)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1dc9
        DB 01eh, 08eh, 0d8h, 0b8h, 012h, 000h          ; 0x1dd0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1dd6 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 0c4h, 05eh                ; 0x1ddb
        DB 00ah, 026h, 0f6h, 047h, 004h, 002h, 00fh, 084h, 053h, 002h, 0c4h, 05eh, 00ah, 066h, 026h, 083h ; 0x1de0
        DB 07fh, 008h, 000h, 00fh, 084h, 046h, 002h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 008h, 066h, 026h ; 0x1df0
        DB 083h, 03fh, 000h, 00fh, 084h, 036h, 002h, 0c4h, 05eh, 00ah, 066h, 026h, 00fh, 0b6h, 047h, 005h ; 0x1e00
        DB 066h, 0c1h, 0e0h, 010h, 0c4h, 05eh, 00ah, 066h, 026h, 00fh, 0b6h, 057h, 006h, 066h, 0c1h, 0e2h ; 0x1e10
        DB 008h, 066h, 00bh, 0c2h, 0c4h, 05eh, 00ah, 066h, 026h, 00fh, 0b6h, 057h, 007h, 066h, 00bh, 0c2h ; 0x1e20
        DB 066h, 089h, 046h, 0fah, 066h, 081h, 07eh, 0fah, 0ffh, 0ffh, 0ffh, 000h, 075h, 04bh, 0ffh, 076h ; 0x1e30
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh ; 0x1e40
        DB 026h, 0ffh, 09fh, 0d0h, 000h, 083h, 0c4h, 008h, 08bh, 0f0h, 0c4h, 05eh, 00ah, 066h, 026h, 00fh ; 0x1e50
        DB 0b6h, 047h, 005h, 066h, 0c1h, 0e0h, 010h, 0c4h, 05eh, 00ah, 066h, 026h, 00fh, 0b6h, 057h, 006h ; 0x1e60
        DB 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh, 00ah, 066h, 026h, 00fh, 0b6h, 057h, 007h ; 0x1e70
        DB 066h, 00bh, 0c2h, 066h, 089h, 046h, 0fah, 0ebh, 002h, 033h, 0f6h, 00bh, 0f6h, 00fh, 085h, 0a4h ; 0x1e80
        DB 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 066h, 026h, 08bh, 007h, 066h, 025h, 0ffh ; 0x1e90
        DB 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 066h ; 0x1ea0
        DB 026h, 08bh, 017h, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h ; 0x1eb0
        DB 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 066h, 026h, 08bh ; 0x1ec0
        DB 017h, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h ; 0x1ed0
        DB 066h, 00bh, 0c2h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 066h, 026h, 08bh, 017h, 066h ; 0x1ee0
        DB 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 066h, 089h, 046h ; 0x1ef0
        DB 0ech, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 010h, 001h, 000h, 074h, 022h, 0c4h, 05eh, 00eh ; 0x1f00
        DB 066h, 026h, 0ffh, 037h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 06ah ; 0x1f10
        DB 002h, 0c4h, 05eh, 006h, 026h, 0ffh, 09fh, 010h, 001h, 083h, 0c4h, 00ah, 088h, 046h, 0f1h, 0c4h ; 0x1f20
        DB 05eh, 00ah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h ; 0x1f30
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x1f3a 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h                                        ; 0x1f3f
        DB 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 089h, 046h, 0f6h, 06ah ; 0x1f40
        DB 001h, 066h, 08bh, 046h, 0ech, 066h, 003h, 046h, 0fah, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1f50
        DB 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 00ah, 066h, 08bh ; 0x1f60
        DB 046h, 0f6h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 066h, 08bh, 056h, 0f6h ; 0x1f70
        DB 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h ; 0x1f80
        DB 00bh, 0c2h, 066h, 08bh, 056h, 0f6h, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h ; 0x1f90
        DB 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 066h, 08bh, 056h, 0f6h, 066h, 0c1h, 0fah, 018h ; 0x1fa0
        DB 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 066h, 089h, 046h, 0f2h, 066h, 06ah ; 0x1fb0
        DB 004h, 016h, 08dh, 046h, 0f2h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h ; 0x1fc0
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 038h, 083h, 0c4h, 00ch, 08bh, 0f0h, 00bh, 0f6h, 075h, 025h, 066h ; 0x1fd0
        DB 0ffh, 076h, 0f6h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 077h, 002h, 026h, 0ffh ; 0x1fe0
        DB 037h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x1ff0
        DB 038h, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 010h, 001h, 000h, 074h, 025h ; 0x2000
        DB 080h, 07eh, 0f1h, 000h, 074h, 01fh, 0c4h, 05eh, 00eh, 066h, 026h, 0ffh, 037h, 0c4h, 05eh, 00ah ; 0x2010
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 06ah, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 09fh ; 0x2020
        DB 010h, 001h, 083h, 0c4h, 00ah, 0c4h, 05eh, 00ah, 026h, 080h, 067h, 004h, 0fdh, 08bh, 0c6h, 05eh ; 0x2030
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x2040
FN2047:
@Op9_2047$qnv LABEL BYTE                        ; = 0x2047 (XL0715 mint)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x2047
        DB 0d8h, 033h, 0c0h                            ; 0x2050
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2053 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 00ah, 066h, 026h, 0c7h, 047h, 008h ; 0x2058
        DB 000h, 000h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x2060
FN2068:
@Op9_2068$qnv LABEL BYTE                        ; = 0x2068 (XL0715 mint)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x2068
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x2070
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2074 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 00ah, 066h, 026h, 083h, 07fh    ; 0x2079
        DB 008h, 000h, 074h, 01fh, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h ; 0x2080
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x208f 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 00ah, 066h, 026h, 0c7h, 047h, 008h, 000h ; 0x2094
        DB 000h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh    ; 0x20a0
; EXTRN demanded: @Op1_41cb$qnv, @Op22_03dd$qnv, @Op37_0cea$qnv, @Op37_0ddd$qnv, @Op37_0e33$qnv, @Op37_0ee0$qnv

SEG09C  ENDS
        END
