; XSAV027.ASM - the SETARGV0.OBJ TASM twin (Q3, ticket
; 002-o53-resid, org run 20261024-1600). Byte-exact
; re-authoring of the vendor module's LEDATA (110 B SEG53C
; + 31 B _DATA + 6 B _INIT_ + 6 B _EXIT_), generator-
; verified against the vendor OBJ (read-only
; .vm/work/SKEL27/OBJ/SETARGV0.OBJ) with the two iso
; deltas: the _INIT_/_EXIT_ self-POINTERs re-target
; @Op1_4ae8$qnv / @Op1_4a7b$qnv (iso 1:0x4ae8 / 1:0x4a7b) so
; ord-57's 0x4ede/0x4f02 rows leave the vendor self-fixup
; form. The argv0 OFFSET class folds at TLINK exactly as
; the vendor's did (0x4a9c/9e/a0); the import/fixed-seg
; POINTER classes keep the 3 kept lot records identical
; (GETMODULEFILENAME alg1 import; _malloc/_free/
; __errorExitBox fold to the fixed seg). Publics, offsets
; and merge slots are the vendor's (RSP swap in place).
; TASM /ml /t.
; Q5 TRANCHE A (ticket 002-m16-q5-vacate, org run
; 20261027-1100): the SEG53C side retires - it carried no
; publics and zero live demand (readout 002 D2, re-verified
; 20261027 pre-edit). The _DATA 31 B + _INIT_/_EXIT_ 6+6 B
; sides and their publics are untouched: load-bearing by
; DGROUP parity (ord-57 rows 0x4a9c/0x4ede/0x4f02). The
; EXTDEF set stays verbatim so the symbol census is
; unchanged. RSP slot kept.
        .286
        EXTRN   GETMODULEFILENAME:FAR
; 100-mintaudit: EXTRN _free/_malloc DELETED (unreferenced; the CWL-pull
; class - their post-vacate lib search pulled the RTL block into seg-1)
        EXTRN   __errorExitBox:FAR
        EXTRN   __hInstance:FAR
        EXTRN   @Op1_4ae8$qnv:FAR
        EXTRN   @Op1_4a7b$qnv:FAR
_DATA   SEGMENT WORD PUBLIC 'DATA'
__argv0         DB      000h, 000h    ; _DATA+0x00 (0x4a9c)
xa0d02          DB      000h, 000h    ; _DATA+0x02
xa0d04          DB      04Fh        ; _DATA+0x04
        DB      075h, 074h, 020h, 06Fh, 066h, 020h, 06Dh, 065h, 06Dh, 06Fh, 072h, 079h, 020h, 069h, 06Eh, 020h, 05Fh, 073h, 065h, 074h, 061h, 072h, 067h, 076h, 030h, 000h    ; _DATA+0x05..0x1e
_DATA   ENDS
_INIT_ SEGMENT WORD PUBLIC 'INITDATA'
        DB      001h, 009h    ; _INIT_+0x00 (0x4edc)
        DD      FAR PTR @Op1_4ae8$qnv    ; _INIT_+0x02 (0x4ede) EMITTED (o53resid) -> (1,0x4ae8)
_INIT_ ENDS
_EXIT_ SEGMENT WORD PUBLIC 'EXITDATA'
        DB      001h, 002h    ; _EXIT_+0x00 (0x4f00)
        DD      FAR PTR @Op1_4a7b$qnv    ; _EXIT_+0x02 (0x4f02) EMITTED (o53resid) -> (1,0x4a7b)
_EXIT_ ENDS
DGROUP  GROUP _DATA, _INIT_, _EXIT_
        PUBLIC  __argv0
        END
