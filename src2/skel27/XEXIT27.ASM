; XEXIT27.ASM - the EXIT.OBJ TASM twin (Q3, ticket
; 002-o53-resid, org run 20261024-1600). Byte-exact
; re-authoring of the vendor module's LEDATA (211 B SEG53C
; + 14 B _DATA), generator-verified against the vendor OBJ
; (read-only .vm/work/SKEL27/OBJ/EXIT.OBJ) with the three
; iso deltas: the _DATA trio self-POINTERs re-target the
; S1HEAPE stub @Op1_48ea$qnv (iso 1:0x48ea x3) so ord-57's
; 0x4a6e/72/76 rows leave the vendor self-fixup form; the
; OFFSET class folds at TLINK exactly as the vendor's did
; (destructed 0x4a7a, trio 0x4a6e/72/76, __atexitcnt
; 0x4a6c, __atexittbl 0x4f0e, __hInstance 0x3b); BASE
; (own-_DATA) + POINTER (EXTDEF) rows keep the 12 kept
; lot records identical; __CG_QUIET stays the one
; undefined EXTDEF (the vendor was its only provider).
; Publics, offsets and merge slots are the vendor's (RSP
; swap in place). TASM /ml /t.
; Q5 TRANCHE A (ticket 002-m16-q5-vacate, org run
; 20261027-1100): the SEG53C side retires - zero live demand
; on _exit/__exit/__c_exit (readout 002 D2, re-verified
; 20261027 pre-edit). The _DATA side (14 B) and its publics
; are untouched: load-bearing by DGROUP parity (ord-57 trio
; rows 0x4a6e/72/76). The EXTDEF set stays verbatim - incl.
; __CG_QUIET, the standing link's one unresolved - so the
; symbol census is unchanged. RSP slot kept.
        .286
        EXTRN   GETMODULEUSAGE:FAR
        EXTRN   __atexitcnt:FAR
        EXTRN   __atexittbl:FAR
        EXTRN   __hInstance:FAR
        EXTRN   __terminate:FAR
        EXTRN   __cleanup:FAR
        EXTRN   __checknull:FAR
        EXTRN   __restorezero:FAR
        EXTRN   __CG_QUIET:FAR
        EXTRN   @Op1_48ea$qnv:FAR
_DATA   SEGMENT WORD PUBLIC 'DATA'
__exitbuf       DD      FAR PTR @Op1_48ea$qnv    ; _DATA+0x00 (0x4a6e) iso stub trio
__exitfopen     DD      FAR PTR @Op1_48ea$qnv    ; _DATA+0x04 (0x4a72)
__exitopen      DD      FAR PTR @Op1_48ea$qnv    ; _DATA+0x08 (0x4a76)
destructed      DW      00000h            ; _DATA+0x0c (0x4a7a) static int destructed
_DATA   ENDS
DGROUP  GROUP _DATA
        PUBLIC  __exitbuf, __exitfopen, __exitopen
        END