; DG4EB8BT.ASM - DGROUP G8 SE-split cell B: the _INIT_-class SE-table tail
; (entries 8..12 of the 14-entry init table, spec block 37).
; [0x4ee2,0x4f00) = 30 B of MAIN16.DLL ord 57, bytes verbatim.
; Links AFTER SETARGV0.OBJ: merged _INIT_ = [DG4EB8AT 36][SETARGV0 6][this
; 30 B] = 72 B [0x4eb8,0x4f00); the EXITDATA block follows at [0x4f00).
; RETIREMENT: retires when the full TU set's _INIT_ lands (rtl-3 sec.4).
; Start EVEN. TASM /ml /t.
        .286
        EXTRN   @Op1_3843$qnv:FAR
        EXTRN   @Op1_4000$qnv:FAR
        EXTRN   @Op1_5d1c$qnv:FAR
_INIT_  SEGMENT WORD PUBLIC 'INITDATA'
        DB      001h, 01Eh  ; 0x4ee2 | 0x4ee2
        DD      FAR PTR @Op1_5d1c$qnv    ; 0x4ee4 EMITTED (m16tail) -> (1,0x5d1c)
        DB      000h, 002h, 0C4h, 016h, 000h, 000h  ; 0x4ee8
        DB      000h, 001h, 085h, 036h, 000h, 000h, 001h, 020h  ; 0x4eee | 0x4eee
        DD      FAR PTR @Op1_3843$qnv    ; 0x4ef6 EMITTED (m16tail) -> (1,0x3843)
        DB      001h, 014h  ; 0x4efa | 0x4efa
        DD      FAR PTR @Op1_4000$qnv    ; 0x4efc EMITTED (m16tail) -> (1,0x4000)
_INIT_  ENDS
DGROUP  GROUP _INIT_
        END
