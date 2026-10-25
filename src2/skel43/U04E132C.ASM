; U04E132C.ASM - UNLOCK.EXE ord-19 cell [0x104e,0x132c) (734 B of 6795; seg 19 gid 0x1090, census band).
; NEAR TWIN (measured this session): fixup tables identical (79/79); data differs at TWO per-binary immediate sites ([0x089d,0x089f) H=28 13 U=1c 0c; [0x08c5,0x08c7) same pair) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 22 fns (1E-class) 4,130 B + 7 runs 2,665 B = 6,795 checksum-true (both binaries, identical span tables); 79 fixups by-tgt 1:46 15:6 19:6 20:9 40:2 7:10; by-stype st3 73 / st2 2 / st5 4; 71 far-call sites.
; zone md5 a09556402b4039ea6eab8b300ffbf6b2 fixups 5 span 734 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41b4 NEW EXT43 scaffold mint); (15*)(20*)(7*)(40*) neighbor providers (@Op20_* x6 NEW EXT43 scaffold mints); st2 (19,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG19C group in both EXE RSPs target-offset order (splits S43PB2H around the band); WORD SEGDEF at the 0x104e start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 004-exe-opens, org run 20261024-0109, lane ExeOpens. PARKED UNWIRED.

        .286

        EXTRN   @Op15_099e$qnv:FAR
        EXTRN   @Op15_09d6$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR

SEG19C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG19C

FN104e:
        DB 08ch, 0d0h                                  ; 0x104e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 092h, 000h ; 0x1050
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x105b 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 016h, 08dh, 046h, 0f6h, 050h, 06ah, 001h, 066h, 0ffh, 076h, 01eh, 0ffh, 076h, 01ch ; 0x1060
        DB 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 066h, 0ffh, 076h, 012h, 0ffh, 076h, 010h ; 0x1070
        DB 0ffh, 076h, 00eh, 00eh, 0e8h, 0d9h, 0f7h, 083h, 0c4h, 01ah, 066h, 083h, 07eh, 024h, 000h, 074h ; 0x1080; e8 -> 0x0860 cross-cell
        DB 015h, 08dh, 046h, 0a2h, 016h, 050h, 0ffh, 076h, 026h, 0ffh, 076h, 024h, 0b9h, 014h, 000h ; 0x1090
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x109f 9a +st3 -> (1,0x480f) EMITTED
        DB 0ebh, 047h, 080h, 07eh, 022h, 000h, 074h, 005h, 08bh, 046h, 0fch, 0ebh ; 0x10a4
        DB 003h, 08bh, 046h, 0f8h, 0c4h, 05eh, 00ah, 026h, 003h, 007h, 066h, 098h, 066h, 089h, 046h, 0aeh ; 0x10b0
        DB 066h, 00fh, 0bfh, 046h, 0fch, 066h, 08bh, 056h, 0aeh, 066h, 02bh, 0d0h, 066h, 089h, 056h, 0a6h ; 0x10c0
        DB 066h, 00fh, 0bfh, 046h, 0f8h, 066h, 08bh, 056h, 0aeh, 066h, 02bh, 0d0h, 066h, 089h, 056h, 0aah ; 0x10d0
        DB 066h, 00fh, 0bfh, 046h, 0fah, 066h, 003h, 046h, 0aeh, 066h, 089h, 046h, 0b2h, 0c4h, 05eh, 00eh ; 0x10e0
        DB 026h, 08bh, 047h, 02eh, 03dh, 0ffh, 0ffh, 074h, 038h, 00bh, 0c0h, 074h, 007h, 03dh, 001h, 000h ; 0x10f0
        DB 074h, 011h, 0ebh, 03fh, 0c4h, 05eh, 00ah, 066h, 026h, 00fh, 0bfh, 047h, 002h, 066h, 089h, 046h ; 0x1100
        DB 0a2h, 0ebh, 030h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 002h, 0c4h, 05eh, 00ah, 026h, 003h, 047h ; 0x1110
        DB 006h, 02bh, 046h, 0f6h, 099h, 02bh, 0c2h, 0d1h, 0f8h, 066h, 098h, 066h, 089h, 046h, 0a2h, 0ebh ; 0x1120
        DB 012h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 006h, 02bh, 046h, 0f6h, 066h, 098h, 066h, 089h, 046h ; 0x1130
        DB 0a2h, 0ebh, 000h, 0c4h, 05eh, 006h, 026h, 083h, 03fh, 001h, 00fh, 085h, 0c6h, 000h, 0c4h, 05eh ; 0x1140
        DB 006h, 066h, 026h, 00fh, 0bfh, 047h, 036h, 066h, 03bh, 046h, 0b2h, 07eh, 00fh, 0c4h, 05eh, 006h ; 0x1150
        DB 066h, 026h, 0c7h, 047h, 03ah, 0ffh, 0ffh, 0ffh, 0ffh, 0e9h, 0a5h, 000h, 0c4h, 05eh, 006h, 026h ; 0x1160
        DB 08bh, 047h, 036h, 0c4h, 05eh, 00ah, 026h, 03bh, 007h, 07ch, 00fh, 0c4h, 05eh, 006h, 066h, 026h ; 0x1170
        DB 00fh, 0bfh, 047h, 038h, 066h, 03bh, 046h, 0a2h, 07dh, 016h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h ; 0x1180
        DB 047h, 03ah, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 03eh, 000h, 0ebh, 071h ; 0x1190
        DB 066h, 083h, 07eh, 01eh, 000h, 07eh, 017h, 08bh, 05eh, 01eh, 08eh, 046h, 01ch, 003h, 05eh, 01ah ; 0x11a0
        DB 026h, 08ah, 047h, 0ffh, 098h, 03dh, 00dh, 000h, 075h, 004h, 066h, 0ffh, 04eh, 01eh, 0c4h, 05eh ; 0x11b0
        DB 006h, 026h, 08bh, 047h, 038h, 02bh, 046h, 0a2h, 050h, 066h, 0ffh, 076h, 01eh, 0ffh, 076h, 01ch ; 0x11c0
        DB 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 066h, 0ffh, 076h, 012h, 0ffh, 076h, 010h ; 0x11d0
        DB 0ffh, 076h, 00eh, 00eh, 0e8h, 0c2h, 0fch, 083h, 0c4h, 016h, 0c4h, 05eh, 006h, 026h, 089h, 057h ; 0x11e0; e8 -> 0x0ea9 cross-cell
        DB 03ch, 026h, 089h, 047h, 03ah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 03ah, 066h, 03bh, 046h ; 0x11f0
        DB 01eh, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 0c4h, 05eh, 006h, 026h, 088h, 047h ; 0x1200
        DB 03eh, 0e9h, 01dh, 006h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 002h, 066h, 089h, 046h, 0eah ; 0x1210
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 006h, 066h, 089h, 046h, 0e6h, 08bh, 046h, 006h, 005h ; 0x1220
        DB 00eh, 000h, 0ffh, 076h, 008h, 050h, 00eh, 0e8h, 0e1h, 0fdh, 083h, 0c4h, 004h, 0c4h, 05eh, 006h ; 0x1230; e8 -> 0x101b cross-cell
        DB 026h, 083h, 03fh, 000h, 075h, 01ch, 066h, 083h, 07eh, 0eah, 000h, 075h, 015h, 08dh, 076h, 0a2h ; 0x1240
        DB 08ch, 0d0h, 0c4h, 07eh, 006h, 083h, 0c7h, 00eh, 01eh, 08eh, 0d8h, 0fch, 0b9h, 00ah, 000h, 0f3h ; 0x1250
        DB 0a5h, 01fh, 0c4h, 05eh, 006h, 026h, 083h, 03fh, 000h, 075h, 01fh, 066h, 083h, 07eh, 0e6h, 000h ; 0x1260
        DB 075h, 018h, 08dh, 076h, 0a2h, 08ch, 0d0h, 0c4h, 07eh, 006h, 083h, 0c7h, 022h, 01eh, 08eh, 0d8h ; 0x1270
        DB 0fch, 0b9h, 00ah, 000h, 0f3h, 0a5h, 01fh, 0e9h, 0a7h, 005h, 066h, 083h, 07eh, 012h, 0ffh, 074h ; 0x1280
        DB 00ah, 066h, 08bh, 046h, 012h, 066h, 03bh, 046h, 01eh, 07eh, 008h, 066h, 08bh, 046h, 01eh, 066h ; 0x1290
        DB 089h, 046h, 012h, 0c4h, 05eh, 00eh, 026h, 083h, 07fh, 010h, 001h, 00fh, 085h, 084h, 003h, 08dh ; 0x12a0
        DB 046h, 0ceh, 016h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0b9h, 008h, 000h ; 0x12b0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x12bd 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 047h, 044h, 066h, 089h, 046h, 0deh, 0c4h, 05eh ; 0x12c2
        DB 00eh, 066h, 026h, 08bh, 047h, 048h, 066h, 089h, 046h, 0dah, 0c4h, 05eh, 00eh, 066h, 026h, 08bh ; 0x12d0
        DB 047h, 04ch, 066h, 089h, 046h, 0d6h, 066h, 083h, 07eh, 0deh, 000h, 074h, 00bh, 0c4h, 05eh, 0deh ; 0x12e0
        DB 026h, 080h, 03fh, 000h, 00fh, 085h, 011h, 002h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 03eh, 026h ; 0x12f0
        DB 0ffh, 077h, 03ch                            ; 0x1300
        CALL    FAR PTR @Op15_09d6$qnv                 ; 0x1303 9a +st3 -> (15,0x09d6) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0dch, 089h, 046h ; 0x1308
        DB 0dah, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 03eh, 026h, 0ffh, 077h, 03ch ; 0x1310
        CALL    FAR PTR @Op15_099e$qnv                 ; 0x131c 9a +st3 -> (15,0x099e) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0cch, 089h, 046h, 0cah, 08bh, 046h ; 0x1321

SEG19C  ENDS
        END
