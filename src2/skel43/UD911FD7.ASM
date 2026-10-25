; UD911FD7.ASM - UNLOCK.EXE ord-8 cell [0x1d91,0x1fd7) (582 B of 8151; seg 8 gid 0x1038, census band).
; NEAR TWIN (measured this session): fixup tables identical (235/235); data differs at 44 B in 16 clusters of the per-binary DGROUP-immediate class ([0x0048,0x004a) H=ea 11 U=d8 0a; [0x0079,0x0083); [0x009c,0x009e); [0x00bd,0x00c5); [0x00e9,0x00eb) H=f6 11 U=ea 0a; [0x00fd,0x00ff); [0x0118,0x011a); [0x0122,0x012d); [0x017c,0x0196); [0x01bd,0x01c3) H=1d 12 U=11 0b; [0x1497,0x1499) H=2e 57 U=16 4e; [0x14fb,0x14fd) H=26 12 U=1a 0b; [0x1506,0x1508); [0x1511,0x1513); [0x16b6,0x16b8); [0x1e0f,0x1e11)) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 69 fns (1E-class) 7,010 B + 14 runs 1,141 B = 8,151 checksum-true (both binaries, identical span tables); 235 fixups by-tgt 1:82 11:2 13:6 14:1 15:2 16:4 19:4 24:10 25:11 8:38 9:49 IMP:19 a:6 b:1; by-stype st2 1 / st3 234; 165 far-call sites.; 19 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 1c98f65780f3afa7a81abd363f4c8abe fixups 8 span 582 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41cb class, landed); (9,*)(10,*)(19,*) real providers (landed); (11,*)(17,*)(20,*)(21,*)(22,*)(25,*)(36,*)(37,*) neighbor providers (NEW EXT43 scaffold mints this round); IMP:19 -> @OpIMP umbrellas (landed, no IMPORT.LIB rows); THREE self far-calls ([0x015b]->(8,0x1d7), [0x041c]->(8,0x11d7), [0x0deb]->(8,0x11a4)) PARKED RAW - the TLINK same-seg far-call fold defeats EMITTED (renders 90 0e e8 rel16 + drops the record); st2 (8,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG08C group in both EXE RSPs target-offset order (S43PA3H/U RETIRED - the real cells take DEF ordinal 8 by first appearance); BYTE SEGDEF at the 0x1d91 start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w3, org run 20261024-0401, lane ExeW3. WIRED-READY (parked pending the CEO's boot).

        .286

        EXTRN   @Op10_17a2$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op37_147c$qnv:FAR

SEG08C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG08C

FN1d91:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1d91
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1d9d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09dh, 000h, 0c4h, 05eh, 00ah, 026h, 03bh ; 0x1da2
        DB 007h, 075h, 024h, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09fh, 000h, 0c4h, 05eh, 00ah, 026h, 03bh ; 0x1db0
        DB 047h, 002h, 075h, 013h, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 0a1h, 000h, 0c4h, 05eh, 00ah, 026h ; 0x1dc0
        DB 03bh, 047h, 004h, 00fh, 084h, 07fh, 000h, 08bh, 046h, 006h, 005h, 09dh, 000h, 0ffh, 076h, 008h ; 0x1dd0
        DB 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0b9h, 006h, 000h ; 0x1de0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x1dea 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h                                        ; 0x1def
        DB 05eh, 006h, 026h, 0c4h, 05fh, 030h, 006h, 0c4h, 076h, 006h, 026h, 08bh, 044h, 042h, 06bh, 0c0h ; 0x1df0
        DB 00ah, 003h, 0d8h, 007h, 026h, 083h, 07fh, 002h, 000h, 074h, 01ah, 06ah, 001h, 01eh, 068h, 022h ; 0x1e00
        DB 00bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh ; 0x1e10
        DB 05fh, 074h, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 030h, 053h, 006h, 0c4h, 05eh ; 0x1e20
        DB 006h, 026h, 08bh, 057h, 042h, 06bh, 0d2h, 00ah, 003h, 0c2h, 005h, 004h, 000h, 007h, 05bh, 026h ; 0x1e30
        DB 0ffh, 077h, 032h, 050h, 08bh, 046h, 006h, 005h, 09dh, 000h, 0ffh, 076h, 008h, 050h, 0b9h, 006h ; 0x1e40
        DB 000h                                        ; 0x1e50
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x1e51 9a +st3 -> (1,0x480f) EMITTED
        DB 05eh, 01fh, 05dh, 04dh, 0cbh                ; 0x1e56
FN1e5b:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x1e5b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1e60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1e67 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 012h, 0ffh                      ; 0x1e6c
        DB 076h, 010h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h ; 0x1e70
        DB 0ffh, 05fh, 078h, 083h, 0c4h, 008h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh ; 0x1e80
        DB 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 074h ; 0x1e90
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh    ; 0x1ea0
FN1ea7:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1ea7
        DB 0d8h, 033h, 0c0h                            ; 0x1eb0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1eb3 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 0bfh, 0a5h, 000h ; 0x1eb8
        DB 001h, 075h, 01ch, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0a5h, 000h, 002h, 000h, 0c4h, 05eh, 006h ; 0x1ec0
        DB 026h, 08bh, 047h, 018h, 048h, 0c4h, 05eh, 006h, 026h, 089h, 087h, 0a3h, 000h, 0ebh, 048h, 0c4h ; 0x1ed0
        DB 05eh, 006h, 026h, 083h, 0bfh, 0a5h, 000h, 000h, 074h, 03dh, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; 0x1ee0
        DB 018h, 048h, 0c4h, 05eh, 006h, 026h, 089h, 087h, 0a3h, 000h, 06ah, 01eh ; 0x1ef0
        CALL    FAR PTR @Op37_147c$qnv                 ; 0x1efc 9a +st3 -> (37,0x147c) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 018h, 0c4h, 05eh, 006h, 026h, 02bh ; 0x1f01
        DB 047h, 022h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h ; 0x1f10
        DB 026h, 0ffh, 05fh, 064h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x1f20
FN1f2b:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x1f2b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1f30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1f37 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah                      ; 0x1f3c
        DB 0c4h, 05eh, 006h, 026h, 083h, 0bfh, 0a5h, 000h, 000h, 074h, 071h, 0c4h, 05eh, 006h, 026h, 083h ; 0x1f40
        DB 0bfh, 0a5h, 000h, 001h, 074h, 066h, 08bh, 0c6h, 03dh, 005h, 001h, 074h, 01fh, 07fh, 011h, 03dh ; 0x1f50
        DB 0feh, 0ffh, 074h, 040h, 03dh, 01bh, 000h, 074h, 047h, 03dh, 003h, 001h, 074h, 01ah, 0ebh, 04ch ; 0x1f60
        DB 03dh, 007h, 001h, 074h, 013h, 03dh, 009h, 001h, 074h, 02ah, 0ebh, 040h, 0c4h, 05eh, 006h, 026h ; 0x1f70
        DB 0c7h, 087h, 0a5h, 000h, 003h, 000h, 0ebh, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0a5h, 000h ; 0x1f80
        DB 004h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 018h, 048h, 0c4h, 05eh, 006h, 026h, 089h, 087h ; 0x1f90
        DB 0a3h, 000h, 0ebh, 018h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0a5h, 000h, 001h, 000h, 0ebh, 00ch ; 0x1fa0
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0a5h, 000h, 000h, 000h, 0ebh, 000h, 08ah, 046h, 00eh, 050h ; 0x1fb0
        DB 0ffh, 076h, 00ch, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1fc0
        CALL    FAR PTR @Op10_17a2$qnv                 ; 0x1fca 9a +st3 -> (10,0x17a2) EMITTED
        DB 083h                                        ; 0x1fcf
        DB 0c4h, 00ah, 05eh, 01fh, 05dh, 04dh, 0cbh    ; 0x1fd0

SEG08C  ENDS
        END
