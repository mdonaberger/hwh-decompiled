; DG4462T.ASM - DGROUP rtl8-corridor seam carrier: the 4 B between the
; FILES2 openfd array end (0x4462) and IOERROR's __doserrno (0x4466).
; (ticket 002-task-rtl8-corridors, org run 20261022-2100, 2026-10-22).
; With _NFILE_=50 the FILES.OBJ _streams array is 1,000 B [0x4014,0x43fc)
; and FILES2.OBJ emits 102 B [0x43fc,0x4462) - both absorbed the wide
; rtl-3 fillers DG41A4T/DG4426T (the doc sec.4 retirement law), leaving
; only this 4-B seam before ioerror's corridor: bytes 00 40 ff ff.
; Gate: corridor_gate.py gate (or obj_gate --asm DG4462T.ASM=0x4462-0x4466).
;
; RETIREMENT DISPOSITION (the DG3D28T law): retires when a member TU whose
; _DATA covers [0x4462,0x4466) lands (none of the nine rtl8 members does;
; expected to ride until the ioerror-home TU set is re-derived from the
; target's own RTL build).
;
; Start EVEN (0x4462). TASM /ml /t. Wired in S27CUT-A.RSP between
; FILES2.OBJ and IOERROR.OBJ (both links' DGROUP order = target order).
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      000h,040h,0FFh,0FFh                            ; 0x4462
_DATA   ENDS
DGROUP  GROUP _DATA
        END
