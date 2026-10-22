; GA04C4T.ASM - the GA04C4-family ladder cell: the WHOLE family zone
; [0x047c,0x0c18) = 1,948 B of MAIN16.DLL seg 27 (gid 0x10d0), authored as
; period TASM (ticket 001-slow-ga04c4-family, 2026-10-22). ONE contribution
; replacing FOUR old OBJ slots: GA04C4.OBJ (1,587) + G27B06D8.OBJ (128) +
; GB07E5T.OBJ (104) + GB0BE1T.OBJ (55) = 1,874 -> 1,948 (+74 = the family
; -72 + G27B -2 exactly; one odd start absorbed inside - see the doc).
;
; WHY ONE CELL: the target's own near-call edges (build -> init2 x3 /
; initkey2, dup -> fromitem, initlist2 -> init2) resolve at ASSEMBLY time
; in the target (no fixup records at those sites) - they can only be
; intra-module. The 1994 family was one physical module stream; we render
; it as one TASM module (the GA48T 'whole zone, ONE module' law).
;
; STRUCTURE (all offsets = target seg27):
;   [0x047c,0x04c4)  72 B  module block: 3 x 14-B TD cells + 12-B tail +
;                          3 selector chains (GA48T's own block shape)
;   [0x04c4,0x055a) 150 B  MenuEntryInit2   (armed; GA48T fn1 byte-twin)
;   [0x055a,0x0596)  60 B  mid-block (10+14+14+12 cells + 2 chains)
;   [0x0596,0x0619) 131 B  MenuEntryInitList2 (armed; fn2 byte-twin)
;   [0x0619,0x0655)  60 B  mid-block
;   [0x0655,0x06d8) 131 B  MenuEntryInitKey2 (armed; fn3 byte-twin)
;   [0x06d8,0x075a) 130 B  MenuEntryCtor    (unarmed; the pop-cx class
;                          closed: add sp,2 + or-test + ss-forms)
;   [0x075a,0x07e5) 139 B  MenuEntryFromItem (unarmed; lcall entrymatches
;                          form + single-les chaining + ss-inc)
;   [0x07e5,0x084d) 104 B  MenuEntryDtor    (GB07E5T verbatim)
;   [0x084d,0x0871)  36 B  TU-D head block (seg8 ptr cell + 2 TD cells +
;                          tail + chain)
;   [0x0871,0x091c) 171 B  MenuEntryDup    (armed; the [bp-0x24] park)
;   [0x091c,0x0982) 102 B  TU-D mid-block (4x10 + 3x14 cells + tail +
;                          3 chains)
;   [0x0982,0x0ab2) 304 B  MenuEntryBuild  (armed; the [bp+X]+const push
;                          marshaling)
;   [0x0ab2,0x0afa)  72 B  module block (3 TD cells + tail + chains)
;   [0x0afa,0x0be1) 231 B  MenuEntryFormat (armed; the catch-lookup fn)
;   [0x0be1,0x0c18)  55 B  MenuEntryUnlink (GB0BE1T verbatim)
;
; RECORDS (111 in target): EMITTED 60 = st2 DGROUP x10 (every prologue) +
;   st2 SELF x6 (the armed trios' SEG cells) + st3 chkstk x10 + st3
;   ___InitExceptBlocks x6 (EXT27A scaffold today, seg55 at the T3
;   cutover) + st3 seg34 x16 (EntryInit10/EntryQuery/EntryRelease/
;   TextListInit stubs) + st3 @FarAlloc x3 + st3 seg9 x4 (EntryBaseCtor,
;   MenuAssign9, MenuCleanup9) + st3 @EntryBoundedGet (12) x1 +
;   st3 PARKED @ColorIndex x2 (session-15: the 0x0704/0x0786 lcalls are
;   same-seg PTR32 27:0x0cc2 @ColorIndex$qv — NOT @EntryMatches as first
;   authored: the target records' datum is 0x0cc2, no-arg call feeding
;   cwde/eax into EntryBaseCtor's long; a BOUND lcall gets TLINK-rewritten
;   to 90 0e e8 = session-14's first-div 0x0704 — both sites now park as
;   literals, records -> G2 literal-debt) + st3 @PopupRemove45 (45) x1 +
;   st3 @FarFree x1.
;   DEBT 51 = st3 seg4 TD cells x18 (the TDPSTUB/G2 cutover, DT27 law) +
;   st5 self chains/trio-bx x20 (BCC-codegen-only loc class) + st2
;   (27,0x0dd4) method-store selectors x6 (GB07E5T precedent) + st3/st2
;   seg8 x4 + st3 (54,0x0f2e) x1 + st3 (55,0x18c9) x1 + st3 (1,0x2bdf) x1
;   (the sprintf-class RTL call; no cand public - G2).
;
; PUBLICS: the seven old PUBDEF spellings + the ctor/dtor/unlink (the old
; G27B06D8/GB07E5T/GB0BE1T publics; DT27's DD slots resolve here).
; EXTRNs: the stub-farm names below (all resolve: EXT27/EXT27A/MTC0C6AT).
;
; SEGMENT: SEG27 WORD USE16 PUBLIC 'CODE' (1,948 B even -> no parity pad;
; GA025CT ends odd 0x47b -> this lands 0x47c exactly as the target).
;        .386 + USE16 (the 66-prefix dword forms).
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   ___InitExceptBlocks:FAR
        EXTRN   @EntryInit10$qnvt1:FAR
        EXTRN   @EntryQuery$qnvt1:FAR
        EXTRN   @EntryRelease$qnvus:FAR
        EXTRN   @TextListInit$qnvt1:FAR
        EXTRN   @FarAlloc$qus:FAR
        EXTRN   @FarFree$qnv:FAR
        EXTRN   @EntryBaseCtor$qusususususl:FAR
        EXTRN   @EntryBoundedGet$qlus:FAR
        EXTRN   @MenuAssign9$qnvt1:FAR
        EXTRN   @MenuCleanup9$qnvus:FAR
        ; SESSION-15: EXTRN @EntryMatches dropped — a mis-attribution
        ; (the target datum is @ColorIndex$qv 27:0x0cc2; the sites park
        ; as literals; the G2 re-bind demand is @ColorIndex$qv).
        EXTRN   @PopupRemove45$qnvlus:FAR

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @MenuEntryInit2$qnvt1t1
        PUBLIC  @MenuEntryInitList2$qnvt1t1
        PUBLIC  @MenuEntryInitKey2$qnvt1t1
        PUBLIC  @MenuEntryCtor$qn13MenuEntryNodeususus
        PUBLIC  @MenuEntryFromItem$qn13MenuEntryNodet1
        PUBLIC  @MenuEntryDtor$qnvus
        PUBLIC  @MenuEntryDup$qnvt1
        PUBLIC  @MenuEntryBuild$qnvt1us
        PUBLIC  @MenuEntryFormat$qnvt1
        PUBLIC  @MenuEntryUnlink$qn13MENUENTRYNODE
        ASSUME  cs:SEG27
G4BLK LABEL WORD
; -- block [0x047c,0x04c4) 72 B
        DB 0FFh, 0FFh, 000h, 000h, 004h, 000h   ; 0x047c [st3 t1=4 t2=0x2908 DEBT]
        DB 0EEh, 0FFh, 000h, 000h, 000h, 000h   ; 0x0482
        DB 000h, 000h, 0FFh, 0FFh, 000h, 000h   ; 0x0488 [st3 t1=4 t2=0x294a DEBT]
        DB 094h, 000h, 006h, 000h, 000h, 000h   ; 0x048e
        DB 000h, 000h, 000h, 000h, 0FFh, 0FFh   ; 0x0494 [st3 t1=4 t2=0x294a DEBT]
        DB 000h, 000h, 0B4h, 000h, 006h, 000h   ; 0x049a
        DB 000h, 000h, 000h, 000h, 000h, 000h   ; 0x04a0
        DB 000h, 000h, 000h, 000h, 0D0h, 0FFh   ; 0x04a6
        DB 000h, 000h, 005h, 000h, 000h, 000h   ; 0x04ac
        DB 0FFh, 0FFh, 006h, 000h, 005h, 000h   ; 0x04b2 [st5 t1=27 t2=0x047c DEBT]
        DB 004h, 000h, 0FFh, 0FFh, 00Eh, 000h   ; 0x04b8 [st5 t1=27 t2=0x048a DEBT]
        DB 005h, 000h, 004h, 000h, 0FFh, 0FFh   ; 0x04be [st5 t1=27 t2=0x0498 DEBT]
@MenuEntryInit2$qnvt1t1:
        mov     ax, DGROUP                           ; 0x04c4 +st2 DGROUP
        inc     bp                                   ; 0x04c7
        push    bp                                   ; 0x04c8
        mov     bp, sp                               ; 0x04c9
        push    ds                                   ; 0x04cb
        mov     ds, ax                               ; 0x04cc
        mov     ax, 2Eh                              ; 0x04ce
        call    FAR PTR F_CHKSTK@                    ; 0x04d1 +st3 t1=1 t2=0x4106
        mov     ax, SEG G4BLK                        ; 0x04d6 +st2 SELF ->0x047c
; 0x04d9 DEBT: mov bx, 0xffff [st5 t1=27 t2=0x04a6]
        DB 0BBh, 0FFh, 0FFh   ; 0x04d9 [st5 t1=27 t2=0x04a6 DEBT]
        call    FAR PTR ___InitExceptBlocks          ; 0x04dc +st3 t1=55 t2=0x0000
        mov     word ptr [bp-24h], 6                 ; 0x04e1
        push    word ptr [bp+0Ch]                    ; 0x04e6
        push    word ptr [bp+0Ah]                    ; 0x04e9
        push    ss                                   ; 0x04ec
        lea     ax, [bp-12h]                         ; 0x04ed
        push    ax                                   ; 0x04f0
        call    FAR PTR @EntryInit10$qnvt1           ; 0x04f1 +st3 t1=34 t2=0x0fa8
        add     sp, 8                                ; 0x04f6
        mov     word ptr [bp-24h], 0Eh               ; 0x04f9
        push    word ptr [bp+10h]                    ; 0x04fe
        push    word ptr [bp+0Eh]                    ; 0x0501
        push    ss                                   ; 0x0504
        lea     ax, [bp-12h]                         ; 0x0505
        push    ax                                   ; 0x0508
        call    FAR PTR @EntryQuery$qnvt1            ; 0x0509 +st3 t1=34 t2=0x1486
        add     sp, 8                                ; 0x050e
        push    dx                                   ; 0x0511
        push    ax                                   ; 0x0512
        push    word ptr [bp+8]                      ; 0x0513
        push    word ptr [bp+6]                      ; 0x0516
        call    FAR PTR @EntryInit10$qnvt1           ; 0x0519 +st3 t1=34 t2=0x0fa8
        add     sp, 8                                ; 0x051e
        mov     dx, word ptr [bp+8]                  ; 0x0521
        mov     ax, word ptr [bp+6]                  ; 0x0524
        mov     word ptr [bp-24h], 16h               ; 0x0527
        push    dx                                   ; 0x052c
        push    ax                                   ; 0x052d
        push    2                                    ; 0x052e
        push    ss                                   ; 0x0530
        lea     ax, [bp-12h]                         ; 0x0531
        push    ax                                   ; 0x0534
        call    FAR PTR @EntryRelease$qnvus          ; 0x0535 +st3 t1=34 t2=0x0f3c
        add     sp, 6                                ; 0x053a
        mov     word ptr [bp-24h], 0Eh               ; 0x053d
        add     word ptr [bp-16h], 4                 ; 0x0542
        adc     word ptr [bp-14h], 0                 ; 0x0546
        mov     ax, word ptr [bp-30h]                ; 0x054a
        mov     word ptr ss:[0014h], ax              ; 0x054d
        pop     ax                                   ; 0x0551
        pop     dx                                   ; 0x0552
        lea     sp, [bp-2]                           ; 0x0553
        pop     ds                                   ; 0x0556
        pop     bp                                   ; 0x0557
        dec     bp                                   ; 0x0558
        retf                                         ; 0x0559
G4B2:
; -- block [0x055a,0x0596) 60 B
        DB 0FFh, 0FFh, 000h, 000h, 004h, 000h   ; 0x055a [st3 t1=4 t2=0x2908 DEBT]
        DB 0EEh, 0FFh, 000h, 000h, 0FFh, 0FFh   ; 0x0560 [st3 t1=4 t2=0x294a DEBT]
        DB 000h, 000h, 094h, 000h, 006h, 000h   ; 0x0566
        DB 000h, 000h, 000h, 000h, 000h, 000h   ; 0x056c
        DB 0FFh, 0FFh, 000h, 000h, 0B4h, 000h   ; 0x0572 [st3 t1=4 t2=0x294a DEBT]
        DB 006h, 000h, 000h, 000h, 000h, 000h   ; 0x0578
        DB 000h, 000h, 000h, 000h, 000h, 000h   ; 0x057e
        DB 0D0h, 0FFh, 000h, 000h, 005h, 000h   ; 0x0584
        DB 000h, 000h, 0FFh, 0FFh, 006h, 000h   ; 0x058a [st5 t1=27 t2=0x055a DEBT]
        DB 005h, 000h, 004h, 000h, 0FFh, 0FFh   ; 0x0590 [st5 t1=27 t2=0x0572 DEBT]
@MenuEntryInitList2$qnvt1t1:
        mov     ax, DGROUP                           ; 0x0596 +st2 DGROUP
        inc     bp                                   ; 0x0599
        push    bp                                   ; 0x059a
        mov     bp, sp                               ; 0x059b
        push    ds                                   ; 0x059d
        mov     ds, ax                               ; 0x059e
        mov     ax, 2Eh                              ; 0x05a0
        call    FAR PTR F_CHKSTK@                    ; 0x05a3 +st3 t1=1 t2=0x4106
        mov     ax, SEG G4BLK                        ; 0x05a8 +st2 SELF ->0x047c
; 0x05ab DEBT: mov bx, 0xffff [st5 t1=27 t2=0x0580]
        DB 0BBh, 0FFh, 0FFh   ; 0x05ab [st5 t1=27 t2=0x0580 DEBT]
        call    FAR PTR ___InitExceptBlocks          ; 0x05ae +st3 t1=55 t2=0x0000
        mov     word ptr [bp-24h], 6                 ; 0x05b3
        push    word ptr [bp+10h]                    ; 0x05b8
        push    word ptr [bp+0Eh]                    ; 0x05bb
        push    word ptr [bp+0Ch]                    ; 0x05be
        push    word ptr [bp+0Ah]                    ; 0x05c1
        push    ss                                   ; 0x05c4
        lea     ax, [bp-12h]                         ; 0x05c5
        push    ax                                   ; 0x05c8
        call    FAR PTR @TextListInit$qnvt1          ; 0x05c9 +st3 t1=34 t2=0x0e42
        add     sp, 8                                ; 0x05ce
        push    dx                                   ; 0x05d1
        push    ax                                   ; 0x05d2
        push    word ptr [bp+8]                      ; 0x05d3
        push    word ptr [bp+6]                      ; 0x05d6
        push    cs                                   ; 0x05d9
        call    NEAR PTR @MenuEntryInit2$qnvt1t1     ; 0x05da
        add     sp, 0Ch                              ; 0x05dd
        mov     dx, word ptr [bp+8]                  ; 0x05e0
        mov     ax, word ptr [bp+6]                  ; 0x05e3
        mov     word ptr [bp-24h], 0Eh               ; 0x05e6
        push    dx                                   ; 0x05eb
        push    ax                                   ; 0x05ec
        push    2                                    ; 0x05ed
        push    ss                                   ; 0x05ef
        lea     ax, [bp-12h]                         ; 0x05f0
        push    ax                                   ; 0x05f3
        call    FAR PTR @EntryRelease$qnvus          ; 0x05f4 +st3 t1=34 t2=0x0f3c
        add     sp, 6                                ; 0x05f9
        mov     word ptr [bp-24h], 6                 ; 0x05fc
        add     word ptr [bp-16h], 4                 ; 0x0601
        adc     word ptr [bp-14h], 0                 ; 0x0605
        mov     ax, word ptr [bp-30h]                ; 0x0609
        mov     word ptr ss:[0014h], ax              ; 0x060c
        pop     ax                                   ; 0x0610
        pop     dx                                   ; 0x0611
        lea     sp, [bp-2]                           ; 0x0612
        pop     ds                                   ; 0x0615
        pop     bp                                   ; 0x0616
        dec     bp                                   ; 0x0617
        retf                                         ; 0x0618
G4B3:
; -- block [0x0619,0x0655) 60 B
        DB 0FFh, 0FFh, 000h, 000h, 004h, 000h   ; 0x0619 [st3 t1=4 t2=0x2908 DEBT]
        DB 0EEh, 0FFh, 000h, 000h, 0FFh, 0FFh   ; 0x061f [st3 t1=4 t2=0x294a DEBT]
        DB 000h, 000h, 094h, 000h, 006h, 000h   ; 0x0625
        DB 000h, 000h, 000h, 000h, 000h, 000h   ; 0x062b
        DB 0FFh, 0FFh, 000h, 000h, 0B4h, 000h   ; 0x0631 [st3 t1=4 t2=0x294a DEBT]
        DB 006h, 000h, 000h, 000h, 000h, 000h   ; 0x0637
        DB 000h, 000h, 000h, 000h, 000h, 000h   ; 0x063d
        DB 0D0h, 0FFh, 000h, 000h, 005h, 000h   ; 0x0643
        DB 000h, 000h, 0FFh, 0FFh, 006h, 000h   ; 0x0649 [st5 t1=27 t2=0x0619 DEBT]
        DB 005h, 000h, 004h, 000h, 0FFh, 0FFh   ; 0x064f [st5 t1=27 t2=0x0631 DEBT]
@MenuEntryInitKey2$qnvt1t1:
        mov     ax, DGROUP                           ; 0x0655 +st2 DGROUP
        inc     bp                                   ; 0x0658
        push    bp                                   ; 0x0659
        mov     bp, sp                               ; 0x065a
        push    ds                                   ; 0x065c
        mov     ds, ax                               ; 0x065d
        mov     ax, 2Eh                              ; 0x065f
        call    FAR PTR F_CHKSTK@                    ; 0x0662 +st3 t1=1 t2=0x4106
        mov     ax, SEG G4BLK                        ; 0x0667 +st2 SELF ->0x047c
; 0x066a DEBT: mov bx, 0xffff [st5 t1=27 t2=0x063f]
        DB 0BBh, 0FFh, 0FFh   ; 0x066a [st5 t1=27 t2=0x063f DEBT]
        call    FAR PTR ___InitExceptBlocks          ; 0x066d +st3 t1=55 t2=0x0000
        mov     word ptr [bp-24h], 6                 ; 0x0672
        push    word ptr [bp+10h]                    ; 0x0677
        push    word ptr [bp+0Eh]                    ; 0x067a
        push    ss                                   ; 0x067d
        lea     ax, [bp-12h]                         ; 0x067e
        push    ax                                   ; 0x0681
        call    FAR PTR @TextListInit$qnvt1          ; 0x0682 +st3 t1=34 t2=0x0e42
        add     sp, 8                                ; 0x0687
        push    dx                                   ; 0x068a
        push    ax                                   ; 0x068b
        push    word ptr [bp+0Ch]                    ; 0x068c
        push    word ptr [bp+0Ah]                    ; 0x068f
        push    word ptr [bp+8]                      ; 0x0692
        push    word ptr [bp+6]                      ; 0x0695
        push    cs                                   ; 0x0698
        call    NEAR PTR @MenuEntryInit2$qnvt1t1     ; 0x0699
        add     sp, 0Ch                              ; 0x069c
        mov     dx, word ptr [bp+8]                  ; 0x069f
        mov     ax, word ptr [bp+6]                  ; 0x06a2
        mov     word ptr [bp-24h], 0Eh               ; 0x06a5
        push    dx                                   ; 0x06aa
        push    ax                                   ; 0x06ab
        push    2                                    ; 0x06ac
        push    ss                                   ; 0x06ae
        lea     ax, [bp-12h]                         ; 0x06af
        push    ax                                   ; 0x06b2
        call    FAR PTR @EntryRelease$qnvus          ; 0x06b3 +st3 t1=34 t2=0x0f3c
        add     sp, 6                                ; 0x06b8
        mov     word ptr [bp-24h], 6                 ; 0x06bb
        add     word ptr [bp-16h], 4                 ; 0x06c0
        adc     word ptr [bp-14h], 0                 ; 0x06c4
        mov     ax, word ptr [bp-30h]                ; 0x06c8
        mov     word ptr ss:[0014h], ax              ; 0x06cb
        pop     ax                                   ; 0x06cf
        pop     dx                                   ; 0x06d0
        lea     sp, [bp-2]                           ; 0x06d1
        pop     ds                                   ; 0x06d4
        pop     bp                                   ; 0x06d5
        dec     bp                                   ; 0x06d6
        retf                                         ; 0x06d7
@MenuEntryCtor$qn13MenuEntryNodeususus:
        mov     ax, DGROUP                           ; 0x06d8 +st2 DGROUP
        inc     bp                                   ; 0x06db
        push    bp                                   ; 0x06dc
        mov     bp, sp                               ; 0x06dd
        push    ds                                   ; 0x06df
        mov     ds, ax                               ; 0x06e0
        xor     ax, ax                               ; 0x06e2
        call    FAR PTR F_CHKSTK@                    ; 0x06e4 +st3 t1=1 t2=0x4106
        cmp     dword ptr [bp+6], 0                  ; 0x06e9
        jne     L704                                 ; 0x06ee
        push    4Ah                                  ; 0x06f0
        call    FAR PTR @FarAlloc$qus                ; 0x06f2 +st3 t1=1 t2=0x402a
        add     sp, 2                                ; 0x06f7
        mov     word ptr [bp+8], dx                  ; 0x06fa
        mov     word ptr [bp+6], ax                  ; 0x06fd
        or      ax, dx                               ; 0x0700
        je      L74A                                 ; 0x0702
L704:
        db      09Ah, 0FFh, 0FFh, 000h, 000h ; 0x0704 lcall 27:0x0cc2 @ColorIndex PARKED (G2 row)
        cwde                                         ; 0x0709
        push    eax                                  ; 0x070b
        push    4                                    ; 0x070d
        push    word ptr [bp+0Ch]                    ; 0x070f
        push    word ptr [bp+0Ah]                    ; 0x0712
        push    word ptr [bp+8]                      ; 0x0715
        push    word ptr [bp+6]                      ; 0x0718
        call    FAR PTR @EntryBaseCtor$qusususususl  ; 0x071b +st3 t1=9 t2=0x09ac
        add     sp, 0Eh                              ; 0x0720
        les     bx, [bp+6]                           ; 0x0723
; 0x0726 DEBT: mov word ptr es:[bx + 2], 0 [st2 t1=27 t2=0x0dd4]
        DB 026h, 0C7h, 047h, 002h, 000h, 000h   ; 0x0726 [st2 t1=27 t2=0x0dd4 DEBT]
        mov     word ptr es:[bx], 0DDCh              ; 0x072c
        les     bx, [bp+6]                           ; 0x0731
; 0x0734 DEBT: mov word ptr es:[bx + 0x1a], 0 [st2 t1=27 t2=0x0dd4]
        DB 026h, 0C7h, 047h, 01Ah, 000h, 000h   ; 0x0734 [st2 t1=27 t2=0x0dd4 DEBT]
        mov     word ptr es:[bx+18h], 0E38h          ; 0x073a
        les     bx, [bp+6]                           ; 0x0740
        mov     ax, word ptr [bp+0Eh]                ; 0x0743
        mov     word ptr es:[bx+48h], ax             ; 0x0746
L74A:
        inc     dword ptr ss:[0010h]                 ; 0x074a
        mov     dx, word ptr [bp+8]                  ; 0x0750
        mov     ax, word ptr [bp+6]                  ; 0x0753
        pop     ds                                   ; 0x0756
        pop     bp                                   ; 0x0757
        dec     bp                                   ; 0x0758
        retf                                         ; 0x0759
@MenuEntryFromItem$qn13MenuEntryNodet1:
        mov     ax, DGROUP                           ; 0x075a +st2 DGROUP
        inc     bp                                   ; 0x075d
        push    bp                                   ; 0x075e
        mov     bp, sp                               ; 0x075f
        push    ds                                   ; 0x0761
        mov     ds, ax                               ; 0x0762
        xor     ax, ax                               ; 0x0764
        call    FAR PTR F_CHKSTK@                    ; 0x0766 +st3 t1=1 t2=0x4106
        cmp     dword ptr [bp+6], 0                  ; 0x076b
        jne     L786                                 ; 0x0770
        push    4Ah                                  ; 0x0772
        call    FAR PTR @FarAlloc$qus                ; 0x0774 +st3 t1=1 t2=0x402a
        add     sp, 2                                ; 0x0779
        mov     word ptr [bp+8], dx                  ; 0x077c
        mov     word ptr [bp+6], ax                  ; 0x077f
        or      ax, dx                               ; 0x0782
        je      L7D5                                 ; 0x0784
L786:
        db      09Ah, 0FFh, 0FFh, 000h, 000h ; 0x0786 lcall 27:0x0cc2 @ColorIndex PARKED (G2 row)
        cwde                                         ; 0x078b
        push    eax                                  ; 0x078d
        push    4                                    ; 0x078f
        les     bx, [bp+0Ah]                         ; 0x0791
        push    word ptr es:[bx+46h]                 ; 0x0794
        push    word ptr es:[bx+44h]                 ; 0x0798
        push    word ptr [bp+8]                      ; 0x079c
        push    word ptr [bp+6]                      ; 0x079f
        call    FAR PTR @EntryBaseCtor$qusususususl  ; 0x07a2 +st3 t1=9 t2=0x09ac
        add     sp, 0Eh                              ; 0x07a7
        les     bx, [bp+6]                           ; 0x07aa
; 0x07ad DEBT: mov word ptr es:[bx + 2], 0 [st2 t1=27 t2=0x0dd4]
        DB 026h, 0C7h, 047h, 002h, 000h, 000h   ; 0x07ad [st2 t1=27 t2=0x0dd4 DEBT]
        mov     word ptr es:[bx], 0DDCh              ; 0x07b3
        les     bx, [bp+6]                           ; 0x07b8
; 0x07bb DEBT: mov word ptr es:[bx + 0x1a], 0 [st2 t1=27 t2=0x0dd4]
        DB 026h, 0C7h, 047h, 01Ah, 000h, 000h   ; 0x07bb [st2 t1=27 t2=0x0dd4 DEBT]
        mov     word ptr es:[bx+18h], 0E38h          ; 0x07c1
        les     bx, [bp+0Ah]                         ; 0x07c7
        mov     ax, word ptr es:[bx+48h]             ; 0x07ca
        les     bx, [bp+6]                           ; 0x07ce
        mov     word ptr es:[bx+48h], ax             ; 0x07d1
L7D5:
        inc     dword ptr ss:[0010h]                 ; 0x07d5
        mov     dx, word ptr [bp+8]                  ; 0x07db
        mov     ax, word ptr [bp+6]                  ; 0x07de
        pop     ds                                   ; 0x07e1
        pop     bp                                   ; 0x07e2
        dec     bp                                   ; 0x07e3
        retf                                         ; 0x07e4
@MenuEntryDtor$qnvus:
        mov     ax, DGROUP                           ; 0x07e5 +st2 DGROUP
        inc     bp                                   ; 0x07e8
        push    bp                                   ; 0x07e9
        mov     bp, sp                               ; 0x07ea
        push    ds                                   ; 0x07ec
        mov     ds, ax                               ; 0x07ed
        xor     ax, ax                               ; 0x07ef
        call    FAR PTR F_CHKSTK@                    ; 0x07f1 +st3 t1=1 t2=0x4106
        push    si                                   ; 0x07f6
        mov     si, word ptr [bp+0Ah]                ; 0x07f7
        dec     dword ptr ss:[0010h]                 ; 0x07fa
        cmp     dword ptr [bp+6], 0                  ; 0x0800
        je      L848                                 ; 0x0805
        les     bx, [bp+6]                           ; 0x0807
; 0x080a DEBT: mov word ptr es:[bx + 2], 0 [st2 t1=27 t2=0x0dd4]
        DB 026h, 0C7h, 047h, 002h, 000h, 000h   ; 0x080a [st2 t1=27 t2=0x0dd4 DEBT]
        mov     word ptr es:[bx], 0DDCh              ; 0x0810
        les     bx, [bp+6]                           ; 0x0815
; 0x0818 DEBT: mov word ptr es:[bx + 0x1a], 0 [st2 t1=27 t2=0x0dd4]
        DB 026h, 0C7h, 047h, 01Ah, 000h, 000h   ; 0x0818 [st2 t1=27 t2=0x0dd4 DEBT]
        mov     word ptr es:[bx+18h], 0E38h          ; 0x081e
        push    0                                    ; 0x0824
        push    word ptr [bp+8]                      ; 0x0826
        push    word ptr [bp+6]                      ; 0x0829
        call    FAR PTR @MenuCleanup9$qnvus          ; 0x082c +st3 t1=9 t2=0x0a50
        add     sp, 6                                ; 0x0831
        test    si, 1                                ; 0x0834
        je      L848                                 ; 0x0838
        push    word ptr [bp+8]                      ; 0x083a
        push    word ptr [bp+6]                      ; 0x083d
        call    FAR PTR @FarFree$qnv                 ; 0x0840 +st3 t1=1 t2=0x3f8a
        add     sp, 4                                ; 0x0845
L848:
        pop     si                                   ; 0x0848
        pop     ds                                   ; 0x0849
        pop     bp                                   ; 0x084a
        dec     bp                                   ; 0x084b
        retf                                         ; 0x084c
G4B4:
; -- block [0x084d,0x0871) 36 B
        DB 0FFh, 0FFh, 000h, 000h, 087h, 020h   ; 0x084d [st3 t1=8 t2=0x1aad DEBT]
        DB 0FAh, 0FFh, 000h, 000h, 000h, 000h   ; 0x0853
        DB 000h, 000h, 000h, 000h, 000h, 000h   ; 0x0859
        DB 0DCh, 0FFh, 000h, 000h, 005h, 000h   ; 0x085f
        DB 000h, 000h, 0FFh, 0FFh, 006h, 000h   ; 0x0865
        DB 005h, 000h, 000h, 000h, 0FFh, 0FFh   ; 0x086b [st5 t1=27 t2=0x084d DEBT]
@MenuEntryDup$qnvt1:
        mov     ax, DGROUP                           ; 0x0871 +st2 DGROUP
        inc     bp                                   ; 0x0874
        push    bp                                   ; 0x0875
        mov     bp, sp                               ; 0x0876
        push    ds                                   ; 0x0878
        mov     ds, ax                               ; 0x0879
        mov     ax, 26h                              ; 0x087b
        call    FAR PTR F_CHKSTK@                    ; 0x087e +st3 t1=1 t2=0x4106
        mov     ax, SEG G4BLK                        ; 0x0883 +st2 SELF ->0x047c
; 0x0886 DEBT: mov bx, 0xffff [st5 t1=27 t2=0x085b]
        DB 0BBh, 0FFh, 0FFh   ; 0x0886 [st5 t1=27 t2=0x085b DEBT]
        call    FAR PTR ___InitExceptBlocks          ; 0x0889 +st3 t1=55 t2=0x0000
        cmp     dword ptr [bp+0Ah], 0                ; 0x088e
        jne     L8DD                                 ; 0x0893
        push    4Ah                                  ; 0x0895
        call    FAR PTR @FarAlloc$qus                ; 0x0897 +st3 t1=1 t2=0x402a
        add     sp, 2                                ; 0x089c
        mov     word ptr [bp-4], dx                  ; 0x089f
        mov     word ptr [bp-6], ax                  ; 0x08a2
        or      ax, dx                               ; 0x08a5
        je      L8CF                                 ; 0x08a7
        mov     word ptr [bp-18h], 0Eh               ; 0x08a9
        push    word ptr [bp+8]                      ; 0x08ae
        push    word ptr [bp+6]                      ; 0x08b1
        push    word ptr [bp-4]                      ; 0x08b4
        push    word ptr [bp-6]                      ; 0x08b7
        push    cs                                   ; 0x08ba
        call    NEAR PTR @MenuEntryFromItem$qn13MenuEntryNodet1 ; 0x08bb
        add     sp, 8                                ; 0x08be
        sub     dword ptr ss:[0010h], 0Eh            ; 0x08c1
        mov     word ptr [bp-18h], 6                 ; 0x08c8
        jmp     L8CF                                 ; 0x08cd
L8CF:
        mov     dx, word ptr [bp-4]                  ; 0x08cf
        mov     ax, word ptr [bp-6]                  ; 0x08d2
        mov     word ptr [bp-26h], dx                ; 0x08d5
        mov     word ptr [bp-28h], ax                ; 0x08d8
        jmp     L8E5                                 ; 0x08db
L8DD:
        mov     eax, dword ptr [bp+0Ah]              ; 0x08dd
        mov     dword ptr [bp-28h], eax              ; 0x08e1
L8E5:
        push    word ptr [bp-26h]                    ; 0x08e5
        push    word ptr [bp-28h]                    ; 0x08e8
        push    word ptr [bp+8]                      ; 0x08eb
        push    word ptr [bp+6]                      ; 0x08ee
        call    FAR PTR @MenuAssign9$qnvt1           ; 0x08f1 +st3 t1=9 t2=0x0b32
        add     sp, 8                                ; 0x08f6
        les     bx, [bp+6]                           ; 0x08f9
        mov     ax, word ptr es:[bx+48h]             ; 0x08fc
        les     bx, [bp-28h]                         ; 0x0900
        mov     word ptr es:[bx+48h], ax             ; 0x0903
        mov     dx, word ptr [bp-26h]                ; 0x0907
        mov     ax, word ptr [bp-28h]                ; 0x090a
        mov     bx, word ptr [bp-24h]                ; 0x090d
        mov     word ptr ss:[0014h], bx              ; 0x0910
        lea     sp, [bp-2]                           ; 0x0915
        pop     ds                                   ; 0x0918
        pop     bp                                   ; 0x0919
        dec     bp                                   ; 0x091a
        retf                                         ; 0x091b
G4B5:
; -- block [0x091c,0x0982) 102 B
        DB 0FFh, 0FFh, 000h, 000h, 004h, 000h   ; 0x091c [st3 t1=4 t2=0x2908 DEBT]
        DB 0EEh, 0FFh, 000h, 000h, 0FFh, 0FFh   ; 0x0922 [st3 t1=4 t2=0x2908 DEBT]
        DB 000h, 000h, 004h, 000h, 0DEh, 0FFh   ; 0x0928
        DB 000h, 000h, 0FFh, 0FFh, 000h, 000h   ; 0x092e [st3 t1=4 t2=0x2908 DEBT]
        DB 004h, 000h, 0CEh, 0FFh, 000h, 000h   ; 0x0934
        DB 0FFh, 0FFh, 000h, 000h, 004h, 000h   ; 0x093a [st3 t1=4 t2=0x2908 DEBT]
        DB 0BEh, 0FFh, 000h, 000h, 000h, 000h   ; 0x0940
        DB 000h, 000h, 0FFh, 0FFh, 000h, 000h   ; 0x0946 [st3 t1=4 t2=0x294a DEBT]
        DB 094h, 000h, 006h, 000h, 000h, 000h   ; 0x094c
        DB 000h, 000h, 000h, 000h, 0FFh, 0FFh   ; 0x0952 [st3 t1=4 t2=0x294a DEBT]
        DB 000h, 000h, 0B4h, 000h, 006h, 000h   ; 0x0958
        DB 000h, 000h, 000h, 000h, 000h, 000h   ; 0x095e
        DB 000h, 000h, 000h, 000h, 0A0h, 0FFh   ; 0x0964
        DB 000h, 000h, 005h, 000h, 000h, 000h   ; 0x096a
        DB 0FFh, 0FFh, 006h, 000h, 005h, 000h   ; 0x0970 [st5 t1=27 t2=0x091c DEBT]
        DB 010h, 000h, 0FFh, 0FFh, 00Eh, 000h   ; 0x0976 [st5 t1=27 t2=0x0948 DEBT]
        DB 005h, 000h, 010h, 000h, 0FFh, 0FFh   ; 0x097c [st5 t1=27 t2=0x0956 DEBT]
@MenuEntryBuild$qnvt1us:
        mov     ax, DGROUP                           ; 0x0982 +st2 DGROUP
        inc     bp                                   ; 0x0985
        push    bp                                   ; 0x0986
        mov     bp, sp                               ; 0x0987
        push    ds                                   ; 0x0989
        mov     ds, ax                               ; 0x098a
        mov     ax, 62h                              ; 0x098c
        call    FAR PTR F_CHKSTK@                    ; 0x098f +st3 t1=1 t2=0x4106
        mov     ax, SEG G4BLK                        ; 0x0994 +st2 SELF ->0x047c
; 0x0997 DEBT: mov bx, 0xffff [st5 t1=27 t2=0x0964]
        DB 0BBh, 0FFh, 0FFh   ; 0x0997 [st5 t1=27 t2=0x0964 DEBT]
        call    FAR PTR ___InitExceptBlocks          ; 0x099a +st3 t1=55 t2=0x0000
        les     bx, [bp+0Ah]                         ; 0x099f
        push    word ptr es:[bx+48h]                 ; 0x09a2
        les     bx, [bp+0Ah]                         ; 0x09a6
        push    word ptr es:[bx+46h]                 ; 0x09a9
        push    word ptr es:[bx+44h]                 ; 0x09ad
        call    FAR PTR @EntryBoundedGet$qlus        ; 0x09b1 +st3 t1=12 t2=0x0bb1
        add     sp, 6                                ; 0x09b6
        mov     word ptr [bp-62h], dx                ; 0x09b9
        mov     word ptr [bp-64h], ax                ; 0x09bc
        mov     word ptr [bp-54h], 6                 ; 0x09bf
        mov     ax, word ptr [bp+0Ah]                ; 0x09c4
        add     ax, 2Ch                              ; 0x09c7
        push    word ptr [bp+0Ch]                    ; 0x09ca
        push    ax                                   ; 0x09cd
        push    ss                                   ; 0x09ce
        mov     ax, word ptr [bp-64h]                ; 0x09cf
        add     ax, 0Eh                              ; 0x09d2
        push    word ptr [bp-62h]                    ; 0x09d5
        push    ax                                   ; 0x09d8
        push    ss                                   ; 0x09d9
        push    ds                                   ; 0x09da
        push    1F74h                                ; 0x09db
        push    ss                                   ; 0x09de
        les     bx, [bp+0Ah]                         ; 0x09df
        mov     ax, word ptr es:[bx+44h]             ; 0x09e2
        add     ax, 19h                              ; 0x09e6
        push    word ptr es:[bx+46h]                 ; 0x09e9
        push    ax                                   ; 0x09ed
        mov     ax, word ptr [bp+0Ah]                ; 0x09ee
        add     ax, 1Ch                              ; 0x09f1
        push    word ptr [bp+0Ch]                    ; 0x09f4
        push    ax                                   ; 0x09f7
        push    ss                                   ; 0x09f8
        lea     ax, [bp-12h]                         ; 0x09f9
        push    ax                                   ; 0x09fc
        push    cs                                   ; 0x09fd
        call    NEAR PTR @MenuEntryInit2$qnvt1t1     ; 0x09fe
        add     sp, 0Ch                              ; 0x0a01
        lea     ax, [bp-12h]                         ; 0x0a04
        push    ax                                   ; 0x0a07
        push    ss                                   ; 0x0a08
        lea     ax, [bp-22h]                         ; 0x0a09
        push    ax                                   ; 0x0a0c
        push    cs                                   ; 0x0a0d
        call    NEAR PTR @MenuEntryInitKey2$qnvt1t1  ; 0x0a0e
        add     sp, 0Ch                              ; 0x0a11
        lea     ax, [bp-22h]                         ; 0x0a14
        push    ax                                   ; 0x0a17
        push    ss                                   ; 0x0a18
        lea     ax, [bp-32h]                         ; 0x0a19
        push    ax                                   ; 0x0a1c
        push    cs                                   ; 0x0a1d
        call    NEAR PTR @MenuEntryInit2$qnvt1t1     ; 0x0a1e
        add     sp, 0Ch                              ; 0x0a21
        lea     ax, [bp-32h]                         ; 0x0a24
        push    ax                                   ; 0x0a27
        push    ss                                   ; 0x0a28
        lea     ax, [bp-42h]                         ; 0x0a29
        push    ax                                   ; 0x0a2c
        push    cs                                   ; 0x0a2d
        call    NEAR PTR @MenuEntryInit2$qnvt1t1     ; 0x0a2e
        add     sp, 0Ch                              ; 0x0a31
        push    2                                    ; 0x0a34
        push    ss                                   ; 0x0a36
        lea     ax, [bp-32h]                         ; 0x0a37
        push    ax                                   ; 0x0a3a
        call    FAR PTR @EntryRelease$qnvus          ; 0x0a3b +st3 t1=34 t2=0x0f3c
        add     sp, 6                                ; 0x0a40
        push    2                                    ; 0x0a43
        push    ss                                   ; 0x0a45
        lea     ax, [bp-22h]                         ; 0x0a46
        push    ax                                   ; 0x0a49
        call    FAR PTR @EntryRelease$qnvus          ; 0x0a4a +st3 t1=34 t2=0x0f3c
        add     sp, 6                                ; 0x0a4f
        push    2                                    ; 0x0a52
        push    ss                                   ; 0x0a54
        lea     ax, [bp-12h]                         ; 0x0a55
        push    ax                                   ; 0x0a58
        call    FAR PTR @EntryRelease$qnvus          ; 0x0a59 +st3 t1=34 t2=0x0f3c
        add     sp, 6                                ; 0x0a5e
        mov     word ptr [bp-54h], 0Eh               ; 0x0a61
        push    ss                                   ; 0x0a66
        lea     ax, [bp-42h]                         ; 0x0a67
        push    ax                                   ; 0x0a6a
        push    word ptr [bp+8]                      ; 0x0a6b
        push    word ptr [bp+6]                      ; 0x0a6e
        call    FAR PTR @EntryInit10$qnvt1           ; 0x0a71 +st3 t1=34 t2=0x0fa8
        add     sp, 8                                ; 0x0a76
        mov     dx, word ptr [bp+8]                  ; 0x0a79
        mov     ax, word ptr [bp+6]                  ; 0x0a7c
        mov     word ptr [bp-54h], 16h               ; 0x0a7f
        push    dx                                   ; 0x0a84
        push    ax                                   ; 0x0a85
        push    2                                    ; 0x0a86
        push    ss                                   ; 0x0a88
        lea     ax, [bp-42h]                         ; 0x0a89
        push    ax                                   ; 0x0a8c
        call    FAR PTR @EntryRelease$qnvus          ; 0x0a8d +st3 t1=34 t2=0x0f3c
        add     sp, 6                                ; 0x0a92
        mov     word ptr [bp-54h], 0Eh               ; 0x0a95
        add     word ptr [bp-46h], 4                 ; 0x0a9a
        adc     word ptr [bp-44h], 0                 ; 0x0a9e
        mov     ax, word ptr [bp-60h]                ; 0x0aa2
        mov     word ptr ss:[0014h], ax              ; 0x0aa5
        pop     ax                                   ; 0x0aa9
        pop     dx                                   ; 0x0aaa
        lea     sp, [bp-2]                           ; 0x0aab
        pop     ds                                   ; 0x0aae
        pop     bp                                   ; 0x0aaf
        dec     bp                                   ; 0x0ab0
        retf                                         ; 0x0ab1
G4B6:
; -- block [0x0ab2,0x0afa) 72 B
        DB 0FFh, 0FFh, 000h, 000h, 004h, 000h   ; 0x0ab2 [st3 t1=4 t2=0x2908 DEBT]
        DB 0EEh, 0FFh, 000h, 000h, 000h, 000h   ; 0x0ab8
        DB 000h, 000h, 0FFh, 0FFh, 000h, 000h   ; 0x0abe [st3 t1=4 t2=0x294a DEBT]
        DB 094h, 000h, 006h, 000h, 000h, 000h   ; 0x0ac4
        DB 000h, 000h, 000h, 000h, 0FFh, 0FFh   ; 0x0aca [st3 t1=4 t2=0x294a DEBT]
        DB 000h, 000h, 0B4h, 000h, 006h, 000h   ; 0x0ad0
        DB 000h, 000h, 000h, 000h, 000h, 000h   ; 0x0ad6
        DB 000h, 000h, 000h, 000h, 0D0h, 0FFh   ; 0x0adc
        DB 000h, 000h, 005h, 000h, 000h, 000h   ; 0x0ae2
        DB 0FFh, 0FFh, 006h, 000h, 005h, 000h   ; 0x0ae8 [st5 t1=27 t2=0x0ab2 DEBT]
        DB 004h, 000h, 0FFh, 0FFh, 00Eh, 000h   ; 0x0aee [st5 t1=27 t2=0x0ac0 DEBT]
        DB 005h, 000h, 004h, 000h, 0FFh, 0FFh   ; 0x0af4 [st5 t1=27 t2=0x0ace DEBT]
@MenuEntryFormat$qnvt1:
        mov     ax, DGROUP                           ; 0x0afa +st2 DGROUP
        inc     bp                                   ; 0x0afd
        push    bp                                   ; 0x0afe
        mov     bp, sp                               ; 0x0aff
        push    ds                                   ; 0x0b01
        mov     ds, ax                               ; 0x0b02
        mov     ax, 0B2h                             ; 0x0b04
        call    FAR PTR F_CHKSTK@                    ; 0x0b07 +st3 t1=1 t2=0x4106
        mov     ax, SEG G4BLK                        ; 0x0b0c +st2 SELF ->0x047c
; 0x0b0f DEBT: mov bx, 0xffff [st5 t1=27 t2=0x0adc]
        DB 0BBh, 0FFh, 0FFh   ; 0x0b0f [st5 t1=27 t2=0x0adc DEBT]
        call    FAR PTR ___InitExceptBlocks          ; 0x0b12 +st3 t1=55 t2=0x0000
        les     bx, [bp+0Ah]                         ; 0x0b17
        push    word ptr es:[bx+48h]                 ; 0x0b1a
        les     bx, [bp+0Ah]                         ; 0x0b1e
        les     bx, es:[bx+44h]                      ; 0x0b21
        push    word ptr es:[bx+15h]                 ; 0x0b25
        push    4                                    ; 0x0b29
        push    ds                                   ; 0x0b2b
        push    1F76h                                ; 0x0b2c
        push    ss                                   ; 0x0b2f
        lea     ax, [bp-0B4h]                        ; 0x0b30
        push    ax                                   ; 0x0b34
; 0x0b35 DEBT: lcall 0, 0xffff [st3 t1=1 t2=0x2bdf]
        DB 09Ah, 0FFh, 0FFh, 000h, 000h   ; 0x0b35 [st3 t1=1 t2=0x2bdf DEBT]
        add     sp, 0Eh                              ; 0x0b3a
        mov     word ptr [bp-32h], ax                ; 0x0b3d
        cmp     word ptr [bp-32h], -1                ; 0x0b40
        jne     LB78                                 ; 0x0b44
; 0x0b46 push.d 0 (66 6a xx - the dword-push form, capstone-normalized)
        DB 066h, 06Ah, 000h   ; 0x0b46
        push    0                                    ; 0x0b49
        push    0                                    ; 0x0b4b
        push    5                                    ; 0x0b4d
; 0x0b4f DEBT: push 0 [st2 t1=8 t2=0x1bf3]
        DB 068h, 000h, 000h   ; 0x0b4f [st2 t1=8 t2=0x1bf3 DEBT]
; 0x0b52 DEBT: push 0xffff [st5 t1=8 t2=0x1bf3]
        DB 068h, 0FFh, 0FFh   ; 0x0b52 [st5 t1=8 t2=0x1bf3 DEBT]
; 0x0b55 push.d 0 (66 6a xx - the dword-push form, capstone-normalized)
        DB 066h, 06Ah, 000h   ; 0x0b55
        push    ss                                   ; 0x0b58
        lea     ax, [bp-34h]                         ; 0x0b59
        push    ax                                   ; 0x0b5c
; 0x0b5d DEBT: lcall 0, 0xffff [st3 t1=54 t2=0x0f2e]
        DB 09Ah, 0FFh, 0FFh, 000h, 000h   ; 0x0b5d [st3 t1=54 t2=0x0f2e DEBT]
        add     sp, 4                                ; 0x0b62
        lea     ax, [bp-34h]                         ; 0x0b65
        push    ss                                   ; 0x0b68
        push    ax                                   ; 0x0b69
; 0x0b6a DEBT: push 0 [st2 t1=8 t2=0x1bbf]
        DB 068h, 000h, 000h   ; 0x0b6a [st2 t1=8 t2=0x1bbf DEBT]
        push    1BBFh                                ; 0x0b6d
; 0x0b70 DEBT: lcall 0, 0xffff [st3 t1=55 t2=0x18c9]
        DB 09Ah, 0FFh, 0FFh, 000h, 000h   ; 0x0b70 [st3 t1=55 t2=0x18c9 DEBT]
        add     sp, 1Ah                              ; 0x0b75
LB78:
        mov     word ptr [bp-24h], 6                 ; 0x0b78
        push    ss                                   ; 0x0b7d
        lea     ax, [bp-0B4h]                        ; 0x0b7e
        push    ax                                   ; 0x0b82
        push    ss                                   ; 0x0b83
        lea     ax, [bp-12h]                         ; 0x0b84
        push    ax                                   ; 0x0b87
        call    FAR PTR @TextListInit$qnvt1          ; 0x0b88 +st3 t1=34 t2=0x0e42
        add     sp, 8                                ; 0x0b8d
        mov     word ptr [bp-24h], 0Eh               ; 0x0b90
        push    ss                                   ; 0x0b95
        lea     ax, [bp-12h]                         ; 0x0b96
        push    ax                                   ; 0x0b99
        push    word ptr [bp+8]                      ; 0x0b9a
        push    word ptr [bp+6]                      ; 0x0b9d
        call    FAR PTR @EntryInit10$qnvt1           ; 0x0ba0 +st3 t1=34 t2=0x0fa8
        add     sp, 8                                ; 0x0ba5
        mov     dx, word ptr [bp+8]                  ; 0x0ba8
        mov     ax, word ptr [bp+6]                  ; 0x0bab
        mov     word ptr [bp-24h], 16h               ; 0x0bae
        push    dx                                   ; 0x0bb3
        push    ax                                   ; 0x0bb4
        push    2                                    ; 0x0bb5
        push    ss                                   ; 0x0bb7
        lea     ax, [bp-12h]                         ; 0x0bb8
        push    ax                                   ; 0x0bbb
        call    FAR PTR @EntryRelease$qnvus          ; 0x0bbc +st3 t1=34 t2=0x0f3c
        add     sp, 6                                ; 0x0bc1
        mov     word ptr [bp-24h], 0Eh               ; 0x0bc4
        add     word ptr [bp-16h], 4                 ; 0x0bc9
        adc     word ptr [bp-14h], 0                 ; 0x0bcd
        mov     ax, word ptr [bp-30h]                ; 0x0bd1
        mov     word ptr ss:[0014h], ax              ; 0x0bd4
        pop     ax                                   ; 0x0bd8
        pop     dx                                   ; 0x0bd9
        lea     sp, [bp-2]                           ; 0x0bda
        pop     ds                                   ; 0x0bdd
        pop     bp                                   ; 0x0bde
        dec     bp                                   ; 0x0bdf
        retf                                         ; 0x0be0
@MenuEntryUnlink$qn13MENUENTRYNODE:
        mov     ax, DGROUP                           ; 0x0be1 +st2 DGROUP
        inc     bp                                   ; 0x0be4
        push    bp                                   ; 0x0be5
        mov     bp, sp                               ; 0x0be6
        push    ds                                   ; 0x0be8
        mov     ds, ax                               ; 0x0be9
        xor     ax, ax                               ; 0x0beb
        call    FAR PTR F_CHKSTK@                    ; 0x0bed +st3 t1=1 t2=0x4106
        les     bx, [bp+6]                           ; 0x0bf2
        push    word ptr es:[bx+48h]                 ; 0x0bf5
        les     bx, [bp+6]                           ; 0x0bf9
        push    word ptr es:[bx+46h]                 ; 0x0bfc
        push    word ptr es:[bx+44h]                 ; 0x0c00
        push    word ptr ds:[04F52h]                ; 0x0c04
        push    word ptr ds:[04F50h]                ; 0x0c08
        call    FAR PTR @PopupRemove45$qnvlus        ; 0x0c0c +st3 t1=45 t2=0x09a8
        add     sp, 0Ah                              ; 0x0c11
        pop     ds                                   ; 0x0c14
        pop     bp                                   ; 0x0c15
        dec     bp                                   ; 0x0c16
        retf                                         ; 0x0c17

SEG27   ENDS
        END
