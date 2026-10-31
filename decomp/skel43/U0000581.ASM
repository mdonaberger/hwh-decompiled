; U0000581.ASM - UNLOCK.EXE ord-8 cell [0x0000,0x0581) (1409 B of 8151; seg 8 gid 0x1038, census band).
; NEAR TWIN (measured this session): fixup tables identical (235/235); data differs at 44 B in 16 clusters of the per-binary DGROUP-immediate class ([0x0048,0x004a) H=ea 11 U=d8 0a; [0x0079,0x0083); [0x009c,0x009e); [0x00bd,0x00c5); [0x00e9,0x00eb) H=f6 11 U=ea 0a; [0x00fd,0x00ff); [0x0118,0x011a); [0x0122,0x012d); [0x017c,0x0196); [0x01bd,0x01c3) H=1d 12 U=11 0b; [0x1497,0x1499) H=2e 57 U=16 4e; [0x14fb,0x14fd) H=26 12 U=1a 0b; [0x1506,0x1508); [0x1511,0x1513); [0x16b6,0x16b8); [0x1e0f,0x1e11)) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 69 fns (1E-class) 7,010 B + 14 runs 1,141 B = 8,151 checksum-true (both binaries, identical span tables); 235 fixups by-tgt 1:82 11:2 13:6 14:1 15:2 16:4 19:4 24:10 25:11 8:38 9:49 IMP:19 a:6 b:1; by-stype st2 1 / st3 234; 165 far-call sites.; 19 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 6c5044cb629065d212aff3aec7d1732d fixups 39 span 1409 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41cb class, landed); (9,*)(10,*)(19,*) real providers (landed); (11,*)(17,*)(20,*)(21,*)(22,*)(25,*)(36,*)(37,*) neighbor providers (NEW EXT43 scaffold mints this round); IMP:19 -> @OpIMP umbrellas (landed, no IMPORT.LIB rows); THREE self far-calls ([0x015b]->(8,0x1d7), [0x041c]->(8,0x11d7), [0x0deb]->(8,0x11a4)) PARKED RAW - the TLINK same-seg far-call fold defeats EMITTED (renders 90 0e e8 rel16 + drops the record); st2 (8,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG08C group in both EXE RSPs target-offset order (S43PA3H/U RETIRED - the real cells take DEF ordinal 8 by first appearance); WORD SEGDEF at the 0x0000 start; mints 1.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w3, org run 20261024-0401, lane ExeW3. WIRED-READY (parked pending the CEO's boot).

        .286

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op17_0619$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op1_4a8f$qnv:FAR
        EXTRN   @Op21_15b0$qnv:FAR
        EXTRN   @Op37_029c$qnv:FAR
        EXTRN   @Op37_15b5$qnv:FAR
        EXTRN   @Op9_0000$qnv:FAR
        EXTRN   @Op9_12d2$qnv:FAR
        EXTRN   @Op9_1336$qnv:FAR
        EXTRN   @Op9_1414$qnv:FAR
        EXTRN   @Op8_0aa1$qnv:FAR
        EXTRN   @Op8_11d7$qnv:FAR

        PUBLIC  @Op8_0352$qnv
        PUBLIC  @Op8_01d7$qnv
        PUBLIC  @Op8_03b8$qnv
        PUBLIC  @Op8_03da$qnv
        PUBLIC  @Op8_0428$qnv
        PUBLIC  @Op8_0486$qnv
        PUBLIC  @Op8_0501$qnv
        PUBLIC  @Op8_0035$qnv
        PUBLIC  @Op8_0066$qnv
        PUBLIC  @Op8_00d0$qnv
        PUBLIC  @Op8_0105$qnv
        PUBLIC  @Op8_0131$qnv
        PUBLIC  @Op8_0167$qnv
        PUBLIC  @Op8_01fd$qnv
        PUBLIC  @Op8_022a$qnv
        PUBLIC  @Op8_0289$qnv
        PUBLIC  @Op8_0323$qnv

SEG08C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG08C

FN0000:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 007h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h ; 0x0011
        DB 002h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 006h, 000h, 000h, 000h ; 0x0020
        DB 000h, 01fh, 05dh, 04dh, 0cbh                ; 0x0030
FN0035:
@Op8_0035$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0035
        DB 0c0h                                        ; 0x0040
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0041 9a +st3 -> (1,0x41cb) EMITTED
        DB 01eh, 068h, 0d8h, 00ah, 00eh, 0e8h, 0b2h, 0ffh, 083h, 0c4h ; 0x0046; e8 -> 0x0000 intra-cell
        DB 004h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0050
        CALL    FAR PTR @Op17_0619$qnv                 ; 0x005a 9a +st3 -> (17,0x0619) EMITTED
        DB 083h                                        ; 0x005f
        DB 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh          ; 0x0060
FN0066:
@Op8_0066$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0066
        DB 033h, 0c0h                                  ; 0x0070
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0072 9a +st3 -> (1,0x41cb) EMITTED
        DB 01eh, 068h, 0d8h, 00ah, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x0077
        DB 00ch, 0b9h, 011h, 000h                      ; 0x0080
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0084 9a +st3 -> (1,0x480f) EMITTED
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh    ; 0x0089
        DB 076h, 006h                                  ; 0x0090
        CALL    FAR PTR @Op17_0619$qnv                 ; 0x0092 9a +st3 -> (17,0x0619) EMITTED
        DB 083h, 0c4h, 006h, 01eh, 068h, 0d8h, 00ah, 00eh, 0e8h ; 0x0097; e8 -> 0x0000 intra-cell
        DB 05eh, 0ffh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x00a0
FN00a9:
@Op8_00a9$qnv LABEL BYTE
        PUBLIC @Op8_00a9$qnv
        DB 08ch    ; 0x00a9 (mint @Op8_00a9$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x00aa
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x00b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00b5 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0beh, 0d8h, 00ah, 0c4h          ; 0x00ba
        DB 07eh, 006h, 0fch, 0b9h, 008h, 000h, 0f3h, 0a5h, 0a4h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh, 000h ; 0x00c0
FN00d0:
@Op8_00d0$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x00d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00dc 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah, 056h, 00ah, 0c4h, 05eh, 006h, 066h, 0a1h, 0eah, 00ah, 066h, 026h, 089h, 047h, 018h ; 0x00e1
        DB 0c4h, 05eh, 006h, 026h, 088h, 057h, 01ch, 066h, 08bh, 046h, 006h, 066h, 0a3h, 0eah, 00ah, 08ah ; 0x00f0
        DB 0c2h, 01fh, 05dh, 04dh, 0cbh                ; 0x0100
FN0105:
@Op8_0105$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0105
        DB 0c0h                                        ; 0x0110
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0111 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0a1h, 0eah, 00ah, 066h, 03bh, 046h, 006h, 075h, 00dh ; 0x0116
        DB 0c4h, 01eh, 0eah, 00ah, 066h, 026h, 08bh, 047h, 018h, 066h, 0a3h, 0eah, 00ah, 01fh, 05dh, 04dh ; 0x0120
        DB 0cbh                                        ; 0x0130
FN0131:
@Op8_0131$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0131
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x013d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 01ch, 000h, 074h, 017h, 0c4h, 05eh, 006h, 066h ; 0x0142
        DB 026h, 0ffh, 077h, 01fh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01dh ; 0x0150
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x015c 9a ff ff 00 00 - st3 -> (8,0x01d7) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh    ; 0x0160
FN0167:
@Op8_0167$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0167
        DB 0d8h, 0b8h, 004h, 000h                      ; 0x0170
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0174 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 0eah, 00ah, 000h, 074h    ; 0x0179
        DB 038h, 066h, 0a1h, 0eah, 00ah, 066h, 089h, 046h, 0fah, 0c4h, 01eh, 0eah, 00ah, 066h, 026h, 08bh ; 0x0180
        DB 047h, 018h, 066h, 0a3h, 0eah, 00ah, 0c4h, 05eh, 0fah, 08bh, 046h, 006h, 026h, 089h, 047h, 01dh ; 0x0190
        DB 0c4h, 05eh, 0fah, 066h, 08bh, 046h, 008h, 066h, 026h, 089h, 047h, 01fh, 0ffh, 076h, 0fch, 0ffh ; 0x01a0
        DB 076h, 0fah, 06ah, 001h                      ; 0x01b0
        CALL    FAR PTR @Op1_4a8f$qnv                  ; 0x01b4 9a +st3 -> (1,0x4a8f) EMITTED
        DB 06ah, 000h, 01eh, 068h, 011h, 00bh, 01eh    ; 0x01b9
        DB 068h, 0eeh, 00ah                            ; 0x01c0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x01c3 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah                            ; 0x01c8
        CALL    FAR PTR @Op37_15b5$qnv                 ; 0x01cb 9a +st3 -> (37,0x15b5) EMITTED
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x01d0
FN01d7:
@Op8_01d7$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x01d7
        DB 0d8h, 033h, 0c0h                            ; 0x01e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x01e3 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 066h, 0ffh, 076h, 008h, 0ffh ; 0x01e8
        DB 076h, 006h, 00eh, 0e8h, 071h, 0ffh, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x01f0; e8 -> 0x0167 intra-cell
FN01fd:
@Op8_01fd$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x01fd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0200
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0209 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x020e
        CALL    FAR PTR @Op37_029c$qnv                 ; 0x020f 9a +st3 -> (37,0x029c) EMITTED
        DB 08bh, 0f0h, 00bh, 0f6h, 074h, 00bh, 066h, 06ah, 000h, 056h, 00eh, 0e8h ; 0x0214; e8 -> 0x01d7 intra-cell
        DB 0b5h, 0ffh, 083h, 0c4h, 006h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0220
FN022a:
@Op8_022a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x022a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0230
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0236 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h                ; 0x023b
        DB 075h, 00ch, 066h, 06ah, 000h, 06ah, 094h, 00eh, 0e8h, 08ch, 0ffh, 083h, 0c4h, 006h, 01fh, 05dh ; 0x0240; e8 -> 0x01d7 intra-cell
        DB 04dh, 0cbh                                  ; 0x0250
FN0252:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0252
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x025e 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 066h, 083h, 07eh, 006h, 000h, 075h, 019h ; 0x0263
        CALL    FAR PTR @Op21_15b0$qnv                 ; 0x026b 9a +st3 -> (21,0x15b0) EMITTED
        DB 08bh, 0f0h, 00bh, 0f6h, 075h, 003h, 0beh, 040h, 0ffh, 066h, 06ah, 000h, 056h, 00eh, 0e8h, 056h ; 0x0270; e8 -> 0x01d7 intra-cell
        DB 0ffh, 083h, 0c4h, 006h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0280
FN0289:
@Op8_0289$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0289
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0290
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0295 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 00bh, 0f6h          ; 0x029a
        DB 074h, 00bh, 066h, 06ah, 000h, 056h, 00eh, 0e8h, 02dh, 0ffh, 083h, 0c4h, 006h, 05eh, 01fh, 05dh ; 0x02a0; e8 -> 0x01d7 intra-cell
        DB 04dh, 0cbh                                  ; 0x02b0
FN02b2:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x02b2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x02be 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x02c3
        CALL    FAR PTR @Op21_15b0$qnv                 ; 0x02c4 9a +st3 -> (21,0x15b0) EMITTED
        DB 08bh, 0f0h, 00bh, 0f6h, 074h, 00bh, 066h    ; 0x02c9
        DB 06ah, 000h, 056h, 00eh, 0e8h, 000h, 0ffh, 083h, 0c4h, 006h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x02d0; e8 -> 0x01d7 intra-cell
FN02df:
        DB 08ch                                        ; 0x02df
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x02e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x02ec 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 05eh, 006h, 081h, 0fbh, 000h, 004h, 07eh, 006h, 081h, 0ebh, 000h, 004h, 0ebh, 002h ; 0x02f1
        DB 033h, 0dbh, 066h, 00fh, 0bfh, 0c3h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0bfh, 056h, 008h, 066h ; 0x0300
        DB 003h, 0c2h, 066h, 089h, 046h, 0fah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh ; 0x0310
        DB 05dh, 04dh, 0cbh                            ; 0x0320
FN0323:
@Op8_0323$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0323
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x032f 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 0c1h, 0f8h, 010h, 005h, 000h, 004h, 0c4h ; 0x0334
        DB 05eh, 00ah, 026h, 089h, 007h, 08bh, 046h, 006h, 0c4h, 05eh, 00eh, 026h, 089h, 007h, 01fh, 05dh ; 0x0340
        DB 04dh, 0cbh                                  ; 0x0350
FN0352:
@Op8_0352$qnv:                          ; = FN0352 (the SEG08C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0352
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x035e 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 015h, 068h, 01ch, 001h ; 0x0363
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x036d 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 029h, 0ffh ; 0x0372
        DB 076h, 008h, 0ffh, 076h, 006h                ; 0x0380
        CALL    FAR PTR @Op9_0000$qnv                  ; 0x0385 9a +st3 -> (9,0x0000) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h          ; 0x038a
        MOV     WORD PTR ES:[BX+2], SEG @Op8_0aa1$qnv   ; 0x0394 +st2a1 -> (8,0x0aa1) EMITTED
        DB 026h, 0c7h, 007h, 0a9h, 00ah, 0c4h, 05eh, 006h, 066h, 026h ; 0x0396
        DB 0c7h, 087h, 018h, 001h, 000h, 000h, 000h, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h ; 0x03a0
        DB 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x03b0
FN03b8:
@Op8_03b8$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x03b8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x03c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x03c4 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah    ; 0x03c9
        DB 066h, 026h, 089h, 087h, 018h, 001h, 01fh, 05dh, 04dh, 0cbh ; 0x03d0
FN03da:
@Op8_03da$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x03da
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x03e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x03e6 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h                ; 0x03eb
        DB 083h, 0bfh, 018h, 001h, 000h, 074h, 01fh, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 01ah, 001h, 026h ; 0x03f0
        DB 0ffh, 0b7h, 018h, 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 018h, 001h, 026h, 0c4h, 01fh, 026h ; 0x0400
        DB 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0410
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x041d 9a ff ff 00 00 - st3 -> (8,0x11d7) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x0421
FN0428:
@Op8_0428$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0428
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0430
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0434 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h    ; 0x0439
        DB 008h, 0ffh, 076h, 006h                      ; 0x0440
        CALL    FAR PTR @Op9_12d2$qnv                  ; 0x0444 9a +st3 -> (9,0x12d2) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0f0h, 0c4h, 05eh    ; 0x0449
        DB 006h, 066h, 026h, 083h, 0bfh, 018h, 001h, 000h, 074h, 025h, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh ; 0x0450
        DB 006h, 026h, 0ffh, 0b7h, 01ah, 001h, 026h, 0ffh, 0b7h, 018h, 001h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0460
        DB 09fh, 018h, 001h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 070h, 083h, 0c4h, 008h, 003h, 0f0h, 08bh ; 0x0470
        DB 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh          ; 0x0480
FN0486:
@Op8_0486$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0486
        DB 0b8h, 004h, 000h                            ; 0x0490
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0493 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00eh, 056h, 066h, 0ffh, 076h ; 0x0498
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h    ; 0x04a0
        CALL    FAR PTR @Op9_1336$qnv                  ; 0x04a7 9a +st3 -> (9,0x1336) EMITTED
        DB 083h, 0c4h, 00ah, 089h                      ; 0x04ac
        DB 056h, 0fch, 089h, 046h, 0fah, 08bh, 046h, 0fah, 00bh, 046h, 0fch, 075h, 036h, 0c4h, 05eh, 006h ; 0x04b0
        DB 066h, 026h, 083h, 0bfh, 018h, 001h, 000h, 074h, 02ah, 056h, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh ; 0x04c0
        DB 006h, 026h, 0ffh, 0b7h, 01ah, 001h, 026h, 0ffh, 0b7h, 018h, 001h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x04d0
        DB 09fh, 018h, 001h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 074h, 083h, 0c4h, 00ah, 089h, 056h, 0fch ; 0x04e0
        DB 089h, 046h, 0fah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x04f0
        DB 0cbh                                        ; 0x0500
FN0501:
@Op8_0501$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0501
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x050e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x0513
        DB 0ffh, 076h, 006h                            ; 0x0520
        CALL    FAR PTR @Op9_1414$qnv                  ; 0x0523 9a +st3 -> (9,0x1414) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 056h, 0fch, 089h, 046h ; 0x0528
        DB 0fah, 08bh, 046h, 0fah, 00bh, 046h, 0fch, 075h, 03bh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh ; 0x0530
        DB 018h, 001h, 000h, 074h, 02fh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0c4h ; 0x0540
        DB 05eh, 006h, 026h, 0ffh, 0b7h, 01ah, 001h, 026h, 0ffh, 0b7h, 018h, 001h, 0c4h, 05eh, 006h, 026h ; 0x0550
        DB 0c4h, 09fh, 018h, 001h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 078h, 083h, 0c4h, 00ch, 089h, 056h ; 0x0560
        DB 0fch, 089h, 046h, 0fah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0570
        DB 0cbh                                        ; 0x0580

; DEBT rows:
;   0x0394 st2 -> (8,0x0aa1)

SEG08C  ENDS
        END
