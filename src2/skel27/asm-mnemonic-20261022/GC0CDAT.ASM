; GC0CDAT.ASM - the TASM ladder cell 3: the creator TU's whole zone,
; [0x0cc2,0x0dd4) = 274 B of MAIN16.DLL seg 27 (gid 0x10d0), authored
; as period TASM (ticket 002, org run 20261022-0438, 2026-10-22).
; Replaces the BCC GC0CDA.OBJ (236 B, the -38) at its S27CUT slot;
; band 7,644 -> 7,682 (with MEI1380T). GC0CDA.CPP + its #include
; payload MCI0CC2.CPP retire from the compile tuple (the TU's two fns
; + the near-call edge are authored here; the drafts stay as the
; derivation records).
;
; STRUCTURE (GC0CDA.CPP = the derivation record; bytes = zone hex):
;   [0x0cc2,0x0cda)  24 B  @ColorIndex$qv (the 2-B index read)
;   [0x0cda,0x0dd4) 250 B  @MenuEntryCreate (the stamped creator)
;   EH: NONE. The 0xddc/0xe38 immediates = DT27's table-cell stamps
;   (the GB07E5 dtor-stamp class); the ds:0x1f88 string = DGROUP.
;
; FIXUP AUTHORING (target zone = 15 records):
;   EMITTED (10 records): st2 DGROUP x2 (0x0cc3/0x0cdb `mov ax,
;     DGROUP`); st3 ptr32 x8: F_CHKSTK@ x2 (ColorIndex frame 0,
;     creator frame 0xc), @FarAlloc (0x0cf6), @MenuInit9 (0x0d19),
;     @LookupFmt (0x0d68), @ErrBox54 (0x0d91), @ErrBox2 (0x0da4 -
;     seg55:0x18c9, EXT27A inert scaffold today per the T3 law),
;     @ThingFetch12 (0x0daf).
;   LITERAL-FILLED (5 records, the ZUM27 unresolvable-target law):
;     the four selector-patch immediates - (27,0x0dd4) x2 (0x0d28/
;     0x0d36: the method-pointer stores' selector halves; the 0xdd4
;     module has no public in our link yet) and (8,0x1a05)/(8,0x19d1)
;     (0x0d83/0x0d9e: far-literal selectors, seg 8 unlanded) - plus
;     the off16+ literal cell (8,0x1a05)@0x0d86. All five ride raw
;     bytes identical to the target's image; the records retire when
;     seg 8 / the 0xdd4 module land (G2 cutover).
;
; PUBLICS: the old OBJ's spellings verbatim (work/SKEL27/OBJ/
; GC0CDA.OBJ PUBDEFs): @MenuEntryCreate$qn13MENUENTRYNODEnv +
; @ColorIndex$qv. EXTRNs: the old EXTDEF surface + @ErrBox2$qnvt1t1
; (the -38 the old render could not emit: its ErrBox2 path + stamps).
;
; ENCODING LAWS (the .386 module-first): USE16 segment explicit (a
; bare .386 defaults USE32); the 66-prefixed forms (cwde/push eax/
; cmp dword [bp+6],0/mov eax,es:[bx+8]/inc dword ss:[10h]) render
; exactly under .386+USE16; the two imm16 push forms BCC chose
; (68 00 00 / 68 ff ff at 0x0d82/0x0d85) are DB runs - TASM would
; shorten them to 6a; the je long (0f 84 b8 00) auto-renders .386.
;
; SEGMENT: SEG27 WORD USE16 PUBLIC 'CODE'. 274 B even -> no parity
; pad. TASM cell: /ml /t (the DT27 line form).
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   @FarAlloc$qus:FAR
        EXTRN   @MenuInit9$qnvusl:FAR
        EXTRN   @LookupFmt$qnvlnust3t1:FAR
        EXTRN   @ErrBox54$qnvt1:FAR
        EXTRN   @ErrBox2$qnvt1t1:FAR
        EXTRN   @ThingFetch12$qus:FAR

; zero-length DGROUP member + group def (the BCC-TU form; the
; `mov ax, DGROUP` prologues need the group symbol in-module).
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @ColorIndex$qv
        PUBLIC  @MenuEntryCreate$qn13MENUENTRYNODEnv
        ASSUME  cs:SEG27

; ===== [0x0cc2,0x0cda) @ColorIndex (24 B) =====
@ColorIndex$qv:
        mov     ax, DGROUP             ; 0x0cc2 b8 +st2@0x0cc3
        inc     bp                     ; 0x0cc5
        push    bp                     ; 0x0cc6
        mov     bp, sp                 ; 0x0cc7
        push    ds                     ; 0x0cc9
        mov     ds, ax                 ; 0x0cca
        xor     ax, ax                 ; 0x0ccc 33 c0 (frame 0)
        call    FAR PTR F_CHKSTK@      ; 0x0cce 9a +st3@0x0ccf
        mov     ax, 2                  ; 0x0cd3 b8 02 00
        pop     ds                     ; 0x0cd6
        pop     bp                     ; 0x0cd7
        dec     bp                     ; 0x0cd8
        retf                          ; 0x0cd9 cb

; ===== [0x0cda,0x0dd4) @MenuEntryCreate (250 B) =====
@MenuEntryCreate$qn13MENUENTRYNODEnv:
        mov     ax, DGROUP             ; 0x0cda b8 +st2@0x0cdb
        inc     bp                     ; 0x0cdd
        push    bp                     ; 0x0cde
        mov     bp, sp                 ; 0x0cdf
        push    ds                     ; 0x0ce1
        mov     ds, ax                 ; 0x0ce2
        mov     ax, 0Ch                ; 0x0ce4 frame 0xc
        call    FAR PTR F_CHKSTK@      ; 0x0ce7 9a +st3@0x0ce8
        cmp     dword ptr [bp+6], 0    ; 0x0cec 66 83 7e 06 00
        jne     GCLLOOK                ; 0x0cf1 75 16
        push    4Ah                    ; 0x0cf3 6a 4a (74)
        call    FAR PTR @FarAlloc$qus  ; 0x0cf5 9a +st3@0x0cf6
        add     sp, 2                  ; 0x0cfa
        mov     word ptr [bp+8], dx    ; 0x0cfd 89 56 08
        mov     word ptr [bp+6], ax    ; 0x0d00 89 46 06
        or      ax, dx                 ; 0x0d03 0b c2
        je      GCLRET                 ; 0x0d05 0f 84 b8 00 (386 long)
GCLLOOK:
        push    cs                     ; 0x0d09 0e
        call    NEAR PTR @ColorIndex$qv ; 0x0d0a e8 b5 ff
        cwde                         ; 0x0d0d 66 98
        push    eax                    ; 0x0d0f 66 50
        push    4                      ; 0x0d11 6a 04
        push    word ptr [bp+8]        ; 0x0d13
        push    word ptr [bp+6]        ; 0x0d16
        call    FAR PTR @MenuInit9$qnvusl ; 0x0d19 9a +st3@0x0d1a
        add     sp, 0Ah                ; 0x0d1e
        les     bx, [bp+6]             ; 0x0d21 c4 5e 06
        mov     word ptr es:[bx+2], 0  ; 0x0d24 26 c7 47 02 00 00
                                        ; (sel 27:0x0dd4 - literal,
                                        ; record retires at G2)
        mov     word ptr es:[bx], 0DDCh ; 0x0d2a 26 c7 07 dc 0d
        les     bx, [bp+6]             ; 0x0d2f
        mov     word ptr es:[bx+1Ah], 0 ; 0x0d32 (sel 27:0x0dd4 -
                                        ; literal)
        mov     word ptr es:[bx+18h], 0E38h ; 0x0d38 26 c7 47 18 38 0e
        les     bx, [bp+0Ah]           ; 0x0d3e c4 5e 0a
        mov     eax, dword ptr es:[bx+8] ; 0x0d41 66 26 8b 47 08
        mov     dword ptr [bp-0Ch], eax ; 0x0d46 66 89 46 f4
        mov     ax, word ptr [bp+6]    ; 0x0d4a 8b 46 06
        add     ax, 48h                ; 0x0d4d 05 48 00
        push    word ptr [bp+8]        ; 0x0d50
        push    ax                     ; 0x0d53
        push    ss                     ; 0x0d54
        lea     ax, [bp-8]             ; 0x0d55 8d 46 f8
        push    ax                     ; 0x0d58
        push    ss                     ; 0x0d59
        lea     ax, [bp-6]             ; 0x0d5a 8d 46 fa
        push    ax                     ; 0x0d5d
        push    ds                     ; 0x0d5e 1e
        push    1F88h                  ; 0x0d5f 68 88 1f (DGROUP str)
        push    word ptr [bp-0Ah]      ; 0x0d62
        push    word ptr [bp-0Ch]      ; 0x0d65
        call    FAR PTR @LookupFmt$qnvlnust3t1 ; 0x0d68 +st3@0x0d69
        add     sp, 14h                ; 0x0d6d
        mov     word ptr [bp-4], ax    ; 0x0d70 89 46 fc
        cmp     word ptr [bp-4], 3     ; 0x0d73 83 7e fc 03
        je      GCLDONE                ; 0x0d77 74 32
        push    dword ptr 0            ; 0x0d79 66 6a 00
        push    0                      ; 0x0d7c 6a 00
        push    0                      ; 0x0d7e 6a 00
        push    5                      ; 0x0d80 6a 05
        DB      68h,000h,000h          ; 0x0d82 push 0, imm16 form
                                        ; (sel 8:0x1a05 - literal)
        DB      68h,0FFh,0FFh          ; 0x0d85 push -1, imm16 form
        push    dword ptr 0            ; 0x0d88 66 6a 00
        push    ss                     ; 0x0d8b
        lea     ax, [bp-0Eh]           ; 0x0d8c 8d 46 f2
        push    ax                     ; 0x0d8f
        call    FAR PTR @ErrBox54$qnvt1 ; 0x0d90 +st3@0x0d91
        add     sp, 4                  ; 0x0d95
        lea     ax, [bp-0Eh]           ; 0x0d98
        push    ss                     ; 0x0d9b
        push    ax                     ; 0x0d9c
        DB      68h,000h,000h          ; 0x0d9d push 0, imm16 form
                                        ; (sel 8:0x19d1 - literal)
        push    19D1h                  ; 0x0da0 68 d1 19
        call    FAR PTR @ErrBox2$qnvt1t1 ; 0x0da3 +st3@0x0da4
        add     sp, 1Ah                ; 0x0da8
GCLDONE:
        push    word ptr [bp-8]        ; 0x0dab ff 76 f8
        call    FAR PTR @ThingFetch12$qus ; 0x0dae +st3@0x0daf
        add     sp, 2                  ; 0x0db3
        les     bx, [bp+6]             ; 0x0db6
        mov     word ptr es:[bx+46h], dx ; 0x0db9 26 89 57 46
        mov     word ptr es:[bx+44h], ax ; 0x0dbd 26 89 47 44
GCLRET:
        inc     dword ptr ss:[0010h]   ; 0x0dc1 66 36 ff 06 10 00
                                        ; (the __DestructorCount
                                        ; DGROUP:0x10 anchor - RTL8)
        mov     dx, word ptr [bp+8]    ; 0x0dc7
        mov     ax, word ptr [bp+6]    ; 0x0dca
        lea     sp, [bp-2]             ; 0x0dcd
        pop     ds                     ; 0x0dd0
        pop     bp                     ; 0x0dd1
        dec     bp                     ; 0x0dd2
        retf                          ; 0x0dd3 cb - zone ends

SEG27   ENDS
        END
