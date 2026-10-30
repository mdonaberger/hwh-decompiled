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
        EXTRN   @Op40_0778$qnv:FAR
        EXTRN   @Op1_4fcd$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR

; the ord-40-band far consumers bind FN00000 at the link;
; zero bytes (label only)
        PUBLIC  FN00000
        PUBLIC  @Op41_00af$qnv
        PUBLIC  @Op41_0000$qnv
        PUBLIC  @Op41_006d$qnv
        PUBLIC  @Op56_0000$qnv

; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG41C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG41C

@Op41_0000$qnv:                         ; = the X2942 provider mint (seg 41 offset 0x0000)
FN00000:
@Op56_0000$qnv:
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 01Eh, 056h, 057h, 0B8h, 0FFh, 0FFh, 0BBh, 0FFh, 0FFh ; 0x0000
        call    FAR PTR @Op40_3cdd$qnv   ; 0x000f 9a + 4 masked
        DB 08Bh, 046h, 006h, 00Bh, 046h, 008h, 075h, 012h, 06Ah, 004h ; 0x0014
        CALL    FAR PTR @Op1_415e$qnv             ; 0x001f 9a +st3 -> (1,0x415e) X2942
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
@Op41_006d$qnv:                          ; = iso 0x006d (the step-2b record-program public)
        DB 006h, 000h, 003h, 000h, 026h, 000h, 0FFh, 0FFh, 007h, 000h, 02Eh, 000h, 03Ah, 000h, 000h, 000h ; 0x006d
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 002h, 000h, 002h, 000h  ; 0x007d
        DD      FAR PTR @Op1_4fcd$qnv             ; 0x008b dd +st3 -> (1,0x4fcd) X2942
        DB 005h, 000h, 03eh, 000h, 078h, 061h, 06ch, 06ch, 06fh, 063h, 000h, 000h  ; 0x008f
        DD      FAR PTR @Op41_00af$qnv            ; 0x009b dd +st3 -> (41,0x00af) X2942
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x009f
        DB 000h, 000h                             ; 0x00ad
@Op41_00af$qnv:                         ; = the X2942 provider mint (seg 41 offset 0x00af)
        DB 004h, 000h, 003h, 000h, 026h, 000h, 0ffh, 0ffh, 003h, 000h, 02ch, 000h, 030h, 000h  ; 0x00af
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 001h, 000h, 001h, 000h ; 0x00bd
        DD      FAR PTR @Op40_0778$qnv            ; 0x00cd dd +st3 -> (40,0x0778) X2942
        DB 005h, 000h, 034h, 000h, 078h, 06dh, 073h, 067h, 000h, 000h, 000h, 000h  ; 0x00d1
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x00dd
SEG41C  ENDS

; UA2 PROVIDER STUB (175 Ruling 3, readout 004-exe-ua2): zero-length
; _TEXT stub - the IN-MODULE SEGDEF whose index datum the seat row's
; fd50 form binds (the injected fd50 restamp: ua2_fix.py / ua2_sites.json).
; TLINK name-merges it into the existing _TEXT physical (ord 1, created
; by C0WH at the RSP head, long before this cell) base-0 and renders
; (2,0,0,1,disp-1) = iso.  NOT a DGROUP member.  No bytes, no publics.
_TEXT   SEGMENT BYTE PUBLIC 'CODE'
_TEXT   ENDS
        END
