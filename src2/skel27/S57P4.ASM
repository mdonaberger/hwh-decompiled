; S57P4.ASM - seg-57 surgery carrier P4 (readout 020): BT-cell row-83 seat
; [0x4efc,0x4f00) re-homed into _INITEND_ so row 83 (1:0x4000) emits at
; serial [83] closing the [79..83] interleave block. Bytes verbatim.
; TASM /ml /t.
        .286
        EXTRN   @Op1_4000$qnv:FAR
_INITEND_ SEGMENT WORD PUBLIC 'INITDATA'
        DD      FAR PTR @Op1_4000$qnv    ; 0x4efc (m16tail) -> (1,0x4000)
_INITEND_ ENDS
DGROUP  GROUP _INITEND_
        END
