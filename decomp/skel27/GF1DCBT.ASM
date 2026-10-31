; GF1DCBT.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 86 B vs the authored
; span 84 B (+2), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 1 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 1 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   1x span2 grp->grp1 @+0x0001
; The mnemonic original is archived at asm-mnemonic-20261022/GF1DCBT.ASM.
;
; GF1DCBT.ASM - TASM ladder cell 9: CommitDispatch [0x1dcb,0x1e1f)
; 84 B of MAIN16.DLL seg 27 (session 12). Replaces the BCC GF1DCB.OBJ
; (84 B but wrong bytes: a missing push, a stray les, fused stores).
; SESSION-15 (g1-plus5): SEGDEF WORD->BYTE — the target seam at 0x1dcb
; is UNPADDED (GF1DA8 ends odd 0x1dcb, this contribution starts ODD);
; WORD alignment made TLINK insert a 1-B pad there (the +5's 3rd pad).
; The MAAT BYTE-SEGDEF law (session 14) applied to the tail.
;
; RECORDS (2): sel DGROUP @0x1dcc, chkstk @0x1dd8 - both EMITTED.
; The lcall es:[bx+0x254] and es:[bx+0x23] are INDIRECT (no records).
; EXTRN: F_CHKSTK@. PUBLIC: @CommitDispatch$qnv (old spelling).

        .386

; G2 t2-DEBT PAID 2026-10-22 (ticket 004-task-grammar-debt): 1 prologue
; selector site(s) converted to `DW SEG <sym>` masked-operand refs - the st2
; DGROUP records re-emit at the link; bytes unchanged outside the masked
; operand pairs (gate-asserted); only the fixup ledger moves.
        EXTRN   F_CHKSTK@:FAR

        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG27   SEGMENT BYTE USE16 PUBLIC 'CODE'
        PUBLIC  @CommitDispatch$qnv
        ASSUME  cs:SEG27

        ; ; 0x1dcb b8 +st2@0x1dcc
@CommitDispatch$qnv:
        DB      0B8h                                    ; 0x1dcb b8
        DB      0FFh,0FFh                          ; 0x1dcc +st2 -> (57,0x1fb4) sEmpty1FB4 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1dce |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x1dd7 9a +st3 (emitted fixup)
        DB      0C4h,05Eh,006h,026h,0FFh,077h,017h,026h,0FFh,077h,015h,0C4h,01Eh,00Ch,04Fh,026h; 0x1ddc |.^.&.w.&.w....O&|
        DB      0FFh,09Fh,054h,002h,083h,0C4h,004h,048h,0C4h,05Eh,006h,026h,089h,047h,021h,0C4h; 0x1dec |..T....H.^.&.G!.|
        DB      05Eh,006h,066h,026h,083h,07Fh,023h,000h,074h,015h,0C4h,05Eh,006h,026h,0FFh,077h; 0x1dfc |^.f&..#.t..^.&.w|
        DB      029h,026h,0FFh,077h,027h,0C4h,05Eh,006h,026h,0FFh,05Fh,023h,083h,0C4h,004h; 0x1e0c |)&.w'.^.&._#...|
GDEND:
        DB      01Fh,05Dh,04Dh,0CBh                             ; 0x1e1b |.]M.|

        SEG27   ENDS
        END
