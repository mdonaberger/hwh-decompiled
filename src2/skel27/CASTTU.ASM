; CASTTU.ASM - the ord-26 TU-EG ladder cell: [0x19c1,0x1f8b) = 1482 B of
; MAIN16.DLL seg 26 (gid 0x10c8), authored as period TASM (ticket
; 003-task-ord26-ladder, org run 20261022-1030, session 12). G2-side:
; ord-26 has no positional correctness yet; this cell stages for the
; post-G1 window. TU-EG = {fn18, fn25} by the near-call closure
; (ladder-batch2 §6 errata): 0x1cdf `push cs; call 0x19c1` (CastCount)
; + 0x1ba7/0x1bf3 `push cs; call 0x1b0e` (KeyClass) are the same-TU
; near-call edges; EC1354 [0x1354,0x1724) calls fn18 FAR (extern form)
; and stays BCC.
;
; STRUCTURE (bytes = the zone hex, capstone + record walk 2026-10-22;
; drafts = the derivation records):
;   [0x19c1,0x19d9)  24 B  @CastCount$qv        (returns 1; EC1354.OBJ +
;                          EG1CA2.OBJ EXTDEF `@CastCount$qv` = the
;                          consumer law; near target of 0x1cdf)
;   [0x19d9,0x19ee)  21 B  L19D9 stub   (xor ax,ax; frame 0)
;   [0x19ee,0x1a0e)  32 B  L19EE stub   (reads [bx+0x5a]/[bx+0x58])
;   [0x1a0e,0x1a9b) 141 B  L1A0E        (the vtable-slot-caller loop,
;                          frame 4; `call dword ptr es:[bx+4]` x2)
;   [0x1a9b,0x1ab7)  28 B  block 1      (fnE's 2-cell head: cell 1 TD ->
;                          seg4:0x294a, cell 2 inert; tail e0ff form +
;                          one 2-B chain runout)
;   [0x1ab7,0x1b0e)  87 B  @FieldCopy$qnvul    (fn22; armed trio: head
;                          (26,0x10dc) = H26HEAD's head 2, anchor
;                          (26,0x1aa9) = block 1 cell 2, seg55:0 =
;                          ___InitExceptBlocks; the draft EF1AB7.CPP)
;   [0x1b0e,0x1b66)  88 B  L1B0E KeyClass (fn23; @IsAlpha/@IsDigit)
;   [0x1b66,0x1c34) 206 B  L1B66 KeyScan  (fn24 incl. its 0x1bd8 jne
;                          continuation - the draft's "DATA [0x1bd8,
;                          0x1ca2)" row was a walk artifact: 0x1bd8 is
;                          fn24's bad-path jne target, retf 0x1c33)
;   [0x1c34,0x1ca2) 110 B  block 2      (fn25's FOUR-cell head: TDs ->
;                          seg4 0x2908/0x294a/0x2908/0x294a, anchor
;                          0x1c6c, tail b8ff form, 4 armed chains +
;                          2 inert slots + 2-B runout; the draft's
;                          "EH ladders 6/0xe/0x16/0x1e/0x26/0x2e")
;   [0x1ca2,0x1f8b) 745 B  @CastImport$qnvul   (fn25; the priced render
;                          EG1CA2.OBJ PUBDEF spelling verbatim; draft
;                          EG1CA2.CPP)
;
; FIXUP AUTHORING (target zone = 59 records: 37 span4 + 22 span2):
;   EMITTED (42): st2 DGROUP x8 (`mov ax, DGROUP`: 0x19c2/0x19da/0x19ef/
;     0x1a0f/0x1ab8/0x1b0f/0x1b67/0x1ca3 - the 8-cell loader-residual
;     class, GA48T law); st2 SELF x2 (`mov ax, SEG CASTBLK`: 0x1aca/
;     0x1cb7 -> the (26,0x10dc) head-2 selector; any SEG26C label fixes
;     to the segment base - the record's t2 parks our label offset, not
;     the target's 0x10dc: same loader write, G2 record-debt line); st3
;     x32: F_CHKSTK@ x8 (1,0x4106), ___InitExceptBlocks x2 (55,0 - the
;     EXT27A inert scaffold, T3 law), @EntryInit10$qnvt1 (34,0xfa8),
;     @FarAlloc$qus (1,0x402a), @CastInit$qnvusul (21,0x1884),
;     @TextListInit$qnvt1 x4 (34,0xe42), @ScanFields$qulnvt2t2t2
;     (1,0x2c65), @errFmt1$qnv (54,0xeeb), @RecFail10$qnvususulusususus
;     usul (55,0x18c9), @EntryAdopt$qnvt1 x4 (34,0x10a6),
;     @EntryRelease$qnvus x2 (34,0xf3c), @DynListFetch$qnv x2
;     (34,0x1c0f), @ObjDrop$qnvus x2 (55,0x30b), @IsAlpha$quc
;     (10,0x11a9) + @IsDigit$quc (10,0x11e8) - the draft-derived
;     spellings (EF1AB7.CPP externs; no prior render exists, G2
;     binding names).
;   DEFER-RAW (5 records, verbatim FF FF 00 00): the 5 TD-pool cells
;     (block 1 cell 1 @0x1a9b + block 2 cells 0x1c34/0x1c42/0x1c50/
;     0x1c5e) -> seg4:0x2908/0x294a; TDPSTUB parked - the GA48T DEFER
;     law, `DD FAR PTR @$xt$...` at full-link cutover.
;   ST5/LITERAL-DEBT (12 records, raw placeholders = target image):
;     chains 0x1ab5/0x1c78/0x1c88/0x1c90/0x1ca0 + the trio `mov bx`
;     anchors 0x1acd/0x1cba (M3 law: no TASM directive emits st5);
;     the vt-literal selector halves 0x1cfd/0x1d0b ((26,0x1f8b) - the
;     GC0CDAT literal law: `mov word ptr es:[bx+2], 0` renders the
;     bytes, the record retires at the G2 cutover) + the seg-8 imm16
;     push forms 0x1d9f/0x1da2 (8,0x1a05) / 0x1dba (8,0x19d1) as DB
;     runs (TASM would shorten 68-Forms to 6a - the GC0CDAT law).
;
; ENCODING LAWS (the .386 module-first, GC0CDAT class): USE16 explicit;
; the 66-prefix forms (dword [bp+d8] mov/cmp/inc, movzx, push dword
; ptr 0, ss:[0010h] tallies) + the 0f-84 long je render exactly under
; .386+USE16; cbw (98) vs cwde (66 98) spelled per byte; `push 1E52h`/
; `push 19D1h` real (68 iw), the seg-8 68-Forms DB runs.
;
; PUBLICS: @CastCount$qv (the EC1354.OBJ/EG1CA2.OBJ EXTDEF spelling -
; the band build's live consumer), @CastImport$qnvul (the priced
; EG1CA2.OBJ PUBDEF spelling verbatim), @FieldCopy$qnvul (draft
; EF1AB7.CPP; ord 44's far consumer binds it at G2). WIRING STEP 0b
; (ladder-ord26-session13): fnC/fnD = L19EE/L1A0E go PUBLIC under the
; TUEB26 binding spellings @ThingRefAdd$qnvt1 / @ThingStrCopy$qnvt1t1ul
; (TUEB26's st3 demands bind them in-seg; PUBLIC adds symbols only -
; bytes unaffected, predictor stays 0-diff). fnB (0x19d9) still waits
; on its draft (G2 note).
;
; SEGMENT: SEG26C WORD USE16 PUBLIC 'CODE' (merges with EC1354's -zCSEG26C
; physical). 1482 B even -> no parity pad. TASM cell: /ml /t.
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   ___InitExceptBlocks:FAR
        EXTRN   @EntryInit10$qnvt1:FAR
        EXTRN   @FarAlloc$qus:FAR
        EXTRN   @CastInit$qnvusul:FAR
        EXTRN   @TextListInit$qnvt1:FAR
        EXTRN   @ScanFields$qulnvt2t2t2:FAR
        EXTRN   @errFmt1$qnv:FAR
        EXTRN   @RecFail10$qnvususulusususususul:FAR
        EXTRN   @EntryAdopt$qnvt1:FAR
        EXTRN   @EntryRelease$qnvus:FAR
        EXTRN   @DynListFetch$qnv:FAR
        EXTRN   @ObjDrop$qnvus:FAR
        EXTRN   @IsAlpha$quc:FAR
        EXTRN   @IsDigit$quc:FAR

; zero-length DGROUP member + group def (the BCC-TU form).
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG26C  SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @CastCount$qv
        PUBLIC  @CastImport$qnvul
        PUBLIC  @FieldCopy$qnvul
        PUBLIC  @ThingRefAdd$qnvt1         ; wiring step 0b: L19EE (TUEB26 st3)
        PUBLIC  @ThingStrCopy$qnvt1t1ul    ; wiring step 0b: L1A0E (TUEB26 st3)
        ASSUME  cs:SEG26C

CASTBLK LABEL WORD                     ; s26:0x19c1 (the st2-SELF anchor
                                        ; label - any SEG26C label fixes
                                        ; to the segment base)

; ===== [0x19c1,0x19d9) @CastCount (24 B) =====
@CastCount$qv:
        mov     ax, DGROUP             ; 0x19c1 b8 +st2(DGROUP)@0x19c2
        inc     bp                     ; 0x19c4 45 (the -ml far frame)
        push    bp                     ; 0x19c5 55
        mov     bp, sp                 ; 0x19c6 8b ec
        push    ds                     ; 0x19c8 1e
        mov     ds, ax                 ; 0x19c9 8e d8
        xor     ax, ax                 ; 0x19cb 33 c0 (frame 0)
        call    FAR PTR F_CHKSTK@      ; 0x19cd 9a +st3@0x19ce
        mov     ax, 1                  ; 0x19d2 b8 01 00
        pop     ds                     ; 0x19d5
        pop     bp                     ; 0x19d6
        dec     bp                     ; 0x19d7
        retf                           ; 0x19d8 cb

; ===== [0x19d9,0x19ee) L19D9 stub (21 B) =====
L19D9:
        mov     ax, DGROUP             ; 0x19d9 b8 +st2@0x19da
        inc     bp                     ; 0x19dc
        push    bp                     ; 0x19dd
        mov     bp, sp                 ; 0x19de
        push    ds                     ; 0x19e0
        mov     ds, ax                 ; 0x19e1
        xor     ax, ax                 ; 0x19e3
        call    FAR PTR F_CHKSTK@      ; 0x19e5 9a +st3@0x19e6
        pop     ds                     ; 0x19ea
        pop     bp                     ; 0x19eb
        dec     bp                     ; 0x19ec
        retf                           ; 0x19ed cb

; ===== [0x19ee,0x1a0e) L19EE stub (32 B) =====
L19EE:
@ThingRefAdd$qnvt1 LABEL FAR            ; wiring 0b alias (PUBLIC above)
        mov     ax, DGROUP             ; 0x19ee b8 +st2@0x19ef
        inc     bp                     ; 0x19f1
        push    bp                     ; 0x19f2
        mov     bp, sp                 ; 0x19f3
        push    ds                     ; 0x19f5
        mov     ds, ax                 ; 0x19f6
        xor     ax, ax                 ; 0x19f8
        call    FAR PTR F_CHKSTK@      ; 0x19fa 9a +st3@0x19fb
        les     bx, [bp+6]             ; 0x19ff c4 5e 06
        mov     dx, word ptr es:[bx+5Ah] ; 0x1a02 26 8b 57 5a
        mov     ax, word ptr es:[bx+58h] ; 0x1a06 26 8b 47 58
        pop     ds                     ; 0x1a0a
        pop     bp                     ; 0x1a0b
        dec     bp                     ; 0x1a0c
        retf                           ; 0x1a0d cb

; ===== [0x1a0e,0x1a9b) L1A0E, the vtable-slot-caller loop (141 B) =====
L1A0E:
@ThingStrCopy$qnvt1t1ul LABEL FAR       ; wiring 0b alias (PUBLIC above)
        mov     ax, DGROUP             ; 0x1a0e b8 +st2@0x1a0f
        inc     bp                     ; 0x1a11
        push    bp                     ; 0x1a12
        mov     bp, sp                 ; 0x1a13
        push    ds                     ; 0x1a15
        mov     ds, ax                 ; 0x1a16
        mov     ax, 4                  ; 0x1a18 b8 04 00 (frame 4)
        call    FAR PTR F_CHKSTK@      ; 0x1a1b 9a +st3@0x1a1c
        mov     dword ptr [bp-6], 0    ; 0x1a20 66 c7 46 fa 00000000
        jmp     L1A5A                  ; 0x1a28 eb 30
L1A2A:
        push    dword ptr [bp-6]       ; 0x1a2a 66 ff 76 fa
        mov     ax, word ptr [bp+6]    ; 0x1a2e 8b 46 06
        add     ax, 54h                ; 0x1a31 05 54 00
        push    word ptr [bp+8]        ; 0x1a34 ff 76 08
        push    ax                     ; 0x1a37 50
        les     bx, [bp+6]             ; 0x1a38 c4 5e 06
        les     bx, es:[bx+54h]        ; 0x1a3b 26 c4 5f 54
        call    dword ptr es:[bx+4]    ; 0x1a3f 26 ff 5f 04
        add     sp, 8                  ; 0x1a43 83 c4 08
        mov     bx, ax                 ; 0x1a46 8b d8
        mov     es, dx                 ; 0x1a48 8e c2
        mov     al, byte ptr es:[bx]   ; 0x1a4a 26 8a 07
        les     bx, [bp+0Ah]           ; 0x1a4d c4 5e 0a
        add     bx, word ptr [bp-6]    ; 0x1a50 03 5e fa
        mov     byte ptr es:[bx], al   ; 0x1a53 26 88 07
        inc     dword ptr [bp-6]       ; 0x1a56 66 ff 46 fa
L1A5A:
        mov     eax, dword ptr [bp-6]  ; 0x1a5a 66 8b 46 fa
        cmp     eax, dword ptr [bp+0Eh] ; 0x1a5e 66 3b 46 0e
        jge     L1A8A                  ; 0x1a62 7d 26
        push    dword ptr [bp-6]       ; 0x1a64 66 ff 76 fa
        mov     ax, word ptr [bp+6]    ; 0x1a68 8b 46 06
        add     ax, 54h                ; 0x1a6b 05 54 00
        push    word ptr [bp+8]        ; 0x1a6e ff 76 08
        push    ax                     ; 0x1a71 50
        les     bx, [bp+6]             ; 0x1a72 c4 5e 06
        les     bx, es:[bx+54h]        ; 0x1a75 26 c4 5f 54
        call    dword ptr es:[bx+4]    ; 0x1a79 26 ff 5f 04
        add     sp, 8                  ; 0x1a7d 83 c4 08
        mov     bx, ax                 ; 0x1a80 8b d8
        mov     es, dx                 ; 0x1a82 8e c2
        cmp     byte ptr es:[bx], 0    ; 0x1a84 26 80 3f 00
        jne     L1A2A                  ; 0x1a88 75 a0
L1A8A:
        les     bx, [bp+0Ah]           ; 0x1a8a c4 5e 0a
        add     bx, word ptr [bp-6]    ; 0x1a8d 03 5e fa
        mov     byte ptr es:[bx], 0    ; 0x1a90 26 c6 07 00
        lea     sp, [bp-2]             ; 0x1a94 8d 66 fe
        pop     ds                     ; 0x1a97
        pop     bp                     ; 0x1a98
        dec     bp                     ; 0x1a99
        retf                           ; 0x1a9a cb

; ===== [0x1a9b,0x1ab7) block 1: fnE's 2-cell head (28 B, all raw) =====
        DB 0FFh,0FFh,000h,000h         ; 0x1a9b TD -> seg4:0x294a DEFER
        DB 094h,000h                   ; 0x1a9f flags
        DB 006h,000h                   ; 0x1aa1 dtor delta +6
        DB 6 dup(000h)                 ; 0x1aa3 cell-1 tail
        DB 4 dup(000h)                 ; 0x1aa9 cell-2 slot (inert, no
                                        ; record; the trio's anchor)
        DB 0E0h,0FFh                   ; 0x1aad -32
        DB 000h,000h                   ; 0x1aaf
        DB 005h,000h                   ; 0x1ab1
        DB 000h,000h                   ; 0x1ab3
        DB 0FFh,0FFh                   ; 0x1ab5 chain runout (st5 ->
                                        ; 0x1a9b; M3 debt, raw)

; ===== [0x1ab7,0x1b0e) @FieldCopy (87 B) =====
@FieldCopy$qnvul:
        mov     ax, DGROUP             ; 0x1ab7 b8 +st2@0x1ab8
        inc     bp                     ; 0x1aba
        push    bp                     ; 0x1abb
        mov     bp, sp                 ; 0x1abc
        push    ds                     ; 0x1abe
        mov     ds, ax                 ; 0x1abf
        mov     ax, 1Eh                ; 0x1ac1 b8 1e 00 (frame 0x1e)
        call    FAR PTR F_CHKSTK@      ; 0x1ac4 9a +st3@0x1ac5
        mov     ax, SEG CASTBLK        ; 0x1ac9 b8 +st2(SELF)@0x1aca
        DB      0BBh,0FFh,0FFh         ; 0x1acc mov bx, imm16 - st5 ->
                                        ; (26,0x1aa9); M3 debt, raw
        call    FAR PTR ___InitExceptBlocks ; 0x1acf 9a +st3@0x1ad0
        mov     word ptr [bp-14h], 6   ; 0x1ad4 c7 46 ec 06 00 (state 6)
        mov     ax, word ptr [bp+0Ah]  ; 0x1ad9 8b 46 0a
        add     ax, 54h                ; 0x1adc 05 54 00
        push    word ptr [bp+0Ch]      ; 0x1adf ff 76 0c
        push    ax                     ; 0x1ae2 50
        push    word ptr [bp+8]        ; 0x1ae3 ff 76 08
        push    word ptr [bp+6]        ; 0x1ae6 ff 76 06
        call    FAR PTR @EntryInit10$qnvt1 ; 0x1ae9 9a +st3@0x1aea
        add     sp, 8                  ; 0x1aed 83 c4 08
        mov     dx, word ptr [bp+8]    ; 0x1af1 8b 56 08
        mov     ax, word ptr [bp+6]    ; 0x1af4 8b 46 06
        add     word ptr [bp-6], 4     ; 0x1af7 83 46 fa 04 (tally += 4)
        adc     word ptr [bp-4], 0     ; 0x1afb 83 56 fc 00
        mov     bx, word ptr [bp-20h]  ; 0x1aff 8b 5e e0 (the park value)
        mov     word ptr ss:[0014h], bx ; 0x1b02 36 89 1e 14 00 (park)
        lea     sp, [bp-2]             ; 0x1b07 8d 66 fe
        pop     ds                     ; 0x1b0a
        pop     bp                     ; 0x1b0b
        dec     bp                     ; 0x1b0c
        retf                           ; 0x1b0d cb

; ===== [0x1b0e,0x1b66) L1B0E KeyClass (88 B) =====
L1B0E:
        mov     ax, DGROUP             ; 0x1b0e b8 +st2@0x1b0f
        inc     bp                     ; 0x1b11
        push    bp                     ; 0x1b12
        mov     bp, sp                 ; 0x1b13
        push    ds                     ; 0x1b15
        mov     ds, ax                 ; 0x1b16
        mov     ax, 2                  ; 0x1b18 b8 02 00 (frame 2)
        call    FAR PTR F_CHKSTK@      ; 0x1b1b 9a +st3@0x1b1c
        mov     byte ptr [bp-3], 1     ; 0x1b20 c6 46 fd 01 (ok = 1)
        mov     al, byte ptr [bp+6]    ; 0x1b24 8a 46 06
        push    ax                     ; 0x1b27 50
        call    FAR PTR @IsAlpha$quc   ; 0x1b28 9a +st3@0x1b29
        add     sp, 2                  ; 0x1b2d 83 c4 02
        or      al, al                 ; 0x1b30 0a c0
        jne     L1B56                  ; 0x1b32 75 22
        mov     al, byte ptr [bp+6]    ; 0x1b34 8a 46 06
        push    ax                     ; 0x1b37 50
        call    FAR PTR @IsDigit$quc   ; 0x1b38 9a +st3@0x1b39
        add     sp, 2                  ; 0x1b3d 83 c4 02
        or      al, al                 ; 0x1b40 0a c0
        jne     L1B56                  ; 0x1b42 75 12
        mov     al, byte ptr [bp+6]    ; 0x1b44 8a 46 06
        cbw                            ; 0x1b47 98 (al -> ax)
        cmp     ax, 2Eh                ; 0x1b48 3d 2e 00 ('.')
        je      L1B56                  ; 0x1b4b 74 09
        mov     al, byte ptr [bp+6]    ; 0x1b4d 8a 46 06
        cbw                            ; 0x1b50 98
        cmp     ax, 2Dh                ; 0x1b51 3d 2d 00 ('-')
        jne     L1B5A                  ; 0x1b54 75 04
L1B56:
        mov     byte ptr [bp-3], 0     ; 0x1b56 c6 46 fd 00 (ok = 0)
L1B5A:
        mov     al, byte ptr [bp-3]    ; 0x1b5a 8a 46 fd
        mov     ah, 0                  ; 0x1b5d b4 00
        lea     sp, [bp-2]             ; 0x1b5f 8d 66 fe
        pop     ds                     ; 0x1b62
        pop     bp                     ; 0x1b63
        dec     bp                     ; 0x1b64
        retf                           ; 0x1b65 cb

; ===== [0x1b66,0x1c34) L1B66 KeyScan incl. the 0x1bd8 continuation
; ===== (206 B; 0x1bd8 is fn24's bad-path jne target, NOT data)
L1B66:
        mov     ax, DGROUP             ; 0x1b66 b8 +st2@0x1b67
        inc     bp                     ; 0x1b69
        push    bp                     ; 0x1b6a
        mov     bp, sp                 ; 0x1b6b
        push    ds                     ; 0x1b6d
        mov     ds, ax                 ; 0x1b6e
        mov     ax, 0Ah                ; 0x1b70 b8 0a 00 (frame 0xa)
        call    FAR PTR F_CHKSTK@      ; 0x1b73 9a +st3@0x1b74
        les     bx, [bp+6]             ; 0x1b78 c4 5e 06
        mov     dword ptr es:[bx], 0FFFFFFFFh ; 0x1b7b 66 26 c7 07 ffffffff
        les     bx, [bp+0Ah]           ; 0x1b83 c4 5e 0a
        mov     dword ptr es:[bx], 0FFFFFFFFh ; 0x1b86 66 26 c7 07 ffffffff
        mov     dword ptr [bp-6], 0    ; 0x1b8e 66 c7 46 fa 00000000
        mov     byte ptr [bp-0Bh], 0   ; 0x1b96 c6 46 f5 00 (bad = 0)
        jmp     L1BB9                  ; 0x1b9a eb 1d
L1B9C:
        les     bx, [bp+0Eh]           ; 0x1b9c c4 5e 0e
        add     bx, word ptr [bp-6]    ; 0x1b9f 03 5e fa
        mov     al, byte ptr es:[bx]   ; 0x1ba2 26 8a 07
        push    ax                     ; 0x1ba5 50
        push    cs                     ; 0x1ba6 0e (the intra-TU near call)
        call    NEAR PTR L1B0E         ; 0x1ba7 e8 64 ff
        add     sp, 2                  ; 0x1baa 83 c4 02
        or      ax, ax                 ; 0x1bad 0b c0
        jne     L1BB5                  ; 0x1baf 75 04
        mov     byte ptr [bp-0Bh], 1   ; 0x1bb1 c6 46 f5 01 (bad = 1)
L1BB5:
        inc     dword ptr [bp-6]       ; 0x1bb5 66 ff 46 fa
L1BB9:
        les     bx, [bp+0Eh]           ; 0x1bb9 c4 5e 0e
        add     bx, word ptr [bp-6]    ; 0x1bbc 03 5e fa
        cmp     byte ptr es:[bx], 0    ; 0x1bbf 26 80 3f 00
        je      L1BCB                  ; 0x1bc3 74 06
        cmp     byte ptr [bp-0Bh], 0   ; 0x1bc5 80 7e f5 00
        je      L1B9C                  ; 0x1bc9 74 d1
L1BCB:
        cmp     byte ptr [bp-0Bh], 0   ; 0x1bcb 80 7e f5 00
        jne     L1BD8                  ; 0x1bcf 75 07
        lea     sp, [bp-2]             ; 0x1bd1 8d 66 fe
        pop     ds                     ; 0x1bd4
        pop     bp                     ; 0x1bd5
        dec     bp                     ; 0x1bd6
        retf                           ; 0x1bd7 cb (the bad early-out)
L1BD8:
        mov     eax, dword ptr [bp-6]  ; 0x1bd8 66 8b 46 fa
        inc     eax                    ; 0x1bdc 66 40
        mov     dword ptr [bp-0Ah], eax ; 0x1bde 66 89 46 f6
        mov     byte ptr [bp-0Bh], 0   ; 0x1be2 c6 46 f5 00
        jmp     L1C05                  ; 0x1be6 eb 1d
L1BE8:
        les     bx, [bp+0Eh]           ; 0x1be8 c4 5e 0e
        add     bx, word ptr [bp-0Ah]  ; 0x1beb 03 5e f6
        mov     al, byte ptr es:[bx]   ; 0x1bee 26 8a 07
        push    ax                     ; 0x1bf1 50
        push    cs                     ; 0x1bf2 0e
        call    NEAR PTR L1B0E         ; 0x1bf3 e8 18 ff
        add     sp, 2                  ; 0x1bf6 83 c4 02
        or      ax, ax                 ; 0x1bf9 0b c0
        je      L1C01                  ; 0x1bfb 74 04
        mov     byte ptr [bp-0Bh], 1   ; 0x1bfd c6 46 f5 01
L1C01:
        inc     dword ptr [bp-0Ah]     ; 0x1c01 66 ff 46 f6
L1C05:
        les     bx, [bp+0Eh]           ; 0x1c05 c4 5e 0e
        add     bx, word ptr [bp-0Ah]  ; 0x1c08 03 5e f6
        cmp     byte ptr es:[bx], 0    ; 0x1c0b 26 80 3f 00
        je      L1C17                  ; 0x1c0f 74 06
        cmp     byte ptr [bp-0Bh], 0   ; 0x1c11 80 7e f5 00
        je      L1BE8                  ; 0x1c15 74 d1
L1C17:
        les     bx, [bp+6]             ; 0x1c17 c4 5e 06
        mov     eax, dword ptr [bp-6]  ; 0x1c1a 66 8b 46 fa
        mov     dword ptr es:[bx], eax ; 0x1c1e 66 26 89 07
        les     bx, [bp+0Ah]           ; 0x1c22 c4 5e 0a
        mov     eax, dword ptr [bp-0Ah] ; 0x1c25 66 8b 46 f6
        mov     dword ptr es:[bx], eax ; 0x1c29 66 26 89 07
        lea     sp, [bp-2]             ; 0x1c2d 8d 66 fe
        pop     ds                     ; 0x1c30
        pop     bp                     ; 0x1c31
        dec     bp                     ; 0x1c32
        retf                           ; 0x1c33 cb

; ===== [0x1c34,0x1ca2) block 2: fn25's four-cell head (110 B, raw) =====
        DB 0FFh,0FFh,000h,000h         ; 0x1c34 TD -> seg4:0x2908 DEFER
        DB 004h,000h                   ; 0x1c38 flags
        DB 0EEh,0FFh                   ; 0x1c3a dtor delta -18
        DB 6 dup(000h)                 ; 0x1c3c cell-1 tail
        DB 0FFh,0FFh,000h,000h         ; 0x1c42 TD -> seg4:0x294a DEFER
        DB 08Fh,040h                   ; 0x1c46 flags 0x408f
        DB 0EAh,0FFh                   ; 0x1c48 dtor delta -22
        DB 6 dup(000h)                 ; 0x1c4a cell-2 tail
        DB 0FFh,0FFh,000h,000h         ; 0x1c50 TD -> seg4:0x2908 DEFER
        DB 004h,000h                   ; 0x1c54 flags
        DB 0DAh,0FFh                   ; 0x1c56 dtor delta -38
        DB 6 dup(000h)                 ; 0x1c58 cell-3 tail
        DB 0FFh,0FFh,000h,000h         ; 0x1c5e TD -> seg4:0x294a DEFER
        DB 08Fh,040h                   ; 0x1c62 flags 0x408f
        DB 0D6h,0FFh                   ; 0x1c64 dtor delta -42
        DB 6 dup(000h)                 ; 0x1c66 cell-4 tail
        DB 4 dup(000h)                 ; 0x1c6c anchor (the trio's bx)
        DB 0B8h,0FFh                   ; 0x1c70 -72
        DB 000h,000h                   ; 0x1c72
        DB 005h,000h                   ; 0x1c74
        DB 014h,000h                   ; 0x1c76
        DB 0FFh,0FFh                   ; 0x1c78 chain 1 (st5 -> 0x1c34)
        DB 000h,000h                   ; 0x1c7a
        DB 005h,000h                   ; 0x1c7c
        DB 000h,000h                   ; 0x1c7e
        DB 0FFh,0FFh                   ; 0x1c80 slot (inert, no record)
        DB 00Eh,000h                   ; 0x1c82
        DB 005h,000h                   ; 0x1c84
        DB 014h,000h                   ; 0x1c86
        DB 0FFh,0FFh                   ; 0x1c88 chain 2 (st5 -> 0x1c42)
        DB 000h,000h                   ; 0x1c8a
        DB 005h,000h                   ; 0x1c8c
        DB 014h,000h                   ; 0x1c8e
        DB 0FFh,0FFh                   ; 0x1c90 chain 3 (st5 -> 0x1c50)
        DB 000h,000h                   ; 0x1c92
        DB 005h,000h                   ; 0x1c94
        DB 000h,000h                   ; 0x1c96
        DB 0FFh,0FFh                   ; 0x1c98 slot (inert, no record)
        DB 026h,000h                   ; 0x1c9a
        DB 005h,000h                   ; 0x1c9c
        DB 014h,000h                   ; 0x1c9e
        DB 0FFh,0FFh                   ; 0x1ca0 chain 4 runout (st5 ->
                                        ; 0x1c5e; the record slot cuts at
                                        ; the block end like GA48T's 0x46)

; ===== [0x1ca2,0x1f8b) @CastImport (745 B) =====
@CastImport$qnvul:
        mov     ax, DGROUP             ; 0x1ca2 b8 +st2@0x1ca3
        inc     bp                     ; 0x1ca5
        push    bp                     ; 0x1ca6
        mov     bp, sp                 ; 0x1ca7
        push    ds                     ; 0x1ca9
        mov     ds, ax                 ; 0x1caa
        mov     ax, 0A4h               ; 0x1cac b8 a4 00 (frame 0xa4)
        call    FAR PTR F_CHKSTK@      ; 0x1caf 9a +st3@0x1cb0
        push    si                     ; 0x1cb4 56
        push    di                     ; 0x1cb5 57
        mov     ax, SEG CASTBLK        ; 0x1cb6 b8 +st2(SELF)@0x1cb7
        DB      0BBh,0FFh,0FFh         ; 0x1cb9 mov bx, imm16 - st5 ->
                                        ; (26,0x1c6c); M3 debt, raw
        call    FAR PTR ___InitExceptBlocks ; 0x1cbc 9a +st3@0x1cbd
        cmp     dword ptr [bp+6], 0    ; 0x1cc1 66 83 7e 06 00
        jne     CINULL                 ; 0x1cc6 75 16
        push    64h                    ; 0x1cc8 6a 64 (100)
        call    FAR PTR @FarAlloc$qus  ; 0x1cca 9a +st3@0x1ccb
        add     sp, 2                  ; 0x1ccf 83 c4 02
        mov     word ptr [bp+8], dx    ; 0x1cd2 89 56 08
        mov     word ptr [bp+6], ax    ; 0x1cd5 89 46 06
        or      ax, dx                 ; 0x1cd8 0b c2
        je      CITAL                  ; 0x1cda 0f 84 91 02 (386 long)
CINULL:
        push    cs                     ; 0x1cde 0e (the intra-TU near
                                        ; call: CastCount, same TU)
        call    NEAR PTR @CastCount$qv ; 0x1cdf e8 df fc
        cwde                           ; 0x1ce2 66 98 (the SIGNED widen)
        push    eax                    ; 0x1ce4 66 50
        push    11h                    ; 0x1ce6 6a 11
        push    word ptr [bp+8]        ; 0x1ce8 ff 76 08
        push    word ptr [bp+6]        ; 0x1ceb ff 76 06
        call    FAR PTR @CastInit$qnvusul ; 0x1cee 9a +st3@0x1cef
        add     sp, 0Ah                ; 0x1cf3 83 c4 0a
        les     bx, [bp+6]             ; 0x1cf6 c4 5e 06
        mov     word ptr es:[bx+2], 0  ; 0x1cf9 26 c7 47 02 00 00 (sel
                                        ; 26:0x1f8b - literal, G2 debt)
        mov     word ptr es:[bx], 1F93h ; 0x1cff 26 c7 07 93 1f
        les     bx, [bp+6]             ; 0x1d04 c4 5e 06
        mov     word ptr es:[bx+1Ah], 0 ; 0x1d07 26 c7 47 1a 00 00 (sel
                                        ; 26:0x1f8b - literal, G2 debt)
        mov     word ptr es:[bx+18h], 1FEFh ; 0x1d0d 26 c7 47 18 ef 1f
        push    dword ptr 0            ; 0x1d13 66 6a 00
        mov     ax, word ptr [bp+6]    ; 0x1d16 8b 46 06
        add     ax, 44h                ; 0x1d19 05 44 00
        push    word ptr [bp+8]        ; 0x1d1c ff 76 08
        push    ax                     ; 0x1d1f 50
        call    FAR PTR @TextListInit$qnvt1 ; 0x1d20 9a +st3@0x1d21
        add     sp, 8                  ; 0x1d25 83 c4 08
        push    dword ptr 0            ; 0x1d28 66 6a 00
        mov     ax, word ptr [bp+6]    ; 0x1d2b 8b 46 06
        add     ax, 54h                ; 0x1d2e 05 54 00
        push    word ptr [bp+8]        ; 0x1d31 ff 76 08
        push    ax                     ; 0x1d34 50
        call    FAR PTR @TextListInit$qnvt1 ; 0x1d35 9a +st3@0x1d36
        add     sp, 8                  ; 0x1d3a 83 c4 08
        mov     si, 1E00h              ; 0x1d3d be 00 1e (the DGROUP
                                        ; template fetch: THE BLOCK
                                        ; MOVES, the draft's rep form)
        lea     di, [bp-86h]           ; 0x1d40 8d be 7a ff
        push    ss                     ; 0x1d44 16
        pop     es                     ; 0x1d45 07
        cld                            ; 0x1d46 fc
        mov     cx, 000Fh              ; 0x1d47 b9 0f 00
        rep movsw                      ; 0x1d4a f3 a5
        movsb                          ; 0x1d4c a4
        mov     si, 1E20h              ; 0x1d4d be 20 1e
        lea     di, [bp-0A6h]          ; 0x1d50 8d be 5a ff
        push    ss                     ; 0x1d54 16
        pop     es                     ; 0x1d55 07
        cld                            ; 0x1d56 fc
        mov     cx, 000Fh              ; 0x1d57 b9 0f 00
        rep movsw                      ; 0x1d5a f3 a5
        movsb                          ; 0x1d5c a4
        les     bx, [bp+0Ah]           ; 0x1d5d c4 5e 0a
        mov     eax, dword ptr es:[bx+8] ; 0x1d60 66 26 8b 47 08
        mov     dword ptr [bp-54h], eax ; 0x1d65 66 89 46 ac (the key)
        push    ss                     ; 0x1d69 16
        lea     ax, [bp-0A6h]          ; 0x1d6a 8d 86 5a ff (&r2)
        push    ax                     ; 0x1d6e 50
        push    ss                     ; 0x1d6f 16
        lea     ax, [bp-86h]           ; 0x1d70 8d 86 7a ff (&r1)
        push    ax                     ; 0x1d74 50
        push    ss                     ; 0x1d75 16
        lea     ax, [bp-4Ch]           ; 0x1d76 8d 46 b4 (&out)
        push    ax                     ; 0x1d79 50
        push    ds                     ; 0x1d7a 1e (the DGROUP-array law)
        push    1E52h                  ; 0x1d7b 68 52 1e (EG_FMTE52)
        push    word ptr [bp-52h]      ; 0x1d7e ff 76 ae
        push    word ptr [bp-54h]      ; 0x1d81 ff 76 ac
        call    FAR PTR @ScanFields$qulnvt2t2t2 ; 0x1d84 9a +st3@0x1d85
        add     sp, 14h                ; 0x1d89 83 c4 14
        mov     word ptr [bp-4Ah], ax  ; 0x1d8c 89 46 b6 (nf)
        cmp     word ptr [bp-4Ah], 3   ; 0x1d8f 83 7e b6 03
        je      CIOK                   ; 0x1d93 74 32
        push    dword ptr 0            ; 0x1d95 66 6a 00
        push    0                      ; 0x1d98 6a 00
        push    0                      ; 0x1d9a 6a 00
        push    5                      ; 0x1d9c 6a 05
        DB      68h,000h,000h          ; 0x1d9e push 0, imm16 form (sel
                                        ; 8:0x1a05 - literal, G2 debt)
        DB      68h,0FFh,0FFh          ; 0x1da1 push -1, imm16 form
        push    dword ptr 0            ; 0x1da4 66 6a 00
        push    ss                     ; 0x1da7 16
        lea     ax, [bp-56h]           ; 0x1da8 8d 46 aa
        push    ax                     ; 0x1dab 50
        call    FAR PTR @errFmt1$qnv   ; 0x1dac 9a +st3@0x1dad
        add     sp, 4                  ; 0x1db1 83 c4 04
        lea     ax, [bp-56h]           ; 0x1db4 8d 46 aa
        push    ss                     ; 0x1db7 16
        push    ax                     ; 0x1db8 50
        DB      68h,000h,000h          ; 0x1db9 push 0, imm16 form (sel
                                        ; 8:0x19d1 - literal, G2 debt)
        push    19D1h                  ; 0x1dbc 68 d1 19
        call    FAR PTR @RecFail10$qnvususulusususususul ; 0x1dbf 9a
                                        ; +st3@0x1dc0
        add     sp, 1Ah                ; 0x1dc4 83 c4 1a
CIOK:
        mov     word ptr [bp-3Ch], 6   ; 0x1dc7 c7 46 c4 06 00 (state 6)
        push    ss                     ; 0x1dcc 16
        lea     ax, [bp-86h]           ; 0x1dcd 8d 86 7a ff (&r1)
        push    ax                     ; 0x1dd1 50
        push    ss                     ; 0x1dd2 16
        lea     ax, [bp-12h]           ; 0x1dd3 8d 46 ee (&l1)
        push    ax                     ; 0x1dd6 50
        call    FAR PTR @TextListInit$qnvt1 ; 0x1dd7 9a +st3@0x1dd8
        add     sp, 8                  ; 0x1ddc 83 c4 08
        mov     word ptr [bp-58h], dx  ; 0x1ddf 89 56 a8 (q1.hi)
        mov     word ptr [bp-5Ah], ax  ; 0x1de2 89 46 a6 (q1.lo)
        les     bx, [bp-5Ah]           ; 0x1de5 c4 5e a6
        push    word ptr es:[bx+0Ah]   ; 0x1de8 26 ff 77 0a
        push    word ptr es:[bx+8]     ; 0x1dec 26 ff 77 08
        mov     ax, word ptr [bp+6]    ; 0x1df0 8b 46 06
        add     ax, 44h                ; 0x1df3 05 44 00
        push    word ptr [bp+8]        ; 0x1df6 ff 76 08
        push    ax                     ; 0x1df9 50
        call    FAR PTR @EntryAdopt$qnvt1 ; 0x1dfa 9a +st3@0x1dfb
        add     sp, 8                  ; 0x1dff 83 c4 08
        push    2                      ; 0x1e02 6a 02
        push    ss                     ; 0x1e04 16
        lea     ax, [bp-12h]           ; 0x1e05 8d 46 ee
        push    ax                     ; 0x1e08 50
        call    FAR PTR @EntryRelease$qnvus ; 0x1e09 9a +st3@0x1e0a
        add     sp, 6                  ; 0x1e0e 83 c4 06
        mov     ax, word ptr [bp+6]    ; 0x1e11 8b 46 06
        add     ax, 44h                ; 0x1e14 05 44 00
        push    word ptr [bp+8]        ; 0x1e17 ff 76 08
        push    ax                     ; 0x1e1a 50
        call    FAR PTR @DynListFetch$qnv ; 0x1e1b 9a +st3@0x1e1c
        add     sp, 4                  ; 0x1e20 83 c4 04
        mov     word ptr [bp-4Eh], dx  ; 0x1e23 89 56 b2 (cell.hi)
        mov     word ptr [bp-50h], ax  ; 0x1e26 89 46 b0 (cell.lo)
        mov     eax, dword ptr [bp-50h] ; 0x1e29 66 8b 46 b0
        mov     dword ptr [bp-5Eh], eax ; 0x1e2d 66 89 46 a2 (cellA)
        les     bx, [bp-5Eh]           ; 0x1e31 c4 5e a2
        push    word ptr es:[bx+0Ah]   ; 0x1e34 26 ff 77 0a
        push    word ptr es:[bx+8]     ; 0x1e38 26 ff 77 08
        mov     ax, word ptr [bp+6]    ; 0x1e3c 8b 46 06
        add     ax, 44h                ; 0x1e3f 05 44 00
        push    word ptr [bp+8]        ; 0x1e42 ff 76 08
        push    ax                     ; 0x1e45 50
        call    FAR PTR @EntryAdopt$qnvt1 ; 0x1e46 9a +st3@0x1e47
        add     sp, 8                  ; 0x1e4b 83 c4 08
        mov     eax, dword ptr [bp-50h] ; 0x1e4e 66 8b 46 b0
        mov     dword ptr [bp-16h], eax ; 0x1e52 66 89 46 ea (d1)
        cmp     dword ptr [bp-16h], 0  ; 0x1e56 66 83 7e ea 00
        je      CID1                   ; 0x1e5b 74 3a
        push    0                      ; 0x1e5d 6a 00
        push    word ptr [bp-14h]      ; 0x1e5f ff 76 ec
        push    word ptr [bp-16h]      ; 0x1e62 ff 76 ea
        call    FAR PTR @ObjDrop$qnvus ; 0x1e65 9a +st3@0x1e66
        add     sp, 6                  ; 0x1e6a 83 c4 06
        movzx   eax, ax                ; 0x1e6d 66 0f b7 c0
        add     dword ptr ss:[0010h], eax ; 0x1e71 66 36 01 06 10 00
        mov     word ptr [bp-3Ch], 16h ; 0x1e77 c7 46 c4 16 00 (state 0x16)
        push    3                      ; 0x1e7c 6a 03 (the ARMED DELETE:
        push    word ptr [bp-14h]      ; 0x1e7e ff 76 ec  the deleting-
        push    word ptr [bp-16h]      ; 0x1e81 ff 76 ea  dtor vcall,
        les     bx, [bp-16h]           ; 0x1e84 c4 5e ea  the MCD1968
        les     bx, es:[bx]            ; 0x1e87 26 c4 1f   law)
        call    dword ptr es:[bx]      ; 0x1e8a 26 ff 1f
        add     sp, 6                  ; 0x1e8d 83 c4 06
        mov     word ptr [bp-3Ch], 0Eh ; 0x1e90 c7 46 c4 0e 00 (state 0xe)
        jmp     CID1                   ; 0x1e95 eb 00
CID1:
        mov     word ptr [bp-3Ch], 1Eh ; 0x1e97 c7 46 c4 1e 00 (state 0x1e)
        push    ss                     ; 0x1e9c 16
        lea     ax, [bp-0A6h]          ; 0x1e9d 8d 86 5a ff (&r2)
        push    ax                     ; 0x1ea1 50
        push    ss                     ; 0x1ea2 16
        lea     ax, [bp-26h]           ; 0x1ea3 8d 46 da (&l2)
        push    ax                     ; 0x1ea6 50
        call    FAR PTR @TextListInit$qnvt1 ; 0x1ea7 9a +st3@0x1ea8
        add     sp, 8                  ; 0x1eac 83 c4 08
        mov     word ptr [bp-60h], dx  ; 0x1eaf 89 56 a0 (q2.hi)
        mov     word ptr [bp-62h], ax  ; 0x1eb2 89 46 9e (q2.lo)
        les     bx, [bp-62h]           ; 0x1eb5 c4 5e 9e
        push    word ptr es:[bx+0Ah]   ; 0x1eb8 26 ff 77 0a
        push    word ptr es:[bx+8]     ; 0x1ebc 26 ff 77 08
        mov     ax, word ptr [bp+6]    ; 0x1ec0 8b 46 06
        add     ax, 54h                ; 0x1ec3 05 54 00
        push    word ptr [bp+8]        ; 0x1ec6 ff 76 08
        push    ax                     ; 0x1ec9 50
        call    FAR PTR @EntryAdopt$qnvt1 ; 0x1eca 9a +st3@0x1ecb
        add     sp, 8                  ; 0x1ecf 83 c4 08
        push    2                      ; 0x1ed2 6a 02
        push    ss                     ; 0x1ed4 16
        lea     ax, [bp-26h]           ; 0x1ed5 8d 46 da
        push    ax                     ; 0x1ed8 50
        call    FAR PTR @EntryRelease$qnvus ; 0x1ed9 9a +st3@0x1eda
        add     sp, 6                  ; 0x1ede 83 c4 06
        mov     ax, word ptr [bp+6]    ; 0x1ee1 8b 46 06
        add     ax, 54h                ; 0x1ee4 05 54 00
        push    word ptr [bp+8]        ; 0x1ee7 ff 76 08
        push    ax                     ; 0x1eea 50
        call    FAR PTR @DynListFetch$qnv ; 0x1eeb 9a +st3@0x1eec
        add     sp, 4                  ; 0x1ef0 83 c4 04
        mov     word ptr [bp-4Eh], dx  ; 0x1ef3 89 56 b2
        mov     word ptr [bp-50h], ax  ; 0x1ef6 89 46 b0
        mov     eax, dword ptr [bp-50h] ; 0x1ef9 66 8b 46 b0
        mov     dword ptr [bp-66h], eax ; 0x1efd 66 89 46 9a (cellB)
        les     bx, [bp-66h]           ; 0x1f01 c4 5e 9a
        push    word ptr es:[bx+0Ah]   ; 0x1f04 26 ff 77 0a
        push    word ptr es:[bx+8]     ; 0x1f08 26 ff 77 08
        mov     ax, word ptr [bp+6]    ; 0x1f0c 8b 46 06
        add     ax, 54h                ; 0x1f0f 05 54 00
        push    word ptr [bp+8]        ; 0x1f12 ff 76 08
        push    ax                     ; 0x1f15 50
        call    FAR PTR @EntryAdopt$qnvt1 ; 0x1f16 9a +st3@0x1f17
        add     sp, 8                  ; 0x1f1b 83 c4 08
        mov     eax, dword ptr [bp-50h] ; 0x1f1e 66 8b 46 b0
        mov     dword ptr [bp-2Ah], eax ; 0x1f22 66 89 46 d6 (d2)
        cmp     dword ptr [bp-2Ah], 0  ; 0x1f26 66 83 7e d6 00
        je      CIRET                  ; 0x1f2b 74 3a
        push    0                      ; 0x1f2d 6a 00
        push    word ptr [bp-28h]      ; 0x1f2f ff 76 d8
        push    word ptr [bp-2Ah]      ; 0x1f32 ff 76 d6
        call    FAR PTR @ObjDrop$qnvus ; 0x1f35 9a +st3@0x1f36
        add     sp, 6                  ; 0x1f3a 83 c4 06
        movzx   eax, ax                ; 0x1f3d 66 0f b7 c0
        add     dword ptr ss:[0010h], eax ; 0x1f41 66 36 01 06 10 00
        mov     word ptr [bp-3Ch], 2Eh ; 0x1f47 c7 46 c4 2e 00 (state 0x2e)
        push    3                      ; 0x1f4c 6a 03 (the ARMED DELETE)
        push    word ptr [bp-28h]      ; 0x1f4e ff 76 d8
        push    word ptr [bp-2Ah]      ; 0x1f51 ff 76 d6
        les     bx, [bp-2Ah]           ; 0x1f54 c4 5e d6
        les     bx, es:[bx]            ; 0x1f57 26 c4 1f
        call    dword ptr es:[bx]      ; 0x1f5a 26 ff 1f
        add     sp, 6                  ; 0x1f5d 83 c4 06
        mov     word ptr [bp-3Ch], 26h ; 0x1f60 c7 46 c4 26 00 (state 0x26)
        jmp     CIRET                  ; 0x1f65 eb 00
CIRET:
        les     bx, [bp+6]             ; 0x1f67 c4 5e 06
        mov     byte ptr es:[bx+41h], 0 ; 0x1f6a 26 c6 47 41 00
CITAL:
        inc     dword ptr ss:[0010h]   ; 0x1f6f 66 36 ff 06 10 00 (the
                                        ; gInstCount DGROUP:0x10 anchor)
        mov     ax, word ptr [bp-48h]  ; 0x1f75 8b 46 b8
        mov     word ptr ss:[0014h], ax ; 0x1f78 36 a3 14 00 (park)
        mov     dx, word ptr [bp+8]    ; 0x1f7c 8b 56 08 (return p)
        mov     ax, word ptr [bp+6]    ; 0x1f7f 8b 46 06
        pop     di                     ; 0x1f82 5f
        pop     si                     ; 0x1f83 5e
        lea     sp, [bp-2]             ; 0x1f84 8d 66 fe
        pop     ds                     ; 0x1f87
        pop     bp                     ; 0x1f88
        dec     bp                     ; 0x1f89
        retf                           ; 0x1f8a cb - zone ends

SEG26C  ENDS
        END
