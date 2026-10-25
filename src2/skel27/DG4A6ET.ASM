; DG4A6ET.ASM - DGROUP rtl-3 carrier: the CRT null-handler trio: 3 cross-seg slots -> CRT ord 1 0x48ea, raw ff ff 00 00 DEBT (the DG3E2AT law; spec block 28).
; [0x4a6e,0x4a7a) = 12 B of MAIN16.DLL ord 57, bytes verbatim
; (ticket 001-task-dgroup-rtl3, org run 20261022-1903, 2026-10-22).
; Cut at the zero-run seams of the walk (seams >=8 B), except inside the
; self pointer tables (fixup cohesion: the DG3D28T law keeps table and
; targets in one module).
;
; RECONCILIATION (the rtl-3 law, measured): the cand's post-0x3e32 tail is
; the prebuilt libs' own data (CWL.LIB members + FD07BA + H_CHKSTK). This
; cell tiles a TARGET-ONLY zone - no CWL member bytes inside - so it is
; safe to graft BEFORE the rtl8 member recompiles land (the member
; corridors around it land with their owning OBJs; see the lane doc).
;
; RETIREMENT DISPOSITION (the DG3D28T law): staged period-TASM carrier
; for the RTL/app TUs whose _DATA lands here; when the owning BCC/TASM
; TUs compile (spec sec.8 step 5), their data replaces this cell at the
; same slot and DG4A6ET retires.
; RETIRED (002-o53-resid, org 20261024-1600): XEXIT27.ASM - the EXIT.OBJ
; TASM twin (Q3) - carries the trio at the same slot [0x4a6e,0x4a7c) with
; the iso stub initializers (@Op1_48ea$qnv x3); this cell was never
; linked and stays compiled-only as the OBJ-truth record (the DG41A4T
; law). The trio DD rows emit from the twin, not from here.
; No unlock publics: zero consumer records target this span.
;
; Start EVEN. TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      0FFh,0FFh,000h,000h,0FFh,0FFh,000h,000h,0FFh,0FFh,000h,000h ; 0x4a6e
_DATA   ENDS
DGROUP  GROUP _DATA
        END
