; UA2DE8.ASM - UNLOCK ord-41 (SEG41C) variant of src2/skel27/TA2DE8.ASM
; [0x0a2d,0x0ae8) 187 B. Ticket 002-task-unlock41 (org 20261022-2300,
; lane Unlock41).
; DB-VERBATIM RE-RENDER of the mnemonic source (the ASM-mode gate law):
; bytes = M16-56 target with the 14 farm twin DGROUP immediates bound to
; UNLOCK's values (statics 0x4c34..0x4c3e -> 0x4600..0x460a, delta
; -0x634 per the UN ord-43 law; re-measured this session). Zero far
; calls, zero labels (pure code; TA2DE8 is post-boot obj_gate-OBJ
; GATED 0).
        .286

; zero-length DGROUP member + group def (the BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG41C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG41C

        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 002h, 056h, 057h, 0A1h, 000h, 046h, 089h, 046h, 0FEh, 08Bh ; 0x0a2d ; TWIN UN 0x4600 bound (M16 0x4C34)
        DB 046h, 006h, 0A3h, 000h, 046h, 08Bh, 046h, 0FEh, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh, 045h, 055h, 08Bh ; 0x0a3d ; TWIN UN 0x4600 bound (M16 0x4C34)
        DB 0ECh, 083h, 0ECh, 002h, 056h, 057h, 0A1h, 002h, 046h, 089h, 046h, 0FEh, 08Bh, 046h, 006h, 0A3h ; 0x0a4d ; TWIN UN 0x4602 bound (M16 0x4C36)
        DB 002h, 046h, 08Bh, 046h, 0FEh, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh, 045h, 055h, 08Bh, 0ECh, 083h, 0ECh ; 0x0a5d ; TWIN UN 0x4602 bound (M16 0x4C36)
        DB 002h, 056h, 057h, 0A1h, 004h, 046h, 089h, 046h, 0FEh, 08Bh, 046h, 006h, 0A3h, 004h, 046h, 08Bh ; 0x0a6d ; TWIN UN 0x4604 bound (M16 0x4C38) ; TWIN UN 0x4604 bound (M16 0x4C38)
        DB 046h, 0FEh, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh, 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 002h, 056h, 057h ; 0x0a7d
        DB 0A1h, 006h, 046h, 089h, 046h, 0FEh, 08Bh, 046h, 006h, 0A3h, 006h, 046h, 08Bh, 046h, 0FEh, 05Fh ; 0x0a8d ; TWIN UN 0x4606 bound (M16 0x4C3A) ; TWIN UN 0x4606 bound (M16 0x4C3A)
        DB 05Eh, 0C9h, 04Dh, 0CBh, 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 002h, 056h, 057h, 0A1h, 008h, 046h ; 0x0a9d ; TWIN UN 0x4608 bound (M16 0x4C3C)
        DB 089h, 046h, 0FEh, 08Bh, 046h, 006h, 0A3h, 008h, 046h, 083h, 03Eh, 008h, 046h, 000h, 075h, 006h ; 0x0aad ; TWIN UN 0x4608 bound (M16 0x4C3C) ; TWIN UN 0x4608 bound (M16 0x4C3C)
        DB 0C7h, 006h, 008h, 046h, 001h, 000h, 08Bh, 046h, 0FEh, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh, 045h, 055h ; 0x0abd ; TWIN UN 0x4608 bound (M16 0x4C3C)
        DB 08Bh, 0ECh, 083h, 0ECh, 002h, 056h, 057h, 0A1h, 00Ah, 046h, 089h, 046h, 0FEh, 08Bh, 046h, 006h ; 0x0acd ; TWIN UN 0x460A bound (M16 0x4C3E)
        DB 0A3h, 00Ah, 046h, 08Bh, 046h, 0FEh, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x0add ; TWIN UN 0x460A bound (M16 0x4C3E)
SEG41C  ENDS
        END
