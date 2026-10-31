; POPFST.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 351 B vs the authored
; span 340 B (+11), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 1 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 1 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   1x span2 grp->grp1 @+0x0001 | 1x span2 ext->__ZUMEND @+0x005f
; The mnemonic original is archived at asm-mnemonic-20261022/POPFST.ASM.
;
; POPFST.ASM - TASM ladder cell 16: PopupCommit [0x1ae2,0x1c36) 340 B
; of MAIN16.DLL seg 27 (org run 20261022-1320, ticket 002 POP/FS lane).
; Replaces the BCC POP1AE2.OBJ (317 B; the -23 = the four APIV id args
; pushed as 386 dword-pairs where the target keeps the les-cached
; `push word [bx+0x17]; push word [bx+0x15]` pairs (+12, the ROUND-6
; .C-marshal class), the AddItem entry re-les per arg (+3, ROUND-5),
; and NEW-2: the target INLINES the epilogue at all early returns
; (0x1b08/0x1b7e/0x1b85 - the 1b85 copy unreferenced) keeping the gate
; branches short 74/75 while the -O merged tail makes them long
; (+8, no source lever). R4 DISPOSITION arithmetic = -23 exactly.
;
; FUNCTION: PopupCommit @0x1ae2 340 B (public rel 0x000). NOTE: the
; target entry is 0x1ae2, NOT the census anchor - MM1A68T's retf ends
; at 0x1ae1 and this contribution follows UNPADDED (0x1ae2 even).
;
; RECORDS (6 in zone): EMITTED 3 - st2 DGROUP @0x1ae3 (t1=57), chkstk
; @0x1af0 (seg1:0x4106), the TEMPLATE OFFSET @0x1b3b (t1=27 t2=0x1338 =
; OFFSET __ZUMEND - REAL record; retires the popupcommit cand-extra
; additive row, stamps-session12 sec.5's retire-pending class).
; LITERAL-DEBT 3 (G2 ledger): the template PTR32 @0x1b3e (t1=27
; t2=0x1da8 - the sel-half overlay), sHelp/sErr DGROUP offsets
; 0x1fb4/0x1fb5 (the DGROUP-layout parity class, byte divs only),
; ReportError @0x1b77 (t1=29 t2=0x1963) and RefArrayFetch @0x1bce
; (t1=24 t2=0x0ec1) - unwired segs, emitted as the target's own image
; bytes (seg08-annex class). The APIV les [0x4f0c] + es:[bx+slot]
; lcalls carry no records (the established render).

        .386

; G2 t2-DEBT PAID 2026-10-22 (ticket 004-task-grammar-debt): 1 prologue
; selector site(s) converted to `DW SEG <sym>` masked-operand refs - the st2
; DGROUP records re-emit at the link; bytes unchanged outside the masked
; operand pairs (gate-asserted); only the fixup ledger moves.
        EXTRN   F_CHKSTK@:FAR
        EXTRN   __ZUMEND:NEAR           ; was :BYTE - grammar law   2026-10-22
        EXTRN   @Op24_0ec1$qnv:FAR   ; fixpar2 demand

        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @PopupCommit$qn8PoseNode
        ASSUME  cs:SEG27

        ; ; 0x1ae2 b8 +st2@0x1ae3
@PopupCommit$qn8PoseNode:
        DB      0B8h                                    ; 0x1ae2 b8
        DB      0FFh,0FFh                          ; 0x1ae3 +st2 -> (57,0x1fb4) sEmpty1FB4 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,00Ch,000h; 0x1ae5 |EU........|
        call    FAR PTR F_CHKSTK@                      ; 0x1aef 9a +st3 (emitted fixup)
        DB      0C4h,05Eh,006h,026h,083h,07Fh,01Dh,000h,074h,00Ah,0C4h,05Eh,006h,026h,083h,07Fh; 0x1af4 |.^.&....t..^.&..|
        DB      01Fh,000h,075h,007h                             ; 0x1b04 |..u.|
PCEX1:
        DB      08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh              ; 0x1b08 |.f..]M.|
PCBODY:
        DB      0C4h,05Eh,006h,066h,026h,083h,07Fh,015h,000h,074h,017h,0C4h,05Eh,006h,026h,0FFh; 0x1b0f |.^.f&....t..^.&.|
        DB      077h,017h,026h,0FFh,077h,015h                   ; 0x1b1f |w.&.w.|
        ; ; 0x1b25 les bx,[0x4f0c] (no rec)
        DB      0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,034h,002h,083h,0C4h,004h; 0x1b25 |...O&..4....|
PCDOCREATE:
        DB      066h,06Ah,004h,0FFh,076h,008h,0FFh,076h,006h,068h; 0x1b31 |fj..v..v.h|
        ; ; 0x1b3b +st2@0x1b3b (0x1338)
        DB      0FFh,0FFh                                       ; 0x1b3b |..|
        ; ; 0x1b3d push imm (st5@0x1b3e debt)
        DB      068h,0FFh,0FFh,01Eh                             ; 0x1b3d |h...|
        ; ; 0x1b41 push 0x1fb4 (sHelp, parity debt)
        DB      068h,0B4h,01Fh,06Ah,000h,08Bh,046h,006h,005h,019h,000h,0FFh,076h,008h,050h,0C4h; 0x1b41 |h..j..F.....v.P.|
        DB      01Eh,00Ch,04Fh,026h,0FFh,09Fh,030h,002h,083h,0C4h,016h,0C4h,05Eh,006h,026h,089h; 0x1b51 |..O&..0.....^.&.|
        DB      057h,017h,026h,089h,047h,015h,0C4h,05Eh,006h,066h,026h,083h,07Fh,015h,000h,075h; 0x1b61 |W.&.G..^.f&....u|
        DB      01Ah,01Eh                                       ; 0x1b71 |..|
        ; ; 0x1b73 push 0x1fb5 (sErr, parity debt)
        DB      068h,0B5h,01Fh                                  ; 0x1b73 |h..|
        ; ; 0x1b76 lcall st3@0x1b77 (29:0x1963 ReportError - G2 debt)
        DB      09Ah,0FFh,0FFh,000h,000h,083h,0C4h,004h         ; 0x1b76 |........|
PCEX2:
        DB      08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh              ; 0x1b7e |.f..]M.|
PCEX3:
        DB      08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh              ; 0x1b85 |.f..]M.|
PCMODE:
        DB      0C4h,05Eh,006h,026h,080h,07Fh,004h,000h,075h,017h,0C4h,05Eh,006h,026h,0FFh,077h; 0x1b8c |.^.&....u..^.&.w|
        DB      017h,026h,0FFh,077h,015h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,03Ch,002h,083h,0C4h; 0x1b9c |.&.w....O&..<...|
        DB      004h                                            ; 0x1bac |.|
PCZCNT:
        DB      066h,0C7h,046h,0FAh,000h,000h,000h,000h,0EBh,04Ah; 0x1bad |f.F......J|
PCADDITEM:
        DB      066h,08Bh,046h,0FAh,066h,089h,046h,0F6h,066h,0FFh,076h,0F6h,08Bh,046h,006h,005h; 0x1bb7 |f.F.f.F.f.v..F..|
        DB      005h,000h,0FFh,076h,008h,050h                   ; 0x1bc7 |...v.P|
        ; ; 0x1bcd lcall st3@0x1bce (24:0x0ec1 RefArrayFetch) - CONVERTED fixpar2 (cross-seg CALL form)
        CALL    FAR PTR @Op24_0ec1$qnv                  ; 0x1bce 9a +st3 -> (24,0x0ec1) EMITTED (fixpar2; cross-seg)
        DB      083h,0C4h,008h,089h,056h,0F4h,089h,046h,0F2h,0C4h,05Eh ; 0x1bd3 |.........V..F..^|
        DB      0F2h,026h,0FFh,077h,00Ah,026h,0FFh,077h,008h,0C4h,05Eh,006h,026h,0FFh,077h,017h; 0x1bdd |.&.w.&.w..^.&.w.|
        DB      026h,0FFh,077h,015h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,044h,002h,083h,0C4h,008h; 0x1bed |&.w....O&..D....|
        DB      066h,0FFh,046h,0FAh                             ; 0x1bfd |f.F.|
PCTEST:
        DB      0C4h,05Eh,006h,066h,026h,08Bh,047h,009h,066h,03Bh,046h,0FAh,077h,0A8h,0C4h,05Eh; 0x1c01 |.^.f&.G.f;F.w..^|
        DB      006h,026h,08Bh,047h,021h,040h,050h,0C4h,05Eh,006h,026h,0FFh,077h,017h,026h,0FFh; 0x1c11 |.&.G!@P.^.&.w.&.|
        DB      077h,015h,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,050h,002h,083h,0C4h,006h; 0x1c21 |w....O&..P....|
PCDONE:
        DB      08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh              ; 0x1c2f |.f..]M.|

        SEG27   ENDS
        END
