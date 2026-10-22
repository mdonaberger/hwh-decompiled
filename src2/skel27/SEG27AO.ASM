; SEG27AO.ASM - the ordinal-trim segment (SEG26C), isolated in its own
; OBJ so the +/-1 leading-stub lever is a one-line RSP edit:
;   S27-A.RSP keeps both SEG27A.OBJ + SEG27AO.OBJ (pre-band = 2 segs)
;   S27-B.RSP drops SEG27AO.OBJ            (pre-band = 3 segs)
; BAND-SPAN 2026-10-21: the SEG26C stub BYTE retires - EC1354 lands as
; the real ord-26 module (census gid 0x10c8, slice [0x1354,0x1790)).
; The empty SEGDEF keeps the physical (merge anchor, ord 26); the +8
; fill rides SEG26PAD.OBJ linked after EC1354.OBJ.
        .286

SEG26C  SEGMENT WORD PUBLIC 'CODE'
SEG26C  ENDS

        END
