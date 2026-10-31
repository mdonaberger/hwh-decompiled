; T0000E8.ASM - the MAIN16 ord-56 HEAD cell: fn@0x0000 (the TStringRef
; MINTS 092-mintall16 (fn=1; the 114-name carrier-vacate mint, iso-true):
;   @Op56_0000$qnv@0x0 (iso-true 0038:0000; FN00000 entry, same-address
;    public law; gate = boot-#19 MAP re-grep 0038:0000 + TLINK undefined={} )
; assign/refcount body) + the xalloc/xmsg type-descriptor island,
; [0x0000,0x00e8) = 232 B of MAIN16.DLL seg 56 (gid 0x11b8, 3,128 B),
; authored as period TASM (ticket 004-task-g2-next-segment, org run
; 20261022-1540, session 16). G2-side: WIRED 20261022-1753 (ticket
; 001-task-twin-wiring: SEG56C merge + RSP slot + EXT27A providers).
;
; THE PICK (why this segment opened G2): ord 56 is the BC++ CLASSLIB
; band (xalloc/xmsg/TStringRef exception+string support). It is the
; range's only TRIPLE byte-twin share - HH16 ord 41 + UNLOCK ord 41 are
; the same 3,128-B module (measured 2026-10-22: M16-56 vs HH16-41
; fixup-masked 98.40% = 3,078/3,128, exactly 50 raw diff bytes in
; 25 x2-B DGROUP-immediate runs, ALL unmasked) - one cell set serves
; three binaries. Work-queue: 3,128 B P2 (second-smallest open span in
; 24..56 after ord 39's 1,964). DGROUP dependency is the range's
; CHEAPEST: 112 records target {CRT 1:56, band 55:46, self:10} - ZERO
; ord-57 records (reverse census re-derived this session; ords 55+56
; are the raw-DS-immediate class, like ord 1). The only DGROUP surface
; = the 25 x2-B raw immediates (literal rows in the cells), which
; re-bind at the G2 cutover when the DGROUP blocks land.
;
; STRUCTURE (bytes = zone hex, capstone + record walk 2026-10-22):
;   [0x0000,0x006d)  109 B fn@0x0000 - the -V member frame (inc bp
;       bracket: 45 head / 4d pre-retf; the "2E class" of p3-census
;       SS4.3). TStringRef assign: null-test -> @(1,0x402a) CRT pair
;       copy, else the les-based far-copy loop with refcount inc, then
;       @(55,0x3cb6) retain + @(55,0x3d4e) release, returning dx:ax.
;       The fn opens with the -Vs armed trio (mov ax / mov bx / lcall).
;   [0x006d,0x00e8)  123 B the type-descriptor island (raw tables):
;       TD 'xalloc' (vtable slot -> (1,0x5073) @0x8b; self far-ptr ->
;       (56,0x00af) @0x9b) and TD 'xmsg' (vtable slot -> (55,0x0778)
;       @0xcd); body shape {05 00, name-len, name, 00 00, next-ptr}
;       per the census walk.
;
; FIXUP AUTHORING (target zone = 9 records):
;   EMITTED (4): st3 x4 - @Op55_3cdd$qnv @0x0010 (the armed-trio far
;       call), @Op1_402a$qnv @0x001f, @Op55_3cb6$qnv @0x0049,
;       @Op55_3d4e$qnv @0x005e.
;   IMM-LITERAL (1): st2 OFFSET @(1,0x5060) @0x000a - the armed `mov
;       ax` (b8 ff ff rendered raw; re-binds at G2 cutover).
;   ST5-DEBT (1): st5 PTR32 @(1,0x506d) @0x000d - the armed `mov bx`
;       (bb ff ff; the M3 law, TU1137's ST5-IMM class).
;   RAW/DEBT (3): island slots @0x8b -> (1,0x5073), @0x9b ->
;       (56,0x00af) self, @0xcd -> (55,0x0778) - DB ffff0000
;       placeholders; @0x9b's self-ptr binds when this module lands
;       (its offset 0x00af is INSIDE this cell).
;
; PUBLICS: fn@0x0000 has THREE far consumers at wiring - ord 55 records
; @0x065a/0x0725/0x08c9 target (56,0x0) (full-binary reverse scan
; 2026-10-22), plus (56,0x304) from ord 55 @0x07b7/0x089c/0x0977 and
; ord 1 @0x382f/0x3886 (the CLUSTER's fn, next cell). Per the T349A64
; parked convention the PUBLIC line lands at wiring: `PUBLIC FN00000`
; on the 0x0000 label. The TD island's consumers (ord 1 @0x5065 ->
; (56,0x6d), @0x50c7/0x50cb/0x50d3 -> (56,0x215)/(56,0x1c7)/(56,0x1b0))
; ride the [0x01b0,0x0304) island cell's ledger, not this one.
;
; WIRING (APPLIED 20261022-1753, ticket 001-task-twin-wiring): TASM /ml
; /t; RSP slot FIRST in the ord-56 group (target-offset order), ahead of
; T00E8A2D; providers demanded: @Op55_3cdd$qnv @Op1_402a$qnv
; @Op55_3cb6$qnv @Op55_3d4e$qnv (the EXT27A.ASM scaffold publics landed
; this window; pushed-arg shapes at the four sites: 0, 1 (6a 04), 0, 1
; (ff 76 e2) words). 232 B even -> no parity pad. TASM cell: /ml /t.
        .286

        EXTRN   @Op55_3cdd$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op55_3cb6$qnv:FAR
        EXTRN   @Op55_3d4e$qnv:FAR

; wiring 20261022-1753: the three ord-55 far consumers (g2-next SS7.4:
; records @0x065a/0x0725/0x08c9 -> (56,0x0)) bind this public at the
; link; zero bytes (label only)
        PUBLIC  FN00000

; d-class mint (004-d-class manifest item 4, wired 20261024): the seg-1
; island cells' DD-far slots (S1EHTBL (1,0x5065) -> (56,0x006d)) bind
; the TD-island head at the link; zero bytes (label-only, the FN00000
; precedent - data public, same EXTDEF shape).
        PUBLIC  @Op56_006d

; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG56C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG56C

; ===== [0x0000,0x006d) fn@0x0000 - TStringRef assign (109 B) =====
FN00000:
        PUBLIC  @Op56_0000$qnv
@Op56_0000$qnv:
        inc     bp                     ; 0x0000 45 (-V member frame head)
        push    bp                     ; 0x0001 55
        mov     bp, sp                 ; 0x0002 8b ec
        sub     sp, 01Eh               ; 0x0004 83 ec 1e
        push    si                     ; 0x0007 56
        push    di                     ; 0x0008 57
        mov     ax, 0FFFFh             ; 0x0009 b8 ff ff (st2 imm-literal
                                        ; -> (1,0x5060); debt row)
        mov     bx, 0FFFFh             ; 0x000c bb ff ff (st5 -> (1,0x506d);
                                        ; M3 debt)
        call    FAR PTR @Op55_3cdd$qnv ; 0x000f 9a +st3@0x0010 (armed trio
                                        ; call)
        mov     ax, [bp+6]             ; 0x0014 8b 46 06
        or      ax, [bp+8]             ; 0x0017 0b 46 08 (src fardata
                                        ; null-test)
        jne     L002E                  ; 0x001a 75 12
        push    4                      ; 0x001c 6a 04
        call    FAR PTR @Op1_402a$qnv  ; 0x001e 9a +st3@0x001f (CRT pair
                                        ; copy)
        pop     cx                     ; 0x0023 59
        mov     word ptr [bp+8], dx    ; 0x0024 89 56 08 (r.hi)
        mov     word ptr [bp+6], ax    ; 0x0027 89 46 06 (r.lo)
        or      ax, dx                 ; 0x002a 0b c2
        je      L0048                  ; 0x002c 74 1a
L002E:  les     bx, [bp+0Ah]           ; 0x002e c4 5e 0a (src ptr)
        mov     dx, es:[bx+2]          ; 0x0031 26 8b 57 02
        mov     ax, es:[bx]            ; 0x0035 26 8b 07
        les     bx, [bp+6]             ; 0x0038 c4 5e 06 (dst ptr)
        mov     word ptr es:[bx+2], dx ; 0x003b 26 89 57 02
        mov     word ptr es:[bx], ax   ; 0x003f 26 89 07 (the far copy)
        les     bx, es:[bx]            ; 0x0042 26 c4 1f (-> refcount)
        inc     word ptr es:[bx]       ; 0x0045 26 ff 07 (refs++)
L0048:  call    FAR PTR @Op55_3cb6$qnv ; 0x0048 9a +st3@0x0049 (retain)
        mov     bx, ax                 ; 0x004d 8b d8
        mov     es, dx                 ; 0x004f 8e c2
        add     word ptr es:[bx], 1    ; 0x0051 26 83 07 01 (lo++)
        adc     word ptr es:[bx+2], 0  ; 0x0055 26 83 57 02 00 (hi+cy)
        push    word ptr [bp-1Eh]      ; 0x005a ff 76 e2 (saved head)
        call    FAR PTR @Op55_3d4e$qnv ; 0x005d 9a +st3@0x005e (release)
        mov     dx, [bp+8]             ; 0x0062 8b 56 08 (r.hi)
        mov     ax, [bp+6]             ; 0x0065 8b 46 06 (r.lo)
        pop     di                     ; 0x0068 5f
        pop     si                     ; 0x0069 5e
        DB      0C9h                   ; 0x006a c9 (leave)
        dec     bp                     ; 0x006b 4d (-V bracket tail)
        retf                           ; 0x006c cb

; ===== [0x006d,0x00e8) the xalloc/xmsg TD island (123 B, all raw) =====
@Op56_006d:                            ; 0x006d (the d-class mint public = island head)
XMS56TDS LABEL WORD                    ; s56:0x006d
        DB 006h,000h,003h              ; 0x006d
        DB 000h,026h,000h,0FFh,0FFh,007h,000h ; 0x0070
        DB 02Eh,000h,03Ah,000h         ; 0x0077
        DB 12 dup(000h)                ; 0x007b zero run
        DB 002h,000h,002h,000h         ; 0x0087
        DB 0FFh,0FFh,000h,000h         ; 0x008b vtable slot -> (1,0x5073)
                                        ; (st3 RAW/DEBT)
        DB 005h,000h                   ; 0x008f
        DB 03Eh,000h                   ; 0x0091 name-len 0x3e
        DB 078h,061h,06Ch,06Ch,06Fh,063h ; 0x0093 'xalloc'
        DB 000h,000h                   ; 0x0099
        DB 0FFh,0FFh,000h,000h         ; 0x009b self far-ptr -> (56,0x00af)
                                        ; (st3 RAW/DEBT; binds when this
                                        ; module lands)
        DB 000h,000h                   ; 0x009f
        DB 003h,000h                   ; 0x00a1
        DB 12 dup(000h)                ; 0x00a3 zero run
        DB 004h,000h                   ; 0x00af
        DB 003h,000h                   ; 0x00b1
        DB 026h,000h                   ; 0x00b3
        DB 0FFh,0FFh                   ; 0x00b5
        DB 003h,000h                   ; 0x00b7
        DB 02Ch,000h                   ; 0x00b9
        DB 030h,000h                   ; 0x00bb
        DB 12 dup(000h)                ; 0x00bd zero run
        DB 001h,000h,001h,000h         ; 0x00c9
        DB 0FFh,0FFh,000h,000h         ; 0x00cd vtable slot -> (55,0x0778)
                                        ; (st3 RAW/DEBT)
        DB 005h,000h                   ; 0x00d1
        DB 034h,000h                   ; 0x00d3 name-len 0x34
        DB 078h,06Dh,073h,067h,000h    ; 0x00d5 'xmsg'
        DB 14 dup(000h)                ; 0x00da zero runout

SEG56C  ENDS
        END
