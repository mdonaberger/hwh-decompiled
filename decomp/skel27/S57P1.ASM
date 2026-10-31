; S57P1.ASM - seg-57 surgery carrier P1 (Surg57B16, readout 020): the AT-cell
; head [0x4eb8,0x4ecc) re-homed from DG4EB8AT's _INIT_ lead into _CVTSEG so
; rows 79/80 (seats 0x4ec6/0x4ec0, DESC per iso table order) emit at serial
; [79,80]. Bytes verbatim vs iso; DD seats link to ff ff 00 00 = iso.
; Fixup stream is TASM-ascending (0x4ec0 then 0x4ec6); order57_stamp.py
; restamps the 2-row desc block (order57_sites.json). Retires DG4EB8AT.
; Start EVEN. TASM /ml /t.
        .286
        EXTRN   @Op1_376c$qnv:FAR
        EXTRN   @Op1_37ea$qnv:FAR
_CVTSEG SEGMENT WORD PUBLIC 'DATA'
        DB      000h, 001h, 09Eh, 036h, 000h, 000h, 001h, 000h  ; 0x4eb8 | 0x4eb8
        DD      FAR PTR @Op1_376c$qnv    ; 0x4ec0 (m16tail) -> (1,0x376c)
        DB      001h, 020h  ; 0x4ec4 | 0x4ec4
        DD      FAR PTR @Op1_37ea$qnv    ; 0x4ec6 (m16tail) -> (1,0x37ea)
        DB      001h, 014h  ; 0x4eca
_CVTSEG ENDS
DGROUP  GROUP _CVTSEG
        END
