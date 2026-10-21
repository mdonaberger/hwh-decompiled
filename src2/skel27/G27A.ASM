; G27A.ASM - in-band gap stub: target span [0x0000,0x06d8) = 1752 B.
; Covers: EH-gap [0x0000,0x0048) + unnamed fns 0x0048,0x011a,0x01d9,
; 0x025c,0x036c,0x03d9,0x042f,0x044a,0x04c4,0x0596,0x0655 (seg27-finish
; 2026-10-20 sec.5 inventory). SCAFFOLD: retires as those drafts land.
        .286
SEG27   SEGMENT WORD PUBLIC 'CODE'
        DB 1752 dup(0CBh)               ; retf fill - never called
SEG27   ENDS
        END
