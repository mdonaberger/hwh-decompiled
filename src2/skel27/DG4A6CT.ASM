; DG4A6CT.ASM - the atexit.c _DATA twin: the explicit-zero slot
; `int __atexitcnt = 0` at its corridor home. [0x4a6c,0x4a6e) = 2 B of
; MAIN16.DLL ord 57, bytes verbatim (029-corridor-fix, org run
; 20261023-2124, 2026-10-23).
;
; WHY (the 029 law, see T48B8AT.ASM): the 21:22 boot wired the vendor
; ATEXIT member in the S1HEAP band for the ord-1 close; its 2-B _DATA
; landed at [0x88,0x8a) (module order, right after C0D._DATA) and the
; corridor slot went EMPTY - EXIT.OBJ landed 2 early (home 0x4a6e) and
; every corridor cell after it shifted -2. This cell re-homes the 2
; explicit zeros; EXIT.OBJ returns to 0x4a6e and the _DATA chain closes
; 0x4eb4 (the G8 close law).
;
; PUBLIC __atexitcnt at offset 0 - EXIT.OBJ (the -zCSEG53C exit.c
; recompile) EXTDEFs __atexitcnt/__atexittbl; unwiring the member
; without these publics would lib-pull CWL's atexit.c back into the
; tail (the pull-root law).
;
; WIRING (spec for lane 002): S27CUT-A.RSP corridor line - insert
; DG4A6CT.OBJ between DG4A32CT.OBJ and EXIT.OBJ; pair with DG4F0ET.OBJ
; (the _BSS twin). Predecessor DG4A32CT ends 0x4a6c (even); WORD segdef,
; no pad. TASM /ml /t. Start EVEN.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        PUBLIC  __atexitcnt
__atexitcnt LABEL WORD
        DB      000h,000h                                       ; 0x4a6c
_DATA   ENDS
DGROUP  GROUP _DATA
        END
