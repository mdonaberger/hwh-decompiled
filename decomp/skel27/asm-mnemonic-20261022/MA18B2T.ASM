; MA18B2T.ASM - the overshoot-shave cell 2 (g1-shaves 2026-10-22, ticket
; 003): MA18B2's whole zone, [0x18b2,0x1968) = 182 B of MAIN16.DLL seg 27
; (gid 0x10d0), authored as period TASM from the target bytes.
; Replaces the BCC MA18B2.OBJ (187 B) at its S27CUT-A slot: band -5 and
; the seam parity pad after it dies (187 odd -> 182 even), band -6 total.
;
; THE +5 ANATOMY (cand fn 151 B vs target 146 B) - the EH-block head
; placement + body restructure row:
;   Placement: the target puts the 36-B EH descriptor blob AFTER the
;     function ([0x1944,0x1968)); the BCC cand puts it BEFORE (rel 0,
;     fn at rel 0x24). No source form moves it - compiler layout side.
;   Body (+5): the tally decrement renders as the chase
;     (lcall @__RefDestructorCount/mov bx,ax/mov es,dx/dec es:[bx] = 13 B
;     vs the target's inline sub dword ss:[0010h],4 = 8 B) - the same
;     -Vs-pair class MAA17C7 (+25) and GD0E90 (+2) carry; plus pop-cx
;     (-2) and the ss-drop (-1) ladder classes and the eb-00 degenerate
;     jump drop (-2). None source-shape-closeable (session-13 ruling).
;
; STRUCTURE (one function + the trailing descriptor block; @MenuAppend):
;   [0x18b2,0x18cf)  head: DGROUP frame + chkstk(0x2a) + InitExcept(ax=
;                    SEG MEIBBLK, bx=anchor - st5 park)
;   [0x18cf,0x1908)  alloc (bnew 0x10) + append + inline tally sub
;   [0x1908,0x1944)  tail: copy-through-[bp-2c] + ctor(node+5) + park
;   [0x1944,0x1968)  THE EH BLOB (36 B, target placement - AFTER the fn):
;                    TD cell (-> seg4:0x294a, deferred verbatim) + the
;                    descriptor words + the st5 SELF chain (-> blob head)
;
; FIXUP AUTHORING (10 target records):
;   EMITTED (7): st2 DGROUP (0x18b3); st2 the block seg (0x18c5
;     `mov ax, SEG MEIBBLK`, the cross-module PUBLIC/EXTRN pair with
;     MEI1380T); st3 x5: F_CHKSTK@ (0x18c0 -> seg1:0x4106),
;     ___InitExceptBlocks (0x18cb -> seg55:0x0), @MenuEntry@0$bnew$qui
;     (0x18d2 -> seg1:0x402a, the alloc - the target co-folds it with
;     FarAlloc's address), @RefArrayAppend$qusususus (0x18f5 ->
;     seg34:0xfa8, 4-word call), @MenuEntry@0$bctr$qnv (0x192f ->
;     seg5:0x95b, 4-word ctor on the [bp-2c] temp + node+5).
;   LITERAL-DEBT (3, G2 ledger): the st5 PTR32 armed-entry anchor
;     (0x18c8 -> 0x189c, inside MAA17C7's zone - cross-module st5, the
;     park law); the blob's st3 TD cell (0x1944 -> seg4:0x294a =
;     @$xt$9MenuEntry - verbatim FF FF 00 00, converts to `DD FAR PTR
;     @$xt$9MenuEntry` at the full-link cutover, the MEI1380T TD law);
;     the blob's st5 SELF chain (0x1966 -> 0x1944, the overlap artifact:
;     the record's 4-B span runs into this zone's last ff ff AND the
;     next zone's first opcode - union-masked).
; PUBLICS: the BCC OBJ's spelling verbatim (@MenuAppend$qn8PoseNodenv;
;     cand PUBDEF rel 0x24, the cell's public at rel 0 = target form).
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   ___InitExceptBlocks:FAR
        EXTRN   @MenuEntry@0$bnew$qui:FAR
        EXTRN   @RefArrayAppend$qusususus:FAR
        EXTRN   @MenuEntry@0$bctr$qnv:FAR
        EXTRN   MEIBBLK:FAR

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @MenuAppend$qn8PoseNodenv
        ASSUME  cs:SEG27

; ===== [0x18b2,0x1944) @MenuAppend (146 B) =====
@MenuAppend$qn8PoseNodenv:
        mov     ax, DGROUP             ; 0x18b2 b8 +st2@0x18b3
        inc     bp                     ; 0x18b5
        push    bp                     ; 0x18b6
        mov     bp, sp                 ; 0x18b7
        push    ds                     ; 0x18b9
        mov     ds, ax                 ; 0x18ba
        mov     ax, 2Ah                ; 0x18bc frame 0x2a
        call    FAR PTR F_CHKSTK@      ; 0x18bf 9a +st3@0x18c0
        mov     ax, SEG MEIBBLK        ; 0x18c4 b8 +st2@0x18c5 (->0x1338)
        mov     bx, 0FFFFh             ; 0x18c7 bb ff ff (st5 ->0x189c
                                        ; not emittable; target bytes)
        call    FAR PTR ___InitExceptBlocks ; 0x18ca 9a +st3@0x18cb
        push    10h                    ; 0x18cf 6a 10 (alloc 0x10)
        call    FAR PTR @MenuEntry@0$bnew$qui ; 0x18d1 9a +st3@0x18d2
        add     sp, 2                  ; 0x18d6 (NOT pop cx)
        mov     word ptr [bp-4], dx    ; 0x18d9
        mov     word ptr [bp-6], ax    ; 0x18dc
        or      ax, dx                 ; 0x18df 0b c2
        je      MABTAIL                ; 0x18e1 74 27
        mov     word ptr [bp-18h], 0Eh ; 0x18e3 state 0xe
        push    word ptr [bp+0Ch]      ; 0x18e8 arg2.hi
        push    word ptr [bp+0Ah]      ; 0x18eb arg2.lo
        push    word ptr [bp-4]        ; 0x18ee obj.hi
        push    word ptr [bp-6]        ; 0x18f1 obj.lo
        call    FAR PTR @RefArrayAppend$qusususus ; 0x18f4 9a +st3@0x18f5
        add     sp, 8                  ; 0x18f9
        sub     dword ptr ss:[0010h], 4 ; 0x18fc 66 36 83 2e 10 00 04
                                        ; (inline tally, ss-kept)
        mov     word ptr [bp-18h], 6   ; 0x1903 state 6
        jmp     MABTAIL                ; 0x1908 eb 00
MABTAIL:
        mov     dx, word ptr [bp-4]    ; 0x190a
        mov     ax, word ptr [bp-6]    ; 0x190d
        mov     word ptr [bp-26h], dx  ; 0x1910
        mov     word ptr [bp-28h], ax  ; 0x1913
        mov     eax, dword ptr [bp-28h] ; 0x1916 66 8b 46 d8 (the copy
                                        ; through the [bp-2c] temp pair
                                        ; - the cand elides it)
        mov     dword ptr [bp-2Ch], eax ; 0x191a 66 89 46 d4
        push    word ptr [bp-2Ah]      ; 0x191e
        push    word ptr [bp-2Ch]      ; 0x1921
        mov     ax, word ptr [bp+6]    ; 0x1924
        add     ax, 5                  ; 0x1927
        push    word ptr [bp+8]        ; 0x192a
        push    ax                     ; 0x192d
        call    FAR PTR @MenuEntry@0$bctr$qnv ; 0x192e 9a +st3@0x192f
        add     sp, 8                  ; 0x1933
        mov     ax, word ptr [bp-24h]  ; 0x1936
        mov     word ptr ss:[0014h], ax ; 0x1939 36 a3 14 00 (inline park)
        lea     sp, [bp-2]             ; 0x193d
        pop     ds                     ; 0x1940
        pop     bp                     ; 0x1941
        dec     bp                     ; 0x1942
        retf                           ; 0x1943 cb

; ===== [0x1944,0x1968) the EH descriptor block (36 B, AFTER the fn) ====
        DB 0FFh,0FFh,000h,000h         ; 0x1944 TD -> seg4:0x294a
                                        ; (@$xt$9MenuEntry, deferred;
                                        ; st3 literal-debt, G2)
        DB 08Fh,040h                   ; 0x1948 flags word
        DB 0FAh,0FFh                   ; 0x194a -6
        DB 10 dup(000h)                ; 0x194c
        DB 0DCh,0FFh                   ; 0x1956 -36
        DB 000h,000h                   ; 0x1958
        DB 005h,000h                   ; 0x195a
        DB 000h,000h                   ; 0x195c
        DB 0FFh,0FFh                   ; 0x195e
        DB 006h,000h                   ; 0x1960
        DB 005h,000h                   ; 0x1962
        DB 000h,000h                   ; 0x1964
        DB 0FFh,0FFh                   ; 0x1966 st5 SELF -> 0x1944 (the
                                        ; overlap artifact: the record's
                                        ; 4-B span runs into MCD1968T's
                                        ; first opcode - union-masked)

SEG27   ENDS
        END
