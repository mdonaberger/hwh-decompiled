; DG487CT.ASM - DGROUP G8-r1 re-cut of DG487AT: the 4-B continuation of the
; [0x487a,0x4880) seam after putc.c's `static char cr = '\r';` claims its
; head (spec block 25 tail; the 6-B seam's r1 identity now measured).
; [0x487c,0x4880) = 4 B of MAIN16.DLL ord 57, bytes verbatim.
; LAW (measured, this ticket): the seam's `0d 00` head = the pulled CWL
; putc.c member's 1-B _DATA (`cr` = 0x0D) + the TLINK odd-WORD pad - the
; unique `0d 00` pair in the whole corridor region. PUTC.OBJ (the kit
; recompile, the minimal-member law) links at [0x487a] and this cell
; carries the remaining 4 B.
; RETIREMENT: retires when the stdio TU set that owns the seam bytes
; compiles; DG487AT retires from the LINK at G8-r1 (stays compiled for
; OBJ-truth, the DG41A4T law).
; Start EVEN. TASM /ml /t.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      000h,000h,000h,000h                                     ; 0x487c
_DATA   ENDS
DGROUP  GROUP _DATA
        END
