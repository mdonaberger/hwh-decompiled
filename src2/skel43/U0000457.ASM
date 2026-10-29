; U0000457.ASM - UNLOCK.EXE ord-36 cell [0x0000,0x0457) (1111 B of 4552; seg 36 gid 0x1118, census band).
; NEAR TWIN (re-measured this round, the exe_twin.py law): equal len 4,552; fixup tables IDENTICAL (81/81); data differs at 180 B in 64 clusters of the per-binary DGROUP-immediate class (
;         [0x005f,0x0061) [0x0232,0x0234) [0x0532,0x0534) [0x0570,0x0572)
;         [0x057b,0x057d) [0x0586,0x0588) [0x0591,0x0593) [0x059c,0x059e)
;         [0x05a7,0x05a9) [0x05b2,0x05b4) [0x05bd,0x05bf) [0x05c8,0x05ca)
;         [0x05d3,0x05d5) [0x05de,0x05e0) [0x05e9,0x05eb) [0x05f4,0x05f6)
;         [0x05ff,0x0601) [0x060a,0x060c) [0x0615,0x0617) [0x0620,0x0622)
;         [0x062b,0x062d) [0x0636,0x0638) [0x0641,0x0643) [0x064c,0x064e)
;         [0x0657,0x0659) [0x0662,0x0664) [0x066d,0x066f) [0x0678,0x067a)
;         [0x0682,0x0684) [0x068c,0x068e) [0x0696,0x0698) [0x06a0,0x06a2)
;         [0x06aa,0x06ac) [0x06b4,0x06b6) [0x06be,0x06c0) [0x06c8,0x06ca)
;         [0x06d2,0x06d4) [0x06dc,0x06de) [0x06e6,0x06e8) [0x06f0,0x06f2)
;         [0x0700,0x0702) [0x0828,0x082a) [0x087a,0x087c) [0x0887,0x0889)
;         [0x0893,0x08a5) [0x08c1,0x08e9) [0x0911,0x0917) [0x095f,0x0961)
;         [0x0975,0x0977) [0x09aa,0x09ac) [0x0a12,0x0a14) [0x0a3e,0x0a40)
;         [0x0a87,0x0a8d) [0x0a9a,0x0a9c) [0x0aa7,0x0aa9) [0x0ab3,0x0ac5)
;         [0x0ae1,0x0af6) [0x0b00,0x0b11) [0x0b26,0x0b28) [0x0b65,0x0b67)
;         [0x0b9c,0x0ba2) [0x0bb4,0x0bb6) [0x0bcc,0x0bce) [0x0bf6,0x0bfc)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 34 fns (1E-class) 3,732 B + 7 runs 820 B = 4,552 checksum-true (both binaries, identical span tables); 81 fixups by-tgt 1:49 11:1 21:4 22:1 25:8 IMP:18; by-stype st3 81; 81 far-call sites.; 18 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 dbc54c2023e7f99b2b5f2d4b5a1ae953 fixups 29 span 1111 B
; DEBT CLASSES: st3 -> (1,*) CRT x49, (11,*) x1, (21,*) x4, (22,*) x1, (25,*) x8, (IMP,*) x18 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op36_* set); IMP:x18 -> @OpIMP umbrellas (IMPORT#0/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w4): TASM /ml /t; SEG36C group in both EXE RSPs target-offset order (this chain slots after the shrunk PB3 pad (SEG29C..SEG35C), before SEG37C); WORD SEGDEF at the 0x0000 start; mints 7 (the EXT43 @Op36_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w4, org run 20261024-0705, lane ExeW4. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   OPENFILE:FAR
        EXTRN   _HREAD:FAR
        EXTRN   _LCLOSE:FAR
        EXTRN   _LCREAT:FAR
        EXTRN   _LLSEEK:FAR
        EXTRN   _LOPEN:FAR

        EXTRN   @Op1_14b6$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_021a$qnv:FAR
        EXTRN   @Op25_0d2e$qnv:FAR
        EXTRN   @Op25_0e35$qnv:FAR
        EXTRN   @Op25_0ede$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR

        PUBLIC  @Op36_0158$qnv
        PUBLIC  @Op36_01fd$qnv
        PUBLIC  @Op36_0256$qnv
        PUBLIC  @Op36_027d$qnv
        PUBLIC  @Op36_0312$qnv
        PUBLIC  @Op36_03a2$qnv
        PUBLIC  @Op36_03f2$qnv
        PUBLIC  @Op36_009e$qnv
        PUBLIC  @Op36_00d6$qnv
        PUBLIC  @Op36_01ad$qnv

SEG36C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG36C

FN0000:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 000h, 001h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 01fh, 0c4h, 05eh, 006h, 026h, 080h, 03fh, 000h ; 0x0012
        DB 074h, 016h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 016h, 0ffh, 076h, 014h ; 0x0020
        CALL    FAR PTR @Op25_0ede$qnv                 ; 0x002e 9a +st3 -> (25,0x0ede) EMITTED
        DB 083h, 0c4h, 008h, 0ebh, 01ch, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0ffh, 076h ; 0x0033
        DB 00ah                                        ; 0x0040
        CALL    FAR PTR @Op22_021a$qnv                 ; 0x0041 9a +st3 -> (22,0x021a) EMITTED
        DB 083h, 0c4h, 006h, 00ah, 0c0h, 075h, 007h, 0c4h, 05eh, 014h ; 0x0046
        DB 026h, 0c6h, 007h, 000h, 0c4h, 05eh, 014h, 026h, 080h, 03fh, 000h, 074h, 012h, 01eh, 068h, 0d2h ; 0x0050
        DB 02fh, 0ffh, 076h, 016h, 0ffh, 076h, 014h    ; 0x0060
        CALL    FAR PTR @Op1_14b6$qnv             ; 0x0068 9a +st3 -> (1,0x14b6) X2942
        DB 083h, 0c4h, 008h, 016h                      ; 0x006c
        DB 08dh, 086h, 0feh, 0feh, 050h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x0070
        CALL    FAR PTR @Op25_0e35$qnv                 ; 0x007b 9a +st3 -> (25,0x0e35) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 086h, 0feh, 0feh, 050h, 0ffh, 076h, 016h, 0ffh, 076h, 014h ; 0x0080
        CALL    FAR PTR @Op1_14b6$qnv             ; 0x0090 9a +st3 -> (1,0x14b6) X2942
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0094
FN009e:
@Op36_009e$qnv:
        DB 08ch, 0d0h                                  ; 0x009e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x00a0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00ab 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh                                        ; 0x00af
        DB 076h, 00ch, 0ffh, 076h, 00ah, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 006h, 000h, 0ffh, 076h ; 0x00b0
        DB 008h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 037h, 066h, 06ah, 000h, 00eh, 0e8h, 031h, 0ffh, 083h ; 0x00c0; e8 -> 0x0000 intra-cell
        DB 0c4h, 012h, 01fh, 05dh, 04dh, 0cbh          ; 0x00d0
FN00d6:
@Op36_00d6$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x00d6
        DB 0b8h, 08ah, 001h                            ; 0x00e0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00e4 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 010h, 08bh, 046h, 006h, 026h, 089h ; 0x00e8
        DB 007h, 0c4h, 05eh, 010h, 066h, 08bh, 046h, 008h, 066h, 026h, 089h, 047h, 002h, 0ffh, 076h, 00eh ; 0x00f0
        DB 0ffh, 076h, 00ch, 08bh, 046h, 010h, 005h, 006h, 000h, 0ffh, 076h, 012h, 050h ; 0x0100
        CALL    FAR PTR @Op25_0d2e$qnv                 ; 0x010d 9a +st3 -> (25,0x0d2e) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 086h, 0fch, 0feh, 050h, 0ffh, 076h, 012h, 0ffh, 076h ; 0x0112
        DB 010h, 00eh, 0e8h, 079h, 0ffh, 083h, 0c4h, 008h, 016h, 08dh, 086h, 0fch, 0feh, 050h, 016h, 08dh ; 0x0120; e8 -> 0x009e intra-cell
        DB 086h, 074h, 0feh, 050h, 068h, 000h, 040h    ; 0x0130
        CALL    FAR PTR OPENFILE                  ; 0x0138 9a +st3 -> KERNEL.74 OPENFILE
        DB 089h, 046h, 0fch, 083h                      ; 0x013c
        DB 07eh, 0fch, 0ffh, 075h, 00ah, 0b8h, 0d5h, 0ffh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h ; 0x0140
        DB 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0150
FN0158:
@Op36_0158$qnv:                          ; = FN0158 (the SEG36C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0158
        DB 08eh, 0d8h, 0b8h, 000h, 001h                ; 0x0160
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0166 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 016h, 08dh, 086h, 0feh, 0feh          ; 0x016a
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 023h, 0ffh, 083h, 0c4h, 008h, 016h, 08dh ; 0x0170; e8 -> 0x009e intra-cell
        DB 086h, 0feh, 0feh, 050h, 06ah, 000h          ; 0x0180
        CALL    FAR PTR _LCREAT                   ; 0x0187 9a +st3 -> KERNEL.83 _LCREAT
        DB 08bh, 0f0h, 083h, 0feh, 0ffh                ; 0x018b
        DB 074h, 010h, 056h                            ; 0x0190
        CALL    FAR PTR _LCLOSE                   ; 0x0194 9a +st3 -> KERNEL.81 _LCLOSE
        DB 033h, 0c0h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0198
        DB 04dh, 0cbh, 0b8h, 0d5h, 0ffh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x01a0
FN01ad:
@Op36_01ad$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x01ad
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 08ah, 001h ; 0x01b0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01bb 9a +st3 -> (1,0x41cb) X2942
        DB 016h                                        ; 0x01bf
        DB 08dh, 086h, 0fch, 0feh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0cfh, 0feh, 083h ; 0x01c0; e8 -> 0x009e intra-cell
        DB 0c4h, 008h, 016h, 08dh, 086h, 0fch, 0feh, 050h, 016h, 08dh, 086h, 074h, 0feh, 050h, 068h, 000h ; 0x01d0
        DB 002h                                        ; 0x01e0
        CALL    FAR PTR OPENFILE                  ; 0x01e2 9a +st3 -> KERNEL.74 OPENFILE
        DB 089h, 046h, 0fch, 083h, 07eh, 0fch, 0ffh, 075h, 005h, 0b8h ; 0x01e6
        DB 0d5h, 0ffh, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x01f0
FN01fd:
@Op36_01fd$qnv:                          ; = FN01FD (the SEG36C wiring public)
        DB 08ch, 0d0h, 090h                            ; 0x01fd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 000h, 001h ; 0x0200
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x020b 9a +st3 -> (1,0x41cb) X2942
        DB 016h                                        ; 0x020f
        DB 08dh, 086h, 0feh, 0feh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 07fh, 0feh, 083h ; 0x0210; e8 -> 0x009e intra-cell
        DB 0c4h, 008h, 016h, 08dh, 086h, 0feh, 0feh, 050h, 08ah, 046h, 00ah, 098h, 003h, 0c0h, 08bh, 0d8h ; 0x0220
        DB 0ffh, 0b7h, 0c4h, 02fh                      ; 0x0230
        CALL    FAR PTR _LOPEN                    ; 0x0235 9a +st3 -> KERNEL.85 _LOPEN
        DB 0c4h, 05eh, 00ch, 026h, 089h, 007h, 0c4h    ; 0x0239
        DB 05eh, 00ch, 026h, 083h, 03fh, 0ffh, 075h, 005h, 0b8h, 0d5h, 0ffh, 0ebh, 002h, 033h, 0c0h, 08dh ; 0x0240
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x0250
FN0256:
@Op36_0256$qnv:                          ; = FN0256 (the SEG36C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0256
        DB 033h, 0c0h                                  ; 0x0260
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0263 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 006h, 083h, 0feh, 0ffh, 074h, 006h ; 0x0267
        DB 056h                                        ; 0x0270
        CALL    FAR PTR _LCLOSE                   ; 0x0272 9a +st3 -> KERNEL.81 _LCLOSE
        DB 033h, 0c0h, 05eh, 01fh, 05dh, 04dh, 0cbh    ; 0x0276
FN027d:
@Op36_027d$qnv:                          ; = FN027D (the SEG36C wiring public)
        DB 08ch, 0d0h, 090h                            ; 0x027d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0280
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x028b 9a +st3 -> (1,0x41cb) X2942
        DB 056h                                        ; 0x028f
        DB 08bh, 076h, 006h, 083h, 0feh, 0ffh, 074h, 06fh, 056h, 066h, 06ah, 000h, 06ah, 001h ; 0x0290
        CALL    FAR PTR _LLSEEK                   ; 0x029f 9a +st3 -> KERNEL.84 _LLSEEK
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 0ffh, 075h, 002h ; 0x02a3
        DB 0ebh, 035h, 056h, 066h, 06ah, 000h, 06ah, 002h ; 0x02b0
        CALL    FAR PTR _LLSEEK                   ; 0x02b9 9a +st3 -> KERNEL.84 _LLSEEK
        DB 089h, 056h, 0f8h                            ; 0x02bd
        DB 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 0ffh, 075h, 002h, 0ebh, 01bh, 056h, 066h, 0ffh, 076h ; 0x02c0
        DB 0fah, 06ah, 000h                            ; 0x02d0
        CALL    FAR PTR _LLSEEK                   ; 0x02d4 9a +st3 -> KERNEL.84 _LLSEEK
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h ; 0x02d8
        DB 010h, 066h, 083h, 0f8h, 0ffh, 075h, 00bh, 0b8h, 0dch, 0ffh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x02e0
        DB 04dh, 0cbh, 0c4h, 05eh, 008h, 066h, 08bh, 046h, 0f6h, 066h, 026h, 089h, 007h, 033h, 0c0h, 05eh ; 0x02f0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0dah, 0ffh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0300
        DB 04dh, 0cbh                                  ; 0x0310
FN0312:
@Op36_0312$qnv:                          ; = FN0312 (the SEG36C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0312
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0320 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 076h, 006h, 08bh, 07eh, 008h, 083h, 0feh, 0ffh, 074h ; 0x0324
        DB 065h, 083h, 0ffh, 001h, 075h, 004h, 033h, 0c0h, 0ebh, 00dh, 083h, 0ffh, 003h, 075h, 005h, 0b8h ; 0x0330
        DB 001h, 000h, 0ebh, 003h, 0b8h, 002h, 000h, 089h, 046h, 0fch, 056h, 066h, 0ffh, 076h, 00ah, 0ffh ; 0x0340
        DB 076h, 0fch                                  ; 0x0350
        CALL    FAR PTR _LLSEEK                   ; 0x0353 9a +st3 -> KERNEL.84 _LLSEEK
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h ; 0x0357
        DB 066h, 083h, 0f8h, 0ffh, 075h, 025h, 083h, 07eh, 0fch, 002h, 075h, 013h, 066h, 083h, 07eh, 00ah ; 0x0360
        DB 000h, 07eh, 00ch, 0b8h, 0d9h, 0ffh, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x0370
        DB 0d8h, 0ffh, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 05fh, 05eh, 08dh ; 0x0380
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0dah, 0ffh, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0390
        DB 04dh, 0cbh                                  ; 0x03a0
FN03a2:
@Op36_03a2$qnv:                          ; = FN03A2 (the SEG36C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x03a2
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03af 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 006h, 083h, 0feh, 0ffh, 074h, 02eh, 056h, 066h, 06ah, 000h ; 0x03b3
        DB 06ah, 001h                                  ; 0x03c0
        CALL    FAR PTR _LLSEEK                   ; 0x03c3 9a +st3 -> KERNEL.84 _LLSEEK
        DB 0c4h, 05eh, 008h, 026h, 089h, 057h, 002h, 026h, 089h ; 0x03c7
        DB 007h, 0c4h, 05eh, 008h, 066h, 026h, 083h, 03fh, 0ffh, 075h, 008h, 0b8h, 0dch, 0ffh, 05eh, 01fh ; 0x03d0
        DB 05dh, 04dh, 0cbh, 033h, 0c0h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0dah, 0ffh, 05eh, 01fh, 05dh ; 0x03e0
        DB 04dh, 0cbh                                  ; 0x03f0
FN03f2:
@Op36_03f2$qnv:                          ; = FN03F2 (the SEG36C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x03f2
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0400 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0c4h, 05eh, 008h ; 0x0404
        DB 066h, 026h, 0ffh, 037h                      ; 0x0410
        CALL    FAR PTR _HREAD                    ; 0x0415 9a +st3 -> KERNEL.349 _HREAD
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h    ; 0x0419
        DB 083h, 07eh, 0fah, 0ffh, 075h, 005h, 0b8h, 0dch, 0ffh, 0ebh, 014h, 0c4h, 05eh, 008h, 066h, 026h ; 0x0420
        DB 08bh, 007h, 066h, 03bh, 046h, 0fah, 074h, 005h, 0b8h, 0d9h, 0ffh, 0ebh, 002h, 033h, 0c0h, 089h ; 0x0430
        DB 046h, 0f8h, 0c4h, 05eh, 008h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 007h, 08bh, 046h, 0f8h ; 0x0440
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0450

SEG36C  ENDS
        END
