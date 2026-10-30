; T7907AC.ASM - MAIN16 ord-39 TAIL data run [0x0790,0x07ac) = 28
; B: the far-entry table - 7 POINTER rows, all ff ff 00 00 on disk.
; DB-verbatim period TASM (ticket 003-task-ord39, org run 20261022-1903).
; WIRED 20261022 (ticket 006-task-megawire).
;
; FIXUP LEDGER (6 records, all raw/debt): (29,0x1735) @0x0790 - the
; segment's only seg-29 edge; SELF x4 - the far entries (39,0x0307)=FN0307,
; (39,0x0360)=FN0360, (39,0x0454)=FN0454, (39,0x06cd)=FN06CD (PUBLICs at
; wiring); (7,0x03ae) @0x07a4. These rows are what the 25 t1=39
; consumer records across the binary name - the FN025C convention's
; siblings.
;
; PARITY: start 0x0790 even, 28 B, end 0x07ac even; SEGDEF WORD (the odd-start law - TLINK pads WORD segdefs to even).
        .286

SEG39C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG39C

; MINTS TQ5B (readout 028): @Op39_0790$qnv @0x0790 (zero image bytes).
        PUBLIC  @Op39_0790$qnv
@Op39_0790$qnv  LABEL   BYTE

        DB 0FFh, 0FFh, 00h, 00h, 00h, 00h, 00h, 00h  ; 0x0790 | st3@0x0790 data debt (29,0x1735) @Op29_1735$qnv
        DB 0FFh, 0FFh, 00h, 00h                  ; 0x0798 | st3@0x0798 self far-entry debt (39,0x307)=FN0307, PUBLICs at wiri
        DB 0FFh, 0FFh, 00h, 00h                  ; 0x079c | st3@0x079c self far-entry debt (39,0x360)=FN0360, PUBLICs at wiri
        DB 0FFh, 0FFh, 00h, 00h                  ; 0x07a0 | st3@0x07a0 self far-entry debt (39,0x454)=FN0454, PUBLICs at wiri
        DB 0FFh, 0FFh, 00h, 00h                  ; 0x07a4 | st3@0x07a4 9a/data debt (7,0x03ae) @Op7_3ae$qnv
        DB 0FFh, 0FFh, 00h, 00h                  ; 0x07a8 | st3@0x07a8 self far-entry debt (39,0x6cd)=FN06CD, PUBLICs at wiri

SEG39C  ENDS
        END
