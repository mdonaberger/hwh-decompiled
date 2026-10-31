; H55B.ASM - HH16 ord-40 (SEG40C) variant of src2/skel27/T55B.ASM
; [0x6a,0x363) 761 B. Ticket 003-task-skel43-widen (org 20261022-2100,
; lane Skel43Widen). Bytes = the M16 cell with the twin DGROUP immediates
; bound to HH16's values (0 sites, re-measured this session; class
; law A: HH=M16+0x1AE/UN=M16-0x640, B: HH=M16+0x3D74/UN=M16+0x345C);
; every other byte identical. Gate:
;   python3 src2/skel43/../skel27/obj_gate.py --target iso_extract/HH16.EXE --ordinal 40 \
;       --asm src2/skel43/H55B.ASM=0x6a-0x363
; T006A0363.ASM - MAIN16 ord-55 cell [0x006a,0x0363) (761 B of 15,716; seg 55 gid 0x11b0). TRUE TRIPLE:
; one cell set serves MAIN16-55 + HH16-40 + UNLOCK-40
; (47,148 B per pass; pairwise 99.76%, the only deltas the
; 19 x 2-B DGROUP-immediate runs - literal-debt rows).
; Session-19 LAW: DB-verbatim + far-call mnemonics only;
; gated by src2/skel27/obj_gate.py --asm. Ticket 002, run
; 20261022-1903, lane Ord55Triple. WIRED 20261022 (ticket 006-task-megawire).

        .286

; PROVIDERS (EXTRN demanded by this cell's far calls):
        EXTRN   @Op1_14db$qnv:FAR
        EXTRN   @Op1_22ee$qnv:FAR
        EXTRN   @Op1_48a6$qnv:FAR
        EXTRN   @Op1_1b2b$qnv:FAR
        EXTRN   @Op1_2a06$qnv:FAR
        EXTRN   @Op40_0060$qnv:FAR

        PUBLIC  @Op40_00f4$qnv
        PUBLIC  @Op40_019f$qnv
        PUBLIC  @Op40_00dc$qnv
        PUBLIC  @Op40_01b9$qnv
        PUBLIC  @Op40_030b$qnv
SEG40C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG40C

Z006A:
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 004h, 056h, 057h, 016h ; 0x006a
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x000b 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 057h, 00Ch ; 0x0079
        DB 026h, 08Bh, 047h, 00Ah, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 08Bh, 046h, 006h, 00Bh, 046h, 008h ; 0x0089
        DB 074h, 020h, 016h                    ; 0x0099
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0033 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 08Bh, 056h, 008h, 08Bh ; 0x00a1
        DB 046h, 006h, 026h, 089h, 057h, 00Ch, 026h, 089h, 047h, 00Ah, 016h ; 0x00b1
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0053 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Ch, 05Fh, 012h ; 0x00c1
        DB 08bh, 056h, 0feh, 08bh, 046h, 0fch, 05fh, 05eh, 0c9h, 04dh, 0cbh  ; 0x00d1
@Op40_00dc$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x00dc)
        DB 000h, 000h, 000h, 000h                 ; 0x00dc
        DD      FAR PTR @Op40_019f$qnv            ; 0x0076 dd +st3 -> (40,0x019f) X2942
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x00e4
        DB 000h, 000h, 000h                       ; 0x00f1
@Op40_00f4$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x00f4)
        DB 000h, 000h, 000h, 000h                 ; 0x00f4
        DB 0e2h, 0ffh, 000h, 000h, 003h, 000h     ; 0x00f8
        DD      FAR PTR @Op40_00dc$qnv            ; 0x0094 dd +st3 -> (40,0x00dc) X2942
        DB 000h, 000h, 004h, 000h                 ; 0x0102
FN0106:
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 026h, 056h, 057h, 0b8h  ; 0x0106
        DB      0ffh, 0ffh              ; 0x00a6 +st2 -> (40,0x0060) X2942 (BandDrift43-117: was DW OFFSET @Op40_0060$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh                                   ; 0x0112
        DW      SEG     @Op40_00f4$qnv            ; 0x00a9 +st5 -> (40,0x00f4) X2942
        DB 090h                                   ; 0x0115
        DB 00Eh, 0E8h, 0C3h, 03Bh, 08Ch, 05Eh, 0DEh ; 0x0116  ; e8 -> 0x3cdd cross-cell
        CALL    FAR PTR @Op1_2a06$qnv             ; 0x00b4 9a +st3 -> (1,0x2a06) X2942
        DB 016h                                ; 0x0122
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x00ba 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 057h, 00Ch ; 0x0128
        DB 026h, 08Bh, 047h, 00Ah, 089h, 056h, 0DCh, 089h, 046h, 0DAh, 0C7h, 046h, 0EEh, 006h, 000h, 016h ; 0x0138
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x00df 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 083h, 07Fh, 012h ; 0x014d
        DB 000h, 075h, 016h, 016h              ; 0x015d
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x00f8 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Ch, 05Fh, 012h ; 0x0166
        DB 016h                                ; 0x0176
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x010e 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 047h, 012h ; 0x017c
        DB 089h, 046h, 0E0h, 08Eh, 05Eh, 0E0h, 0FFh, 05Eh, 0DAh, 08Eh, 05Eh, 0DEh, 0C7h, 046h, 0EEh, 000h ; 0x018c
        DB 000h, 0ebh, 008h                       ; 0x019c
@Op40_019f$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x019f)
        DB 08eh, 05eh, 0deh, 090h, 00eh, 0e8h, 00bh, 01fh  ; 0x019f
        call    FAR PTR @Op1_48a6$qnv   ; 0x01a7 9a +st3 -> (1,0x48a6) EMITTED
        DB 0FFh, 076h, 0E2h, 090h, 00Eh, 0E8h, 09Ah, 03Bh, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x01ac  ; e8 -> 0x3d4e cross-cell
FN01B9:
@Op40_01b9$qnv:
        DB 056h, 057h, 00Eh, 0E8h, 047h, 0FFh, 05Fh, 05Eh, 0CBh, 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 004h ; 0x01b9  ; e8 -> 0x0106 intra-cell
        DB 056h, 057h, 016h                    ; 0x01c9
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0163 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 057h, 010h ; 0x01d1
        DB 026h, 08Bh, 047h, 00Eh, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 08Bh, 046h, 006h, 00Bh, 046h, 008h ; 0x01e1
        DB 074h, 020h, 016h                    ; 0x01f1
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x018b 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 08Bh, 056h, 008h, 08Bh ; 0x01f9
        DB 046h, 006h, 026h, 089h, 057h, 010h, 026h, 089h, 047h, 00Eh, 016h ; 0x0209
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x01ab 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Ch, 05Fh, 014h ; 0x0219
        DB 08Bh, 056h, 0FEh, 08Bh, 046h, 0FCh, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x0229
FN0234:
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 006h, 056h, 057h, 016h ; 0x0234
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x01d5 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 057h, 010h ; 0x0243
        DB 026h, 08Bh, 047h, 00Eh, 089h, 056h, 0FCh, 089h, 046h, 0FAh, 016h ; 0x0253
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x01f5 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 083h, 07Fh, 014h ; 0x0263
        DB 000h, 075h, 016h, 016h              ; 0x0273
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x020e 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Ch, 05Fh, 014h ; 0x027c
        DB 016h                                ; 0x028c
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0224 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 047h, 014h ; 0x0292
        DB 089h, 046h, 0FEh, 01Eh, 08Eh, 05Eh, 0FEh, 0FFh, 05Eh, 0FAh, 01Fh ; 0x02a2
        call    FAR PTR @Op1_48a6$qnv   ; 0x02ad 9a +st3 -> (1,0x48a6) EMITTED
        DB 05Fh, 05Eh, 0C9h, 04Dh, 0CBh, 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 008h, 056h, 057h, 08Bh, 046h ; 0x02b2
        DB 006h, 00Bh, 046h, 008h, 075h, 004h, 033h, 0C0h, 0EBh, 03Ah, 0C4h, 05Eh, 006h, 003h, 05Eh, 00Ah ; 0x02c2
        DB 026h, 08Bh, 007h, 08Ch, 05Eh, 0FEh, 089h, 046h, 0FCh, 0C4h, 05Eh, 0FCh, 08Bh, 056h, 0FEh, 08Bh ; 0x02d2
        DB 046h, 0FCh, 026h, 02Bh, 047h, 0FEh, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 0C4h, 05Eh, 0FCh, 026h ; 0x02e2
        DB 08Bh, 057h, 0FAh, 026h, 08Bh, 047h, 0F8h, 089h, 056h, 0FAh, 089h, 046h, 0F8h, 0C4h, 05Eh, 0F8h ; 0x02f2
        DB 026h, 08Bh, 047h, 01Ah, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh                    ; 0x0302
@Op40_030b$qnv:
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 008h                    ; 0x030b
        DB 056h, 057h, 08Bh, 046h, 006h, 00Bh, 046h, 008h, 075h, 004h, 033h, 0C0h, 0EBh, 03Eh, 0C4h, 05Eh ; 0x0312
        DB 006h, 003h, 05Eh, 00Ah, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h, 089h, 056h, 0FEh, 089h, 046h ; 0x0322
        DB 0FCh, 0C4h, 05Eh, 0FCh, 08Bh, 056h, 0FEh, 08Bh, 046h, 0FCh, 026h, 02Bh, 047h, 0FEh, 089h, 056h ; 0x0332
        DB 0FEh, 089h, 046h, 0FCh, 0C4h, 05Eh, 0FCh, 026h, 08Bh, 057h, 0FAh, 026h, 08Bh, 047h, 0F8h, 089h ; 0x0342
        DB 056h, 0FAh, 089h, 046h, 0F8h, 0C4h, 05Eh, 0F8h, 026h, 08Bh, 047h, 01Ah, 05Fh, 05Eh, 0C9h, 04Dh ; 0x0352
        DB 0CBh                                ; 0x0362

SEG40C  ENDS
        END
