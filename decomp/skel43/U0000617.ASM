; U0000617.ASM - UNLOCK.EXE ord-28 cell [0x0000,0x0617) (1559 B of 4011; seg 28 gid 0x10d8, census band).
; NEAR TWIN (measured this session): fixup tables identical (176/176); data differs at 44 B in 15 clusters of the per-binary DGROUP-immediate class ([0x05eb,0x05ed) H=08 20 U=f4 18; [0x05f6,0x05f8); [0x06fc,0x06fe); [0x0707,0x0709); [0x097b,0x097d) H=0c 20 U=f8 18; [0x09cb,0x09cd) H=1c 34 U=04 2d; [0x0e68,0x0e6e) H=76 75 U=5e 6c; [0x0ec9,0x0ecb); [0x0ed3,0x0ed5); [0x0ede,0x0eec); [0x0efb,0x0efd); [0x0f1b,0x0f37); [0x0f4f,0x0f59); [0x0f61,0x0f63); [0x0f6e,0x0f70)) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 36 fns (1E-class) 3,708 B + 3 runs 303 B = 4,011 checksum-true (both binaries, identical span tables); 176 fixups by-tgt 1:51 11:2 14:2 19:1 1c:47 1d:4 26:2 IMP:66 b:1; by-stype st2 4 / st3 118 / st5 54; 65 far-call sites.; 66 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 8727ca7939dde3a6ace2f29ad6061e3e fixups 47 span 1559 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (landed); (38,*) real providers (landed); (11,*)(17,*)(20,*)(25,*)(29,*) neighbor providers (NEW EXT43 scaffold mints this round); IMP:66 -> @OpIMP umbrellas (landed, no IMPORT.LIB rows); zero self 9a far-calls (no fold sites); st2 (28,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG28C group in both EXE RSPs target-offset order (the PB3 pad shrinks to SEG29C..SEG37C; this chain slots before it); WORD SEGDEF at the 0x0000 start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w3, org run 20261024-0401, lane ExeW3. WIRED-READY (parked pending the CEO's boot).

        .286

FP      MACRO   s1,b1,b2,b3,b4,b5,b6
        DB      b1
        IFNB    <b2>
        DB      b2
        ENDIF
        IFNB    <b3>
        DB      b3
        ENDIF
        IFNB    <b4>
        DB      b4
        ENDIF
        IFNB    <b5>
        DB      b5
        ENDIF
        IFNB    <b6>
        DB      b6
        ENDIF
        ENDM

        PUBLIC  @Op28_0506$qnv, @Op28_04a8$qnv, @Op28_045d$qnv, @Op28_03ed$qnv, @Op28_03b8$qnv, @Op28_031e$qnv, @Op28_0219$qnv, @Op28_01c3$qnv, @Op28_015a$qnv, @Op28_011a$qnv, @Op28_00fa$qnv, @Op28_00d9$qnv
        PUBLIC  @Op28_0000$qnv
        PUBLIC  @Op28_0090$qnv

        EXTRN   @Op17_067c$qnv:FAR
        EXTRN   @Op1_11dd$qnv:FAR
        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op5_0000$qnv:FAR
        EXTRN   @Op6_0000$qnv:FAR

SEG28C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG28C

FN0000:
@Op28_0000$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000c 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 023h ; 0x0011
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x001a 9a +st3 -> (1,0x415e) EMITTED
        DB 083h                                        ; 0x001f
        DB 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 054h, 0c4h, 05eh, 006h, 026h ; 0x0020
        DB 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0e4h, 00dh, 0c4h, 05eh, 006h, 08bh, 046h, 00ah ; 0x0030; st2@0x0033 (28,0x0ddc) RAW/DEBT
        DB 026h, 089h, 047h, 01dh, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ch, 066h, 026h, 089h, 047h, 01fh ; 0x0040
        DB 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 004h, 00ch, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h ; 0x0050
        DB 026h, 0c7h, 047h, 008h, 001h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 00dh ; 0x0060
        DB 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 019h, 000h, 000h, 000h, 080h ; 0x0070
        DB 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x0080
FN0090:
@Op28_0090$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0090
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x009c 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h ; 0x00a1
        DB 074h, 022h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0e4h, 00dh ; 0x00b0; st2@0x00b9 (28,0x0ddc) RAW/DEBT
        DB 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x00c0
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x00cc 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x00d1
FN00d9:
@Op28_00d9$qnv:                         ; mint @ 0x00d9 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x00d9 (XL1628)
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x00e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00e5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h          ; 0x00ea
        DB 00ah, 066h, 026h, 089h, 047h, 00dh, 01fh, 05dh, 04dh, 0cbh ; 0x00f0
FN00fa:
@Op28_00fa$qnv:                         ; mint @ 0x00fa (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh    ; 0x00fa (XL1628)
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0100
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0106 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh                ; 0x010b
        DB 057h, 00fh, 026h, 08bh, 047h, 00dh, 01fh, 05dh, 04dh, 0cbh ; 0x0110
FN011a:
@Op28_011a$qnv:                         ; mint @ 0x011a (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh    ; 0x011a (XL1628)
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0120
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0126 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h, 00ah, 03dh, 003h                ; 0x012b
        DB 000h, 074h, 007h, 03dh, 004h, 000h, 074h, 010h, 0ebh, 01ch, 0c4h, 05eh, 006h, 066h, 08bh, 046h ; 0x0130
        DB 00ch, 066h, 026h, 089h, 047h, 004h, 0ebh, 00eh, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ch, 066h ; 0x0140
        DB 026h, 089h, 047h, 008h, 0ebh, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x0150
FN015a:
@Op28_015a$qnv:                         ; mint @ 0x015a (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh    ; 0x015a (XL1628)
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0160
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0166 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 05eh, 00ah, 083h, 0fbh                ; 0x016b
        DB 004h, 077h, 03eh, 003h, 0dbh, 02eh, 0ffh, 0a7h, 0b9h, 001h, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh ; 0x0170
        DB 04dh, 0cbh, 033h, 0d2h, 0b8h, 001h, 000h, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 01fh ; 0x0180
        DB 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 006h, 026h, 08bh, 047h, 004h, 01fh, 05dh ; 0x0190
        DB 04dh, 0cbh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 00ah, 026h, 08bh, 047h, 008h, 01fh, 05dh, 04dh ; 0x01a0
        DB 0cbh, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh, 07ah, 001h, 082h, 001h, 08bh, 001h, 093h ; 0x01b0
        DB 001h, 0a2h, 001h                            ; 0x01c0
FN01c3:
@Op28_01c3$qnv:                         ; mint @ 0x01c3 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x01c3 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x01cf 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 01fh, 000h, 074h, 036h, 066h ; 0x01d4
        DB 08bh, 046h, 010h, 066h, 03bh, 046h, 00ch, 074h, 02ch, 0ffh, 076h, 01eh, 0ffh, 076h, 01ch, 066h ; 0x01e0
        DB 0ffh, 076h, 018h, 066h, 0ffh, 076h, 014h, 066h, 0ffh, 076h, 010h, 066h, 0ffh, 076h, 00ch, 0ffh ; 0x01f0
        DB 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh ; 0x0200
        CALL    FAR PTR @Op17_067c$qnv                 ; 0x020d 9a +st3 -> (17,0x067c) EMITTED
        DB 083h, 0c4h, 01ah, 01fh, 05dh, 04dh, 0cbh    ; 0x0212
FN0219:
@Op28_0219$qnv:                         ; mint @ 0x0219 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0219 (XL1628)
        DB 01eh, 08eh, 0d8h, 0b8h, 008h, 000h          ; 0x0220
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0226 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 05eh, 010h, 083h, 0fbh                ; 0x022b
        DB 003h, 077h, 055h, 003h, 0dbh, 02eh, 0ffh, 0a7h, 016h, 003h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0230
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 040h, 083h, 0c4h, 004h, 089h, 056h, 0fch ; 0x0240
        DB 089h, 046h, 0fah, 0ebh, 033h, 016h, 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h, 0fah, 050h, 0ebh ; 0x0250
        DB 00ah, 016h, 08dh, 046h, 0fah, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0260
        DB 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 02ch, 083h, 0c4h, 00ch, 0ebh, 008h ; 0x0270
        DB 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 08bh, 05eh, 00eh, 083h, 0fbh, 004h, 077h, 056h ; 0x0280
        DB 003h, 0dbh, 02eh, 0ffh, 0a7h, 00ch, 003h, 066h, 0c7h, 046h, 00ah, 000h, 000h, 000h, 000h, 0ebh ; 0x0290
        DB 045h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x02a0
        DB 01fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 008h, 089h, 056h, 00ch, 089h, 046h, 00ah, 0ebh, 026h ; 0x02b0
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 00fh, 0afh, 046h, 00ah, 066h, 089h, 046h ; 0x02c0
        DB 00ah, 0ebh, 013h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 008h, 066h, 00fh, 0afh, 046h, 00ah ; 0x02d0
        DB 066h, 089h, 046h, 00ah, 0ebh, 000h, 066h, 08bh, 046h, 00ah, 066h, 001h, 046h, 0fah, 066h, 0ffh ; 0x02e0
        DB 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x02f0
        DB 05fh, 038h, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 097h, 002h, 0e6h, 002h ; 0x0300
        DB 0a1h, 002h, 0c0h, 002h, 0d3h, 002h, 03ah, 002h, 055h, 002h, 061h, 002h, 080h, 002h ; 0x0310
FN031e:
@Op28_031e$qnv:                         ; mint @ 0x031e (XL1628 provider round)
        DB 08ch, 0d0h    ; 0x031e (XL1628)
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0320
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x032b 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 00eh, 08bh, 07eh, 010h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh ; 0x0330
        DB 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 040h, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h ; 0x0340
        DB 0fah, 057h, 056h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h ; 0x0350
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 018h, 083h, 0c4h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0360
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 040h, 083h, 0c4h, 004h, 089h, 056h, 0f8h ; 0x0370
        DB 089h, 046h, 0f6h, 057h, 056h, 066h, 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 012h, 066h, 0ffh, 076h ; 0x0380
        DB 0f6h, 066h, 0ffh, 076h, 0fah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01dh, 0ffh, 076h, 008h, 0ffh ; 0x0390
        DB 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 014h, 083h, 0c4h, 01ah, 05fh ; 0x03a0
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x03b0
FN03b8:
@Op28_03b8$qnv:                         ; mint @ 0x03b8 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh    ; 0x03b8 (XL1628)
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x03c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x03c4 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h, 010h, 0ffh    ; 0x03c9
        DB 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h ; 0x03d0
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 01ch, 083h, 0c4h, 010h, 01fh, 05dh, 04dh, 0cbh ; 0x03e0
FN03ed:
@Op28_03ed$qnv:                         ; mint @ 0x03ed (XL1628 provider round)
        DB 08ch, 0d0h, 090h    ; 0x03ed (XL1628)
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x03f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x03fa 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h                                        ; 0x03ff
        DB 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 011h, 0c4h, 05eh, 006h, 066h, 08bh ; 0x0400
        DB 046h, 00eh, 066h, 026h, 089h, 047h, 015h, 016h, 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h, 0fah ; 0x0410
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x0420
        DB 048h, 083h, 0c4h, 00ch, 066h, 08bh, 046h, 0fah, 066h, 03bh, 046h, 00ah, 075h, 00ah, 066h, 08bh ; 0x0430
        DB 046h, 0f6h, 066h, 03bh, 046h, 00eh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 0c4h ; 0x0440
        DB 05eh, 006h, 026h, 088h, 047h, 00ch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0450
FN045d:
@Op28_045d$qnv:                         ; mint @ 0x045d (XL1628 provider round)
        DB 08ch, 0d0h, 090h    ; 0x045d (XL1628)
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0460
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0469 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh                                  ; 0x046e
        DB 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h ; 0x0470
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 044h, 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h ; 0x0480
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x0490
        DB 024h, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x04a0
FN04a8:
@Op28_04a8$qnv:                         ; mint @ 0x04a8 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh    ; 0x04a8 (XL1628)
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x04b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x04b4 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 00ch    ; 0x04b9
        DB 000h, 074h, 020h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 011h, 0c4h, 05eh, 00ah, 066h, 026h ; 0x04c0
        DB 089h, 007h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 015h, 0c4h, 05eh, 00eh, 066h, 026h, 089h ; 0x04d0
        DB 007h, 0ebh, 01fh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh ; 0x04e0
        DB 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 048h, 083h ; 0x04f0
        DB 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh          ; 0x0500
FN0506:
@Op28_0506$qnv:                         ; mint @ 0x0506 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h    ; 0x0506 (XL1628)
        DB 0b8h, 01ch, 000h                            ; 0x0510
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0513 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 00ch, 000h ; 0x0518
        DB 00fh, 084h, 0e6h, 000h, 016h, 08dh, 046h, 0f2h, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h ; 0x0520
        DB 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 02ch, 083h, 0c4h ; 0x0530
        DB 00ch, 016h, 08dh, 046h, 0eah, 050h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0540
        DB 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 048h, 083h, 0c4h, 00ch, 066h, 08bh ; 0x0550
        DB 046h, 00ah, 066h, 089h, 046h, 0fah    ; 0x0560 (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dbh, 046h, 0fah   ; 0x0566 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 05eh, 0e2h   ; 0x056a x87 hint (XL1628)
        FP      @Op6_0000$qnv  090h, 09bh, 066h, 08bh, 046h, 0f6h   ; 0x056e x87 hint (XL1628)
        DB 066h, 089h, 046h, 0fah    ; 0x0574 (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dbh, 046h, 0fah   ; 0x0578 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dch, 06eh, 0e2h   ; 0x057c x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 05eh, 0e2h   ; 0x0580 x87 hint (XL1628)
        FP      @Op6_0000$qnv  090h, 09bh, 066h, 08bh, 046h, 0eah   ; 0x0584 x87 hint (XL1628)
        DB 066h, 02bh, 046h, 0eeh, 066h, 089h    ; 0x058a (XL1628)
        DB 046h, 0fah    ; 0x0590 (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dbh, 046h, 0fah   ; 0x0592 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dch, 04eh, 0e2h   ; 0x0596 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 05eh, 0e2h   ; 0x059a x87 hint (XL1628)
        FP      @Op6_0000$qnv  090h, 09bh, 066h, 08bh, 046h, 0f2h   ; 0x059e x87 hint (XL1628)
        DB 066h, 02bh, 046h, 0f6h, 066h, 089h, 046h, 0fah    ; 0x05a4 (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dbh, 046h, 0fah   ; 0x05ac x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dch, 07eh, 0e2h   ; 0x05b0 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 05eh, 0e2h   ; 0x05b4 x87 hint (XL1628)
        FP      @Op6_0000$qnv  090h, 09bh, 066h, 08bh, 046h, 0eeh   ; 0x05b8 x87 hint (XL1628)
        DB 066h, 089h    ; 0x05be (XL1628)
        DB 046h, 0fah    ; 0x05c0 (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dbh, 046h, 0fah   ; 0x05c2 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dch, 046h, 0e2h   ; 0x05c6 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 05eh, 0e2h   ; 0x05ca x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 046h, 0e2h   ; 0x05ce x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0d9h, 0eeh   ; 0x05d2 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0deh, 0d9h   ; 0x05d5 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 07eh, 0fah   ; 0x05d8 x87 hint (XL1628)
        FP      @Op6_0000$qnv  090h, 09bh, 08bh, 046h, 0fah   ; 0x05dc x87 hint (XL1628)
        DB 09eh, 076h, 00bh    ; 0x05e1 (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 046h, 0e2h   ; 0x05e4 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0d8h, 026h, 0f4h, 018h   ; 0x05e8 x87 hint (XL1628)
        DB 0ebh, 009h    ; 0x05ed (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 046h, 0e2h   ; 0x05ef x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0d8h, 006h, 0f4h, 018h   ; 0x05f3 x87 hint (XL1628)
        CALL    FAR PTR @Op1_11dd$qnv                  ; 0x05f8 9a +st3 -> (1,0x11dd) EMITTED
        DB 066h, 0c1h, 0e0h                            ; 0x05fd
        DB 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 089h, 046h, 00ah, 08bh, 056h, 00ch, 08bh, 046h, 00ah ; 0x0600
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0610

; DEBT rows:
;   0x0033 st2 -> (28,0x0ddc)
;   0x00b9 st2 -> (28,0x0ddc)
;   0x0566 st5 -> IMPORT#2:0
;   0x056a st5 -> IMPORT#2:0
;   0x056e st5 -> IMPORT#3:0
;   0x0578 st5 -> IMPORT#2:0
;   0x057c st5 -> IMPORT#2:0
;   0x0580 st5 -> IMPORT#2:0
;   0x0584 st5 -> IMPORT#3:0
;   0x0592 st5 -> IMPORT#2:0
;   0x0596 st5 -> IMPORT#2:0
;   0x059a st5 -> IMPORT#2:0
;   0x059e st5 -> IMPORT#3:0
;   0x05ac st5 -> IMPORT#2:0
;   0x05b0 st5 -> IMPORT#2:0
;   0x05b4 st5 -> IMPORT#2:0
;   0x05b8 st5 -> IMPORT#3:0
;   0x05c2 st5 -> IMPORT#2:0
;   0x05c6 st5 -> IMPORT#2:0
;   0x05ca st5 -> IMPORT#2:0
;   0x05ce st5 -> IMPORT#2:0
;   0x05d2 st5 -> IMPORT#2:0
;   0x05d5 st5 -> IMPORT#2:0
;   0x05d8 st5 -> IMPORT#2:0
;   0x05dc st5 -> IMPORT#3:0
;   0x05e4 st5 -> IMPORT#2:0
;   0x05e8 st5 -> IMPORT#2:0
;   0x05ef st5 -> IMPORT#2:0
;   0x05f3 st5 -> IMPORT#2:0

SEG28C  ENDS
        END
