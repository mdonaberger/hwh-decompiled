; G27F.ASM - in-band tail stub: span [0x1da8,0x1e2f) = 135 B + the pose
; method table [0x1e2f,0x1e3b) = 12 B. The table sits at the ODD offset
; 0x1e2f in the target, so it is an intra-contribution label (_PoseMethods
; at +135), not a word-aligned module start. Covers unnamed ?fn1da8 and
; ?fn1dcb (the APIVTBL +0x254 dispatcher) plus the [0x1e1f,0x1e2f) tail
; fragment (seg27-finish sec.5). SCAFFOLD.
        .286
SEG27   SEGMENT WORD PUBLIC 'CODE'
        DB 135 dup(0CBh)                ; unnamed tail run - never called
        PUBLIC _PoseMethods
_PoseMethods     LABEL WORD
        DB 12 dup(0CBh)                 ; pose table span; fill retires with
                                        ; the pose-table authoring ticket
SEG27   ENDS
        END
