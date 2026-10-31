; MCD1968T.ASM - the overshoot-shave cell 1 (g1-shaves 2026-10-22, ticket
; 003): MCD1968's whole zone, [0x1968,0x1a18) = 176 B of MAIN16.DLL seg 27
; (gid 0x10d0), authored as period TASM from the target bytes.
; Replaces the BCC MCD1968.OBJ (248 B) at its S27CUT-A slot: band -72.
;
; THE OVERSHOOT ANATOMY (realized cand [0x1922,0x1a1a) vs target 176 B):
; the cand module = a 36-B EH descriptor blob + a 212-B function (+36 over
; target): +32 the extra guard test (cmp [bp-28h],0 / je) + its duplicated
; release branch (push.d 0 / push / push / lcall / add sp,6 / movzx / add
; tally), +11 the tally-chase render (push eax/lcall/mov bx,ax/mov es,dx/
; pop eax/add es:[bx],eax vs the target's inline add dword ss:[0010h],eax),
; -11 the dropped re-test tail (mov ax,1/jmp/xor/or/je), +3 the long-form
; jmp/jne (e9 8f 00 vs eb 64; 0f 85 vs 75 05), +1 loop-tail micro-forms.
; The target has NO EH blob for this TU - the cand's is a whole-body
; overshoot artifact; it retires with the cell.
;
; STRUCTURE (one function, the drain loop; @MenuCreateDrain's body):
;   [0x1968,0x1985)  head: DGROUP frame + chkstk(0x26) + InitExcept(ax=
;                    SEG MEIBBLK = the shared MenuEntry block at 0x1338,
;                    bx=armed-entry anchor - st5 park) + jmp into the tail
;   [0x1987,0x19cb)  drain: push.d 0 / RemoveAt(node+5) / null-test /
;                    TallyFree(0, node) / movzx / tally-add (inline)
;   [0x19cb,0x19eb)  the EH-state method call: les/les/lcall es:[bx]
;   [0x19eb,0x1a01)  re-test tail: cmp es:[bx+9],0 / jne / mov ax,1 /
;                    xor / or / je back to 0x1987 (the SHORT loop)
;   [0x1a01,0x1a18)  store 0 to es:[bx+21h] + the inline park + epilogue
;
; FIXUP AUTHORING (7 target records):
;   EMITTED (6): st2 DGROUP (0x1969 `mov ax,DGROUP`); st3 x4: F_CHKSTK@
;     (0x1976 -> seg1:0x4106), ___InitExceptBlocks (0x1981 -> seg55:0x0),
;     @RefArrayRemoveAt$qnvl (0x1995 -> seg5:0xaa1, 4-word call:
;     push.d 0 + node+5), @TallyFree$qususus (0x19ba -> seg55:0x30b,
;     3-word call); st2 the block seg (0x197b -> SEG27:0x1338) rendered
;     `mov ax, SEG MEIBBLK` - the MEI1380T proven idiom, now cross-module:
;     MEI1380T.ASM gained `PUBLIC MEIBBLK` (1 line, the ticket's named
;     extension) and this cell carries `EXTRN MEIBBLK:FAR`. NOT
;     raw-plantable: the cand band sits -0x4a off target here, only the
;     real fixup self-corrects.
;   LITERAL-DEBT (1, G2 ledger): the st5 PTR32 armed-entry anchor
;     (0x197e -> 0x1952, inside MA18B2's blob - the same cross-module
;     anchor class MEI1380T/GA025CT park) - raw FF FF target bytes,
;     record retires with the M3 law at the G2 census.
; PUBLICS: the BCC OBJ's spelling verbatim (@MenuCreateDrain$qn8PoseNode,
;     PUBDEF rel 0x24 = the fn head after the cand's blob; the cell's
;     public sits at rel 0 = the target's own form).
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   ___InitExceptBlocks:FAR
        EXTRN   @RefArrayRemoveAt$qnvl:FAR
        EXTRN   @TallyFree$qususus:FAR
        EXTRN   MEIBBLK:FAR

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @MenuCreateDrain$qn8PoseNode
        ASSUME  cs:SEG27

; ===== [0x1968,0x1a18) @MenuCreateDrain (176 B) =====
@MenuCreateDrain$qn8PoseNode:
        mov     ax, DGROUP             ; 0x1968 b8 +st2@0x1969
        inc     bp                     ; 0x196b
        push    bp                     ; 0x196c
        mov     bp, sp                 ; 0x196d
        push    ds                     ; 0x196f
        mov     ds, ax                 ; 0x1970
        mov     ax, 26h                ; 0x1972 frame 0x26
        call    FAR PTR F_CHKSTK@      ; 0x1975 9a +st3@0x1976
        mov     ax, SEG MEIBBLK        ; 0x197a b8 +st2@0x197b (->0x1338)
        mov     bx, 0FFFFh             ; 0x197d bb ff ff (st5 ->0x1952
                                        ; not emittable; target bytes)
        call    FAR PTR ___InitExceptBlocks ; 0x1980 9a +st3@0x1981
        jmp     MCDTAIL                ; 0x1985 eb 64 (SHORT)
MCDBODY:
        db      66h, 6ah, 00h          ; 0x1987 push.d 0 (66 6a 00)
        mov     ax, word ptr [bp+6]    ; 0x198a
        add     ax, 5                  ; 0x198d
        push    word ptr [bp+8]        ; 0x1990
        push    ax                     ; 0x1993
        call    FAR PTR @RefArrayRemoveAt$qnvl ; 0x1994 9a +st3@0x1995
        add     sp, 8                  ; 0x1999
        mov     word ptr [bp-26h], dx  ; 0x199c
        mov     word ptr [bp-28h], ax  ; 0x199f
        mov     eax, dword ptr [bp-28h] ; 0x19a2 66 8b 46 d8
        mov     dword ptr [bp-6], eax  ; 0x19a6 66 89 46 fa
        cmp     dword ptr [bp-6], 0    ; 0x19aa 66 83 7e fa 00
        je      MCDTAIL                ; 0x19af 74 3a
        push    0                      ; 0x19b1 6a 00
        push    word ptr [bp-4]        ; 0x19b3
        push    word ptr [bp-6]        ; 0x19b6
        call    FAR PTR @TallyFree$qususus ; 0x19b9 9a +st3@0x19ba
        add     sp, 6                  ; 0x19be
        movzx   eax, ax                ; 0x19c1 66 0f b7 c0
        add     dword ptr ss:[0010h], eax ; 0x19c5 66 36 01 06 10 00
        mov     word ptr [bp-18h], 0Eh ; 0x19cb state 0xe
        push    3                      ; 0x19d0 6a 03
        push    word ptr [bp-4]        ; 0x19d2
        push    word ptr [bp-6]        ; 0x19d5
        les     bx, [bp-6]             ; 0x19d8
        les     bx, es:[bx]            ; 0x19db 26 c4 1f
        call    dword ptr es:[bx]      ; 0x19de 26 ff 1f (no rec)
        add     sp, 6                  ; 0x19e1
        mov     word ptr [bp-18h], 6   ; 0x19e4 state 6
        jmp     MCDTAIL                ; 0x19e9 eb 00
MCDTAIL:
        les     bx, [bp+6]             ; 0x19eb
        cmp     dword ptr es:[bx+9], 0 ; 0x19ee 66 26 83 7f 09 00
        jne     MCDX                   ; 0x19f4 75 05 (SHORT)
        mov     ax, 1                  ; 0x19f6
        jmp     MCDY                   ; 0x19f9 eb 02
MCDX:   xor     ax, ax                 ; 0x19fb
MCDY:   or      al, al                 ; 0x19fd 0a c0
        je      MCDBODY                ; 0x19ff 74 86 (SHORT back to 0x1987)
        les     bx, [bp+6]             ; 0x1a01
        mov     word ptr es:[bx+21h], 0 ; 0x1a04 26 c7 47 21 00 00
        mov     ax, word ptr [bp-24h]  ; 0x1a0a
        mov     word ptr ss:[0014h], ax ; 0x1a0d 36 a3 14 00 (inline park)
        lea     sp, [bp-2]             ; 0x1a11
        pop     ds                     ; 0x1a14
        pop     bp                     ; 0x1a15
        dec     bp                     ; 0x1a16
        retf                           ; 0x1a17 cb - the zone ends

SEG27   ENDS
        END
