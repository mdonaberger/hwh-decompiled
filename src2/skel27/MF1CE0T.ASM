; MF1CE0T.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 161 B vs the authored
; span 155 B (+6), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 3 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 3 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   1x span2 grp->grp1 @+0x0001
; The mnemonic original is archived at asm-mnemonic-20261022/MF1CE0T.ASM.
;
; MF1CE0T.ASM - TASM ladder cell 10: MenuFind [0x1ce0,0x1d7b) 155 B
; of MAIN16.DLL seg 27 (session 12). Replaces the BCC MF1CE0.OBJ
; (149 B + wrong bytes: the inline early-exit tail vs the render's
; jmp-to-shared-tail, three 1-B opcode/disp errors).
;
; RECORDS (4): sel DGROUP @0x1ce1, chkstk @0x1cee,
; @RefArrayFetch (24,0xec1) @0x1d16, @Fstrcmp (1,0xef4) @0x1d41 -
; all EMITTED. EXTRNs = old EXTDEF surface. PUBLIC:
; @MenuFind$qn8PoseNodenc (old spelling).
;
; The loop: si index, movsx eax compare against es:[bx+9] dword
; count, two lcalls per iteration, early exit returns si.

        .386

; G2 t2-DEBT PAID 2026-10-22 (ticket 004-task-grammar-debt): 1 prologue
; selector site(s) converted to `DW SEG <sym>` masked-operand refs - the st2
; DGROUP records re-emit at the link; bytes unchanged outside the masked
; operand pairs (gate-asserted); only the fixup ledger moves.
        EXTRN   F_CHKSTK@:FAR
        EXTRN   @RefArrayFetch$qnvl:FAR
        EXTRN   @Fstrcmp$qnct1:FAR

        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @MenuFind$qn8PoseNodenc
        ASSUME  cs:SEG27

        ; ; 0x1ce0 b8 +st2@0x1ce1
@MenuFind$qn8PoseNodenc:
        DB      0B8h                                    ; 0x1ce0 b8
        DB      0FFh,0FFh                          ; 0x1ce1 +st2 -> (57,0x1fb4) sEmpty1FB4 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,010h,000h; 0x1ce3 |EU........|
        call    FAR PTR F_CHKSTK@                      ; 0x1ced 9a +st3 (emitted fixup)
        DB      056h,033h,0F6h,0EBh,06Bh                        ; 0x1cf2 |V3..k|
MFBODY:
        DB      066h,08Bh,046h,00Ah,066h,089h,046h,0FAh,066h,00Fh,0BFh,0C6h,066h,089h,046h,0F6h; 0x1cf7 |f.F.f.F.f...f.F.|
        DB      066h,0FFh,076h,0F6h,08Bh,046h,006h,005h,005h,000h,0FFh,076h,008h,050h; 0x1d07 |f.v..F.....v.P|
        call    FAR PTR @RefArrayFetch$qnvl            ; 0x1d15 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,089h,056h,0F4h,089h,046h,0F2h,0C4h,05Eh,0FAh,066h,026h,08Bh,047h; 0x1d1a |....V..F..^.f&.G|
        DB      008h,066h,089h,046h,0EEh,0FFh,076h,0F0h,0FFh,076h,0EEh,0C4h,05Eh,0F2h,026h,0FFh; 0x1d2a |.f.F..v..v..^.&.|
        DB      077h,00Ah,026h,0FFh,077h,008h                   ; 0x1d3a |w.&.w.|
        call    FAR PTR @Fstrcmp$qnct1                 ; 0x1d40 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,00Bh,0C0h,075h,005h,0B8h,001h,000h,0EBh,002h; 0x1d45 |.....u......|
MFZERO:
        DB      033h,0C0h                                       ; 0x1d51 |3.|
MFTEST:
        DB      00Ah,0C0h,074h,00Ah,08Bh,0C6h,05Eh,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x1d53 |..t...^.f..]M.|
MFNEXT:
        DB      046h                                            ; 0x1d61 |F|
MFTOP:
        DB      066h,00Fh,0BFh,0C6h,0C4h,05Eh,006h,066h,026h,03Bh,047h,009h,072h,087h,0B8h,0FFh; 0x1d62 |f....^.f&;G.r...|
        DB      0FFh,05Eh,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh    ; 0x1d72 |.^.f..]M.|

        SEG27   ENDS
        END
