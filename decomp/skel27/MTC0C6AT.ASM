; MTC0C6AT.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 93 B vs the authored
; span 88 B (+5), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 2 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 2 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   1x span2 grp->grp1 @+0x0001
; The mnemonic original is archived at asm-mnemonic-20261022/MTC0C6AT.ASM.
;
; MTC0C6AT.ASM - TASM ladder cell 10: EntryMatches
; [0x0c6a,0x0cc2) 88 B of MAIN16.DLL seg 27 (session-13 residuals).
; Replaces the BCC MTC0C6A.OBJ (84 B; the -4 = the fused-dword push
; [0x0c86: 66 26 ff 77 44 vs the target's two word pushes 26 ff 77 46
; + 26 ff 77 44] and the epilogue [target lea sp,[bp-2] vs the render's
; pop cx / pop cx]).
;
; RECORDS (3 in target): EMITTED 3 - st2 DGROUP @0x0c6b (`mov ax,
; DGROUP`), chkstk @0x0c78 (seg1:0x4106), @EntryBoundedGet (0x0c8f ->
; seg12:0x0bb1). PUBLIC: @EntryMatches$qn13MenuEntryNodell (old
; spelling). EH: NONE (zone trio-free, records carry no EH classes).

        .386

; G2 t2-DEBT PAID 2026-10-22 (ticket 004-task-grammar-debt): 1 prologue
; selector site(s) converted to `DW SEG <sym>` masked-operand refs - the st2
; DGROUP records re-emit at the link; bytes unchanged outside the masked
; operand pairs (gate-asserted); only the fixup ledger moves.
        EXTRN   F_CHKSTK@:FAR
        EXTRN   @EntryBoundedGet$qlus:FAR

        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @EntryMatches$qn13MenuEntryNodell
        ASSUME  cs:SEG27

        ; ; 0x0c6a b8 +st2@0x0c6b
@EntryMatches$qn13MenuEntryNodell:
        DB      0B8h                                    ; 0x0c6a b8
        DB      0FFh,0FFh                           ; 0x0c6b +st2 -> (57,0x1f74) sPoseFmt3 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,004h,000h; 0x0c6d |EU........|
        call    FAR PTR F_CHKSTK@                      ; 0x0c77 9a +st3 (emitted fixup)
        DB      0C4h,05Eh,006h,026h,0FFh,077h,048h,0C4h,05Eh,006h; 0x0c7c |.^.&.wH.^.|
        ; ; 0x0c86 26 ff 77 46 (NOT fused)
        DB      026h,0FFh,077h,046h,026h,0FFh,077h,044h         ; 0x0c86 |&.wF&.wD|
        call    FAR PTR @EntryBoundedGet$qlus          ; 0x0c8e 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,089h,056h,0FCh,089h,046h,0FAh,0C4h,05Eh,006h,066h,026h,08Bh,047h; 0x0c93 |....V..F..^.f&.G|
        DB      044h,066h,03Bh,046h,00Eh,075h,00Fh,066h,08Bh,046h,00Ah,066h,03Bh,046h,0FAh,075h; 0x0ca3 |Df;F.u.f.F.f;F.u|
        DB      005h,0B8h,001h,000h,0EBh,002h                   ; 0x0cb3 |......|
EMNO:
        DB      033h,0C0h                                       ; 0x0cb9 |3.|
        ; ; 0x0cbb 8d 66 fe (NOT pop cx x2)
EMOUT:
        DB      08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh              ; 0x0cbb |.f..]M.|

        SEG27   ENDS
        END
