; HA2DE8.ASM - HH16 ord-41 (SEG41C) variant of src2/skel27/TA2DE8.ASM
; [0x0a2d,0x0ae8) 187 B. Ticket 003-task-skel43-widen (org 20261022-2100,
; lane Skel43Widen).
; DB-VERBATIM RE-RENDER of the mnemonic source (the ASM-mode gate law):
; bytes = M16-56 target with the 14 farm twin DGROUP immediates bound to
; HH16's values (statics 0x4c34..0x4c3e -> 0x4dee..0x4df8, delta +0x1ba;
; re-measured this session). Zero far calls, zero labels (pure code;
; TA2DE8 is post-boot obj_gate-OBJ GATED 0).
        .286

; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG41C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG41C

        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 002h, 056h, 057h, 0A1h, 0EEh, 04Dh, 089h, 046h, 0FEh, 08Bh ; 0x0a2d; TWIN HH16 0x4DEE bound (M16 0x4C34)
        DB 046h, 006h, 0A3h, 0EEh, 04Dh, 08Bh, 046h, 0FEh, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh, 045h, 055h, 08Bh ; 0x0a3d; TWIN HH16 0x4DEE bound (M16 0x4C34)
        DB 0ECh, 083h, 0ECh, 002h, 056h, 057h, 0A1h, 0F0h, 04Dh, 089h, 046h, 0FEh, 08Bh, 046h, 006h, 0A3h ; 0x0a4d; TWIN HH16 0x4DF0 bound (M16 0x4C36)
        DB 0F0h, 04Dh, 08Bh, 046h, 0FEh, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh, 045h, 055h, 08Bh, 0ECh, 083h, 0ECh ; 0x0a5d; TWIN HH16 0x4DF0 bound (M16 0x4C36)
        DB 002h, 056h, 057h, 0A1h, 0F2h, 04Dh, 089h, 046h, 0FEh, 08Bh, 046h, 006h, 0A3h, 0F2h, 04Dh, 08Bh ; 0x0a6d; TWIN HH16 0x4DF2 bound (M16 0x4C38)
        DB 046h, 0FEh, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh, 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 002h, 056h, 057h ; 0x0a7d
        DB 0A1h, 0F4h, 04Dh, 089h, 046h, 0FEh, 08Bh, 046h, 006h, 0A3h, 0F4h, 04Dh, 08Bh, 046h, 0FEh, 05Fh ; 0x0a8d; TWIN HH16 0x4DF4 bound (M16 0x4C3A)
        DB 05Eh, 0C9h, 04Dh, 0CBh, 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 002h, 056h, 057h, 0A1h, 0F6h, 04Dh ; 0x0a9d; TWIN HH16 0x4DF6 bound (M16 0x4C3C)
        DB 089h, 046h, 0FEh, 08Bh, 046h, 006h, 0A3h, 0F6h, 04Dh, 083h, 03Eh, 0F6h, 04Dh, 000h, 075h, 006h ; 0x0aad; TWIN HH16 0x4DF6 bound (M16 0x4C3C)
        DB 0C7h, 006h, 0F6h, 04Dh, 001h, 000h, 08Bh, 046h, 0FEh, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh, 045h, 055h ; 0x0abd; TWIN HH16 0x4DF6 bound (M16 0x4C3C)
        DB 08Bh, 0ECh, 083h, 0ECh, 002h, 056h, 057h, 0A1h, 0F8h, 04Dh, 089h, 046h, 0FEh, 08Bh, 046h, 006h ; 0x0acd; TWIN HH16 0x4DF8 bound (M16 0x4C3E)
        DB 0A3h, 0F8h, 04Dh, 08Bh, 046h, 0FEh, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x0add; TWIN HH16 0x4DF8 bound (M16 0x4C3E)
SEG41C  ENDS
        END
