; DG4A32T.ASM - DGROUP rtl-3 carrier: 60-B binary island between _stkovrmsg and the CRT trio (spec block 27 tail).
; [0x4a32,0x4a6e) = 60 B of MAIN16.DLL ord 57, bytes verbatim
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
; same slot and DG4A32T retires.
; No unlock publics: zero consumer records target this span.
;
; Start EVEN. TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      050h,075h,072h,065h,020h,076h,069h,072h,074h,075h,061h,06Ch ; 0x4a32
        DB      020h,066h,075h,06Eh,063h,074h,069h,06Fh,06Eh,020h,063h,061h ; 0x4a3e
        DB      06Ch,06Ch,065h,064h,000h,050h,075h,072h,065h,020h,076h,069h ; 0x4a4a
        DB      072h,074h,075h,061h,06Ch,020h,066h,075h,06Eh,063h,074h,069h ; 0x4a56
        DB      06Fh,06Eh,020h,063h,061h,06Ch,06Ch,065h,064h,000h,000h,000h ; 0x4a62
_DATA   ENDS
DGROUP  GROUP _DATA
        END
