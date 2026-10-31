; DG3E20T.ASM - the DGROUP tail mint (ticket 002-r1, manifest
; 001-s1-fpconv sec.D): [0x3e20,0x3e2a) = 10 B DB-verbatim of MAIN16.DLL
; ord 57. Born by the DG3D28T re-cut: the cell shrank to [0x3d28,0x3d6c),
; the lane-3 MATHWL members carry [0x3d6c,0x3e20) themselves, and this
; 10-B tail needs a fresh provider or the closed DGROUP loses 10 B
; (DGROUP 20,886 = minalloc law; corridor_gate prefix FULL).
;
; TARGET BYTES: [0x3e20,0x3e2a) = 00 x10 (verified against the ex-DG3D28T
; tile rows: [0x3e1f]=07Fh then ten 000h; the float +inf is at
; [0x3e1c,0x3e20), inside the member zone).
;
; PROVIDER (001-r1 correction): __huge_dble MOVED to DG3CCDT@0x3d08 -
; the manifest's 0x3e28 spec was wrong (boot-proven: the shipped site
; 0x76b binds 0x3d08); this cell is now pure 10-B filler. The S1FPSCAN
; EXTDEF is fixup-unreferenced (hugeval reads ride thread fixups at
; 0x3e08/0x3e12/0x3e1c inside the member zone) but still resolves via
; DG3CCDT's public - no MATHWL hugeval pull (manifest 001 risk 4).
;
; SEGMENT: _DATA WORD USE16 PUBLIC 'DATA' in DGROUP. TASM /ml /t.

        .286

_DATA   SEGMENT WORD PUBLIC 'DATA'

; ===== [0x3e20,0x3e2a) the post-member tail (target-verbatim)
        DB      000h,000h,000h,000h,000h,000h,000h,000h ; 0x3e20
        DB      000h,000h                               ; 0x3e28
_DATA   ENDS
DGROUP  GROUP _DATA

        END
