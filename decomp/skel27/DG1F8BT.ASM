; DG1F8BT.ASM - the ord-26 G2-data cell (2/2): the -Vs far-vtable
; instance + the 12-B far this-adjustor thunk [0x1f8b,0x1fff) = 116 B
; of MAIN16.DLL seg 26 (ticket 001-task-ec1354-reladder, org run
; 20261022-1613, session 17; the ord26-gaps §2 span-5 disposition -
; the DG-cell idiom applied to the SEG26C data band, ruling (b) scope
; item 3; lands SEG26C at 8,191 EXACT physical with EC1354L + DGFD3T).
;
; STRUCTURE (all offsets = target SEG26C; byte-verbatim DB runs):
;   [0x1f8b,0x1ff3) 104 B  the -Vs far-vtable: 26 pointer slots at 4-B
;                          pitch. 24 slots carry relocation records
;                          (entries -> seg2 x10, seg51 x5, seg26 x6
;                          incl. (26,0x1814) = ED @0x1fe3 and (26,
;                          0x1706) = fn@0x1706 @0x1fe7, seg8, seg9,
;                          seg21); slot 2 [0x1f8f) is the NULL slot
;                          `00 00 00 00` unpatched; slot 25 [0x1feb)
;                          carries the LITERAL `18 00 5c 00` (no
;                          record - the vt's own meta pair)
;   [0x1ff3,0x1fff)  12 B  the far this-adjustor thunk: `8b dc` (mov
;                          bx,sp) `36 83 47 04 e8` (add word ptr
;                          ss:[bx+4], -24) `ea ff ff 00 00` (jmp far
;                          -> (26,0x1507) = @CastFree, delta -24) -
;                          the vtable's last entry (site 0x1fef)
;                          points here
;
; FIXUP AUTHORING (target zone = 25 records): ALL 25 DEFER-RAW (the
; H26HEAD head-1 DATA law - pred26-gated as raw/debt). The G2
; cutover converts the vtable to `DD FAR PTR` directive form: the 6
; seg-26 slots bind then-existing publics - (26,0x1507)/(26,0x15bb)
; = EC1354L's @CastFree$qnvus/@CastDup$qnvul (published THIS session),
; (26,0x1706)/(26,0x1814) = TU1724's fn@0x1706 + ED (the ruling's G2
; publication obligation - draft-derived spellings then), (26,0x19d9)
; = CASTTU's fnB region, (26,0x1ff3) = the thunk label (in-cell);
; the cross-seg slots (seg2/seg8/seg9/seg21/seg51) bind their
; segments' publics at the G2 cutover. The jmp-far's (26,0x1507) half
; converts with the EC1354L binding. Every conversion is
; directive-shaped, no byte moves.
;
; SEGMENT: SEG26C WORD USE16 PUBLIC 'CODE' (the vt instance lives at
; the physical tail of the target's ord-26; the cell merges into the
; same physical). No labels published. TASM cell: /ml /t.
        .386

        EXTRN   @CastFree$qnvus:FAR   ; fixpar2 demand
        EXTRN   @CastDup$qnvul:FAR   ; fixpar2 demand
        EXTRN   L19D9:FAR   ; fixpar2 demand
        EXTRN   ED1814:FAR   ; fixpar2 demand
        EXTRN   F1706:FAR   ; fixpar2 demand
SEG26C  SEGMENT BYTE USE16 PUBLIC 'CODE'

; -- the far-vtable instance [0x1f8b,0x1ff3): 26 slots x 4 B --
; MINTS TQ2Ledger16 (readout 027): @Op26_1f8b$qnv - additive home at
; the standing row start (zero image bytes).
        PUBLIC  @Op26_1f8b$qnv
@Op26_1f8b$qnv:
        DB 0FFh,0FFh,000h,000h          ; 0x1f8b [0]  -> (8,0x1cd5) RAW
        DB 000h,000h,000h,000h          ; 0x1f8f [1]  NULL (unpatched)
        DD      FAR PTR @CastFree$qnvus         ; 0x1f93 [2]  -> (26,0x1507) EMITTED (fixpar2)
        DB 0FFh,0FFh,000h,000h          ; 0x1f97 [3]  -> (2,0x1d86) RAW
        DB 0FFh,0FFh,000h,000h          ; 0x1f9b [4]  -> (51,0x1e72) RAW
        DB 0FFh,0FFh,000h,000h          ; 0x1f9f [5]  -> (2,0x17d2) RAW
        DB 0FFh,0FFh,000h,000h          ; 0x1fa3 [6]  -> (2,0x1793) RAW
        DB 0FFh,0FFh,000h,000h          ; 0x1fa7 [7]  -> (2,0x17f2) RAW
        DB 0FFh,0FFh,000h,000h          ; 0x1fab [8]  -> (2,0x18d8) RAW
        DB 0FFh,0FFh,000h,000h          ; 0x1faf [9]  -> (2,0x18ed) RAW
        DB 0FFh,0FFh,000h,000h          ; 0x1fb3 [10] -> (2,0x1902) RAW
        DB 0FFh,0FFh,000h,000h          ; 0x1fb7 [11] -> (2,0x1919) RAW
        DB 0FFh,0FFh,000h,000h          ; 0x1fbb [12] -> (2,0x1954) RAW
        DD      FAR PTR @CastDup$qnvul          ; 0x1fbf [13] -> (26,0x15bb) EMITTED (fixpar2)
        DB 0FFh,0FFh,000h,000h          ; 0x1fc3 [14] -> (2,0x1b92) RAW
        DB 0FFh,0FFh,000h,000h          ; 0x1fc7 [15] -> (21,0x19ce) RAW
        DB 0FFh,0FFh,000h,000h          ; 0x1fcb [16] -> (51,0x1784) RAW
        DD      FAR PTR L19D9                   ; 0x1fcf [17] -> (26,0x19d9) EMITTED (fixpar2)
        DB 0FFh,0FFh,000h,000h          ; 0x1fd3 [18] -> (51,0x1821) RAW
        DB 0FFh,0FFh,000h,000h          ; 0x1fd7 [19] -> (51,0x1849) RAW
        DB 0FFh,0FFh,000h,000h          ; 0x1fdb [20] -> (51,0x1871) RAW
        DB 0FFh,0FFh,000h,000h          ; 0x1fdf [21] -> (9,0x0c1a) RAW
        DD      FAR PTR ED1814                  ; 0x1fe3 [22] -> (26,0x1814) EMITTED (fixpar2)
        DD      FAR PTR F1706                   ; 0x1fe7 [23] -> (26,0x1706) EMITTED (fixpar2)
        DB 018h,000h,05Ch,000h          ; 0x1feb [24] LITERAL (no rec)
        DD      FAR PTR FN1FF3                  ; 0x1fef [25] -> (26,0x1ff3) EMITTED (fixpar2)
; -- the far this-adjustor thunk [0x1ff3,0x1fff): 12 B --
FN1FF3  LABEL BYTE                               ; fixpar2 in-cell thunk pin (0x1ff3)
        DB 08Bh,0DCh                    ; 0x1ff3 mov bx, sp
        DB 036h,083h,047h,004h,0E8h     ; 0x1ff5 add word ptr
                                        ;             ss:[bx+4], -24
        DB      0EAh,0FFh,0FFh,000h,000h                ; 0x1ffa st3 -> (26,0x1507) REVERTED 001-r1 (the rewrite fires on jmp far too: ea -> 90 90 e9 rel16, record dropped - law L8; record re-filed to the G2 ledger)
                                        ;        (@CastFree, delta -24)

SEG26C  ENDS
        END
