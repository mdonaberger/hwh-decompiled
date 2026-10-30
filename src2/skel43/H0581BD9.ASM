; H0581BD9.ASM - HH16.EXE ord-8 cell [0x0581,0x0bd9) (1624 B of 8151; seg 8 gid 0x1038, census band).
; NEAR TWIN (measured this session): fixup tables identical (235/235); data differs at 44 B in 16 clusters of the per-binary DGROUP-immediate class ([0x0048,0x004a) H=ea 11 U=d8 0a; [0x0079,0x0083); [0x009c,0x009e); [0x00bd,0x00c5); [0x00e9,0x00eb) H=f6 11 U=ea 0a; [0x00fd,0x00ff); [0x0118,0x011a); [0x0122,0x012d); [0x017c,0x0196); [0x01bd,0x01c3) H=1d 12 U=11 0b; [0x1497,0x1499) H=2e 57 U=16 4e; [0x14fb,0x14fd) H=26 12 U=1a 0b; [0x1506,0x1508); [0x1511,0x1513); [0x16b6,0x16b8); [0x1e0f,0x1e11)) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 69 fns (1E-class) 7,010 B + 14 runs 1,141 B = 8,151 checksum-true (both binaries, identical span tables); 235 fixups by-tgt 1:82 11:2 13:6 14:1 15:2 16:4 19:4 24:10 25:11 8:38 9:49 IMP:19 a:6 b:1; by-stype st2 1 / st3 234; 165 far-call sites.; 19 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 946d2e04b11d7502fd4a8024901163a5 fixups 81 span 1624 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41cb class, landed); (9,*)(10,*)(19,*) real providers (landed); (11,*)(17,*)(20,*)(21,*)(22,*)(25,*)(36,*)(37,*) neighbor providers (NEW EXT43 scaffold mints this round); IMP:19 -> @OpIMP umbrellas (landed, no IMPORT.LIB rows); THREE self far-calls ([0x015b]->(8,0x1d7), [0x041c]->(8,0x11d7), [0x0deb]->(8,0x11a4)) PARKED RAW - the TLINK same-seg far-call fold defeats EMITTED (renders 90 0e e8 rel16 + drops the record); st2 (8,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG08C group in both EXE RSPs target-offset order (S43PA3H/U RETIRED - the real cells take DEF ordinal 8 by first appearance); BYTE SEGDEF at the 0x0581 start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w3, org run 20261024-0401, lane ExeW3. WIRED-READY (parked pending the CEO's boot).
; 001-ptr-restore (2026-10-29): all 62 st3 data-pointer parks [0x0aa1..0x0bc5] converted to DD FAR PTR @Op<t>_<o>$qnv EMITTED rows (byte-neutral: 4 linker-masked bytes each); +10 in-cell @Op8_ LABEL BYTE provider mints + PUBLICs, +51 cross-cell EXTRNs (providers PUBLIC in H/U0000581, H/UBD91173, H/U173170A, H/U9A..H/U9H; @Op9_1d11/1dc9/2047/2068 minted in H/U9F this round). The three self far-calls stay parked (TLINK same-seg far-call fold). order_sites.json 19 -> 81 sites (Pass-I regen).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op8_03b8$qnv:FAR
        EXTRN   @Op8_03da$qnv:FAR
        EXTRN   @Op8_0428$qnv:FAR
        EXTRN   @Op8_0486$qnv:FAR
        EXTRN   @Op8_0501$qnv:FAR
        EXTRN   @Op8_0bd9$qnv:FAR
        EXTRN   @Op8_0c2a$qnv:FAR
        EXTRN   @Op8_0e43$qnv:FAR
        EXTRN   @Op8_0f3d$qnv:FAR
        EXTRN   @Op8_0f68$qnv:FAR
        EXTRN   @Op8_0f94$qnv:FAR
        EXTRN   @Op8_0fbf$qnv:FAR
        EXTRN   @Op8_109b$qnv:FAR
        EXTRN   @Op8_10cb$qnv:FAR
        EXTRN   @Op8_1173$qnv:FAR
        EXTRN   @Op8_1251$qnv:FAR
        EXTRN   @Op8_1295$qnv:FAR
        EXTRN   @Op8_12d4$qnv:FAR
        EXTRN   @Op9_026c$qnv:FAR
        EXTRN   @Op9_02c3$qnv:FAR
        EXTRN   @Op9_02fb$qnv:FAR
        EXTRN   @Op9_0453$qnv:FAR
        EXTRN   @Op9_049f$qnv:FAR
        EXTRN   @Op9_04e2$qnv:FAR
        EXTRN   @Op9_0514$qnv:FAR
        EXTRN   @Op9_05b2$qnv:FAR
        EXTRN   @Op9_05e9$qnv:FAR
        EXTRN   @Op9_063e$qnv:FAR
        EXTRN   @Op9_0bce$qnv:FAR
        EXTRN   @Op9_1057$qnv:FAR
        EXTRN   @Op9_114e$qnv:FAR
        EXTRN   @Op9_11ae$qnv:FAR
        EXTRN   @Op9_1241$qnv:FAR
        EXTRN   @Op9_12d2$qnv:FAR
        EXTRN   @Op9_153c$qnv:FAR
        EXTRN   @Op9_161f$qnv:FAR
        EXTRN   @Op9_1711$qnv:FAR
        EXTRN   @Op9_1881$qnv:FAR
        EXTRN   @Op9_192d$qnv:FAR
        EXTRN   @Op9_194c$qnv:FAR
        EXTRN   @Op9_196a$qnv:FAR
        EXTRN   @Op9_1989$qnv:FAR
        EXTRN   @Op9_1ab1$qnv:FAR
        EXTRN   @Op9_1aec$qnv:FAR
        EXTRN   @Op9_1bf5$qnv:FAR
        EXTRN   @Op9_1d11$qnv:FAR
        EXTRN   @Op9_1d92$qnv:FAR
        EXTRN   @Op9_1dc9$qnv:FAR
        EXTRN   @Op9_2047$qnv:FAR
        EXTRN   @Op9_2068$qnv:FAR
        EXTRN   @Op9_20a7$qnv:FAR
        EXTRN   @Op9_231a$qnv:FAR
        EXTRN   @Op9_23a8$qnv:FAR
        EXTRN   @Op9_2439$qnv:FAR
        EXTRN   @Op9_24c7$qnv:FAR
        EXTRN   @Op9_26a0$qnv:FAR
        EXTRN   @Op9_2747$qnv:FAR
        EXTRN   @Op9_28a2$qnv:FAR
        EXTRN   @Op9_29bd$qnv:FAR
        EXTRN   @Op9_2b5a$qnv:FAR
        EXTRN   @Op9_2c24$qnv:FAR

        PUBLIC  @Op8_0581$qnv
        PUBLIC  @Op8_0610$qnv
        PUBLIC  @Op8_0695$qnv
        PUBLIC  @Op8_072a$qnv
        PUBLIC  @Op8_07ce$qnv
        PUBLIC  @Op8_0862$qnv
        PUBLIC  @Op8_08eb$qnv
        PUBLIC  @Op8_0997$qnv
        PUBLIC  @Op8_0a26$qnv
        PUBLIC  @Op8_0b95$qnv
        PUBLIC  @Op8_0aa1$qnv

SEG08C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG08C

FN0581:
@Op8_0581$qnv LABEL BYTE                        ; = 0x0581 (XL0715 mint)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; ; 0x581
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x58e 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00eh, 056h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; ; 0x593
        DB 076h, 006h                                  ; ; 0x5a0
        CALL    FAR PTR @Op9_153c$qnv                  ; ; 0x5a2 9a +st3 -> (9,0x153c) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 056h, 0fch, 089h, 046h, 0fah ; ; 0x5a7
        DB 08bh, 046h, 0fah, 00bh, 046h, 0fch, 075h, 04ah, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 018h ; ; 0x5b0
        DB 001h, 000h, 074h, 03eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; ; 0x5c0
        CALL    FAR PTR @Op9_12d2$qnv                  ; ; 0x5ce 9a +st3 -> (9,0x12d2) EMITTED
        DB 083h, 0c4h, 008h, 02bh, 0f0h, 056h, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h ; ; 0x5d3
        DB 026h, 0ffh, 0b7h, 01ah, 001h, 026h, 0ffh, 0b7h, 018h, 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh ; ; 0x5e0
        DB 018h, 001h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 07ch, 083h, 0c4h, 00ah, 089h, 056h, 0fch, 089h ; ; 0x5f0
        DB 046h, 0fah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0x600
FN0610:
@Op8_0610$qnv LABEL BYTE                        ; = 0x0610 (XL0715 mint)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; ; 0x610
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x61d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; ; 0x622
        DB 008h, 0ffh, 076h, 006h                      ; ; 0x630
        CALL    FAR PTR @Op9_161f$qnv                  ; ; 0x634 9a +st3 -> (9,0x161f) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 056h, 0fch, 089h    ; ; 0x639
        DB 046h, 0fah, 08bh, 046h, 0fah, 00bh, 046h, 0fch, 075h, 03eh, 0c4h, 05eh, 006h, 066h, 026h, 083h ; ; 0x640
        DB 0bfh, 018h, 001h, 000h, 074h, 032h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh ; ; 0x650
        DB 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 01ah, 001h, 026h, 0ffh, 0b7h, 018h, 001h, 0c4h ; ; 0x660
        DB 05eh, 006h, 026h, 0c4h, 09fh, 018h, 001h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 080h, 000h, 083h ; ; 0x670
        DB 0c4h, 00ch, 089h, 056h, 0fch, 089h, 046h, 0fah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h ; ; 0x680
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; ; 0x690
FN0695:
@Op8_0695$qnv LABEL BYTE                        ; = 0x0695 (XL0715 mint)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; ; 0x695
        DB 0c0h                                        ; ; 0x6a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x6a1 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; ; 0x6a6
        DB 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0e4h, 000h, 083h, 0c4h, 008h ; ; 0x6b0
        DB 00ah, 0c0h, 074h, 020h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; ; 0x6c0
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; ; 0x6d0
        CALL    FAR PTR @Op9_1711$qnv                  ; ; 0x6d6 9a +st3 -> (9,0x1711) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh                ; ; 0x6db
        DB 04dh, 0cbh, 0ebh, 042h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 018h, 001h, 000h, 074h, 032h ; ; 0x6e0
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h ; ; 0x6f0
        DB 0ffh, 0b7h, 01ah, 001h, 026h, 0ffh, 0b7h, 018h, 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 018h ; ; 0x700
        DB 001h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 084h, 000h, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh ; ; 0x710
        DB 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; ; 0x720
FN072a:
@Op8_072a$qnv LABEL BYTE                        ; = 0x072a (XL0715 mint)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; ; 0x72a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; ; 0x730
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x736 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h                ; ; 0x73b
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh ; ; 0x740
        DB 0e4h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 022h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh ; ; 0x750
        DB 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; ; 0x760
        DB 006h                                        ; ; 0x770
        CALL    FAR PTR @Op9_1881$qnv                  ; ; 0x771 9a +st3 -> (9,0x1881) EMITTED
        DB 083h, 0c4h, 010h, 0ebh, 04fh, 0c4h, 05eh, 006h, 066h, 026h ; ; 0x776
        DB 083h, 0bfh, 018h, 001h, 000h, 074h, 034h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h ; ; 0x780
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 01ah ; ; 0x790
        DB 001h, 026h, 0ffh, 0b7h, 018h, 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 018h, 001h, 026h, 0c4h ; ; 0x7a0
        DB 01fh, 026h, 0ffh, 09fh, 088h, 000h, 083h, 0c4h, 010h, 0ebh, 00fh, 0c4h, 05eh, 00eh, 026h, 0c7h ; ; 0x7b0
        DB 007h, 000h, 000h, 0c4h, 05eh, 012h, 026h, 0c6h, 007h, 000h, 01fh, 05dh, 04dh, 0cbh ; ; 0x7c0
FN07ce:
@Op8_07ce$qnv LABEL BYTE                        ; = 0x07ce (XL0715 mint)
        DB 08ch, 0d0h                                  ; ; 0x7ce
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x7d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x7da 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh                                        ; ; 0x7df
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h ; ; 0x7e0
        DB 01fh, 026h, 0ffh, 09fh, 0e4h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 020h, 0ffh, 076h, 010h ; ; 0x7f0
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; ; 0x800
        CALL    FAR PTR @Op9_1ab1$qnv                  ; ; 0x80f 9a +st3 -> (9,0x1ab1) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0ebh, 041h, 0c4h, 05eh, 006h ; ; 0x814
        DB 066h, 026h, 083h, 0bfh, 018h, 001h, 000h, 074h, 032h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh ; ; 0x820
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 01ah, 001h, 026h, 0ffh, 0b7h ; ; 0x830
        DB 018h, 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 018h, 001h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh ; ; 0x840
        DB 098h, 000h, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0ebh, 003h, 0b8h, 0d9h, 0ffh, 01fh, 05dh ; ; 0x850
        DB 04dh, 0cbh                                  ; ; 0x860
FN0862:
@Op8_0862$qnv LABEL BYTE                        ; = 0x0862 (XL0715 mint)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x862
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x86e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h ; ; 0x873
        DB 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0e4h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h ; ; 0x880
        DB 01ah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; ; 0x890
        CALL    FAR PTR @Op9_1989$qnv                  ; ; 0x89d 9a +st3 -> (9,0x1989) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0ebh, 03ch, 0c4h, 05eh, 006h, 066h, 026h ; ; 0x8a2
        DB 083h, 0bfh, 018h, 001h, 000h, 074h, 02ch, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h ; ; 0x8b0
        DB 026h, 0ffh, 0b7h, 01ah, 001h, 026h, 0ffh, 0b7h, 018h, 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh ; ; 0x8c0
        DB 018h, 001h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 09ch, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh ; ; 0x8d0
        DB 0cbh, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; ; 0x8e0
FN08eb:
@Op8_08eb$qnv LABEL BYTE                        ; = 0x08eb (XL0715 mint)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; ; 0x8eb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; ; 0x8f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x8f7 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh                      ; ; 0x8fc
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh ; ; 0x900
        DB 09fh, 0e4h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 02ch, 066h, 0ffh, 076h, 01ah, 0ffh, 076h ; ; 0x910
        DB 018h, 0ffh, 076h, 016h, 066h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh ; ; 0x920
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; ; 0x930
        CALL    FAR PTR @Op9_1aec$qnv                  ; ; 0x938 9a +st3 -> (9,0x1aec) EMITTED
        DB 083h, 0c4h, 018h                            ; ; 0x93d
        DB 01fh, 05dh, 04dh, 0cbh, 0ebh, 04dh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 018h, 001h, 000h ; ; 0x940
        DB 074h, 03eh, 066h, 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 066h, 0ffh, 076h, 012h ; ; 0x950
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h ; ; 0x960
        DB 01ah, 001h, 026h, 0ffh, 0b7h, 018h, 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 018h, 001h, 026h ; ; 0x970
        DB 0c4h, 01fh, 026h, 0ffh, 09fh, 0a0h, 000h, 083h, 0c4h, 018h, 01fh, 05dh, 04dh, 0cbh, 0ebh, 003h ; ; 0x980
        DB 0b8h, 0d9h, 0ffh, 01fh, 05dh, 04dh, 0cbh    ; ; 0x990
FN0997:
@Op8_0997$qnv LABEL BYTE                        ; = 0x0997 (XL0715 mint)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; ; 0x997
        DB 0d8h, 033h, 0c0h                            ; ; 0x9a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x9a3 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; ; 0x9a8
        DB 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0e4h, 000h, 083h ; ; 0x9b0
        DB 0c4h, 008h, 00ah, 0c0h, 074h, 020h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh ; ; 0x9c0
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; ; 0x9d0
        CALL    FAR PTR @Op9_1bf5$qnv                  ; ; 0x9dc 9a +st3 -> (9,0x1bf5) EMITTED
        DB 083h, 0c4h, 010h, 0ebh, 03ch, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 018h, 001h, 000h ; ; 0x9e1
        DB 074h, 030h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh ; ; 0x9f0
        DB 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 01ah, 001h, 026h, 0ffh, 0b7h, 018h, 001h, 0c4h ; ; 0xa00
        DB 05eh, 006h, 026h, 0c4h, 09fh, 018h, 001h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0a4h, 000h, 083h ; ; 0xa10
        DB 0c4h, 010h, 01fh, 05dh, 04dh, 0cbh          ; ; 0xa20
FN0a26:
@Op8_0a26$qnv LABEL BYTE                        ; = 0x0a26 (XL0715 mint)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; ; 0xa26
        DB 033h, 0c0h                                  ; ; 0xa30
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0xa32 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; ; 0xa37
        DB 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0e4h, 000h, 083h, 0c4h ; ; 0xa40
        DB 008h, 00ah, 0c0h, 074h, 016h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; ; 0xa50
        DB 006h                                        ; ; 0xa60
        CALL    FAR PTR @Op9_1d92$qnv                  ; ; 0xa61 9a +st3 -> (9,0x1d92) EMITTED
        DB 083h, 0c4h, 008h, 0ebh, 032h, 0c4h, 05eh, 006h, 066h, 026h ; ; 0xa66
        DB 083h, 0bfh, 018h, 001h, 000h, 074h, 026h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h ; ; 0xa70
        DB 026h, 0ffh, 0b7h, 01ah, 001h, 026h, 0ffh, 0b7h, 018h, 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh ; ; 0xa80
        DB 018h, 001h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0ach, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh ; ; 0xa90
        DB 0cbh ; 0x0aa0
@Op8_0aa1$qnv LABEL BYTE                        ; = 0x0aa1 (U-C mint)
        DD      FAR PTR @Op8_0b95$qnv            ; 0x0aa1 -> (8,0x0b95) EMITTED
        DB 000h,000h,000h,000h ; 0x0aa5
        DD      FAR PTR @Op8_0bd9$qnv            ; 0x0aa9 -> (8,0x0bd9) EMITTED
        DD      FAR PTR @Op8_03da$qnv            ; 0x0aad -> (8,0x03da) EMITTED
        DD      FAR PTR @Op8_0e43$qnv            ; 0x0ab1 -> (8,0x0e43) EMITTED
        DD      FAR PTR @Op9_026c$qnv            ; 0x0ab5 -> (9,0x026c) EMITTED
        DD      FAR PTR @Op9_02c3$qnv            ; 0x0ab9 -> (9,0x02c3) EMITTED
        DD      FAR PTR @Op8_1251$qnv            ; 0x0abd -> (8,0x1251) EMITTED
        DD      FAR PTR @Op8_1295$qnv            ; 0x0ac1 -> (8,0x1295) EMITTED
        DD      FAR PTR @Op8_12d4$qnv            ; 0x0ac5 -> (8,0x12d4) EMITTED
        DD      FAR PTR @Op8_0f3d$qnv            ; 0x0ac9 -> (8,0x0f3d) EMITTED
        DD      FAR PTR @Op8_0f68$qnv            ; 0x0acd -> (8,0x0f68) EMITTED
        DD      FAR PTR @Op8_0f94$qnv            ; 0x0ad1 -> (8,0x0f94) EMITTED
        DD      FAR PTR @Op8_0fbf$qnv            ; 0x0ad5 -> (8,0x0fbf) EMITTED
        DD      FAR PTR @Op8_109b$qnv            ; 0x0ad9 -> (8,0x109b) EMITTED
        DD      FAR PTR @Op8_10cb$qnv            ; 0x0add -> (8,0x10cb) EMITTED
        DD      FAR PTR @Op8_1173$qnv            ; 0x0ae1 -> (8,0x1173) EMITTED
        DD      FAR PTR @Op9_02fb$qnv            ; 0x0ae5 -> (9,0x02fb) EMITTED
        DD      FAR PTR @Op9_0453$qnv            ; 0x0ae9 -> (9,0x0453) EMITTED
        DD      FAR PTR @Op9_049f$qnv            ; 0x0aed -> (9,0x049f) EMITTED
        DD      FAR PTR @Op9_04e2$qnv            ; 0x0af1 -> (9,0x04e2) EMITTED
        DD      FAR PTR @Op9_0514$qnv            ; 0x0af5 -> (9,0x0514) EMITTED
        DD      FAR PTR @Op9_05b2$qnv            ; 0x0af9 -> (9,0x05b2) EMITTED
        DD      FAR PTR @Op9_05e9$qnv            ; 0x0afd -> (9,0x05e9) EMITTED
        DD      FAR PTR @Op9_063e$qnv            ; 0x0b01 -> (9,0x063e) EMITTED
        DD      FAR PTR @Op9_0bce$qnv            ; 0x0b05 -> (9,0x0bce) EMITTED
        DD      FAR PTR @Op9_1057$qnv            ; 0x0b09 -> (9,0x1057) EMITTED
        DD      FAR PTR @Op9_114e$qnv            ; 0x0b0d -> (9,0x114e) EMITTED
        DD      FAR PTR @Op9_11ae$qnv            ; 0x0b11 -> (9,0x11ae) EMITTED
        DD      FAR PTR @Op9_1241$qnv            ; 0x0b15 -> (9,0x1241) EMITTED
        DD      FAR PTR @Op8_0428$qnv            ; 0x0b19 -> (8,0x0428) EMITTED
        DD      FAR PTR @Op8_0486$qnv            ; 0x0b1d -> (8,0x0486) EMITTED
        DD      FAR PTR @Op8_0501$qnv            ; 0x0b21 -> (8,0x0501) EMITTED
        DD      FAR PTR @Op8_0581$qnv            ; 0x0b25 -> (8,0x0581) EMITTED
        DD      FAR PTR @Op8_0610$qnv            ; 0x0b29 -> (8,0x0610) EMITTED
        DD      FAR PTR @Op8_0695$qnv            ; 0x0b2d -> (8,0x0695) EMITTED
        DD      FAR PTR @Op8_072a$qnv            ; 0x0b31 -> (8,0x072a) EMITTED
        DD      FAR PTR @Op9_192d$qnv            ; 0x0b35 -> (9,0x192d) EMITTED
        DD      FAR PTR @Op9_194c$qnv            ; 0x0b39 -> (9,0x194c) EMITTED
        DD      FAR PTR @Op9_196a$qnv            ; 0x0b3d -> (9,0x196a) EMITTED
        DD      FAR PTR @Op8_07ce$qnv            ; 0x0b41 -> (8,0x07ce) EMITTED
        DD      FAR PTR @Op8_0862$qnv            ; 0x0b45 -> (8,0x0862) EMITTED
        DD      FAR PTR @Op8_08eb$qnv            ; 0x0b49 -> (8,0x08eb) EMITTED
        DD      FAR PTR @Op8_0997$qnv            ; 0x0b4d -> (8,0x0997) EMITTED
        DD      FAR PTR @Op9_1d11$qnv            ; 0x0b51 -> (9,0x1d11) EMITTED
        DD      FAR PTR @Op8_0a26$qnv            ; 0x0b55 -> (8,0x0a26) EMITTED
        DD      FAR PTR @Op9_1dc9$qnv            ; 0x0b59 -> (9,0x1dc9) EMITTED
        DD      FAR PTR @Op9_2047$qnv            ; 0x0b5d -> (9,0x2047) EMITTED
        DD      FAR PTR @Op9_2068$qnv            ; 0x0b61 -> (9,0x2068) EMITTED
        DD      FAR PTR @Op9_20a7$qnv            ; 0x0b65 -> (9,0x20a7) EMITTED
        DD      FAR PTR @Op9_231a$qnv            ; 0x0b69 -> (9,0x231a) EMITTED
        DD      FAR PTR @Op9_23a8$qnv            ; 0x0b6d -> (9,0x23a8) EMITTED
        DD      FAR PTR @Op9_2439$qnv            ; 0x0b71 -> (9,0x2439) EMITTED
        DD      FAR PTR @Op9_24c7$qnv            ; 0x0b75 -> (9,0x24c7) EMITTED
        DD      FAR PTR @Op9_26a0$qnv            ; 0x0b79 -> (9,0x26a0) EMITTED
        DD      FAR PTR @Op9_2747$qnv            ; 0x0b7d -> (9,0x2747) EMITTED
        DD      FAR PTR @Op9_28a2$qnv            ; 0x0b81 -> (9,0x28a2) EMITTED
        DD      FAR PTR @Op9_29bd$qnv            ; 0x0b85 -> (9,0x29bd) EMITTED
        DD      FAR PTR @Op9_2b5a$qnv            ; 0x0b89 -> (9,0x2b5a) EMITTED
        DD      FAR PTR @Op9_2c24$qnv            ; 0x0b8d -> (9,0x2c24) EMITTED
        DD      FAR PTR @Op8_03b8$qnv            ; 0x0b91 -> (8,0x03b8) EMITTED
@Op8_0b95$qnv LABEL BYTE                        ; = 0x0b95 (XL0715 mint)
        DB 01ch,001h,003h,000h,026h,000h,000h,000h,077h,010h,030h ; 0x0b95
        DB 000h, 03ch, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 005h ; ; 0xba0
        DB 000h,005h,000h ; 0x0bb0
        DD      FAR PTR @Op8_0bd9$qnv            ; 0x0bb3 -> (8,0x0bd9) EMITTED
        DB 005h,000h,040h,000h,043h,043h,068h,06eh,052h ; 0x0bb7
        DB 046h,069h,06ch,000h,000h ; 0x0bc0
        DD      FAR PTR @Op8_0c2a$qnv            ; 0x0bc5 -> (8,0x0c2a) EMITTED
        DB 000h,000h,003h,000h,000h,000h,000h ; 0x0bc9
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; ; 0xbd0

; DEBT rows: none - 001-ptr-restore converted all 62 st3 data-pointer parks to DD FAR PTR EMITTED (self far-calls stay parked: TLINK same-seg far-call fold)

SEG08C  ENDS
        END
