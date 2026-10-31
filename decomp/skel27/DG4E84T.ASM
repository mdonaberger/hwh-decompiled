; DG4E84T.ASM - DGROUP rtl-3 carrier: the tzname pair: 2 cross-cell slots -> the BSS-tail buffers 0x518e/0x5192.
; [0x4e84,0x4e8c) = 8 B of MAIN16.DLL ord 57
; (ticket 001-task-dgroup-rtl3, org run 20261022-1903, 2026-10-22);
; DEBT->RECORD conversion (ticket 001-task-fixpar, org 20261023-0226):
; the two raw ff ff 00 00 slots are now real loc=3 POINTER fixups
; (fixpar law: TLINK overwrites the LEDATA with ff ff 00 00, image
; unchanged) targeting the @Op57_518e/@Op57_5192 publics published by
; DG4F0CBT. Predicted NE records: st3 alg0 (57,0x518e)/(57,0x5192).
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
; same slot and DG4E84T retires.
; No unlock publics: zero consumer records target this span.
;
; Start EVEN. TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286

        EXTRN   @Op57_518e$qnv:FAR
        EXTRN   @Op57_5192$qnv:FAR

_DATA   SEGMENT WORD PUBLIC 'DATA'
        DD      @Op57_518e$qnv                          ; 0x4e84 st3 -> (57,0x518e) EMITTED
        DD      @Op57_5192$qnv                          ; 0x4e88 st3 -> (57,0x5192) EMITTED
_DATA   ENDS
DGROUP  GROUP _DATA
        END
