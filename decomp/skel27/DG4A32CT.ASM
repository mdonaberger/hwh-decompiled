; DG4A32CT.ASM - DGROUP G8 re-cut of DG4A32T: 58-B binary island between
; _stkovrmsg and the rtl8 atexitcnt/exit trio (spec block 27 tail).
; [0x4a32,0x4a6c) = 58 B of MAIN16.DLL ord 57, bytes verbatim.
; DG4A32T's last 2 B ([0x4a6c,0x4a6e), `00 00`) now belong to ATEXIT.OBJ's
; `int _atexitcnt = 0;` (_DATA 2 B, explicit-zero law measured from the
; source + CWL member) - the cand tail layout (MAP: __atexitcnt adjacent
; before __exitbuf) pins the same adjacency in the target.
; RETIREMENT (the DG3D28T law): retires when the owning TU set covers the
; island; DG4A32T itself retires from the LINK at G8 (stays compiled for
; OBJ-truth/obj_gate regressions, the DG41A4T law).
; Start EVEN. TASM /ml /t.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      050h,075h,072h,065h,020h,076h,069h,072h,074h,075h,061h,06Ch ; 0x4a32
        DB      020h,066h,075h,06Eh,063h,074h,069h,06Fh,06Eh,020h,063h,061h ; 0x4a3e
        DB      06Ch,06Ch,065h,064h,000h,050h,075h,072h,065h,020h,076h,069h ; 0x4a4a
        DB      072h,074h,075h,061h,06Ch,020h,066h,075h,06Eh,063h,074h,069h ; 0x4a56
        DB      06Fh,06Eh,020h,063h,061h,06Ch,06Ch,065h,064h,000h           ; 0x4a62
_DATA   ENDS
DGROUP  GROUP _DATA
        END
