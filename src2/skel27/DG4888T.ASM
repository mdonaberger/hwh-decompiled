; DG4888T.ASM - DGROUP rtl-3 carrier: the P10 self pointer table (10 real DD slots -> the '.', 8 empty and ' ' strings below), the 7f/!/-space char-class tables and '@@@@ ' (spec blocks 25-27 head).
; [0x4888,0x4945) = 189 B of MAIN16.DLL ord 57, bytes verbatim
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
; same slot and DG4888T retires.
; No unlock publics: zero consumer records target this span.
;
; Start EVEN. TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
; 002-r1 carrier publics (manifest 001-s1-fpconv sec.E; measured against
; the shipped image: S1FPSCAN's __localeconvention disp16 = 0x4888 = this
; table start, S1FPSCAN's + TOUPPER/SCANTOL/ATOL's __ctype disp16 = 0x48c5
; - the cell's own rows show the 0x48c5 byte as the third of the 0x48c3
; row). LABEL-only: zero bytes changed; PUBDEFs added.
        PUBLIC  __localeconvention
__localeconvention LABEL BYTE
        DD      FAR PTR sDot48B8               ; 0x4888 st3 t1=57 -> 0x48b8
        DD      FAR PTR sEmpty48BA             ; 0x488c st3 t1=57 -> 0x48ba
        DD      FAR PTR sEmpty48BB             ; 0x4890 st3 t1=57 -> 0x48bb
        DD      FAR PTR sEmpty48BC             ; 0x4894 st3 t1=57 -> 0x48bc
        DD      FAR PTR sEmpty48BD             ; 0x4898 st3 t1=57 -> 0x48bd
        DD      FAR PTR sEmpty48BE             ; 0x489c st3 t1=57 -> 0x48be
        DD      FAR PTR sEmpty48BF             ; 0x48a0 st3 t1=57 -> 0x48bf
        DD      FAR PTR sEmpty48C0             ; 0x48a4 st3 t1=57 -> 0x48c0
        DD      FAR PTR sEmpty48C1             ; 0x48a8 st3 t1=57 -> 0x48c1
        DD      FAR PTR sSpace48C2             ; 0x48ac st3 t1=57 -> 0x48c2
        DB      07Fh,07Fh,07Fh,07Fh,07Fh,07Fh,07Fh,07Fh        ; 0x48b0
sDot48B8 LABEL BYTE
        DB      02Eh                                           ; 0x48b8
        DB      000h                                           ; 0x48b9
sEmpty48BA LABEL BYTE
        DB      000h                                           ; 0x48ba
sEmpty48BB LABEL BYTE
        DB      000h                                           ; 0x48bb
sEmpty48BC LABEL BYTE
        DB      000h                                           ; 0x48bc
sEmpty48BD LABEL BYTE
        DB      000h                                           ; 0x48bd
sEmpty48BE LABEL BYTE
        DB      000h                                           ; 0x48be
sEmpty48BF LABEL BYTE
        DB      000h                                           ; 0x48bf
sEmpty48C0 LABEL BYTE
        DB      000h                                           ; 0x48c0
sEmpty48C1 LABEL BYTE
        DB      000h                                           ; 0x48c1
sSpace48C2 LABEL BYTE
        DB      000h                                           ; 0x48c2
        DB      000h,000h                                      ; 0x48c3
        PUBLIC  __ctype
__ctype LABEL BYTE
        DB      020h,020h,020h,020h,020h,020h,020h,020h,020h,021h ; 0x48c5
        DB      021h,021h,021h,021h,020h,020h,020h,020h,020h,020h,020h,020h ; 0x48cf
        DB      020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,081h,040h ; 0x48db
        DB      040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h ; 0x48e7
        DB      040h,040h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h ; 0x48f3
        DB      040h,040h,040h,040h,040h,040h,040h,014h,014h,014h,014h,014h ; 0x48ff
        DB      014h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h ; 0x490b
        DB      004h,004h,004h,004h,004h,004h,004h,004h,004h,040h,040h,040h ; 0x4917
        DB      040h,040h,040h,018h,018h,018h,018h,018h,018h,008h,008h,008h ; 0x4923
        DB      008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h ; 0x492f
        DB      008h,008h,008h,008h,008h,040h,040h,040h,040h,020h ; 0x493b
_DATA   ENDS
DGROUP  GROUP _DATA
        END
