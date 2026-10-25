; H0000E8.ASM - HH16 ord-41 (SEG41C) variant of src2/skel27/T0000E8.ASM
; [0x0000,0x00e8) 232 B. Ticket 003-task-skel43-widen (org 20261022-2100,
; lane Skel43Widen).
; DB-VERBATIM RE-RENDER of the mnemonic source (the ASM-mode gate law):
; bytes = M16-56 target (T0000E8 is post-boot obj_gate-OBJ GATED 0), zero
; twin sites in this span (measured: the 25 ord-41 runs live in the
; cluster+farm spans only); labels at exact offsets; the 4 far calls stay
; mnemonic (9a + 4 masked); EXTRN/PUBLIC/_DATA-DGROUP stub preserved.
        .286

; PROVIDERS (EXTRN demanded by this cell's far calls; the @Op40_*
; names are the EXE-coordinate pins of the SEG40C providers):
        EXTRN   @Op40_3cdd$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op40_3cb6$qnv:FAR
        EXTRN   @Op40_3d4e$qnv:FAR

; the ord-40-band far consumers bind FN00000 at the link;
; zero bytes (label only)
        PUBLIC  FN00000

; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG41C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG41C

FN00000:
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 01Eh, 056h, 057h, 0B8h, 0FFh, 0FFh, 0BBh, 0FFh, 0FFh ; 0x0000
        call    FAR PTR @Op40_3cdd$qnv   ; 0x000f 9a + 4 masked
        DB 08Bh, 046h, 006h, 00Bh, 046h, 008h, 075h, 012h, 06Ah, 004h ; 0x0014
        call    FAR PTR @Op1_402a$qnv   ; 0x001e 9a + 4 masked
        DB 059h, 089h, 056h, 008h, 089h, 046h, 006h, 00Bh, 0C2h, 074h, 01Ah ; 0x0023
L002E:
        DB 0C4h, 05Eh, 00Ah, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h, 0C4h, 05Eh, 006h, 026h, 089h, 057h ; 0x002e
        DB 002h, 026h, 089h, 007h, 026h, 0C4h, 01Fh, 026h, 0FFh, 007h ; 0x003e
L0048:
        call    FAR PTR @Op40_3cb6$qnv   ; 0x0048 9a + 4 masked
        DB 08Bh, 0D8h, 08Eh, 0C2h, 026h, 083h, 007h, 001h, 026h, 083h, 057h, 002h, 000h, 0FFh, 076h, 0E2h ; 0x004d
        call    FAR PTR @Op40_3d4e$qnv   ; 0x005d 9a + 4 masked
        DB 08Bh, 056h, 008h, 08Bh, 046h, 006h, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x0062
XMS56TDS LABEL WORD
        DB 006h, 000h, 003h, 000h, 026h, 000h, 0FFh, 0FFh, 007h, 000h, 02Eh, 000h, 03Ah, 000h, 000h, 000h ; 0x006d
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 002h, 000h, 002h, 000h, 0FFh, 0FFh ; 0x007d
        DB 000h, 000h, 005h, 000h, 03Eh, 000h, 078h, 061h, 06Ch, 06Ch, 06Fh, 063h, 000h, 000h, 0FFh, 0FFh ; 0x008d
        DB 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x009d
        DB 000h, 000h, 004h, 000h, 003h, 000h, 026h, 000h, 0FFh, 0FFh, 003h, 000h, 02Ch, 000h, 030h, 000h ; 0x00ad
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 001h, 000h, 001h, 000h ; 0x00bd
        DB 0FFh, 0FFh, 000h, 000h, 005h, 000h, 034h, 000h, 078h, 06Dh, 073h, 067h, 000h, 000h, 000h, 000h ; 0x00cd
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x00dd
SEG41C  ENDS
        END
