; U000057C.ASM - UNLOCK.EXE ord-10 cell [0x0000,0x057c) (1404 B of 7836; seg 10 gid 0x1048, census band).
; NEAR TWIN (measured this session): fixup tables identical (185/185); data differs at EIGHT per-binary immediate sites (16 B in 8 clusters of 2 B: [0x1535,0x1537) H=32 12 U=26 0b; [0x157a,0x157c) same pair; [0x1dcf,0x1dd1) H=1c 34 U=04 2d; [0x1dd3,0x1dd5) H=38 12 U=2c 0b; [0x1dea,0x1dec) same pair; [0x1dee,0x1df0) H=45 12 U=39 0b; [0x1e40,0x1e42) H=36 12 U=2a 0b; [0x1e65,0x1e67) same pair) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 64 fns (1E-class) 7,017 B + 17 runs 819 B = 7,836 checksum-true (both binaries, identical span tables); 185 fixups by-tgt 1:70 12:1 14:6 24:1 25:19 28:5 8:5 9:6 IMP:8 a:64; by-stype st2 7 / st3 170 / st5 8; 118 far-call sites.; 8 of the st5/st3 rows are IMPORT-band imm/call sites (@OpIMP_0003 umbrella; parked RAW where not 9a)
; zone md5 6d58bd0df6d77b743355ce0f1a349bae fixups 37 span 1404 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41b4 class, landed); (18,12f7)(20,0e39)(20,10bd)(20,19ce)(20,1e01)(37,0269)(37,0284)(37,147c)(8,0352)(8,0b95)(8,0c2a)(8,0d9a) neighbor providers (NEW EXT43 scaffold mints); (9,*)(40,*)(36,0de0)(37,0ddd)(37,103c) real providers (landed); IMP:8 -> @OpIMP_0003 umbrella (landed, no IMPORT.LIB rows); st2 (10,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG10C group in both EXE RSPs target-offset order (the S43PA4 split: SEG11C..SEG13C cushions S43PA4A slot between the SEG10C/SEG14C bands); WORD SEGDEF at the 0x0000 start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w2, org run 20261024-0252, lane ExeW2. PARKED UNWIRED.

        .286

        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op8_0352$qnv:FAR
        EXTRN   @Op9_0000$qnv:FAR
        EXTRN   @Op9_00a8$qnv:FAR
        EXTRN   @Op9_0228$qnv:FAR
        EXTRN   @Op9_024a$qnv:FAR
        EXTRN   @Op10_13f6$qnv:FAR
        EXTRN   @Op10_140b$qnv:FAR
        EXTRN   @Op10_1420$qnv:FAR

        PUBLIC  @Op10_0000$qnv
        PUBLIC  @Op10_0079$qnv
        PUBLIC  @Op10_009a$qnv
        PUBLIC  @Op10_00b9$qnv
        PUBLIC  @Op10_012d$qnv
        PUBLIC  @Op10_0149$qnv
        PUBLIC  @Op10_0168$qnv
        PUBLIC  @Op10_0176$qnv
        PUBLIC  @Op10_018c$qnv
        PUBLIC  @Op10_026e$qnv
        PUBLIC  @Op10_035f$qnv
        PUBLIC  @Op10_036d$qnv
        PUBLIC  @Op10_0383$qnv
        PUBLIC  @Op10_0459$qnv
        PUBLIC  @Op10_0467$qnv
        PUBLIC  @Op10_047d$qnv
SEG10C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG10C

FN0000:
@Op10_0000$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000c 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 013h ; 0x0011
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x001a 9a +st3 -> (1,0x415e) EMITTED
        DB 083h                                        ; 0x001f
        DB 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 043h, 0c4h, 05eh, 006h ; 0x0020
        MOV     WORD PTR ES:[BX+2], SEG @Op10_1420$qnv   ; 0x0033 +st2a1 -> (10,0x1420) EMITTED
        DB 026h, 0c7h, 007h, 028h, 014h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h ; 0x0035
        DB 047h, 004h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 008h, 000h, 000h ; 0x0040
        DB 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 00ch, 000h, 000h, 000h, 000h, 0c4h, 05eh ; 0x0050
        DB 006h, 026h, 0c6h, 047h, 010h, 001h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 011h, 000h, 000h, 08bh ; 0x0060
        DB 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x0070
FN0079:
@Op10_0079$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0079
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0080
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0085 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h          ; 0x008a
        DB 00ah, 066h, 026h, 089h, 047h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x0090
FN009a:
@Op10_009a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x009a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x00a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00a6 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 08ah, 046h                ; 0x00ab
        DB 00ah, 026h, 088h, 047h, 010h, 01fh, 05dh, 04dh, 0cbh ; 0x00b0
FN00b9:
@Op10_00b9$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x00b9
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x00c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00c6 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h                ; 0x00cb
        DB 083h, 07fh, 008h, 000h, 074h, 02dh, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h ; 0x00d0
        DB 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x00e0
        DB 008h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 04ch, 083h, 0c4h, 00ah, 089h, 056h, 0fch, 089h, 046h ; 0x00f0
        DB 0fah, 0ebh, 008h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 066h, 083h, 07eh, 0fah, 000h ; 0x0100
        DB 074h, 004h, 033h, 0c0h, 0ebh, 003h, 0b8h, 03fh, 0ffh, 0c4h, 05eh, 006h, 026h, 089h, 047h, 011h ; 0x0110
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0120
FN012d:
@Op10_012d$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x012d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0130
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0139 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh                                  ; 0x013e
        DB 006h, 026h, 08bh, 047h, 011h, 01fh, 05dh, 04dh, 0cbh ; 0x0140
FN0149:
@Op10_0149$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0149
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0150
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0155 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 08bh, 046h, 00ah          ; 0x015a
        DB 026h, 089h, 047h, 011h, 01fh, 05dh, 04dh, 0cbh ; 0x0160
@Op10_0168$qnv LABEL BYTE                        ; = 0x0168 (XL0715 mint)
        DD      FAR PTR @Op10_13f6$qnv                  ; 0x0168 +st3 -> (10,0x13f6) EMITTED
        DB 087h, 020h, 0fah, 0ffh ; 0x016c
        DB 000h, 000h, 000h, 000h, 000h, 000h ; 0x0170
@Op10_0176$qnv LABEL BYTE                        ; = 0x0176 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h ; 0x0176
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0180; st5@0x018a (10,0x0168) RAW/DEBT
FN018c:
@Op10_018c$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x018c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h ; 0x0190
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0199 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x019e
        DB      0ffh, 0ffh              ; 0x019f +st2 -> (10,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op10_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x01a1
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x01a4 9a +st3 -> (40,0x0000) EMITTED
        DB 068h, 018h, 001h                            ; 0x01a9
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x01ac 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 021h, 0c7h, 046h ; 0x01b1
        DB 0e8h, 00eh, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x01c0; e8 -> 0x01d1 intra-cell
        CALL    FAR PTR @Op9_0000$qnv                  ; 0x01c9 9a +st3 -> (9,0x0000) EMITTED
        DB 083h, 0c4h                                  ; 0x01ce
        DB 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 004h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh ; 0x01d0; e8 -> 0x01e3 intra-cell
        DB 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0dah, 089h, 046h, 0d8h, 066h, 083h, 07eh, 0d8h, 000h ; 0x01e0
        DB 074h, 06eh, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h ; 0x01f0
        CALL    FAR PTR @Op9_00a8$qnv                  ; 0x01f8 9a +st3 -> (9,0x00a8) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x01fd
        DB 0c4h, 05eh, 00ah, 066h, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 00ah, 026h, 0ffh, 037h, 08bh, 046h ; 0x0200
        DB 00ah, 005h, 006h, 000h, 0ffh, 076h, 00ch, 050h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0c4h, 05eh ; 0x0210
        DB 0d8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 014h, 083h, 0c4h, 00eh, 066h, 0ffh, 076h, 012h, 066h ; 0x0220
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0c4h, 05eh, 0d8h, 026h, 0c4h, 01fh, 026h ; 0x0230
        DB 0ffh, 05fh, 008h, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 089h, 047h, 011h, 0ffh, 076h, 0dah ; 0x0240
        DB 0ffh, 076h, 0d8h, 0c4h, 05eh, 0d8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h ; 0x0250
        DB 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0260
FN026e:
@Op10_026e$qnv:
        DB 08ch, 0d0h                                  ; 0x026e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0270
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x027a 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h                                        ; 0x027f
        DB 083h, 07eh, 00ah, 000h, 00fh, 084h, 0c7h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0280
        CALL    FAR PTR @Op9_00a8$qnv                  ; 0x028e 9a +st3 -> (9,0x00a8) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00eh, 026h, 0ffh, 077h ; 0x0293
        DB 00ch, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah    ; 0x02a0
        CALL    FAR PTR @Op9_0228$qnv                  ; 0x02a7 9a +st3 -> (9,0x0228) EMITTED
        DB 083h, 0c4h, 008h, 08bh                      ; 0x02ac
        DB 046h, 006h, 005h, 010h, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x02b0
        CALL    FAR PTR @Op9_024a$qnv                  ; 0x02bf 9a +st3 -> (9,0x024a) EMITTED
        DB 083h, 0c4h, 008h, 066h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h ; 0x02c4
        DB 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh ; 0x02d0
        DB 026h, 0ffh, 05fh, 014h, 083h, 0c4h, 00eh, 08ah, 046h, 01ah, 050h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x02e0
        DB 00ah, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 00ch, 083h, 0c4h, 006h, 0c4h, 05eh ; 0x02f0
        DB 006h, 026h, 089h, 047h, 011h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 011h, 000h, 075h, 02bh, 0c4h ; 0x0300
        DB 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h ; 0x0310
        DB 089h, 047h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h ; 0x0320
        DB 0ffh, 05fh, 048h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0330
        DB 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 0ebh, 009h, 0c4h ; 0x0340
        DB 05eh, 006h, 026h, 0c7h, 047h, 011h, 094h, 0ffh, 0b8h, 0ffh, 0ffh, 01fh, 05dh, 04dh, 0cbh ; 0x0350
@Op10_035f$qnv LABEL BYTE                        ; = 0x035f (XL0715 mint)
        DD      FAR PTR @Op10_13f6$qnv                  ; 0x035f +st3 -> (10,0x13f6) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0363
@Op10_036d$qnv LABEL BYTE                        ; = 0x036d (XL0715 mint)
        DB 000h, 000h, 000h ; 0x036d
        DB 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h ; 0x0370
        DB 000h, 0ffh, 0ffh                            ; 0x0380; st5@0x0381 (10,0x035f) RAW/DEBT
FN0383:
@Op10_0383$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02ah, 000h ; 0x0383
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0390 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0b8h ; 0x0395
        DB      0ffh, 0ffh              ; 0x0397 +st2 -> (10,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op10_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x0399
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x039c 9a +st3 -> (40,0x0000) EMITTED
        DB 068h, 018h, 001h                            ; 0x03a1
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x03a4 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h    ; 0x03a9
        DB 046h, 0fah, 00bh, 0c2h, 074h, 021h, 0c7h, 046h, 0e8h, 00eh, 000h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x03b0; e8 -> 0x03c9 intra-cell
        DB 0fah                                        ; 0x03c0
        CALL    FAR PTR @Op9_0000$qnv                  ; 0x03c1 9a +st3 -> (9,0x0000) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 004h ; 0x03c6
        DB 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0dah ; 0x03d0; e8 -> 0x03db intra-cell
        DB 089h, 046h, 0d8h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0d4h, 08ah ; 0x03e0
        DB 046h, 00eh, 098h, 050h, 06ah, 000h, 0c4h, 05eh, 00ah, 066h, 026h, 0ffh, 077h, 002h, 0c4h, 05eh ; 0x03f0
        DB 00ah, 026h, 0ffh, 037h, 08bh, 046h, 00ah, 005h, 006h, 000h, 0ffh, 076h, 00ch, 050h, 0ffh, 076h ; 0x0400
        DB 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh ; 0x0410
        DB 026h, 0ffh, 05fh, 018h, 083h, 0c4h, 016h, 08bh, 0f0h, 083h, 0feh, 0ffh, 074h, 019h, 0ffh, 076h ; 0x0420
        DB 0d6h, 0ffh, 076h, 0d4h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0c4h, 05eh, 0d8h, 026h, 0c4h, 01fh ; 0x0430
        DB 026h, 0ffh, 05fh, 050h, 083h, 0c4h, 008h, 08bh, 0c6h, 08bh, 056h, 0dch, 036h, 089h, 016h, 014h ; 0x0440
        DB 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0450
@Op10_0459$qnv LABEL BYTE                        ; = 0x0459 (XL0715 mint)
        DD      FAR PTR @Op10_140b$qnv                  ; 0x0459 +st3 -> (10,0x140b) EMITTED
        DB 087h, 020h, 0fah ; 0x045d
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0460
@Op10_0467$qnv LABEL BYTE                        ; = 0x0467 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h ; 0x0467
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0470; st5@0x047b (10,0x0459) RAW/DEBT
FN047d:
@Op10_047d$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x047d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02ah, 000h ; 0x0480
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x048a 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x048f
        DB 0b8h ; 0x0490
        DB      0ffh, 0ffh              ; 0x0491 +st2 -> (10,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op10_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x0493
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x0496 9a +st3 -> (40,0x0000) EMITTED
        DB 068h, 01ch, 001h                            ; 0x049b
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x049e 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 021h ; 0x04a3
        DB 0c7h, 046h, 0e8h, 00eh, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x04b0; e8 -> 0x04c3 intra-cell
        CALL    FAR PTR @Op8_0352$qnv                  ; 0x04bb 9a +st3 -> (8,0x0352) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 005h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh ; 0x04c0; e8 -> 0x04d5 intra-cell
        DB 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0dah, 089h, 046h, 0d8h, 0c4h, 05eh, 006h ; 0x04d0
        DB 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0d4h, 08ah, 046h, 00eh, 098h, 050h, 06ah, 000h ; 0x04e0
        DB 0c4h, 05eh, 00ah, 066h, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 00ah, 026h, 0ffh, 037h, 08bh, 046h ; 0x04f0
        DB 00ah, 005h, 006h, 000h, 0ffh, 076h, 00ch, 050h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h ; 0x0500
        DB 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 018h, 083h, 0c4h ; 0x0510
        DB 016h, 08bh, 0f0h, 083h, 0feh, 0ffh, 074h, 042h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 0c4h, 05eh ; 0x0520
        DB 0d4h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 054h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 0dah ; 0x0530
        DB 0ffh, 076h, 0d8h, 0c4h, 05eh, 0d8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 050h, 083h, 0c4h, 008h ; 0x0540
        DB 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0c4h, 05eh, 0d8h, 026h ; 0x0550
        DB 0c4h, 01fh, 026h, 0ffh, 09fh, 0e8h, 000h, 083h, 0c4h, 008h, 08bh, 0c6h, 08bh, 056h, 0dch, 036h ; 0x0560; e8 -> 0x-7798 cross-cell
        DB 089h, 016h, 014h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0570

; DEBT rows:
;   0x0033 st2 -> (10,0x1420)
;   0x0168 st3 -> (10,0x13f6)
;   0x018a st5 -> (10,0x0168)
;   0x019f st2 -> (10,0x0000)
;   0x01a2 st5 -> (10,0x0176)
;   0x035f st3 -> (10,0x13f6)
;   0x0381 st5 -> (10,0x035f)
;   0x0397 st2 -> (10,0x0000)
;   0x039a st5 -> (10,0x036d)
;   0x0459 st3 -> (10,0x140b)
;   0x047b st5 -> (10,0x0459)
;   0x0491 st2 -> (10,0x0000)
;   0x0494 st5 -> (10,0x0467)

SEG10C  ENDS
        END
