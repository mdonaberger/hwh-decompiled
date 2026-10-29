; T006A0363.ASM - MAIN16 ord-55 cell [0x006a,0x0363) (761 B of 15,716; seg 55 gid 0x11b0). TRUE TRIPLE:
; one cell set serves MAIN16-55 + HH16-40 + UNLOCK-40
; (47,148 B per pass; pairwise 99.76%, the only deltas the
; 19 x 2-B DGROUP-immediate runs - literal-debt rows).
; Session-19 LAW: DB-verbatim + far-call mnemonics only;
; gated by src2/skel27/obj_gate.py --asm. Ticket 002, run
; 20261022-1903, lane Ord55Triple. WIRED 20261022 (ticket 006-task-megawire).
; MINTS 004-st3-mint (fn=0, data=2, record-demand asserted):
;   @Op55_006a$qnv@0x006a, @Op55_01c2$qnv@0x01c2
; MINTS 092-mintall16 (fn=0, data=2; the 114-name carrier-vacate mint, iso-true):
;   @ObjDrop$qnvus@0x2a1 (iso-true 0037:030b)
;   @TallyFree$qususus@0x2a1 (iso-true 0037:030b)


        .286

; PROVIDERS (EXTRN demanded by this cell's far calls):
        EXTRN   @Op1_14db$qnv:FAR
        EXTRN   @Op1_22ee$qnv:FAR
        EXTRN   @Op1_48a6$qnv:FAR

SEG55C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG55C
        PUBLIC  @ObjDrop$qnvus
        PUBLIC  @TallyFree$qususus

Z006A:
@Op55_006a$qnv:
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 004h, 056h, 057h, 016h                                    ; 0x006a
        call    FAR PTR @Op1_14db$qnv   ; 0x0074 9a +st3 -> (1,0x14db) EMITTED
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 057h, 00Ch ; 0x0079
        DB 026h, 08Bh, 047h, 00Ah, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 08Bh, 046h, 006h, 00Bh, 046h, 008h ; 0x0089
        DB 074h, 020h, 016h                    ; 0x0099
        call    FAR PTR @Op1_14db$qnv   ; 0x009c 9a +st3 -> (1,0x14db) EMITTED
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 08Bh, 056h, 008h, 08Bh ; 0x00a1
        DB 046h, 006h, 026h, 089h, 057h, 00Ch, 026h, 089h, 047h, 00Ah, 016h ; 0x00b1
        call    FAR PTR @Op1_14db$qnv   ; 0x00bc 9a +st3 -> (1,0x14db) EMITTED
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Ch, 05Fh, 012h ; 0x00c1
        DB 08Bh, 056h, 0FEh, 08Bh, 046h, 0FCh, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh, 000h, 000h, 000h, 000h, 0FFh ; 0x00d1  ; st3 (55,0x019f) RAW/DEBT
        DB 0FFh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x00e1
        DB 7 dup(000h)                         ; 0x00f1
        DB 0E2h, 0FFh, 000h, 000h, 003h, 000h, 0FFh, 0FFh, 000h, 000h, 000h, 000h, 004h, 000h ; 0x00f8  ; st3 (55,0x00dc) RAW/DEBT
FN0106:
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 026h, 056h, 057h, 0B8h, 0FFh, 0FFh, 0BBh, 0FFh, 0FFh, 090h ; 0x0106  ; st5 (55,0x00f4) IMM-LIT/DEBT; st2 (55,0x0060) IMM-LIT/DEBT
        DB 00Eh, 0E8h, 0C3h, 03Bh, 08Ch, 05Eh, 0DEh ; 0x0116  ; e8 -> 0x3cdd cross-cell
        call    FAR PTR @Op1_22ee$qnv   ; 0x011d 9a +st3 -> (1,0x22ee) EMITTED
        DB 016h                                ; 0x0122
        call    FAR PTR @Op1_14db$qnv   ; 0x0123 9a +st3 -> (1,0x14db) EMITTED
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 057h, 00Ch ; 0x0128
        DB 026h, 08Bh, 047h, 00Ah, 089h, 056h, 0DCh, 089h, 046h, 0DAh, 0C7h, 046h, 0EEh, 006h, 000h, 016h ; 0x0138
        call    FAR PTR @Op1_14db$qnv   ; 0x0148 9a +st3 -> (1,0x14db) EMITTED
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 083h, 07Fh, 012h ; 0x014d
        DB 000h, 075h, 016h, 016h              ; 0x015d
        call    FAR PTR @Op1_14db$qnv   ; 0x0161 9a +st3 -> (1,0x14db) EMITTED
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Ch, 05Fh, 012h ; 0x0166
        DB 016h                                ; 0x0176
        call    FAR PTR @Op1_14db$qnv   ; 0x0177 9a +st3 -> (1,0x14db) EMITTED
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 047h, 012h ; 0x017c
        DB 089h, 046h, 0E0h, 08Eh, 05Eh, 0E0h, 0FFh, 05Eh, 0DAh, 08Eh, 05Eh, 0DEh, 0C7h, 046h, 0EEh, 000h ; 0x018c
        DB 000h, 0EBh, 008h, 08Eh, 05Eh, 0DEh, 090h, 00Eh, 0E8h, 00Bh, 01Fh ; 0x019c  ; e8 -> 0x20b2 cross-cell
        call    FAR PTR @Op1_48a6$qnv   ; 0x01a7 9a +st3 -> (1,0x48a6) EMITTED
        DB 0FFh, 076h, 0E2h, 090h, 00Eh, 0E8h, 09Ah, 03Bh, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x01ac  ; e8 -> 0x3d4e cross-cell
FN01B9:
@Op55_01b9$qnv LABEL BYTE                              ; fixpar: DG3E2AT DD target (55,0x01b9)
        DB 056h, 057h, 00eh, 0e8h, 047h, 0ffh, 05fh, 05eh, 0cbh                                          ; 0x01b9
@Op55_01c2$qnv:
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 004h                                                      ; 0x01c2
        DB 056h, 057h, 016h                    ; 0x01c9
        call    FAR PTR @Op1_14db$qnv   ; 0x01cc 9a +st3 -> (1,0x14db) EMITTED
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 057h, 010h ; 0x01d1
        DB 026h, 08Bh, 047h, 00Eh, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 08Bh, 046h, 006h, 00Bh, 046h, 008h ; 0x01e1
        DB 074h, 020h, 016h                    ; 0x01f1
        call    FAR PTR @Op1_14db$qnv   ; 0x01f4 9a +st3 -> (1,0x14db) EMITTED
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 08Bh, 056h, 008h, 08Bh ; 0x01f9
        DB 046h, 006h, 026h, 089h, 057h, 010h, 026h, 089h, 047h, 00Eh, 016h ; 0x0209
        call    FAR PTR @Op1_14db$qnv   ; 0x0214 9a +st3 -> (1,0x14db) EMITTED
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Ch, 05Fh, 014h ; 0x0219
        DB 08Bh, 056h, 0FEh, 08Bh, 046h, 0FCh, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x0229
FN0234:
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 006h, 056h, 057h, 016h ; 0x0234
        call    FAR PTR @Op1_14db$qnv   ; 0x023e 9a +st3 -> (1,0x14db) EMITTED
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 057h, 010h ; 0x0243
        DB 026h, 08Bh, 047h, 00Eh, 089h, 056h, 0FCh, 089h, 046h, 0FAh, 016h ; 0x0253
        call    FAR PTR @Op1_14db$qnv   ; 0x025e 9a +st3 -> (1,0x14db) EMITTED
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 083h, 07Fh, 014h ; 0x0263
        DB 000h, 075h, 016h, 016h              ; 0x0273
        call    FAR PTR @Op1_14db$qnv   ; 0x0277 9a +st3 -> (1,0x14db) EMITTED
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Ch, 05Fh, 014h ; 0x027c
        DB 016h                                ; 0x028c
        call    FAR PTR @Op1_14db$qnv   ; 0x028d 9a +st3 -> (1,0x14db) EMITTED
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 047h, 014h ; 0x0292
        DB 089h, 046h, 0FEh, 01Eh, 08Eh, 05Eh, 0FEh, 0FFh, 05Eh, 0FAh, 01Fh ; 0x02a2
        call    FAR PTR @Op1_48a6$qnv   ; 0x02ad 9a +st3 -> (1,0x48a6) EMITTED
        DB 05Fh, 05Eh, 0C9h, 04Dh, 0CBh, 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 008h, 056h, 057h, 08Bh, 046h ; 0x02b2
        DB 006h, 00Bh, 046h, 008h, 075h, 004h, 033h, 0C0h, 0EBh, 03Ah, 0C4h, 05Eh, 006h, 003h, 05Eh, 00Ah ; 0x02c2
        DB 026h, 08Bh, 007h, 08Ch, 05Eh, 0FEh, 089h, 046h, 0FCh, 0C4h, 05Eh, 0FCh, 08Bh, 056h, 0FEh, 08Bh ; 0x02d2
        DB 046h, 0FCh, 026h, 02Bh, 047h, 0FEh, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 0C4h, 05Eh, 0FCh, 026h ; 0x02e2
        DB 08Bh, 057h, 0FAh, 026h, 08Bh, 047h, 0F8h, 089h, 056h, 0FAh, 089h, 046h, 0F8h, 0C4h, 05Eh, 0F8h ; 0x02f2
        DB 026h, 08Bh, 047h, 01Ah, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x0302
@Op55_030b$qnv LABEL BYTE                              ; fixpar/wire43: 11-cell far-call provider (55,0x30b)
_O55_30b:
@TallyFree$qususus:
@ObjDrop$qnvus:
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 008h ; 0x030b
        DB 056h, 057h, 08Bh, 046h, 006h, 00Bh, 046h, 008h, 075h, 004h, 033h, 0C0h, 0EBh, 03Eh, 0C4h, 05Eh ; 0x0312
        DB 006h, 003h, 05Eh, 00Ah, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h, 089h, 056h, 0FEh, 089h, 046h ; 0x0322
        DB 0FCh, 0C4h, 05Eh, 0FCh, 08Bh, 056h, 0FEh, 08Bh, 046h, 0FCh, 026h, 02Bh, 047h, 0FEh, 089h, 056h ; 0x0332
        DB 0FEh, 089h, 046h, 0FCh, 0C4h, 05Eh, 0FCh, 026h, 08Bh, 057h, 0FAh, 026h, 08Bh, 047h, 0F8h, 089h ; 0x0342
        DB 056h, 0FAh, 089h, 046h, 0F8h, 0C4h, 05Eh, 0F8h, 026h, 08Bh, 047h, 01Ah, 05Fh, 05Eh, 0C9h, 04Dh ; 0x0352
        DB 0CBh                                ; 0x0362

SEG55C  ENDS
        PUBLIC  @Op55_01b9$qnv, @Op55_030b$qnv, _O55_30b
        PUBLIC  @Op55_006a$qnv, @Op55_01c2$qnv
        END
