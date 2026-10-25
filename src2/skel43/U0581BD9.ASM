; U0581BD9.ASM - UNLOCK.EXE ord-8 cell [0x0581,0x0bd9) (1624 B of 8151; seg 8 gid 0x1038, census band).
; NEAR TWIN (measured this session): fixup tables identical (235/235); data differs at 44 B in 16 clusters of the per-binary DGROUP-immediate class ([0x0048,0x004a) H=ea 11 U=d8 0a; [0x0079,0x0083); [0x009c,0x009e); [0x00bd,0x00c5); [0x00e9,0x00eb) H=f6 11 U=ea 0a; [0x00fd,0x00ff); [0x0118,0x011a); [0x0122,0x012d); [0x017c,0x0196); [0x01bd,0x01c3) H=1d 12 U=11 0b; [0x1497,0x1499) H=2e 57 U=16 4e; [0x14fb,0x14fd) H=26 12 U=1a 0b; [0x1506,0x1508); [0x1511,0x1513); [0x16b6,0x16b8); [0x1e0f,0x1e11)) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 69 fns (1E-class) 7,010 B + 14 runs 1,141 B = 8,151 checksum-true (both binaries, identical span tables); 235 fixups by-tgt 1:82 11:2 13:6 14:1 15:2 16:4 19:4 24:10 25:11 8:38 9:49 IMP:19 a:6 b:1; by-stype st2 1 / st3 234; 165 far-call sites.; 19 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 946d2e04b11d7502fd4a8024901163a5 fixups 81 span 1624 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41cb class, landed); (9,*)(10,*)(19,*) real providers (landed); (11,*)(17,*)(20,*)(21,*)(22,*)(25,*)(36,*)(37,*) neighbor providers (NEW EXT43 scaffold mints this round); IMP:19 -> @OpIMP umbrellas (landed, no IMPORT.LIB rows); THREE self far-calls ([0x015b]->(8,0x1d7), [0x041c]->(8,0x11d7), [0x0deb]->(8,0x11a4)) PARKED RAW - the TLINK same-seg far-call fold defeats EMITTED (renders 90 0e e8 rel16 + drops the record); st2 (8,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG08C group in both EXE RSPs target-offset order (S43PA3H/U RETIRED - the real cells take DEF ordinal 8 by first appearance); BYTE SEGDEF at the 0x0581 start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w3, org run 20261024-0401, lane ExeW3. WIRED-READY (parked pending the CEO's boot).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op9_12d2$qnv:FAR
        EXTRN   @Op9_153c$qnv:FAR
        EXTRN   @Op9_161f$qnv:FAR
        EXTRN   @Op9_1711$qnv:FAR
        EXTRN   @Op9_1881$qnv:FAR
        EXTRN   @Op9_1989$qnv:FAR
        EXTRN   @Op9_1ab1$qnv:FAR
        EXTRN   @Op9_1aec$qnv:FAR
        EXTRN   @Op9_1bf5$qnv:FAR
        EXTRN   @Op9_1d92$qnv:FAR

SEG08C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG08C

FN0581:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0581
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x058e 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00eh, 056h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x0593
        DB 076h, 006h                                  ; 0x05a0
        CALL    FAR PTR @Op9_153c$qnv                  ; 0x05a2 9a +st3 -> (9,0x153c) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x05a7
        DB 08bh, 046h, 0fah, 00bh, 046h, 0fch, 075h, 04ah, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 018h ; 0x05b0
        DB 001h, 000h, 074h, 03eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x05c0
        CALL    FAR PTR @Op9_12d2$qnv                  ; 0x05ce 9a +st3 -> (9,0x12d2) EMITTED
        DB 083h, 0c4h, 008h, 02bh, 0f0h, 056h, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h ; 0x05d3
        DB 026h, 0ffh, 0b7h, 01ah, 001h, 026h, 0ffh, 0b7h, 018h, 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh ; 0x05e0
        DB 018h, 001h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 07ch, 083h, 0c4h, 00ah, 089h, 056h, 0fch, 089h ; 0x05f0
        DB 046h, 0fah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0600
FN0610:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0610
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x061d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x0622
        DB 008h, 0ffh, 076h, 006h                      ; 0x0630
        CALL    FAR PTR @Op9_161f$qnv                  ; 0x0634 9a +st3 -> (9,0x161f) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 056h, 0fch, 089h    ; 0x0639
        DB 046h, 0fah, 08bh, 046h, 0fah, 00bh, 046h, 0fch, 075h, 03eh, 0c4h, 05eh, 006h, 066h, 026h, 083h ; 0x0640
        DB 0bfh, 018h, 001h, 000h, 074h, 032h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh ; 0x0650
        DB 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 01ah, 001h, 026h, 0ffh, 0b7h, 018h, 001h, 0c4h ; 0x0660
        DB 05eh, 006h, 026h, 0c4h, 09fh, 018h, 001h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 080h, 000h, 083h ; 0x0670
        DB 0c4h, 00ch, 089h, 056h, 0fch, 089h, 046h, 0fah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h ; 0x0680
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x0690
FN0695:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0695
        DB 0c0h                                        ; 0x06a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x06a1 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x06a6
        DB 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0e4h, 000h, 083h, 0c4h, 008h ; 0x06b0
        DB 00ah, 0c0h, 074h, 020h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x06c0
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x06d0
        CALL    FAR PTR @Op9_1711$qnv                  ; 0x06d6 9a +st3 -> (9,0x1711) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh                ; 0x06db
        DB 04dh, 0cbh, 0ebh, 042h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 018h, 001h, 000h, 074h, 032h ; 0x06e0
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h ; 0x06f0
        DB 0ffh, 0b7h, 01ah, 001h, 026h, 0ffh, 0b7h, 018h, 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 018h ; 0x0700
        DB 001h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 084h, 000h, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x0710
        DB 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x0720
FN072a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x072a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0730
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0736 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h                ; 0x073b
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh ; 0x0740
        DB 0e4h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 022h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh ; 0x0750
        DB 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0760
        DB 006h                                        ; 0x0770
        CALL    FAR PTR @Op9_1881$qnv                  ; 0x0771 9a +st3 -> (9,0x1881) EMITTED
        DB 083h, 0c4h, 010h, 0ebh, 04fh, 0c4h, 05eh, 006h, 066h, 026h ; 0x0776
        DB 083h, 0bfh, 018h, 001h, 000h, 074h, 034h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h ; 0x0780
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 01ah ; 0x0790
        DB 001h, 026h, 0ffh, 0b7h, 018h, 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 018h, 001h, 026h, 0c4h ; 0x07a0
        DB 01fh, 026h, 0ffh, 09fh, 088h, 000h, 083h, 0c4h, 010h, 0ebh, 00fh, 0c4h, 05eh, 00eh, 026h, 0c7h ; 0x07b0
        DB 007h, 000h, 000h, 0c4h, 05eh, 012h, 026h, 0c6h, 007h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x07c0
FN07ce:
        DB 08ch, 0d0h                                  ; 0x07ce
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x07d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x07da 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh                                        ; 0x07df
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x07e0
        DB 01fh, 026h, 0ffh, 09fh, 0e4h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 020h, 0ffh, 076h, 010h ; 0x07f0
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0800
        CALL    FAR PTR @Op9_1ab1$qnv                  ; 0x080f 9a +st3 -> (9,0x1ab1) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0ebh, 041h, 0c4h, 05eh, 006h ; 0x0814
        DB 066h, 026h, 083h, 0bfh, 018h, 001h, 000h, 074h, 032h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh ; 0x0820
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 01ah, 001h, 026h, 0ffh, 0b7h ; 0x0830
        DB 018h, 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 018h, 001h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh ; 0x0840
        DB 098h, 000h, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0ebh, 003h, 0b8h, 0d9h, 0ffh, 01fh, 05dh ; 0x0850
        DB 04dh, 0cbh                                  ; 0x0860
FN0862:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0862
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x086e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h ; 0x0873
        DB 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0e4h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h ; 0x0880
        DB 01ah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0890
        CALL    FAR PTR @Op9_1989$qnv                  ; 0x089d 9a +st3 -> (9,0x1989) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0ebh, 03ch, 0c4h, 05eh, 006h, 066h, 026h ; 0x08a2
        DB 083h, 0bfh, 018h, 001h, 000h, 074h, 02ch, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h ; 0x08b0
        DB 026h, 0ffh, 0b7h, 01ah, 001h, 026h, 0ffh, 0b7h, 018h, 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh ; 0x08c0
        DB 018h, 001h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 09ch, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh ; 0x08d0
        DB 0cbh, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x08e0
FN08eb:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x08eb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x08f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x08f7 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh                      ; 0x08fc
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x0900
        DB 09fh, 0e4h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 02ch, 066h, 0ffh, 076h, 01ah, 0ffh, 076h ; 0x0910
        DB 018h, 0ffh, 076h, 016h, 066h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh ; 0x0920
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0930
        CALL    FAR PTR @Op9_1aec$qnv                  ; 0x0938 9a +st3 -> (9,0x1aec) EMITTED
        DB 083h, 0c4h, 018h                            ; 0x093d
        DB 01fh, 05dh, 04dh, 0cbh, 0ebh, 04dh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 018h, 001h, 000h ; 0x0940
        DB 074h, 03eh, 066h, 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 066h, 0ffh, 076h, 012h ; 0x0950
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h ; 0x0960
        DB 01ah, 001h, 026h, 0ffh, 0b7h, 018h, 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 018h, 001h, 026h ; 0x0970
        DB 0c4h, 01fh, 026h, 0ffh, 09fh, 0a0h, 000h, 083h, 0c4h, 018h, 01fh, 05dh, 04dh, 0cbh, 0ebh, 003h ; 0x0980
        DB 0b8h, 0d9h, 0ffh, 01fh, 05dh, 04dh, 0cbh    ; 0x0990
FN0997:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0997
        DB 0d8h, 033h, 0c0h                            ; 0x09a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x09a3 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x09a8
        DB 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0e4h, 000h, 083h ; 0x09b0
        DB 0c4h, 008h, 00ah, 0c0h, 074h, 020h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh ; 0x09c0
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x09d0
        CALL    FAR PTR @Op9_1bf5$qnv                  ; 0x09dc 9a +st3 -> (9,0x1bf5) EMITTED
        DB 083h, 0c4h, 010h, 0ebh, 03ch, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 018h, 001h, 000h ; 0x09e1
        DB 074h, 030h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh ; 0x09f0
        DB 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 01ah, 001h, 026h, 0ffh, 0b7h, 018h, 001h, 0c4h ; 0x0a00
        DB 05eh, 006h, 026h, 0c4h, 09fh, 018h, 001h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0a4h, 000h, 083h ; 0x0a10
        DB 0c4h, 010h, 01fh, 05dh, 04dh, 0cbh          ; 0x0a20
FN0a26:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0a26
        DB 033h, 0c0h                                  ; 0x0a30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a32 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x0a37
        DB 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0e4h, 000h, 083h, 0c4h ; 0x0a40
        DB 008h, 00ah, 0c0h, 074h, 016h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0a50
        DB 006h                                        ; 0x0a60
        CALL    FAR PTR @Op9_1d92$qnv                  ; 0x0a61 9a +st3 -> (9,0x1d92) EMITTED
        DB 083h, 0c4h, 008h, 0ebh, 032h, 0c4h, 05eh, 006h, 066h, 026h ; 0x0a66
        DB 083h, 0bfh, 018h, 001h, 000h, 074h, 026h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h ; 0x0a70
        DB 026h, 0ffh, 0b7h, 01ah, 001h, 026h, 0ffh, 0b7h, 018h, 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh ; 0x0a80
        DB 018h, 001h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0ach, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh ; 0x0a90
        DB 0cbh, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x0aa0; st3@0x0aa1 (8,0x0b95) RAW/DEBT; st3@0x0aa9 (8,0x0bd9) RAW/DEBT; st3@0x0aad (8,0x03da) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x0ab0; st3@0x0ab1 (8,0x0e43) RAW/DEBT; st3@0x0ab5 (9,0x026c) RAW/DEBT; st3@0x0ab9 (9,0x02c3) RAW/DEBT; st3@0x0abd (8,0x1251) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x0ac0; st3@0x0ac1 (8,0x1295) RAW/DEBT; st3@0x0ac5 (8,0x12d4) RAW/DEBT; st3@0x0ac9 (8,0x0f3d) RAW/DEBT; st3@0x0acd (8,0x0f68) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x0ad0; st3@0x0ad1 (8,0x0f94) RAW/DEBT; st3@0x0ad5 (8,0x0fbf) RAW/DEBT; st3@0x0ad9 (8,0x109b) RAW/DEBT; st3@0x0add (8,0x10cb) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x0ae0; st3@0x0ae1 (8,0x1173) RAW/DEBT; st3@0x0ae5 (9,0x02fb) RAW/DEBT; st3@0x0ae9 (9,0x0453) RAW/DEBT; st3@0x0aed (9,0x049f) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x0af0; st3@0x0af1 (9,0x04e2) RAW/DEBT; st3@0x0af5 (9,0x0514) RAW/DEBT; st3@0x0af9 (9,0x05b2) RAW/DEBT; st3@0x0afd (9,0x05e9) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x0b00; st3@0x0b01 (9,0x063e) RAW/DEBT; st3@0x0b05 (9,0x0bce) RAW/DEBT; st3@0x0b09 (9,0x1057) RAW/DEBT; st3@0x0b0d (9,0x114e) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x0b10; st3@0x0b11 (9,0x11ae) RAW/DEBT; st3@0x0b15 (9,0x1241) RAW/DEBT; st3@0x0b19 (8,0x0428) RAW/DEBT; st3@0x0b1d (8,0x0486) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x0b20; st3@0x0b21 (8,0x0501) RAW/DEBT; st3@0x0b25 (8,0x0581) RAW/DEBT; st3@0x0b29 (8,0x0610) RAW/DEBT; st3@0x0b2d (8,0x0695) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x0b30; st3@0x0b31 (8,0x072a) RAW/DEBT; st3@0x0b35 (9,0x192d) RAW/DEBT; st3@0x0b39 (9,0x194c) RAW/DEBT; st3@0x0b3d (9,0x196a) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x0b40; st3@0x0b41 (8,0x07ce) RAW/DEBT; st3@0x0b45 (8,0x0862) RAW/DEBT; st3@0x0b49 (8,0x08eb) RAW/DEBT; st3@0x0b4d (8,0x0997) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x0b50; st3@0x0b51 (9,0x1d11) RAW/DEBT; st3@0x0b55 (8,0x0a26) RAW/DEBT; st3@0x0b59 (9,0x1dc9) RAW/DEBT; st3@0x0b5d (9,0x2047) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x0b60; st3@0x0b61 (9,0x2068) RAW/DEBT; st3@0x0b65 (9,0x20a7) RAW/DEBT; st3@0x0b69 (9,0x231a) RAW/DEBT; st3@0x0b6d (9,0x23a8) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x0b70; st3@0x0b71 (9,0x2439) RAW/DEBT; st3@0x0b75 (9,0x24c7) RAW/DEBT; st3@0x0b79 (9,0x26a0) RAW/DEBT; st3@0x0b7d (9,0x2747) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x0b80; st3@0x0b81 (9,0x28a2) RAW/DEBT; st3@0x0b85 (9,0x29bd) RAW/DEBT; st3@0x0b89 (9,0x2b5a) RAW/DEBT; st3@0x0b8d (9,0x2c24) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 000h, 000h, 01ch, 001h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h ; 0x0b90; st3@0x0b91 (8,0x03b8) RAW/DEBT
        DB 000h, 03ch, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 005h ; 0x0ba0
        DB 000h, 005h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 040h, 000h, 043h, 043h, 068h, 06eh, 052h ; 0x0bb0; st3@0x0bb3 (8,0x0bd9) RAW/DEBT
        DB 046h, 069h, 06ch, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h ; 0x0bc0; st3@0x0bc5 (8,0x0c2a) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0bd0

; DEBT rows:
;   0x0aa1 st3 -> (8,0x0b95)
;   0x0aa9 st3 -> (8,0x0bd9)
;   0x0aad st3 -> (8,0x03da)
;   0x0ab1 st3 -> (8,0x0e43)
;   0x0ab5 st3 -> (9,0x026c)
;   0x0ab9 st3 -> (9,0x02c3)
;   0x0abd st3 -> (8,0x1251)
;   0x0ac1 st3 -> (8,0x1295)
;   0x0ac5 st3 -> (8,0x12d4)
;   0x0ac9 st3 -> (8,0x0f3d)
;   0x0acd st3 -> (8,0x0f68)
;   0x0ad1 st3 -> (8,0x0f94)
;   0x0ad5 st3 -> (8,0x0fbf)
;   0x0ad9 st3 -> (8,0x109b)
;   0x0add st3 -> (8,0x10cb)
;   0x0ae1 st3 -> (8,0x1173)
;   0x0ae5 st3 -> (9,0x02fb)
;   0x0ae9 st3 -> (9,0x0453)
;   0x0aed st3 -> (9,0x049f)
;   0x0af1 st3 -> (9,0x04e2)
;   0x0af5 st3 -> (9,0x0514)
;   0x0af9 st3 -> (9,0x05b2)
;   0x0afd st3 -> (9,0x05e9)
;   0x0b01 st3 -> (9,0x063e)
;   0x0b05 st3 -> (9,0x0bce)
;   0x0b09 st3 -> (9,0x1057)
;   0x0b0d st3 -> (9,0x114e)
;   0x0b11 st3 -> (9,0x11ae)
;   0x0b15 st3 -> (9,0x1241)
;   0x0b19 st3 -> (8,0x0428)
;   0x0b1d st3 -> (8,0x0486)
;   0x0b21 st3 -> (8,0x0501)
;   0x0b25 st3 -> (8,0x0581)
;   0x0b29 st3 -> (8,0x0610)
;   0x0b2d st3 -> (8,0x0695)
;   0x0b31 st3 -> (8,0x072a)
;   0x0b35 st3 -> (9,0x192d)
;   0x0b39 st3 -> (9,0x194c)
;   0x0b3d st3 -> (9,0x196a)
;   0x0b41 st3 -> (8,0x07ce)
;   0x0b45 st3 -> (8,0x0862)
;   0x0b49 st3 -> (8,0x08eb)
;   0x0b4d st3 -> (8,0x0997)
;   0x0b51 st3 -> (9,0x1d11)
;   0x0b55 st3 -> (8,0x0a26)
;   0x0b59 st3 -> (9,0x1dc9)
;   0x0b5d st3 -> (9,0x2047)
;   0x0b61 st3 -> (9,0x2068)
;   0x0b65 st3 -> (9,0x20a7)
;   0x0b69 st3 -> (9,0x231a)
;   0x0b6d st3 -> (9,0x23a8)
;   0x0b71 st3 -> (9,0x2439)
;   0x0b75 st3 -> (9,0x24c7)
;   0x0b79 st3 -> (9,0x26a0)
;   0x0b7d st3 -> (9,0x2747)
;   0x0b81 st3 -> (9,0x28a2)
;   0x0b85 st3 -> (9,0x29bd)
;   0x0b89 st3 -> (9,0x2b5a)
;   0x0b8d st3 -> (9,0x2c24)
;   0x0b91 st3 -> (8,0x03b8)
;   0x0bb3 st3 -> (8,0x0bd9)
;   0x0bc5 st3 -> (8,0x0c2a)

SEG08C  ENDS
        END
