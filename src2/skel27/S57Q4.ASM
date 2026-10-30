; S57Q4.ASM - seg-57 surgery carrier Q4 (readout 020): XSAV027's _INIT_
; 6 B [0x4edc,0x4ee2) re-homed so row 90 (seat 0x4ede -> 1:0x4ae8) emits
; at serial [90], opening the new _INIT_ span ahead of S57R. Bytes
; verbatim vs iso. TASM /ml /t.
        .286
        EXTRN   @Op1_4ae8$qnv:FAR
_INIT_  SEGMENT WORD PUBLIC 'INITDATA'
        DB      001h, 009h  ; 0x4edc | 0x4edc
        DD      FAR PTR @Op1_4ae8$qnv    ; 0x4ede (o53resid) -> (1,0x4ae8)
_INIT_  ENDS
DGROUP  GROUP _INIT_
        END
