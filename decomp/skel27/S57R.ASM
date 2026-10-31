; S57R.ASM - seg-57 surgery carrier R (readout 020): BT-cell head
; [0x4ee2,0x4ef6) re-homed into _INIT_ so row 134 (seat 0x4ee4 -> 1:0x5d1c)
; emits at serial [134], AFTER DG4E84T's [132,133] - the iso tail row.
; Bytes verbatim (row + 14 B pad). TASM /ml /t.
        .286
        EXTRN   @Op1_5d1c$qnv:FAR
_INIT_  SEGMENT WORD PUBLIC 'INITDATA'
        DB      001h, 01Eh  ; 0x4ee2 | 0x4ee2
        DD      FAR PTR @Op1_5d1c$qnv    ; 0x4ee4 EMITTED (m16tail) -> (1,0x5d1c)
        DB      000h, 002h, 0C4h, 016h, 000h, 000h, 000h, 001h, 085h, 036h, 000h, 000h, 001h, 020h  ; 0x4ee8
_INIT_  ENDS
DGROUP  GROUP _INIT_
        END
