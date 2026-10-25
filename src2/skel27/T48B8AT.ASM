; T48B8AT.ASM - the CWL atexit.c CODE twin: the _TEXT band slot that the
; ATEXIT member owned in the target. [0x48b8,0x48ea) = 50 B of MAIN16.DLL
; ord 1, bytes verbatim (029-corridor-fix, org run 20261023-2124, 2026-10-23).
;
; WHY A CELL AND NOT THE MEMBER (the 029 law, measured): the vendor member
; carries THREE segments (_TEXT 50 B code + _DATA 2 B `__atexitcnt = 0` +
; _BSS 128 B `__atexittbl`), and TLINK lands ALL of a module's group data
; at the module's RSP position. The target needs the CODE in the S1HEAP
; band ([0x48b8,0x48ea), between S1HEAPD and S1HEAPE) but the 2-B _DATA at
; the corridor home [0x4a6c,0x4a6e) (between DG4A32CT and EXIT._DATA) -
; one module cannot sit in both places, and the 21:22 boot proved it: the
; band-wired member dropped its explicit zeros at [0x88,0x8a) (right after
; C0D._DATA), pushing WORD-aligned DG088T from 0x88 to 0x8a (+2 DGROUP
; shift, corridor OPEN) while EXIT.OBJ landed 2 early at the corridor
; (the mirror hole). Composition law: code from THIS cell, the 2-B
; explicit-zero slot from DG4A6CT, the _BSS twin from DG4F0ET.
;
; NO FIXUPS (the L9 law, image parity outranks record parity): the five
; DGROUP-relative data fixups the member carried (cmp/lea against
; __atexitcnt @0x4a6c / __atexittbl @0x50c6, sites 0x48c0/0x48cc/0x48d9/
; 0x48dd/0x48e1) are emitted VERBATIM at their target-resolved values, so
; the image is exact by construction and no EXTDEF demand is created.
; Record-layer debt: ord-1 loses 5 internal OFFSET records vs the target
; (the standing fixpar class; the member's own render also wrote WRONG
; values at these sites in the 21:22 boot - 0x0088/0x4f0e - so the cell
; is strictly closer than the member wiring it replaces).
;
; PUBLIC _atexit preserved at offset 0 (the member's PUBDEF form); no
; module in the 209-module link demands it - kept for the symbol layer.
; The target's __atexittbl home is 0x50c6 (BSS+186, witnessed by the
; target operand at 0x48dd) - see the DG4F0ET header for the BSS-order
; ledger note.
;
; WIRING (spec for lane 002): S27CUT-A.RSP band line - ATEXIT.OBJ OUT,
; T48B8AT.OBJ IN at the same slot: `... MOVEDATA S1HEAPD T48B8AT S1HEAPE ...`.
; TASM /ml /t. Predecessor S1HEAPD ends 0x48b8 (even); WORD segdef, no pad.
        .286
_TEXT   SEGMENT WORD PUBLIC 'CODE'
        PUBLIC  _atexit
_atexit LABEL   BYTE
        DB      045h,055h,08Bh,0ECh,056h,057h,083h,03Eh        ; 0x48b8
        DB      06Ch,04Ah,020h,075h,005h,0B8h,001h,000h        ; 0x48c0
        DB      0EBh,01Bh,08Bh,01Eh,06Ch,04Ah,0C1h,0E3h        ; 0x48c8
        DB      002h,08Bh,056h,008h,08Bh,046h,006h,089h        ; 0x48d0
        DB      097h,0C8h,050h,089h,087h,0C6h,050h,0FFh        ; 0x48d8
        DB      006h,06Ch,04Ah,033h,0C0h,05Fh,05Eh,05Dh        ; 0x48e0
        DB      04Dh,0CBh                                       ; 0x48e8
_TEXT   ENDS
        END
