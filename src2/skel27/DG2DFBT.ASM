; DG2DFBT.ASM - DGROUP wall-2b carrier: E-block `%2hd` writers + bin island + STRING WALL 3 speech-engine diags (spec blocks 8-10: 'hello world', the '*** Update requested...' mass, 'Attempt to speak an empty string!', the \x01Times/MarkerFeltThin-Plain data head).
; [0x2dfb,0x3660) = 2149 B of MAIN16.DLL ord 57, bytes verbatim
; (ticket 005-task-dgroup-wall2b, org run 20261022-1753, 2026-10-22).
; Cut at the zero-run seams of the walk (seams >=8 B: 0x2cf9, 0x365f/0x3660,
; 0x38ca/0x38cb); no seam inside this span (largest zero run 2 B), so the
; span is ONE cell.
;
; RETIREMENT DISPOSITION (the DG3D28T law): staged period-TASM carrier for
; the app TUs whose _DATA lands here; when the owning BCC TUs compile
; (spec sec.8 step 3/5, the decomp owner map), their data replaces this
; cell at the same slot and DG2DFBT retires. ZERO fixup records originate
; here: measured, ord 57 has NO record with site offset in
; [0x2cf9,0x3d28) - blocks 7-15 carry no in-seg POINTER cells (spec
; sec.2/5). The 292 consumer records are all st2 OFFSET from 11 app
; segments (o13..o54), no ord-27 debt rows.
;
; UNLOCK PUBLICS (labels only at the t2s the records hit):
;   0x2e24  sEmpty2E24       15 recs (o48:7 o49:8): empty string (2nd NUL of the 2-B zero pair before 'hello world')
;   0x2e48  sBecomesVisible  26 recs (o13:1 o14:1 o49:24): ' becomes visible '
;   0x2e8c  sUpdReq          45 recs (o50:45): '*** Update requested before previous is done'
;   0x3644  aData3644        14 recs (o51:14): data head 01 'Times' 00 'MarkerFeltThin-Plain'
;
; WIRING: slots BETWEEN DG2C90T.OBJ and DG3D28T.OBJ in S27CUT-A.RSP (the
; link-order law, dgroup-main16-spec sec.8: C0D -> wall TUs -> ladder ->
; blocks 7-15 -> DG3D28T). Erases the last interim parity pad: DG3D28T
; returns to its FINAL even 0x3d28; predicted DGROUP 17,428 (0x4414).
; Start ODD -> BYTE SEGDEF (the MAAT law). TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT BYTE PUBLIC 'DATA'
        DB      '%2hd %2hd %2hd %s ',0                        ; 0x2dfb
        DB      '%2hd ',0                                     ; 0x2e0e
        DB      '%hd ',0                                      ; 0x2e14
        DB      '%hd ',0                                      ; 0x2e19
        DB      '%hd ',0                                      ; 0x2e1e
        DB      000h                                           ; 0x2e23
sEmpty2E24 LABEL BYTE
        PUBLIC  sEmpty2E24
        DB      000h                                           ; 0x2e24
        DB      'hello world',0                               ; 0x2e25
        DB      'small ',0                                    ; 0x2e31
        DB      'Times',0                                     ; 0x2e38
        DB      'STOP',0                                      ; 0x2e3e
        DB      'STOP',0                                      ; 0x2e43
sBecomesVisible LABEL BYTE
        PUBLIC  sBecomesVisible
        DB      ' becomes visible ',0                         ; 0x2e48
        DB      ' becomes invisible ',0                       ; 0x2e5a
        DB      '<< %hd %hd %hd >>',0                         ; 0x2e6e
        DB      '%hd %hd %hd',0                               ; 0x2e80
sUpdReq LABEL BYTE
        PUBLIC  sUpdReq
        DB      '*** Update requested before previous is done',0 ; 0x2e8c
        DB      04Eh,06Fh,074h,069h,066h,069h,063h,061h,074h,069h,06Fh,06Eh ; 0x2eb9
        DB      020h,077h,06Fh,06Eh,027h,074h,020h,068h,061h,070h,070h,065h ; 0x2ec5
        DB      06Eh,020h,02Dh,020h,075h,070h,064h,061h,074h,065h,020h,063h ; 0x2ed1
        DB      06Fh,075h,06Eh,074h,020h,069h,073h,020h,07Ah,065h,072h,06Fh ; 0x2edd
        DB      021h,000h                                      ; 0x2ee9
        DB      '*** No update was requested!',0              ; 0x2eeb
        DB      '*** Update requested before previous is done',0 ; 0x2f08
        DB      '*** No update was requested!',0              ; 0x2f35
        DB      'Trouble with StopSpeech',0                   ; 0x2f52
        DB      '*** Update requested before previous is done',0 ; 0x2f6a
        DB      '*** No update was requested!',0              ; 0x2f97
        DB      '*** Update requested before previous is done',0 ; 0x2fb4
        DB      '*** No update was requested!',0              ; 0x2fe1
        DB      '*** More updates are done than were requested!',0 ; 0x2ffe
        DB      '*** Update requested before previous is done',0 ; 0x302d
        DB      '*** No update was requested!',0              ; 0x305a
        DB      '*** Update requested before previous is done',0 ; 0x3077
        DB      '*** No update was requested!',0              ; 0x30a4
        DB      041h,074h,074h,065h,06Dh,070h,074h,020h,074h,06Fh,020h,073h ; 0x30c1
        DB      070h,065h,061h,06Bh,020h,061h,06Eh,020h,065h,06Dh,070h,074h ; 0x30cd
        DB      079h,020h,073h,074h,072h,069h,06Eh,067h,021h,00Ah,054h,068h ; 0x30d9
        DB      069h,073h,020h,077h,069h,06Ch,06Ch,020h,063h,061h,075h,073h ; 0x30e5
        DB      065h,020h,063h,062h,020h,063h,06Fh,06Eh,074h,069h,06Eh,075h ; 0x30f1
        DB      069h,074h,079h,020h,066h,061h,069h,06Ch,075h,072h,065h,021h ; 0x30fd
        DB      000h                                           ; 0x3109
        DB      'Trouble with PrepareToSpeakText',0           ; 0x310a
        DB      'Trouble with Speak',0                        ; 0x312a
        DB      '*** No update was requested!',0              ; 0x313d
        DB      '*** Update requested before previous is done',0 ; 0x315a
        DB      '*** No update was requested!',0              ; 0x3187
        DB      '*** Update requested before previous is done',0 ; 0x31a4
        DB      '*** No update was requested!',0              ; 0x31d1
        DB      '*** Update requested before previous is done',0 ; 0x31ee
        DB      '*** No update was requested!',0              ; 0x321b
        DB      '*** Update requested before previous is done',0 ; 0x3238
        DB      '*** No update was requested!',0              ; 0x3265
        DB      '*** Update requested before previous is done',0 ; 0x3282
        DB      '*** No update was requested!',0              ; 0x32af
        DB      '*** Update requested before previous is done',0 ; 0x32cc
        DB      '*** No update was requested!',0              ; 0x32f9
        DB      '*** Update requested before previous is done',0 ; 0x3316
        DB      '*** No update was requested!',0              ; 0x3343
        DB      '*** Update requested before previous is done',0 ; 0x3360
        DB      '*** No update was requested!',0              ; 0x338d
        DB      '*** Update requested before previous is done',0 ; 0x33aa
        DB      '*** No update was requested!',0              ; 0x33d7
        DB      '*** Update requested before previous is done',0 ; 0x33f4
        DB      '*** No update was requested!',0              ; 0x3421
        DB      '*** Update requested before previous is done',0 ; 0x343e
        DB      '*** No update was requested!',0              ; 0x346b
        DB      '*** Update requested before previous is done',0 ; 0x3488
        DB      '*** No update was requested!',0              ; 0x34b5
        DB      '*** Update requested before previous is done',0 ; 0x34d2
        DB      '*** No update was requested!',0              ; 0x34ff
        DB      '*** Update requested before previous is done',0 ; 0x351c
        DB      '*** No update was requested!',0              ; 0x3549
        DB      '*** Update requested before previous is done',0 ; 0x3566
        DB      '*** No update was requested!',0              ; 0x3593
        DB      '*** Update requested before previous is done',0 ; 0x35b0
        DB      '*** No update was requested!',0              ; 0x35dd
        DB      '*** Update requested before previous is done',0 ; 0x35fa
        DB      '*** No update was requested!',0              ; 0x3627
aData3644 LABEL BYTE
        PUBLIC  aData3644
        DB      001h,054h,069h,06Dh,065h,073h,000h,04Dh,061h,072h,06Bh,065h ; 0x3644
        DB      072h,046h,065h,06Ch,074h,054h,068h,069h,06Eh,02Dh,050h,06Ch ; 0x3650
        DB      061h,069h,06Eh,000h                            ; 0x365c
_DATA   ENDS
DGROUP  GROUP _DATA
        END
