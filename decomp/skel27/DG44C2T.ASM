; DG44C2T.ASM - DGROUP rtl-3 carrier: '(null)' + the printf binary island (spec block 21; 133-B bin run).
; [0x44c2,0x45aa) = 232 B of MAIN16.DLL ord 57, bytes verbatim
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
; same slot and DG44C2T retires.
; No unlock publics: zero consumer records target this span.
;
; Start EVEN. TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      000h,002h,002h,002h,002h,002h,002h,002h,002h,001h,001h,001h ; 0x44c2
        DB      001h,001h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h ; 0x44ce
        DB      002h,002h,002h,002h,002h,002h,002h,002h,001h,002h,002h,002h ; 0x44da
        DB      002h,003h,002h,002h,002h,002h,004h,002h,002h,002h,002h,002h ; 0x44e6
        DB      005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,002h,002h ; 0x44f2
        DB      002h,002h,002h,002h,002h,002h,002h,002h,007h,00Ah,015h,00Ah ; 0x44fe
        DB      00Ch,009h,002h,002h,00Bh,002h,014h,00Eh,002h,002h,002h,002h ; 0x450a
        DB      002h,008h,002h,002h,012h,002h,002h,010h,002h,010h,002h,002h ; 0x4516
        DB      002h,002h,002h,006h,007h,00Ah,00Ah,00Ah,00Ch,009h,002h,002h ; 0x4522
        DB      00Dh,002h,011h,00Eh,013h,002h,002h,00Fh,002h,008h,002h,002h ; 0x452e
        DB      012h,002h,002h,002h,002h,002h,002h,002h,028h,06Eh,075h,06Ch ; 0x453a
        DB      06Ch,029h,000h,000h,014h,014h,001h,014h,015h,014h,014h,014h ; 0x4546
        DB      014h,002h,000h,014h,003h,004h,014h,009h,005h,005h,005h,005h ; 0x4552
        DB      005h,005h,005h,005h,005h,014h,014h,014h,014h,014h,014h,014h ; 0x455e
        DB      014h,014h,014h,014h,00Fh,017h,00Fh,008h,014h,014h,014h,007h ; 0x456a
        DB      014h,016h,014h,014h,014h,014h,014h,014h,014h,014h,014h,00Dh ; 0x4576
        DB      014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,010h,00Ah ; 0x4582
        DB      00Fh,00Fh,00Fh,008h,00Ah,014h,014h,006h,014h,012h,00Bh,00Eh ; 0x458e
        DB      014h,014h,011h,014h,00Ch,014h,014h,00Dh,014h,014h,014h,014h ; 0x459a
        DB      014h,014h,014h,000h                            ; 0x45a6
_DATA   ENDS
DGROUP  GROUP _DATA
        END
