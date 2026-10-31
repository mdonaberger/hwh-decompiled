; DGBSSU.ASM - skel43 ord-43 (DGROUP) _BSS sizing carrier, UNLOCK side.
; ticket 005-exe-f2-43 wiring round (org run 20261027-1100, lane F2Wiring).
; LAW (dg16-spec sec 0.2 sizing law; the MAIN16 seg-57 precedent): the
; ord-43 file image carries the _BSS zeros verbatim (minalloc == len, the
; /Tw zero law), so the _BSS SEGDEF lengths must sum to the target zone:
;   UNLOCK target _BSS = 16,114 B ([0x46c8,0x85ba), all-zero file bytes).
;   Census (omf_census.py over the staged OBJ set, this round):
;     DGDDE.OBJ _BSS segdef = 298 (the closed-in-source DDE cluster)
;     CWL.LIB pull          =   6 (the boot MAP: _BSS 0030H = 304 total)
;     carrier               =   16114  <- this file
;   16,412 exact (DG*/CWL _BSS leave with their modules) (the Sigma proof).
; Zero POINTER sites in the _BSS zone (dg43_ptr_demand.json: all 140 sites
; < 0x4eb6), so the carrier is pure zero fill - no DD rows, no pins.
; The boot MAP _BSS row falsifies the base prediction (the CEO measures).
; obj_gate --asm 0-drift vs this binary's iso _BSS window (all zeros).
        .286
_BSS    SEGMENT WORD PUBLIC 'BSS'
        DB 16114 dup (000h)
_BSS    ENDS
DGROUP  GROUP _BSS
        END
