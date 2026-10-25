; T4421D4.ASM - the ord-50 fn44 ladder cell: [0x21d4,0x2277) = 163 B of
; MAIN16.DLL seg 50 (gid 0x1188), authored as period TASM (ticket
; 004-task-ord50-remainder, org run 20261022-1613, session 17).
; WIRED 20261022-1753 (ticket 001-task-twin-wiring: SEG50C tail slot +
; the two EXT27A.ASM stub publics @O37_1e0f$qnvt1ust1/@O4_177a$qnvt1ust1).
;
; BODY = the last command handler (the farm's own shape, one generation
; past PQ0E6E.CPP's fn39 @0x2125): the [this+si*2+0x34] cell guard +
; Ord29StrDtor(0x35fa) clear, the Ord37/Ord4 command pair with the
; += ax tally, and the ==0 re-arm (Ord29StrDtor(0x3627) - the ctor
; direction). fndump rows: /tmp/p1r7/fndump_50.txt lines 2944-2984.
; The census walk ended fn44 at 0x2277; [0x2277,0x23a8) is the tail
; TABLE (29 POINTER records - the -Vs far-vtable instance + descriptor
; block; parked-table class, the G2 data pass owns it, NOT this cell).
;
; TU = its own (near-call closure this session: NO e8/e9 enters or
; leaves [0x21d4,0x2277) - the handler family is call-graph isolated
; like the ord-56 farm's entry path).
;
; FIXUP AUTHORING (target zone = 6 records, ALL EMITTED): st2 DGROUP
; head @0x21d5 (`mov ax, DGROUP` - the (57,0x2e8c) EH-cell selector
; class); st3 x5: F_CHKSTK@ @0x21e1, @Ord29StrDtor$qnv @0x21fe/0x226b
; (both staged publics - the farm's own EXTDEF set), @O37_1e0f$qnvt1ust1
; @0x2221 + @O4_177a$qnvt1ust1 @0x2242 (TWO NEW names - see wiring).
; ZERO st5, ZERO defer.
;
; IMM-LITERALS (2): push 0x35fa @0x21fa + push 0x3627 @0x2267 - DGROUP
; cell ids inside STRING WALL 3 (block 10, 0x30e3-0x3660), raw target
; bytes, no records; re-bind at the G2 cutover when the walls land (the
; p3-census 4.4 law). NOT wall-1 (block 4 ends 0x23f7) - no blocker.
;
; PUBLICS: none - the full-binary reverse scan this session shows ZERO
; records targeting (50,0x21d4) from any segment (the tail table's
; consumers target (50,0x2300), the data block, not this fn).
;
; SEGMENT: SEG50C WORD PUBLIC 'CODE' (the PQ0E6E.OBJ physical).
; 163 B ODD -> the TLINK word-align seam law: the NEXT cell's start
; pads to 0x2278; TLINK emits the pad itself (never hand-plant).
; TASM cell: /ml /t.
        .286

        EXTRN   F_CHKSTK@:FAR
        EXTRN   @Ord29StrDtor$qnv:FAR
        EXTRN   @O37_1e0f$qnvt1ust1:FAR
        EXTRN   @O4_177a$qnvt1ust1:FAR

; zero-length DGROUP member + group def = the exact form every BCC TU
; contributes (GA48T/TRIO26 precedent).
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG50C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG50C

; ===== [0x21d4,0x2277) fn44 (163 B) =====
T44_21D4:
        mov     ax, DGROUP             ; 0x21d4 b8 +st2@0x21d5
        inc     bp                     ; 0x21d7 45 (the -ml far frame)
        push    bp                     ; 0x21d8 55
        mov     bp, sp                 ; 0x21d9 8b ec
        push    ds                     ; 0x21db 1e
        mov     ds, ax                 ; 0x21dc 8e d8
        xor     ax, ax                 ; 0x21de 33 c0 (frame 0)
        call    FAR PTR F_CHKSTK@      ; 0x21e0 9a +st3@0x21e1
        push    si                     ; 0x21e5 56
        mov     si, word ptr [bp+0Ah]  ; 0x21e6 si = the index arg
        mov     ax, si                 ; 0x21e9
        add     ax, ax                 ; 0x21eb
        les     bx, dword ptr [bp+6]   ; 0x21ed c4 5e 06 (this)
        add     bx, ax                 ; 0x21f0
        cmp     word ptr es:[bx+34h], 0 ; 0x21f2 the cell test
        je      T44_2214               ; 0x21f7 74 1b
        push    ds                     ; 0x21f9
        push    035FAh                 ; 0x21fa 68 fa 35 (IMM-LITERAL,
                                        ; DGROUP wall-3 cell; raw)
        call    FAR PTR @Ord29StrDtor$qnv ; 0x21fd 9a +st3@0x21fe
        add     sp, 4                  ; 0x2202
        mov     ax, si                 ; 0x2205
        add     ax, ax                 ; 0x2207
        les     bx, dword ptr [bp+6]   ; 0x2209
        add     bx, ax                 ; 0x220c
        mov     word ptr es:[bx+34h], 0 ; 0x220e the clear
T44_2214:
        push    si                     ; 0x2214
        les     bx, dword ptr [bp+6]   ; 0x2215
        push    word ptr es:[bx+1Eh]   ; 0x2218 (field.hi)
        push    word ptr es:[bx+1Ch]   ; 0x221c (field.lo)
        call    FAR PTR @O37_1e0f$qnvt1ust1 ; 0x2220 9a +st3@0x2221
        add     sp, 6                  ; 0x2225
        mov     dx, si                 ; 0x2228
        add     dx, dx                 ; 0x222a
        les     bx, dword ptr [bp+6]   ; 0x222c
        add     bx, dx                 ; 0x222f
        add     word ptr es:[bx+34h], ax ; 0x2231 the += ax tally
        push    si                     ; 0x2235
        les     bx, dword ptr [bp+6]   ; 0x2236
        push    word ptr es:[bx+22h]   ; 0x2239 (field2.hi)
        push    word ptr es:[bx+20h]   ; 0x223d (field2.lo)
        call    FAR PTR @O4_177a$qnvt1ust1 ; 0x2241 9a +st3@0x2242
        add     sp, 6                  ; 0x2246
        mov     dx, si                 ; 0x2249
        add     dx, dx                 ; 0x224b
        les     bx, dword ptr [bp+6]   ; 0x224d
        add     bx, dx                 ; 0x2250
        add     word ptr es:[bx+34h], ax ; 0x2252 the += ax tally
        mov     ax, si                 ; 0x2256
        add     ax, ax                 ; 0x2258
        les     bx, dword ptr [bp+6]   ; 0x225a
        add     bx, ax                 ; 0x225d
        cmp     word ptr es:[bx+34h], 0 ; 0x225f the re-arm test
        jne     T44_2272               ; 0x2264 75 0c
        push    ds                     ; 0x2266
        push    03627h                 ; 0x2267 68 27 36 (IMM-LITERAL,
                                        ; DGROUP wall-3 cell; raw)
        call    FAR PTR @Ord29StrDtor$qnv ; 0x226a 9a +st3@0x226b
        add     sp, 4                  ; 0x226f
T44_2272:
        pop     si                     ; 0x2272
        pop     ds                     ; 0x2273
        pop     bp                     ; 0x2274
        dec     bp                     ; 0x2275
        retf                           ; 0x2276 cb - the fn ends; the
                                        ; tail TABLE starts at 0x2277

SEG50C  ENDS
        END
