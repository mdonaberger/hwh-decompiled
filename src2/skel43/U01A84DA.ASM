; U01A84DA.ASM - UNLOCK.EXE ord-19 cell [0x01a8,0x04da) (818 B of 6795; seg 19 gid 0x1090, census band).
; NEAR TWIN (measured this session): fixup tables identical (79/79); data differs at TWO per-binary immediate sites ([0x089d,0x089f) H=28 13 U=1c 0c; [0x08c5,0x08c7) same pair) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 22 fns (1E-class) 4,130 B + 7 runs 2,665 B = 6,795 checksum-true (both binaries, identical span tables); 79 fixups by-tgt 1:46 15:6 19:6 20:9 40:2 7:10; by-stype st3 73 / st2 2 / st5 4; 71 far-call sites.
; zone md5 3afd6832daed8a4d7a13e1a2820d7832 fixups 2 span 818 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41b4 NEW EXT43 scaffold mint); (15*)(20*)(7*)(40*) neighbor providers (@Op20_* x6 NEW EXT43 scaffold mints); st2 (19,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG19C group in both EXE RSPs target-offset order (splits S43PB2H around the band); WORD SEGDEF at the 0x01a8 start; mints 2.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 004-exe-opens, org run 20261024-0109, lane ExeOpens. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR

        PUBLIC  @Op19_01a8$qnv
        PUBLIC  @Op19_02ed$qnv

SEG19C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG19C

FN01a8:
@Op19_01a8$qnv:                          ; = FN01A8 (the SEG19C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x01a8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x01b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x01b4 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 007h, 0ffh    ; 0x01b9
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x01c0
        DB 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 006h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x01d0
        DB 0c7h, 047h, 008h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 00ah, 0ffh, 0ffh, 0c4h, 05eh ; 0x01e0
        DB 006h, 026h, 0c7h, 047h, 00ch, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 00eh, 0ffh, 0ffh ; 0x01f0
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 010h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 012h ; 0x0200
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 014h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x0210
        DB 047h, 016h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ch, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x0220
        DB 026h, 0c7h, 047h, 020h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 0ffh, 0ffh, 0c4h ; 0x0230
        DB 05eh, 006h, 026h, 0c7h, 047h, 01eh, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 018h, 0ffh ; 0x0240
        DB 0ffh, 0c4h, 05eh, 00ah, 026h, 0c7h, 007h, 000h, 000h, 0c4h, 05eh, 00ah, 026h, 0c7h, 047h, 002h ; 0x0250
        DB 000h, 000h, 0c4h, 05eh, 00ah, 026h, 0c7h, 047h, 004h, 000h, 000h, 0c4h, 05eh, 00ah, 026h, 0c7h ; 0x0260
        DB 047h, 006h, 000h, 000h, 0c4h, 05eh, 00ah, 026h, 0c7h, 047h, 008h, 000h, 000h, 0c4h, 05eh, 00ah ; 0x0270
        DB 026h, 0c7h, 047h, 00ah, 000h, 000h, 0c4h, 05eh, 00ah, 026h, 0c7h, 047h, 00ch, 000h, 000h, 0c4h ; 0x0280
        DB 05eh, 00ah, 026h, 0c7h, 047h, 00eh, 000h, 000h, 0c4h, 05eh, 00ah, 026h, 0c7h, 047h, 010h, 000h ; 0x0290
        DB 000h, 0c4h, 05eh, 00ah, 026h, 0c7h, 047h, 012h, 000h, 000h, 0c4h, 05eh, 00ah, 026h, 0c7h, 047h ; 0x02a0
        DB 014h, 000h, 000h, 0c4h, 05eh, 00ah, 026h, 0c7h, 047h, 016h, 000h, 000h, 0c4h, 05eh, 00ah, 026h ; 0x02b0
        DB 0c7h, 047h, 01ch, 000h, 000h, 0c4h, 05eh, 00ah, 026h, 0c7h, 047h, 020h, 000h, 000h, 0c4h, 05eh ; 0x02c0
        DB 00ah, 026h, 0c7h, 047h, 01ah, 000h, 000h, 0c4h, 05eh, 00ah, 026h, 0c7h, 047h, 01eh, 000h, 000h ; 0x02d0
        DB 0c4h, 05eh, 00ah, 026h, 0c7h, 047h, 018h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x02e0
FN02ed:
@Op19_02ed$qnv:                          ; = FN02ED (the SEG19C wiring public)
        DB 08ch, 0d0h, 090h                            ; 0x02ed
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x02f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x02f9 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh                                  ; 0x02fe
        DB 00eh, 026h, 08bh, 007h, 0c4h, 05eh, 006h, 026h, 021h, 007h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h ; 0x0300
        DB 002h, 0c4h, 05eh, 006h, 026h, 021h, 047h, 002h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 004h, 0c4h ; 0x0310
        DB 05eh, 006h, 026h, 021h, 047h, 004h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 006h ; 0x0320
        DB 026h, 021h, 047h, 006h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 006h, 026h, 021h ; 0x0330
        DB 047h, 008h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 00ah, 0c4h, 05eh, 006h, 026h, 021h, 047h, 00ah ; 0x0340
        DB 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h, 026h, 021h, 047h, 00ch, 0c4h, 05eh ; 0x0350
        DB 00eh, 026h, 08bh, 047h, 00eh, 0c4h, 05eh, 006h, 026h, 021h, 047h, 00eh, 0c4h, 05eh, 00eh, 026h ; 0x0360
        DB 08bh, 047h, 010h, 0c4h, 05eh, 006h, 026h, 021h, 047h, 010h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h ; 0x0370
        DB 012h, 0c4h, 05eh, 006h, 026h, 021h, 047h, 012h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 014h, 0c4h ; 0x0380
        DB 05eh, 006h, 026h, 021h, 047h, 014h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 016h, 0c4h, 05eh, 006h ; 0x0390
        DB 026h, 021h, 047h, 016h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 01ch, 0c4h, 05eh, 006h, 026h, 021h ; 0x03a0
        DB 047h, 01ch, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 020h, 0c4h, 05eh, 006h, 026h, 021h, 047h, 020h ; 0x03b0
        DB 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 01ah, 0c4h, 05eh, 006h, 026h, 021h, 047h, 01ah, 0c4h, 05eh ; 0x03c0
        DB 00eh, 026h, 08bh, 047h, 01eh, 0c4h, 05eh, 006h, 026h, 021h, 047h, 01eh, 0c4h, 05eh, 00eh, 026h ; 0x03d0
        DB 08bh, 047h, 018h, 0c4h, 05eh, 006h, 026h, 021h, 047h, 018h, 0c4h, 05eh, 00eh, 026h, 08bh, 007h ; 0x03e0
        DB 0c4h, 05eh, 00ah, 026h, 009h, 007h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 002h, 0c4h, 05eh, 00ah ; 0x03f0
        DB 026h, 009h, 047h, 002h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00ah, 026h, 009h ; 0x0400
        DB 047h, 004h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 00ah, 026h, 009h, 047h, 006h ; 0x0410
        DB 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 00ah, 026h, 009h, 047h, 008h, 0c4h, 05eh ; 0x0420
        DB 00eh, 026h, 08bh, 047h, 00ah, 0c4h, 05eh, 00ah, 026h, 009h, 047h, 00ah, 0c4h, 05eh, 00eh, 026h ; 0x0430
        DB 08bh, 047h, 00ch, 0c4h, 05eh, 00ah, 026h, 009h, 047h, 00ch, 0c4h, 05eh, 00eh, 026h, 08bh, 047h ; 0x0440
        DB 00eh, 0c4h, 05eh, 00ah, 026h, 009h, 047h, 00eh, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 010h, 0c4h ; 0x0450
        DB 05eh, 00ah, 026h, 009h, 047h, 010h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 012h, 0c4h, 05eh, 00ah ; 0x0460
        DB 026h, 009h, 047h, 012h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 014h, 0c4h, 05eh, 00ah, 026h, 009h ; 0x0470
        DB 047h, 014h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 016h, 0c4h, 05eh, 00ah, 026h, 009h, 047h, 016h ; 0x0480
        DB 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 01ch, 0c4h, 05eh, 00ah, 026h, 009h, 047h, 01ch, 0c4h, 05eh ; 0x0490
        DB 00eh, 026h, 08bh, 047h, 020h, 0c4h, 05eh, 00ah, 026h, 009h, 047h, 020h, 0c4h, 05eh, 00eh, 026h ; 0x04a0
        DB 08bh, 047h, 01ah, 0c4h, 05eh, 00ah, 026h, 009h, 047h, 01ah, 0c4h, 05eh, 00eh, 026h, 08bh, 047h ; 0x04b0
        DB 01eh, 0c4h, 05eh, 00ah, 026h, 009h, 047h, 01eh, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 018h, 0c4h ; 0x04c0
        DB 05eh, 00ah, 026h, 009h, 047h, 018h, 01fh, 05dh, 04dh, 0cbh ; 0x04d0

SEG19C  ENDS
        END
