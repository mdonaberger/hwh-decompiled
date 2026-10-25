; GA025CT.ASM - TASM ladder cell 9: the pose-class family
; [0x025c,0x045f) 515 B of MAIN16.DLL seg 27 (session-13 residuals).
; Replaces the BCC GA025C.OBJ (518 B; the +3 = si-frame +5 / pop-cx -2 /
; or->cmp re-test +3 / ss-prefix drop -1 / posequery99 74-00 drop -2 /
; one extra les -3 +6-3... net +3, first divergence 0x026d - the class
; that blocked positional equality from 8% in).
;
; FUNCTIONS (target spans, module base 0x025c):
;   PoseCreate  @0x025c 272 B  (public rel 0x000)
;   PoseDestroy @0x036c 109 B  (public rel 0x110)
;   PoseReset1  @0x03d9  86 B  (public rel 0x17d)
;   PoseQuery99 @0x042f  27 B  (public rel 0x1d3)
;   PoseNoop    @0x044a  21 B  (public rel 0x1ee)
;
; RECORDS (26 in target): EMITTED 24 - 5x st2 DGROUP loader cells
; (0x25d/0x36d/0x3da/0x430/0x44b, `mov ax,DGROUP`), 5x chkstk POINTER
; (0x269/0x379/0x3e6/0x43c/0x457 -> seg1:0x4106), FarAlloc (0x277 ->
; seg1:0x402a), PoseInit7 (0x29a -> seg7:0x25c), TextListInit (0x2bd ->
; seg34:0x0e42), ListAppendStr x5 (0x2e5/0x301/0x31d/0x339/0x355 ->
; seg34:0x10a6), EntryRelease (0x3a9 -> seg34:0x0f3c), PoseCleanup7
; (0x3b9 -> seg7:0x0303), FarFree (0x3cd -> seg1:0x3f8a), PoseField7
; (0x3fd -> seg7:0x04db), PoseMode7 x2 (0x40f/0x421 -> seg7:0x0584).
; LITERAL-DEBT 2 (G2 ledger): the pose-pair stamps at 0x02a8/0x0395
; (OFFSET+add t1=27 t2=0x045f) park as literals - the BCC GA025C.OBJ
; carried the 2 landed records (t2=0x0462 placement-shifted); the cell
; re-books them to the GB07E5T/GC0CDAT/GE160CT literal class (records
; land at G2; seg_cmp masks both sides - stamps-session12 sec.5).
; Near-abs ds pushes (strings 0x1e5c/0x1e7d/0x1eb5/0x1efc/0x1f52,
; ss:[0x10]) carry no records (the established render).
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   @FarAlloc$qus:FAR
        EXTRN   @FarFree$qnv:FAR
        EXTRN   @EntryRelease$qnvus:FAR
        EXTRN   @TextListInit$qnvt1:FAR
        EXTRN   @ListAppendStr$qnvt1:FAR
        EXTRN   @PoseInit7$qnvusususus:FAR
        EXTRN   @PoseCleanup7$qnvus:FAR
        EXTRN   @PoseField7$qnvust1:FAR
        EXTRN   @PoseMode7$qnvusus:FAR

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @PoseCreate$qnvusus
        PUBLIC  @PoseDestroy$qnvus
        PUBLIC  @PoseReset1$qnv
        PUBLIC  @PoseQuery99$qnvususus
        PUBLIC  @PoseNoop$qv
        ASSUME  cs:SEG27

; --- PoseCreate @0x025c (272 B) --------------------------------------
@PoseCreate$qnvusus:
        mov     ax, DGROUP             ; 0x025c b8 +st2@0x025d
        inc     bp                     ; 0x025f
        push    bp                     ; 0x0260
        mov     bp, sp                 ; 0x0261
        push    ds                     ; 0x0263
        mov     ds, ax                 ; 0x0264
        xor     ax, ax                 ; 0x0266 (frame 0)
        call    FAR PTR F_CHKSTK@      ; 0x0268 9a +st3@0x0269
        cmp     dword ptr [bp+6], 0    ; 0x026d 66 83 7e 06 00
        jne     PCINIT                 ; 0x0272 75 16
        push    26h                    ; 0x0274 6a 26
        call    FAR PTR @FarAlloc$qus  ; 0x0276 +st3@0x0277
        add     sp, 2                  ; 0x027b 83 c4 02 (NOT pop cx)
        mov     word ptr [bp+8], dx    ; 0x027e
        mov     word ptr [bp+6], ax    ; 0x0281
        or      ax, dx                 ; 0x0284 0b c2 (NOT cmp-reload)
        je      PCDONE                 ; 0x0286 0f 84 d2 00 (long)
PCINIT: push    -1                     ; 0x028a 6a ff
        push    2                      ; 0x028c 6a 02
        push    1                      ; 0x028e 6a 01
        push    word ptr [bp+0Ah]      ; 0x0290 ff 76 0a
        push    word ptr [bp+8]        ; 0x0293
        push    word ptr [bp+6]        ; 0x0296
        call    FAR PTR @PoseInit7$qnvusususus ; 0x0299 +st3@0x029a
        add     sp, 0Ch                ; 0x029e
        les     bx, [bp+6]             ; 0x02a1 c4 5e 06
        mov     word ptr es:[bx+2], 0  ; 0x02a4 26 c7 47 02 00 00 (stamp A: literal, rec G2)
        mov     word ptr es:[bx], 0467h ; 0x02aa 26 c7 07 67 04 (lit)
        db      66h, 6ah, 00h          ; 0x02af push.d 0 (66 6a 00)
        mov     ax, word ptr [bp+6]    ; 0x02b2
        add     ax, 16h                ; 0x02b5
        push    word ptr [bp+8]        ; 0x02b8
        push    ax                     ; 0x02bb
        call    FAR PTR @TextListInit$qnvt1 ; 0x02bc +st3@0x02bd
        add     sp, 8                  ; 0x02c1
        les     bx, [bp+6]             ; 0x02c4
        mov     word ptr es:[bx+6], 0Eh ; 0x02c7
        les     bx, [bp+6]             ; 0x02cd
        mov     word ptr es:[bx+8], 0Dh ; 0x02d0
        push    ds                     ; 0x02d6 1e
        push    1E5Ch                  ; 0x02d7 68 5c 1e (near-abs, no rec)
        mov     ax, word ptr [bp+6]    ; 0x02da
        add     ax, 16h                ; 0x02dd
        push    word ptr [bp+8]        ; 0x02e0
        push    ax                     ; 0x02e3
        call    FAR PTR @ListAppendStr$qnvt1 ; 0x02e4 +st3@0x02e5
        add     sp, 8                  ; 0x02e9
        test    byte ptr [bp+0Ch], 1   ; 0x02ec f6 46 0c 01 (memory, NOT si)
        je      PCB2                   ; 0x02f0 74 16
        push    ds                     ; 0x02f2
        push    1E7Dh                  ; 0x02f3
        mov     ax, word ptr [bp+6]    ; 0x02f6
        add     ax, 16h                ; 0x02f9
        push    word ptr [bp+8]        ; 0x02fc
        push    ax                     ; 0x02ff
        call    FAR PTR @ListAppendStr$qnvt1 ; 0x0300 +st3@0x0301
        add     sp, 8                  ; 0x0305
PCB2:   test    byte ptr [bp+0Ch], 4   ; 0x0308
        je      PCB3                   ; 0x030c 74 16
        push    ds                     ; 0x030e
        push    1EB5h                  ; 0x030f
        mov     ax, word ptr [bp+6]    ; 0x0312
        add     ax, 16h                ; 0x0315
        push    word ptr [bp+8]        ; 0x0318
        push    ax                     ; 0x031b
        call    FAR PTR @ListAppendStr$qnvt1 ; 0x031c +st3@0x031d
        add     sp, 8                  ; 0x0321
PCB3:   test    byte ptr [bp+0Ch], 2   ; 0x0324
        je      PCB4                   ; 0x0328 74 16
        push    ds                     ; 0x032a
        push    1EFCh                  ; 0x032b
        mov     ax, word ptr [bp+6]    ; 0x032e
        add     ax, 16h                ; 0x0331
        push    word ptr [bp+8]        ; 0x0334
        push    ax                     ; 0x0337
        call    FAR PTR @ListAppendStr$qnvt1 ; 0x0338 +st3@0x0339
        add     sp, 8                  ; 0x033d
PCB4:   test    byte ptr [bp+0Ch], 8   ; 0x0340
        je      PCDONE                 ; 0x0344 74 16
        push    ds                     ; 0x0346
        push    1F52h                  ; 0x0347
        mov     ax, word ptr [bp+6]    ; 0x034a
        add     ax, 16h                ; 0x034d
        push    word ptr [bp+8]        ; 0x0350
        push    ax                     ; 0x0353
        call    FAR PTR @ListAppendStr$qnvt1 ; 0x0354 +st3@0x0355
        add     sp, 8                  ; 0x0359
PCDONE: inc     dword ptr ss:[0010h]   ; 0x035c 66 36 ff 06 10 00 (WITH 36)
        mov     dx, word ptr [bp+8]    ; 0x0362
        mov     ax, word ptr [bp+6]    ; 0x0365
        pop     ds                     ; 0x0368
        pop     bp                     ; 0x0369
        dec     bp                     ; 0x036a
        retf                          ; 0x036b cb

; --- PoseDestroy @0x036c (109 B) -------------------------------------
@PoseDestroy$qnvus:
        mov     ax, DGROUP             ; 0x036c b8 +st2@0x036d
        inc     bp                     ; 0x036f
        push    bp                     ; 0x0370
        mov     bp, sp                 ; 0x0371
        push    ds                     ; 0x0373
        mov     ds, ax                 ; 0x0374
        xor     ax, ax                 ; 0x0376
        call    FAR PTR F_CHKSTK@      ; 0x0378 +st3@0x0379
        push    si                     ; 0x037d 56 (target KEEPS the si cache)
        mov     si, word ptr [bp+0Ah]  ; 0x037e 8b 76 0a
        dec     dword ptr ss:[0010h]   ; 0x0381 66 36 ff 0e 10 00
        cmp     dword ptr [bp+6], 0    ; 0x0387
        je      PDOUT                  ; 0x038c 74 46
        les     bx, [bp+6]             ; 0x038e
        mov     word ptr es:[bx+2], 0  ; 0x0391 26 c7 47 02 00 00 (stamp B: literal, rec G2)
        mov     word ptr es:[bx], 0467h ; 0x0397 26 c7 07 67 04
        push    2                      ; 0x039c
        mov     ax, word ptr [bp+6]    ; 0x039e
        add     ax, 16h                ; 0x03a1
        push    word ptr [bp+8]        ; 0x03a4
        push    ax                     ; 0x03a7
        call    FAR PTR @EntryRelease$qnvus ; 0x03a8 +st3@0x03a9
        add     sp, 6                  ; 0x03ad
        push    0                      ; 0x03b0 6a 00
        push    word ptr [bp+8]        ; 0x03b2
        push    word ptr [bp+6]        ; 0x03b5
        call    FAR PTR @PoseCleanup7$qnvus ; 0x03b8 +st3@0x03b9
        add     sp, 6                  ; 0x03bd
        test    si, 1                  ; 0x03c0 f7 c6 01 00 (register form)
        je      PDOUT                  ; 0x03c4 74 0e
        push    word ptr [bp+8]        ; 0x03c6
        push    word ptr [bp+6]        ; 0x03c9
        call    FAR PTR @FarFree$qnv   ; 0x03cc +st3@0x03cd
        add     sp, 4                  ; 0x03d1
PDOUT:  pop     si                      ; 0x03d4 5e
        pop     ds                     ; 0x03d5
        pop     bp                     ; 0x03d6
        dec     bp                     ; 0x03d7
        retf                          ; 0x03d8

; --- PoseReset1 @0x03d9 (86 B) ---------------------------------------
@PoseReset1$qnv:
        mov     ax, DGROUP             ; 0x03d9 b8 +st2@0x03da
        inc     bp                     ; 0x03dc
        push    bp                     ; 0x03dd
        mov     bp, sp                 ; 0x03de
        push    ds                     ; 0x03e0
        mov     ds, ax                 ; 0x03e1
        xor     ax, ax                 ; 0x03e3
        call    FAR PTR F_CHKSTK@      ; 0x03e5 +st3@0x03e6
        mov     ax, word ptr [bp+6]    ; 0x03ea
        add     ax, 16h                ; 0x03ed
        push    word ptr [bp+8]        ; 0x03f0
        push    ax                     ; 0x03f3
        push    0Ah                    ; 0x03f4 6a 0a
        push    word ptr [bp+8]        ; 0x03f6
        push    word ptr [bp+6]        ; 0x03f9
        call    FAR PTR @PoseField7$qnvust1 ; 0x03fc +st3@0x03fd
        add     sp, 0Ah                ; 0x0401
        push    0                      ; 0x0404
        push    1                      ; 0x0406
        push    word ptr [bp+8]        ; 0x0408
        push    word ptr [bp+6]        ; 0x040b
        call    FAR PTR @PoseMode7$qnvusus ; 0x040e +st3@0x040f
        add     sp, 8                  ; 0x0413
        push    0                      ; 0x0416
        push    3                      ; 0x0418
        push    word ptr [bp+8]        ; 0x041a
        push    word ptr [bp+6]        ; 0x041d
        call    FAR PTR @PoseMode7$qnvusus ; 0x0420 +st3@0x0421
        add     sp, 8                  ; 0x0425
        mov     ax, 1                  ; 0x0428
        pop     ds                     ; 0x042b
        pop     bp                     ; 0x042c
        dec     bp                     ; 0x042d
        retf                          ; 0x042e

; --- PoseQuery99 @0x042f (27 B) --------------------------------------
@PoseQuery99$qnvususus:
        mov     ax, DGROUP             ; 0x042f b8 +st2@0x0430
        inc     bp                     ; 0x0432
        push    bp                     ; 0x0433
        mov     bp, sp                 ; 0x0434
        push    ds                     ; 0x0436
        mov     ds, ax                 ; 0x0437
        xor     ax, ax                 ; 0x0439
        call    FAR PTR F_CHKSTK@      ; 0x043b +st3@0x043c
        cmp     word ptr [bp+0Eh], 63h ; 0x0440 83 7e 0e 63
        db      74h, 00h               ; 0x0444 je +0 (degenerate; DB - the
                                       ; target's own empty-if render)
        pop     ds                     ; 0x0446
        pop     bp                     ; 0x0447
        dec     bp                     ; 0x0448
        retf                          ; 0x0449

; --- PoseNoop @0x044a (21 B) -----------------------------------------
@PoseNoop$qv:
        mov     ax, DGROUP             ; 0x044a b8 +st2@0x044b
        inc     bp                     ; 0x044d
        push    bp                     ; 0x044e
        mov     bp, sp                 ; 0x044f
        push    ds                     ; 0x0451
        mov     ds, ax                 ; 0x0452
        xor     ax, ax                 ; 0x0454
        call    FAR PTR F_CHKSTK@      ; 0x0456 +st3@0x0457
        pop     ds                     ; 0x045b
        pop     bp                     ; 0x045c
        dec     bp                     ; 0x045d
        retf                          ; 0x045e

; --- the class method table @0x045f (28 B; the TU's far-static tail).
; FOLDS PCM27.ASM's 29-B fill out of the link (its public moves here;
; EXT27.CPP:156 already refuses to stub it - no duplicate public; the
; 29th zone byte 0x047b is TLINK's own pad, never authored). Target
; records: 6 POINTER (0x045f s26:0x1068 / 0x0467 SELF 0x036c /
; 0x046b SELF 0x03d9 / 0x046f SELF 0x042f / 0x0473 s7:0x03ae /
; 0x0477 SELF 0x044a). EMITTED 4 (DD FAR PTR SELF, the DT27 law);
; 2 PARKED LITERALS (entry[0] s26:0x1068 = the unwired ord-26 lane;
; entry[5] s7:0x03ae = G2-side unnamed) -> G2 literal ledger, the
; GC0CDAT seg08 precedent. Entry[1] NULL (no record, both sides).
        PUBLIC  _PoseClassMethods
_PoseClassMethods LABEL DWORD
        DD      0FFFFh                  ; 0x045f [0] s26:0x1068 PARKED (rec G2)
        DD      0                       ; 0x0463 [1] NULL
        DD      FAR PTR @PoseDestroy$qnvus   ; 0x0467 [2] SELF 0x036c
        DD      FAR PTR @PoseReset1$qnv      ; 0x046b [3] SELF 0x03d9
        DD      FAR PTR @PoseQuery99$qnvususus ; 0x046f [4] SELF 0x042f
        DD      0FFFFh                  ; 0x0473 [5] s7:0x03ae PARKED (rec G2)
        DD      FAR PTR @PoseNoop$qv    ; 0x0477 [6] SELF 0x044a

SEG27   ENDS
        END
