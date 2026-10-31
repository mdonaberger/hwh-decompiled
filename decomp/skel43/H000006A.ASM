; H000006A.ASM - HH16 ord-40 (SEG40C) variant of src2/skel27/T000006A.ASM
; [0x0,0x6a) 106 B. Ticket 003-task-skel43-widen (org 20261022-2100,
; lane Skel43Widen). Bytes = the M16 cell with the twin DGROUP immediates
; bound to HH16's values (0 sites, re-measured this session; class
; law A: HH=M16+0x1AE/UN=M16-0x640, B: HH=M16+0x3D74/UN=M16+0x345C);
; every other byte identical. Gate:
;   python3 src2/skel43/../skel27/obj_gate.py --target iso_extract/HH16.EXE --ordinal 40 \
;       --asm src2/skel43/H000006A.ASM=0x0-0x6a
; T000006A.ASM - MAIN16 ord-55 cell [0x0000,0x006a) (106 B of 15,716; seg 55 gid 0x11b0). TRUE TRIPLE:
; one cell set serves MAIN16-55 + HH16-40 + UNLOCK-40
; (47,148 B per pass; pairwise 99.76%, the only deltas the
; 19 x 2-B DGROUP-immediate runs - literal-debt rows).
; Session-19 LAW: DB-verbatim + far-call mnemonics only;
; gated by src2/skel27/obj_gate.py --asm. Ticket 002, run
; 20261022-1903, lane Ord55Triple. WIRED 20261022 (ticket 006-task-megawire).

        .286

; PROVIDERS (EXTRN demanded by this cell's far calls):
        EXTRN   @Op1_0113$qnv:FAR
        EXTRN   @Op1_48a6$qnv:FAR
        EXTRN   @Op40_2839$qnv:FAR
        EXTRN   __GetDGROUP:FAR

        PUBLIC  @Op40_0000$qnv
        PUBLIC  @Op40_0060$qnv

SEG40C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG40C

Z0000:
@Op40_0000$qnv:
        DB 08Eh, 0C0h, 08Bh, 0D3h, 08Bh, 0CDh, 026h, 08Bh, 05Fh, 004h, 003h, 0D9h, 036h, 089h, 057h, 006h ; 0x0000
        DB 036h, 089h, 047h, 008h, 08Bh, 0C4h, 005h, 004h, 000h, 036h, 089h, 047h, 00Ah ; 0x0010
        call    FAR PTR __GetDGROUP     ; 0x001d 9a +st3 -> (1,0x011b) EMITTED (the G2 MAIN16-coordinate re-bind law, 017 Â§5-b: the iso census target (1,0x11b) = __GetDGROUP@0x11b in C0W; the seat @Op1_0113$qnv mints at (1,0x0113) the MAIN16 coordinate, 122 Â§1.1; the @Op1_0113 EXTRN row is kept dead, the 127 law)
        DB 036h, 089h, 047h, 00eh, 036h, 089h, 077h, 010h, 036h, 0c7h, 047h, 002h  ; 0x0022
        DB      0ffh, 0ffh                     ; 0x002e +st5 -> (40,0x2839) X2942 (XSegRevert-113: was DW SEG @Op40_2839$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 036h, 0c7h                             ; 0x0030
        DB 047h, 004h                             ; 0x0032
        DB      000h, 000h              ; 0x0034 +st2 -> (40,0x2839) X2942 (BandDrift43-117: was DW OFFSET @Op40_2839$qnv; iso placeholder + st2_sites.json loc2 fd52 disp0 row)
        DB 036h, 0c7h, 047h, 00ch, 000h, 000h, 036h, 0c7h, 047h, 012h, 000h, 000h  ; 0x0036
        DB 036h, 0A1h, 010h, 000h, 036h, 089h, 047h, 01Ah, 036h, 0A1h, 012h, 000h, 036h, 089h, 047h, 01Ch ; 0x0042
        DB 036h, 0A1h, 014h, 000h, 036h, 089h, 007h, 036h, 089h, 01Eh, 014h, 000h, 0CBh, 000h ; 0x0052
FN0060:
@Op40_0060$qnv:
        DB 056h, 057h                          ; 0x0060
        call    FAR PTR @Op1_48a6$qnv   ; 0x0062 9a +st3 -> (1,0x48a6) EMITTED
        DB 05Fh, 05Eh, 0CBh                    ; 0x0067

SEG40C  ENDS
        END
