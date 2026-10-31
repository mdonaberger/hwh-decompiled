; H3C2FD64.ASM - HH16 ord-40 (SEG40C) variant of src2/skel27/T3C2FD64.ASM
; [0x3c2f,0x3d64) 309 B. Ticket 003-task-skel43-widen (org 20261022-2100,
; lane Skel43Widen). Bytes = the M16 cell with the twin DGROUP immediates
; bound to HH16's values (0 sites, re-measured this session; class
; law A: HH=M16+0x1AE/UN=M16-0x640, B: HH=M16+0x3D74/UN=M16+0x345C);
; every other byte identical. Provider publics ACTIVE and re-pinned
; to EXE coordinates (the @Op40_045d-class names answer SEG41C's
; EXTRNs from the REAL SEG40C code; the pinning law checks them in
; the gate). Gate:
;   python3 src2/skel43/../skel27/obj_gate.py --target iso_extract/HH16.EXE --ordinal 40 \
;       --asm src2/skel43/H3C2FD64.ASM=0x3c2f-0x3d64
; T3C2FD64.ASM - MAIN16 ord-55 cell [0x3c2f,0x3d64) (309 B of 15,716; seg 55 gid 0x11b0). TRUE TRIPLE:
; one cell set serves MAIN16-55 + HH16-40 + UNLOCK-40
; (47,148 B per pass; pairwise 99.76%, the only deltas the
; 19 x 2-B DGROUP-immediate runs - literal-debt rows).
; Session-19 LAW: DB-verbatim + far-call mnemonics only;
; gated by src2/skel27/obj_gate.py --asm. Ticket 002, run
; 20261022-1903, lane Ord55Triple. WIRED 20261022 (ticket 006-task-megawire).
;
; STRUCTURE (target zone = 9 records: 3 emitted + 6 debt):
;   [0x3c2f,0x3cb6)  135 B classlib TD island ('Bad_cast' @0x3c39,
;       'Bad_typeid' @0x3c4d, 'typeinfo *' @0x3c63, 'typeinfo'
;       @0x3ca0), raw DB; 4 x st3 (55,*) RAW/DEBT slots.
;   [0x3cb6,0x3cc9)  thunk A (FN3CB6): push ss; lcall (1,0x14db);
;       pop cx; mov bx,ax; mov es,dx; es:[bx+2]/es:[bx] loads; retf.
;   [0x3cc9,0x3cdc)  thunk B (FN3CC9): same shape, +6/+4 fields.
;   [0x3cdd,0x3d4e)  fragment C (FN3CDD): typeinfo store - ss:[bx+N]
;       object writes; lcall (1,0x113); armed pair st5/st2 imm-lits
;       -> (55,0x2839) vtable slot; push-cs/near-call far-thunk idiom
;       into A (0x3d21) and B (0x3d3b); retf.
;   [0x3d4e,0x3d64)  member fn (FN3D4E): -V frame (45/4d bracket);
;       push cs / near-call thunk B (0x3d53); retf 2.
; PUBLICS at wiring (parked convention): @Op40_3cb6$qnv = FN3CB6
;   (ord-56 x10 CALL), @Op40_3cdd$qnv = FN3CDD (x12), @Op40_3d4e$qnv
;   = FN3D4E (x12); FN3CC9 stays cell-local (near 0x3d3b/0x3d53).
; RE-AUTHOR 2026-10-22 (ticket 002, run 20261022-1903): mnemonic body
; converted to DB-verbatim under the session-19 obj_gate law - bytes
; identical (pred26 309/309 HARD DIFFS 0 before and after); @Op1_113
; renamed @Op1_0113 per the parked-cell 4-digit convention; SEGMENT
; WORD -> BYTE (odd-start law; this cell lands at odd 0x3c2f as the
; LAST ord-55 contribution, segment ends even 0x3d64).

        .286

; PROVIDERS (EXTRN demanded by this cell's far calls):
        EXTRN   @Op1_0113$qnv:FAR
        EXTRN   @Op1_14db$qnv:FAR
        EXTRN   @Op40_36f0$qnv:FAR
        EXTRN   @Op1_1b2b$qnv:FAR
        EXTRN   @Op40_2839$qnv:FAR
        EXTRN   __GetDGROUP:FAR

; wiring 20261022 (ticket 006-task-megawire): the parked ord-56 cells'
; far records (10+12+12 at 3cb6/3cdd/3d4e) bind these publics at the
; link; zero bytes (labels below). RESTORED 2026-10-22 (ticket 004-
; task-grammar-debt): the gate's ASM grammar now parses mangled names
; and pins @Op40_<off>$qnv labels to their offsets.
        PUBLIC  @Op40_3cb6$qnv
        PUBLIC  @Op40_3c7a$qnv
        PUBLIC  @Op40_3c76$qnv
        PUBLIC  @Op40_3cdd$qnv
        PUBLIC  @Op40_3d4e$qnv

SEG40C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG40C

Z3C2F:
        DB 001h, 000h, 001h, 000h, 00Ah, 000h, 0FFh, 0FFh, 000h, 000h, 042h, 061h, 064h, 05Fh, 063h, 061h ; 0x3c2f
        DB 073h, 074h, 000h, 000h, 001h, 000h, 001h, 000h, 00Ah, 000h, 0FFh, 0FFh, 000h, 000h, 042h, 061h ; 0x3c3f
        DB 064h, 05Fh, 074h, 079h, 070h, 065h, 069h, 064h, 000h, 000h, 004h, 000h, 010h, 020h, 00Ah, 000h ; 0x3c4f
        DD      FAR PTR @Op40_3c7a$qnv            ; 0x0030 dd +st3 -> (40,0x3c7a) X2942
        DB 074h, 079h, 070h, 065h, 069h, 06eh, 066h, 06fh, 020h, 02ah, 000h  ; 0x3c63
        DD      FAR PTR @Op40_3c7a$qnv            ; 0x003f dd +st3 -> (40,0x3c7a) X2942
        DB 000h, 000h, 000h, 000h                 ; 0x3c72
@Op40_3c76$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x3c76)
        DD      FAR PTR @Op40_36f0$qnv            ; 0x0047 dd +st3 -> (40,0x36f0) X2942
@Op40_3c7a$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x3c7a)
        DB 008h, 000h, 003h, 000h, 026h           ; 0x3c7a
        DB 000h, 000h, 000h, 073h, 010h, 030h, 000h, 034h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3c7f
        DB 5 dup(000h)                         ; 0x3c8f
        DB 001h, 000h, 001h, 000h                 ; 0x3c94
        DD      FAR PTR @Op40_36f0$qnv            ; 0x0069 dd +st3 -> (40,0x36f0) X2942
        DB 005h, 000h, 038h, 000h, 074h, 079h, 070h, 065h  ; 0x3c9c
        DB 069h, 06Eh, 066h, 06Fh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3ca4
        DB 000h, 000h                          ; 0x3cb4
FN3CB6:
@Op40_3cb6$qnv:                         ; = FN3CB6 (the ord-56 wiring public)
        DB 016h                                ; 0x3cb6
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0089 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h, 0CBh ; 0x3cbc
FN3CC9:
        DB 016h                                ; 0x3cc9
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x009c 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 08Bh, 057h, 006h, 026h, 08Bh, 047h, 004h, 0CBh ; 0x3ccf
FN3CDD:
@Op40_3cdd$qnv:                         ; = FN3CDD (the ord-56 wiring public)
        DB 08Eh, 0C0h, 08Bh, 0D3h, 08Bh, 0CDh, 026h, 08Bh, 05Fh, 004h, 003h, 0D9h, 036h, 089h, 057h, 006h ; 0x3cdd
        DB 036h, 089h, 047h, 008h, 08Bh, 0C4h, 005h, 004h, 000h, 036h, 089h, 047h, 00Ah ; 0x3ced
        call    FAR PTR __GetDGROUP     ; 0x3cfa 9a +st3 -> (1,0x011b) EMITTED (the G2 MAIN16-coordinate re-bind law, 017 Â§5-b: the iso census target (1,0x11b) = __GetDGROUP@0x11b in C0W; the seat @Op1_0113$qnv mints at (1,0x0113) the MAIN16 coordinate, 122 Â§1.1; the @Op1_0113 EXTRN row is kept dead, the 127 law)
        DB 036h, 089h, 047h, 00eh, 036h, 089h, 077h, 010h, 036h, 0c7h, 047h, 002h  ; 0x3cff
        DB      0ffh, 0ffh                     ; 0x00dc +st5 -> (40,0x2839) X2942 (XSegRevert-113: was DW SEG @Op40_2839$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 036h, 0c7h                             ; 0x3d0d
        DB 047h, 004h                             ; 0x3d0f
        DB      000h, 000h              ; 0x00e2 +st2 -> (40,0x2839) X2942 (BandDrift43-117: was DW OFFSET @Op40_2839$qnv; iso placeholder + st2_sites.json loc2 fd52 disp0 row)
        DB 036h, 0c7h, 047h, 00ch, 000h, 000h, 036h, 0c7h, 047h, 012h, 000h, 000h  ; 0x3d13
        DB 053h, 00Eh, 0E8h, 092h, 0FFh, 05Bh, 093h, 08Eh, 0C2h, 026h, 08Bh, 00Fh, 026h, 08Bh, 057h, 002h ; 0x3d1f  ; e8 -> 0x3cb6 intra-cell
        DB 08Bh, 0D8h, 036h, 089h, 04Fh, 01Ah, 036h, 089h, 057h, 01Ch, 053h, 00Eh, 0E8h, 08Bh, 0FFh, 05Bh ; 0x3d2f  ; e8 -> 0x3cc9 intra-cell
        DB 093h, 08Eh, 0C2h, 026h, 08Bh, 00Fh, 026h, 089h, 007h, 08Bh, 0D8h, 036h, 089h, 00Fh, 0CBh ; 0x3d3f
FN3D4E:
@Op40_3d4e$qnv:                         ; = FN3D4E (the ord-56 wiring public)
        DB 045h, 055h, 08Bh, 0ECh, 00Eh, 0E8h, 073h, 0FFh, 08Bh, 05Eh, 006h, 093h, 08Eh, 0C2h, 026h, 089h ; 0x3d4e  ; e8 -> 0x3cc9 intra-cell
        DB 007h, 05Dh, 04Dh, 0CAh, 002h, 000h  ; 0x3d5e

SEG40C  ENDS
        END
