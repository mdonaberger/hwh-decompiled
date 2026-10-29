; T0575878.ASM - MAIN16.DLL ord-24 cell [0x0575,0x0878) (771 B of 3947; seg 24 gid 0x10b8, sprite/actor_manager.cpp band (atlas 1 file)).
; SINGLE-BINARY (MAIN16.DLL only).
; Segment census: 28 fns (armed-entry) 3,234 B + 10 runs 713 B = 3,947 checksum-true; 196 fixups by-tgt 1:48 13:6 23:3 24:66(self) 25:2 29:7 34:8 4:11 5:2 51:4 55:6 57:28 7:5; 110 far-call sites (masked 440); head block family ==ord-28/31.
; zone md5 31d93a4d4b9066488a5ae53e22bf4ceb fixups 31 span 771 B
; DEBT CLASSES: st3 -> (1,*)x48 CRT scaffold; (57,*)x28 DGROUP EH/base (G2 rebind); (4,*)x11 TD pool (TDPSTUB); (34,*)(29,*)(13,*)(55,*)(7,*)(51,*)(23,*)(25,*)(5,*) neighbor providers; (24,*)x66 SELF = PUBLIC @Op24_<off>$qnv at wiring.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG24C group in S27 RSPs target-offset order; BYTE SEGDEF, odd-start law.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.
; MINTS 092-mintall16 (fn=0, data=2; the 114-name carrier-vacate mint, iso-true):
;   @RefArrayCall727$qnvusl@0x1b2 (iso-true 0018:0727)
;   @RefArrayDrop7$qnvususus@0x230 (iso-true 0018:07a5)

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0ad0$qnv:FAR
        EXTRN   @Op24_0c20$qnv:FAR
        EXTRN   @Op25_0331$qnv:FAR
        EXTRN   @Op25_0667$qnv:FAR
        EXTRN   @Op29_1a6d$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op5_095b$qnv:FAR
        EXTRN   @Op5_0bc3$qnv:FAR
        EXTRN   @Op7_138d$qnv:FAR

SEG24C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG24C
        PUBLIC  @RefArrayCall727$qnvusl
        PUBLIC  @RefArrayDrop7$qnvususus

FN0575:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x0575; st2@0x0576 (57,0x1c9e) RAW/DEBT
        DB 03ah, 000h                                  ; 0x0580
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0582 9a +st3 -> (1,0x4106) EMITTED
        DB 056h, 057h, 08bh, 07eh, 00ah, 0b8h, 0ffh, 0ffh, 0bbh ; 0x0587; st2@0x058d (24,0x0000) RAW/DEBT
        DB 0ffh, 0ffh                                  ; 0x0590; st5@0x0590 (24,0x055f) RAW/DEBT
        CALL    FAR PTR @Op55_0000$qnv                 ; 0x0592 9a +st3 -> (55,0x0000) EMITTED
        DB 066h, 0c7h, 046h, 0d8h, 000h, 000h, 000h, 000h, 066h ; 0x0597
        DB 00fh, 0bfh, 046h, 00ch, 066h, 050h, 08bh, 046h, 006h, 005h, 006h, 000h, 0ffh, 076h, 008h, 050h ; 0x05a0
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x05b0 9a +st3 -> (24,0x0ad0) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 008h, 089h, 056h, 0d6h, 089h, 046h, 0d4h, 033h, 0f6h ; 0x05b5
        DB 0ebh, 04ch, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0cch, 066h, 0ffh, 076h, 0cch, 0ffh, 076h ; 0x05c0
        DB 0d6h, 0ffh, 076h, 0d4h                      ; 0x05d0
        DB      09Ah,0FFh,0FFh,000h,000h                ; 0x05d4 st3 -> (24,0x0ec1) REVERTED 001-r1 (frame-0 negative: TLINK's lcall rewrite keys on the 9a opcode, not the fixup frame method - law L8; record re-filed to the G2 ledger)
        DB 083h, 0c4h, 008h, 089h, 056h, 0cah, 089h    ; 0x05d9
        DB 046h, 0c8h, 0c4h, 05eh, 0c8h, 026h, 039h, 07fh, 012h, 075h, 022h, 066h, 00fh, 0bfh, 0c6h, 066h ; 0x05e0
        DB 089h, 046h, 0c4h, 066h, 0ffh, 076h, 0c4h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h ; 0x05f0
        DB      09Ah,0FFh,0FFh,000h,000h                ; 0x05fd st3 -> (24,0x0ec1) REVERTED 001-r1 (frame-0 negative, law L8; record re-filed to the G2 ledger)
        DB 083h, 0c4h, 008h, 089h, 056h, 0dah, 089h, 046h, 0d8h, 0ebh, 00fh, 046h, 066h, 00fh ; 0x0602
        DB 0bfh, 0c6h, 0c4h, 05eh, 0d4h, 066h, 026h, 03bh, 047h, 004h, 072h, 0a6h, 066h, 083h, 07eh, 0d8h ; 0x0610
        DB 000h, 00fh, 085h, 07fh, 000h, 06ah, 01ch    ; 0x0620
        CALL    FAR PTR @Op1_402a$qnv                  ; 0x0627 9a +st3 -> (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h                      ; 0x062c
        DB 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 043h, 0c7h, 046h, 0e8h, 00eh, 000h, 066h, 00fh ; 0x0630; e8 -> 0x064c intra-cell
        DB 0bfh, 046h, 00ch, 066h, 050h, 08bh, 046h, 006h, 005h, 012h, 000h, 0ffh, 076h, 008h, 050h ; 0x0640
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x064f 9a +st3 -> (24,0x0c20) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 066h, 026h, 0ffh, 037h, 057h ; 0x0654
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah          ; 0x0660
        CALL    FAR PTR @Op25_0331$qnv                 ; 0x0666 9a +st3 -> (25,0x0331) EMITTED
        DB 083h, 0c4h, 00ah, 066h, 036h                ; 0x066b
        DB 083h, 02eh, 010h, 000h, 003h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh ; 0x0670; e8 -> 0x0680 intra-cell
        DB 046h, 0fah, 089h, 056h, 0dah, 089h, 046h, 0d8h, 066h, 08bh, 046h, 0d8h, 066h, 089h, 046h, 0d0h ; 0x0680
        DB 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h ; 0x0690
        CALL    FAR PTR @Op5_095b$qnv                  ; 0x069c 9a +st3 -> (5,0x095b) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 0dah, 08bh, 046h, 0d8h, 08bh, 05eh, 0dch, 036h, 089h, 01eh ; 0x06a1
        DB 014h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x06b0
FN06bb:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h                ; 0x06bb; st2@0x06bc (57,0x1c9e) RAW/DEBT
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x06c0
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x06c8 9a +st3 -> (1,0x4106) EMITTED
        DB 056h, 057h, 033h                            ; 0x06cd
        DB 0f6h, 033h, 0ffh, 0ebh, 039h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h ; 0x06d0
        DB 0fah, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch    ; 0x06e0
        DB      09Ah,0FFh,0FFh,000h,000h                ; 0x06e7 st3 -> (24,0x0f0e) REVERTED 001-r1 (frame-0 negative, law L8; record re-filed to the G2 ledger)
        DB 083h, 0c4h, 008h, 08bh                      ; 0x06ec
        DB 0d8h, 08eh, 0c2h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x06f0
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 01fh, 000h, 083h, 0c4h, 00ah, 003h, 0f8h, 046h, 066h, 00fh ; 0x0700; e8 -> 0x0727 intra-cell
        DB 0bfh, 0c6h, 0c4h, 05eh, 00ch, 066h, 026h, 03bh, 047h, 004h, 072h, 0b9h, 08bh, 0c7h, 05fh, 05eh ; 0x0710
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0720
FN0727:
@Op24_0727$qnv LABEL BYTE                              ; fixpar/wire43 hub alias
@RefArrayCall727$qnvusl:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0727; st2@0x0728 (57,0x1c9e) RAW/DEBT
        DB 0d8h, 0b8h, 006h, 000h                      ; 0x0730
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0734 9a +st3 -> (1,0x4106) EMITTED
        DB 066h, 00fh, 0bfh, 046h, 00ah, 066h, 050h    ; 0x0739
        DB 08bh, 046h, 006h, 005h, 012h, 000h, 0ffh, 076h, 008h, 050h ; 0x0740
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x074a 9a +st3 -> (24,0x0c20) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h                                        ; 0x074f
        DB 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 0ffh, 076h ; 0x0750
        DB 00eh, 0ffh, 076h, 00ch, 066h, 0ffh, 076h, 0fah, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0c4h ; 0x0760
        DB 004h, 083h, 0c4h, 008h, 089h, 046h, 0f8h, 08bh, 046h, 0f8h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0770
        DB 0cbh                                        ; 0x0780
FN0781:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0781; st2@0x0782 (57,0x1c9e) RAW/DEBT
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x078d 9a +st3 -> (1,0x4106) EMITTED
        DB 01eh, 068h, 09eh, 01ch                      ; 0x0792
        CALL    FAR PTR @Op29_1a6d$qnv                 ; 0x0796 9a +st3 -> (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 0b8h, 0ffh                ; 0x079b
        DB 0ffh, 01fh, 05dh, 04dh, 0cbh                ; 0x07a0
FN07a5:
@Op24_07a5$qnv LABEL BYTE                              ; fixpar/wire43 hub alias
@RefArrayDrop7$qnvususus:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x07a5; st2@0x07a6 (57,0x1c9e) RAW/DEBT
        DB 004h, 000h                                  ; 0x07b0
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x07b2 9a +st3 -> (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x07b7
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0aeh, 0fdh, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x07c0; e8 -> 0x0575 intra-cell
        DB 08ah, 046h, 00eh, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x07d0
        CALL    FAR PTR @Op25_0667$qnv                 ; 0x07da 9a +st3 -> (25,0x0667) EMITTED
        DB 083h                                        ; 0x07df
        DB 0c4h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x07e0
FN07e9:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech    ; 0x07e9; st2@0x07ea (57,0x1c9e) RAW/DEBT
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x07f0
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x07f5 9a +st3 -> (1,0x4106) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x07fa
        CALL    FAR PTR @Op7_138d$qnv                  ; 0x0800 9a +st3 -> (7,0x138d) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x0805
FN080c:
@Op24_080c$qnv LABEL BYTE                              ; fixpar/wire43 hub alias
        DB 0b8h, 0ffh, 0ffh, 045h                      ; 0x080c; st2@0x080d (57,0x1c9e) RAW/DEBT
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0810
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0819 9a +st3 -> (1,0x4106) EMITTED
        DB 056h, 057h                                  ; 0x081e
        DB 033h, 0f6h, 0ebh, 046h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 08bh, 046h, 006h, 005h, 006h, 000h ; 0x0820
        DB 0ffh, 076h, 008h, 050h                      ; 0x0830
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x0834 9a +st3 -> (24,0x0ad0) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite breaks the disk image law; record to G2)
        DB 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h    ; 0x0839
        DB 046h, 0fah, 066h, 06ah, 000h, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0d7h, 0feh ; 0x0840; e8 -> 0x0727 intra-cell
        DB 083h, 0c4h, 00ah, 08bh, 0f8h, 066h, 00fh, 0bfh, 0c7h, 066h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x0850
        DB 0fah                                        ; 0x0860
        CALL    FAR PTR @Op5_0bc3$qnv                  ; 0x0861 9a +st3 -> (5,0x0bc3) EMITTED
        DB 083h, 0c4h, 008h, 046h, 083h, 0feh, 010h, 07ch, 0b5h, 05fh ; 0x0866
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0870
; EXTRN demanded: @Op1_402a$qnv, @Op1_4106$qnv, @Op24_0ad0$qnv, @Op24_0c20$qnv, @Op24_0ec1$qnv, @Op24_0f0e$qnv, @Op25_0331$qnv, @Op25_0667$qnv, @Op29_1a6d$qnv, @Op55_0000$qnv, @Op5_095b$qnv, @Op5_0bc3$qnv, @Op7_138d$qnv
; DEBT rows:
;   0x0576 st2 -> (57,0x1c9e)
;   0x058d st2 -> (24,0x0000)
;   0x0590 st5 -> (24,0x055f)
;   0x06bc st2 -> (57,0x1c9e)
;   0x0728 st2 -> (57,0x1c9e)
;   0x0782 st2 -> (57,0x1c9e)
;   0x07a6 st2 -> (57,0x1c9e)
;   0x07ea st2 -> (57,0x1c9e)
;   0x080d st2 -> (57,0x1c9e)

SEG24C  ENDS
        PUBLIC  @Op24_0727$qnv, @Op24_07a5$qnv, @Op24_080c$qnv
        END
