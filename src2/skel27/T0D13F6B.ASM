; T0D13F6B.ASM - MAIN16.DLL ord-24 cell [0x0d13,0x0f6b) (600 B of 3947; seg 24 gid 0x10b8, sprite/actor_manager.cpp band (atlas 1 file)).
; SINGLE-BINARY (MAIN16.DLL only).
; Segment census: 28 fns (armed-entry) 3,234 B + 10 runs 713 B = 3,947 checksum-true; 196 fixups by-tgt 1:48 13:6 23:3 24:66(self) 25:2 29:7 34:8 4:11 5:2 51:4 55:6 57:28 7:5; 110 far-call sites (masked 440); head block family ==ord-28/31.
; zone md5 181da900999ad0b21b5c87b675ffce33 fixups 31 span 600 B
; DEBT CLASSES: st3 -> (1,*)x48 CRT scaffold; (57,*)x28 DGROUP EH/base (G2 rebind); (4,*)x11 TD pool (TDPSTUB); (34,*)(29,*)(13,*)(55,*)(7,*)(51,*)(23,*)(25,*)(5,*) neighbor providers; (24,*)x66 SELF = PUBLIC @Op24_<off>$qnv at wiring.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG24C group in S27 RSPs target-offset order; BYTE SEGDEF, odd-start law.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op24_0e62$qnv@0x0e62
; MINTS 092-mintall16 (fn=0, data=1; the 114-name carrier-vacate mint, iso-true):
;   @RefArrayFetch$qnvl@0x1ae (iso-true 0018:0ec1)


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0c62$qnv:FAR
        EXTRN   @Op24_0cba$qnv:FAR
        EXTRN   @Op29_1a6d$qnv:FAR

SEG24C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG24C
; MINTS T7 (boot-32 tranche, lane Tq7): @Op24_0d13$qnv, @Op24_0f5b$qnv
; (zero image bytes; header-list PUBLIC - the 028 sec-1 law).
        PUBLIC  @Op24_0d13$qnv, @Op24_0f5b$qnv
        PUBLIC  @RefArrayFetch$qnvl

@Op24_0d13$qnv  LABEL   BYTE
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h ; 0x0d13; st3@0x0d13 (4,0x2dc7) RAW/DEBT; st3@0x0d1b (24,0x0cba) RAW/DEBT
FN0d20:
@Op24_0d20$qnv LABEL BYTE                              ; fixpar/wire43 hub alias
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0d20; st2@0x0d21 (57,0x1d34) RAW/DEBT
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0d2c 9a +st3 -> (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 00ch ; 0x0d31
        CALL    FAR PTR @Op1_402a$qnv                  ; 0x0d3a 9a +st3 -> (1,0x402a) EMITTED
        DB 083h                                        ; 0x0d3f
        DB 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 01ch, 0ffh, 076h, 008h, 0ffh ; 0x0d40
        DB 076h, 006h                                  ; 0x0d50
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x0d52 9a +st3 -> (24,0x0c62) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x0d57
        DB 002h, 000h, 000h, 026h, 0c7h, 007h, 063h, 00fh, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h ; 0x0d60; st2@0x0d61 (24,0x0f5b) RAW/DEBT
        DB 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x0d70
FN0d78:
@Op24_0d78$qnv LABEL BYTE                              ; fixpar/wire43 hub alias
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x0d78; st2@0x0d79 (57,0x1d34) RAW/DEBT
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0d80
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0d84 9a +st3 -> (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh    ; 0x0d89
        DB 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h, 045h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x0d90
        DB 002h, 000h, 000h, 026h, 0c7h, 007h, 063h, 00fh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h ; 0x0da0; st2@0x0da1 (24,0x0f5b) RAW/DEBT
        DB 0ffh, 077h, 008h                            ; 0x0db0
        CALL    FAR PTR @Op1_3f8a$qnv                  ; 0x0db3 9a +st3 -> (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 06ah, 000h, 0ffh, 076h, 008h ; 0x0db8
        DB 0ffh, 076h, 006h                            ; 0x0dc0
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x0dc3 9a +st3 -> (24,0x0cba) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h ; 0x0dc8
        DB 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h    ; 0x0dd0
        CALL    FAR PTR @Op1_3f8a$qnv                  ; 0x0dd7 9a +st3 -> (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh                      ; 0x0ddc
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0de0
FN0de4:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0de4; st2@0x0de5 (57,0x1d34) RAW/DEBT
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0df0 9a +st3 -> (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 00ch ; 0x0df5
        CALL    FAR PTR @Op1_402a$qnv                  ; 0x0dfe 9a +st3 -> (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 042h ; 0x0e03
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x0e10
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x0e16 9a +st3 -> (24,0x0c62) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 004h, 0c4h, 05eh                ; 0x0e1b
        DB 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 063h, 00fh, 08bh, 046h, 00ah, 0c1h ; 0x0e20; st2@0x0e25 (24,0x0f5b) RAW/DEBT
        DB 0e0h, 002h, 050h                            ; 0x0e30
        CALL    FAR PTR @Op1_4080$qnv                  ; 0x0e33 9a +st3 -> (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h ; 0x0e38
        DB 057h, 00ah, 026h, 089h, 047h, 008h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h ; 0x0e40
        DB 047h, 004h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh ; 0x0e50
        DB 04dh, 0cbh                                  ; 0x0e60
FN0e62:
@Op24_0e62$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                  ; 0x0e62
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0e6f 9a +st3 -> (1,0x4106) EMITTED
        DB 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 022h, 0c4h, 05eh ; 0x0e74
        DB 006h, 026h, 0c4h, 05fh, 008h, 08bh, 046h, 0fah, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h, 0ffh, 077h ; 0x0e80
        DB 002h, 026h, 0ffh, 037h                      ; 0x0e90
        CALL    FAR PTR @Op1_3f8a$qnv                  ; 0x0e94 9a +st3 -> (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0ffh, 046h, 0fah    ; 0x0e99
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 0fah, 077h, 0d0h, 0c4h, 05eh ; 0x0ea0
        DB 006h, 066h, 026h, 0c7h, 047h, 004h, 000h, 000h, 000h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0eb0
        DB 0cbh                                        ; 0x0ec0
FN0ec1:
@Op24_0ec1$qnv LABEL BYTE                              ; fixpar/wire43 hub alias
@RefArrayFetch$qnvl:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0ec1; st2@0x0ec2 (57,0x1d34) RAW/DEBT
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0ecd 9a +st3 -> (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 00ah, 077h, 014h ; 0x0ed2
        DB 01eh, 068h, 034h, 01dh                      ; 0x0ee0
        CALL    FAR PTR @Op29_1a6d$qnv                 ; 0x0ee4 9a +st3 -> (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 033h, 0d2h, 033h, 0c0h    ; 0x0ee9
        DB 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 08bh, 046h, 00ah, 0c1h, 0e0h ; 0x0ef0
        DB 002h, 003h, 0d8h, 026h, 08bh, 057h, 002h, 026h, 08bh, 007h, 01fh, 05dh, 04dh, 0cbh ; 0x0f00
FN0f0e:
@Op24_0f0e$qnv LABEL BYTE                              ; fixpar/wire43 hub alias
        DB 0b8h, 0ffh                                  ; 0x0f0e; st2@0x0f0f (57,0x1d34) RAW/DEBT
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0f10
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0f1a 9a +st3 -> (1,0x4106) EMITTED
        DB 0c4h                                        ; 0x0f1f
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 00ah, 077h, 014h, 01eh, 068h, 04fh ; 0x0f20
        DB 01dh                                        ; 0x0f30
        CALL    FAR PTR @Op29_1a6d$qnv                 ; 0x0f31 9a +st3 -> (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh ; 0x0f36
        DB 0cbh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 08bh, 046h, 00ah, 0c1h, 0e0h, 002h, 003h, 0d8h ; 0x0f40
        DB 026h, 08bh, 057h, 002h, 026h, 08bh, 007h, 01fh, 05dh, 04dh, 0cbh ; 0x0f50; st3@0x0f5b (4,0x2d7f) RAW/DEBT
@Op24_0f5b$qnv  LABEL   BYTE
        DB 0ffh, 0ffh, 000h, 000h, 000h                                     ; 0x0f5b (split tail)
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0f60; st3@0x0f63 (24,0x0d78) RAW/DEBT; st3@0x0f67 (24,0x0e62) RAW/DEBT
; EXTRN demanded: @Op1_3f8a$qnv, @Op1_402a$qnv, @Op1_4080$qnv, @Op1_4106$qnv, @Op24_0c62$qnv, @Op24_0cba$qnv, @Op29_1a6d$qnv
; DEBT rows:
;   0x0d13 st3 -> (4,0x2dc7)
;   0x0d1b st3 -> (24,0x0cba)
;   0x0d21 st2 -> (57,0x1d34)
;   0x0d61 st2 -> (24,0x0f5b)
;   0x0d79 st2 -> (57,0x1d34)
;   0x0da1 st2 -> (24,0x0f5b)
;   0x0de5 st2 -> (57,0x1d34)
;   0x0e25 st2 -> (24,0x0f5b)
;   0x0e63 st2 -> (57,0x1d34)
;   0x0ec2 st2 -> (57,0x1d34)
;   0x0f0f st2 -> (57,0x1d34)
;   0x0f5b st3 -> (4,0x2d7f)
;   0x0f63 st3 -> (24,0x0d78)
;   0x0f67 st3 -> (24,0x0e62)

SEG24C  ENDS
        PUBLIC  @Op24_0d20$qnv, @Op24_0d78$qnv, @Op24_0ec1$qnv, @Op24_0f0e$qnv
        PUBLIC  @Op24_0e62$qnv
        END
