; U00001A8.ASM - UNLOCK.EXE ord-19 cell [0x0000,0x01a8) (424 B of 6795; seg 19 gid 0x1090, census band).
; NEAR TWIN (measured this session): fixup tables identical (79/79); data differs at TWO per-binary immediate sites ([0x089d,0x089f) H=28 13 U=1c 0c; [0x08c5,0x08c7) same pair) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 22 fns (1E-class) 4,130 B + 7 runs 2,665 B = 6,795 checksum-true (both binaries, identical span tables); 79 fixups by-tgt 1:46 15:6 19:6 20:9 40:2 7:10; by-stype st3 73 / st2 2 / st5 4; 71 far-call sites.
; zone md5 78e788144a6b757be679553295d5f730 fixups 9 span 424 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41b4 NEW EXT43 scaffold mint); (15*)(20*)(7*)(40*) neighbor providers (@Op20_* x6 NEW EXT43 scaffold mints); st2 (19,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG19C group in both EXE RSPs target-offset order (splits S43PB2H around the band); WORD SEGDEF at the 0x0000 start; mints 3.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 004-exe-opens, org run 20261024-0109, lane ExeOpens. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op20_0f54$qnv:FAR
        EXTRN   @Op20_0f74$qnv:FAR

        PUBLIC  @Op19_0000$qnv
        PUBLIC  @Op19_003a$qnv
        PUBLIC  @Op19_006b$qnv

SEG19C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG19C

FN0000:
@Op19_0000$qnv:                          ; = FN0000 (the SEG19C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000c 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h, 006h, 040h, 0ffh, 076h, 008h, 050h ; 0x0011
        CALL    FAR PTR @Op20_0f54$qnv                 ; 0x0019 9a +st3 -> (20,0x0f54) EMITTED
        DB 083h, 0c4h                                  ; 0x001e
        DB 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 007h, 001h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0020
        CALL    FAR PTR @Op20_0f74$qnv                 ; 0x002e 9a +st3 -> (20,0x0f74) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x0033
FN003a:
@Op19_003a$qnv:                          ; = FN003A (the SEG19C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x003a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0040
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0046 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h                ; 0x004b
        DB 03fh, 000h, 074h, 013h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 003h, 026h, 0ffh, 077h, 001h ; 0x0050
        CALL    FAR PTR @Op20_0f74$qnv                 ; 0x005f 9a +st3 -> (20,0x0f74) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x0064
FN006b:
@Op19_006b$qnv:                          ; = FN006B (the SEG19C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x006b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0070
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0077 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 056h, 00eh, 0f6h                      ; 0x007c
        DB 0c2h, 001h, 074h, 014h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0080
        DB 0b9h, 006h, 000h                            ; 0x0090
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0093 9a +st3 -> (1,0x480f) EMITTED
        DB 0f6h, 0c2h, 002h, 074h, 01ch, 08bh, 046h, 006h ; 0x0098
        DB 005h, 006h, 000h, 0ffh, 076h, 008h, 050h, 08bh, 046h, 00ah, 005h, 006h, 000h, 0ffh, 076h, 00ch ; 0x00a0
        DB 050h, 0b9h, 006h, 000h                      ; 0x00b0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x00b4 9a +st3 -> (1,0x480f) EMITTED
        DB 0f6h, 0c2h, 004h, 074h, 00eh, 0c4h, 05eh    ; 0x00b9
        DB 00ah, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h, 026h, 089h, 047h, 00ch, 0f6h, 0c2h, 008h, 074h ; 0x00c0
        DB 00eh, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 00eh, 0c4h, 05eh, 006h, 026h, 089h, 047h, 00eh, 0f6h ; 0x00d0
        DB 0c2h, 010h, 074h, 00eh, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 010h, 0c4h, 05eh, 006h, 026h, 089h ; 0x00e0
        DB 047h, 010h, 0f6h, 0c2h, 020h, 074h, 00eh, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 012h, 0c4h, 05eh ; 0x00f0
        DB 006h, 026h, 089h, 047h, 012h, 0f6h, 0c2h, 040h, 074h, 00eh, 0c4h, 05eh, 00ah, 026h, 08bh, 047h ; 0x0100
        DB 014h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 014h, 0f6h, 0c2h, 080h, 074h, 00eh, 0c4h, 05eh, 00ah ; 0x0110
        DB 026h, 08bh, 047h, 016h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 016h, 0f6h, 0c6h, 010h, 074h, 01ch ; 0x0120
        DB 08bh, 046h, 006h, 005h, 01ah, 000h, 0ffh, 076h, 008h, 050h, 08bh, 046h, 00ah, 005h, 01ah, 000h ; 0x0130
        DB 0ffh, 076h, 00ch, 050h, 0b9h, 008h, 000h    ; 0x0140
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0147 9a +st3 -> (1,0x480f) EMITTED
        DB 0f6h, 0c6h, 001h, 074h                      ; 0x014c
        DB 011h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 018h, 00dh, 000h, 0ffh, 0c4h, 05eh, 006h, 026h, 021h ; 0x0150
        DB 047h, 018h, 0f6h, 0c6h, 002h, 074h, 011h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 018h, 025h, 0ffh ; 0x0160
        DB 000h, 0c4h, 05eh, 006h, 026h, 009h, 047h, 018h, 0f6h, 0c6h, 004h, 074h, 011h, 0c4h, 05eh, 00ah ; 0x0170
        DB 026h, 08bh, 047h, 018h, 00dh, 0ffh, 080h, 0c4h, 05eh, 006h, 026h, 021h, 047h, 018h, 0f6h, 0c6h ; 0x0180
        DB 008h, 074h, 011h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 018h, 025h, 000h, 07fh, 0c4h, 05eh, 006h ; 0x0190
        DB 026h, 009h, 047h, 018h, 01fh, 05dh, 04dh, 0cbh ; 0x01a0

SEG19C  ENDS
        END
