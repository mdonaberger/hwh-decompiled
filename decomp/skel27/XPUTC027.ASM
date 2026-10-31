; XPUTC027.ASM - the PUTC.OBJ DGROUP-side twin (Q5 tranche A,
; ticket 002-m16-q5-vacate, org run 20261027-1100). The
; PUTC SEG53C side retires: every SEG53C public measured
; zero live demand (readout 002-m16-q5-vacate D2, re-run
; 20261027 pre-edit, rc in 003-m16-q5-wiring). The DGROUP
; sides below are the vendor's byte-for-byte (LEDATA-verbatim,
; fixup sites are linker-supplied); the RSP slot is kept, so
; the ord-57 DGROUP image and every later instance stay put.
; The EXTDEF set is the vendor's, kept verbatim per D3
; (demand-surface parity). _BSS stays un-initialized (no
; LEDATA), exactly like the vendor. TASM /ml /t.
        .286
        EXTRN   __streams:FAR
; 100-mintaudit: EXTRN _fflush/___write/_lseek/__rtl_write/_memcpy
; DELETED - all unreferenced; the RTL 8.0 CWL pull they triggered
; post-carrier-vacate grew seg-1 +3,683 (boot-19b regression). The
; carriers had masked these names in-link until 092 retired them.
        EXTRN   __openfd:FAR
_DATA	SEGMENT WORD PUBLIC 'DATA'
        DB      00Dh
_DATA	ENDS
_BSS	SEGMENT WORD PUBLIC 'BSS'
        DB      1 DUP (?)
_BSS	ENDS
DGROUP	GROUP _DATA, _BSS
        END
