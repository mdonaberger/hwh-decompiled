; FS1C99T.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 176 B vs the authored
; span 170 B (+6), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 2 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 2 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   2x span2 grp->grp1 @+0x0001 +0x0068
; The mnemonic original is archived at asm-mnemonic-20261022/FS1C99T.ASM.
;
; FS1C99T.ASM - TASM ladder cell 17: MenuOpen + FindSelect
; [0x1c36,0x1ce0) 170 B of MAIN16.DLL seg 27 (org run 20261022-1320,
; ticket 002 POP/FS lane). Replaces the BCC FS1C99.OBJ (161 B; the
; -9 = MenuOpen 99 vs 93 (NEW-2: the target INLINES the miss-path
; epilogue at 0x1c5b where the cand jmps a shared tail, +3; the
; CountCommit id push as the les-cached word pairs, +2; +1 else) and
; FindSelect 71 vs 68 (NEW-2: both epilogues inline with the MenuOpen
; call block duplicated; the cand's -O subsumption merges one tail -
; the documented no-source-lever class).
;
; RE-ATTRIBUTION VERDICT (ticket item 2, ANSWERED): no function-set
; move is needed. The census's 439/71 POP/FS split anchored "FS1C99"
; at FindSelect's public (0x1c99); the physical contribution boundary
; is 0x1c36 (PopupCommit | MenuOpen) - the target is TWO contributions:
; PopupCommit [0x1ae2,0x1c36) and MenuOpen+FindSelect [0x1c36,0x1ce0),
; exactly our POP1AE2.CPP | FS1C99.CPP slots. Near-call closure: the
; only direct call in the stretch is 0x1cd5 `push cs; call 0x1c36`
; (FindSelect -> MenuOpen, intra-TU by BCC law); PopupCommit has none
; (pure APIV indirect dispatch). The eh-mach2 "*POP stretch carries
; FS1C99's block" note described the tiling artifact, not a TU move.
;
; STRUCTURE (zone base 0x1c36):
;   MenuOpen   @0x1c36  99 B  (public rel 0x000; miss/success
;                              epilogues both INLINE)
;   FindSelect @0x1c99  71 B  (public rel 0x063; push cs; call near
;                              MenuOpen at 0x1cd5)
;
; RECORDS (7 in zone): EMITTED 4 - st2 DGROUP @0x1c37/@0x1c9a (t1=57),
; chkstk @0x1c43/@0x1ca6 (seg1:0x4106). SESSION-15: the MenuFind call
; @0x1cb7 (target PTR32 27:0x1ce0) is now PARKED AS LITERALS — a BOUND
; same-seg lcall gets TLINK-rewritten to 90 0e e8 (the boot-proven
; session-14 first-div 0x1cb9 cand read); record -> G2 literal-debt.
; The MenuOpen near call @0x1cd5 (0e e8) carries no record
; (intra-contribution label).

        .386

; G2 t2-DEBT PAID 2026-10-22 (ticket 004-task-grammar-debt): 2 prologue
; selector site(s) converted to `DW SEG <sym>` masked-operand refs - the st2
; DGROUP records re-emit at the link; bytes unchanged outside the masked
; operand pairs (gate-asserted); only the fixup ledger moves.
        EXTRN   F_CHKSTK@:FAR

        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @MenuOpen$qn8PoseNodei
        PUBLIC  @FindSelect$qn8PoseNodenc
        ASSUME  cs:SEG27

        ; ; 0x1c36 b8 +st2@0x1c37
@MenuOpen$qn8PoseNodei:
MNUOPEN:
        DB      0B8h                                    ; 0x1c36 b8
        DB      0FFh,0FFh                          ; 0x1c37 +st2 -> (57,0x1fb4) sEmpty1FB4 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1c39 |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x1c42 9a +st3 (emitted fixup)
        DB      056h,08Bh,076h,00Ah,066h,00Fh,0BFh,0C6h,0C4h,05Eh,006h,066h,026h,03Bh,047h,009h; 0x1c47 |V.v.f....^.f&;G.|
        DB      072h,007h,0B0h,000h                             ; 0x1c57 |r...|
MNURET:
        DB      05Eh,01Fh,05Dh,04Dh,0CBh                        ; 0x1c5b |^.]M.|
MNUSET:
        DB      0C4h,05Eh,006h,026h,089h,077h,021h,0C4h,05Eh,006h,066h,026h,083h,07Fh,015h,000h; 0x1c60 |.^.&.w!.^.f&....|
        DB      074h,020h,0C4h,05Eh,006h,026h,08Bh,047h,021h,040h,050h,0C4h,05Eh,006h,026h,0FFh; 0x1c70 |t .^.&.G!@P.^.&.|
        DB      077h,017h,026h,0FFh,077h,015h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,050h,002h,083h; 0x1c80 |w.&.w....O&..P..|
        DB      0C4h,006h                                       ; 0x1c90 |..|
MNUAL1:
        DB      0B0h,001h                                       ; 0x1c92 |..|
MNUTAIL:
        DB      05Eh,01Fh,05Dh,04Dh,0CBh                        ; 0x1c94 |^.]M.|
        ; ; 0x1c99 b8 +st2@0x1c9a
@FindSelect$qn8PoseNodenc:
        DB      0B8h                                    ; 0x1c99 b8
        DB      0FFh,0FFh                          ; 0x1c9a +st2 -> (57,0x1fb4) sEmpty1FB4 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1c9c |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x1ca5 9a +st3 (emitted fixup)
        DB      056h,0FFh,076h,00Ch,0FFh,076h,00Ah,0FFh,076h,008h,0FFh,076h,006h; 0x1caa |V.v..v..v..v.|
        ; ; frame-0 note (fixpar2): the DD form below emits fixdata 0x06 (explicit SEGDEF frame) - the measured discriminator vs the rewritten 0x56-class call fixups (DT27.OBJ law)
        ; ; 0x1cb7 lcall 27:0x1ce0 @MenuFind - REVERTED 001-r1 (frame-0 negative, law L8; was G2 literal-debt row, re-filed)
        DB      09Ah,0FFh,0FFh,000h,000h                ; 0x1cb8 st3 -> (27,0x1ce0) re-filed to the G2 ledger
        DB      083h,0C4h,008h,08Bh,0F0h,083h,0FEh,0FFh,075h,007h,0B0h ; 0x1cc3 |.............u..|
        DB      000h                                            ; 0x1cc7 |.|
FSRET:
        DB      05Eh,01Fh,05Dh,04Dh,0CBh                        ; 0x1cc8 |^.]M.|
FSOK:
        DB      056h,0FFh,076h,008h,0FFh,076h,006h,00Eh         ; 0x1ccd |V.v..v..|
        ; ; 0x1cd5 e8 (no rec)
        DB      0E8h,05Eh,0FFh,083h,0C4h,006h,05Eh,01Fh,05Dh,04Dh,0CBh; 0x1cd5 |.^....^.]M.|

        SEG27   ENDS
        END
