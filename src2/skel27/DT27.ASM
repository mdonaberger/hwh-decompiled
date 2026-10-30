; DT27.ASM - the menu method table at content (DgroupTicket landing,
; convergence-loop 2026-10-21 boot 5): 112 B [0x0dd4,0x0e44) =
;   [0x0dd4,0x0e34)  96 B  the 24 far method slots. METHOD-TABLE
;                          AUTHORING (2026-10-21, host-side): the six
;                          intra-band slots land as real `DD FAR PTR`
;                          fixups (target: one st=3 POINTER record per
;                          slot, t1=27; the target image keeps ffff/0000
;                          placeholders — the loader patches both words);
;                          slot [1] is a raw NULL (00 00 00 00, NO fixup
;                          in the target — not a masked cell); the 17
;                          cross-segment slots (s8 x1, s2 x10, s21 x1,
;                          s9 x2, s51 x3) stay verbatim ffff/0000
;                          placeholders — NOT authorable in the band
;                          link (target publics live in segs that do not
;                          exist yet); they convert to `DD FAR PTR` at
;                          the full-link cutover. Entry map (gap-tickets
;                          2026-10-21 census, verified against the
;                          target fixup table fix-by-fix):
;     [0] s8:1ecd        [9]  s2:18ed       [17] s27:0c18 LANDED
;     [1] NULL raw       [10] s2:1902       [18] s27:0be1 LANDED
;     [2] s27:07e5 LANDED  [11] s2:1919     [19] s51:1849
;     [3] s2:1d86        [12] s2:1954       [20] s9:0a26
;     [4] s51:1e72       [13] s27:0871 LANDED  [21] s9:0c1a
;     [5] s2:17d2        [14] s2:1b92       [22] s27:0afa LANDED
;     [6] s2:1793        [15] s21:19ce      [23] s27:0982 LANDED
;     [7] s2:17f2        [16] s51:1784
;     [8] s2:18d8
;   [0x0e34,0x0e44)  16 B  the 0x18/0x5c/self-ref tail: words 0x18/0x5c
;                          + the far slot LANDED as `DD FAR PTR
;                          _MenuTemplate` (target: st=3 POINTER,
;                          t1=27, ->0x0e3c = the 8 template bytes that
;                          follow — the template self-reference) + the
;                          8 raw template bytes under _MenuTemplate.
; _MenuEntryMethods / _MenuMethods stay aliased publics (ACTR10D0
; externs _MenuEntryMethods, MNE075A externs _MenuMethods; the target
; has ONE table).
; RETIRED with the POP1AE2 render re-home (cutover-prep sec.5/6.7
; coupling): the 16-B _PopupTemplate stand-in — POP1AE2 now pushes the
; s27:0x1338 constant pair through ZUM27's end label (the target's
; template value IS band 0x1338 = the ZUM table end / MEI-B head).
        .286
SEG27   SEGMENT WORD PUBLIC 'CODE'
; MINTS TQ1 (readout 026): @Op27_0dd4$qnv (additive home at the standing row start; zero image bytes)
        PUBLIC  @Op27_0dd4$qnv
@Op27_0dd4$qnv  LABEL   BYTE
        PUBLIC _MenuEntryMethods
        PUBLIC _MenuMethods
        EXTRN   @MenuEntryDtor$qnvus:FAR        ; GB07E5   s27:0x07e5
        EXTRN   @MenuEntryDup$qnvt1:FAR         ; GA04C4   s27:0x0871
        EXTRN   @MenuEntryUnlinkHide$qn13MENUENTRYNODE:FAR ; GB0C18 s27:0x0c18
        EXTRN   @MenuEntryUnlink$qn13MENUENTRYNODE:FAR    ; GB0BE1 s27:0x0be1
        EXTRN   @MenuEntryFormat$qnvt1:FAR      ; GA04C4   s27:0x0afa
        EXTRN   @MenuEntryBuild$qnvt1us:FAR     ; GA04C4   s27:0x0982
_MenuEntryMethods LABEL WORD
_MenuMethods     LABEL WORD
        DB 0ffh,0ffh,000h,000h                  ; [0]  s8:1ecd (defer)
        DB 000h,000h,000h,000h                  ; [1]  NULL - raw, no fixup
        DD  FAR PTR @MenuEntryDtor$qnvus        ; [2]  s27:07e5 LANDED
        DB 0ffh,0ffh,000h,000h                  ; [3]  s2:1d86 (defer)
        DB 0ffh,0ffh,000h,000h                  ; [4]  s51:1e72 (defer)
        DB 0ffh,0ffh,000h,000h                  ; [5]  s2:17d2 (defer)
        DB 0ffh,0ffh,000h,000h                  ; [6]  s2:1793 (defer)
        DB 0ffh,0ffh,000h,000h                  ; [7]  s2:17f2 (defer)
        DB 0ffh,0ffh,000h,000h                  ; [8]  s2:18d8 (defer)
        DB 0ffh,0ffh,000h,000h                  ; [9]  s2:18ed (defer)
        DB 0ffh,0ffh,000h,000h                  ; [10] s2:1902 (defer)
        DB 0ffh,0ffh,000h,000h                  ; [11] s2:1919 (defer)
        DB 0ffh,0ffh,000h,000h                  ; [12] s2:1954 (defer)
        DD  FAR PTR @MenuEntryDup$qnvt1         ; [13] s27:0871 LANDED
        DB 0ffh,0ffh,000h,000h                  ; [14] s2:1b92 (defer)
        DB 0ffh,0ffh,000h,000h                  ; [15] s21:19ce (defer)
        DB 0ffh,0ffh,000h,000h                  ; [16] s51:1784 (defer)
        DD  FAR PTR @MenuEntryUnlinkHide$qn13MENUENTRYNODE ; [17] 0c18 LANDED
        DD  FAR PTR @MenuEntryUnlink$qn13MENUENTRYNODE     ; [18] 0be1 LANDED
        DB 0ffh,0ffh,000h,000h                  ; [19] s51:1849 (defer)
        DB 0ffh,0ffh,000h,000h                  ; [20] s9:0a26 (defer)
        DB 0ffh,0ffh,000h,000h                  ; [21] s9:0c1a (defer)
        DD  FAR PTR @MenuEntryFormat$qnvt1      ; [22] s27:0afa LANDED
        DD  FAR PTR @MenuEntryBuild$qnvt1us     ; [23] s27:0982 LANDED
        DB 018h,000h,05ch,000h                  ; tail words 0x18/0x5c
        DD  FAR PTR _MenuTemplate               ; tail self-ref LANDED
_MenuTemplate   LABEL BYTE                      ; s27:0x0e3c, 8 raw bytes
        DB 08bh,0dch,036h,083h,047h,004h,0e8h,0eah
SEG27   ENDS
        END
