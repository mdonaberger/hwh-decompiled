; MCD1968T.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 183 B vs the authored
; span 176 B (+7), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 4 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 4 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   1x span2 grp->grp1 @+0x0001 | 1x span2 ext->MEIBBLK @+0x0013
; The mnemonic original is archived at asm-mnemonic-20261022/MCD1968T.ASM.
;
; MCD1968T.ASM - the overshoot-shave cell 1 (g1-shaves 2026-10-22, ticket
; 003): MCD1968's whole zone, [0x1968,0x1a18) = 176 B of MAIN16.DLL seg 27
; (gid 0x10d0), authored as period TASM from the target bytes.
; Replaces the BCC MCD1968.OBJ (248 B) at its S27CUT-A slot: band -72.
;
; THE OVERSHOOT ANATOMY (realized cand [0x1922,0x1a1a) vs target 176 B):
; the cand module = a 36-B EH descriptor blob + a 212-B function (+36 over
; target): +32 the extra guard test (cmp [bp-28h],0 / je) + its duplicated
; release branch (push.d 0 / push / push / lcall / add sp,6 / movzx / add
; tally), +11 the tally-chase render (push eax/lcall/mov bx,ax/mov es,dx/
; pop eax/add es:[bx],eax vs the target's inline add dword ss:[0010h],eax),
; -11 the dropped re-test tail (mov ax,1/jmp/xor/or/je), +3 the long-form
; jmp/jne (e9 8f 00 vs eb 64; 0f 85 vs 75 05), +1 loop-tail micro-forms.
; The target has NO EH blob for this TU - the cand's is a whole-body
; overshoot artifact; it retires with the cell.
;
; STRUCTURE (one function, the drain loop; @MenuCreateDrain's body):
;   [0x1968,0x1985)  head: DGROUP frame + chkstk(0x26) + InitExcept(ax=
;                    SEG MEIBBLK = the shared MenuEntry block at 0x1338,
;                    bx=armed-entry anchor - st5 park) + jmp into the tail
;   [0x1987,0x19cb)  drain: push.d 0 / RemoveAt(node+5) / null-test /
;                    TallyFree(0, node) / movzx / tally-add (inline)
;   [0x19cb,0x19eb)  the EH-state method call: les/les/lcall es:[bx]
;   [0x19eb,0x1a01)  re-test tail: cmp es:[bx+9],0 / jne / mov ax,1 /
;                    xor / or / je back to 0x1987 (the SHORT loop)
;   [0x1a01,0x1a18)  store 0 to es:[bx+21h] + the inline park + epilogue
;
; FIXUP AUTHORING (7 target records):
;   EMITTED (6): st2 DGROUP (0x1969 `mov ax,DGROUP`); st3 x4: F_CHKSTK@
;     (0x1976 -> seg1:0x4106), ___InitExceptBlocks (0x1981 -> seg55:0x0),
;     @RefArrayRemoveAt$qnvl (0x1995 -> seg5:0xaa1, 4-word call:
;     push.d 0 + node+5), @TallyFree$qususus (0x19ba -> seg55:0x30b,
;     3-word call); st2 the block seg (0x197b -> SEG27:0x1338) rendered
;     `mov ax, SEG MEIBBLK` - the MEI1380T proven idiom, now cross-module:
;     MEI1380T.ASM gained `PUBLIC MEIBBLK` (1 line, the ticket's named
;     extension) and this cell carries `EXTRN MEIBBLK:FAR`. NOT
;     raw-plantable: the cand band sits -0x4a off target here, only the
;     real fixup self-corrects.
;   LITERAL-DEBT (1, G2 ledger): the st5 PTR32 armed-entry anchor
;     (0x197e -> 0x1952, inside MA18B2's blob - the same cross-module
;     anchor class MEI1380T/GA025CT park) - raw FF FF target bytes,
;     record retires with the M3 law at the G2 census.
; PUBLICS: the BCC OBJ's spelling verbatim (@MenuCreateDrain$qn8PoseNode,
;     PUBDEF rel 0x24 = the fn head after the cand's blob; the cell's
;     public sits at rel 0 = the target's own form).

        .386

; G2 t2-DEBT PAID 2026-10-22 (ticket 004-task-grammar-debt): 1 prologue
; selector site(s) converted to `DW SEG <sym>` masked-operand refs - the st2
; DGROUP records re-emit at the link; bytes unchanged outside the masked
; operand pairs (gate-asserted); only the fixup ledger moves.
        EXTRN   F_CHKSTK@:FAR
        EXTRN   ___InitExceptBlocks:FAR
        EXTRN   @RefArrayRemoveAt$qnvl:FAR
        EXTRN   @TallyFree$qususus:FAR
        EXTRN   MEIBBLK:FAR

        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @MenuCreateDrain$qn8PoseNode
        ASSUME  cs:SEG27

        ; ; 0x1968 b8 +st2@0x1969
@MenuCreateDrain$qn8PoseNode:
        DB      0B8h                                    ; 0x1968 b8
        DB      0FFh,0FFh                          ; 0x1969 +st2 -> (57,0x1fb4) sEmpty1FB4 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,026h,000h; 0x196b |EU......&.|
        call    FAR PTR F_CHKSTK@                      ; 0x1975 9a +st3 (emitted fixup)
        ; ; 0x197a b8 +st2@0x197b (->0x1338)
        DB      0B8h,0FFh,0FFh                                  ; 0x197a |...|
        ; ; 0x197d bb ff ff (st5 ->0x1952
        DB      0BBh,0FFh,0FFh                                  ; 0x197d |...|
        call    FAR PTR ___InitExceptBlocks            ; 0x1980 9a +st3 (emitted fixup)
        DB      0EBh,064h                                       ; 0x1985 |.d|
MCDBODY:
        DB      066h,06Ah,000h,08Bh,046h,006h,005h,005h,000h,0FFh,076h,008h,050h; 0x1987 |fj..F.....v.P|
        call    FAR PTR @RefArrayRemoveAt$qnvl         ; 0x1994 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,089h,056h,0DAh,089h,046h,0D8h,066h,08Bh,046h,0D8h,066h,089h,046h; 0x1999 |....V..F.f.F.f.F|
        DB      0FAh,066h,083h,07Eh,0FAh,000h,074h,03Ah,06Ah,000h,0FFh,076h,0FCh,0FFh,076h,0FAh; 0x19a9 |.f.~..t:j..v..v.|
        call    FAR PTR @TallyFree$qususus             ; 0x19b9 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,066h,00Fh,0B7h,0C0h,066h,036h,001h,006h,010h,000h,0C7h,046h,0E8h; 0x19be |...f...f6.....F.|
        DB      00Eh,000h,06Ah,003h,0FFh,076h,0FCh,0FFh,076h,0FAh,0C4h,05Eh,0FAh,026h,0C4h,01Fh; 0x19ce |..j..v..v..^.&..|
        ; ; 0x19de 26 ff 1f (no rec)
        DB      026h,0FFh,01Fh,083h,0C4h,006h,0C7h,046h,0E8h,006h,000h,0EBh,000h; 0x19de |&......F.....|
MCDTAIL:
        DB      0C4h,05Eh,006h,066h,026h,083h,07Fh,009h,000h,075h,005h,0B8h,001h,000h,0EBh,002h; 0x19eb |.^.f&....u......|
MCDX:
        DB      033h,0C0h                                       ; 0x19fb |3.|
MCDY:
        DB      00Ah,0C0h,074h,086h,0C4h,05Eh,006h,026h,0C7h,047h,021h,000h,000h,08Bh,046h,0DCh; 0x19fd |..t..^.&.G!...F.|
        ; ; 0x1a0d 36 a3 14 00 (inline park)
        DB      036h,0A3h,014h,000h,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x1a0d |6....f..]M.|

        SEG27   ENDS
        END
