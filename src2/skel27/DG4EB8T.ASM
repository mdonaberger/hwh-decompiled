; DG4EB8T.ASM - DGROUP rtl-3 carrier: the _INIT_/_EXIT_ SE tables: 14 x 6-B entries (C0DG.ASM SE struc) = 3 near raw + 11 far with ff ff 00 00 DEBT slots -> CRT ord 1 (0x376c,0x37ea,0x3fec,0x4a40,0x4a9a,0x4ae8,0x5d1c,0x3843,0x4000,0x4a7b,0x4bc0) (spec block 37).
; [0x4eb8,0x4f0c) = 84 B of MAIN16.DLL ord 57, bytes verbatim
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
; same slot and DG4EB8T retires.
; No unlock publics: zero consumer records target this span.
;
; Start EVEN. TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      000h,001h,09Eh,036h,000h,000h,001h,000h,0FFh,0FFh,000h,000h ; 0x4eb8
        DB      001h,020h,0FFh,0FFh,000h,000h,001h,014h,0FFh,0FFh,000h,000h ; 0x4ec4
        DB      001h,009h,0FFh,0FFh,000h,000h,001h,008h,0FFh,0FFh,000h,000h ; 0x4ed0
        DB      001h,009h,0FFh,0FFh,000h,000h,001h,01Eh,0FFh,0FFh,000h,000h ; 0x4edc
        DB      000h,002h,0C4h,016h,000h,000h,000h,001h,085h,036h,000h,000h ; 0x4ee8
        DB      001h,020h,0FFh,0FFh,000h,000h,001h,014h,0FFh,0FFh,000h,000h ; 0x4ef4
        DB      001h,002h,0FFh,0FFh,000h,000h,001h,009h,0FFh,0FFh,000h,000h ; 0x4f00
_DATA   ENDS
DGROUP  GROUP _DATA
        END
