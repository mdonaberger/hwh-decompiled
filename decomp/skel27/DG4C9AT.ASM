; DG4C9AT.ASM - DGROUP rtl-3 carrier: the weekday/locale self pointer table (40 real DD slots -> the Sun..Sat, Sunday..Saturday, Jan..Dec, January..December, AM/PM strings below) + the Char-line template (spec blocks 32-33).
; [0x4c9a,0x4e5d) = 451 B of MAIN16.DLL ord 57, bytes verbatim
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
; same slot and DG4C9AT retires.
; No unlock publics: zero consumer records target this span.
;
; Start EVEN. TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DD      FAR PTR sSun                   ; 0x4c9a st3 t1=57 -> 0x4d5e
        DD      FAR PTR sMon                   ; 0x4c9e st3 t1=57 -> 0x4d62
        DD      FAR PTR sTue                   ; 0x4ca2 st3 t1=57 -> 0x4d66
        DD      FAR PTR sWed                   ; 0x4ca6 st3 t1=57 -> 0x4d6a
        DD      FAR PTR sThu                   ; 0x4caa st3 t1=57 -> 0x4d6e
        DD      FAR PTR sFri                   ; 0x4cae st3 t1=57 -> 0x4d72
        DD      FAR PTR sSat                   ; 0x4cb2 st3 t1=57 -> 0x4d76
        DD      FAR PTR sSunday                ; 0x4cb6 st3 t1=57 -> 0x4d7a
        DD      FAR PTR sMonday                ; 0x4cba st3 t1=57 -> 0x4d81
        DD      FAR PTR sTuesday               ; 0x4cbe st3 t1=57 -> 0x4d88
        DD      FAR PTR sWednesday             ; 0x4cc2 st3 t1=57 -> 0x4d90
        DD      FAR PTR sThursday              ; 0x4cc6 st3 t1=57 -> 0x4d9a
        DD      FAR PTR sFriday                ; 0x4cca st3 t1=57 -> 0x4da3
        DD      FAR PTR sSaturday              ; 0x4cce st3 t1=57 -> 0x4daa
        DD      FAR PTR sJan                   ; 0x4cd2 st3 t1=57 -> 0x4db3
        DD      FAR PTR sFeb                   ; 0x4cd6 st3 t1=57 -> 0x4db7
        DD      FAR PTR sMar                   ; 0x4cda st3 t1=57 -> 0x4dbb
        DD      FAR PTR sApr                   ; 0x4cde st3 t1=57 -> 0x4dbf
        DD      FAR PTR sMay                   ; 0x4ce2 st3 t1=57 -> 0x4dc3
        DD      FAR PTR sJun                   ; 0x4ce6 st3 t1=57 -> 0x4dc7
        DD      FAR PTR sJul                   ; 0x4cea st3 t1=57 -> 0x4dcb
        DD      FAR PTR sAug                   ; 0x4cee st3 t1=57 -> 0x4dcf
        DD      FAR PTR sSep                   ; 0x4cf2 st3 t1=57 -> 0x4dd3
        DD      FAR PTR sOct                   ; 0x4cf6 st3 t1=57 -> 0x4dd7
        DD      FAR PTR sNov                   ; 0x4cfa st3 t1=57 -> 0x4ddb
        DD      FAR PTR sDec                   ; 0x4cfe st3 t1=57 -> 0x4ddf
        DD      FAR PTR sJanuary               ; 0x4d02 st3 t1=57 -> 0x4de3
        DD      FAR PTR sFebruary              ; 0x4d06 st3 t1=57 -> 0x4deb
        DD      FAR PTR sMarch                 ; 0x4d0a st3 t1=57 -> 0x4df4
        DD      FAR PTR sApril                 ; 0x4d0e st3 t1=57 -> 0x4dfa
        DD      FAR PTR sMayFull               ; 0x4d12 st3 t1=57 -> 0x4e00
        DD      FAR PTR sJune                  ; 0x4d16 st3 t1=57 -> 0x4e04
        DD      FAR PTR sJuly                  ; 0x4d1a st3 t1=57 -> 0x4e09
        DD      FAR PTR sAugust                ; 0x4d1e st3 t1=57 -> 0x4e0e
        DD      FAR PTR sSeptember             ; 0x4d22 st3 t1=57 -> 0x4e15
        DD      FAR PTR sOctober               ; 0x4d26 st3 t1=57 -> 0x4e1f
        DD      FAR PTR sNovember              ; 0x4d2a st3 t1=57 -> 0x4e27
        DD      FAR PTR sDecember              ; 0x4d2e st3 t1=57 -> 0x4e30
        DD      FAR PTR sAM                    ; 0x4d32 st3 t1=57 -> 0x4e39
        DD      FAR PTR sPM                    ; 0x4d36 st3 t1=57 -> 0x4e3c
        DB      01Fh,01Ch,01Fh,01Eh,01Fh,01Eh,01Fh,01Fh,01Eh,01Fh,01Eh,01Fh ; 0x4d3a
        DB      000h,000h,01Fh,000h,03Bh,000h,05Ah,000h,078h,000h,097h,000h ; 0x4d46
        DB      0B5h,000h,0D4h,000h,0F3h,000h,011h,001h,030h,001h,04Eh,001h ; 0x4d52
sSun LABEL BYTE
        DB      053h                                           ; 0x4d5e
        DB      'un',0                                        ; 0x4d5f
sMon LABEL BYTE
        DB      04Dh                                           ; 0x4d62
        DB      'on',0                                        ; 0x4d63
sTue LABEL BYTE
        DB      054h                                           ; 0x4d66
        DB      'ue',0                                        ; 0x4d67
sWed LABEL BYTE
        DB      057h                                           ; 0x4d6a
        DB      'ed',0                                        ; 0x4d6b
sThu LABEL BYTE
        DB      054h                                           ; 0x4d6e
        DB      'hu',0                                        ; 0x4d6f
sFri LABEL BYTE
        DB      046h                                           ; 0x4d72
        DB      'ri',0                                        ; 0x4d73
sSat LABEL BYTE
        DB      053h                                           ; 0x4d76
        DB      'at',0                                        ; 0x4d77
sSunday LABEL BYTE
        DB      053h                                           ; 0x4d7a
        DB      'unday',0                                     ; 0x4d7b
sMonday LABEL BYTE
        DB      04Dh                                           ; 0x4d81
        DB      'onday',0                                     ; 0x4d82
sTuesday LABEL BYTE
        DB      054h                                           ; 0x4d88
        DB      'uesday',0                                    ; 0x4d89
sWednesday LABEL BYTE
        DB      057h                                           ; 0x4d90
        DB      'ednesday',0                                  ; 0x4d91
sThursday LABEL BYTE
        DB      054h                                           ; 0x4d9a
        DB      'hursday',0                                   ; 0x4d9b
sFriday LABEL BYTE
        DB      046h                                           ; 0x4da3
        DB      'riday',0                                     ; 0x4da4
sSaturday LABEL BYTE
        DB      053h                                           ; 0x4daa
        DB      'aturday',0                                   ; 0x4dab
sJan LABEL BYTE
        DB      04Ah                                           ; 0x4db3
        DB      'an',0                                        ; 0x4db4
sFeb LABEL BYTE
        DB      046h                                           ; 0x4db7
        DB      'eb',0                                        ; 0x4db8
sMar LABEL BYTE
        DB      04Dh                                           ; 0x4dbb
        DB      'ar',0                                        ; 0x4dbc
sApr LABEL BYTE
        DB      041h                                           ; 0x4dbf
        DB      'pr',0                                        ; 0x4dc0
sMay LABEL BYTE
        DB      04Dh                                           ; 0x4dc3
        DB      'ay',0                                        ; 0x4dc4
sJun LABEL BYTE
        DB      04Ah                                           ; 0x4dc7
        DB      'un',0                                        ; 0x4dc8
sJul LABEL BYTE
        DB      04Ah                                           ; 0x4dcb
        DB      'ul',0                                        ; 0x4dcc
sAug LABEL BYTE
        DB      041h                                           ; 0x4dcf
        DB      'ug',0                                        ; 0x4dd0
sSep LABEL BYTE
        DB      053h                                           ; 0x4dd3
        DB      'ep',0                                        ; 0x4dd4
sOct LABEL BYTE
        DB      04Fh                                           ; 0x4dd7
        DB      'ct',0                                        ; 0x4dd8
sNov LABEL BYTE
        DB      04Eh                                           ; 0x4ddb
        DB      'ov',0                                        ; 0x4ddc
sDec LABEL BYTE
        DB      044h                                           ; 0x4ddf
        DB      'ec',0                                        ; 0x4de0
sJanuary LABEL BYTE
        DB      04Ah                                           ; 0x4de3
        DB      'anuary',0                                    ; 0x4de4
sFebruary LABEL BYTE
        DB      046h                                           ; 0x4deb
        DB      'ebruary',0                                   ; 0x4dec
sMarch LABEL BYTE
        DB      04Dh                                           ; 0x4df4
        DB      'arch',0                                      ; 0x4df5
sApril LABEL BYTE
        DB      041h                                           ; 0x4dfa
        DB      'pril',0                                      ; 0x4dfb
sMayFull LABEL BYTE
        DB      04Dh                                           ; 0x4e00
        DB      'ay',0                                        ; 0x4e01
sJune LABEL BYTE
        DB      04Ah                                           ; 0x4e04
        DB      'une',0                                       ; 0x4e05
sJuly LABEL BYTE
        DB      04Ah                                           ; 0x4e09
        DB      'uly',0                                       ; 0x4e0a
sAugust LABEL BYTE
        DB      041h                                           ; 0x4e0e
        DB      'ugust',0                                     ; 0x4e0f
sSeptember LABEL BYTE
        DB      053h                                           ; 0x4e15
        DB      'eptember',0                                  ; 0x4e16
sOctober LABEL BYTE
        DB      04Fh                                           ; 0x4e1f
        DB      'ctober',0                                    ; 0x4e20
sNovember LABEL BYTE
        DB      04Eh                                           ; 0x4e27
        DB      'ovember',0                                   ; 0x4e28
sDecember LABEL BYTE
        DB      044h                                           ; 0x4e30
        DB      'ecember',0                                   ; 0x4e31
sAM LABEL BYTE
        DB      041h                                           ; 0x4e39
        DB      'M',0                                         ; 0x4e3a
sPM LABEL BYTE
        DB      050h                                           ; 0x4e3c
        DB      04Dh,000h,025h,073h,020h,025h,073h,020h,025h,030h,032h,064h ; 0x4e3d
        DB      020h,025h,030h,032h,064h,03Ah,025h,030h,032h,064h,03Ah,025h ; 0x4e49
        DB      030h,032h,064h,020h,025h,034h,064h,000h        ; 0x4e55
_DATA   ENDS
DGROUP  GROUP _DATA
        END
