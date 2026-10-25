; XEXIT27.ASM - the EXIT.OBJ TASM twin (Q3, ticket
; 002-o53-resid, org run 20261024-1600). Byte-exact
; re-authoring of the vendor module's LEDATA (211 B SEG53C
; + 14 B _DATA), generator-verified against the vendor OBJ
; (read-only .vm/work/SKEL27/OBJ/EXIT.OBJ) with the three
; iso deltas: the _DATA trio self-POINTERs re-target the
; S1HEAPE stub @Op1_48ea$qnv (iso 1:0x48ea x3) so ord-57's
; 0x4a6e/72/76 rows leave the vendor self-fixup form; the
; OFFSET class folds at TLINK exactly as the vendor's did
; (destructed 0x4a7a, trio 0x4a6e/72/76, __atexitcnt
; 0x4a6c, __atexittbl 0x4f0e, __hInstance 0x3b); BASE
; (own-_DATA) + POINTER (EXTDEF) rows keep the 12 kept
; lot records identical; __CG_QUIET stays the one
; undefined EXTDEF (the vendor was its only provider).
; Publics, offsets and merge slots are the vendor's (RSP
; swap in place). TASM /ml /t.
        .286
        EXTRN   GETMODULEUSAGE:FAR
        EXTRN   __atexitcnt:FAR
        EXTRN   __atexittbl:FAR
        EXTRN   __hInstance:FAR
        EXTRN   __terminate:FAR
        EXTRN   __cleanup:FAR
        EXTRN   __checknull:FAR
        EXTRN   __restorezero:FAR
        EXTRN   __CG_QUIET:FAR
        EXTRN   @Op1_48ea$qnv:FAR
_DATA   SEGMENT WORD PUBLIC 'DATA'
__exitbuf       DD      FAR PTR @Op1_48ea$qnv    ; _DATA+0x00 (0x4a6e) iso stub trio
__exitfopen     DD      FAR PTR @Op1_48ea$qnv    ; _DATA+0x04 (0x4a72)
__exitopen      DD      FAR PTR @Op1_48ea$qnv    ; _DATA+0x08 (0x4a76)
destructed      DW      00000h            ; _DATA+0x0c (0x4a7a) static int destructed
_DATA   ENDS
SEG53C  SEGMENT WORD PUBLIC 'CODE'
        DB      0B8h    ; 0x0000 (1 B)
        DW      SEG _DATA    ; 0x0001
        DB      045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 01Fh, 05Dh, 04Dh, 0CBh, 055h, 08Bh, 0ECh, 056h, 08Bh, 076h, 008h    ; 0x0003 (18 B)
        CALL    FAR PTR __CG_QUIET    ; 0x0015
        DB      00Bh, 0F6h, 075h, 044h, 08Ch, 0D8h, 08Ch, 0D2h, 03Bh, 0C2h, 074h, 015h, 0FFh, 036h    ; 0x001a (14 B)
        DW      OFFSET __hInstance    ; 0x0028
        CALL    FAR PTR GETMODULEUSAGE    ; 0x002a
        DB      03Dh, 001h, 000h, 07Fh, 02Eh, 083h, 03Eh    ; 0x002f (7 B)
        DW      OFFSET destructed    ; 0x0036
        DB      000h, 075h, 027h, 0C7h, 006h    ; 0x0038 (5 B)
        DW      OFFSET destructed    ; 0x003d
        DB      001h, 000h, 0EBh, 00Fh, 0FFh, 00Eh    ; 0x003f (6 B)
        DW      OFFSET __atexitcnt    ; 0x0045
        DB      08Bh, 01Eh    ; 0x0047 (2 B)
        DW      OFFSET __atexitcnt    ; 0x0049
        DB      0C1h, 0E3h, 002h, 0FFh, 09Fh    ; 0x004b (5 B)
        DW      OFFSET __atexittbl    ; 0x0050
        DB      083h, 03Eh    ; 0x0052 (2 B)
        DW      OFFSET __atexitcnt    ; 0x0054
        DB      000h, 075h, 0EAh    ; 0x0056 (3 B)
        CALL    FAR PTR __cleanup    ; 0x0059
        DB      0FFh, 01Eh    ; 0x005e (2 B)
        DW      OFFSET __exitbuf    ; 0x0060
        CALL    FAR PTR __restorezero    ; 0x0062
        CALL    FAR PTR __checknull    ; 0x0067
        DB      083h, 07Eh, 006h, 000h, 075h, 015h, 00Bh, 0F6h, 075h, 008h, 0FFh, 01Eh    ; 0x006c (12 B)
        DW      OFFSET __exitfopen    ; 0x0078
        DB      0FFh, 01Eh    ; 0x007a (2 B)
        DW      OFFSET __exitopen    ; 0x007c
        DB      0FFh, 076h, 004h    ; 0x007e (3 B)
        CALL    FAR PTR __terminate    ; 0x0081
        DB      059h, 05Eh, 05Dh, 0C2h, 006h, 000h    ; 0x0086 (6 B)
_exit:
        DB      0B8h    ; 0x008c (1 B)
        DW      SEG _DATA    ; 0x008d
        DB      045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 06Ah, 000h, 06Ah, 000h, 0FFh, 076h, 006h, 0E8h, 06Eh, 0FFh, 01Fh, 05Dh, 04Dh, 0CBh    ; 0x008f (21 B)
__exit:
        DB      0B8h    ; 0x00a4 (1 B)
        DW      SEG _DATA    ; 0x00a5
        DB      045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 06Ah, 001h, 06Ah, 000h, 0FFh, 076h, 006h, 0E8h, 056h, 0FFh, 01Fh, 05Dh, 04Dh, 0CBh    ; 0x00a7 (21 B)
__c_exit:
        DB      0B8h    ; 0x00bc (1 B)
        DW      SEG _DATA    ; 0x00bd
        DB      045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 06Ah, 001h, 06Ah, 001h, 06Ah, 000h, 0E8h, 03Fh, 0FFh, 01Fh, 05Dh, 04Dh, 0CBh    ; 0x00bf (20 B)
SEG53C  ENDS
DGROUP  GROUP _DATA
        PUBLIC  __exitbuf, __exitfopen, __exitopen
        PUBLIC  _exit, __exit, __c_exit
        END
