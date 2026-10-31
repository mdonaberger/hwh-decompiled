; U0617B4D.ASM - UNLOCK.EXE ord-28 cell [0x0617,0x0b4d) (1334 B of 4011; seg 28 gid 0x10d8, census band).
; NEAR TWIN (measured this session): fixup tables identical (176/176); data differs at 44 B in 15 clusters of the per-binary DGROUP-immediate class ([0x05eb,0x05ed) H=08 20 U=f4 18; [0x05f6,0x05f8); [0x06fc,0x06fe); [0x0707,0x0709); [0x097b,0x097d) H=0c 20 U=f8 18; [0x09cb,0x09cd) H=1c 34 U=04 2d; [0x0e68,0x0e6e) H=76 75 U=5e 6c; [0x0ec9,0x0ecb); [0x0ed3,0x0ed5); [0x0ede,0x0eec); [0x0efb,0x0efd); [0x0f1b,0x0f37); [0x0f4f,0x0f59); [0x0f61,0x0f63); [0x0f6e,0x0f70)) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 36 fns (1E-class) 3,708 B + 3 runs 303 B = 4,011 checksum-true (both binaries, identical span tables); 176 fixups by-tgt 1:51 11:2 14:2 19:1 1c:47 1d:4 26:2 IMP:66 b:1; by-stype st2 4 / st3 118 / st5 54; 65 far-call sites.; 66 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 0c41c2fde7f6b3192a8692f9b1e4f055 fixups 45 span 1334 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (landed); (38,*) real providers (landed); (11,*)(17,*)(20,*)(25,*)(29,*) neighbor providers (NEW EXT43 scaffold mints this round); IMP:66 -> @OpIMP umbrellas (landed, no IMPORT.LIB rows); zero self 9a far-calls (no fold sites); st2 (28,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG28C group in both EXE RSPs target-offset order (the PB3 pad shrinks to SEG29C..SEG37C; this chain slots before it); BYTE SEGDEF at the 0x0617 start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w3, org run 20261024-0401, lane ExeW3. WIRED-READY (parked pending the CEO's boot).

        .286

FP      MACRO   s1,b1,b2,b3,b4,b5,b6
        DB      b1
        IFNB    <b2>
        DB      b2
        ENDIF
        IFNB    <b3>
        DB      b3
        ENDIF
        IFNB    <b4>
        DB      b4
        ENDIF
        IFNB    <b5>
        DB      b5
        ENDIF
        IFNB    <b6>
        DB      b6
        ENDIF
        ENDM

        PUBLIC  @Op28_0ad6$qnv, @Op28_0a68$qnv, @Op28_086e$qnv, @Op28_07cd$qnv, @Op28_0728$qnv, @Op28_0617$qnv
        PUBLIC  @Op28_08fc$qnv
        PUBLIC  @Op28_0925$qnv

        EXTRN   @Op1_11dd$qnv:FAR
        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op38_0f01$qnv:FAR
        EXTRN   @Op38_0f9b$qnv:FAR
        EXTRN   @Op5_0000$qnv:FAR
        EXTRN   @Op6_0000$qnv:FAR
        EXTRN   CREATEWINDOW:FAR
        EXTRN   DESTROYWINDOW:FAR
        EXTRN   GETSYSTEMMETRICS:FAR

SEG28C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG28C

FN0617:
@Op28_0617$qnv:                         ; mint @ 0x0617 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh    ; 0x0000 (XL1628)
        DB 0d8h, 0b8h, 01ch, 000h                      ; 0x0620
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0624 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 00ch    ; 0x0629
        DB 000h, 00fh, 084h, 0e6h, 000h, 016h, 08dh, 046h, 0f2h, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh ; 0x0630
        DB 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 02ch, 083h ; 0x0640
        DB 0c4h, 00ch, 016h, 08dh, 046h, 0eah, 050h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 076h, 008h, 0ffh ; 0x0650
        DB 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 048h, 083h, 0c4h, 00ch, 066h ; 0x0660
        DB 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah    ; 0x0059 (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dbh, 046h, 0fah   ; 0x0677 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 05eh, 0e2h   ; 0x067b x87 hint (XL1628)
        FP      @Op6_0000$qnv  090h, 09bh, 066h, 08bh, 046h, 0eeh   ; 0x067f x87 hint (XL1628)
        DB 066h, 089h, 046h, 0fah    ; 0x006e (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dbh, 046h, 0fah   ; 0x0689 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dch, 06eh, 0e2h   ; 0x068d x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 05eh, 0e2h   ; 0x0691 x87 hint (XL1628)
        FP      @Op6_0000$qnv  090h, 09bh, 066h, 08bh, 046h, 0f2h   ; 0x0695 x87 hint (XL1628)
        DB 066h, 02bh, 046h, 0f6h, 066h    ; 0x0084 (XL1628)
        DB 089h, 046h, 0fah    ; 0x0089 (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dbh, 046h, 0fah   ; 0x06a3 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dch, 04eh, 0e2h   ; 0x06a7 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 05eh, 0e2h   ; 0x06ab x87 hint (XL1628)
        FP      @Op6_0000$qnv  090h, 09bh, 066h, 08bh, 046h, 0eah   ; 0x06af x87 hint (XL1628)
        DB 066h, 02bh, 046h, 0eeh, 066h, 089h, 046h, 0fah    ; 0x009e (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dbh, 046h, 0fah   ; 0x06bd x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dch, 07eh, 0e2h   ; 0x06c1 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 05eh, 0e2h   ; 0x06c5 x87 hint (XL1628)
        FP      @Op6_0000$qnv  090h, 09bh, 066h, 08bh, 046h, 0f6h   ; 0x06c9 x87 hint (XL1628)
        DB 066h    ; 0x00b8 (XL1628)
        DB 089h, 046h, 0fah    ; 0x00b9 (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dbh, 046h, 0fah   ; 0x06d3 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dch, 046h, 0e2h   ; 0x06d7 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 05eh, 0e2h   ; 0x06db x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 046h, 0e2h   ; 0x06df x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0d9h, 0eeh   ; 0x06e3 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0deh, 0d9h   ; 0x06e6 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 07eh, 0fah   ; 0x06e9 x87 hint (XL1628)
        FP      @Op6_0000$qnv  090h, 09bh, 08bh, 046h, 0fah   ; 0x06ed x87 hint (XL1628)
        DB 09eh, 076h, 00bh    ; 0x00db (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 046h, 0e2h   ; 0x06f5 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0d8h, 026h, 0f4h, 018h   ; 0x06f9 x87 hint (XL1628)
        DB 0ebh, 009h    ; 0x00e7 (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 046h, 0e2h   ; 0x0700 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0d8h, 006h, 0f4h, 018h   ; 0x0704 x87 hint (XL1628)
        CALL    FAR PTR @Op1_11dd$qnv                  ; 0x0709 9a +st3 -> (1,0x11dd) EMITTED
        DB 066h, 0c1h                                  ; 0x070e
        DB 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 089h, 046h, 00ah, 08bh, 056h, 00ch, 08bh, 046h ; 0x0710
        DB 00ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0720
FN0728:
@Op28_0728$qnv:                         ; mint @ 0x0728 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh    ; 0x0111 (XL1628)
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0730
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0734 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 00ch    ; 0x0739
        DB 000h, 074h, 06fh, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 019h, 0c4h ; 0x0740
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 019h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 011h, 07dh ; 0x0750
        DB 010h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 011h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h ; 0x0760
        DB 019h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 019h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h ; 0x0770
        DB 015h, 07eh, 010h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 015h, 0c4h, 05eh, 006h, 066h, 026h ; 0x0780
        DB 089h, 047h, 019h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h ; 0x0790
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 030h, 083h, 0c4h, 008h, 089h, 056h, 00ch, 089h, 046h, 00ah ; 0x07a0
        DB 0ebh, 000h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h ; 0x07b0
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 04ch, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x07c0
FN07cd:
@Op28_07cd$qnv:                         ; mint @ 0x07cd (XL1628 provider round)
        DB 08ch, 0d0h, 090h    ; 0x01b6 (XL1628)
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x07d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x07da 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h                                        ; 0x07df
        DB 05eh, 006h, 026h, 080h, 07fh, 00ch, 000h, 074h, 07eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h ; 0x07e0
        DB 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 050h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h ; 0x07f0
        DB 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h ; 0x0800
        DB 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0fah, 066h, 026h ; 0x0810
        DB 089h, 047h, 019h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 019h, 0c4h, 05eh, 006h, 066h, 026h ; 0x0820
        DB 03bh, 047h, 011h, 07dh, 010h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 011h, 0c4h, 05eh, 006h ; 0x0830
        DB 066h, 026h, 089h, 047h, 019h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 019h, 0c4h, 05eh, 006h ; 0x0840
        DB 066h, 026h, 03bh, 047h, 015h, 07eh, 010h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 015h, 0c4h ; 0x0850
        DB 05eh, 006h, 066h, 026h, 089h, 047h, 019h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0860
FN086e:
@Op28_086e$qnv:                         ; mint @ 0x086e (XL1628 provider round)
        DB 08ch, 0d0h    ; 0x0257 (XL1628)
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0870
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x087b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 00ch, 000h, 074h, 04ch, 0c4h, 05eh, 006h, 066h, 026h, 081h ; 0x0880
        DB 07fh, 019h, 000h, 000h, 000h, 080h, 075h, 030h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh ; 0x0890
        DB 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 050h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 008h ; 0x08a0
        DB 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 008h ; 0x08b0
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 0ebh, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 019h ; 0x08c0
        DB 066h, 089h, 046h, 0fah, 0ebh, 019h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h ; 0x08d0
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 050h, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 08bh ; 0x08e0
        DB 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x08f0
FN08fc:
@Op28_08fc$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x08fc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0900
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0908 9a +st3 -> (1,0x41cb) EMITTED
        DB 083h, 07eh, 006h                            ; 0x090d
        DB 001h, 075h, 005h, 0b8h, 002h, 000h, 0ebh, 003h, 0b8h, 003h, 000h, 050h ; 0x0910
        CALL    FAR PTR GETSYSTEMMETRICS                ; 0x091c 9a +st3 -> IMPORT#3:179 EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0921
FN0925:
@Op28_0925$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0925
        DB 0c0h                                        ; 0x0930
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0931 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00eh, 066h, 083h, 07eh, 006h, 000h, 075h ; 0x0936
        DB 016h, 06ah, 02ah                            ; 0x0940
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x0943 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h ; 0x0948
        DB 006h, 00bh, 0c2h, 00fh, 084h, 000h, 001h, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 056h, 0ffh, 076h ; 0x0950
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 098h, 0f6h, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x0960; e8 -> 0x0000 cross-cell
        DB 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 074h, 00dh, 01eh, 068h, 0f8h, 018h, 066h, 06ah, 000h ; 0x0970; st2@0x0972 (28,0x0d6c) RAW/DEBT
        DB 080h, 07eh, 01ah, 000h, 074h, 008h, 066h, 0b8h, 000h, 000h, 000h, 010h, 0ebh, 003h, 066h, 033h ; 0x0980
        DB 0c0h, 066h, 00dh, 000h, 000h, 000h, 044h, 066h, 050h, 083h, 07eh, 014h, 001h, 075h, 008h, 066h ; 0x0990
        DB 0b8h, 001h, 000h, 000h, 000h, 0ebh, 003h, 066h, 033h, 0c0h, 066h, 05ah, 066h, 00bh, 0d0h, 066h ; 0x09a0
        DB 052h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x09b0
        CALL    FAR PTR @Op38_0f01$qnv                 ; 0x09bf 9a +st3 -> (38,0x0f01) EMITTED
        DB 083h, 0c4h, 004h, 050h, 056h, 0ffh, 036h, 004h, 02dh, 066h, 06ah, 000h ; 0x09c4
        CALL    FAR PTR CREATEWINDOW                ; 0x09d0 9a +st3 -> IMPORT#3:41 EMITTED
        DB 0c4h, 05eh, 006h, 026h, 089h, 047h, 023h, 0c4h, 05eh, 006h, 026h ; 0x09d5
        DB 0c6h, 047h, 025h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x09e0
        CALL    FAR PTR @Op38_0f9b$qnv                 ; 0x09ea 9a +st3 -> (38,0x0f9b) EMITTED
        DB 083h                                        ; 0x09ef
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 028h, 026h, 089h, 047h, 026h, 0c4h, 05eh, 006h ; 0x09f0
        DB 026h, 083h, 07fh, 023h, 000h, 074h, 050h, 066h, 06ah, 000h, 066h, 06ah, 000h, 0ffh, 076h, 008h ; 0x0a00
        DB 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 028h, 083h, 0c4h, 00ch ; 0x0a10
        DB 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h ; 0x0a20
        DB 0ffh, 05fh, 038h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 025h, 001h, 0ffh, 076h ; 0x0a30
        DB 012h, 0ffh, 076h, 010h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh ; 0x0a40
        DB 026h, 0ffh, 05fh, 054h, 083h, 0c4h, 008h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h ; 0x0a50
        DB 08bh, 046h, 006h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0a60
FN0a68:
@Op28_0a68$qnv:                         ; mint @ 0x0a68 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh    ; 0x0451 (XL1628)
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0a70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a74 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh    ; 0x0a79
        DB 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h, 047h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x0a80
        DB 002h, 000h, 000h, 026h, 0c7h, 007h, 074h, 00dh, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 023h, 000h ; 0x0a90; st2@0x0a91 (28,0x0d6c) RAW/DEBT
        DB 074h, 00ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 023h ; 0x0aa0
        CALL    FAR PTR DESTROYWINDOW                ; 0x0aa9 9a +st3 -> IMPORT#3:53 EMITTED
        DB 06ah, 000h                                  ; 0x0aae
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0d6h, 0f5h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h ; 0x0ab0; e8 -> 0x0090 cross-cell
        DB 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0ac0
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x0ac9 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h                                  ; 0x0ace
        DB 004h, 05eh, 01fh, 05dh, 04dh, 0cbh          ; 0x0ad0
FN0ad6:
@Op28_0ad6$qnv:                         ; mint @ 0x0ad6 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h    ; 0x04bf (XL1628)
        DB 033h, 0c0h                                  ; 0x0ae0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ae2 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 081h, 07eh, 00ah, 000h, 080h, 0ffh, 0ffh, 07ch ; 0x0ae7
        DB 00ah, 066h, 081h, 07eh, 00eh, 0ffh, 07fh, 000h, 000h, 07eh, 039h, 066h, 068h, 0ffh, 07fh, 000h ; 0x0af0
        DB 000h, 066h, 068h, 000h, 080h, 0ffh, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h ; 0x0b00
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 044h, 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 00eh, 066h, 0ffh ; 0x0b10
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x0b20
        DB 05fh, 024h, 0ebh, 012h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x0b30
        DB 076h, 006h, 00eh, 0e8h, 017h, 0f9h, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x0b40; e8 -> 0x045d cross-cell

; DEBT rows:
;   0x0677 st5 -> IMPORT#2:0
;   0x067b st5 -> IMPORT#2:0
;   0x067f st5 -> IMPORT#3:0
;   0x0689 st5 -> IMPORT#2:0
;   0x068d st5 -> IMPORT#2:0
;   0x0691 st5 -> IMPORT#2:0
;   0x0695 st5 -> IMPORT#3:0
;   0x06a3 st5 -> IMPORT#2:0
;   0x06a7 st5 -> IMPORT#2:0
;   0x06ab st5 -> IMPORT#2:0
;   0x06af st5 -> IMPORT#3:0
;   0x06bd st5 -> IMPORT#2:0
;   0x06c1 st5 -> IMPORT#2:0
;   0x06c5 st5 -> IMPORT#2:0
;   0x06c9 st5 -> IMPORT#3:0
;   0x06d3 st5 -> IMPORT#2:0
;   0x06d7 st5 -> IMPORT#2:0
;   0x06db st5 -> IMPORT#2:0
;   0x06df st5 -> IMPORT#2:0
;   0x06e3 st5 -> IMPORT#2:0
;   0x06e6 st5 -> IMPORT#2:0
;   0x06e9 st5 -> IMPORT#2:0
;   0x06ed st5 -> IMPORT#3:0
;   0x06f5 st5 -> IMPORT#2:0
;   0x06f9 st5 -> IMPORT#2:0
;   0x0700 st5 -> IMPORT#2:0
;   0x0704 st5 -> IMPORT#2:0
;   0x0972 st2 -> (28,0x0d6c)
;   0x0a91 st2 -> (28,0x0d6c)

SEG28C  ENDS
        END
