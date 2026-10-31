; S57Q1.ASM - seg-57 surgery carrier Q1 (Surg57B16, readout 020): the
; AT-cell row-87 seat [0x4ed0,0x4ed6) re-homed from DG4EB8AT's _INIT_ into
; _CVTSEG so row 87 (seat 0x4ed2 -> 1:0x4a40) emits at serial [87].
; Bytes verbatim vs iso; DD seat links to ff ff 00 00 = iso. TASM /ml /t.
        .286
        EXTRN   @Op1_4a40$qnv:FAR
_CVTSEG SEGMENT WORD PUBLIC 'DATA'
        DB      001h, 009h  ; 0x4ed0 | 0x4ed0
        DD      FAR PTR @Op1_4a40$qnv    ; 0x4ed2 (m16tail) -> (1,0x4a40)
_CVTSEG ENDS
DGROUP  GROUP _CVTSEG
        END
