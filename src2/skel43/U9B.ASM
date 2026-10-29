; U9B.ASM (was U05B2BCE.ASM - 8.3 rename at wiring, ticket 003-task-wire9-exe) - UNLOCK.EXE ord-9 cell [0x05b2,0x0bce) (1564 B of 11903; seg 9 gid 0x1040, actor_manager band (atlas 3 files)).
; NEAR TWIN (measured this session): fixup tables identical (228/228); data differs at ONE cluster [0x0634,0x0639) (6 B, inside the 28-B fn @0x0622) - H bodies from HH16 bytes, U bodies from UNLOCK bytes.
; Segment census: 51 fns (1E-class) 11,077 B + 13 runs 826 B = 11,903 checksum-true; 228 fixups by-tgt 1:59 10:2 22:10 25:2 37:49 8:41 9:50(self) IMP:15 (DDEML modref-2 ord 113 x15); 125 far-call sites (masked 500).
; zone md5 a232ff0ce79708b42d684e4600be8aab fixups 24 span 1564 B
; DEBT CLASSES: st3 -> (1,*)x59 CRT scaffold; (37,*)x49 (8,*)x41 (22,*)x10 (25,*)(10,*) neighbor providers; IMP -> @OpIMP_0002$qnv umbrella (DDEML ord 113 x15; per-ord public mints from IMPORT.LIB at wiring); (9,*)x50 SELF = PUBLIC @Op9_<off>$qnv; st2/st5 -> DGROUP rebinds.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG09C group in both EXE RSPs target-offset order (retires the SEG09C cushion row); WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op22_054e$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op37_103c$qnv:FAR

        PUBLIC  @Op9_05b2$qnv
        PUBLIC  @Op9_05e9$qnv
        PUBLIC  @Op9_063e$qnv
SEG09C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG09C

FN05b2:
@Op9_05b2$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x05b2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x05be 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 00ch, 001h, 000h, 074h, 016h, 0c4h ; 0x05c3
        DB 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 08bh, 046h, 00ch, 08bh, 056h, 00ah, 026h, 089h, 047h ; 0x05d0
        DB 012h, 026h, 089h, 057h, 010h, 01fh, 05dh, 04dh, 0cbh ; 0x05e0
FN05e9:
@Op9_05e9$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x05e9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x05f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x05f5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h          ; 0x05fa
        DB 0bfh, 00ch, 001h, 000h, 074h, 014h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 08bh ; 0x0600
        DB 057h, 012h, 026h, 08bh, 047h, 010h, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh ; 0x0610
        DB 04dh, 0cbh                                  ; 0x0620
FN0622:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0622
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x062e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a1h, 024h, 00bh, 0ffh, 006h, 024h, 00bh, 01fh, 05dh, 04dh, 0cbh ; 0x0633
FN063e:
@Op9_063e$qnv:
        DB 08ch, 0d0h                                  ; 0x063e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 046h, 000h ; 0x0640
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x064b 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 00ch, 001h, 000h, 00fh, 085h, 065h, 005h ; 0x0650
        DB 06ah, 001h, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0660
        DB 01fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 00ah, 066h, 06ah, 010h, 016h, 08dh, 046h, 0b8h, 050h ; 0x0670
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 030h ; 0x0680
        DB 083h, 0c4h, 00ch, 089h, 046h, 0f8h, 083h, 07eh, 0f8h, 000h, 00fh, 085h, 026h, 004h, 066h, 08bh ; 0x0690
        DB 046h, 0c4h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 066h, 08bh, 056h, 0c4h ; 0x06a0
        DB 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h ; 0x06b0
        DB 00bh, 0c2h, 066h, 08bh, 056h, 0c4h, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h ; 0x06c0
        DB 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 066h, 08bh, 056h, 0c4h, 066h, 0c1h, 0fah, 018h ; 0x06d0
        DB 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 066h, 089h, 046h, 0fah, 066h, 0ffh ; 0x06e0
        DB 076h, 0fah                                  ; 0x06f0
        CALL    FAR PTR @Op22_054e$qnv                 ; 0x06f2 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0f6h, 089h, 046h, 0f4h ; 0x06f7
        DB 066h, 083h, 07eh, 0f4h, 000h, 00fh, 084h, 0b8h, 003h, 06ah, 001h, 066h, 08bh, 046h, 0bch, 066h ; 0x0700
        DB 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 066h, 08bh, 056h, 0bch, 066h, 0c1h, 0fah ; 0x0710
        DB 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 066h ; 0x0720
        DB 08bh, 056h, 0bch, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h ; 0x0730
        DB 0e2h, 008h, 066h, 00bh, 0c2h, 066h, 08bh, 056h, 0bch, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h ; 0x0740
        DB 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h ; 0x0750
        DB 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 00ah, 066h, 0ffh, 076h, 0fah ; 0x0760
        DB 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h ; 0x0770
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 030h, 083h, 0c4h, 00ch, 089h, 046h, 0f8h, 083h, 07eh, 0f8h, 000h ; 0x0780
        DB 075h, 028h, 08dh, 076h, 0b8h, 08ch, 0d0h, 0c4h, 07eh, 0f4h, 01eh, 08eh, 0d8h, 0fch, 0b9h, 008h ; 0x0790
        DB 000h, 0f3h, 0a5h, 01fh, 00eh, 0e8h, 07ah, 0feh, 0c4h, 05eh, 0f4h, 026h, 089h, 047h, 014h, 0c4h ; 0x07a0; e8 -> 0x0622 intra-cell
        DB 05eh, 0f4h, 026h, 081h, 067h, 016h, 0ffh, 0dfh, 0ebh, 016h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h ; 0x07b0
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x07c0 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0c7h, 046h, 0f4h, 000h, 000h, 000h, 000h ; 0x07c5
        DB 066h, 083h, 07eh, 0f4h, 000h, 00fh, 084h, 0dbh, 002h, 066h, 06ah, 028h ; 0x07d0
        CALL    FAR PTR @Op22_054e$qnv                 ; 0x07dc 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0f2h, 089h, 046h, 0f0h, 0c4h, 05eh, 0f4h, 026h, 08bh, 047h ; 0x07e1
        DB 01ah, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f4h, 026h, 08bh, 057h, 01ah, 0c1h, 0eah ; 0x07f0
        DB 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 066h, 00fh, 0b7h, 0c0h, 066h, 08bh, 056h, 0fah, 066h ; 0x0800
        DB 02bh, 0d0h, 066h, 089h, 056h, 0cch, 0ffh, 076h, 0f2h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0f6h, 0ffh ; 0x0810
        DB 076h, 0f4h, 0b9h, 010h, 000h                ; 0x0820
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0825 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 0f0h, 066h, 026h, 0c7h          ; 0x082a
        DB 047h, 010h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 0f4h, 026h, 08bh, 047h, 014h, 0c4h, 05eh, 0f0h ; 0x0830
        DB 026h, 089h, 047h, 014h, 0c4h, 05eh, 0f4h, 026h, 08bh, 047h, 016h, 0c4h, 05eh, 0f0h, 026h, 089h ; 0x0840
        DB 047h, 016h, 0c4h, 05eh, 0f4h, 026h, 08bh, 047h, 018h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h ; 0x0850
        DB 05eh, 0f4h, 026h, 08bh, 057h, 018h, 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 08bh ; 0x0860
        DB 056h, 0f6h, 003h, 046h, 0f4h, 089h, 056h, 0eeh, 089h, 046h, 0ech, 0c4h, 05eh, 0ech, 026h, 08bh ; 0x0870
        DB 007h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0ech, 026h, 08bh, 017h, 0c1h, 0eah, 008h ; 0x0880
        DB 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 066h, 00fh, 0b7h, 0c0h, 066h, 06bh, 0c0h, 00eh, 066h ; 0x0890
        DB 083h, 0c0h, 002h, 066h, 050h                ; 0x08a0
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x08a5 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0e6h          ; 0x08aa
        DB 089h, 046h, 0e4h, 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h ; 0x08b0
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x08b9 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h                                  ; 0x08be
        DB 004h, 0c4h, 05eh, 0e4h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0e8h, 0c4h, 05eh, 0f4h, 026h ; 0x08c0; e8 -> 0x6792 cross-cell
        DB 08bh, 047h, 01ah, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f4h, 026h, 08bh, 057h, 01ah ; 0x08d0
        DB 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 033h, 0d2h, 003h, 046h, 0f4h, 083h, 0d2h ; 0x08e0
        DB 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e2h, 003h, 056h, 0f6h, 089h, 056h, 0dah, 089h, 046h, 0d8h, 066h ; 0x08f0; st5@0x08f2 IMPORT#2:113 RAW/DEBT
        DB 0ffh, 076h, 0cch                            ; 0x0900
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x0903 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0d2h, 089h, 046h ; 0x0908
        DB 0d0h, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h    ; 0x0910
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x0917 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h                      ; 0x091c
        DB 05eh, 0d0h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0d4h, 0c4h, 05eh, 0f0h, 066h, 08bh, 046h ; 0x0920
        DB 0e4h, 066h, 026h, 089h, 047h, 018h, 0c4h, 05eh, 0f0h, 066h, 08bh, 046h, 0e8h, 066h, 026h, 089h ; 0x0930; e8 -> 0x2fa5 cross-cell
        DB 047h, 01ch, 0c4h, 05eh, 0f0h, 066h, 08bh, 046h, 0d0h, 066h, 026h, 089h, 047h, 020h, 0c4h, 05eh ; 0x0940
        DB 0f0h, 066h, 08bh, 046h, 0d4h, 066h, 026h, 089h, 047h, 024h, 0c4h, 05eh, 0ech, 026h, 08bh, 007h ; 0x0950
        DB 0c4h, 05eh, 0e8h, 026h, 089h, 007h, 033h, 0f6h, 08bh, 046h, 0eeh, 08bh, 056h, 0ech, 083h, 0c2h ; 0x0960; e8 -> 0x-6d75 cross-cell
        DB 002h, 089h, 046h, 0e2h, 089h, 056h, 0e0h, 08bh, 046h, 0eah, 08bh, 056h, 0e8h, 083h, 0c2h, 002h ; 0x0970; e8 -> 0x-33fe cross-cell
        DB 089h, 046h, 0deh, 089h, 056h, 0dch, 0e9h, 0d2h, 000h, 0c4h, 05eh, 0e0h, 026h, 08bh, 047h, 004h ; 0x0980
        DB 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0e0h, 026h, 08bh, 057h, 004h, 0c1h, 0eah, 008h ; 0x0990
        DB 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 066h, 00fh, 0b7h, 0c0h, 066h, 06bh, 0c0h, 00ch, 066h ; 0x09a0
        DB 089h, 046h, 0c8h, 0c4h, 05eh, 0e0h, 066h, 026h, 08bh, 007h, 0c4h, 05eh, 0dch, 066h, 026h, 089h ; 0x09b0
        DB 007h, 0c4h, 05eh, 0e0h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 0dch, 026h, 089h, 047h, 004h, 066h ; 0x09c0
        DB 0ffh, 076h, 0c8h                            ; 0x09d0
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x09d3 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0dch, 026h, 089h ; 0x09d8
        DB 057h, 008h, 026h, 089h, 047h, 006h, 0c4h, 05eh, 0dch, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h ; 0x09e0
        DB 006h                                        ; 0x09f0
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x09f1 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0dch, 026h, 0c4h, 05fh, 006h ; 0x09f6
        DB 066h, 026h, 08bh, 007h, 0c4h, 05eh, 0dch, 066h, 026h, 089h, 047h, 00ah, 066h, 0ffh, 076h, 0c8h ; 0x0a00
        DB 0c4h, 05eh, 0dch, 026h, 0ffh, 077h, 00ch, 026h, 0ffh, 077h, 00ah, 0c4h, 05eh, 0e0h, 026h, 08bh ; 0x0a10
        DB 047h, 006h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0e0h, 026h, 08bh, 057h, 006h, 0c1h ; 0x0a20
        DB 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 033h, 0d2h, 003h, 046h, 0ech, 083h, 0d2h, 000h ; 0x0a30
        DB 0b9h, 0ffh, 0ffh, 0d3h, 0e2h, 003h, 056h, 0eeh, 052h, 050h ; 0x0a40; st5@0x0a41 IMPORT#2:113 RAW/DEBT
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x0a4a 9a +st3 -> (37,0x103c) EMITTED
        DB 083h                                        ; 0x0a4f
        DB 0c4h, 00ch, 046h, 083h, 046h, 0e0h, 008h, 083h, 046h, 0dch, 00eh, 0c4h, 05eh, 0ech, 026h, 08bh ; 0x0a50
        DB 007h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0ech, 026h, 08bh, 017h, 0c1h, 0eah, 008h ; 0x0a60
        DB 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 03bh, 0c6h, 00fh, 087h, 00ch, 0ffh, 066h, 0ffh, 076h ; 0x0a70
        DB 0cch, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h ; 0x0a80
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x0a8d 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0f0h, 066h, 026h, 089h, 087h ; 0x0a92
        DB 00ch, 001h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h ; 0x0aa0
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x0aa8 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x0aad
        DB 0ebh, 00fh, 0ebh, 00dh, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 00ch, 001h, 000h, 000h, 000h ; 0x0ab0
        DB 000h, 0e9h, 001h, 001h, 083h, 07eh, 0f8h, 0d9h, 00fh, 085h, 0f9h, 000h, 066h, 06ah, 028h ; 0x0ac0
        CALL    FAR PTR @Op22_054e$qnv                 ; 0x0acf 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0f6h, 089h, 046h, 0f4h, 0c4h, 05eh, 0f4h ; 0x0ad4
        DB 066h, 026h, 0c7h, 007h, 000h, 000h, 001h, 000h, 0c4h, 05eh, 0f4h, 066h, 026h, 0c7h, 047h, 004h ; 0x0ae0
        DB 000h, 000h, 001h, 000h, 0c4h, 05eh, 0f4h, 066h, 026h, 0c7h, 047h, 008h, 000h, 000h, 000h, 000h ; 0x0af0
        DB 0c4h, 05eh, 0f4h, 066h, 026h, 0c7h, 047h, 00ch, 000h, 000h, 000h, 000h, 0c4h, 05eh, 0f4h, 066h ; 0x0b00
        DB 026h, 0c7h, 047h, 010h, 000h, 000h, 000h, 000h, 00eh, 0e8h, 006h, 0fbh, 0c4h, 05eh, 0f4h, 026h ; 0x0b10; e8 -> 0x0622 intra-cell
        DB 089h, 047h, 014h, 0c4h, 05eh, 0f4h, 026h, 0c7h, 047h, 016h, 000h, 000h, 066h, 06ah, 010h ; 0x0b20
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x0b2f 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0eeh, 089h, 046h, 0ech, 0ffh, 076h, 0eeh ; 0x0b34
        DB 0ffh, 076h, 0ech                            ; 0x0b40
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x0b43 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0ech, 066h, 026h ; 0x0b48
        DB 08bh, 007h, 066h, 089h, 046h, 0f0h, 066h, 06ah, 000h ; 0x0b50
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x0b59 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h                                  ; 0x0b5e
        DB 004h, 089h, 056h, 0e6h, 089h, 046h, 0e4h, 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h ; 0x0b60
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x0b6d 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0e4h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0e8h ; 0x0b72; e8 -> 0x6a46 cross-cell
        DB 0c4h, 05eh, 0f4h, 066h, 08bh, 046h, 0ech, 066h, 026h, 089h, 047h, 018h, 0c4h, 05eh, 0f4h, 066h ; 0x0b80
        DB 08bh, 046h, 0f0h, 066h, 026h, 089h, 047h, 01ch, 0c4h, 05eh, 0f4h, 066h, 08bh, 046h, 0e4h, 066h ; 0x0b90
        DB 026h, 089h, 047h, 020h, 0c4h, 05eh, 0f4h, 066h, 08bh, 046h, 0e8h, 066h, 026h, 089h, 047h, 024h ; 0x0ba0; e8 -> 0x3213 cross-cell
        DB 0c4h, 05eh, 0f0h, 026h, 0c7h, 007h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0f4h, 066h ; 0x0bb0
        DB 026h, 089h, 087h, 00ch, 001h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0bc0
; EXTRN demanded: @Op1_41cb$qnv, @Op1_480f$qnv, @Op22_03dd$qnv, @Op22_054e$qnv, @Op37_0833$qnv, @Op37_0fd1$qnv, @Op37_103c$qnv
; DEBT rows:
;   0x08f2 st5 -> IMPORT#2:113
;   0x0a41 st5 -> IMPORT#2:113

SEG09C  ENDS
        END
