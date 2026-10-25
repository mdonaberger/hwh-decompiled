; DG24F9T.ASM - DGROUP wall-2a carrier: pose/stage-engine strings (spec block 6 head, 'offstage character' family, ActionSequence::runStage consumers).
; [0x24f9,0x2c90) = 1943 B of MAIN16.DLL ord 57, bytes verbatim
; (ticket 002-task-dgroup-wall2a, org run 20261022-1753, 2026-10-22).
; ONE cell: the run walk shows NO zero seam >= 8 B in the range (largest
; zero run 4 B), so there is no seam to cut at.
;
; RETIREMENT DISPOSITION (the DG3D28T law): staged period-TASM carrier for
; the app TUs whose _DATA lands here (the pose/stage-engine diagnostics
; TUs); when the owning BCC TUs compile (spec sec.8 step 3, the decomp
; owner map), their data replaces this cell at the same slot and DG24F9T
; retires. ZERO fixup records originate here: measured, ord 57 has NO
; record with site offset in [0x24f9,0x2c90) - the 13 ladder
; P-cells start at 0x2c90, inside DG2C90T. The 507 consumer records are
; all st2 OFFSET from 17 app segments (o9..o47), no ord-27 debt rows.
;
; UNLOCK PUBLICS (labels only at the 10 t2s the 507 records hit):
;   0x26f0  aData26F0      81 recs (o36:6 o37:57 o38:18): DWORD pair 11,11 table head (the MarkerFeltThin font block)
;   0x28ee  sDynArrayRange 59 recs (o13:2 o14:2 o28:3 o38:52): 'Index out of range in DynArray::operator[]'
;   0x2944  sPlay          11 recs (o39:11): 'Play'
;   0x2958  sEmpty2958     121 recs (o9:1 o14:1 o36:1 o40:37 o41:81): empty string inside the '\'/Times cluster
;   0x2a6e  sGetPrecToken  47 recs (o41:1 o42:46): 'if(mightBeThis==nil) in getPreceedingToken()'
;   0x2c14  sUsync1        70 recs (o14:1 o18:1 o41:3 o43:15 o44:50): ' {{usync 1}} '
;   0x2c3a  sMaintainChar  20 recs (o41:1 o45:19): 'unexpected token type in maintainCharcter()'
;   0x2c66  sMx            21 recs (o45:10 o46:11): 'MX: '
;   0x2c88  sQqq           12 recs (o13:1 o14:1 o46:10): '???'
;   0x2c8c  sEmpty2C8C     65 recs (o14:1 o36:1 o41:1 o47:62): empty string, the 4-B zero tail before the ord-47 ladder
;
; WIRING: slot BEFORE DG2C90T.OBJ in S27CUT-A.RSP (the link-order law,
; dgroup-main16-spec sec.8: C0D -> wall TUs -> DG2C90T ladder). Erases the
; 0x24f9 TLINK parity pad: DG2C90T returns to its FINAL even 0x2c90.
; Start ODD -> BYTE SEGDEF (the MAAT law). TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT BYTE PUBLIC 'DATA'
        DB      'Trying to set the position of an offstage character',0 ; 0x24f9
        DB      'Trying to set the Orientation of an offstage character',0 ; 0x252d
        DB      'Trying to set the pose of an offstage character',0 ; 0x2564
        DB      'Trying to set the mood of an offstage character',0 ; 0x2594
        DB      'Trying to put an onstage character onstage',0 ; 0x25c4
        DB      'Trying to take an offstage character offstage',0 ; 0x25ef
        DB      '<< %2hd %2hd %2hd',0                         ; 0x261d
        DB      ' %2hd',0                                     ; 0x262f
        DB      ' %3hd %3hd %2hd %2hd %2hd',0                 ; 0x2635
        DB      ' >>',0                                       ; 0x264f
        DB      'The ',0                                      ; 0x2653
        DB      '. ',0                                        ; 0x2658
        DB      '. ',0                                        ; 0x265b
        DB      'SCENE: ',0                                   ; 0x265e
        DB      'Times',0                                     ; 0x2666
        DB      '. ',0                                        ; 0x266c
        DB      'Times',0                                     ; 0x266f
        DB      'SCENE',0                                     ; 0x2675
        DB      '%2hd %2hd %2hd',0                            ; 0x267b
        DB      '%hd ',0                                      ; 0x268a
        DB      '%hd ',0                                      ; 0x268f
        DB      '%hd ',0                                      ; 0x2694
        DB      '%hd ',0                                      ; 0x2699
        DB      '%hd ',0                                      ; 0x269e
        DB      '%hd ',0                                      ; 0x26a3
        DB      'No. positions does not match no. onstage chartacters in setting token.',0 ; 0x26a8
        DB      000h                                           ; 0x26ef
aData26F0 LABEL BYTE
        PUBLIC  aData26F0
        DB      00Bh                                           ; 0x26f0
        DB      000h,000h,000h                                 ; 0x26f1
        DB      00Bh                                           ; 0x26f4
        DB      000h,000h,000h                                 ; 0x26f5
        DB      'MarkerFeltThin-Plain',0                      ; 0x26f8
        DB      'More active characters than the stage can handle.',0 ; 0x270d
        DB      'Trying to set the pose of a nil character',0 ; 0x273f
        DB      'Trying to set the orientation of a nil character',0 ; 0x2769
        DB      'Trying to set the mood of a nil character',0 ; 0x279a
        DB      'Trying perform an action with a nil character',0 ; 0x27c4
        DB      'Trying perform an action with a nil character',0 ; 0x27f2
        DB      'Trying perform an action with a nil character',0 ; 0x2820
        DB      'Trying perform a move with a nil character',0 ; 0x284e
        DB      'Trying perform a flip with a nil character',0 ; 0x2879
        DB      'Trying to set the pose of a nil character',0 ; 0x28a4
        DB      000h,000h                                      ; 0x28ce
        DB      'Trying update a nil character',0             ; 0x28d0
sDynArrayRange LABEL BYTE
        PUBLIC  sDynArrayRange
        DB      'Index out of range in DynArray::operator[]',0 ; 0x28ee
        DB      'Attempt to insert beyond end of DynArray.',0 ; 0x2919
        DB      000h                                           ; 0x2943
sPlay LABEL BYTE
        PUBLIC  sPlay
        DB      'Play',0                                      ; 0x2944
        DB      'Play',0                                      ; 0x2949
        DB      'Silence',0                                   ; 0x294e
        DB      05Ch                                           ; 0x2956
        DB      000h                                           ; 0x2957
sEmpty2958 LABEL BYTE
        PUBLIC  sEmpty2958
        DB      000h,000h                                      ; 0x2958
        DB      'Times',0                                     ; 0x295a
        DB      'defaultCharacter == nil in getCurrentCharacter',0 ; 0x2960
        DB      'defaultSettingTkn == nil in getCurrentCharacter',0 ; 0x298f
        DB      'defaultCharacter == nil in load',0           ; 0x29bf
        DB      'defaultCharacter == nil in demo',0           ; 0x29df
        DB      'Trouble with PrepareToSpeakText',0           ; 0x29ff
        DB      'Trouble with Speak',0                        ; 0x2a1f
        DB      'Trouble with StopSpeech',0                   ; 0x2a32
        DB      'Hollywood High - ',0                         ; 0x2a4a
        DB      'Hollywood High - ',0                         ; 0x2a5c
sGetPrecToken LABEL BYTE
        PUBLIC  sGetPrecToken
        DB      'if(mightBeThis==nil) in getPreceedingToken()',0 ; 0x2a6e
        DB      'if(mightBeThis==nil) in getFollowingToken()',0 ; 0x2a9b
        DB      'token is not in textbuffer see getPosition()',0 ; 0x2ac7
        DB      00Dh,000h,00Dh,000h,00Dh                       ; 0x2af4
        DB      000h,000h                                      ; 0x2af9
        DB      020h                                           ; 0x2afb
        DB      000h,000h                                      ; 0x2afc
        DB      00Dh,000h,00Dh,000h,00Dh,000h,00Dh,000h,041h,074h,074h,065h ; 0x2afe
        DB      06Dh,070h,074h,020h,074h,06Fh,020h,069h,06Eh,073h,065h,072h ; 0x2b0a
        DB      074h,020h,061h,020h,06Eh,069h,06Ch,020h,074h,06Fh,06Bh,065h ; 0x2b16
        DB      06Eh,020h,069h,06Eh,020h,053h,068h,06Fh,077h,03Ah,03Ah,069h ; 0x2b22
        DB      06Eh,073h,065h,072h,074h,054h,06Fh,06Bh,065h,06Eh,047h,065h ; 0x2b2e
        DB      06Eh,065h,072h,061h,06Ch,000h,069h,06Eh,064h,065h,078h,020h ; 0x2b3a
        DB      074h,06Fh,020h,062h,069h,067h,020h,069h,06Eh,020h,061h,064h ; 0x2b46
        DB      06Ah,075h,073h,074h,054h,06Fh,06Bh,065h,06Eh,054h,065h,078h ; 0x2b52
        DB      074h,000h,06Eh,06Fh,06Eh,061h,063h,074h,069h,076h,065h,020h ; 0x2b5e
        DB      063h,068h,072h,061h,063h,074h,065h,072h,020h,069h,06Eh,020h ; 0x2b6a
        DB      073h,063h,065h,06Eh,065h,074h,06Fh,06Bh,065h,06Eh,000h,06Eh ; 0x2b76
        DB      06Fh,06Eh,061h,063h,074h,069h,076h,065h,020h,063h,068h,072h ; 0x2b82
        DB      061h,063h,074h,065h,072h,020h,069h,06Eh,020h,073h,063h,065h ; 0x2b8e
        DB      06Eh,065h,074h,06Fh,06Bh,065h,06Eh,020h,040h,065h,045h,078h ; 0x2b9a
        DB      069h,074h,054h,06Bh,06Eh,054h,079h,070h,065h,000h,06Eh,06Fh ; 0x2ba6
        DB      06Eh,061h,063h,074h,069h,076h,065h,020h,063h,068h,072h,061h ; 0x2bb2
        DB      063h,074h,065h,072h,020h,069h,06Eh,020h,073h,063h,065h,06Eh ; 0x2bbe
        DB      065h,074h,06Fh,06Bh,065h,06Eh,020h,040h,065h,045h,078h,069h ; 0x2bca
        DB      074h,054h,06Bh,06Eh,054h,079h,070h,065h,000h,06Eh,06Fh,06Eh ; 0x2bd6
        DB      061h,063h,074h,069h,076h,065h,020h,063h,068h,072h,061h,063h ; 0x2be2
        DB      074h,065h,072h,020h,069h,06Eh,020h,073h,063h,065h,06Eh,065h ; 0x2bee
        DB      074h,06Fh,06Bh,065h,06Eh,020h,040h,065h,043h,068h,061h,072h ; 0x2bfa
        DB      061h,063h,074h,065h,072h,054h,06Bh,06Eh,054h,079h,070h,065h ; 0x2c06
        DB      000h,000h                                      ; 0x2c12
sUsync1 LABEL BYTE
        PUBLIC  sUsync1
        DB      ' {{usync 1}} ',0                             ; 0x2c14
        DB      000h,000h,000h                                 ; 0x2c22
        DB      '. A ',0                                      ; 0x2c25
        DB      000h                                           ; 0x2c2a
        DB      ' {{usync 1}} ',0                             ; 0x2c2b
        DB      000h                                           ; 0x2c39
sMaintainChar LABEL BYTE
        PUBLIC  sMaintainChar
        DB      'unexpected token type in maintainCharcter()',0 ; 0x2c3a
sMx LABEL BYTE
        PUBLIC  sMx
        DB      'MX: ',0                                      ; 0x2c66
        DB      'SFX: ',0                                     ; 0x2c6b
        DB      '<< %hd %hd >>',0                             ; 0x2c71
        DB      '%hd %hd',0                                   ; 0x2c7f
        DB      000h                                           ; 0x2c87
sQqq LABEL BYTE
        PUBLIC  sQqq
        DB      '???',0                                       ; 0x2c88
sEmpty2C8C LABEL BYTE
        PUBLIC  sEmpty2C8C
        DB      000h,000h,000h,000h                            ; 0x2c8c
_DATA   ENDS
DGROUP  GROUP _DATA
        END
