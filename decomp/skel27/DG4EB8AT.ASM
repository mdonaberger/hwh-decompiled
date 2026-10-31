; DG4EB8AT.ASM - DGROUP G8 SE-split cell A: the _INIT_-class SE-table head
; (6 entries of the 14-entry init table, spec block 37).
; [0x4eb8,0x4edc) = 36 B of MAIN16.DLL ord 57, bytes verbatim.
; Law: the SE zone [0x4eb8,0x4f0c) = the INITDATA+EXITDATA class blocks;
; DGROUP class order is INITDATA then EXITDATA, and contributions merge in
; RSP order. This cell links BEFORE SETARGV0.OBJ so the merged _INIT_
; segment reads [this 36 B][SETARGV0's far-09 entry][DG4EB8BT's 30 B].
; RETIREMENT: retires when the full TU set's _INIT_ lands (rtl-3 sec.4
; law); it is a period carrier, never permanent app data.
; Start EVEN. TASM /ml /t.
        .286
        EXTRN   @Op1_376c$qnv:FAR
        EXTRN   @Op1_37ea$qnv:FAR
        EXTRN   @Op1_3fec$qnv:FAR
        EXTRN   @Op1_4a40$qnv:FAR
        EXTRN   @Op1_4a9a$qnv:FAR
_INIT_  SEGMENT WORD PUBLIC 'INITDATA'
        DB      000h, 001h, 09Eh, 036h, 000h, 000h, 001h, 000h  ; 0x4eb8 | 0x4eb8
        DD      FAR PTR @Op1_376c$qnv    ; 0x4ec0 EMITTED (m16tail) -> (1,0x376c)
        DB      001h, 020h  ; 0x4ec4 | 0x4ec4
        DD      FAR PTR @Op1_37ea$qnv    ; 0x4ec6 EMITTED (m16tail) -> (1,0x37ea)
        DB      001h, 014h  ; 0x4eca
        DD      FAR PTR @Op1_3fec$qnv    ; 0x4ecc EMITTED (m16tail) -> (1,0x3fec)
        DB      001h, 009h  ; 0x4ed0 | 0x4ed0
        DD      FAR PTR @Op1_4a40$qnv    ; 0x4ed2 EMITTED (m16tail) -> (1,0x4a40)
        DB      001h, 008h  ; 0x4ed6
        DD      FAR PTR @Op1_4a9a$qnv    ; 0x4ed8 EMITTED (m16tail) -> (1,0x4a9a)
_INIT_  ENDS
DGROUP  GROUP _INIT_
        END
