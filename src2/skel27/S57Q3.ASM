; S57Q3.ASM - seg-57 surgery carrier Q3 (readout 020): the AT-cell row-89
; seat [0x4ed6,0x4edc) re-homed into _CVTSEG so row 89 (seat 0x4ed8 ->
; 1:0x4a9a) emits at serial [89]. Bytes verbatim vs iso. TASM /ml /t.
        .286
        EXTRN   @Op1_4a9a$qnv:FAR
_CVTSEG SEGMENT WORD PUBLIC 'DATA'
        DB      001h, 008h  ; 0x4ed6 | 0x4ed6
        DD      FAR PTR @Op1_4a9a$qnv    ; 0x4ed8 (m16tail) -> (1,0x4a9a)
_CVTSEG ENDS
DGROUP  GROUP _CVTSEG
        END
