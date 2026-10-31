; DG4A7CT.ASM - DGROUP G8 re-cut of DG4A7AT: 'Abnormal program
; termination\r\n' + guards (errexit-class data; spec block 29).
; [0x4a7c,0x4a9c) = 32 B of MAIN16.DLL ord 57, bytes verbatim.
; DG4A7AT's first 2 B ([0x4a7a,0x4a7c), `00 00`) now belong to EXIT.OBJ's
; _DATA static tail (exit.c `static int destructed = 0;` at _DATA+12 -
; measured: cand tail [0x51A6,0x51A8) = the same `00 00` after the trio).
; RETIREMENT: retires when the errexit TU compiles; DG4A7AT retires from
; the LINK at G8 (stays compiled for OBJ-truth, the DG41A4T law).
; Start EVEN. TASM /ml /t.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      041h,062h,06Eh,06Fh,072h,06Dh,061h,06Ch,020h,070h           ; 0x4a7c
        DB      072h,06Fh,067h,072h,061h,06Dh,020h,074h,065h,072h           ; 0x4a88
        DB      06Dh,069h,06Eh,061h,074h,069h,06Fh,06Eh,00Dh,00Ah,000h,000h ; 0x4a94
_DATA   ENDS
DGROUP  GROUP _DATA
        END
