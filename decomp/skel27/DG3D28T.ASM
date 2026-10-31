; DG3D28T.ASM - the DGROUP-stage cell for block 16: the _matherr reason
; table (6 REAL self records) + the reason strings. RE-CUT 2026-10-23
; (ticket 002-r1, manifest 001-s1-fpconv sec.D): the cell SHRINKS to
; [0x3d28,0x3d6c) = 68 B - the 180 B of matherr support data that used
; to follow the strings is now carried by the lane-3 MATHWL member OBJs
; themselves (the D-halves land [0x3d6c,0x3e20) via S27CUT-A.RSP:
; S1FPSCND/S1FPMTHD/S1FPSQTD/S1FPP10T), and the [0x3e20,0x3e2a) tail
; mints as DG3E20T.ASM. Without the re-cut the members' data
; double-lands and the closed DGROUP breaks (manifest 001 risk 1).
;
; STRUCTURE (all offsets = target DGROUP):
;   [0x3d28,0x3d40)  24 B  6 far-pointer slots -> the six reason strings
;                          below; LANDED as real `DD FAR PTR` (the DT27
;                          self-ref law; one st3 POINTER record per slot,
;                          t1=57, t2 = 0x3d40,0x3d47,0x3d4c,0x3d55,0x3d5f,
;                          0x3d65) - the target image keeps ff ff 00 00
;                          placeholders, the loader patches both words.
;   [0x3d40,0x3d6b)  43 B  'DOMAIN','SING','OVERFLOW','UNDERFLOW','TLOSS',
;                          'PLOSS' + NULs (the RTL _matherr reason spellings)
;   [0x3d6b,0x3d6c)   1 B  the 00 pad byte (target-verbatim; the member
;                          data halves butt at 0x3d6c - the float +-inf/
;                          qNaN consts open S1FPSCND there).
;   (ex-[0x3d6b,0x3e2a) support data: NOW the members' own DGROUP -
;   measured: S1FPMTH1's __mathwhy demand is additive with addends
;   -2/-4 onto DGROUP 0x3d28 (shipped words 0x3d26/0x3d24), so the
;   reason-table start IS the demand target; the data half references
;   (0x3d6c base, addends 0/4/8/12/16) self-resolve from the members'
;   SEGDEFs in RSP order.)
;
; WIRING (S27CUT-A.RSP D-group, manifest 001 sec.D): DG3D28T.OBJ
; S1FPSCND.OBJ S1FPMTHD.OBJ S1FPSQTD.OBJ S1FPP10T.OBJ DG3E20T.OBJ, then
; DG3E2AT unchanged. 68 B even (0x3d6c).
;
; SEGMENT: _DATA WORD USE16 PUBLIC 'DATA' in DGROUP. TASM /ml /t.
; Labels local except __mathwhy (PUBLIC - the lane-3 demand provider,
; manifest 001 sec.E; the 6 DD targets resolve in-module).
;
; T1 TAIL RE-HOME (009-m16-ladder, wired 20261027-1100, lane T1Wiring):
; the ex-DG3CCDT tail aData3D04 [0x3d04,0x3d08) + __huge_dble
; [0x3d08,0x3d28) is PREPENDED below, verbatim bytes + publics. Why:
; DG3CCDT retires to its pre-Times piece (ends 0x3cfc) and O53T32Z's
; seat fills [0x3cfc,0x3d04); TLINK contributions are contiguous per
; module, so this module - RSP-positioned right after Z - carries the
; tail. 0x3d04 is even: the WORD SEGDEF pads nothing, the module's own
; content keeps its exact offsets (__mathwhy stays 0x3d28), and the
; aData3D04/__huge_dble publics land offset-identical. obj_gate range
; 0x3d04-0x3d6c, 0 drift. Readout 028.

        .286

_DATA   SEGMENT WORD PUBLIC 'DATA'

; ===== [0x3d04,0x3d28) the ex-DG3CCDT tail (T1 re-home; verbatim)
aData3D04 LABEL BYTE
        PUBLIC  aData3D04
        DB      0FFh,0FFh,07Fh,07Fh                           ; 0x3d04
        PUBLIC  __huge_dble
__huge_dble LABEL BYTE                                 ; DGROUP 0x3d08
        DB      0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0EFh,07Fh ; 0x3d08 (DBL_MAX)
        DB      0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FEh,07Fh ; 0x3d10
        DB      000h,000h                                      ; 0x3d1a
        DB      0C0h,07Fh                                      ; 0x3d1c
        DB      000h,000h,000h,000h,000h,000h,000h             ; 0x3d1e
        DB      080h,001h,000h                                 ; 0x3d25

; ===== [0x3d28,0x3d40) the 6-slot reason-string table (REAL self records)
        PUBLIC  __mathwhy
__mathwhy LABEL WORD
        DD      FAR PTR sDOMAIN                          ; 0x3d28 [0] LANDED st3 t1=57 -> 0x3d40
        DD      FAR PTR sSING                            ; 0x3d2c [1] LANDED st3 t1=57 -> 0x3d47
        DD      FAR PTR sOVERFLOW                        ; 0x3d30 [2] LANDED st3 t1=57 -> 0x3d4c
        DD      FAR PTR sUNDERFLOW                       ; 0x3d34 [3] LANDED st3 t1=57 -> 0x3d55
        DD      FAR PTR sTLOSS                           ; 0x3d38 [4] LANDED st3 t1=57 -> 0x3d5f
        DD      FAR PTR sPLOSS                           ; 0x3d3c [5] LANDED st3 t1=57 -> 0x3d65
; ===== [0x3d40,0x3d6b) the six _matherr reason strings
sDOMAIN     DB      'DOMAIN',00h                             ; 0x3d40 (7 B)
sSING       DB      'SING',00h                               ; 0x3d47 (5 B)
sOVERFLOW   DB      'OVERFLOW',00h                           ; 0x3d4c (9 B)
sUNDERFLOW  DB      'UNDERFLOW',00h                          ; 0x3d55 (10 B)
sTLOSS      DB      'TLOSS',00h                              ; 0x3d5f (6 B)
sPLOSS      DB      'PLOSS',00h                              ; 0x3d65 (6 B)
; ===== [0x3d6b,0x3d6c) the post-string pad byte (member halves butt 0x3d6c)
        DB      000h                                     ; 0x3d6b
_DATA   ENDS
DGROUP  GROUP _DATA

        END
