; U0836ED5.ASM - UNLOCK.EXE ord-36 cell [0x0836,0x0ed5) (1695 B of 4552; seg 36 gid 0x1118, census band).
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
; zone md5 85d5df237a68a0d1323027b6104fae6a fixups 36 span 1695 B
; DEBT CLASSES: st3 -> (1,*) CRT x49, (11,*) x1, (21,*) x4, (22,*) x1, (25,*) x8, (IMP,*) x18 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op36_* set); IMP:x18 -> @OpIMP umbrellas (IMPORT#0/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w4): TASM /ml /t; SEG36C group in both EXE RSPs target-offset order (this chain slots after the shrunk PB3 pad (SEG29C..SEG35C), before SEG37C); WORD SEGDEF at the 0x0836 start; mints 4 (the EXT43 @Op36_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w4, org run 20261024-0705, lane ExeW4. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   GETOPENFILENAME:FAR
        EXTRN   GETSAVEFILENAME:FAR
        EXTRN   MESSAGEBOX:FAR

        EXTRN   @Op1_1410$qnv:FAR
        EXTRN   @Op1_14b6$qnv:FAR
        EXTRN   @Op1_156c$qnv:FAR
        EXTRN   @Op1_15dc$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_1241$qnv:FAR
        EXTRN   @Op25_0e35$qnv:FAR
        EXTRN   @Op25_0ede$qnv:FAR
        EXTRN   @OpIMP_0000$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op36_0c32$qnv
        PUBLIC  @Op36_0c07$qnv
        PUBLIC  @Op36_0bdd$qnv
        PUBLIC  @Op36_09b8$qnv
        PUBLIC  @Op36_0985$qnv
        PUBLIC  @Op36_0836$qnv
        PUBLIC  @Op36_0c6e$qnv
        PUBLIC  @Op36_0cfe$qnv
        PUBLIC  @Op36_0de0$qnv
        PUBLIC  @Op36_0cc8$qnv
        PUBLIC  @Op36_0d34$qnv

SEG36C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG36C

@Op36_0836$qnv:                         ; = the XL1628-requested provider mint (seg 36 offset 0x0836)
FN0836:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0836
        DB 0b8h, 004h, 003h                            ; 0x0840
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 0c6h, 086h, 0fah, 0fch, 000h, 016h, 08dh, 086h ; 0x0848
        DB 0feh, 0fdh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0850
        CALL    FAR PTR @Op25_0e35$qnv                 ; 0x0859 9a +st3 -> (25,0x0e35) EMITTED
        DB 083h, 0c4h                                  ; 0x085e
        DB 008h, 016h, 08dh, 086h, 0feh, 0feh, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h, 03fh ; 0x0860; e8 -> 0x04b0 cross-cell
        DB 0fch, 083h, 0c4h, 008h, 06ah, 048h, 06ah, 000h, 01eh, 068h, 040h, 084h ; 0x0870
        CALL    FAR PTR @Op1_1410$qnv             ; 0x0047 9a +st3 -> (1,0x1410) X2942
        DB 083h, 0c4h, 008h, 066h, 0c7h, 006h, 040h, 084h, 048h, 000h, 000h, 000h ; 0x0881
        CALL    FAR PTR @Op21_1241$qnv                 ; 0x088d 9a +st3 -> (21,0x1241) EMITTED
        DB 0a3h, 044h, 084h, 08dh, 086h, 0feh, 0feh, 08ch, 016h, 04ah, 084h, 0a3h, 048h, 084h ; 0x0892
        DB 066h, 0c7h, 006h, 054h, 084h, 001h, 000h, 000h, 000h, 016h, 08dh, 086h, 0feh, 0fdh, 050h ; 0x08a0
        CALL    FAR PTR @Op1_15dc$qnv             ; 0x007a 9a +st3 -> (1,0x15dc) X2942
        DB 083h, 0c4h, 004h, 00bh, 0c0h, 076h, 00bh, 08dh, 086h, 0feh, 0fdh, 08ch ; 0x08b4
        DB 016h, 06eh, 084h, 0a3h, 06ch, 084h, 08dh, 086h, 0fah, 0fch, 08ch, 016h, 05ah, 084h, 0a3h, 058h ; 0x08c0
        DB 084h, 066h, 0c7h, 006h, 05ch, 084h, 004h, 001h, 000h, 000h, 08ch, 01eh, 06ah, 084h, 0c7h, 006h ; 0x08d0
        DB 068h, 084h, 0c1h, 00eh, 066h, 0c7h, 006h, 070h, 084h, 00ch, 018h, 000h, 000h, 0c4h, 05eh, 00eh ; 0x08e0
        DB 026h, 0c6h, 007h, 000h, 0ebh, 05eh, 016h, 08dh, 086h, 0fah, 0fch, 050h ; 0x08f0
        CALL    FAR PTR @Op1_15dc$qnv             ; 0x00c7 9a +st3 -> (1,0x15dc) X2942
        DB 083h, 0c4h, 004h, 03dh, 0ffh, 000h, 076h, 017h ; 0x0901
        CALL    FAR PTR @Op21_1241$qnv                 ; 0x0909 9a +st3 -> (21,0x1241) EMITTED
        DB 050h, 01eh                                  ; 0x090e
        DB 068h, 0f5h, 032h, 01eh, 068h, 05ch, 033h, 06ah, 010h ; 0x0910
        CALL    FAR PTR MESSAGEBOX                ; 0x00e4 9a +st3 -> USER.1 MESSAGEBOX
        DB 0ebh, 034h                                  ; 0x091e
        DB 0c4h, 05eh, 00eh, 026h, 0c6h, 007h, 001h, 0c4h, 05eh, 00eh, 026h, 0c7h, 047h, 001h, 001h, 000h ; 0x0920
        DB 0c4h, 05eh, 00eh, 066h, 026h, 0c7h, 047h, 003h, 000h, 000h, 000h, 000h, 08bh, 046h, 00eh, 005h ; 0x0930
        DB 007h, 000h, 0ffh, 076h, 010h, 050h, 016h, 08dh, 086h, 0fah, 0fch, 050h ; 0x0940
        CALL    FAR PTR @Op25_0ede$qnv                 ; 0x094c 9a +st3 -> (25,0x0ede) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 00eh, 026h, 080h, 03fh, 000h, 075h, 00dh, 01eh, 068h, 040h ; 0x0951
        DB 084h                                        ; 0x0960
        CALL    FAR PTR GETOPENFILENAME           ; 0x012c 9a +st3 -> COMMDLG.1 GETOPENFILENAME
        DB 00bh, 0c0h, 075h, 08ch, 0c4h, 05eh, 00eh, 026h, 080h, 03fh ; 0x0966
        DB 000h, 075h, 00bh, 01eh, 068h, 066h, 033h, 00eh, 0e8h, 094h, 0fbh, 083h, 0c4h, 004h, 08dh, 066h ; 0x0970; e8 -> 0x050f cross-cell
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x0980
@Op36_0985$qnv:                         ; = the XL1628-requested provider mint (seg 36 offset 0x0985)
FN0985:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0985
        DB 0c0h                                        ; 0x0990
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x015c 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh ; 0x0996
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 01eh, 068h, 076h, 033h, 090h, 00eh, 0e8h, 007h ; 0x09a0; e8 -> 0x09b8 intra-cell
        DB 000h, 083h, 0c4h, 010h, 01fh, 05dh, 04dh, 0cbh ; 0x09b0
@Op36_09b8$qnv:                         ; = the XL1628-requested provider mint (seg 36 offset 0x09b8)
FN09b8:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x09b8
        DB 08eh, 0d8h, 0b8h, 008h, 003h                ; 0x09c0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0190 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 016h, 08dh, 086h, 0f6h, 0fch          ; 0x09ca
        DB 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah    ; 0x09d0
        CALL    FAR PTR @Op25_0e35$qnv                 ; 0x09d7 9a +st3 -> (25,0x0e35) EMITTED
        DB 083h, 0c4h, 008h, 016h                      ; 0x09dc
        DB 08dh, 086h, 0fah, 0fdh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x09e0
        CALL    FAR PTR @Op25_0e35$qnv                 ; 0x09eb 9a +st3 -> (25,0x0e35) EMITTED
        DB 083h, 0c4h, 008h, 066h, 083h, 07eh, 00eh, 000h, 00fh, 084h, 083h, 000h, 0ffh, 076h, 010h, 0ffh ; 0x09f0
        DB 076h, 00eh, 016h, 08dh, 086h, 0fah, 0feh, 050h ; 0x0a00
        CALL    FAR PTR @Op1_156c$qnv             ; 0x01d3 9a +st3 -> (1,0x156c) X2942
        DB 083h, 0c4h, 008h                            ; 0x0a0d
        DB 01eh, 068h, 078h, 033h, 016h, 08dh, 086h, 0fah, 0feh, 050h ; 0x0a10
        CALL    FAR PTR @Op1_14b6$qnv             ; 0x01e5 9a +st3 -> (1,0x14b6) X2942
        DB 083h                                        ; 0x0a1f
        DB 0c4h, 008h, 016h, 08dh, 086h, 0fah, 0feh, 050h ; 0x0a20
        CALL    FAR PTR @Op1_15dc$qnv             ; 0x01f3 9a +st3 -> (1,0x15dc) X2942
        DB 083h, 0c4h, 004h                            ; 0x0a2d
        DB 08dh, 096h, 0fbh, 0feh, 003h, 0c2h, 08ch, 056h, 0fch, 089h, 046h, 0fah, 01eh, 068h, 07fh, 033h ; 0x0a30
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah          ; 0x0a40
        CALL    FAR PTR @Op1_156c$qnv             ; 0x0211 9a +st3 -> (1,0x156c) X2942
        DB 083h, 0c4h, 008h, 0ffh, 076h                ; 0x0a4b
        DB 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0a50
        CALL    FAR PTR @Op1_14b6$qnv             ; 0x0225 9a +st3 -> (1,0x14b6) X2942
        DB 083h                                        ; 0x0a5f
        DB 0c4h, 008h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0a60
        CALL    FAR PTR @Op1_15dc$qnv             ; 0x0233 9a +st3 -> (1,0x15dc) X2942
        DB 083h, 0c4h, 004h                            ; 0x0a6d
        DB 001h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c6h, 047h, 001h, 000h, 0ebh, 017h, 0ebh, 015h, 016h ; 0x0a70
        DB 08dh, 086h, 0fah, 0feh, 050h, 0ffh, 036h, 0d0h, 02fh, 0ffh, 036h, 0ceh, 02fh, 00eh, 0e8h, 01fh ; 0x0a80; e8 -> 0x04b0 cross-cell
        DB 0fah, 083h, 0c4h, 008h, 06ah, 048h, 06ah, 000h, 01eh, 068h, 040h, 084h ; 0x0a90
        CALL    FAR PTR @Op1_1410$qnv             ; 0x0267 9a +st3 -> (1,0x1410) X2942
        DB 083h, 0c4h, 008h, 066h, 0c7h, 006h, 040h, 084h, 048h, 000h, 000h, 000h ; 0x0aa1
        CALL    FAR PTR @Op21_1241$qnv                 ; 0x0aad 9a +st3 -> (21,0x1241) EMITTED
        DB 0a3h, 044h, 084h, 08dh, 086h, 0fah, 0feh, 08ch, 016h, 04ah, 084h, 0a3h, 048h, 084h ; 0x0ab2
        DB 066h, 0c7h, 006h, 054h, 084h, 001h, 000h, 000h, 000h, 016h, 08dh, 086h, 0fah, 0fdh, 050h ; 0x0ac0
        CALL    FAR PTR @Op1_15dc$qnv             ; 0x029a 9a +st3 -> (1,0x15dc) X2942
        DB 083h, 0c4h, 004h, 00bh, 0c0h, 076h, 00bh, 08dh, 086h, 0fah, 0fdh, 08ch ; 0x0ad4
        DB 016h, 06eh, 084h, 0a3h, 06ch, 084h, 08dh, 086h, 0f6h, 0fch, 08ch, 016h, 05ah, 084h, 0a3h, 058h ; 0x0ae0
        DB 084h, 066h, 0c7h, 006h, 05ch, 084h, 004h, 001h, 000h, 000h, 066h, 08bh, 046h, 00eh, 066h, 0a3h ; 0x0af0
        DB 078h, 084h, 08ch, 01eh, 06ah, 084h, 0c7h, 006h, 068h, 084h, 0c1h, 00eh, 066h, 0c7h, 006h, 070h ; 0x0b00
        DB 084h, 00eh, 088h, 000h, 000h, 0c4h, 05eh, 012h, 026h, 0c6h, 007h, 000h, 0e9h, 08ah, 000h, 0c6h ; 0x0b10
        DB 086h, 0f5h, 0fdh, 000h, 081h, 03eh, 076h, 084h, 0fch, 000h, 077h, 036h, 0c4h, 05eh, 012h, 026h ; 0x0b20
        DB 0c6h, 007h, 001h, 0c4h, 05eh, 012h, 026h, 0c7h, 047h, 001h, 001h, 000h, 0c4h, 05eh, 012h, 066h ; 0x0b30
        DB 026h, 0c7h, 047h, 003h, 000h, 000h, 000h, 000h, 08bh, 046h, 012h, 005h, 007h, 000h, 0ffh, 076h ; 0x0b40
        DB 014h, 050h, 016h, 08dh, 086h, 0f6h, 0fch, 050h ; 0x0b50
        CALL    FAR PTR @Op25_0ede$qnv                 ; 0x0b58 9a +st3 -> (25,0x0ede) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x0b5d
        DB 0ebh, 047h, 066h, 0c7h, 006h, 068h, 084h, 000h, 000h, 000h, 000h, 0beh, 0fbh, 000h, 08ah, 082h ; 0x0b60
        DB 0f5h, 0fch, 098h, 03dh, 02eh, 000h, 074h, 006h, 0c6h, 082h, 0f6h, 0fch, 02eh, 046h, 0ffh, 076h ; 0x0b70
        DB 010h, 0ffh, 076h, 00eh, 016h, 08dh, 086h, 0f6h, 0fch, 003h, 0c6h, 050h ; 0x0b80
        CALL    FAR PTR @Op1_156c$qnv             ; 0x0357 9a +st3 -> (1,0x156c) X2942
        DB 083h, 0c4h, 008h                            ; 0x0b91
        CALL    FAR PTR @Op21_1241$qnv                 ; 0x0b94 9a +st3 -> (21,0x1241) EMITTED
        DB 050h, 01eh, 068h, 082h, 033h, 01eh, 068h    ; 0x0b99
        DB 0c7h, 033h, 06ah, 010h                      ; 0x0ba0
        CALL    FAR PTR MESSAGEBOX                ; 0x036f 9a +st3 -> USER.1 MESSAGEBOX
        DB 0c4h, 05eh, 012h, 026h, 080h, 03fh, 000h    ; 0x0ba9
        DB 075h, 00fh, 01eh, 068h, 040h, 084h          ; 0x0bb0
        CALL    FAR PTR GETSAVEFILENAME           ; 0x0381 9a +st3 -> COMMDLG.2 GETSAVEFILENAME
        DB 00bh, 0c0h, 00fh, 085h, 05eh                ; 0x0bbb
        DB 0ffh, 0c4h, 05eh, 012h, 026h, 080h, 03fh, 000h, 075h, 00bh, 01eh, 068h, 0d7h, 033h, 00eh, 0e8h ; 0x0bc0; e8 -> 0x050f cross-cell
        DB 03dh, 0f9h, 083h, 0c4h, 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0bd0
@Op36_0bdd$qnv:                         ; = the XL1628-requested provider mint (seg 36 offset 0x0bdd)
FN0bdd:
        DB 08ch, 0d0h, 090h                            ; 0x0bdd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0be0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03b4 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h                                  ; 0x0bee
        DB 012h, 0ffh, 076h, 010h, 0ffh, 036h, 0d0h, 02fh, 0ffh, 036h, 0ceh, 02fh, 00eh, 0e8h, 009h, 0fch ; 0x0bf0; e8 -> 0x0809 cross-cell
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x0c00
@Op36_0c07$qnv:                         ; = the XL1628-requested provider mint (seg 36 offset 0x0c07)
FN0c07:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0c07
        DB 0d8h, 033h, 0c0h                            ; 0x0c10
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03de 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 06ah ; 0x0c18
        DB 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h, 05ah, 0fdh, 083h, 0c4h, 00ch, 01fh, 05dh ; 0x0c20; e8 -> 0x0985 intra-cell
        DB 04dh, 0cbh                                  ; 0x0c30
FN0c32:
@Op36_0c32$qnv:                          ; = FN0C32 (the SEG36C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0c32
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0409 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 002h, 0c4h, 05eh, 006h ; 0x0c43
        DB 08bh, 046h, 00eh, 026h, 089h, 047h, 006h, 0c4h, 05eh, 006h, 08bh, 046h, 00ch, 026h, 089h, 007h ; 0x0c50
        DB 0c4h, 05eh, 006h, 08bh, 046h, 010h, 026h, 089h, 047h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x0c60
FN0c6e:
@Op36_0c6e$qnv:                          ; = FN0C6E (the SEG36C wiring public)
        DB 08ch, 0d0h                                  ; 0x0c6e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0c70
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0445 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h                                        ; 0x0c7f
        DB 05eh, 006h, 026h, 08bh, 047h, 002h, 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 002h, 075h, 033h, 0c4h ; 0x0c80
        DB 05eh, 006h, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 006h, 075h, 023h, 0c4h ; 0x0c90
        DB 05eh, 006h, 026h, 08bh, 007h, 0c4h, 05eh, 00ah, 026h, 03bh, 007h, 075h, 015h, 0c4h, 05eh, 006h ; 0x0ca0
        DB 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 004h, 075h, 005h, 0b8h, 001h, 000h ; 0x0cb0
        DB 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x0cc0
FN0cc8:
@Op36_0cc8$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0cc8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0cd0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x049f 9a +st3 -> (1,0x41cb) X2942
        DB 08bh, 056h, 00ah, 08bh, 04eh, 00ch, 0c4h    ; 0x0cd9
        DB 05eh, 006h, 026h, 001h, 057h, 002h, 0c4h, 05eh, 006h, 026h, 029h, 057h, 006h, 0c4h, 05eh, 006h ; 0x0ce0
        DB 026h, 001h, 00fh, 0c4h, 05eh, 006h, 026h, 029h, 04fh, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x0cf0
FN0cfe:
@Op36_0cfe$qnv:                          ; = FN0CFE (the SEG36C wiring public)
        DB 08ch, 0d0h                                  ; 0x0cfe
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0d00
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x04d5 9a +st3 -> (1,0x41cb) X2942
        DB 08bh                                        ; 0x0d0f
        DB 056h, 00ah, 08bh, 04eh, 00ch, 0c4h, 05eh, 006h, 026h, 001h, 057h, 002h, 0c4h, 05eh, 006h, 026h ; 0x0d10
        DB 001h, 057h, 006h, 0c4h, 05eh, 006h, 026h, 001h, 00fh, 0c4h, 05eh, 006h, 026h, 001h, 04fh, 004h ; 0x0d20
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0d30
FN0d34:
@Op36_0d34$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0d34
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x050b 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 002h, 0c4h, 05eh, 00ah, 026h ; 0x0d45
        DB 03bh, 047h, 002h, 07dh, 009h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 002h, 0ebh, 007h, 0c4h, 05eh ; 0x0d50
        DB 00ah, 026h, 08bh, 047h, 002h, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 002h, 0c4h, 05eh, 006h, 026h ; 0x0d60
        DB 08bh, 047h, 006h, 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 006h, 07eh, 009h, 0c4h, 05eh, 006h, 026h ; 0x0d70
        DB 08bh, 047h, 006h, 0ebh, 007h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 00eh, 026h ; 0x0d80
        DB 089h, 047h, 006h, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 0c4h, 05eh, 00ah, 026h, 03bh, 007h, 07dh ; 0x0d90
        DB 008h, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 0ebh, 006h, 0c4h, 05eh, 00ah, 026h, 08bh, 007h, 0c4h ; 0x0da0
        DB 05eh, 00eh, 026h, 089h, 007h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00ah, 026h ; 0x0db0
        DB 03bh, 047h, 004h, 07eh, 009h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h, 0ebh, 007h, 0c4h, 05eh ; 0x0dc0
        DB 00ah, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x0dd0
FN0de0:
@Op36_0de0$qnv:                          ; = FN0DE0 (the SEG36C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0de0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x05b7 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 002h, 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 002h ; 0x0df1
        DB 07eh, 009h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 002h, 0ebh, 007h, 0c4h, 05eh, 00ah, 026h, 08bh ; 0x0e00
        DB 047h, 002h, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 002h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 006h ; 0x0e10
        DB 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 006h, 07dh, 009h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 006h ; 0x0e20
        DB 0ebh, 007h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 006h ; 0x0e30
        DB 0c4h, 05eh, 006h, 026h, 08bh, 007h, 0c4h, 05eh, 00ah, 026h, 03bh, 007h, 07eh, 008h, 0c4h, 05eh ; 0x0e40
        DB 006h, 026h, 08bh, 007h, 0ebh, 006h, 0c4h, 05eh, 00ah, 026h, 08bh, 007h, 0c4h, 05eh, 00eh, 026h ; 0x0e50
        DB 089h, 007h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00ah, 026h, 03bh, 047h, 004h ; 0x0e60
        DB 07dh, 009h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h, 0ebh, 007h, 0c4h, 05eh, 00ah, 026h, 08bh ; 0x0e70
        DB 047h, 004h, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 004h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 006h ; 0x0e80
        DB 0c4h, 05eh, 00eh, 026h, 03bh, 047h, 002h, 07eh, 00fh, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 004h ; 0x0e90
        DB 0c4h, 05eh, 00eh, 026h, 03bh, 007h, 07fh, 026h, 0c4h, 05eh, 00eh, 006h, 0c4h, 076h, 00eh, 033h ; 0x0ea0
        DB 0c0h, 026h, 089h, 004h, 007h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 006h ; 0x0eb0
        DB 0c4h, 05eh, 00eh, 026h, 089h, 047h, 002h, 0b0h, 000h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b0h, 001h ; 0x0ec0
        DB 05eh, 01fh, 05dh, 04dh, 0cbh                ; 0x0ed0

SEG36C  ENDS
        END
