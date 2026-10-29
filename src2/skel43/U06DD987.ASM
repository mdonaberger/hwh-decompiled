; U06DD987.ASM - UNLOCK.EXE ord-38 cell [0x06dd,0x0987) (682 B of 5748; seg 38 gid 0x1128, auth/unlock_launcher.cpp band).
; NEAR TWIN (measured this session): fixup tables identical (167/167); data differs at SIX per-binary immediate sites (0x07d6 0x07fb 0x082d 0x099a 0x09c9 0x1597) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 60 fns (1E-class) 5,094 B + 8 runs 654 B = 5,748 checksum-true; 167 fixups by-tgt 1:63 11:2 20:5 21:1 22:2 25:1 26:1 27:6 36:9 37:5 38:13(self) IMP:59 (COMMDLG x13 + GDI x46 import far calls); by-stype st3 163 / st2 2 / st5 2.
; twin-delta sites 0x7d6/0x7fb/0x82d INSIDE.
; zone md5 9cc2e80794e07ad5d47593ecfc7aad40 fixups 24 span 682 B
; DEBT CLASSES: st3 -> (1,*) CRT; IMP -> @OpIMP_<modref>$qnv debt umbrellas (COMMDLG=modref1 x13, GDI=modref3 x46; per-ord import publics mint from IMPORT.LIB at wiring); (11*)(20*)(21*)(22*)(25*)(26*)(27*)(36*)(37*) neighbor providers; (38,*) SELF = PUBLIC @Op38_<off>$qnv; st2 -> DGROUP EH rebind; st5 imm-lits.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG38C group in both EXE RSPs in target-offset order (retires the SEG38C cushion row); BYTE SEGDEF, odd-start law.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   EQUALRGN:FAR
        EXTRN   GETSTOCKOBJECT:FAR
        EXTRN   GETSYSTEMMETRICS:FAR
        EXTRN   LOADCURSOR:FAR
        EXTRN   LOADICON:FAR
        EXTRN   REGISTERCLASS:FAR

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op36_0c6e$qnv:FAR
        EXTRN   @Op36_0ed5$qnv:FAR
        EXTRN   @OpIMP_0001$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR
        PUBLIC  @Op38_074d$qnv
        PUBLIC  @Op38_078b$qnv
        PUBLIC  @Op38_07be$qnv

SEG38C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG38C

FN06dd:
        DB 08ch, 0d0h, 090h                            ; 0x06dd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x06e0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000d 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh                                  ; 0x06ee
        DB 006h, 026h, 0c4h, 01fh, 026h, 081h, 03fh, 0ffh, 07fh, 075h, 02ah, 0c4h, 05eh, 00ah, 026h, 0c4h ; 0x06f0
        DB 01fh, 026h, 081h, 03fh, 0ffh, 07fh, 075h, 01dh, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x0700
        DB 077h, 00ah, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 0ffh, 077h, 00ah ; 0x0710
        CALL    FAR PTR EQUALRGN                  ; 0x0040 9a +st3 -> GDI.72 EQUALRGN
        DB 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 00ah, 026h, 08bh, 007h, 005h, 002h, 000h, 026h, 0ffh ; 0x0721
        DB 077h, 002h, 050h, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 005h, 002h, 000h, 026h, 0ffh, 077h, 002h ; 0x0730
        DB 050h                                        ; 0x0740
        CALL    FAR PTR @Op36_0c6e$qnv                 ; 0x0741 9a +st3 -> (36,0x0c6e) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x0746
FN074d:
@Op38_074d$qnv:                         ; = FN074d (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h                            ; 0x074d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0750
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x007d 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh                                  ; 0x075e
        DB 006h, 026h, 0c4h, 01fh, 026h, 081h, 03fh, 0ffh, 07fh, 075h, 006h, 0b0h, 000h, 01fh, 05dh, 04dh ; 0x0760
        DB 0cbh, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 005h, 002h, 000h, 026h, 0ffh, 077h, 002h, 050h ; 0x0770
        CALL    FAR PTR @Op36_0ed5$qnv                 ; 0x077f 9a +st3 -> (36,0x0ed5) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x0784
FN078b:
@Op38_078b$qnv:                         ; = FN078b (the SEG38C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x078b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0790
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00bb 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 026h                      ; 0x079c
        DB 0c4h, 01fh, 026h, 081h, 03fh, 0ffh, 07fh, 075h, 00eh, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h ; 0x07a0
        DB 08bh, 047h, 00ah, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh, 000h ; 0x07b0
FN07be:
@Op38_07be$qnv:                         ; = FN07be (the SEG38C wiring public)
        DB 08ch, 0d0h                                  ; 0x07be
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01ah, 000h ; 0x07c0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00ef 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 006h, 089h, 036h, 02eh, 034h, 083h, 07eh, 008h, 000h, 075h, 05bh, 0c7h, 046h ; 0x07d0
        DB 0e4h, 02bh, 000h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0e6h, 0c7h, 046h, 0eah, 000h, 000h ; 0x07e0
        DB 0c7h, 046h, 0ech, 004h, 000h, 089h, 076h, 0eeh, 056h, 01eh, 068h, 03bh, 034h ; 0x07f0
        CALL    FAR PTR LOADICON                  ; 0x0121 9a +st3 -> USER.174 LOADICON
        DB 089h, 046h, 0f0h, 06ah, 000h, 066h, 068h, 000h, 07fh, 000h, 000h ; 0x0802
        CALL    FAR PTR LOADCURSOR                ; 0x0131 9a +st3 -> USER.173 LOADCURSOR
        DB 089h, 046h, 0f2h, 06ah, 000h                ; 0x0812
        CALL    FAR PTR GETSTOCKOBJECT            ; 0x013b 9a +st3 -> GDI.87 GETSTOCKOBJECT
        DB 089h, 046h, 0f4h, 066h                      ; 0x081c
        DB 0c7h, 046h, 0f6h, 000h, 000h, 000h, 000h, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 030h, 034h, 016h ; 0x0820
        DB 08dh, 046h, 0e4h, 050h                      ; 0x0830
        CALL    FAR PTR REGISTERCLASS             ; 0x0158 9a +st3 -> USER.57 REGISTERCLASS
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh    ; 0x0839
        DB 0cbh                                        ; 0x0840
FN0841:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0841
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0172 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 06ah, 005h                      ; 0x0853
        CALL    FAR PTR GETSYSTEMMETRICS          ; 0x017b 9a +st3 -> USER.179 GETSYSTEMMETRICS
        DB 08bh, 0f8h, 06ah, 006h                      ; 0x085c
        CALL    FAR PTR GETSYSTEMMETRICS          ; 0x0184 9a +st3 -> USER.179 GETSYSTEMMETRICS
        DB 08bh, 0f0h, 0c6h, 046h, 0fdh, 000h, 066h, 08bh, 046h, 006h, 066h ; 0x0865
        DB 025h, 000h, 000h, 0c0h, 000h, 066h, 03dh, 000h, 000h, 0c0h, 000h, 075h, 015h, 06ah, 004h ; 0x0870
        CALL    FAR PTR GETSYSTEMMETRICS          ; 0x01a3 9a +st3 -> USER.179 GETSYSTEMMETRICS
        DB 02bh, 0c6h, 0c4h, 05eh, 00ch, 026h, 029h, 007h, 0c6h, 046h, 0fdh, 001h ; 0x0884
        DB 0ebh, 05dh, 066h, 08bh, 046h, 006h, 066h, 025h, 000h, 000h, 080h, 000h, 066h, 03dh, 000h, 000h ; 0x0890
        DB 080h, 000h, 075h, 002h, 0ebh, 0e6h, 066h, 08bh, 046h, 006h, 066h, 025h, 000h, 000h, 040h, 000h ; 0x08a0
        DB 066h, 03dh, 000h, 000h, 040h, 000h, 075h, 037h, 06ah, 008h ; 0x08b0
        CALL    FAR PTR GETSYSTEMMETRICS          ; 0x01de 9a +st3 -> USER.179 GETSYSTEMMETRICS
        DB 0c4h                                        ; 0x08bf
        DB 05eh, 00ch, 026h, 029h, 007h, 06ah, 008h    ; 0x08c0
        CALL    FAR PTR GETSYSTEMMETRICS          ; 0x01eb 9a +st3 -> USER.179 GETSYSTEMMETRICS
        DB 0c4h, 05eh, 00ch, 026h                      ; 0x08cc
        DB 001h, 047h, 004h, 06ah, 007h                ; 0x08d0
        CALL    FAR PTR GETSYSTEMMETRICS          ; 0x01f9 9a +st3 -> USER.179 GETSYSTEMMETRICS
        DB 0c4h, 05eh, 00ch, 026h, 029h, 047h          ; 0x08da
        DB 002h, 06ah, 007h                            ; 0x08e0
        CALL    FAR PTR GETSYSTEMMETRICS          ; 0x0207 9a +st3 -> USER.179 GETSYSTEMMETRICS
        DB 0c4h, 05eh, 00ch, 026h, 001h, 047h, 006h, 066h ; 0x08e8
        DB 08bh, 046h, 006h, 066h, 025h, 000h, 000h, 004h, 000h, 066h, 03dh, 000h, 000h, 004h, 000h, 075h ; 0x08f0
        DB 043h, 06ah, 021h                            ; 0x0900
        CALL    FAR PTR GETSYSTEMMETRICS          ; 0x0227 9a +st3 -> USER.179 GETSYSTEMMETRICS
        DB 02bh, 0c6h, 0c4h, 05eh, 00ch, 026h, 029h, 007h ; 0x0908
        DB 06ah, 021h                                  ; 0x0910
        CALL    FAR PTR GETSYSTEMMETRICS          ; 0x0236 9a +st3 -> USER.179 GETSYSTEMMETRICS
        DB 02bh, 0c6h, 0c4h, 05eh, 00ch, 026h, 001h, 047h, 004h ; 0x0917
        DB 06ah, 020h                                  ; 0x0920
        CALL    FAR PTR GETSYSTEMMETRICS          ; 0x0246 9a +st3 -> USER.179 GETSYSTEMMETRICS
        DB 02bh, 0c7h, 0c4h, 05eh, 00ch, 026h, 029h, 047h, 002h ; 0x0927
        DB 06ah, 020h                                  ; 0x0930
        CALL    FAR PTR GETSYSTEMMETRICS          ; 0x0256 9a +st3 -> USER.179 GETSYSTEMMETRICS
        DB 02bh, 0c7h, 0c4h, 05eh, 00ch, 026h, 001h, 047h, 006h ; 0x0937
        DB 0c6h, 046h, 0fdh, 001h, 080h, 07eh, 00ah, 000h, 074h, 013h, 06ah, 00fh ; 0x0940
        CALL    FAR PTR GETSYSTEMMETRICS          ; 0x0270 9a +st3 -> USER.179 GETSYSTEMMETRICS
        DB 003h, 0c6h, 0c4h, 05eh, 00ch, 026h, 029h, 007h, 0c6h, 046h, 0fdh, 001h, 080h, 07eh, 0fdh ; 0x0951
        DB 000h, 074h, 01bh, 0c4h, 05eh, 00ch, 026h, 029h, 037h, 0c4h, 05eh, 00ch, 026h, 001h, 077h, 004h ; 0x0960
        DB 0c4h, 05eh, 00ch, 026h, 029h, 07fh, 002h, 0c4h, 05eh, 00ch, 026h, 001h, 07fh, 006h, 05fh, 05eh ; 0x0970
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0980
; EXTRN demanded: @Op1_41cb$qnv, @Op36_0c6e$qnv, @Op36_0ed5$qnv, @OpIMP_0001$qnv, @OpIMP_0003$qnv

SEG38C  ENDS
        END
