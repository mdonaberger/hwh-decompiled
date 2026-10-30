; S57P2.ASM - seg-57 surgery carrier P2 (readout 020): BT-cell run
; [0x4ef6,0x4efc) re-homed from DG4EB8BT's _INIT_ tail into _INITEND_ so
; row 81 (seat 0x4ef6 -> 1:0x3843) emits at serial [81]. Bytes verbatim.
; TASM /ml /t.
        .286
        EXTRN   @Op1_3843$qnv:FAR
_INITEND_ SEGMENT WORD PUBLIC 'INITDATA'
        DD      FAR PTR @Op1_3843$qnv    ; 0x4ef6 (m16tail) -> (1,0x3843)
        DB      001h, 014h  ; 0x4efa | 0x4efa
_INITEND_ ENDS
DGROUP  GROUP _INITEND_
        END
