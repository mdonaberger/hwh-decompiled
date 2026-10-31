; DG4E8CT.ASM - DGROUP rtl-3 carrier: the timezone block: 'PF', TZ, 'EST', 'EDT' + the zone binary (spec block 36).
; [0x4e8c,0x4eb8) = 44 B of MAIN16.DLL ord 57, bytes verbatim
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
; same slot and DG4E8CT retires.
; No unlock publics: zero consumer records target this span.
;
; Start EVEN. TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      050h,046h,000h,000h,001h,000h,054h,05Ah,000h,045h,053h,054h ; 0x4e8c
        DB      000h,045h,044h,054h,000h,000h,000h,000h,000h,000h,076h,002h ; 0x4e98
        DB      04Dh,036h,024h,004h,047h,007h,03Fh,007h,05Ah,036h,05Ah,036h ; 0x4ea4
        DB      05Ah,036h,000h,002h,026h,016h,000h,000h        ; 0x4eb0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
