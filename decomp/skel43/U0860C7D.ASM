; U0860C7D.ASM - UNLOCK.EXE ord-19 cell [0x0860,0x0c7d) (1053 B of 6795; seg 19 gid 0x1090, census band).
; NEAR TWIN (measured this session): fixup tables identical (79/79); data differs at TWO per-binary immediate sites ([0x089d,0x089f) H=28 13 U=1c 0c; [0x08c5,0x08c7) same pair) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 22 fns (1E-class) 4,130 B + 7 runs 2,665 B = 6,795 checksum-true (both binaries, identical span tables); 79 fixups by-tgt 1:46 15:6 19:6 20:9 40:2 7:10; by-stype st3 73 / st2 2 / st5 4; 71 far-call sites.
; zone md5 f810270efb4884509c63b1021f4b1085 fixups 14 span 1053 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41b4 NEW EXT43 scaffold mint); (15*)(20*)(7*)(40*) neighbor providers (@Op20_* x6 NEW EXT43 scaffold mints); st2 (19,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG19C group in both EXE RSPs target-offset order (splits S43PB2H around the band); WORD SEGDEF at the 0x0860 start; mints 1.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 004-exe-opens, org run 20261024-0109, lane ExeOpens. PARKED UNWIRED.

        .286

        EXTRN   @Op15_099e$qnv:FAR
        EXTRN   @Op15_09d6$qnv:FAR
        EXTRN   @Op15_0a0e$qnv:FAR
        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_41b4$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op1_4831$qnv:FAR
        EXTRN   @Op7_0a34$qnv:FAR
        EXTRN   @Op7_1e95$qnv:FAR

        PUBLIC  @Op19_0860$qnv

SEG19C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG19C

FN0860:
@Op19_0860$qnv:                          ; = FN0860 (the SEG19C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 04eh, 000h ; 0x0860
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x086d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c4h, 05eh, 01ch, 033h, 0c0h, 026h, 089h, 047h, 006h, 0c4h, 05eh, 01ch ; 0x0872
        DB 026h, 089h, 047h, 004h, 0c4h, 05eh, 01ch, 026h, 089h, 047h, 002h, 0c4h, 05eh, 01ch, 026h, 089h ; 0x0880
        DB 007h, 066h, 08bh, 046h, 00ah, 066h, 03bh, 046h, 016h, 07fh, 007h, 080h, 03eh, 01ch, 00ch, 000h ; 0x0890
        DB 074h, 008h, 066h, 0c7h, 046h, 00eh, 000h, 000h, 000h, 000h, 066h, 083h, 07eh, 00ah, 0ffh, 074h ; 0x08a0
        DB 00ah, 066h, 08bh, 046h, 00ah, 066h, 03bh, 046h, 016h, 07eh, 008h, 066h, 08bh, 046h, 016h, 066h ; 0x08b0
        DB 089h, 046h, 00ah, 080h, 03eh, 01ch, 00ch, 000h, 075h, 027h, 066h, 083h, 07eh, 00eh, 000h, 074h ; 0x08c0
        DB 020h, 0c4h, 05eh, 00eh, 026h, 080h, 07fh, 008h, 000h, 074h, 016h, 08dh, 046h, 0f6h, 016h, 050h ; 0x08d0
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0b9h, 008h, 000h ; 0x08e0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x08e9 9a +st3 -> (1,0x480f) EMITTED
        DB 0e9h, 0ddh                                  ; 0x08ee
        DB 002h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 010h, 001h, 00fh, 085h, 07bh, 002h, 0c4h, 05eh, 006h ; 0x08f0
        DB 066h, 026h, 08bh, 047h, 044h, 066h, 089h, 046h, 0f2h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h ; 0x0900
        DB 048h, 066h, 089h, 046h, 0eeh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 04ch, 066h, 089h, 046h ; 0x0910
        DB 0eah, 066h, 083h, 07eh, 0f2h, 000h, 00fh, 085h, 0ffh, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x0920
        DB 03eh, 026h, 0ffh, 077h, 03ch                ; 0x0930
        CALL    FAR PTR @Op15_09d6$qnv                 ; 0x0935 9a +st3 -> (15,0x09d6) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0f0h          ; 0x093a
        DB 089h, 046h, 0eeh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 03eh, 026h, 0ffh, 077h, 03ch ; 0x0940
        CALL    FAR PTR @Op15_099e$qnv                 ; 0x094e 9a +st3 -> (15,0x099e) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0e8h, 089h, 046h, 0e6h, 08bh, 046h, 0eeh, 040h ; 0x0953; e8 -> 0x4fe4 cross-cell
        DB 050h                                        ; 0x0960
        CALL    FAR PTR @Op1_41b4$qnv                  ; 0x0961 9a +st3 -> (1,0x41b4) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 066h ; 0x0966
        DB 083h, 07eh, 0e6h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 003h, 08bh, 046h, 0e6h, 06bh, 0c0h ; 0x0970
        DB 022h, 050h                                  ; 0x0980
        CALL    FAR PTR @Op1_41b4$qnv                  ; 0x0982 9a +st3 -> (1,0x41b4) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0e4h, 089h, 046h, 0e2h ; 0x0987
        DB 066h, 083h, 07eh, 0e6h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 003h, 08bh, 046h, 0e6h, 0c1h ; 0x0990
        DB 0e0h, 002h, 050h                            ; 0x09a0
        CALL    FAR PTR @Op1_41b4$qnv                  ; 0x09a3 9a +st3 -> (1,0x41b4) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0e0h, 089h, 046h ; 0x09a8
        DB 0deh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00ch, 066h, 089h, 046h, 0dah, 0ebh, 00ch, 0c4h ; 0x09b0
        DB 05eh, 0dah, 066h, 026h, 08bh, 047h, 00ch, 066h, 089h, 046h, 0dah, 066h, 083h, 07eh, 0dah, 000h ; 0x09c0
        DB 074h, 00ah, 0c4h, 05eh, 0dah, 026h, 083h, 07fh, 010h, 001h, 074h, 0e3h, 066h, 083h, 07eh, 0dah ; 0x09d0
        DB 000h, 074h, 019h, 08dh, 046h, 0b0h, 016h, 050h, 08bh, 046h, 0dah, 005h, 01ah, 000h, 0ffh, 076h ; 0x09e0
        DB 0dch, 050h, 0b9h, 022h, 000h                ; 0x09f0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x09f5 9a +st3 -> (1,0x480f) EMITTED
        DB 0ebh, 055h, 0c7h, 046h, 0b0h, 000h          ; 0x09fa
        DB 000h, 0c7h, 046h, 0b2h, 000h, 000h, 0c7h, 046h, 0b4h, 000h, 000h, 0c7h, 046h, 0b6h, 0ffh, 0ffh ; 0x0a00
        DB 0c7h, 046h, 0b8h, 0ffh, 0ffh, 0c7h, 046h, 0bah, 0ffh, 0ffh, 0c7h, 046h, 0bch, 000h, 000h, 0c7h ; 0x0a10
        DB 046h, 0beh, 009h, 000h, 0c7h, 046h, 0c0h, 000h, 000h, 0c7h, 046h, 0c2h, 000h, 000h, 0c7h, 046h ; 0x0a20
        DB 0c4h, 000h, 000h, 0c7h, 046h, 0c6h, 000h, 000h, 0c7h, 046h, 0cch, 0ffh, 0ffh, 0c7h, 046h, 0d0h ; 0x0a30
        DB 001h, 000h, 0c7h, 046h, 0cah, 0ffh, 0ffh, 0c7h, 046h, 0ceh, 001h, 000h, 0c7h, 046h, 0c8h, 000h ; 0x0a40
        DB 000h, 066h, 0ffh, 076h, 0e6h, 0ffh, 076h, 0e0h, 0ffh, 076h, 0deh, 0ffh, 076h, 0e4h, 0ffh, 076h ; 0x0a50
        DB 0e2h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 08dh, 046h, 0b0h, 08ch, 0d2h, 0b9h, 022h, 000h ; 0x0a60
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x0a6f 9a +st3 -> (1,0x4831) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 03eh, 026h, 0ffh, 077h, 03ch ; 0x0a74
        CALL    FAR PTR @Op15_0a0e$qnv                 ; 0x0a7f 9a +st3 -> (15,0x0a0e) EMITTED
        DB 083h, 0c4h, 036h, 066h, 0c7h, 046h, 0d6h, 000h, 000h, 000h, 000h, 066h ; 0x0a84
        DB 0c7h, 046h, 0d2h, 000h, 000h, 000h, 000h, 066h, 083h, 07eh, 0e6h, 000h, 075h, 025h, 066h, 0c7h ; 0x0a90
        DB 046h, 0e6h, 001h, 000h, 000h, 000h, 08dh, 076h, 0b0h, 08ch, 0d0h, 0c4h, 07eh, 0e2h, 01eh, 08eh ; 0x0aa0
        DB 0d8h, 0fch, 0b9h, 011h, 000h, 0f3h, 0a5h, 01fh, 0c4h, 05eh, 0deh, 066h, 08bh, 046h, 0eeh, 066h ; 0x0ab0
        DB 026h, 089h, 007h, 066h, 0ffh, 076h, 0eeh, 016h, 08dh, 046h, 0d2h, 050h, 016h, 08dh, 046h, 0d6h ; 0x0ac0
        DB 050h, 0ffh, 076h, 0e0h, 0ffh, 076h, 0deh, 0ffh, 076h, 0e4h, 0ffh, 076h, 0e2h, 066h, 0ffh, 076h ; 0x0ad0
        DB 0e6h                                        ; 0x0ae0
        CALL    FAR PTR @Op7_0a34$qnv                  ; 0x0ae1 9a +st3 -> (7,0x0a34) EMITTED
        DB 083h, 0c4h, 018h, 089h, 056h, 0ech, 089h, 046h, 0eah, 0ffh ; 0x0ae6
        DB 076h, 0ech, 0ffh, 076h, 0eah, 066h, 0ffh, 076h, 0eeh, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0ffh ; 0x0af0
        DB 076h, 008h, 0ffh, 076h, 006h                ; 0x0b00
        CALL    FAR PTR @Op7_1e95$qnv                  ; 0x0b05 9a +st3 -> (7,0x1e95) EMITTED
        DB 083h, 0c4h, 010h, 0ffh, 076h, 0e4h          ; 0x0b0a
        DB 0ffh, 076h, 0e2h                            ; 0x0b10
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x0b13 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0e0h, 0ffh, 076h ; 0x0b18
        DB 0deh                                        ; 0x0b20
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x0b21 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h, 066h, 083h, 07eh, 0eah, 000h, 074h, 032h ; 0x0b26
        DB 016h, 08dh, 046h, 0f6h, 050h, 06ah, 001h, 066h, 0ffh, 076h, 0eeh, 0ffh, 076h, 0f4h, 0ffh, 076h ; 0x0b30
        DB 0f2h, 08bh, 046h, 0eah, 005h, 050h, 000h, 0ffh, 076h, 0ech, 050h, 0c4h, 05eh, 0eah, 066h, 026h ; 0x0b40
        DB 0ffh, 077h, 040h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 00eh, 0e8h, 003h, 0fdh, 083h, 0c4h, 01ah ; 0x0b50; e8 -> 0x0860 intra-cell
        DB 0ebh, 014h, 0c7h, 046h, 0f6h, 000h, 000h, 0c7h, 046h, 0f8h, 000h, 000h, 0c7h, 046h, 0fah, 000h ; 0x0b60
        DB 000h, 0c7h, 046h, 0fch, 000h, 000h, 0ebh, 020h, 016h, 08dh, 046h, 0f6h, 050h, 066h, 0ffh, 076h ; 0x0b70
        DB 00ah, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 08bh, 046h, 006h, 005h, 01ah, 000h, 0ffh, 076h, 008h ; 0x0b80
        DB 050h, 00eh, 0e8h, 08dh, 0fah, 083h, 0c4h, 010h, 066h, 083h, 07eh, 00eh, 000h, 074h, 02fh, 0c4h ; 0x0b90; e8 -> 0x0622 cross-cell
        DB 05eh, 00eh, 08bh, 046h, 0f6h, 026h, 089h, 007h, 0c4h, 05eh, 00eh, 08bh, 046h, 0f8h, 026h, 089h ; 0x0ba0
        DB 047h, 002h, 0c4h, 05eh, 00eh, 08bh, 046h, 0fah, 026h, 089h, 047h, 004h, 0c4h, 05eh, 00eh, 08bh ; 0x0bb0
        DB 046h, 0fch, 026h, 089h, 047h, 006h, 0c4h, 05eh, 00eh, 026h, 0c6h, 047h, 008h, 001h, 0c4h, 05eh ; 0x0bc0
        DB 01ch, 08bh, 046h, 0f6h, 026h, 001h, 007h, 0c4h, 05eh, 01ch, 026h, 08bh, 047h, 002h, 03bh, 046h ; 0x0bd0
        DB 0f8h, 07dh, 00ah, 0c4h, 05eh, 01ch, 08bh, 046h, 0f8h, 026h, 089h, 047h, 002h, 0c4h, 05eh, 01ch ; 0x0be0
        DB 026h, 08bh, 047h, 004h, 03bh, 046h, 0fah, 07dh, 00ah, 0c4h, 05eh, 01ch, 08bh, 046h, 0fah, 026h ; 0x0bf0
        DB 089h, 047h, 004h, 0c4h, 05eh, 01ch, 026h, 08bh, 047h, 006h, 03bh, 046h, 0fch, 07dh, 00ah, 0c4h ; 0x0c00
        DB 05eh, 01ch, 08bh, 046h, 0fch, 026h, 089h, 047h, 006h, 066h, 08bh, 046h, 00ah, 066h, 029h, 046h ; 0x0c10
        DB 016h, 066h, 083h, 07eh, 016h, 000h, 07fh, 002h, 0ebh, 04ah, 08bh, 046h, 00ah, 001h, 046h, 012h ; 0x0c20
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 006h, 0c4h, 05eh, 006h, 066h ; 0x0c30
        DB 026h, 08bh, 047h, 040h, 066h, 089h, 046h, 00ah, 066h, 08bh, 046h, 00ah, 066h, 03bh, 046h, 016h ; 0x0c40
        DB 07eh, 006h, 080h, 07eh, 01ah, 000h, 074h, 011h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h ; 0x0c50
        DB 050h, 089h, 046h, 010h, 089h, 056h, 00eh, 0ebh, 008h, 066h, 0c7h, 046h, 00eh, 000h, 000h, 000h ; 0x0c60
        DB 000h, 0e9h, 036h, 0fch, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0c70

SEG19C  ENDS
        END
