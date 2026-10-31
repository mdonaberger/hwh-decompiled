; DG4A7AT.ASM - DGROUP rtl-3 carrier: 'Abnormal program termination\r\n' + guards (errexit-class data, target-only today; spec block 29).
; [0x4a7a,0x4a9c) = 34 B of MAIN16.DLL ord 57, bytes verbatim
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
; same slot and DG4A7AT retires.
; No unlock publics: zero consumer records target this span.
;
; Start EVEN. TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      000h,000h,041h,062h,06Eh,06Fh,072h,06Dh,061h,06Ch,020h,070h ; 0x4a7a
        DB      072h,06Fh,067h,072h,061h,06Dh,020h,074h,065h,072h,06Dh,069h ; 0x4a86
        DB      06Eh,061h,074h,069h,06Fh,06Eh,00Dh,00Ah,000h,000h ; 0x4a92
_DATA   ENDS
DGROUP  GROUP _DATA
        END
