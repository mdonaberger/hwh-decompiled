; S43PA2BU.ASM - skel43 UNLOCK link cushion SEG05C (1
; placeholder; the SEG27A/SEG27B scaffold law). W-5 pad split
; (ticket 002-exe-w5, run 20261024-0800): the real SEG03C cell group
; (7 cells) slots before this pad (behind the S43PA2A SEG02C cushion),
; so DEF ordinal 3 goes to the real cells by first appearance.
; S43PA2H/U retire (files stay in src2/skel43/ as records, the S43PB2H
; precedent). W-6 tail shrink (ticket 003-exe-w6, run 20261024-0900):
; the real SEG06C cell (248 B, the twin-onepass-fixdelta rider) slots
; AFTER this pad (before the SEG07C cells), so DEF ordinal 6 goes to
; the real cell by first appearance; this pad now covers
; SEG04C..SEG05C only. W-9 head shrink (ticket 001-exe-w9, run
; 20261024-1400): the SEG04C stanza retires - the real SEG4C chain
; (7 cells/side, 7,998 B) slots BEFORE this pad (after the SEG03C
; cells), so DEF ordinal 4 goes to the real chain by first appearance;
; this pad now covers SEG05C only. Host-side only.
        .286

SEG05C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG05C  ENDS

        END
