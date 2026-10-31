; TA2DE8.ASM - the MAIN16 ord-56 SINGLETON FARM cell: the six static
; swap/accessor members [0x0a2d,0x0ae8) = 187 B of MAIN16.DLL seg 56
; (gid 0x11b8), authored as period TASM (ticket 004-task-g2-next-
; segment, org run 20261022-1540, session 16). G2-side: WIRED 20261022-
; 1753 (ticket 001-task-twin-wiring: SEG56C merge, BYTE SEGDEF, RSP).
;
; STRUCTURE (the census walk 2026-10-22): six -V member frames (inc bp
; bracket 45 head / 4d pre-retf), each `old = S; S = arg; return old`
; over ONE DGROUP static word; fn5 (P, 42 B) adds the classlib
; first-call latch (cmp S,0 / mov S,1). Statics are SIX CONSECUTIVE
; DGROUP words 0x4c34..0x4c3e:
;   fn1 [0x0a2d,0x0a4a) 29 B  S=0x4c34
;   fn2 [0x0a4a,0x0a67) 29 B  S=0x4c36
;   fn3 [0x0a67,0x0a84) 29 B  S=0x4c38
;   fn4 [0x0a84,0x0aa1) 29 B  S=0x4c3a
;   fn5 [0x0aa1,0x0acb) 42 B  S=0x4c3c (+latch)
;   fn6 [0x0acb,0x0ae8) 29 B  S=0x4c3e
; The farm is the tail end of the 12-fn cluster's module (near-call
; closure puts fns [0x00e8,0x01b0)+[0x0304,0x0a2d) in ONE TU with
; these six riding the same OBJ in the target; this cell keeps the
; ord26-gaps per-span module split - the cluster cell lands next
; window and the three cells merge at wiring if the RSP order shows
; one physical TU).
;
; FIXUP AUTHORING (target zone = 0 records - the farm is PURE CODE):
; every byte renders; the ONLY debt is the DGROUP-IMM class: the 12
; x2-B static immediates ARE 12 of the 25 twin-diff runs (M16-56
; 0x4c34..0x4c3e vs HH16-41 0x4dee..0x4df8, delta -0x1ba, measured
; this session). Rendered as TARGET bytes (raw immediates, no
; records exist); they re-bind to the DGROUP layout at the G2
; cutover - the p3-census SS4.4 law (pin DGROUP, all three twins
; close at once).
;
; PUBLICS: none - the full-binary reverse scan (2026-10-22) shows ZERO
; records in MAIN16/HH16/UNLOCK targeting (56, 0x0a2d..0x0ae8), and NO
; in-segment control flow enters the farm (exhaustive scans: e8 near
; calls 13/13 stay in the cluster, one e9 at 0x05ce stays in-cluster,
; short-jcc sweep empty into the range; 0x0a2c is K's retf). The farm's
; entry path is therefore OPEN - consistent with classlib dead-strip
; survivors (public .LIB members link whole); pricing note: if the
; entry-table walk (Phase E's instrument - this lane's scratch parse is
; not authoritative) shows an export into the range, the owning fn
; gains a PUBLIC at wiring. Nothing in this cell changes either way:
; zero records, byte-exact.
;
; WIRING (APPLIED 20261022-1753, ticket 001-task-twin-wiring): TASM /ml
; /t; RSP slot after T00E8A2D (target-offset order); providers: NONE
; (zero externs). 187 B ODD from the odd 0x0a2d start - APPLIED: the
; SEGDEF is BYTE (the wintrans 0x0ae3 precedent: BYTE contributions
; start odd, no pad; the parity pad question dies - never hand-plant
; the pad byte). The farm's own odd 187 restores parity: the tail cell
; starts even at 0x0ae8 (WORD, no pad).
        .286

; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG56C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG56C

; ===== [0x0a2d,0x0a4a) fn1 - static 0x4c34 swap (29 B) =====
        inc     bp                     ; 0x0a2d 45
        push    bp                     ; 0x0a2e 55
        mov     bp, sp                 ; 0x0a2f 8b ec
        sub     sp, 2                  ; 0x0a31 83 ec 02
        push    si                     ; 0x0a34 56
        push    di                     ; 0x0a35 57
        mov     ax, ds:[4C34h]            ; 0x0a36 a1 34 4c (DGROUP-IMM debt;
                                        ; HH16 twin 0x4dee)
        mov     word ptr [bp-2], ax    ; 0x0a39 89 46 fe (old)
        mov     ax, [bp+6]             ; 0x0a3c 8b 46 06 (arg)
        mov     word ptr ds:[4C34h], ax   ; 0x0a3f a3 34 4c (S = arg)
        mov     ax, [bp-2]             ; 0x0a42 8b 46 fe (return old)
        pop     di                     ; 0x0a45 5f
        pop     si                     ; 0x0a46 5e
        DB      0C9h                   ; 0x0a47 c9 (leave)
        dec     bp                     ; 0x0a48 4d
        retf                           ; 0x0a49 cb

; ===== [0x0a4a,0x0a67) fn2 - static 0x4c36 swap (29 B) =====
        inc     bp                     ; 0x0a4a 45
        push    bp                     ; 0x0a4b 55
        mov     bp, sp                 ; 0x0a4c 8b ec
        sub     sp, 2                  ; 0x0a4e 83 ec 02
        push    si                     ; 0x0a51 56
        push    di                     ; 0x0a52 57
        mov     ax, ds:[4C36h]            ; 0x0a53 a1 36 4c (DGROUP-IMM debt)
        mov     word ptr [bp-2], ax    ; 0x0a56 89 46 fe
        mov     ax, [bp+6]             ; 0x0a59 8b 46 06
        mov     word ptr ds:[4C36h], ax   ; 0x0a5c a3 36 4c
        mov     ax, [bp-2]             ; 0x0a5f 8b 46 fe
        pop     di                     ; 0x0a62 5f
        pop     si                     ; 0x0a63 5e
        DB      0C9h                   ; 0x0a64 c9 (leave)
        dec     bp                     ; 0x0a65 4d
        retf                           ; 0x0a66 cb

; ===== [0x0a67,0x0a84) fn3 - static 0x4c38 swap (29 B) =====
        inc     bp                     ; 0x0a67 45
        push    bp                     ; 0x0a68 55
        mov     bp, sp                 ; 0x0a69 8b ec
        sub     sp, 2                  ; 0x0a6b 83 ec 02
        push    si                     ; 0x0a6e 56
        push    di                     ; 0x0a6f 57
        mov     ax, ds:[4C38h]            ; 0x0a70 a1 38 4c (DGROUP-IMM debt)
        mov     word ptr [bp-2], ax    ; 0x0a73 89 46 fe
        mov     ax, [bp+6]             ; 0x0a76 8b 46 06
        mov     word ptr ds:[4C38h], ax   ; 0x0a79 a3 38 4c
        mov     ax, [bp-2]             ; 0x0a7c 8b 46 fe
        pop     di                     ; 0x0a7f 5f
        pop     si                     ; 0x0a80 5e
        DB      0C9h                   ; 0x0a81 c9 (leave)
        dec     bp                     ; 0x0a82 4d
        retf                           ; 0x0a83 cb

; ===== [0x0a84,0x0aa1) fn4 - static 0x4c3a swap (29 B) =====
        inc     bp                     ; 0x0a84 45
        push    bp                     ; 0x0a85 55
        mov     bp, sp                 ; 0x0a86 8b ec
        sub     sp, 2                  ; 0x0a88 83 ec 02
        push    si                     ; 0x0a8b 56
        push    di                     ; 0x0a8c 57
        mov     ax, ds:[4C3Ah]            ; 0x0a8d a1 3a 4c (DGROUP-IMM debt)
        mov     word ptr [bp-2], ax    ; 0x0a90 89 46 fe
        mov     ax, [bp+6]             ; 0x0a93 8b 46 06
        mov     word ptr ds:[4C3Ah], ax   ; 0x0a96 a3 3a 4c
        mov     ax, [bp-2]             ; 0x0a99 8b 46 fe
        pop     di                     ; 0x0a9c 5f
        pop     si                     ; 0x0a9d 5e
        DB      0C9h                   ; 0x0a9e c9 (leave)
        dec     bp                     ; 0x0a9f 4d
        retf                           ; 0x0aa0 cb

; ===== [0x0aa1,0x0acb) fn5 - static 0x4c3c swap + latch (42 B) =====
        inc     bp                     ; 0x0aa1 45
        push    bp                     ; 0x0aa2 55
        mov     bp, sp                 ; 0x0aa3 8b ec
        sub     sp, 2                  ; 0x0aa5 83 ec 02
        push    si                     ; 0x0aa8 56
        push    di                     ; 0x0aa9 57
        mov     ax, ds:[4C3Ch]            ; 0x0aaa a1 3c 4c (DGROUP-IMM debt)
        mov     word ptr [bp-2], ax    ; 0x0aad 89 46 fe
        mov     ax, [bp+6]             ; 0x0ab0 8b 46 06
        mov     word ptr ds:[4C3Ch], ax   ; 0x0ab3 a3 3c 4c
        cmp     word ptr ds:[4C3Ch], 0    ; 0x0ab6 83 3e 3c 4c 00 (latch
                                        ; test)
        jne     L0AC3                  ; 0x0abb 75 06
        mov     word ptr ds:[4C3Ch], 1    ; 0x0abd c7 06 3c 4c 01 00 (latch
                                        ; set)
L0AC3:  mov     ax, [bp-2]             ; 0x0ac3 8b 46 fe
        pop     di                     ; 0x0ac6 5f
        pop     si                     ; 0x0ac7 5e
        DB      0C9h                   ; 0x0ac8 c9 (leave)
        dec     bp                     ; 0x0ac9 4d
        retf                           ; 0x0aca cb

; ===== [0x0acb,0x0ae8) fn6 - static 0x4c3e swap (29 B) =====
        inc     bp                     ; 0x0acb 45
        push    bp                     ; 0x0acc 55
        mov     bp, sp                 ; 0x0acd 8b ec
        sub     sp, 2                  ; 0x0acf 83 ec 02
        push    si                     ; 0x0ad2 56
        push    di                     ; 0x0ad3 57
        mov     ax, ds:[4C3Eh]            ; 0x0ad4 a1 3e 4c (DGROUP-IMM debt)
        mov     word ptr [bp-2], ax    ; 0x0ad7 89 46 fe
        mov     ax, [bp+6]             ; 0x0ada 8b 46 06
        mov     word ptr ds:[4C3Eh], ax   ; 0x0add a3 3e 4c
        mov     ax, [bp-2]             ; 0x0ae0 8b 46 fe
        pop     di                     ; 0x0ae3 5f
        pop     si                     ; 0x0ae4 5e
        DB      0C9h                   ; 0x0ae5 c9 (leave)
        dec     bp                     ; 0x0ae6 4d
        retf                           ; 0x0ae7 cb

SEG56C  ENDS
        END
