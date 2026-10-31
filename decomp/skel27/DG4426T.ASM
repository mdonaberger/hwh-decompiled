; DG4426T.ASM - DGROUP rtl-3 carrier: 64-B zero filler + the 00 00 40 ff ff tail (between files2.c and ioerror.cas; spec block 20 zero).
; [0x4426,0x4466) = 64 B of MAIN16.DLL ord 57, bytes verbatim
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
; same slot and DG4426T retires.
; No unlock publics: zero consumer records target this span.
;
; Start EVEN. TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x4426
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x4432
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x443e
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x444a
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x4456
        DB      000h,040h,0FFh,0FFh                            ; 0x4462
_DATA   ENDS
DGROUP  GROUP _DATA
        END
