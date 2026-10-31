; PSDT.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 163 B vs the authored
; span 157 B (+6), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 2 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 2 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   1x span2 grp->grp1 @+0x0001 | 1x span2 ext->_PoseMethods @+0x002b
; The mnemonic original is archived at asm-mnemonic-20261022/PSDT.ASM.
;
; PSDT.ASM - TASM ladder cell 14: PoseDtor [0x1706,0x17a3) 157 B of
; MAIN16.DLL seg 27 (org run 20261022-1320, ticket 002 POP/FS+PSD/MAA).
; Replaces the BCC PSD1706.OBJ (159 B; the cand -2 = the +3 extra les at
; the popupId block - the -Z- les-chaining class, no source lever - and
; the ss-prefix +1 the BCC render drops; both GA025C-family classes,
; closed here by the M1/M3 author-the-bytes law).
;
; FUNCTION: PoseDtor @0x1706 157 B (public rel 0x000, BCC far prologue
; with the 0xc-byte frame). Zone ends at the 0x17a3 seam where MAA's EH
; block starts (MAAT.ASM, BYTE-aligned - the target has NO seam pad here;
; the cand's pad dies with this landing).
;
; RECORDS (7 in zone): EMITTED 5 - st2 DGROUP loader @0x1707 (t1=57),
; chkstk POINTER @0x1713 (seg1:0x4106, F_CHKSTK@), MenuCreateDrain
; POINTER @0x173d (t1=27 t2=0x1968 - REAL, resolves via MCD1968.OBJ's
; public; value converges when the MCD/MA18B2 lanes land),
; FarFree POINTER @0x1797 (seg1:0x3f8a, @FarFree$qnv - the GA025CT
; value). st2 SELF @0x172f (t2=0x1e2f) EMITTED as `OFFSET _PoseMethods`
; (G27FT.OBJ's public - real record, retires the PSD stamp additive row;
; stamps-session12 sec.5's retire-pending class).
; LITERAL-DEBT 2 (G2 ledger): ListFinalize @0x1772 (t1=28 t2=0x0039)
; and ListDtor @0x1782 (t1=29 t2=0x191a) - unwired segs 28/29, emitted
; as the target's own image bytes 9a ff ff 00 00 (the seg08-annex
; class, stamps-session12 sec.5; records land at G2 cutover).
; Near-abs ds pushes / ss:[0x10] / the APIV les [0x4f0c] +
; es:[bx+0x234] slot carry no records (the established render).

        .386

; G2 t2-DEBT PAID 2026-10-22 (ticket 004-task-grammar-debt): 1 prologue
; selector site(s) converted to `DW SEG <sym>` masked-operand refs - the st2
; DGROUP records re-emit at the link; bytes unchanged outside the masked
; operand pairs (gate-asserted); only the fixup ledger moves.
        EXTRN   F_CHKSTK@:FAR
        EXTRN   @FarFree$qnv:FAR
        EXTRN   _PoseMethods:NEAR
        EXTRN   @Op28_0039$qnv:FAR   ; fixpar2 demand

        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @PoseDtor$qn8PoseNodeus
        PUBLIC  @PoseDtor$qn8PoseNode           ; fixpar2-r1 alias: the fixpar demand name (G27FT 0x1e37) - the MAP spelling above keeps its old PUBDEF form; TASM /ml is case-sensitive
        ASSUME  cs:SEG27

        ; ; 0x1706 b8 +st2@0x1707
@PoseDtor$qn8PoseNodeus:
@PoseDtor$qn8PoseNode LABEL    BYTE           ; fixpar2-r1 alias pin (same offset as the MAP-spelling label)
        DB      0B8h                                    ; 0x1706 b8
        DB      0FFh,0FFh                          ; 0x1707 +st2 -> (57,0x1fb4) sEmpty1FB4 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1709 |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x1712 9a +st3 (emitted fixup)
        DB      056h,08Bh,076h,00Ah,066h,036h,0FFh,00Eh,010h,000h,066h,083h,07Eh,006h,000h,074h; 0x1717 |V.v.f6....f.~..t|
        DB      076h,0C4h,05Eh,006h                             ; 0x1727 |v.^.|
        ; ; 0x172b +st2@0x172f
        DB      026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,037h,01Eh,0FFh,076h,008h,0FFh,076h; 0x172b |&.G...&..7..v..v|
        DB      006h                                            ; 0x173b |.|
        ; ; frame-0 note (fixpar2): the DD form below emits fixdata 0x06 (explicit SEGDEF frame) - the measured discriminator vs the rewritten 0x56-class call fixups (DT27.OBJ law)
        ; ; 0x173c lcall 27:0x1968 @MenuCreateDrain - REVERTED 001-r1 (frame-0 negative, law L8; was G2 literal-debt row, re-filed)
        DB      09Ah,0FFh,0FFh,000h,000h                ; 0x173d st3 -> (27,0x1968) re-filed to the G2 ledger
        DB      083h,0C4h,004h,0C4h,05Eh,006h,066h,026h,083h,07Fh,015h ; 0x1746 |.........^.f&...|
        DB      000h,074h,017h,0C4h,05Eh,006h,026h,0FFh,077h,017h,026h,0FFh,077h,015h; 0x174c |.t..^.&.w.&.w.|
        ; ; 0x175a les bx,[0x4f0c] (no rec)
        DB      0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,034h,002h,083h,0C4h,004h; 0x175a |...O&..4....|
PSDNOHIDE:
        DB      06Ah,002h,08Bh,046h,006h,005h,005h,000h,0FFh,076h,008h,050h; 0x1766 |j..F.....v.P|
        ; ; 0x1772 lcall st3@0x1773 (28:0x39 ListFinalize) - CONVERTED fixpar2 (cross-seg CALL form)
        CALL    FAR PTR @Op28_0039$qnv                  ; 0x1773 9a +st3 -> (28,0x0039) EMITTED (fixpar2; cross-seg)
        DB      083h,0C4h,006h,06Ah,000h,0FFh,076h,008h,0FFh,076h,006h ; 0x1778 |........j..v..v.|
        ; ; 0x1782 lcall st3@0x1783 (29:0x191a ListDtor - G2 debt)
        DB      09Ah,0FFh,0FFh,000h,000h,083h,0C4h,006h,0F7h,0C6h,001h,000h,074h,00Eh,0FFh,076h; 0x1782 |............t..v|
        DB      008h,0FFh,076h,006h                             ; 0x1792 |..v.|
        call    FAR PTR @FarFree$qnv                   ; 0x1796 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h                                  ; 0x179b |...|
PSDEND:
        DB      05Eh,01Fh,05Dh,04Dh,0CBh                        ; 0x179e |^.]M.|

        SEG27   ENDS
        END
