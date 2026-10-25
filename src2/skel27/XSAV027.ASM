; XSAV027.ASM - the SETARGV0.OBJ TASM twin (Q3, ticket
; 002-o53-resid, org run 20261024-1600). Byte-exact
; re-authoring of the vendor module's LEDATA (110 B SEG53C
; + 31 B _DATA + 6 B _INIT_ + 6 B _EXIT_), generator-
; verified against the vendor OBJ (read-only
; .vm/work/SKEL27/OBJ/SETARGV0.OBJ) with the two iso
; deltas: the _INIT_/_EXIT_ self-POINTERs re-target
; @Op1_4ae8$qnv / @Op1_4a7b$qnv (iso 1:0x4ae8 / 1:0x4a7b) so
; ord-57's 0x4ede/0x4f02 rows leave the vendor self-fixup
; form. The argv0 OFFSET class folds at TLINK exactly as
; the vendor's did (0x4a9c/9e/a0); the import/fixed-seg
; POINTER classes keep the 3 kept lot records identical
; (GETMODULEFILENAME alg1 import; _malloc/_free/
; __errorExitBox fold to the fixed seg). Publics, offsets
; and merge slots are the vendor's (RSP swap in place).
; TASM /ml /t.
        .286
        EXTRN   GETMODULEFILENAME:FAR
        EXTRN   _free:FAR
        EXTRN   _malloc:FAR
        EXTRN   __errorExitBox:FAR
        EXTRN   __hInstance:FAR
        EXTRN   @Op1_4ae8$qnv:FAR
        EXTRN   @Op1_4a7b$qnv:FAR
_DATA   SEGMENT WORD PUBLIC 'DATA'
__argv0         DB      000h, 000h    ; _DATA+0x00 (0x4a9c)
xa0d02          DB      000h, 000h    ; _DATA+0x02
xa0d04          DB      04Fh        ; _DATA+0x04
        DB      075h, 074h, 020h, 06Fh, 066h, 020h, 06Dh, 065h, 06Dh, 06Fh, 072h, 079h, 020h, 069h, 06Eh, 020h, 05Fh, 073h, 065h, 074h, 061h, 072h, 067h, 076h, 030h, 000h    ; _DATA+0x05..0x1e
_DATA   ENDS
_INIT_ SEGMENT WORD PUBLIC 'INITDATA'
        DB      001h, 009h    ; _INIT_+0x00 (0x4edc)
        DD      FAR PTR @Op1_4ae8$qnv    ; _INIT_+0x02 (0x4ede) EMITTED (o53resid) -> (1,0x4ae8)
_INIT_ ENDS
_EXIT_ SEGMENT WORD PUBLIC 'EXITDATA'
        DB      001h, 002h    ; _EXIT_+0x00 (0x4f00)
        DD      FAR PTR @Op1_4a7b$qnv    ; _EXIT_+0x02 (0x4f02) EMITTED (o53resid) -> (1,0x4a7b)
_EXIT_ ENDS
SEG53C  SEGMENT WORD PUBLIC 'CODE'
        DB      0B8h    ; 0x0000 (1 B)
        DW      SEG _DATA    ; 0x0001
        DB      045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 06Ah, 051h    ; 0x0003 (9 B)
        CALL    FAR PTR _malloc    ; 0x000c
        DB      059h, 089h, 016h    ; 0x0011 (3 B)
        DW      OFFSET xa0d02    ; 0x0014
        DB      0A3h    ; 0x0016 (1 B)
        DW      OFFSET __argv0    ; 0x0017
        DB      0A1h    ; 0x0019 (1 B)
        DW      OFFSET __argv0    ; 0x001a
        DB      00Bh, 006h    ; 0x001c (2 B)
        DW      OFFSET xa0d02    ; 0x001e
        DB      075h, 00Eh, 06Ah, 003h, 01Eh, 068h    ; 0x0020 (6 B)
        DW      OFFSET xa0d04    ; 0x0026
        CALL    FAR PTR __errorExitBox    ; 0x0028
        DB      083h, 0C4h, 006h, 0FFh, 036h    ; 0x002d (5 B)
        DW      OFFSET __hInstance    ; 0x0032
        DB      0FFh, 036h    ; 0x0034 (2 B)
        DW      OFFSET xa0d02    ; 0x0036
        DB      0FFh, 036h    ; 0x0038 (2 B)
        DW      OFFSET __argv0    ; 0x003a
        DB      06Ah, 050h    ; 0x003c (2 B)
        CALL    FAR PTR GETMODULEFILENAME    ; 0x003e
        DB      01Fh, 05Dh, 04Dh, 0CBh, 0B8h    ; 0x0043 (5 B)
        DW      SEG _DATA    ; 0x0048
        DB      045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 0A1h    ; 0x004a (8 B)
        DW      OFFSET __argv0    ; 0x0052
        DB      00Bh, 006h    ; 0x0054 (2 B)
        DW      OFFSET xa0d02    ; 0x0056
        DB      074h, 010h, 0FFh, 036h    ; 0x0058 (4 B)
        DW      OFFSET xa0d02    ; 0x005c
        DB      0FFh, 036h    ; 0x005e (2 B)
        DW      OFFSET __argv0    ; 0x0060
        CALL    FAR PTR _free    ; 0x0062
        DB      083h, 0C4h, 004h, 01Fh, 05Dh, 04Dh, 0CBh    ; 0x0067 (7 B)
SEG53C  ENDS
DGROUP  GROUP _DATA, _INIT_, _EXIT_
        PUBLIC  __argv0
        END
