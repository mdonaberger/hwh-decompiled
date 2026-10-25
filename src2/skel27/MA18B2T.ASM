; MA18B2T.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 185 B vs the authored
; span 182 B (+3), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 5 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 5 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   1x span2 grp->grp1 @+0x0001 | 1x span2 ext->MEIBBLK @+0x0013
; The mnemonic original is archived at asm-mnemonic-20261022/MA18B2T.ASM.
;
; MA18B2T.ASM - the overshoot-shave cell 2 (g1-shaves 2026-10-22, ticket
; 003): MA18B2's whole zone, [0x18b2,0x1968) = 182 B of MAIN16.DLL seg 27
; (gid 0x10d0), authored as period TASM from the target bytes.
; Replaces the BCC MA18B2.OBJ (187 B) at its S27CUT-A slot: band -5 and
; the seam parity pad after it dies (187 odd -> 182 even), band -6 total.
;
; THE +5 ANATOMY (cand fn 151 B vs target 146 B) - the EH-block head
; placement + body restructure row:
;   Placement: the target puts the 36-B EH descriptor blob AFTER the
;     function ([0x1944,0x1968)); the BCC cand puts it BEFORE (rel 0,
;     fn at rel 0x24). No source form moves it - compiler layout side.
;   Body (+5): the tally decrement renders as the chase
;     (lcall @__RefDestructorCount/mov bx,ax/mov es,dx/dec es:[bx] = 13 B
;     vs the target's inline sub dword ss:[0010h],4 = 8 B) - the same
;     -Vs-pair class MAA17C7 (+25) and GD0E90 (+2) carry; plus pop-cx
;     (-2) and the ss-drop (-1) ladder classes and the eb-00 degenerate
;     jump drop (-2). None source-shape-closeable (session-13 ruling).
;
; STRUCTURE (one function + the trailing descriptor block; @MenuAppend):
;   [0x18b2,0x18cf)  head: DGROUP frame + chkstk(0x2a) + InitExcept(ax=
;                    SEG MEIBBLK, bx=anchor - st5 park)
;   [0x18cf,0x1908)  alloc (bnew 0x10) + append + inline tally sub
;   [0x1908,0x1944)  tail: copy-through-[bp-2c] + ctor(node+5) + park
;   [0x1944,0x1968)  THE EH BLOB (36 B, target placement - AFTER the fn):
;                    TD cell (-> seg4:0x294a, deferred verbatim) + the
;                    descriptor words + the st5 SELF chain (-> blob head)
;
; FIXUP AUTHORING (10 target records):
;   EMITTED (7): st2 DGROUP (0x18b3); st2 the block seg (0x18c5
;     `mov ax, SEG MEIBBLK`, the cross-module PUBLIC/EXTRN pair with
;     MEI1380T); st3 x5: F_CHKSTK@ (0x18c0 -> seg1:0x4106),
;     ___InitExceptBlocks (0x18cb -> seg55:0x0), @MenuEntry@0$bnew$qui
;     (0x18d2 -> seg1:0x402a, the alloc - the target co-folds it with
;     FarAlloc's address), @RefArrayAppend$qusususus (0x18f5 ->
;     seg34:0xfa8, 4-word call), @MenuEntry@0$bctr$qnv (0x192f ->
;     seg5:0x95b, 4-word ctor on the [bp-2c] temp + node+5).
;   LITERAL-DEBT (3, G2 ledger): the st5 PTR32 armed-entry anchor
;     (0x18c8 -> 0x189c, inside MAA17C7's zone - cross-module st5, the
;     park law); the blob's st3 TD cell (0x1944 -> seg4:0x294a =
;     @$xt$9MenuEntry - verbatim FF FF 00 00, converts to `DD FAR PTR
;     @$xt$9MenuEntry` at the full-link cutover, the MEI1380T TD law);
;     the blob's st5 SELF chain (0x1966 -> 0x1944, the overlap artifact:
;     the record's 4-B span runs into this zone's last ff ff AND the
;     next zone's first opcode - union-masked).
; PUBLICS: the BCC OBJ's spelling verbatim (@MenuAppend$qn8PoseNodenv;
;     cand PUBDEF rel 0x24, the cell's public at rel 0 = target form).

        .386

; G2 t2-DEBT PAID 2026-10-22 (ticket 004-task-grammar-debt): 1 prologue
; selector site(s) converted to `DW SEG <sym>` masked-operand refs - the st2
; DGROUP records re-emit at the link; bytes unchanged outside the masked
; operand pairs (gate-asserted); only the fixup ledger moves.
        EXTRN   F_CHKSTK@:FAR
        EXTRN   ___InitExceptBlocks:FAR
        EXTRN   @MenuEntry@0$bnew$qui:FAR
        EXTRN   @RefArrayAppend$qusususus:FAR
        EXTRN   @MenuEntry@0$bctr$qnv:FAR
        EXTRN   MEIBBLK:FAR

        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @MenuAppend$qn8PoseNodenv
        ASSUME  cs:SEG27

        ; ; 0x18b2 b8 +st2@0x18b3
@MenuAppend$qn8PoseNodenv:
        DB      0B8h                                    ; 0x18b2 b8
        DB      0FFh,0FFh                          ; 0x18b3 +st2 -> (57,0x1fb4) sEmpty1FB4 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,02Ah,000h; 0x18b5 |EU......*.|
        call    FAR PTR F_CHKSTK@                      ; 0x18bf 9a +st3 (emitted fixup)
        ; ; 0x18c4 b8 +st2@0x18c5 (->0x1338)
        DB      0B8h,0FFh,0FFh                                  ; 0x18c4 |...|
        ; ; 0x18c7 bb ff ff (st5 ->0x189c
        DB      0BBh,0FFh,0FFh                                  ; 0x18c7 |...|
        call    FAR PTR ___InitExceptBlocks            ; 0x18ca 9a +st3 (emitted fixup)
        DB      06Ah,010h                                       ; 0x18cf |j.|
        call    FAR PTR @MenuEntry@0$bnew$qui          ; 0x18d1 9a +st3 (emitted fixup)
        ; ; 0x18d6 (NOT pop cx)
        DB      083h,0C4h,002h,089h,056h,0FCh,089h,046h,0FAh,00Bh,0C2h,074h,027h,0C7h,046h,0E8h; 0x18d6 |....V..F...t'.F.|
        DB      00Eh,000h                                       ; 0x18e6 |..|
        ; ; 0x18e8 arg2.hi
        DB      0FFh,076h,00Ch                                  ; 0x18e8 |.v.|
        ; ; 0x18eb arg2.lo
        DB      0FFh,076h,00Ah,0FFh,076h,0FCh,0FFh,076h,0FAh    ; 0x18eb |.v..v..v.|
        call    FAR PTR @RefArrayAppend$qusususus      ; 0x18f4 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,066h,036h,083h,02Eh,010h,000h,004h,0C7h,046h,0E8h,006h,000h,0EBh; 0x18f9 |...f6......F....|
        DB      000h                                            ; 0x1909 |.|
MABTAIL:
        DB      08Bh,056h,0FCh,08Bh,046h,0FAh,089h,056h,0DAh,089h,046h,0D8h,066h,08Bh,046h,0D8h; 0x190a |.V..F..V..F.f.F.|
        DB      066h,089h,046h,0D4h,0FFh,076h,0D6h,0FFh,076h,0D4h,08Bh,046h,006h,005h,005h,000h; 0x191a |f.F..v..v..F....|
        DB      0FFh,076h,008h,050h                             ; 0x192a |.v.P|
        call    FAR PTR @MenuEntry@0$bctr$qnv          ; 0x192e 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,08Bh,046h,0DCh                   ; 0x1933 |....F.|
        ; ; 0x1939 36 a3 14 00 (inline park)
        DB      036h,0A3h,014h,000h,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x1939 |6....f..]M.|
        ; ; 0x1944 TD -> seg4:0x294a
        DB      0FFh,0FFh,000h,000h,08Fh,040h,0FAh,0FFh,000h,000h,000h,000h,000h,000h,000h,000h; 0x1944 |.....@..........|
        DB      000h,000h,0DCh,0FFh,000h,000h,005h,000h,000h,000h,0FFh,0FFh,006h,000h,005h,000h; 0x1954 |................|
        DB      000h,000h                                       ; 0x1964 |..|
        ; ; 0x1966 st5 SELF -> 0x1944 (the
        DB      0FFh,0FFh                                       ; 0x1966 |..|

        SEG27   ENDS
        END
