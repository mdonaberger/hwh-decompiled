; DG49FET.ASM - DGROUP rtl-3 carrier: zeros + the aFmt4A00 float-format anchor (the ONE non-self POINTER record's t2 0x4a00, consumer CRT ord 1; spec block 27).
; [0x49fe,0x4a14) = 22 B of MAIN16.DLL ord 57, bytes verbatim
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
; same slot and DG49FET retires.
; UNLOCK PUBLICS (labels only at the t2s the records hit):
;   0x4a00  aFmt4A00     the ONE non-self POINTER record's t2 (consumer CRT ord 1)
;
; Start EVEN. TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      000h,000h                                      ; 0x49fe
aFmt4A00 LABEL BYTE
        PUBLIC  aFmt4A00
@Dg4a00:                                ; 0x4a00 = aFmt4A00 (the d-class mint public;
                                        ; 004-d-class manifest item 15 - the seg-1
                                        ; island cells' DD-far slots bind the float-
                                        ; format anchor through this alias)
        PUBLIC  @Dg4a00
        DB      000h                                           ; 0x4a00
        DB      000h,000h,000h,000h,000h,04Fh,075h,074h,020h,06Fh,066h,020h ; 0x4a01
        DB      06Dh,065h,06Dh,06Fh,072h,079h,000h             ; 0x4a0d
_DATA   ENDS
DGROUP  GROUP _DATA
        END
