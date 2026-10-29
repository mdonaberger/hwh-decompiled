; U9A.ASM (was U00005B2.ASM - 8.3 rename at wiring, ticket 003-task-wire9-exe) - UNLOCK.EXE ord-9 cell [0x0000,0x05b2) (1458 B of 11903; seg 9 gid 0x1040, actor_manager band (atlas 3 files)).
; NEAR TWIN (measured this session): fixup tables identical (228/228); data differs at ONE cluster [0x0634,0x0639) (6 B, inside the 28-B fn @0x0622) - H bodies from HH16 bytes, U bodies from UNLOCK bytes.
; Segment census: 51 fns (1E-class) 11,077 B + 13 runs 826 B = 11,903 checksum-true; 228 fixups by-tgt 1:59 10:2 22:10 25:2 37:49 8:41 9:50(self) IMP:15 (DDEML modref-2 ord 113 x15); 125 far-call sites (masked 500).
; zone md5 6b7b4bf5b4a9cec0bb7cf19cb05250bb fixups 29 span 1458 B
; DEBT CLASSES: st3 -> (1,*)x59 CRT scaffold; (37,*)x49 (8,*)x41 (22,*)x10 (25,*)(10,*) neighbor providers; IMP -> @OpIMP_0002$qnv umbrella (DDEML ord 113 x15; per-ord public mints from IMPORT.LIB at wiring); (9,*)x50 SELF = PUBLIC @Op9_<off>$qnv; st2/st5 -> DGROUP rebinds.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG09C group in both EXE RSPs target-offset order (retires the SEG09C cushion row); WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op10_14f8$qnv:FAR
        EXTRN   @Op10_1547$qnv:FAR
        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR
        EXTRN   @Op8_0dd4$qnv:FAR
        EXTRN   @Op8_0ea1$qnv:FAR
        EXTRN   @Op8_0f03$qnv:FAR
        EXTRN   @Op9_2d23$qnv:FAR
        EXTRN   @Op9_2e13$qnv:FAR
        EXTRN   @Op9_2e3b$qnv:FAR

        PUBLIC  @Op9_0000$qnv
        PUBLIC  @Op9_00a8$qnv
        PUBLIC  @Op9_00cb$qnv
        PUBLIC  @Op9_0228$qnv
        PUBLIC  @Op9_024a$qnv
        PUBLIC  @Op9_026c$qnv
        PUBLIC  @Op9_02c3$qnv
        PUBLIC  @Op9_02fb$qnv
        PUBLIC  @Op9_0453$qnv
        PUBLIC  @Op9_049f$qnv
        PUBLIC  @Op9_04e2$qnv
        PUBLIC  @Op9_0514$qnv

SEG09C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG09C

FN0000:
@Op9_0000$qnv:                          ; = FN0000 (far entry: seg 8,10)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000c 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 015h, 068h, 018h, 001h ; 0x0011
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x001b 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 06bh, 0ffh, 076h, 008h ; 0x0020
        DB 0ffh, 076h, 006h                            ; 0x0030
        CALL    FAR PTR @Op10_14f8$qnv                 ; 0x0033 9a +st3 -> (10,0x14f8) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h ; 0x0038
        MOV     WORD PTR ES:[BX+2], SEG @Op9_2e13$qnv   ; 0x0042 +st2a1 -> (9,0x2e13) EMITTED
        DB 026h, 0c7h, 007h, 01bh, 02eh, 066h, 036h, 0ffh, 006h, 010h, 000h, 0c4h ; 0x0044
        DB 05eh, 006h ; 0x0050
        MOV     WORD PTR ES:[BX+2], SEG @Op9_2e3b$qnv   ; 0x0056 +st2a1 -> (9,0x2e3b) EMITTED
        DB 026h, 0c7h, 007h, 043h, 02eh, 066h, 036h, 0ffh ; 0x0058
        DB 006h, 010h, 000h, 0c4h, 05eh, 006h ; 0x0060
        MOV     WORD PTR ES:[BX+2], SEG @Op9_2d23$qnv   ; 0x006a +st2a1 -> (9,0x2d23) EMITTED
        DB 026h, 0c7h, 007h, 02bh ; 0x006c
        DB 02dh, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 00ch, 001h, 000h, 000h, 000h, 000h, 0c4h, 05eh ; 0x0070
        DB 006h, 066h, 026h, 0c7h, 087h, 010h, 001h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h ; 0x0080
        DB 0c7h, 087h, 014h, 001h, 000h, 000h, 000h, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h ; 0x0090
        DB 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x00a0
FN00a8:
@Op9_00a8$qnv:                          ; = FN00a8 (far entry: seg 10)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x00a8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x00b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00b4 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x00b9
        CALL    FAR PTR @Op8_0dd4$qnv                  ; 0x00bf 9a +st3 -> (8,0x0dd4) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x00c4
FN00cb:
@Op9_00cb$qnv:                          ; = FN00cb (far entry: seg 8)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x00cb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x00d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00d8 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh                            ; 0x00dd
        DB 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 00fh, 084h, 02eh ; 0x00e0
        DB 001h, 0c4h, 05eh, 006h ; 0x00f0
        MOV     WORD PTR ES:[BX+2], SEG @Op9_2d23$qnv   ; 0x00f8 +st2a1 -> (9,0x2d23) EMITTED
        DB 026h, 0c7h, 007h, 02bh, 02dh, 0c4h ; 0x00fa
        DB 05eh, 006h, 066h, 026h, 083h, 0bfh, 00ch, 001h, 000h, 00fh, 084h, 0e2h, 000h, 0c4h, 05eh, 006h ; 0x0100
        DB 026h, 0c4h, 09fh, 00ch, 001h, 026h, 08bh, 047h, 01eh, 026h, 08bh, 057h, 01ch, 089h, 046h, 0fch ; 0x0110
        DB 089h, 056h, 0fah, 033h, 0ffh, 08bh, 046h, 0fch, 08bh, 056h, 0fah, 083h, 0c2h, 002h, 089h, 046h ; 0x0120
        DB 0f8h, 089h, 056h, 0f6h, 0ebh, 023h, 0c4h, 05eh, 0f6h, 066h, 026h, 083h, 07fh, 006h, 000h, 074h ; 0x0130
        DB 013h, 0c4h, 05eh, 0f6h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x0140
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x014c 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 047h, 083h, 046h, 0f6h, 00eh, 0c4h, 05eh, 0fah, 026h, 08bh, 007h, 025h ; 0x0151
        DB 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0fah, 026h, 08bh, 017h, 0c1h, 0eah, 008h, 081h, 0e2h ; 0x0160
        DB 0ffh, 000h, 00bh, 0c2h, 040h, 03bh, 0c7h, 077h, 0bdh, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch ; 0x0170
        DB 001h, 026h, 08bh, 047h, 018h, 026h, 00bh, 047h, 01ah, 074h, 018h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0180
        DB 09fh, 00ch, 001h, 026h, 0ffh, 077h, 01ah, 026h, 0ffh, 077h, 018h ; 0x0190
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x019b 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 08bh, 047h, 020h, 026h ; 0x01a0
        DB 00bh, 047h, 022h, 074h, 018h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 0ffh, 077h ; 0x01b0
        DB 022h, 026h, 0ffh, 077h, 020h                ; 0x01c0
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x01c5 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h          ; 0x01ca
        DB 026h, 0ffh, 0b7h, 00eh, 001h, 026h, 0ffh, 0b7h, 00ch, 001h ; 0x01d0
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x01da 9a +st3 -> (37,0x0833) EMITTED
        DB 083h                                        ; 0x01df
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 00ch, 001h, 000h, 000h, 000h, 000h, 066h ; 0x01e0
        DB 036h, 0ffh, 00eh, 010h, 000h, 066h, 036h, 0ffh, 00eh, 010h, 000h, 06ah, 000h, 0ffh, 076h, 008h ; 0x01f0
        DB 0ffh, 076h, 006h                            ; 0x0200
        CALL    FAR PTR @Op10_1547$qnv                 ; 0x0203 9a +st3 -> (10,0x1547) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h ; 0x0208
        DB 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h    ; 0x0210
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x0217 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h, 05fh                      ; 0x021c
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0220
FN0228:
@Op9_0228$qnv:                          ; = FN0228 (far entry: seg 10)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0228
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0230
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0234 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah    ; 0x0239
        DB 066h, 026h, 089h, 087h, 010h, 001h, 01fh, 05dh, 04dh, 0cbh ; 0x0240
FN024a:
@Op9_024a$qnv:                          ; = FN024a (far entry: seg 10)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x024a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0250
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0256 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 08bh                ; 0x025b
        DB 046h, 00ah, 066h, 026h, 089h, 087h, 014h, 001h, 01fh, 05dh, 04dh, 0cbh ; 0x0260
FN026c:
@Op9_026c$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x026c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0270
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0278 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08ah, 046h                            ; 0x027d
        DB 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0280
        CALL    FAR PTR @Op8_0ea1$qnv                  ; 0x0288 9a +st3 -> (8,0x0ea1) EMITTED
        DB 083h, 0c4h, 006h                            ; 0x028d
        DB 08bh, 0f0h, 00bh, 0f6h, 075h, 026h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h ; 0x0290
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 058h, 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h ; 0x02a0
        DB 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 060h, 083h, 0c4h, 004h, 08bh, 0c6h, 05eh, 01fh ; 0x02b0
        DB 05dh, 04dh, 0cbh                            ; 0x02c0
FN02c3:
@Op9_02c3$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x02c3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x02cf 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h ; 0x02d4
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 03ch, 083h, 0c4h, 006h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x02e0
        CALL    FAR PTR @Op8_0f03$qnv                  ; 0x02ef 9a +st3 -> (8,0x0f03) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x02f4
FN02fb:
@Op9_02fb$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x02fb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; 0x0300
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0308 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c4h                            ; 0x030d
        DB 05eh, 006h, 066h, 026h, 083h, 0bfh, 00ch, 001h, 000h, 00fh, 084h, 02dh, 001h, 0c4h, 05eh, 006h ; 0x0310
        DB 026h, 0c4h, 09fh, 00ch, 001h, 026h, 0f6h, 047h, 017h, 020h, 074h, 005h, 0b8h, 001h, 000h, 0ebh ; 0x0320
        DB 002h, 033h, 0c0h, 088h, 046h, 0fdh, 080h, 07eh, 0fdh, 000h, 075h, 008h, 080h, 07eh, 00ah, 000h ; 0x0330
        DB 00fh, 084h, 006h, 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 08bh, 047h, 01eh ; 0x0340
        DB 026h, 08bh, 057h, 01ch, 089h, 046h, 0fah, 089h, 056h, 0f8h, 033h, 0ffh, 08bh, 046h, 0fah, 08bh ; 0x0350
        DB 056h, 0f8h, 083h, 0c2h, 002h, 089h, 046h, 0f6h, 089h, 056h, 0f4h, 0e9h, 093h, 000h, 033h, 0f6h ; 0x0360
        DB 0c4h, 05eh, 0f4h, 066h, 026h, 08bh, 047h, 00ah, 066h, 089h, 046h, 0f0h, 0ebh, 05ch, 0c6h, 046h ; 0x0370
        DB 0efh, 000h, 080h, 07eh, 00ah, 000h, 075h, 006h, 080h, 07eh, 0efh, 000h, 074h, 005h, 0b8h, 001h ; 0x0380
        DB 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0eeh, 080h, 07eh, 0eeh, 000h, 074h, 02ah, 0c4h, 05eh ; 0x0390
        DB 0f0h, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 01fh, 0c4h, 05eh, 0f0h, 026h, 0ffh, 077h, 00ah ; 0x03a0
        DB 026h, 0ffh, 077h, 008h                      ; 0x03b0
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x03b4 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0f0h, 066h    ; 0x03b9
        DB 026h, 0c7h, 047h, 008h, 000h, 000h, 000h, 000h, 046h, 033h, 0c0h, 0b9h, 0ffh, 0ffh, 083h, 046h ; 0x03c0; st5@0x03cc IMPORT#2:113 RAW/DEBT
        DB 0f0h, 00ch, 015h, 000h, 000h, 0d3h, 0e0h, 001h, 046h, 0f2h, 0c4h, 05eh, 0f4h, 026h, 08bh, 047h ; 0x03d0
        DB 004h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f4h, 026h, 08bh, 057h, 004h, 0c1h, 0eah ; 0x03e0
        DB 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 03bh, 0c6h, 077h, 082h, 047h, 083h, 046h, 0f4h ; 0x03f0
        DB 00eh, 0c4h, 05eh, 0f8h, 026h, 08bh, 007h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f8h ; 0x0400
        DB 026h, 08bh, 017h, 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 03bh, 0c7h, 00fh ; 0x0410
        DB 087h, 04bh, 0ffh, 080h, 07eh, 0fdh, 000h, 074h, 021h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch ; 0x0420
        DB 001h, 026h, 081h, 067h, 016h, 0ffh, 0dfh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h ; 0x0430
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 05ch, 083h, 0c4h, 004h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x0440
        DB 05dh, 04dh, 0cbh                            ; 0x0450
FN0453:
@Op9_0453$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0453
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x045f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 00ch, 001h, 000h, 074h, 029h ; 0x0464
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 08bh, 047h, 016h, 025h, 0ffh, 000h, 0c1h ; 0x0470
        DB 0e0h, 008h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 08bh, 057h, 016h, 0c1h, 0fah ; 0x0480
        DB 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x0490
FN049f:
@Op9_049f$qnv:
        DB 08ch                                        ; 0x049f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x04a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x04ab 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 04eh, 00ah, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 00ch, 001h, 000h, 074h, 01fh, 08bh ; 0x04b0
        DB 0c1h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 08bh, 0d1h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h ; 0x04c0
        DB 00bh, 0c2h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 089h, 047h, 016h, 01fh, 05dh ; 0x04d0
        DB 04dh, 0cbh                                  ; 0x04e0
FN04e2:
@Op9_04e2$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x04e2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x04ee 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 00ch, 001h, 000h, 074h, 00eh, 0c4h ; 0x04f3
        DB 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 08bh, 047h, 014h, 0ebh, 003h, 0b8h, 0ffh, 0ffh ; 0x0500
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0510
FN0514:
@Op9_0514$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h ; 0x0514
        DB 000h                                        ; 0x0520
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0521 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 04eh, 00ah, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h ; 0x0526
        DB 000h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0f6h, 0ebh, 059h, 0c4h, 05eh, 0f6h, 026h, 0c4h ; 0x0530
        DB 09fh, 00ch, 001h, 026h, 039h, 04fh, 014h, 075h, 01fh, 066h, 083h, 07eh, 00ch, 000h, 074h, 00bh ; 0x0540
        DB 0c4h, 05eh, 00ch, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 007h, 08bh, 056h, 0f8h, 08bh, 046h ; 0x0550
        DB 0f6h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 0f6h, 066h, 026h, 083h, 0bfh, 00ch ; 0x0560
        DB 001h, 000h, 075h, 002h, 0ebh, 031h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0fah, 0c4h, 05eh ; 0x0570
        DB 0f6h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 08bh, 047h, 012h, 026h, 08bh, 057h, 010h, 089h, 046h ; 0x0580
        DB 0f8h, 089h, 056h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 00ch, 0c4h, 05eh, 0f6h, 066h, 026h ; 0x0590
        DB 083h, 0bfh, 00ch, 001h, 000h, 075h, 094h, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x05a0
        DB 04dh, 0cbh                                  ; 0x05b0
; EXTRN demanded: @Op10_14f8$qnv, @Op10_1547$qnv, @Op1_40be$qnv, @Op1_415e$qnv, @Op1_41cb$qnv, @Op37_0833$qnv, @Op37_0ddd$qnv, @Op8_0dd4$qnv, @Op8_0ea1$qnv, @Op8_0f03$qnv
; DEBT rows:
;   0x0042 st2 -> (9,0x2e13)
;   0x0056 st2 -> (9,0x2e3b)
;   0x006a st2 -> (9,0x2d23)
;   0x00f8 st2 -> (9,0x2d23)
;   0x03cc st5 -> IMPORT#2:113

SEG09C  ENDS
        END
