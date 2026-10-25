; S2BS.ASM - S2B probe, code cell E3: the store spelling.
; Ticket 004-s2bprobe.  TASM /ml /t.  Throwaway scaffolding.
;
; E3  mov word ptr es:[bx+2], SEG PUB2F
;     The 33-row iso S2B store shape: the BCC
;     `*(void far* far*)node = (void far*)&Table[k]` idiom renders
;     `les bx,[bp+6]` + `26 c7 47 NN 00 00` + a literal sibling store,
;     with the additive stamp riding the immediate.  This cell measures
;     whether TASM renders the same immediate fixup (expected bytes
;     26 c7 47 02 00 00, fixup site at +4).

        .286

        EXTRN   PUB2F:FAR                     ; S2BP RB2TP+2

RB2TS   SEGMENT WORD USE16 PUBLIC 'CODE'
        ASSUME  cs:RB2TS

E3:     mov     word ptr es:[bx+2], SEG PUB2F ; 26 c7 47 02 00 00, site 0x0004

RB2TS   ENDS
        END
