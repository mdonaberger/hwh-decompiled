; MAAT.ASM - TASM ladder cell 15: MenuAppendAll + its EH tables
; [0x17a3,0x18b2) 271 B of MAIN16.DLL seg 27 (org run 20261022-1320,
; ticket 002 PSD/MAA lane). Replaces the BCC MAA17C7.OBJ (244 B; the
; -27 = body 199 vs the cand's 172 render: the cand merges the EH
; park tail into the 13-B lcall+pointer-chase form where the target
; keeps the 7-B `sub dword ss:[0x10],4` inline, pushes [bp-0x30]
; dwords where the cand spills to eax, and runs pop-cx; the EH head
; and tail tables are byte-identical 36+36).
;
; PHYSICAL FORM: the target contribution STARTS ODD (0x17a3, the
; PSD/MAA seam is UNPADDED - PSDT ends odd at 0x17a3 and this cell
; follows immediately). Declared BYTE-aligned (no __WINDOWS__) per
; the alignment law (seg1's wintrans/ftol/winmem/setjmp precedent) -
; kills the cand's seam pad byte.
;
; STRUCTURE (target spans, zone base 0x17a3):
;   EH head table      @0x17a3  36 B  (db block, records ride in it)
;   MenuAppendAll      @0x17c7 199 B  (public rel 0x24; prologue->
;                            EH trio @0x17d9 -> loop -> ss exit)
;   EH tail table      @0x188e  36 B  (db block; second scope set)
;
; RECORDS (13 in zone): EMITTED 5 - st2 DGROUP @0x17c8 (t1=57),
; chkstk @0x17d5 (seg1:0x4106), st2 SELF @0x17da (t2=0x1338 =
; OFFSET __ZUMEND - the shared EH context, real record; retires the
; cand's additive row), ___InitExceptBlocks @0x17e0 (the trio lcall;
; EXT27A scaffold today, seg55 at T3 - the MEI1380T disposition),
; FarAlloc @0x17f2 (seg1:0x402a, @FarAlloc$qus - GA025CT spelling).
; LITERAL-DEBT 8 (G2 ledger): st5 PTR32 @0x17dd (bb operand -> the
; 0x17b1 table cell - the MEI1380T "st5 not emittable" class),
; RefArrayFetchAt @0x181b (t1=24 t2=0x0f0e), RefArrayAppend @0x182b
; (t1=34 t2=0x0fa8), the seg5 list-append @0x1865 (t1=5 t2=0x095b),
; the st5 PTR32 @0x17c5 riding the DGROUP load, and the in-table far
; ptrs @0x17a3/@0x188e (t1=4 t2=0x294a, the EH type descriptors) +
; st5 PTR32 @0x18b0 - all emitted as the target's own image bytes
; (seg08-annex class; records land at G2).
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   __ZUMEND:BYTE          ; MEIFUSE's public (g1-shaves)
        EXTRN   ___InitExceptBlocks:FAR
        EXTRN   @FarAlloc$qus:FAR

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT BYTE USE16 PUBLIC 'CODE'
        PUBLIC  @MenuAppendAll$qn8PoseNodenv
        ASSUME  cs:SEG27

; ---- EH head table [0x17a3,0x17c7) 36 B ----
MAAEHT  DB      0ffh, 0ffh, 000h, 000h     ; 0x17a3 +st3@0x17a3 (t1=4 0x294a)
        DB      087h, 020h, 0fah, 0ffh     ; 0x17a7
        DB      000h, 000h, 000h, 000h     ; 0x17ab
        DB      000h, 000h, 000h, 000h     ; 0x17af <- bb target 0x17b1
        DB      000h, 000h, 0dch, 0ffh     ; 0x17b3
        DB      000h, 000h, 005h, 000h     ; 0x17b7
        DB      000h, 000h, 0ffh, 0ffh     ; 0x17bb
        DB      006h, 000h, 005h, 000h     ; 0x17bf
        DB      000h, 000h, 0ffh, 0ffh     ; 0x17c3

@MenuAppendAll$qn8PoseNodenv:
        mov     ax, DGROUP                 ; 0x17c7 b8 +st2@0x17c8
        inc     bp                         ; 0x17ca
        push    bp                         ; 0x17cb
        mov     bp, sp                     ; 0x17cc
        push    ds                         ; 0x17ce
        mov     ds, ax                     ; 0x17cf
        mov     ax, 032h                   ; 0x17d1
        call    FAR PTR F_CHKSTK@          ; 0x17d4 9a +st3@0x17d5
        mov     ax, OFFSET __ZUMEND        ; 0x17d9 b8 +st2@0x17da (EH ctx 0x1338)
        mov     bx, 0ffffh                 ; 0x17dc bb (st5 debt - MEI1380T class)
        call    FAR PTR ___InitExceptBlocks ; 0x17df 9a +st3@0x17e0
        db      066h, 0c7h, 046h, 0d8h, 000h, 000h, 000h, 000h ; 0x17e4 mov dword [bp-28h],0
        db      0e9h, 081h, 000h           ; 0x17ec jmp 0x1870 (long)
MAAENT:
        push    010h                       ; 0x17ef
        call    FAR PTR @FarAlloc$qus      ; 0x17f1 9a +st3@0x17f2
        add     sp, 2                      ; 0x17f6
        mov     word ptr [bp-4], dx        ; 0x17f9
        mov     word ptr [bp-6], ax        ; 0x17fc
        or      ax, dx                     ; 0x17ff
        je      MAAOK                      ; 0x1801 74 3d
        db      0c7h, 046h, 0e8h, 00eh, 000h ; 0x1803 mov word [bp-18h],0xe
        mov     eax, dword ptr [bp-28h]    ; 0x1808
        db      066h, 089h, 046h, 0d0h     ; 0x180c mov dword [bp-30h],eax
        db      066h, 0ffh, 076h, 0d0h     ; 0x1810 push dword [bp-30h]
        push    word ptr [bp+0Ch]          ; 0x1814
        push    word ptr [bp+0Ah]          ; 0x1817
        db      09ah, 0ffh, 0ffh, 000h, 000h ; 0x181a lcall st3@0x181b (24:0x0f0e - G2 debt)
        add     sp, 8                      ; 0x181f
        push    dx                         ; 0x1822
        push    ax                         ; 0x1823
        push    word ptr [bp-4]            ; 0x1824
        push    word ptr [bp-6]            ; 0x1827
        db      09ah, 0ffh, 0ffh, 000h, 000h ; 0x182a lcall st3@0x182b (34:0x0fa8 - G2 debt)
        add     sp, 8                      ; 0x182f
        db      066h, 036h, 083h, 02eh, 010h, 000h, 004h ; 0x1832 sub dword ss:[0x10],4
        db      0c7h, 046h, 0e8h, 006h, 000h ; 0x1839 mov word [bp-18h],6
        db      0ebh, 000h                 ; 0x183e jmp +0 (degenerate)
MAAOK:
        mov     dx, word ptr [bp-4]        ; 0x1840
        mov     ax, word ptr [bp-6]        ; 0x1843
        mov     word ptr [bp-2Ah], dx      ; 0x1846
        mov     word ptr [bp-2Ch], ax      ; 0x1849
        mov     eax, dword ptr [bp-2Ch]    ; 0x184c
        db      066h, 089h, 046h, 0cch     ; 0x1850 mov dword [bp-34h],eax
        push    word ptr [bp-32h]          ; 0x1854
        push    word ptr [bp-34h]          ; 0x1857
        mov     ax, word ptr [bp+6]        ; 0x185a
        add     ax, 0005h                  ; 0x185d
        push    word ptr [bp+8]            ; 0x1860
        push    ax                         ; 0x1863
        db      09ah, 0ffh, 0ffh, 000h, 000h ; 0x1864 lcall st3@0x1865 (5:0x095b - G2 debt)
        add     sp, 8                      ; 0x1869
        db      066h, 0ffh, 046h, 0d8h     ; 0x186c inc dword [bp-28h]
MAALOOP:
        les     bx, [bp+0Ah]               ; 0x1870
        mov     eax, dword ptr es:[bx+4]   ; 0x1873
        cmp     eax, dword ptr [bp-28h]    ; 0x1878
        ja      MAAENT                     ; 0x187c 0f 87 6f ff (long)
        mov     ax, word ptr [bp-24h]      ; 0x1880
        db      036h, 0a3h, 014h, 000h     ; 0x1883 mov word ss:[0x14],ax
        lea     sp, [bp-2]                 ; 0x1887
        pop     ds                         ; 0x188a
        pop     bp                         ; 0x188b
        dec     bp                         ; 0x188c
        retf                               ; 0x188d

; ---- EH tail table [0x188e,0x18b2) 36 B ----
        DB      0ffh, 0ffh, 000h, 000h     ; 0x188e +st3@0x188e (t1=4 0x294a)
        DB      087h, 020h, 0fah, 0ffh     ; 0x1892
        DB      000h, 000h, 000h, 000h     ; 0x1896
        DB      000h, 000h, 000h, 000h     ; 0x189a
        DB      000h, 000h, 0dch, 0ffh     ; 0x189e
        DB      000h, 000h, 005h, 000h     ; 0x18a2
        DB      000h, 000h, 0ffh, 0ffh     ; 0x18a6
        DB      006h, 000h, 005h, 000h     ; 0x18aa
        DB      000h, 000h, 0ffh, 0ffh     ; 0x18ae (st5@0x18b0 rides the tail)

SEG27   ENDS
        END
