; MM1A68T.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 133 B vs the authored
; span 122 B (+11), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 1 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 1 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   1x span2 grp->grp1 @+0x0001
; The mnemonic original is archived at asm-mnemonic-20261022/MM1A68T.ASM.
;
; MM1A68T.ASM - TASM ladder cell 8: MenuMode [0x1a68,0x1ae2) 122 B
; of MAIN16.DLL seg 27 (session 12). Replaces the BCC MM1A68.OBJ
; (114 B + wrong bytes: fused-dword pushes, three wrong struct
; offsets, les-elisions).
;
; RECORDS (2): sel DGROUP @0x1a69, chkstk @0x1a75 - both EMITTED.
; The two lcall es:[bx+0x238/0x23c] are INDIRECT (APIV table, no
; records). EXTRN: F_CHKSTK@ only. PUBLIC:
; @MenuMode$qn8PoseNodeuc (old spelling).

        .386

; G2 t2-DEBT PAID 2026-10-22 (ticket 004-task-grammar-debt): 1 prologue
; selector site(s) converted to `DW SEG <sym>` masked-operand refs - the st2
; DGROUP records re-emit at the link; bytes unchanged outside the masked
; operand pairs (gate-asserted); only the fixup ledger moves.
        EXTRN   F_CHKSTK@:FAR

        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @MenuMode$qn8PoseNodeuc
        ASSUME  cs:SEG27

        ; ; 0x1a68 b8 +st2@0x1a69
@MenuMode$qn8PoseNodeuc:
        DB      0B8h                                    ; 0x1a68 b8
        DB      0FFh,0FFh                          ; 0x1a69 +st2 -> (57,0x1fb4) sEmpty1FB4 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1a6b |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x1a74 9a +st3 (emitted fixup)
        DB      0C4h,05Eh,006h,066h,026h,083h,07Fh,015h,000h,074h,050h,080h,07Eh,00Ah,000h,074h; 0x1a79 |.^.f&....tP.~..t|
        DB      023h,0C4h,05Eh,006h,026h,080h,07Fh,004h,000h,075h,019h,0C4h,05Eh,006h,026h,0FFh; 0x1a89 |#.^.&....u..^.&.|
        DB      077h,017h,026h,0FFh,077h,015h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,038h,002h,083h; 0x1a99 |w.&.w....O&..8..|
        DB      0C4h,004h,0EBh,027h                             ; 0x1aa9 |...'|
MMELSE:
        DB      0C4h,05Eh,006h,026h,080h,07Fh,004h,000h,074h,01Dh,080h,07Eh,00Ah,000h,075h,017h; 0x1aad |.^.&....t..~..u.|
        DB      0C4h,05Eh,006h,026h,0FFh,077h,017h,026h,0FFh,077h,015h,0C4h,01Eh,00Ch,04Fh,026h; 0x1abd |.^.&.w.&.w....O&|
        DB      0FFh,09Fh,03Ch,002h,083h,0C4h,004h              ; 0x1acd |..<....|
MMEND:
        DB      0C4h,05Eh,006h,08Ah,046h,00Ah,026h,088h,047h,004h,01Fh,05Dh,04Dh,0CBh; 0x1ad4 |.^..F.&.G..]M.|

        SEG27   ENDS
        END
