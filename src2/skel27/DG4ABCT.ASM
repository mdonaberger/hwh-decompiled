; DG4ABCT.ASM - DGROUP rtl-3 carrier: the RTL strings after setargv0 + STRING WALL 5 (spec blocks 30-31: 'Floating Point: Square Root of Negative Number', the Map-slot template '%02d/%02d/%04d ...').
; [0x4abc,0x4c9a) = 478 B of MAIN16.DLL ord 57, bytes verbatim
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
; same slot and DG4ABCT retires.
; No unlock publics: zero consumer records target this span.
;
; Start EVEN. TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x4abc
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x4ac8
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,004h ; 0x4ad4
        DB      008h,00Bh,00Fh,016h,000h,015h,08Ch,00Bh,000h,000h,046h,06Ch ; 0x4ae0
        DB      06Fh,061h,074h,069h,06Eh,067h,020h,050h,06Fh,069h,06Eh,074h ; 0x4aec
        DB      03Ah,020h,053h,071h,075h,061h,072h,065h,020h,052h,06Fh,06Fh ; 0x4af8
        DB      074h,020h,06Fh,066h,020h,04Eh,065h,067h,061h,074h,069h,076h ; 0x4b04
        DB      065h,020h,04Eh,075h,06Dh,062h,065h,072h,000h,049h,06Eh,076h ; 0x4b10
        DB      061h,06Ch,069h,064h,000h,044h,065h,04Eh,06Fh,072h,06Dh,061h ; 0x4b1c
        DB      06Ch,000h,044h,069h,076h,069h,064h,065h,020h,062h,079h,020h ; 0x4b28
        DB      05Ah,065h,072h,06Fh,000h,04Fh,076h,065h,072h,066h,06Ch,06Fh ; 0x4b34
        DB      077h,000h,055h,06Eh,064h,065h,072h,066h,06Ch,06Fh,077h,000h ; 0x4b40
        DB      049h,06Eh,065h,078h,061h,063h,074h,000h,055h,06Eh,065h,06Dh ; 0x4b4c
        DB      075h,06Ch,061h,074h,065h,064h,000h,053h,074h,061h,063h,06Bh ; 0x4b58
        DB      020h,04Fh,076h,065h,072h,066h,06Ch,06Fh,077h,000h,053h,074h ; 0x4b64
        DB      061h,063h,06Bh,020h,055h,06Eh,064h,065h,072h,066h,06Ch,06Fh ; 0x4b70
        DB      077h,000h,045h,078h,063h,065h,070h,074h,069h,06Fh,06Eh,020h ; 0x4b7c
        DB      052h,061h,069h,073h,065h,064h,000h,050h,072h,06Fh,067h,072h ; 0x4b88
        DB      061h,06Dh,020h,041h,062h,06Fh,072h,074h,065h,064h,000h,049h ; 0x4b94
        DB      06Ch,06Ch,065h,067h,061h,06Ch,020h,049h,06Eh,073h,074h,072h ; 0x4ba0
        DB      075h,063h,074h,069h,06Fh,06Eh,000h,053h,065h,067h,06Dh,065h ; 0x4bac
        DB      06Eh,074h,020h,056h,069h,06Fh,06Ch,061h,074h,069h,06Fh,06Eh ; 0x4bb8
        DB      000h,046h,06Ch,06Fh,061h,074h,069h,06Eh,067h,020h,050h,06Fh ; 0x4bc4
        DB      069h,06Eh,074h,020h,054h,072h,061h,070h,000h,050h,072h,06Fh ; 0x4bd0
        DB      067h,072h,061h,06Dh,020h,054h,065h,072h,06Dh,069h,06Eh,061h ; 0x4bdc
        DB      074h,065h,064h,000h,041h,062h,06Eh,06Fh,072h,06Dh,061h,06Ch ; 0x4be8
        DB      020h,050h,072h,06Fh,067h,072h,061h,06Dh,020h,054h,065h,072h ; 0x4bf4
        DB      06Dh,069h,06Eh,061h,074h,069h,06Fh,06Eh,000h,000h,000h,000h ; 0x4c00
        DB      000h,000h,025h,030h,032h,064h,02Fh,025h,030h,032h,064h,02Fh ; 0x4c0c
        DB      025h,030h,034h,064h,020h,025h,032h,064h,03Ah,025h,030h,032h ; 0x4c18
        DB      064h,03Ah,025h,030h,032h,064h,02Eh,025h,030h,032h,064h,020h ; 0x4c24
        DB      000h,00Ah,000h,000h,001h,000h,000h,000h,001h,000h,03Fh,000h ; 0x4c30
        DB      040h,000h,03Fh,000h,053h,074h,072h,069h,06Eh,067h,020h,072h ; 0x4c3c
        DB      065h,066h,065h,072h,065h,06Eh,063h,065h,020h,06Fh,075h,074h ; 0x4c48
        DB      020h,06Fh,066h,020h,072h,061h,06Eh,067h,065h,000h,053h,074h ; 0x4c54
        DB      072h,069h,06Eh,067h,020h,072h,065h,066h,065h,072h,065h,06Eh ; 0x4c60
        DB      063h,065h,020h,06Fh,075h,074h,020h,06Fh,066h,020h,072h,061h ; 0x4c6c
        DB      06Eh,067h,065h,000h,053h,074h,072h,069h,06Eh,067h,020h,072h ; 0x4c78
        DB      065h,066h,065h,072h,065h,06Eh,063h,065h,020h,06Fh,075h,074h ; 0x4c84
        DB      020h,06Fh,066h,020h,072h,061h,06Eh,067h,065h,000h ; 0x4c90
_DATA   ENDS
DGROUP  GROUP _DATA
        END
