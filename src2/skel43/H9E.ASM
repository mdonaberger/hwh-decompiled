; H9E.ASM (was H17111AB1.ASM - 8.3 rename at wiring, ticket 003-task-wire9-exe) - HH16.EXE ord-9 cell [0x1711,0x1ab1) (928 B of 11903; seg 9 gid 0x1040, actor_manager band (atlas 3 files)).
; NEAR TWIN (measured this session): fixup tables identical (228/228); data differs at ONE cluster [0x0634,0x0639) (6 B, inside the 28-B fn @0x0622) - H bodies from HH16 bytes, U bodies from UNLOCK bytes.
; Segment census: 51 fns (1E-class) 11,077 B + 13 runs 826 B = 11,903 checksum-true; 228 fixups by-tgt 1:59 10:2 22:10 25:2 37:49 8:41 9:50(self) IMP:15 (DDEML modref-2 ord 113 x15); 125 far-call sites (masked 500).
; zone md5 dd6fea37060c2e6cbcb05cd23272854e fixups 10 span 928 B
; DEBT CLASSES: st3 -> (1,*)x59 CRT scaffold; (37,*)x49 (8,*)x41 (22,*)x10 (25,*)(10,*) neighbor providers; IMP -> @OpIMP_0002$qnv umbrella (DDEML ord 113 x15; per-ord public mints from IMPORT.LIB at wiring); (9,*)x50 SELF = PUBLIC @Op9_<off>$qnv; st2/st5 -> DGROUP rebinds.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG09C group in both EXE RSPs target-offset order (retires the SEG09C cushion row); BYTE SEGDEF, odd-start law.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_3a24$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op25_0d2e$qnv:FAR

        PUBLIC  @Op9_1711$qnv
        PUBLIC  @Op9_1881$qnv
        PUBLIC  @Op9_1989$qnv
        PUBLIC  @Op9_192d$qnv
        PUBLIC  @Op9_194c$qnv
        PUBLIC  @Op9_196a$qnv

SEG09C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG09C

FN1711:
@Op9_1711$qnv:                          ; = FN1711 (far entry: seg 8)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 020h, 000h ; ; 0x1711
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x171e 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h ; ; 0x1723
        DB 066h, 026h, 083h, 0bfh, 00ch, 001h, 000h, 00fh, 084h, 037h, 001h, 0c4h, 05eh, 006h, 026h, 0c4h ; ; 0x1730
        DB 09fh, 00ch, 001h, 026h, 08bh, 047h, 01eh, 026h, 08bh, 057h, 01ch, 089h, 046h, 0f8h, 089h, 056h ; ; 0x1740
        DB 0f6h, 0c4h, 05eh, 00ah, 066h, 026h, 00fh, 0b6h, 047h, 005h, 066h, 0c1h, 0e0h, 010h, 0c4h, 05eh ; ; 0x1750
        DB 00ah, 066h, 026h, 00fh, 0b6h, 057h, 006h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh ; ; 0x1760
        DB 00ah, 066h, 026h, 00fh, 0b6h, 057h, 007h, 066h, 00bh, 0c2h, 066h, 089h, 046h, 0deh, 066h, 0c7h ; ; 0x1770
        DB 046h, 0e2h, 0ffh, 0ffh, 0ffh, 07fh, 033h, 0ffh, 08bh, 046h, 0f8h, 08bh, 056h, 0f6h, 083h, 0c2h ; ; 0x1780
        DB 002h, 089h, 046h, 0f4h, 089h, 056h, 0f2h, 0e9h, 0a4h, 000h, 033h, 0f6h, 0c4h, 05eh, 0f2h, 066h ; ; 0x1790
        DB 026h, 08bh, 047h, 00ah, 066h, 089h, 046h, 0eah, 0ebh, 06bh, 0c4h, 05eh, 0eah, 066h, 026h, 00fh ; ; 0x17a0
        DB 0b6h, 047h, 005h, 066h, 0c1h, 0e0h, 010h, 0c4h, 05eh, 0eah, 066h, 026h, 00fh, 0b6h, 057h, 006h ; ; 0x17b0
        DB 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0eah, 066h, 026h, 00fh, 0b6h, 057h, 007h ; ; 0x17c0
        DB 066h, 00bh, 0c2h, 066h, 089h, 046h, 0e6h, 066h, 08bh, 046h, 0e6h, 066h, 03bh, 046h, 0deh, 07eh ; ; 0x17d0
        DB 022h, 066h, 08bh, 046h, 0e6h, 066h, 03bh, 046h, 0e2h, 07dh, 018h, 066h, 08bh, 046h, 0e6h, 066h ; ; 0x17e0
        DB 089h, 046h, 0e2h, 066h, 08bh, 046h, 0eah, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 0f2h, 066h ; ; 0x17f0
        DB 089h, 046h, 0eeh, 046h, 033h, 0c0h, 0b9h, 0ffh, 0ffh, 083h, 046h, 0eah, 00ch, 015h, 000h, 000h ; ; 0x1800; st5@0x1807 IMPORT#2:113 RAW/DEBT
        DB 0d3h, 0e0h, 001h, 046h, 0ech, 0c4h, 05eh, 0f2h, 026h, 08bh, 047h, 004h, 025h, 0ffh, 000h, 0c1h ; ; 0x1810
        DB 0e0h, 008h, 0c4h, 05eh, 0f2h, 026h, 08bh, 057h, 004h, 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h ; ; 0x1820
        DB 00bh, 0c2h, 040h, 03bh, 0c6h, 00fh, 087h, 071h, 0ffh, 047h, 083h, 046h, 0f2h, 00eh, 0c4h, 05eh ; ; 0x1830
        DB 0f6h, 026h, 08bh, 007h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f6h, 026h, 08bh, 017h ; ; 0x1840
        DB 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 03bh, 0c7h, 00fh, 087h, 03ah, 0ffh ; ; 0x1850
        DB 066h, 083h, 07eh, 00eh, 000h, 074h, 00bh, 0c4h, 05eh, 00eh, 066h, 08bh, 046h, 0eeh, 066h, 026h ; ; 0x1860
        DB 089h, 007h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; ; 0x1870
        DB 0cbh                                        ; ; 0x1880
FN1881:
@Op9_1881$qnv:                          ; = FN1881 (far entry: seg 8)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; ; 0x1881
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x188e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 08bh, 007h, 0c4h, 05eh, 00eh, 026h, 089h, 007h, 0c4h ; ; 0x1893
        DB 05eh, 006h, 066h, 026h, 083h, 0bfh, 00ch, 001h, 000h, 074h, 074h, 0c4h, 05eh, 00ah, 026h, 083h ; ; 0x18a0
        DB 07fh, 002h, 0ffh, 074h, 061h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 08bh, 047h ; ; 0x18b0
        DB 026h, 026h, 08bh, 057h, 024h, 089h, 046h, 0fch, 089h, 056h, 0fah, 0c4h, 05eh, 00ah, 026h, 08bh ; ; 0x18c0
        DB 047h, 002h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 00ah, 026h, 08bh, 057h, 002h, 0c1h ; ; 0x18d0
        DB 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 033h, 0d2h, 003h, 046h, 0fah, 083h, 0d2h, 000h ; ; 0x18e0
        DB 0b9h, 0ffh, 0ffh, 0d3h, 0e2h, 003h, 056h, 0fch, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0ffh, 076h ; ; 0x18f0; st5@0x18f1 IMPORT#2:113 RAW/DEBT
        DB 0f8h, 0ffh, 076h, 0f6h, 0ffh, 076h, 014h, 0ffh, 076h, 012h ; ; 0x1900
        CALL    FAR PTR @Op25_0d2e$qnv                 ; ; 0x190a 9a +st3 -> (25,0x0d2e) EMITTED
        DB 083h                                        ; ; 0x190f
        DB 0c4h, 008h, 0ebh, 009h, 0ebh, 007h, 0c4h, 05eh, 012h, 026h, 0c6h, 007h, 000h, 0ebh, 007h, 0c4h ; ; 0x1910
        DB 05eh, 012h, 026h, 0c6h, 007h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0x1920
FN192d:
@Op9_192d$qnv:
        DB 08ch, 0d0h, 090h                            ; ; 0x192d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1930
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1939 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh                                  ; ; 0x193e
        DB 00ah, 026h, 08bh, 057h, 002h, 026h, 08bh, 007h, 01fh, 05dh, 04dh, 0cbh ; ; 0x1940
FN194c:
@Op9_194c$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; ; 0x194c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1950
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1958 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 00ah                            ; ; 0x195d
        DB 026h, 08ah, 047h, 004h, 0b4h, 000h, 01fh, 05dh, 04dh, 0cbh ; ; 0x1960
FN196a:
@Op9_196a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; ; 0x196a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; ; 0x1970
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1976 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 00ah, 08ah, 046h                ; ; 0x197b
        DB 00eh, 026h, 088h, 047h, 004h, 01fh, 05dh, 04dh, 0cbh ; ; 0x1980
FN1989:
@Op9_1989$qnv:                          ; = FN1989 (far entry: seg 8)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; ; 0x1989
        DB 01eh, 08eh, 0d8h, 0b8h, 008h, 000h          ; ; 0x1990
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1996 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 066h, 06ah, 000h, 0ffh                ; ; 0x199b
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h ; ; 0x19a0
        DB 01fh, 026h, 0ffh, 09fh, 084h, 000h, 083h, 0c4h, 00ch, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 08bh ; ; 0x19b0
        DB 046h, 0f6h, 00bh, 046h, 0f8h, 075h, 06fh, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 066h ; ; 0x19c0
        DB 026h, 08bh, 047h, 008h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh ; ; 0x19d0
        DB 006h, 026h, 0c4h, 09fh, 00ch, 001h, 066h, 026h, 08bh, 057h, 008h, 066h, 0c1h, 0fah, 008h, 066h ; ; 0x19e0
        DB 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 006h ; ; 0x19f0
        DB 026h, 0c4h, 09fh, 00ch, 001h, 066h, 026h, 08bh, 057h, 008h, 066h, 0c1h, 0fah, 010h, 066h, 081h ; ; 0x1a00
        DB 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh, 006h, 026h ; ; 0x1a10
        DB 0c4h, 09fh, 00ch, 001h, 066h, 026h, 08bh, 057h, 008h, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h ; ; 0x1a20
        DB 0ffh, 000h, 000h, 000h, 0ebh, 026h, 0c4h, 05eh, 0f6h, 066h, 026h, 00fh, 0b6h, 047h, 005h, 066h ; ; 0x1a30
        DB 0c1h, 0e0h, 010h, 0c4h, 05eh, 0f6h, 066h, 026h, 00fh, 0b6h, 057h, 006h, 066h, 0c1h, 0e2h, 008h ; ; 0x1a40
        DB 066h, 00bh, 0c2h, 0c4h, 05eh, 0f6h, 066h, 026h, 00fh, 0b6h, 057h, 007h, 066h, 00bh, 0c2h, 066h ; ; 0x1a50
        DB 089h, 046h, 0fah, 0c4h, 05eh, 00ah, 026h, 08ah, 047h, 005h, 0b4h, 000h, 033h, 0d2h, 0c4h, 05eh ; ; 0x1a60
        DB 00ah, 026h, 08ah, 05fh, 006h, 0b7h, 000h, 050h, 052h, 033h, 0d2h, 0b1h, 008h, 08bh, 0c3h ; ; 0x1a70
        CALL    FAR PTR @Op1_3a24$qnv                  ; ; 0x1a7f 9a +st3 -> (1,0x3a24) EMITTED
        DB 05bh, 00bh, 0d8h, 058h, 00bh, 0c2h, 0c4h, 076h, 00ah, 026h, 08ah, 054h ; ; 0x1a84
        DB 007h, 0b6h, 000h, 00bh, 0dah, 08bh, 056h, 0fch, 053h, 050h, 08bh, 046h, 0fah, 05bh, 059h, 02bh ; ; 0x1a90
        DB 0c1h, 01bh, 0d3h, 005h, 0fch, 0ffh, 083h, 0d2h, 0ffh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; ; 0x1aa0
        DB 0cbh                                        ; ; 0x1ab0
; EXTRN demanded: @Op1_3a24$qnv, @Op1_41cb$qnv, @Op25_0d2e$qnv
; DEBT rows:
;   0x1807 st5 -> IMPORT#2:113
;   0x18f1 st5 -> IMPORT#2:113

SEG09C  ENDS
        END
