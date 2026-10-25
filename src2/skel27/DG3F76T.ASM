; DG3F76T.ASM - DGROUP rtl-3 carrier: the EH API-name table: 0x1e flag, KERNEL, GlobalAlloc/Free/Lock/Unlock/Handle, and the 2x 'Failure to find GlobalAlloc... in EHINST' diagnostics (spec block 19; the files.c streams array follows at 0x4014 via the rtl8 lane).
; [0x3f76,0x4014) = 158 B of MAIN16.DLL ord 57, bytes verbatim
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
; same slot and DG3F76T retires.
; No unlock publics: zero consumer records target this span.
;
; Start EVEN. TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      01Eh,000h,000h,000h,000h,000h,000h,000h,04Bh,045h,052h,04Eh ; 0x3f76
        DB      045h,04Ch,000h,047h,06Ch,06Fh,062h,061h,06Ch,041h,06Ch,06Ch ; 0x3f82
        DB      06Fh,063h,000h,047h,06Ch,06Fh,062h,061h,06Ch,046h,072h,065h ; 0x3f8e
        DB      065h,000h,047h,06Ch,06Fh,062h,061h,06Ch,04Ch,06Fh,063h,06Bh ; 0x3f9a
        DB      000h,047h,06Ch,06Fh,062h,061h,06Ch,055h,06Eh,06Ch,06Fh,063h ; 0x3fa6
        DB      06Bh,000h,047h,06Ch,06Fh,062h,061h,06Ch,048h,061h,06Eh,064h ; 0x3fb2
        DB      06Ch,065h,000h,046h,061h,069h,06Ch,075h,072h,065h,020h,074h ; 0x3fbe
        DB      06Fh,020h,066h,069h,06Eh,064h,020h,047h,06Ch,06Fh,062h,061h ; 0x3fca
        DB      06Ch,041h,06Ch,06Ch,06Fh,063h,02Eh,02Eh,02Eh,020h,069h,06Eh ; 0x3fd6
        DB      020h,045h,048h,049h,04Eh,053h,054h,000h,046h,061h,069h,06Ch ; 0x3fe2
        DB      075h,072h,065h,020h,074h,06Fh,020h,066h,069h,06Eh,064h,020h ; 0x3fee
        DB      047h,06Ch,06Fh,062h,061h,06Ch,041h,06Ch,06Ch,06Fh,063h,02Eh ; 0x3ffa
        DB      02Eh,02Eh,020h,069h,06Eh,020h,045h,048h,049h,04Eh,053h,054h ; 0x4006
        DB      000h,000h                                      ; 0x4012
_DATA   ENDS
DGROUP  GROUP _DATA
        END
