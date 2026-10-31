; GE160CT.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 144 B vs the authored
; span 140 B (+4), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 6 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 6 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   1x span2 grp->grp1 @+0x0001
; The mnemonic original is archived at asm-mnemonic-20261022/GE160CT.ASM.
;
; GE160CT.ASM - TASM ladder cell 7: PoseCreateE [0x160c,0x1698) 140 B
; of MAIN16.DLL seg 27 (session-11 stragglers). Replaces the BCC
; GE160C.OBJ (137 B, the -3).
;
; THE -3 (render classes): add sp,2 vs pop cx; or ax,dx null test vs
; the 66 83 dword cmp; the two stamped-vt word stores vs the fused
; dword store; the MISSING ss: prefix on inc dword [0x10]; and the
; 0x14/0x15 arg-slot byte (a source-level off-by-one in the render).
;
; RECORDS (8 in target): EMITTED 7 - sel DGROUP @0x160d, chkstk @0x1619,
; @FarAlloc (1,0x404a) @0x1627, @BaseInit (29,0x18d0) @0x163f,
; @ListOpen28 (28,0x2e2) @0x165f, @PoseReset (27,0x1698) @0x166d
; (in-seg far to the NEXT fn - EXT27A scaffold today), @MenuAppendAll
; (27,0x17c7 = MAA17C7) @0x1681. LITERAL 1 - sel (27,0x1e37) @0x164d
; (the in-band vt selector; seg-27 vt region unlanded, G2 ledger).
;
; PUBLIC: @PoseCreateE$qnvusus (old spelling).
; MINTS 092-mintall16 (the 114-name carrier-vacate mint, iso-true):
;   @PoseReset$qnv seated at 0x1698 (= cell end, 0x160c+0x8c; iso
;   001b:1698). The label rides INSIDE SEG27 (a post-END label =
;   absolute -> TASM "Can't make variable public"); the self-EXTRN
;   retired (the 0x166c demand resolves intra-module = st3 self).

        .386

; G2 t2-DEBT PAID 2026-10-22 (ticket 004-task-grammar-debt): 1 prologue
; selector site(s) converted to `DW SEG <sym>` masked-operand refs - the st2
; DGROUP records re-emit at the link; bytes unchanged outside the masked
; operand pairs (gate-asserted); only the fixup ledger moves.
        EXTRN   F_CHKSTK@:FAR
        EXTRN   @FarAlloc$qus:FAR
        EXTRN   @BaseInit$qnv:FAR
        EXTRN   @ListOpen28$qnv:FAR
        EXTRN   @MenuAppendAll$qnvusus:FAR

        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @PoseCreateE$qnvusus
        PUBLIC  @PoseReset$qnv
        ASSUME  cs:SEG27

        ; ; 0x160c b8 +st2@0x160d
@PoseCreateE$qnvusus:
        DB      0B8h                                    ; 0x160c b8
        DB      0FFh,0FFh                          ; 0x160d +st2 -> (57,0x1fb4) sEmpty1FB4 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x160f |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x1618 9a +st3 (emitted fixup)
        DB      066h,083h,07Eh,006h,000h,075h,014h,06Ah,02Bh    ; 0x161d |f.~..u.j+|
        call    FAR PTR @FarAlloc$qus                  ; 0x1626 9a +st3 (emitted fixup)
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,074h,050h; 0x162b |....V..F...tP|
GELIVE:
        DB      0FFh,076h,008h,0FFh,076h,006h                   ; 0x1638 |.v..v.|
        call    FAR PTR @BaseInit$qnv                  ; 0x163e 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,0C4h,05Eh,006h                   ; 0x1643 |....^.|
        ; ; 0x1649 (sel 27:0x1e37 - literal)
        DB      026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,037h,01Eh,08Bh,046h,006h,005h,005h; 0x1649 |&.G...&..7..F...|
        DB      000h,0FFh,076h,008h,050h                        ; 0x1659 |..v.P|
        call    FAR PTR @ListOpen28$qnv                ; 0x165e 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,0FFh,076h,008h,0FFh,076h,006h    ; 0x1663 |....v..v.|
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x166c 9a +st3 -> (27,0x1698) self (iso st3-internal @0x166d) RE-FILED 100-mintaudit (TLINK same-seg far->near rewrite `0e e8 rel16 90` breaks the disk image law; record to G2)
        DB      083h,0C4h,004h,0FFh,076h,00Ch,0FFh,076h,00Ah,0FFh,076h,008h,0FFh,076h,006h; 0x1671 |....v..v..v..v.|
        DB      09Ah,0FFh,0FFh,000h,000h               ; 0x1680 9a +st3 -> (27,0x17c7) @MenuAppendAll$qnvusus (iso st3-internal @0x1681) RE-FILED 100-mintaudit law (CEO boot #20 residual: the 26-row sweep missed this one; TLINK same-seg far->near rewrite `0e e8 rel16` breaks the disk-image law; record to G2)
        DB      083h,0C4h,008h                                  ; 0x1685 |...|
GELRET:
        DB      066h,036h,0FFh,006h,010h,000h,08Bh,056h,008h,08Bh,046h,006h,01Fh,05Dh,04Dh,0CBh; 0x1688 |f6.....V..F..]M.|
@PoseReset$qnv:

        SEG27   ENDS
        END
