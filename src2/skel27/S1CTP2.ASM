; S1CTP2.ASM - MAIN16.DLL ord-1 pad byte [0x35bd,0x35be) (1 B of 24,581;
; seg-1 spine manifest lane 8, ticket 004-s1-ctype-heap, org run
; 20261023-1236). The target's single 00 pad between LONGTOA.OBJ (ends
; 0x35bd: __scantol = 469 B, last byte c3) and
; ATOL.OBJ (starts 0x35be). The lib members are byte-gated EXACT but
; carry no inter-member pad; this cell DECLARES the byte so the chain
; parity does not depend on a linker alignment guess (no hand-planted
; TLINK bytes: a declared DB cell, same class as any content byte).
; SEGDEF BYTE (odd start; the TLINK pad law).
;
; Gate: obj_gate ASM-mode GATED 0 vs iso_extract/MAIN16.DLL ord-1
; [0x35bd,0x35be).  Compile: TASM /ml /t (S27CUT.BAT lane line).
; WIRING (CEO applies): directly between SCANTOL.OBJ and ATOL.OBJ in
; the RSP; OMIT if the final boot proves the linker pads this seam
; itself (pad_check decides).

        .286

_TEXT   SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT
        DB 000h                                 ; 0x35bd the pad byte
_TEXT   ENDS
        END
