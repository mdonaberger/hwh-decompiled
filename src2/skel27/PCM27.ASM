; PCM27.ASM - the PoseClassMethods positional stub: the band's 29 B
; [0x045f,0x047c). The table sits at a MODULE BOUNDARY (GA025C's five
; functions end at 0x045f; GA04C4's unit-2 module block starts 0x047c),
; so a stub OBJ here pins the seam GA04C4 must land on - without it the
; whole band from 0x045f runs -29 B.
; Content: 7 far entries {s26:1068, NULL, 036c, 03d9, 042f, s7:03ae,
; 044a} (gap-tickets sec.2.3). The four intra-band entries reference
; GA025C.OBJ's functions - unreferenceable from a TASM OBJ that
; assembles FIRST - so the cells are fill; GA025C's stamp renders
; &entry[2] as the 0x467 immediate + OFF fixup (its own render law),
; so the public IS demanded: GA025C.OBJ externs _PoseClassMethods and
; this OBJ provides it in-band (the seg-half of the reference resolves
; to the band's own segment - the target's self-referential stamp
; form). In-band home; do NOT also define it in EXT27 (duplicate
; public). Fill retires with the data-table authoring ticket.
        .286
SEG27   SEGMENT WORD PUBLIC 'CODE'
        PUBLIC _PoseClassMethods
_PoseClassMethods LABEL WORD
        DB 29 dup(0CBh)                 ; 7 far entries; fill retires
SEG27   ENDS
        END
