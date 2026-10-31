; S41CU.ASM - skel43 UNL-link SEG41C ordinal cushion, SPLIT OUT of
; S43PADU.ASM (2026-10-22, loop-21 CEO fix): PADU's trailing SEG41C
; stanza preceded the U-cells in the RSP and stole ordinal 40 by first
; appearance. This cell slots AFTER U3C2FD64 so the U ord-40 set owns
; ordinal 40 and this cushion lands at 41 (where the UN-41 set will
; retire it). The scaffold law (SEG27A/SEG27B) otherwise unchanged.
        .286

SEG41C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG41C  ENDS

        END
