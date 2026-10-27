; XIOERR27.ASM - the IOERROR.OBJ DGROUP-side twin (Q5 tranche A,
; ticket 002-m16-q5-vacate, org run 20261027-1100). The
; IOERROR SEG53C side retires: every SEG53C public measured
; zero live demand (readout 002-m16-q5-vacate D2, re-run
; 20261027 pre-edit, rc in 003-m16-q5-wiring). The DGROUP
; sides below are the vendor's byte-for-byte (LEDATA-verbatim,
; fixup sites are linker-supplied); the RSP slot is kept, so
; the ord-57 DGROUP image and every later instance stay put.
; The EXTDEF set is the vendor's, kept verbatim per D3
; (demand-surface parity). _BSS stays un-initialized (no
; LEDATA), exactly like the vendor. TASM /ml /t.
        .286
        EXTRN   _errno:FAR
        EXTRN   __sys_nerr:FAR
_DATA	SEGMENT WORD PUBLIC 'DATA'
__doserrno:
        DB      000h, 000h
__dosErrorToSV:
        DB      000h, 013h, 002h, 002h, 004h, 005h, 006h, 008h, 008h, 008h, 014h, 015h, 005h, 013h, 00Eh, 005h
        DB      005h, 011h, 002h, 01Eh, 029h, 02Ch, 028h, 028h, 028h, 028h, 028h, 029h, 02Ch, 028h, 028h, 028h
        DB      005h, 005h, 029h, 017h, 017h, 00Eh, 00Eh, 00Eh, 00Eh, 00Eh, 00Eh, 00Eh, 00Eh, 00Eh, 00Eh, 00Eh
        DB      00Eh, 00Eh, 00Fh, 02Ch, 023h, 002h, 02Ch, 00Fh, 02Ah, 028h, 028h, 028h, 013h, 01Bh, 01Ch, 002h
        DB      002h, 005h, 00Fh, 002h, 017h, 028h, 02Ah, 013h, 02Ah, 00Eh, 00Eh, 00Eh, 00Eh, 00Eh, 00Eh, 00Eh
        DB      023h, 00Eh, 01Ch, 028h, 017h, 023h, 025h, 013h, 028h
_DATA	ENDS
DGROUP	GROUP _DATA
        PUBLIC  __dosErrorToSV, __doserrno
        END
