; S57Q5.ASM - seg-57 surgery carrier Q5 (readout 020): DG4F06XT's _EXIT_
; 6 B [0x4f06,0x4f0c) re-homed so row 91 (seat 0x4f08 -> 1:0x4bc0) emits
; at serial [91], closing the [79..91] interleave zone. Bytes verbatim
; vs iso. Retires DG4F06XT. TASM /ml /t.
        .286
        EXTRN   @Op1_4bc0$qnv:FAR
_EXIT_  SEGMENT WORD PUBLIC 'EXITDATA'
        DB      001h, 009h  ; 0x4f06 | 0x4f06
        DD      FAR PTR @Op1_4bc0$qnv    ; 0x4f08 (m16tail) -> (1,0x4bc0)
_EXIT_  ENDS
DGROUP  GROUP _EXIT_
        END
