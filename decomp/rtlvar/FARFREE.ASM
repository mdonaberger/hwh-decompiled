; FARFREE.ASM - seg-1 in-band farfree wrapper (free-wiring ticket §3,
; recovery window 2026-10-20/21). Base = BCRTL 6.5 MEMORY/WIN16
; FARHEAP.CPP's farfree, hand-rendered as TASM.
;
; WHY ASM: the in-band free entry is the ODD target offset 0x45f7 (the
; free-farcalls' measured operand). TLINK 7.1 aligns every _TEXT
; contribution per its OWN SEGDEF (the alignment law) - BCC emits WORD,
; so the .CPP render (29B, byte-perfect) placed at 0x45f8 (+1) and
; shifted FHEAP +2 and the whole back half (the 83.9% regression boot).
; The target's own module was BYTE-aligned - a TASM-class OBJ. A
; hand-declared BYTE 'CODE' segment places at the odd 0x45f7 exactly.
;
; Bytes = the 6.5 farfree verbatim (29B gate, HARD): CWL-identical with
; the two campaign-std rewrites - the rel16 farcall into FHEAP's
; __farfreef (link-time `90 0e e8 rel16` from the `9a`-site rewrite...
; emitted here directly as push cs + near call) and the DGROUP
; _WinAllocFlag displacement. _farfree public = the free entry 0x45f7
; every free-farcall resolves to (closes the DEL -2).
;
; Renamed from FARHEAPFB for the DOS 8.3 wall (BCC/TASM in the box
; cannot open >8.3 names).

        .MODEL  LARGE
        EXTRN   __WinAllocFlag:WORD   ; the C public: Borland mangles
                                         ; _WinAllocFlag -> __WinAllocFlag
                                         ; (TASM does NOT auto-prepend - the
                                         ; bare name linked UNDEFINED and
                                         ; wrote displacement 0000)
        EXTRN   __farfreef:PROC
        PUBLIC  _free          ; DEL's call binds _free - the
                               ; target's own _free = 0x45f7 (heap.c
                               ; free == farfree bytes); NOT _farfree

_TEXT   SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT, ds:DGROUP

_free:
        db      045h,055h,08bh,0ech     ; inc bp; push bp; mov bp,sp
        db      056h,057h               ; push si; push di
        db      0ffh,036h               ; push [_WinAllocFlag]
        dw      __WinAllocFlag          ;   disp16 + offset fixup (-> DGROUP:0x0045)
        db      0ffh,076h,008h          ; push [bp+8]  (block seg)
        db      0ffh,076h,006h          ; push [bp+6]  (block off)
        db      090h                    ; nop
        db      00eh                    ; push cs
        call    near ptr __farfreef     ; e8 rel16 -> FHEAP __farfreef
        db      083h,0c4h,006h          ; add sp,6
        db      05fh,05eh,05dh,04dh,0cbh ; pop di; pop si; pop bp; dec bp; retf

_TEXT   ENDS
        END
