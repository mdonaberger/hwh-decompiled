; DG4F06XT.ASM - DGROUP G8 SE-split cell X: the EXITDATA-class second exit
; entry (the 14th SE entry, spec block 37).
; [0x4f06,0x4f0c) = 6 B of MAIN16.DLL ord 57, bytes verbatim.
; Links AFTER SETARGV0.OBJ: merged _EXIT_ = [SETARGV0's far-02 entry at
; [0x4f00,0x4f06)][this far-09 entry] = 12 B [0x4f00,0x4f0c).
; RETIREMENT: retires when the full TU set's _EXIT_ lands (rtl-3 sec.4).
; Start EVEN. TASM /ml /t.
        .286
        EXTRN   @Op1_4bc0$qnv:FAR
_EXIT_  SEGMENT WORD PUBLIC 'EXITDATA'
        DB      001h, 009h  ; 0x4f06 | 0x4f06
        DD      FAR PTR @Op1_4bc0$qnv    ; 0x4f08 EMITTED (m16tail) -> (1,0x4bc0)
_EXIT_  ENDS
DGROUP  GROUP _EXIT_
        END
