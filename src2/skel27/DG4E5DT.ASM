; DG4E5DT.ASM - DGROUP rtl-3 carrier: the DST/date binary tables (1f/1c runs + the 01xx minute ladder; spec blocks 34-35 head).
; [0x4e5d,0x4e84) = 39 B of MAIN16.DLL ord 57, bytes verbatim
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
; same slot and DG4E5DT retires.
; No unlock publics: zero consumer records target this span.
;
; Start ODD -> BYTE SEGDEF (the MAAT law). TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT BYTE PUBLIC 'DATA'
        DB      000h,01Fh,01Ch,01Fh,01Eh,01Fh,01Eh,01Fh,01Fh,01Eh,01Fh,01Eh ; 0x4e5d
        DB      01Fh,000h,000h,01Fh,000h,03Bh,000h,05Ah,000h,078h,000h,097h ; 0x4e69
        DB      000h,0B5h,000h,0D4h,000h,0F3h,000h,011h,001h,030h,001h,04Eh ; 0x4e75
        DB      001h,06Dh,001h                                 ; 0x4e81
_DATA   ENDS
DGROUP  GROUP _DATA
        END
