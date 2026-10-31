; XSUBAL27.ASM - the SUBALLOC.OBJ DGROUP-side twin (Q5 tranche A,
; ticket 002-m16-q5-vacate, org run 20261027-1100). The
; SUBALLOC SEG53C side retires: every SEG53C public measured
; zero live demand (readout 002-m16-q5-vacate D2, re-run
; 20261027 pre-edit, rc in 003-m16-q5-wiring). The DGROUP
; sides below are the vendor's byte-for-byte (LEDATA-verbatim,
; fixup sites are linker-supplied); the RSP slot is kept, so
; the ord-57 DGROUP image and every later instance stay put.
; The EXTDEF set is the vendor's, kept verbatim per D3
; (demand-surface parity). _BSS stays un-initialized (no
; LEDATA), exactly like the vendor. TASM /ml /t.
        .286
_BSS	SEGMENT WORD PUBLIC 'BSS'
_SubAllocClientData	DB      6 DUP (?)
_BSS	ENDS
DGROUP	GROUP _BSS
        PUBLIC  _SubAllocClientData
        END
