; DG4945T.ASM - DGROUP rtl-3 carrier: the scanf-float diagnostics: 'print scanf : floating point formats not linked' + 'WIN87EM' (spec block 27).
; [0x4945,0x49fe) = 185 B of MAIN16.DLL ord 57, bytes verbatim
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
; same slot and DG4945T retires.
; No unlock publics: zero consumer records target this span.
;
; Start ODD -> BYTE SEGDEF (the MAAT law). TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT BYTE PUBLIC 'DATA'
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x4945
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x4951
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x495d
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x4969
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x4975
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x4981
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x498d
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x4999
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x49a5
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x49b1
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,070h,072h,069h ; 0x49bd
        DB      06Eh,074h,020h,073h,063h,061h,06Eh,066h,020h,03Ah,020h,066h ; 0x49c9
        DB      06Ch,06Fh,061h,074h,069h,06Eh,067h,020h,070h,06Fh,069h,06Eh ; 0x49d5
        DB      074h,020h,066h,06Fh,072h,06Dh,061h,074h,073h,020h,06Eh,06Fh ; 0x49e1
        DB      074h,020h,06Ch,069h,06Eh,06Bh,065h,064h,000h,057h,049h,04Eh ; 0x49ed
        DB      038h,037h,045h,04Dh,000h                       ; 0x49f9
_DATA   ENDS
DGROUP  GROUP _DATA
        END
