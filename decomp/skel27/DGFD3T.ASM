; DGFD3T.ASM - the ord-26 G2-data cell (1/2): the EH class-descriptor
; table [0x0fd3,0x10c0) = 237 B of MAIN16.DLL seg 26 (ticket
; 001-task-ec1354-reladder, org run 20261022-1613, session 17; the
; ord26-gaps §2 span-2 disposition - the DG-cell idiom applied to the
; SEG26C data band, ruling (b) scope item 3).
;
; STRUCTURE (all offsets = target SEG26C; byte-verbatim DB runs):
;   [0x0fd3,0x0ff6)  35 B  entry 1 - PronounceLimitedDialog: header
;                          `04 00 90 20 0a 00`, the self-descriptor
;                          slot [0x0fd9) -> (26,0x1068) [the entry-2
;                          sibling descriptor], the class name
;                          'PronounceLimitedDialog *' + NUL
;   [0x0ff6,0x1012)  28 B  entry 2 - PronounceDialog: same header
;                          form, self slot [0x0ffc) -> (26,0x1012)
;                          [this descriptor's sub-header], name
;                          'PronounceDialog *' + NUL
;   [0x1012,0x1034)  34 B  entry-2 descriptor body: `36 00` ref,
;                          meta words, the catchable-class link slot
;                          [0x1030) -> (26,0x349) = T349A64's fn@0x349
;                          (the class's destroy fn - the G2 PUBLIC
;                          obligation on T349A64, ord26-gaps §5)
;   [0x1034,0x1058)  36 B  'PronounceDialog' + NUL, meta, TD slot
;                          [0x1048) -> (4,0x29a5) (the seg-4 TD pool)
;   [0x1058,0x1068)  16 B  meta + TD slot [0x1058) -> (4,0x2908)
;   [0x1068,0x1083)  27 B  entry-1 descriptor body (mirrors entry 2;
;                          `26 00` ref at 0x1068 = the self target)
;   [0x1083,0x10a6)  35 B  link slot [0x1086) -> (27,0x36c), meta,
;                          'PronounceLimitedDialog' + NUL
;   [0x10a6,0x10c0)  26 B  TD slots [0x10a6) -> (4,0x29a5) +
;                          [0x10b6) -> (4,0x2908), meta tail
;
; FIXUP AUTHORING (target zone = 9 records): ALL 9 DEFER-RAW (the
; H26HEAD head-1 DATA law - the SEG26C data precedent; pred26-gated as
; raw/debt): 2 self-descriptor POINTERs (26,0x1068)/(26,0x1012), the
; catchable-class link (26,0x349), seg-27 link (27,0x36c), 5 TD-pool
; POINTERs (4,0x2908)x2 + (4,0x29a5)x2 + (4,0x2908)x1... (8 total
; across 0x1048/0x1058/0x10a6/0x10b6 - see the target walk). The G2
; cutover converts the two self slots to `DD FAR PTR` labels in-cell
; (the DG3D28T self-ref law), the (26,0x349) slot to T349A64's G2
; public, the TD/link slots to their cross-seg publics - every
; conversion is directive-shaped, no byte moves.
;
; SEGMENT: SEG26C WORD USE16 PUBLIC 'CODE' (the target's ord-26 holds
; this table inside the code segment; the cell merges into the same
; physical). No labels published. TASM cell: /ml /t.
        .386

        EXTRN   T349:FAR   ; fixpar2 demand
        EXTRN   @PoseDestroy$qnvus:FAR   ; fixpar2 demand
SEG26C  SEGMENT BYTE USE16 PUBLIC 'CODE'
        PUBLIC  @Op26_0fd3$qnv
@Op26_0fd3$qnv LABEL BYTE                          ; fixpar2 provider pin (0x0fd3) = cell start

        DB      004h,000h,090h,020h,00Ah,000h           ; 0x0fd3 ; 0x0fd9 -> (26,0x1068)
        DD      FAR PTR @Op26_1068$qnv                  ; 0x0fd9 st3 -> (26,0x1068) EMITTED (fixpar2)
        DB      050h,072h,06Fh,06Eh,06Fh,075h           ; 0x0fdd ; 0x0fd9 -> (26,0x1068)
        DB 06Eh,063h,065h,04Ch,069h,06Dh,069h,074h,065h,064h,044h,069h,061h,06Ch,06Fh,067h ; 0x0fe3
        PUBLIC  @Op26_0ff6$qnv
        DB      020h,02Ah,000h                          ; 0x0ff3 ; 0x0ffc -> (26,0x1012)
@Op26_0ff6$qnv LABEL BYTE                          ; fixpar2 provider pin (0x0ff6)
        DB      004h,000h,090h,020h,00Ah,000h           ; 0x0ff6
        DD      FAR PTR @Op26_1012$qnv                  ; 0x0ffc st3 -> (26,0x1012) EMITTED (fixpar2)
        DB      050h,072h,06Fh                          ; 0x1000
        DB      06Eh,06Fh,075h,06Eh,063h,065h,044h,069h,061h,06Ch,06Fh,067h,020h,02Ah,000h ; 0x1003
        PUBLIC  @Op26_1012$qnv
@Op26_1012$qnv LABEL BYTE                          ; fixpar2 provider pin (0x1012)
        DB      036h                                    ; 0x1012
        DB 000h,003h,000h,026h,000h,000h,000h,077h,010h,036h,000h,042h,000h,000h,000h,000h ; 0x1013
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,00Bh,000h,00Bh,000h ; 0x1023 ; 0x1030 -> (26,0x349)
        DD      FAR PTR T349                            ; 0x1030 st3 -> (26,0x0349) EMITTED (fixpar2)
        DB      005h,000h,046h,000h,050h,072h,06Fh,06Eh,06Fh,075h,06Eh,063h,065h,044h,069h ; 0x1034
        DB 061h,06Ch,06Fh,067h,000h,0FFh,0FFh,000h,000h,000h,000h,003h,000h,000h,000h,000h ; 0x1043 ; 0x1048 -> (4,0x29a5)
        DB 000h,000h,000h,000h,000h,0FFh,0FFh,000h,000h,016h,000h,0FFh,0FFh,000h,000h,026h ; 0x1053 ; 0x105e -> (4,0x2908); 0x1058 -> (4,0x2908)
        DB      000h,000h,000h,000h,000h                ; 0x1063
        PUBLIC  @Op26_1068$qnv
@Op26_1068$qnv LABEL BYTE                          ; fixpar2 provider pin (0x1068)
        DB      026h,000h,003h,000h,026h,000h,000h,000h,077h,010h,03Eh ; 0x1068
        DB 000h,04Ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h ; 0x1073
        DB      000h,007h,000h                          ; 0x1083 ; 0x1086 -> (27,0x36c)
        DD      FAR PTR @PoseDestroy$qnvus              ; 0x1086 st3 -> (27,0x036c) EMITTED (fixpar2)
        DB      005h,000h,04Eh,000h,050h,072h,06Fh,06Eh,06Fh ; 0x108a ; 0x1086 -> (27,0x36c)
        DB 075h,06Eh,063h,065h,04Ch,069h,06Dh,069h,074h,065h,064h,044h,069h,061h,06Ch,06Fh ; 0x1093
        DB 067h,000h,000h,0FFh,0FFh,000h,000h,000h,000h,003h,000h,000h,000h,000h,000h,000h ; 0x10a3 ; 0x10a6 -> (4,0x29a5)
        DB 000h,000h,000h,0FFh,0FFh,000h,000h,016h,000h,000h,000h,000h,000h ; 0x10b3 ; 0x10b6 -> (4,0x2908); 0x10c0 -> (26,0x1012)

SEG26C  ENDS
        END
