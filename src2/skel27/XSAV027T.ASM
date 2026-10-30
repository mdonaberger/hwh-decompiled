; XSAV027T.ASM - the trimmed SETARGV0 twin (Surg57B16, readout 020): the
; _DATA 31 B side + __argv0 public only; the _INIT_/_EXIT_ 6+6 B sides
; retire into surgery carriers S57Q2 (s3 lead) / S57Q4 (s2) / S57Q5 (the
; F06X tail moves too - DG4F06XT retires). EXTDEF census kept verbatim
; (GETMODULEFILENAME/__errorExitBox/__hInstance stay declared, no
; fixups). RSP slot kept. Labels LABEL BYTE (obj_gate ASM-mode allowlist + TASM).
; TASM /ml /t.
        .286
        EXTRN   GETMODULEFILENAME:FAR
        EXTRN   __errorExitBox:FAR
        EXTRN   __hInstance:FAR
_DATA   SEGMENT WORD PUBLIC 'DATA'
__argv0 LABEL BYTE
        DB      000h, 000h    ; _DATA+0x00 (0x4a9c)
xa0d02 LABEL BYTE
        DB      000h, 000h    ; _DATA+0x02
xa0d04 LABEL BYTE
        DB      04Fh        ; _DATA+0x04
        DB      075h, 074h, 020h, 06Fh, 066h, 020h, 06Dh, 065h, 06Dh, 06Fh, 072h, 079h, 020h, 069h, 06Eh, 020h, 05Fh, 073h, 065h, 074h, 061h, 072h, 067h, 076h, 030h, 000h    ; _DATA+0x05..0x1e
_DATA   ENDS
DGROUP  GROUP _DATA
        PUBLIC  __argv0
        END
