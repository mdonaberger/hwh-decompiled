; U04DA860.ASM - UNLOCK.EXE ord-19 cell [0x04da,0x0860) (902 B of 6795; seg 19 gid 0x1090, census band).
; NEAR TWIN (measured this session): fixup tables identical (79/79); data differs at TWO per-binary immediate sites ([0x089d,0x089f) H=28 13 U=1c 0c; [0x08c5,0x08c7) same pair) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 22 fns (1E-class) 4,130 B + 7 runs 2,665 B = 6,795 checksum-true (both binaries, identical span tables); 79 fixups by-tgt 1:46 15:6 19:6 20:9 40:2 7:10; by-stype st3 73 / st2 2 / st5 4; 71 far-call sites.
; zone md5 c17a92cf3b64600faa7dabff332901ac fixups 11 span 902 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41b4 NEW EXT43 scaffold mint); (15*)(20*)(7*)(40*) neighbor providers (@Op20_* x6 NEW EXT43 scaffold mints); st2 (19,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG19C group in both EXE RSPs target-offset order (splits S43PB2H around the band); WORD SEGDEF at the 0x04da start; mints 1.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 004-exe-opens, org run 20261024-0109, lane ExeOpens. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op20_2b8f$qnv:FAR
        EXTRN   @Op20_2d2b$qnv:FAR

        PUBLIC  @Op19_04da$qnv

SEG19C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG19C

FN04da:
@Op19_04da$qnv:                          ; = FN04DA (the SEG19C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x04da
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x04e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x04e6 9a +st3 -> (1,0x41cb) EMITTED
        DB 033h, 0d2h, 0c4h, 05eh, 006h                ; 0x04eb
        DB 026h, 08bh, 007h, 0c4h, 05eh, 00ah, 026h, 03bh, 007h, 075h, 023h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x04f0
        DB 047h, 002h, 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 002h, 075h, 013h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x0500
        DB 047h, 004h, 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 004h, 075h, 003h, 083h, 0cah, 001h, 0c4h, 05eh ; 0x0510
        DB 006h, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 006h, 075h, 023h, 0c4h, 05eh ; 0x0520
        DB 006h, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 008h, 075h, 013h, 0c4h, 05eh ; 0x0530
        DB 006h, 026h, 08bh, 047h, 00ah, 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 00ah, 075h, 003h, 083h, 0cah ; 0x0540
        DB 002h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 00ch, 075h ; 0x0550
        DB 003h, 083h, 0cah, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00eh, 0c4h, 05eh, 00ah, 026h, 03bh ; 0x0560
        DB 047h, 00eh, 075h, 003h, 083h, 0cah, 008h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 010h, 0c4h, 05eh ; 0x0570
        DB 00ah, 026h, 03bh, 047h, 010h, 075h, 003h, 083h, 0cah, 010h, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; 0x0580
        DB 012h, 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 012h, 075h, 003h, 083h, 0cah, 020h, 0c4h, 05eh, 006h ; 0x0590
        DB 026h, 08bh, 047h, 014h, 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 014h, 075h, 003h, 083h, 0cah, 040h ; 0x05a0
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 016h, 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 016h, 075h, 004h ; 0x05b0
        DB 081h, 0cah, 080h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 01ch, 0c4h, 05eh, 00ah, 026h, 03bh ; 0x05c0
        DB 047h, 01ch, 075h, 034h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 020h, 0c4h, 05eh, 00ah, 026h, 03bh ; 0x05d0
        DB 047h, 020h, 075h, 024h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 01ah, 0c4h, 05eh, 00ah, 026h, 03bh ; 0x05e0
        DB 047h, 01ah, 075h, 014h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 01eh, 0c4h, 05eh, 00ah, 026h, 03bh ; 0x05f0
        DB 047h, 01eh, 075h, 004h, 081h, 0cah, 000h, 010h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 018h, 0c4h ; 0x0600
        DB 05eh, 00ah, 026h, 03bh, 047h, 018h, 075h, 004h, 081h, 0cah, 000h, 003h, 08bh, 0c2h, 01fh, 05dh ; 0x0610
        DB 04dh, 0cbh                                  ; 0x0620
FN0622:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0622
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x062e 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 033h, 0ffh, 033h, 0f6h, 0ebh, 04ah, 0c4h, 05eh, 00ah, 003h, 0deh ; 0x0633
        DB 026h, 08ah, 007h, 098h, 03dh, 0fah, 0ffh, 075h, 03bh, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 066h ; 0x0640
        DB 00fh, 0bfh, 0c6h, 066h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0650
        DB 006h                                        ; 0x0660
        CALL    FAR PTR @Op20_2b8f$qnv                 ; 0x0661 9a +st3 -> (20,0x2b8f) EMITTED
        DB 083h, 0c4h, 010h, 0c4h, 05eh, 012h, 026h, 003h, 03fh, 046h ; 0x0666
        DB 001h, 076h, 00ah, 066h, 00fh, 0bfh, 0c6h, 066h, 029h, 046h, 00eh, 033h, 0f6h, 0c4h, 05eh, 006h ; 0x0670
        DB 026h, 003h, 07fh, 016h, 046h, 066h, 00fh, 0bfh, 0c6h, 066h, 03bh, 046h, 00eh, 07ch, 0ach, 066h ; 0x0680
        DB 083h, 07eh, 00eh, 000h, 07eh, 017h, 08bh, 05eh, 00eh, 08eh, 046h, 00ch, 003h, 05eh, 00ah, 026h ; 0x0690
        DB 08ah, 047h, 0ffh, 098h, 03dh, 00dh, 000h, 075h, 004h, 066h, 0ffh, 04eh, 00eh, 0ffh, 076h, 014h ; 0x06a0
        DB 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x06b0
        DB 0ffh, 076h, 006h                            ; 0x06c0
        CALL    FAR PTR @Op20_2b8f$qnv                 ; 0x06c3 9a +st3 -> (20,0x2b8f) EMITTED
        DB 083h, 0c4h, 010h, 0c4h, 05eh, 012h, 026h, 001h ; 0x06c8
        DB 03fh, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh    ; 0x06d0
FN06d7:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x06d7
        DB 0d8h, 033h, 0c0h                            ; 0x06e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x06e3 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 012h, 033h, 0f6h, 0ebh ; 0x06e8
        DB 03fh, 0c4h, 05eh, 00eh, 003h, 0deh, 026h, 08ah, 007h, 098h, 03dh, 0fah, 0ffh, 075h, 030h, 056h ; 0x06f0
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x0700
        DB 076h, 006h                                  ; 0x0710
        CALL    FAR PTR @Op20_2d2b$qnv                 ; 0x0712 9a +st3 -> (20,0x2d2b) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 046h, 006h, 046h, 001h, 076h ; 0x0717
        DB 00eh, 02bh, 0feh, 033h, 0f6h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 016h, 001h, 046h, 006h, 046h ; 0x0720
        DB 03bh, 0f7h, 07ch, 0bdh, 00bh, 0ffh, 07eh, 00eh, 0c4h, 05eh, 00eh, 026h, 08ah, 041h, 0ffh, 098h ; 0x0730
        DB 03dh, 00dh, 000h, 075h, 001h, 04fh, 057h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x0740
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0750
        CALL    FAR PTR @Op20_2d2b$qnv                 ; 0x0759 9a +st3 -> (20,0x2d2b) EMITTED
        DB 083h, 0c4h                                  ; 0x075e
        DB 00eh, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh    ; 0x0760
FN0767:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0767
        DB 0d8h, 0b8h, 024h, 000h                      ; 0x0770
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0774 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c4h, 05eh, 00ah, 026h, 0f6h    ; 0x0779
        DB 047h, 018h, 002h, 00fh, 084h, 0aeh, 000h, 08dh, 046h, 0dah, 016h, 050h, 0ffh, 076h, 00ch, 0ffh ; 0x0780
        DB 076h, 00ah, 0b9h, 022h, 000h                ; 0x0790
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0795 9a +st3 -> (1,0x480f) EMITTED
        DB 08dh, 046h, 0dah, 016h, 050h, 08bh          ; 0x079a
        DB 046h, 00ah, 005h, 006h, 000h, 0ffh, 076h, 00ch, 050h, 0b9h, 006h, 000h ; 0x07a0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x07ac 9a +st3 -> (1,0x480f) EMITTED
        DB 083h, 04eh, 0f2h, 010h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 01ch, 003h, 046h, 006h, 08bh ; 0x07b1
        DB 0f8h, 0ebh, 03fh, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 01ah, 003h, 046h, 008h, 08bh, 0f0h, 0ebh ; 0x07c0
        DB 022h, 03bh, 07eh, 006h, 075h, 005h, 03bh, 076h, 008h, 074h, 017h, 0ffh, 076h, 012h, 0ffh, 076h ; 0x07d0
        DB 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0dah, 050h, 056h, 057h, 00eh, 0e8h, 0e8h, 0feh, 083h ; 0x07e0; e8 -> 0x06d7 intra-cell; e8 -> 0x-7412 cross-cell
        DB 0c4h, 00eh, 046h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 01eh, 003h, 046h, 008h, 03bh, 0c6h, 07dh ; 0x07f0
        DB 0d0h, 047h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 020h, 003h, 046h, 006h, 03bh, 0c7h, 07dh, 0b3h ; 0x0800
        DB 08dh, 046h, 0dah, 016h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0b9h, 006h, 000h ; 0x0810
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x081e 9a +st3 -> (1,0x480f) EMITTED
        DB 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0dah ; 0x0823
        DB 050h, 0ebh, 011h, 0ebh, 01fh, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x0830
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 089h, 0feh, 083h, 0c4h ; 0x0840; e8 -> 0x06d7 intra-cell
        DB 00eh, 089h, 046h, 0fch, 08bh, 046h, 0fch, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0850

SEG19C  ENDS
        END
