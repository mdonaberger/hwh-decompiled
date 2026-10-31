; T0878D13.ASM - MAIN16.DLL ord-24 cell [0x0878,0x0d13) (1179 B of 3947; seg 24 gid 0x10b8, sprite/actor_manager.cpp band (atlas 1 file)).
; SINGLE-BINARY (MAIN16.DLL only).
; Segment census: 28 fns (armed-entry) 3,234 B + 10 runs 713 B = 3,947 checksum-true; 196 fixups by-tgt 1:48 13:6 23:3 24:66(self) 25:2 29:7 34:8 4:11 5:2 51:4 55:6 57:28 7:5; 110 far-call sites (masked 440); head block family ==ord-28/31.
; zone md5 1110c4ee5ac1028e276c50aa05caa93c fixups 65 span 1179 B
; DEBT CLASSES: st3 -> (1,*)x48 CRT scaffold; (57,*)x28 DGROUP EH/base (G2 rebind); (4,*)x11 TD pool (TDPSTUB); (34,*)(29,*)(13,*)(55,*)(7,*)(51,*)(23,*)(25,*)(5,*) neighbor providers; (24,*)x66 SELF = PUBLIC @Op24_<off>$qnv at wiring.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG24C group in S27 RSPs target-offset order; WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.
; MINTS 092-mintall16 (fn=8, data=0; the 114-name carrier-vacate mint, iso-true):
;   @Op24_0947$qnv@0xcf (iso-true 0018:0947)
;   @Op24_09e9$qnv@0x171 (iso-true 0018:09e9)
;   @Op24_0ad0$qnv@0x258 (iso-true 0018:0ad0)
;   @Op24_0b27$qnv@0x2af (iso-true 0018:0b27)
;   @Op24_0b93$qnv@0x31b (iso-true 0018:0b93)
;   @Op24_0c20$qnv@0x3a8 (iso-true 0018:0c20)
;   @Op24_0c62$qnv@0x3ea (iso-true 0018:0c62)
;   @Op24_0cba$qnv@0x442 (iso-true 0018:0cba)

        .286

        EXTRN   @Op1_3bea$qnv:FAR
        EXTRN   @Op1_3cc8$qnv:FAR
        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_3fa4$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op29_1a6d$qnv:FAR
        EXTRN   @Op51_00be$qnv:FAR
        EXTRN   @Op51_0122$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op7_13ae$qnv:FAR
        EXTRN   @Op7_1406$qnv:FAR

SEG24C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG24C
; MINTS T7 (boot-32 tranche, lane Tq7): @Op24_08c5$qnv, @Op24_08d1$qnv, @Op24_08dd$qnv
; (zero image bytes; header-list PUBLIC - the 028 sec-1 law).
        PUBLIC  @Op24_08c5$qnv, @Op24_08d1$qnv, @Op24_08dd$qnv
        PUBLIC  @Op24_0947$qnv
        PUBLIC  @Op24_09e9$qnv
        PUBLIC  @Op24_0ad0$qnv
        PUBLIC  @Op24_0b27$qnv
        PUBLIC  @Op24_0b93$qnv
        PUBLIC  @Op24_0c20$qnv
        PUBLIC  @Op24_0c62$qnv
        PUBLIC  @Op24_0cba$qnv

        DB 004h, 000h, 010h, 020h, 00ah, 000h, 0ffh, 0ffh ; 0x0878; st3@0x087e (24,0x089f) RAW/DEBT
        DB 000h, 000h, 044h, 079h, 06eh, 052h, 065h, 066h, 041h, 072h, 072h, 061h, 079h, 03ch, 052h, 065h ; 0x0880
        DB 073h, 050h, 072h, 06fh, 078h, 079h, 03eh, 020h, 028h, 020h, 02ah, 029h, 05bh, 05dh, 000h, 000h ; 0x0890
        DB 000h, 000h, 004h, 00eh, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 044h, 079h, 06eh ; 0x08a0; st3@0x08a5 (13,0x1328) RAW/DEBT
        DB 052h, 065h, 066h, 041h, 072h, 072h, 061h, 079h, 03ch, 052h, 065h, 073h, 050h, 072h, 06fh, 078h ; 0x08b0
        DB 079h, 03eh, 05bh, 05dh, 000h                                     ; 0x08c0; st3@0x08c5 (23,0x1948) RAW/DEBT; st3@0x08cd (24,0x0b27) RAW/DEBT
@Op24_08c5$qnv  LABEL   BYTE
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x08c5 (split tail)
        DB 000h                                                             ; 0x08d0; st3@0x08d1 (23,0x18f0) RAW/DEBT; st3@0x08d9 (24,0x0947) RAW/DEBT; st3@0x08dd (23,0x18a2) RAW/DEBT
@Op24_08d1$qnv  LABEL   BYTE
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x08d1
@Op24_08dd$qnv  LABEL   BYTE
        DB 0ffh, 0ffh, 000h                                                 ; 0x08dd (split tail)
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h ; 0x08e0; st3@0x08e5 (24,0x048d) RAW/DEBT
FN08ea:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh          ; 0x08ea; st2@0x08eb (57,0x1c9e) RAW/DEBT
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x08f0
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x08f6 9a +st3 -> (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh                ; 0x08fb; st3@0x08ff (24,0x0878) RAW/DEBT
        DB 0ffh, 000h, 000h, 0c7h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0900
        DB 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h ; 0x0910
        DB 000h, 0ffh, 008h, 0ffh, 0ffh, 000h, 000h, 0cfh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x0920; st3@0x0923 (24,0x0878) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h ; 0x0930
        DB 000h, 005h, 000h, 0ffh, 0ffh, 023h, 009h    ; 0x0940
FN0947:
@Op24_0947$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0947; st2@0x0948 (57,0x1c9e) RAW/DEBT
        DB 0d8h, 0b8h, 022h, 000h                      ; 0x0950
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0954 9a +st3 -> (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 0b8h, 0ffh, 0ffh    ; 0x0959; st2@0x095e (24,0x08ea) RAW/DEBT
        DB 0bbh, 031h, 009h                            ; 0x0960
        CALL    FAR PTR @Op55_0000$qnv                 ; 0x0963 9a +st3 -> (55,0x0000) EMITTED
        DB 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h ; 0x0968
        DB 07eh, 006h, 000h, 074h, 065h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h ; 0x0970; st2@0x097c (24,0x08d1) RAW/DEBT
        DB 007h, 0d9h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0fah, 0c7h ; 0x0980
        DB 046h, 0e8h, 00eh, 000h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 06ah, 01dh, 066h, 06ah, 000h, 06ah ; 0x0990; e8 -> 0x09a2 intra-cell; st2@0x0995 (13,0x160b) RAW/DEBT; st5@0x0998 (13,0x160b) RAW/DEBT
        DB 010h, 06ah, 006h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x09a0
        CALL    FAR PTR @Op1_3bea$qnv                  ; 0x09a9 9a +st3 -> (1,0x3bea) EMITTED
        DB 083h, 0c4h                                  ; 0x09ae
        DB 012h, 0c7h, 046h, 0e8h, 006h, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x09b0; e8 -> 0x09bc intra-cell
        CALL    FAR PTR @Op51_0122$qnv                 ; 0x09be 9a +st3 -> (51,0x0122) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh ; 0x09c3
        DB 076h, 006h                                  ; 0x09d0
        CALL    FAR PTR @Op1_3f8a$qnv                  ; 0x09d2 9a +st3 -> (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 046h, 0dch, 036h, 0a3h, 014h ; 0x09d7
        DB 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x09e0
FN09e9:
@Op24_09e9$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech    ; 0x09e9; st2@0x09ea (57,0x1c9e) RAW/DEBT
        DB 01eh, 08eh, 0d8h, 0b8h, 022h, 000h          ; 0x09f0
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x09f6 9a +st3 -> (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 00dh                ; 0x09fb; st2@0x09fc (24,0x08ea) RAW/DEBT
        DB 009h                                        ; 0x0a00
        CALL    FAR PTR @Op55_0000$qnv                 ; 0x0a01 9a +st3 -> (55,0x0000) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 00ch ; 0x0a06
        CALL    FAR PTR @Op1_402a$qnv                  ; 0x0a0f 9a +st3 -> (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh ; 0x0a14
        DB 084h, 093h, 000h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0a20
        CALL    FAR PTR @Op51_00be$qnv                 ; 0x0a2d 9a +st3 -> (51,0x00be) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h ; 0x0a32; st2@0x0a3c (24,0x08d1) RAW/DEBT
        DB 007h, 0d9h, 008h, 08bh, 046h, 00ah, 0c1h, 0e0h, 004h, 005h, 004h, 000h, 050h ; 0x0a40
        CALL    FAR PTR @Op1_4080$qnv                  ; 0x0a4d 9a +st3 -> (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h ; 0x0a52
        DB 074h, 02ch, 0c7h, 046h, 0e8h, 00eh, 000h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 068h, 015h, 002h ; 0x0a60; e8 -> 0x0a75 intra-cell; st2@0x0a68 (13,0x171e) RAW/DEBT; st5@0x0a6b (13,0x171e) RAW/DEBT
        DB 066h, 00fh, 0b7h, 046h, 00ah, 066h, 050h, 06ah, 010h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0a70
        CALL    FAR PTR @Op1_3cc8$qnv                  ; 0x0a7f 9a +st3 -> (1,0x3cc8) EMITTED
        DB 083h, 0c4h, 010h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 006h, 08bh, 056h ; 0x0a84; e8 -> 0x0a92 intra-cell
        DB 0fch, 08bh, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h, 0c4h ; 0x0a90
        DB 05eh, 006h, 066h, 026h, 083h, 07fh, 008h, 000h, 075h, 00ch, 01eh, 068h, 0c5h, 01ch ; 0x0aa0
        CALL    FAR PTR @Op29_1a6d$qnv                 ; 0x0aae 9a +st3 -> (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 046h, 0dch, 036h ; 0x0ab3
        DB 0a3h, 014h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0ac0
FN0ad0:
@Op24_0ad0$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0ad0; st2@0x0ad1 (57,0x1c9e) RAW/DEBT
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0adc 9a +st3 -> (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 00ah, 077h, 00ch, 01eh ; 0x0ae1
        DB 068h, 0d4h, 01ch                            ; 0x0af0
        CALL    FAR PTR @Op29_1a6d$qnv                 ; 0x0af3 9a +st3 -> (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x0af8
        DB 057h, 00ah, 026h, 08bh, 047h, 008h, 08bh, 05eh, 00ah, 0c1h, 0e3h, 004h, 003h, 0c3h, 01fh, 05dh ; 0x0b00
        DB 04dh, 0cbh                                  ; 0x0b10
FN0b12:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0b12; st2@0x0b13 (57,0x1c9e) RAW/DEBT
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0b1e 9a +st3 -> (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0b23
FN0b27:
@Op24_0b27$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0b27; st2@0x0b28 (57,0x1c9e) RAW/DEBT
        DB 0d8h, 033h, 0c0h                            ; 0x0b30
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0b33 9a +st3 -> (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh ; 0x0b38
        DB 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h, 045h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h ; 0x0b40
        DB 000h, 000h, 026h, 0c7h, 007h, 0cdh, 008h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh ; 0x0b50; st2@0x0b50 (24,0x08c5) RAW/DEBT
        DB 077h, 008h                                  ; 0x0b60
        CALL    FAR PTR @Op1_3fa4$qnv                  ; 0x0b62 9a +st3 -> (1,0x3fa4) EMITTED
        DB 083h, 0c4h, 004h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh ; 0x0b67
        DB 076h, 006h                                  ; 0x0b70
        CALL    FAR PTR @Op51_0122$qnv                 ; 0x0b72 9a +st3 -> (51,0x0122) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh ; 0x0b77
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x0b80
        CALL    FAR PTR @Op1_3f8a$qnv                  ; 0x0b86 9a +st3 -> (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh                ; 0x0b8b
        DB 05dh, 04dh, 0cbh                            ; 0x0b90
FN0b93:
@Op24_0b93$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0b93; st2@0x0b94 (57,0x1c9e) RAW/DEBT
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0b9f 9a +st3 -> (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 00ch ; 0x0ba4
        CALL    FAR PTR @Op1_402a$qnv                  ; 0x0bad 9a +st3 -> (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 051h, 066h ; 0x0bb2
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0bc0
        CALL    FAR PTR @Op51_00be$qnv                 ; 0x0bc9 9a +st3 -> (51,0x00be) EMITTED
        DB 083h, 0c4h                                  ; 0x0bce
        DB 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0cdh, 008h, 08bh ; 0x0bd0; st2@0x0bd8 (24,0x08c5) RAW/DEBT
        DB 046h, 00ah, 0c1h, 0e0h, 002h, 050h          ; 0x0be0
        CALL    FAR PTR @Op1_4080$qnv                  ; 0x0be6 9a +st3 -> (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh                ; 0x0beb
        DB 006h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh ; 0x0bf0
        DB 008h, 000h, 075h, 00ch, 01eh, 068h, 0fch, 01ch ; 0x0c00
        CALL    FAR PTR @Op29_1a6d$qnv                 ; 0x0c08 9a +st3 -> (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x0c0d
        DB 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x0c10
FN0c20:
@Op24_0c20$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0c20; st2@0x0c21 (57,0x1c9e) RAW/DEBT
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0c2c 9a +st3 -> (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 00ah, 077h, 00ch, 01eh ; 0x0c31
        DB 068h, 00bh, 01dh                            ; 0x0c40
        CALL    FAR PTR @Op29_1a6d$qnv                 ; 0x0c43 9a +st3 -> (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x0c48
        DB 057h, 00ah, 026h, 08bh, 047h, 008h, 08bh, 05eh, 00ah, 0c1h, 0e3h, 002h, 003h, 0c3h, 01fh, 05dh ; 0x0c50
        DB 04dh, 0cbh                                  ; 0x0c60
FN0c62:
@Op24_0c62$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0c62; st2@0x0c63 (57,0x1d34) RAW/DEBT
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0c6e 9a +st3 -> (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 008h ; 0x0c73
        CALL    FAR PTR @Op1_402a$qnv                  ; 0x0c7c 9a +st3 -> (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 01ch, 0ffh, 076h ; 0x0c81
        DB 008h, 0ffh, 076h, 006h                      ; 0x0c90
        CALL    FAR PTR @Op7_13ae$qnv                  ; 0x0c94 9a +st3 -> (7,0x13ae) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h    ; 0x0c99
        DB 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 01bh, 00dh, 066h, 036h, 0ffh, 006h, 010h, 000h ; 0x0ca0; st2@0x0ca3 (24,0x0d13) RAW/DEBT
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x0cb0
FN0cba:
@Op24_0cba$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh          ; 0x0cba; st2@0x0cbb (57,0x1d34) RAW/DEBT
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0cc0
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0cc6 9a +st3 -> (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h                ; 0x0ccb
        DB 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h ; 0x0cd0
        DB 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 01bh, 00dh, 06ah, 000h, 0ffh, 076h, 008h, 0ffh ; 0x0ce0; st2@0x0ce3 (24,0x0d13) RAW/DEBT
        DB 076h, 006h                                  ; 0x0cf0
        CALL    FAR PTR @Op7_1406$qnv                  ; 0x0cf2 9a +st3 -> (7,0x1406) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh ; 0x0cf7
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x0d00
        CALL    FAR PTR @Op1_3f8a$qnv                  ; 0x0d06 9a +st3 -> (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh                ; 0x0d0b
        DB 05dh, 04dh, 0cbh                            ; 0x0d10
; EXTRN demanded: @Op1_3bea$qnv, @Op1_3cc8$qnv, @Op1_3f8a$qnv, @Op1_3fa4$qnv, @Op1_402a$qnv, @Op1_4080$qnv, @Op1_4106$qnv, @Op29_1a6d$qnv, @Op51_00be$qnv, @Op51_0122$qnv, @Op55_0000$qnv, @Op7_13ae$qnv, @Op7_1406$qnv
; DEBT rows:
;   0x087e st3 -> (24,0x089f)
;   0x08a5 st3 -> (13,0x1328)
;   0x08c5 st3 -> (23,0x1948)
;   0x08cd st3 -> (24,0x0b27)
;   0x08d1 st3 -> (23,0x18f0)
;   0x08d9 st3 -> (24,0x0947)
;   0x08dd st3 -> (23,0x18a2)
;   0x08e5 st3 -> (24,0x048d)
;   0x08eb st2 -> (57,0x1c9e)
;   0x08ff st3 -> (24,0x0878)
;   0x0923 st3 -> (24,0x0878)
;   0x0948 st2 -> (57,0x1c9e)
;   0x095e st2 -> (24,0x08ea)
;   0x097c st2 -> (24,0x08d1)
;   0x0995 st2 -> (13,0x160b)
;   0x0998 st5 -> (13,0x160b)
;   0x09ea st2 -> (57,0x1c9e)
;   0x09fc st2 -> (24,0x08ea)
;   0x0a3c st2 -> (24,0x08d1)
;   0x0a68 st2 -> (13,0x171e)
;   0x0a6b st5 -> (13,0x171e)
;   0x0ad1 st2 -> (57,0x1c9e)
;   0x0b13 st2 -> (57,0x1c9e)
;   0x0b28 st2 -> (57,0x1c9e)
;   0x0b50 st2 -> (24,0x08c5)
;   0x0b94 st2 -> (57,0x1c9e)
;   0x0bd8 st2 -> (24,0x08c5)
;   0x0c21 st2 -> (57,0x1c9e)
;   0x0c63 st2 -> (57,0x1d34)
;   0x0ca3 st2 -> (24,0x0d13)
;   0x0cbb st2 -> (57,0x1d34)
;   0x0ce3 st2 -> (24,0x0d13)

SEG24C  ENDS
        END
