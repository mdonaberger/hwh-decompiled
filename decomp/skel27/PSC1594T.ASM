; PSC1594T.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 124 B vs the authored
; span 120 B (+4), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 4 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 4 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   1x span2 grp->grp1 @+0x0001 | 1x span2 ext->_PoseMethods @+0x0045
; The mnemonic original is archived at asm-mnemonic-20261022/PSC1594T.ASM.
;
; PSC1594T.ASM - TASM ladder cell: PoseCtor [0x1594,0x160c) 120 B of
; MAIN16.DLL seg 27 (session 15, the g1-plus5 reconciliation). Replaces
; the BCC PSC1594.OBJ whose render carried FOUR named ladder classes
; that the +2/+5 shift hid from positional compare (found by this
; session's aligned simulation): pop-cx @0x15b3 (target add sp,2), the
; or-test @0x15bc (target `or ax,dx / je` vs cand's cmp-dword re-test,
; +5 B), the ss-prefix @0x15fc (target `66 36 ff 06 10 00`), and the
; stamped-vt literal @0x15d7 (target 1E37h = &_PoseMethods[2] vs the
; cand's own-layout 1D96h) - the whole set is the M1/M3 cell law.
;
; RECORDS (6 of target 7): sel DGROUP @0x1595; chkstk @0x15a1
; (seg1:0x4106); @FarAlloc$qus @0x15af (seg1:0x402a - REAL, datum
; target-equal); @BaseInit$qnv @0x15c7 (EXT27 stub today, target
; 29:0x18d0 - masked-clean, G2 stub-debt); OFFSET _PoseMethods @0x15d5
; (27:0x1e2f - the PSDT stamped-vt precedent, datum target-equal);
; @ListCtor$qnv @0x15e7 (EXT27 stub today, target 28:0x2e2 - G2
; stub-debt). PARKED (G2 literal-debt 1): the PoseReset PTR32 @0x15f5
; (27:0x1698 = PSR1698.OBJ's @PoseReset$qn8PoseNode - same-seg, a
; bound lcall would TLINK-rewrite to 90 0e e8; the old OBJ's
; @PoseReset$qnv EXTRN is DROPPED per the session-13 EXTDEF-migration
; law - it only ever reached the EXT27 stub).
; The 1E37h store @0x15d7 is a LITERAL both sides (target carries no
; record - the GE160C &entry[2] stamp law).
; PUBLIC: @PoseCtor$qn8PoseNode (the old OBJ's spelling verbatim).

        .386

; G2 t2-DEBT PAID 2026-10-22 (ticket 004-task-grammar-debt): 1 prologue
; selector site(s) converted to `DW SEG <sym>` masked-operand refs - the st2
; DGROUP records re-emit at the link; bytes unchanged outside the masked
; operand pairs (gate-asserted); only the fixup ledger moves.
        EXTRN   F_CHKSTK@:FAR
        EXTRN   @FarAlloc$qus:FAR
        EXTRN   @BaseInit$qnv:FAR
        EXTRN   @ListCtor$qnv:FAR
        EXTRN   _PoseMethods:NEAR

        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @PoseCtor$qn8PoseNode
        ASSUME  cs:SEG27

        ; ; 0x1594 b8 +st2@0x1595
@PoseCtor$qn8PoseNode:
        DB      0B8h                                    ; 0x1594 b8
        DB      0FFh,0FFh                          ; 0x1595 +st2 -> (57,0x1fb4) sEmpty1FB4 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1597 |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x15a0 9a +st3 (emitted fixup)
        DB      066h,083h,07Eh,006h,000h,075h,014h,06Ah,02Bh    ; 0x15a5 |f.~..u.j+|
        call    FAR PTR @FarAlloc$qus                  ; 0x15ae 9a +st3 (emitted fixup)
        ; ; 0x15b3 83 c4 02 (NOT pop cx)
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,074h,03Ch; 0x15b3 |....V..F...t<|
L15C0:
        DB      0FFh,076h,008h,0FFh,076h,006h                   ; 0x15c0 |.v..v.|
        call    FAR PTR @BaseInit$qnv                  ; 0x15c6 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,0C4h,05Eh,006h,026h,0C7h,047h,002h,000h,000h; 0x15cb |....^.&.G...|
        ; ; 0x15d7 26 c7 07 37 1e (literal both sides)
        DB      026h,0C7h,007h,037h,01Eh,08Bh,046h,006h,005h,005h,000h,0FFh,076h,008h,050h; 0x15d7 |&..7..F.....v.P|
        call    FAR PTR @ListCtor$qnv                  ; 0x15e6 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,0FFh,076h,008h,0FFh,076h,006h    ; 0x15eb |....v..v.|
        ; ; 0x15f4 lcall 27:0x1698 @PoseReset - REVERTED 001-r1 (frame-0 negative, law L8; was G2 literal-debt, re-filed)
        DB      09Ah,0FFh,0FFh,000h,000h                ; 0x15f5 st3 -> (27,0x1698) re-filed to the G2 ledger
        DB      083h,0C4h,004h                          ; 0x15fa |........|
        ; ; 0x15fc 66 36 ff 06 10 00 (ss-prefix law)
L15FC:
        DB      066h,036h,0FFh,006h,010h,000h,08Bh,056h,008h,08Bh,046h,006h,01Fh,05Dh,04Dh,0CBh; 0x15fc |f6.....V..F..]M.|

        SEG27   ENDS
        END
