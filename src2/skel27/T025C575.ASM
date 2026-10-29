; T025C575.ASM - MAIN16.DLL ord-24 cell [0x025c,0x0575) (793 B of 3947; seg 24 gid 0x10b8, sprite/actor_manager.cpp band (atlas 1 file)).
; SINGLE-BINARY (MAIN16.DLL only).
; Segment census: 28 fns (armed-entry) 3,234 B + 10 runs 713 B = 3,947 checksum-true; 196 fixups by-tgt 1:48 13:6 23:3 24:66(self) 25:2 29:7 34:8 4:11 5:2 51:4 55:6 57:28 7:5; 110 far-call sites (masked 440); head block family ==ord-28/31.
; zone md5 981aa90da605ef7edd5da44b3371df27 fixups 30 span 793 B
; DEBT CLASSES: st3 -> (1,*)x48 CRT scaffold; (57,*)x28 DGROUP EH/base (G2 rebind); (4,*)x11 TD pool (TDPSTUB); (34,*)(29,*)(13,*)(55,*)(7,*)(51,*)(23,*)(25,*)(5,*) neighbor providers; (24,*)x66 SELF = PUBLIC @Op24_<off>$qnv at wiring.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG24C group in S27 RSPs target-offset order; WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op24_048d$qnv@0x048d


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0947$qnv:FAR
        EXTRN   @Op24_09e9$qnv:FAR
        EXTRN   @Op24_0ad0$qnv:FAR
        EXTRN   @Op24_0b27$qnv:FAR
        EXTRN   @Op24_0b93$qnv:FAR
        EXTRN   @Op24_0c20$qnv:FAR
        EXTRN   @Op7_12dc$qnv:FAR
        EXTRN   @Op7_1334$qnv:FAR

SEG24C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG24C

        PUBLIC  @Op24_048d$qnv

FN025c:
        DB 0b8h, 0ffh, 0ffh, 045h                      ; 0x025c; st2@0x025d (57,0x1c9e) RAW/DEBT
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0260
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0268 9a +st3 -> (1,0x4106) EMITTED
        DB 066h, 083h, 07eh                            ; 0x026d
        DB 006h, 000h, 075h, 016h, 06ah, 01eh          ; 0x0270
        CALL    FAR PTR @Op1_402a$qnv                  ; 0x0276 9a +st3 -> (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h                ; 0x027b
        DB 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 0f3h, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0280
        CALL    FAR PTR @Op7_12dc$qnv                  ; 0x0290 9a +st3 -> (7,0x12dc) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h ; 0x0295; st2@0x029f (24,0x08dd) RAW/DEBT
        DB 000h, 026h, 0c7h, 007h, 0e5h, 008h, 066h, 06ah, 010h, 08bh, 046h, 006h, 005h, 006h, 000h, 0ffh ; 0x02a0
        DB 076h, 008h, 050h                            ; 0x02b0
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x02b3 9a +st3 -> (24,0x09e9) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 008h, 066h, 06ah, 010h, 08bh, 046h ; 0x02b8
        DB 006h, 005h, 012h, 000h, 0ffh, 076h, 008h, 050h ; 0x02c0
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x02c8 9a +st3 -> (24,0x0b93) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 008h                            ; 0x02cd
        DB 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 012h, 000h, 0ffh, 076h, 008h, 050h ; 0x02d0
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x02dd 9a +st3 -> (24,0x0c20) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 066h, 026h, 0c7h, 007h, 041h, 043h, 054h ; 0x02e2
        DB 052h, 066h, 06ah, 001h, 08bh, 046h, 006h, 005h, 012h, 000h, 0ffh, 076h, 008h, 050h ; 0x02f0
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x02fe 9a +st3 -> (24,0x0c20) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 066h, 026h, 0c7h, 007h, 041h, 04dh ; 0x0303
        DB 042h, 054h, 066h, 06ah, 002h, 08bh, 046h, 006h, 005h, 012h, 000h, 0ffh, 076h, 008h, 050h ; 0x0310
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x031f 9a +st3 -> (24,0x0c20) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 066h, 026h, 0c7h, 007h, 053h ; 0x0324
        DB 043h, 04eh, 045h, 066h, 06ah, 004h, 08bh, 046h, 006h, 005h, 012h, 000h, 0ffh, 076h, 008h, 050h ; 0x0330
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x0340 9a +st3 -> (24,0x0c20) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 066h, 026h, 0c7h, 007h ; 0x0345
        DB 056h, 04fh, 058h, 020h, 066h, 06ah, 005h, 08bh, 046h, 006h, 005h, 012h, 000h, 0ffh, 076h, 008h ; 0x0350
        DB 050h                                        ; 0x0360
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x0361 9a +st3 -> (24,0x0c20) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 066h, 026h, 0c7h ; 0x0366
        DB 007h, 052h, 04fh, 04ch, 045h, 066h, 06ah, 006h, 08bh, 046h, 006h, 005h, 012h, 000h, 0ffh, 076h ; 0x0370
        DB 008h, 050h                                  ; 0x0380
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x0382 9a +st3 -> (24,0x0c20) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 066h, 026h ; 0x0387
        DB 0c7h, 007h, 048h, 042h, 042h, 059h, 066h, 06ah, 007h, 08bh, 046h, 006h, 005h, 012h, 000h, 0ffh ; 0x0390
        DB 076h, 008h, 050h                            ; 0x03a0
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x03a3 9a +st3 -> (24,0x0c20) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 066h ; 0x03a8
        DB 026h, 0c7h, 007h, 041h, 043h, 054h, 04eh, 066h, 06ah, 008h, 08bh, 046h, 006h, 005h, 012h, 000h ; 0x03b0
        DB 0ffh, 076h, 008h, 050h                      ; 0x03c0
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x03c4 9a +st3 -> (24,0x0c20) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h    ; 0x03c9
        DB 066h, 026h, 0c7h, 007h, 050h, 04fh, 053h, 045h, 066h, 06ah, 009h, 08bh, 046h, 006h, 005h, 012h ; 0x03d0
        DB 000h, 0ffh, 076h, 008h, 050h                ; 0x03e0
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x03e5 9a +st3 -> (24,0x0c20) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh          ; 0x03ea
        DB 0c2h, 066h, 026h, 0c7h, 007h, 04dh, 04fh, 04fh, 044h, 066h, 06ah, 00ah, 08bh, 046h, 006h, 005h ; 0x03f0
        DB 012h, 000h, 0ffh, 076h, 008h, 050h          ; 0x0400
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x0406 9a +st3 -> (24,0x0c20) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 008h, 08bh, 0d8h                ; 0x040b
        DB 08eh, 0c2h, 066h, 026h, 0c7h, 007h, 045h, 058h, 050h, 052h, 066h, 06ah, 00bh, 08bh, 046h, 006h ; 0x0410
        DB 005h, 012h, 000h, 0ffh, 076h, 008h, 050h    ; 0x0420
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x0427 9a +st3 -> (24,0x0c20) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 008h, 08bh                      ; 0x042c
        DB 0d8h, 08eh, 0c2h, 066h, 026h, 0c7h, 007h, 049h, 06dh, 030h, 038h, 066h, 06ah, 00ch, 08bh, 046h ; 0x0430
        DB 006h, 005h, 012h, 000h, 0ffh, 076h, 008h, 050h ; 0x0440
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x0448 9a +st3 -> (24,0x0c20) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 008h                            ; 0x044d
        DB 08bh, 0d8h, 08eh, 0c2h, 066h, 026h, 0c7h, 007h, 073h, 06eh, 064h, 020h, 066h, 06ah, 00eh, 08bh ; 0x0450
        DB 046h, 006h, 005h, 012h, 000h, 0ffh, 076h, 008h, 050h ; 0x0460
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x0469 9a +st3 -> (24,0x0c20) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h                                  ; 0x046e
        DB 008h, 08bh, 0d8h, 08eh, 0c2h, 066h, 026h, 0c7h, 007h, 073h, 06eh, 064h, 046h, 066h, 036h, 0ffh ; 0x0470
        DB 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x0480
FN048d:
@Op24_048d$qnv:
        DB 0b8h, 0ffh, 0ffh                                                                              ; 0x048d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0490
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x049a 9a +st3 -> (1,0x4106) EMITTED
        DB 056h                                        ; 0x049f
        DB 057h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 00fh ; 0x04a0
        DB 084h, 095h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0e5h ; 0x04b0; st2@0x04ba (24,0x08dd) RAW/DEBT
        DB 008h, 033h, 0ffh, 0ebh, 032h, 066h, 00fh, 0bfh, 0c7h, 066h, 050h, 08bh, 046h, 006h, 005h, 006h ; 0x04c0
        DB 000h, 0ffh, 076h, 008h, 050h                ; 0x04d0
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x04d5 9a +st3 -> (24,0x0ad0) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 008h, 089h, 056h, 0fch          ; 0x04da
        DB 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h ; 0x04e0
        DB 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 047h, 083h, 0ffh, 010h, 07ch, 0c9h, 06ah, 002h, 08bh, 046h ; 0x04f0
        DB 006h, 005h, 012h, 000h, 0ffh, 076h, 008h, 050h ; 0x0500
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x0508 9a +st3 -> (24,0x0b27) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 006h                            ; 0x050d
        DB 06ah, 002h, 08bh, 046h, 006h, 005h, 006h, 000h, 0ffh, 076h, 008h, 050h ; 0x0510
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x051c 9a +st3 -> (24,0x0947) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0521
        CALL    FAR PTR @Op7_1334$qnv                  ; 0x052c 9a +st3 -> (7,0x1334) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0531
        CALL    FAR PTR @Op1_3f8a$qnv                  ; 0x0540 9a +st3 -> (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0545
        DB 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0550; st3@0x0551 (13,0x1259) RAW/DEBT
        DB 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h ; 0x0560
        DB 000h, 000h, 000h, 0ffh, 0ffh                ; 0x0570; st5@0x0573 (24,0x0551) RAW/DEBT
; EXTRN demanded: @Op1_3f8a$qnv, @Op1_402a$qnv, @Op1_4106$qnv, @Op24_0947$qnv, @Op24_09e9$qnv, @Op24_0ad0$qnv, @Op24_0b27$qnv, @Op24_0b93$qnv, @Op24_0c20$qnv, @Op7_12dc$qnv, @Op7_1334$qnv
; DEBT rows:
;   0x025d st2 -> (57,0x1c9e)
;   0x029f st2 -> (24,0x08dd)
;   0x048e st2 -> (57,0x1c9e)
;   0x04ba st2 -> (24,0x08dd)
;   0x0551 st3 -> (13,0x1259)
;   0x0573 st5 -> (24,0x0551)

SEG24C  ENDS
        END
