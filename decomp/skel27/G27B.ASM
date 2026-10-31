; G27B.ASM - in-band gap stub: span [0x07e6,0x0c6a) = 1156 B (starts at
; the word-aligned end of MNE075A; target span raw end 0x07e5 is odd).
; Covers unnamed fns 0x07e5, 0x0871, 0x0982 (seg27-finish sec.5).
; SCAFFOLD: retires as those drafts land.
        .286
SEG27   SEGMENT WORD PUBLIC 'CODE'
        DB 1156 dup(0CBh)               ; retf fill - never called
SEG27   ENDS
        END
