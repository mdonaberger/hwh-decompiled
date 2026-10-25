; DG487AT.ASM - DGROUP rtl8-corridor seam carrier: the 6 B between
; PERROR.OBJ's _DATA end (0x487A) and WCFNCPTR's corridor (0x4880).
; (ticket 002-r1-task-corridor-segdef, org run 20261022-2100, 2026-10-22).
; The r1 boot proved perror.c emits 720 B of _DATA (the vendor cwl.lib
; perror.c also declares 720) while the corridor law's span [0x45aa,0x4880)
; is 726 B: the target's [0x487a,0x4880) = 0d 00 00 00 00 00 (the "\r"
; tail + zero pad) is content NO member TU emits. The plan therefore
; mis-attributed the 6 B to PERROR - measured twice: corridor_gate plan
; "chain ends 0x5190, delta -6" and cand DGROUP tail = target tail shifted
; exactly -6 from 0x487a on. Same law as DG4462T (the 4-B seam).
; Gate: obj_gate --asm DG487AT.ASM=0x487a-0x4880 (ordinal 57, _DATA).
;
; RETIREMENT DISPOSITION (the DG3D28T law): retires when a member TU
; whose _DATA covers [0x487a,0x4880) lands (none of the nine rtl8
; members does; expected to ride until the perror-home TU set is
; re-derived from the target's own RTL build).
;
; Start EVEN (0x487a). TASM /ml /t. Wire in S27CUT-A.RSP between
; PERROR.OBJ and WCFNCPTR.OBJ (CEO-owned one-line insert; the r1 lane
; list ends at the BAT cells - see readout/doc addendum).
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      00Dh,000h,000h,000h,000h,000h                   ; 0x487a
_DATA   ENDS
DGROUP  GROUP _DATA
        END
