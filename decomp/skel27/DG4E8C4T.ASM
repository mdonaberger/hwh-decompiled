; DG4E8C4T.ASM - DGROUP G8 re-cut of DG4E8CT: the timezone block:
; 'PF', TZ, 'EST', 'EDT' + the zone binary head (spec block 36).
; [0x4e8c,0x4eb4) = 40 B of MAIN16.DLL ord 57, bytes verbatim.
; DG4E8CT's last 4 B ([0x4eb4,0x4eb8) = `26 16 00 00`) are C0D's _FPSEG
; (__FPVector dd 001626h) - TLINK's DGROUP class law places _FPSEG after
; the last _DATA contribution; the G8 _DATA chain ends at 0x4eb4, so the
; FPSEG must carry the target bytes there (C0DG.ASM fix, this edit set).
; RETIREMENT: retires when the locale/time TU compiles; DG4E8CT retires
; from the LINK at G8 (stays compiled for OBJ-truth, the DG41A4T law).
; Start EVEN. TASM /ml /t.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      050h,046h,000h,000h,001h,000h,054h,05Ah,000h,045h,053h,054h ; 0x4e8c
        DB      000h,045h,044h,054h,000h,000h,000h,000h,000h,000h,076h,002h ; 0x4e98
        DB      04Dh,036h,024h,004h,047h,007h,03Fh,007h,05Ah,036h,05Ah,036h ; 0x4ea4
        DB      05Ah,036h,000h,002h                                         ; 0x4eb0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
