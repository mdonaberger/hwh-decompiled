; S57Q2.ASM - seg-57 surgery carrier Q2 (readout 020): XSAV027's _EXIT_
; lead [0x4f00,0x4f06) re-homed so row 88 (seat 0x4f02 -> 1:0x4a7b) emits
; at serial [88]. Bytes verbatim vs iso. TASM /ml /t.
        .286
        EXTRN   @Op1_4a7b$qnv:FAR
_EXIT_  SEGMENT WORD PUBLIC 'EXITDATA'
        DB      001h, 002h  ; 0x4f00 | 0x4f00
        DD      FAR PTR @Op1_4a7b$qnv    ; 0x4f02 (o53resid) -> (1,0x4a7b)
_EXIT_  ENDS
DGROUP  GROUP _EXIT_
        END
