; S57P3.ASM - seg-57 surgery carrier P3 (readout 020): AT-cell row-82 seat
; [0x4ecc,0x4ed0) re-homed into _CVTSEG so row 82 (1:0x3fec) emits at
; serial [82] between P2 and P4. Bytes verbatim. TASM /ml /t.
        .286
        EXTRN   @Op1_3fec$qnv:FAR
_CVTSEG SEGMENT WORD PUBLIC 'DATA'
        DD      FAR PTR @Op1_3fec$qnv    ; 0x4ecc (m16tail) -> (1,0x3fec)
_CVTSEG ENDS
DGROUP  GROUP _CVTSEG
        END
