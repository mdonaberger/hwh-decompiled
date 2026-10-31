; H9B.ASM (was H05B2BCE.ASM - 8.3 rename at wiring, ticket 003-task-wire9-exe) - HH16.EXE ord-9 cell [0x05b2,0x0bce) (1564 B of 11903; seg 9 gid 0x1040, actor_manager band (atlas 3 files)).
; NEAR TWIN (measured this session): fixup tables identical (228/228); data differs at ONE cluster [0x0634,0x0639) (6 B, inside the 28-B fn @0x0622) - H bodies from HH16 bytes, U bodies from UNLOCK bytes.
; Segment census: 51 fns (1E-class) 11,077 B + 13 runs 826 B = 11,903 checksum-true; 228 fixups by-tgt 1:59 10:2 22:10 25:2 37:49 8:41 9:50(self) IMP:15 (DDEML modref-2 ord 113 x15); 125 far-call sites (masked 500).
; zone md5 fe888672d2cb0573dfb8062169800912 fixups 24 span 1564 B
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
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x5b2
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x5be 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 00ch, 001h, 000h, 074h, 016h, 0c4h ; ; 0x5c3
        DB 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 08bh, 046h, 00ch, 08bh, 056h, 00ah, 026h, 089h, 047h ; ; 0x5d0
        DB 012h, 026h, 089h, 057h, 010h, 01fh, 05dh, 04dh, 0cbh ; ; 0x5e0
FN05e9:
@Op9_05e9$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; ; 0x5e9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; ; 0x5f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x5f5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h          ; ; 0x5fa
        DB 0bfh, 00ch, 001h, 000h, 074h, 014h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 08bh ; ; 0x600
        DB 057h, 012h, 026h, 08bh, 047h, 010h, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh ; ; 0x610
        DB 04dh, 0cbh                                  ; ; 0x620
FN0622:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x622
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x62e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a1h, 030h, 012h, 0ffh, 006h, 030h, 012h, 01fh, 05dh, 04dh, 0cbh ; ; 0x633
FN063e:
@Op9_063e$qnv:
        DB 08ch, 0d0h                                  ; ; 0x63e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 046h, 000h ; ; 0x640
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x64b 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 00ch, 001h, 000h, 00fh, 085h, 065h, 005h ; ; 0x650
        DB 06ah, 001h, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h ; ; 0x660
        DB 01fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 00ah, 066h, 06ah, 010h, 016h, 08dh, 046h, 0b8h, 050h ; ; 0x670
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 030h ; ; 0x680
        DB 083h, 0c4h, 00ch, 089h, 046h, 0f8h, 083h, 07eh, 0f8h, 000h, 00fh, 085h, 026h, 004h, 066h, 08bh ; ; 0x690
        DB 046h, 0c4h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 066h, 08bh, 056h, 0c4h ; ; 0x6a0
        DB 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h ; ; 0x6b0
        DB 00bh, 0c2h, 066h, 08bh, 056h, 0c4h, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h ; ; 0x6c0
        DB 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 066h, 08bh, 056h, 0c4h, 066h, 0c1h, 0fah, 018h ; ; 0x6d0
        DB 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 066h, 089h, 046h, 0fah, 066h, 0ffh ; ; 0x6e0
        DB 076h, 0fah                                  ; ; 0x6f0
        CALL    FAR PTR @Op22_054e$qnv                 ; ; 0x6f2 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0f6h, 089h, 046h, 0f4h ; ; 0x6f7
        DB 066h, 083h, 07eh, 0f4h, 000h, 00fh, 084h, 0b8h, 003h, 06ah, 001h, 066h, 08bh, 046h, 0bch, 066h ; ; 0x700
        DB 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 066h, 08bh, 056h, 0bch, 066h, 0c1h, 0fah ; ; 0x710
        DB 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 066h ; ; 0x720
        DB 08bh, 056h, 0bch, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h ; ; 0x730
        DB 0e2h, 008h, 066h, 00bh, 0c2h, 066h, 08bh, 056h, 0bch, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h ; ; 0x740
        DB 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h ; ; 0x750
        DB 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 00ah, 066h, 0ffh, 076h, 0fah ; ; 0x760
        DB 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h ; ; 0x770
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 030h, 083h, 0c4h, 00ch, 089h, 046h, 0f8h, 083h, 07eh, 0f8h, 000h ; ; 0x780
        DB 075h, 028h, 08dh, 076h, 0b8h, 08ch, 0d0h, 0c4h, 07eh, 0f4h, 01eh, 08eh, 0d8h, 0fch, 0b9h, 008h ; ; 0x790
        DB 000h, 0f3h, 0a5h, 01fh, 00eh, 0e8h, 07ah, 0feh, 0c4h, 05eh, 0f4h, 026h, 089h, 047h, 014h, 0c4h ; ; 0x7a0; e8 -> 0x0622 intra-cell
        DB 05eh, 0f4h, 026h, 081h, 067h, 016h, 0ffh, 0dfh, 0ebh, 016h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h ; ; 0x7b0
        CALL    FAR PTR @Op37_0833$qnv                 ; ; 0x7c0 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0c7h, 046h, 0f4h, 000h, 000h, 000h, 000h ; ; 0x7c5
        DB 066h, 083h, 07eh, 0f4h, 000h, 00fh, 084h, 0dbh, 002h, 066h, 06ah, 028h ; ; 0x7d0
        CALL    FAR PTR @Op22_054e$qnv                 ; ; 0x7dc 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0f2h, 089h, 046h, 0f0h, 0c4h, 05eh, 0f4h, 026h, 08bh, 047h ; ; 0x7e1
        DB 01ah, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f4h, 026h, 08bh, 057h, 01ah, 0c1h, 0eah ; ; 0x7f0
        DB 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 066h, 00fh, 0b7h, 0c0h, 066h, 08bh, 056h, 0fah, 066h ; ; 0x800
        DB 02bh, 0d0h, 066h, 089h, 056h, 0cch, 0ffh, 076h, 0f2h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0f6h, 0ffh ; ; 0x810
        DB 076h, 0f4h, 0b9h, 010h, 000h                ; ; 0x820
        CALL    FAR PTR @Op1_480f$qnv                  ; ; 0x825 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 0f0h, 066h, 026h, 0c7h          ; ; 0x82a
        DB 047h, 010h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 0f4h, 026h, 08bh, 047h, 014h, 0c4h, 05eh, 0f0h ; ; 0x830
        DB 026h, 089h, 047h, 014h, 0c4h, 05eh, 0f4h, 026h, 08bh, 047h, 016h, 0c4h, 05eh, 0f0h, 026h, 089h ; ; 0x840
        DB 047h, 016h, 0c4h, 05eh, 0f4h, 026h, 08bh, 047h, 018h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h ; ; 0x850
        DB 05eh, 0f4h, 026h, 08bh, 057h, 018h, 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 08bh ; ; 0x860
        DB 056h, 0f6h, 003h, 046h, 0f4h, 089h, 056h, 0eeh, 089h, 046h, 0ech, 0c4h, 05eh, 0ech, 026h, 08bh ; ; 0x870
        DB 007h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0ech, 026h, 08bh, 017h, 0c1h, 0eah, 008h ; ; 0x880
        DB 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 066h, 00fh, 0b7h, 0c0h, 066h, 06bh, 0c0h, 00eh, 066h ; ; 0x890
        DB 083h, 0c0h, 002h, 066h, 050h                ; ; 0x8a0
        CALL    FAR PTR @Op22_03dd$qnv                 ; ; 0x8a5 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0e6h          ; ; 0x8aa
        DB 089h, 046h, 0e4h, 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h ; ; 0x8b0
        CALL    FAR PTR @Op37_0fd1$qnv                 ; ; 0x8b9 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h                                  ; ; 0x8be
        DB 004h, 0c4h, 05eh, 0e4h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0e8h, 0c4h, 05eh, 0f4h, 026h ; ; 0x8c0; e8 -> 0x6792 cross-cell
        DB 08bh, 047h, 01ah, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f4h, 026h, 08bh, 057h, 01ah ; ; 0x8d0
        DB 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 033h, 0d2h, 003h, 046h, 0f4h, 083h, 0d2h ; ; 0x8e0
        DB 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e2h, 003h, 056h, 0f6h, 089h, 056h, 0dah, 089h, 046h, 0d8h, 066h ; ; 0x8f0; st5@0x08f2 IMPORT#2:113 RAW/DEBT
        DB 0ffh, 076h, 0cch                            ; ; 0x900
        CALL    FAR PTR @Op22_03dd$qnv                 ; ; 0x903 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0d2h, 089h, 046h ; ; 0x908
        DB 0d0h, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h    ; ; 0x910
        CALL    FAR PTR @Op37_0fd1$qnv                 ; ; 0x917 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h                      ; ; 0x91c
        DB 05eh, 0d0h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0d4h, 0c4h, 05eh, 0f0h, 066h, 08bh, 046h ; ; 0x920
        DB 0e4h, 066h, 026h, 089h, 047h, 018h, 0c4h, 05eh, 0f0h, 066h, 08bh, 046h, 0e8h, 066h, 026h, 089h ; ; 0x930; e8 -> 0x2fa5 cross-cell
        DB 047h, 01ch, 0c4h, 05eh, 0f0h, 066h, 08bh, 046h, 0d0h, 066h, 026h, 089h, 047h, 020h, 0c4h, 05eh ; ; 0x940
        DB 0f0h, 066h, 08bh, 046h, 0d4h, 066h, 026h, 089h, 047h, 024h, 0c4h, 05eh, 0ech, 026h, 08bh, 007h ; ; 0x950
        DB 0c4h, 05eh, 0e8h, 026h, 089h, 007h, 033h, 0f6h, 08bh, 046h, 0eeh, 08bh, 056h, 0ech, 083h, 0c2h ; ; 0x960; e8 -> 0x-6d75 cross-cell
        DB 002h, 089h, 046h, 0e2h, 089h, 056h, 0e0h, 08bh, 046h, 0eah, 08bh, 056h, 0e8h, 083h, 0c2h, 002h ; ; 0x970; e8 -> 0x-33fe cross-cell
        DB 089h, 046h, 0deh, 089h, 056h, 0dch, 0e9h, 0d2h, 000h, 0c4h, 05eh, 0e0h, 026h, 08bh, 047h, 004h ; ; 0x980
        DB 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0e0h, 026h, 08bh, 057h, 004h, 0c1h, 0eah, 008h ; ; 0x990
        DB 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 066h, 00fh, 0b7h, 0c0h, 066h, 06bh, 0c0h, 00ch, 066h ; ; 0x9a0
        DB 089h, 046h, 0c8h, 0c4h, 05eh, 0e0h, 066h, 026h, 08bh, 007h, 0c4h, 05eh, 0dch, 066h, 026h, 089h ; ; 0x9b0
        DB 007h, 0c4h, 05eh, 0e0h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 0dch, 026h, 089h, 047h, 004h, 066h ; ; 0x9c0
        DB 0ffh, 076h, 0c8h                            ; ; 0x9d0
        CALL    FAR PTR @Op22_03dd$qnv                 ; ; 0x9d3 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0dch, 026h, 089h ; ; 0x9d8
        DB 057h, 008h, 026h, 089h, 047h, 006h, 0c4h, 05eh, 0dch, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h ; ; 0x9e0
        DB 006h                                        ; ; 0x9f0
        CALL    FAR PTR @Op37_0fd1$qnv                 ; ; 0x9f1 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0dch, 026h, 0c4h, 05fh, 006h ; ; 0x9f6
        DB 066h, 026h, 08bh, 007h, 0c4h, 05eh, 0dch, 066h, 026h, 089h, 047h, 00ah, 066h, 0ffh, 076h, 0c8h ; ; 0xa00
        DB 0c4h, 05eh, 0dch, 026h, 0ffh, 077h, 00ch, 026h, 0ffh, 077h, 00ah, 0c4h, 05eh, 0e0h, 026h, 08bh ; ; 0xa10
        DB 047h, 006h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0e0h, 026h, 08bh, 057h, 006h, 0c1h ; ; 0xa20
        DB 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 033h, 0d2h, 003h, 046h, 0ech, 083h, 0d2h, 000h ; ; 0xa30
        DB 0b9h, 0ffh, 0ffh, 0d3h, 0e2h, 003h, 056h, 0eeh, 052h, 050h ; ; 0xa40; st5@0x0a41 IMPORT#2:113 RAW/DEBT
        CALL    FAR PTR @Op37_103c$qnv                 ; ; 0xa4a 9a +st3 -> (37,0x103c) EMITTED
        DB 083h                                        ; ; 0xa4f
        DB 0c4h, 00ch, 046h, 083h, 046h, 0e0h, 008h, 083h, 046h, 0dch, 00eh, 0c4h, 05eh, 0ech, 026h, 08bh ; ; 0xa50
        DB 007h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0ech, 026h, 08bh, 017h, 0c1h, 0eah, 008h ; ; 0xa60
        DB 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 03bh, 0c6h, 00fh, 087h, 00ch, 0ffh, 066h, 0ffh, 076h ; ; 0xa70
        DB 0cch, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h ; ; 0xa80
        CALL    FAR PTR @Op37_103c$qnv                 ; ; 0xa8d 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0f0h, 066h, 026h, 089h, 087h ; ; 0xa92
        DB 00ch, 001h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h ; ; 0xaa0
        CALL    FAR PTR @Op37_0833$qnv                 ; ; 0xaa8 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h                            ; ; 0xaad
        DB 0ebh, 00fh, 0ebh, 00dh, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 00ch, 001h, 000h, 000h, 000h ; ; 0xab0
        DB 000h, 0e9h, 001h, 001h, 083h, 07eh, 0f8h, 0d9h, 00fh, 085h, 0f9h, 000h, 066h, 06ah, 028h ; ; 0xac0
        CALL    FAR PTR @Op22_054e$qnv                 ; ; 0xacf 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0f6h, 089h, 046h, 0f4h, 0c4h, 05eh, 0f4h ; ; 0xad4
        DB 066h, 026h, 0c7h, 007h, 000h, 000h, 001h, 000h, 0c4h, 05eh, 0f4h, 066h, 026h, 0c7h, 047h, 004h ; ; 0xae0
        DB 000h, 000h, 001h, 000h, 0c4h, 05eh, 0f4h, 066h, 026h, 0c7h, 047h, 008h, 000h, 000h, 000h, 000h ; ; 0xaf0
        DB 0c4h, 05eh, 0f4h, 066h, 026h, 0c7h, 047h, 00ch, 000h, 000h, 000h, 000h, 0c4h, 05eh, 0f4h, 066h ; ; 0xb00
        DB 026h, 0c7h, 047h, 010h, 000h, 000h, 000h, 000h, 00eh, 0e8h, 006h, 0fbh, 0c4h, 05eh, 0f4h, 026h ; ; 0xb10; e8 -> 0x0622 intra-cell
        DB 089h, 047h, 014h, 0c4h, 05eh, 0f4h, 026h, 0c7h, 047h, 016h, 000h, 000h, 066h, 06ah, 010h ; ; 0xb20
        CALL    FAR PTR @Op22_03dd$qnv                 ; ; 0xb2f 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0eeh, 089h, 046h, 0ech, 0ffh, 076h, 0eeh ; ; 0xb34
        DB 0ffh, 076h, 0ech                            ; ; 0xb40
        CALL    FAR PTR @Op37_0fd1$qnv                 ; ; 0xb43 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0ech, 066h, 026h ; ; 0xb48
        DB 08bh, 007h, 066h, 089h, 046h, 0f0h, 066h, 06ah, 000h ; ; 0xb50
        CALL    FAR PTR @Op22_03dd$qnv                 ; ; 0xb59 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h                                  ; ; 0xb5e
        DB 004h, 089h, 056h, 0e6h, 089h, 046h, 0e4h, 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h ; ; 0xb60
        CALL    FAR PTR @Op37_0fd1$qnv                 ; ; 0xb6d 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0e4h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0e8h ; ; 0xb72; e8 -> 0x6a46 cross-cell
        DB 0c4h, 05eh, 0f4h, 066h, 08bh, 046h, 0ech, 066h, 026h, 089h, 047h, 018h, 0c4h, 05eh, 0f4h, 066h ; ; 0xb80
        DB 08bh, 046h, 0f0h, 066h, 026h, 089h, 047h, 01ch, 0c4h, 05eh, 0f4h, 066h, 08bh, 046h, 0e4h, 066h ; ; 0xb90
        DB 026h, 089h, 047h, 020h, 0c4h, 05eh, 0f4h, 066h, 08bh, 046h, 0e8h, 066h, 026h, 089h, 047h, 024h ; ; 0xba0; e8 -> 0x3213 cross-cell
        DB 0c4h, 05eh, 0f0h, 026h, 0c7h, 007h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0f4h, 066h ; ; 0xbb0
        DB 026h, 089h, 087h, 00ch, 001h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0xbc0
; EXTRN demanded: @Op1_41cb$qnv, @Op1_480f$qnv, @Op22_03dd$qnv, @Op22_054e$qnv, @Op37_0833$qnv, @Op37_0fd1$qnv, @Op37_103c$qnv
; DEBT rows:
;   0x08f2 st5 -> IMPORT#2:113
;   0x0a41 st5 -> IMPORT#2:113

SEG09C  ENDS
        END
