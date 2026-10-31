; H55C.ASM - HH16 ord-40 (SEG40C) variant of src2/skel27/T55C.ASM
; [0x363,0x5ad) 586 B. Ticket 003-task-skel43-widen (org 20261022-2100,
; lane Skel43Widen). Bytes = the M16 cell with the twin DGROUP immediates
; bound to HH16's values (9 sites, re-measured this session; class
; law A: HH=M16+0x1AE/UN=M16-0x640, B: HH=M16+0x3D74/UN=M16+0x345C);
; every other byte identical. Provider publics ACTIVE and re-pinned
; to EXE coordinates (the @Op40_045d-class names answer SEG41C's
; EXTRNs from the REAL SEG40C code; the pinning law checks them in
; the gate). Gate:
;   python3 src2/skel43/../skel27/obj_gate.py --target iso_extract/HH16.EXE --ordinal 40 \
;       --asm src2/skel43/H55C.ASM=0x363-0x5ad
; T036305AD.ASM - MAIN16 ord-55 cell [0x0363,0x05ad) (586 B of 15,716; seg 55 gid 0x11b0). TRUE TRIPLE:
; one cell set serves MAIN16-55 + HH16-40 + UNLOCK-40
; (47,148 B per pass; pairwise 99.76%, the only deltas the
; 19 x 2-B DGROUP-immediate runs - literal-debt rows).
; Session-19 LAW: DB-verbatim + far-call mnemonics only;
; gated by src2/skel27/obj_gate.py --asm. Ticket 002, run
; 20261022-1903, lane Ord55Triple. WIRED 20261022 (ticket 006-task-megawire).

        .286

; wiring 20261022 (ticket 006-task-megawire): the parked ord-56 cells'
; 3 far records (sites 0624/081d/08f3) bind this public at the link;
; zero bytes (label only). RESTORED 2026-10-22 (ticket 004-task-grammar-
; debt): the gate's ASM grammar now parses mangled names and pins
; @Op40_<off>$qnv labels to their offsets.
        PUBLIC  @Op40_045d$qnv
        PUBLIC  @Op40_051c$qnv
        PUBLIC  @Op40_0439$qnv
        PUBLIC  @Op40_0441$qnv
        PUBLIC  @Op40_044f$qnv
        PUBLIC  @Op40_04d7$qnv
        PUBLIC  @Op40_055e$qnv
        PUBLIC  @Op40_0363$qnv
        PUBLIC  @Op40_03de$qnv

; PROVIDERS (EXTRN demanded by this cell's far calls):
        EXTRN   @Op1_11d7$qnv:FAR
        EXTRN   @Op1_14db$qnv:FAR
        EXTRN   @Op1_15d2$qnv:FAR
        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_1b2b$qnv:FAR
        EXTRN   @Op1_1827$qnv:FAR
        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op40_05ad$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR

SEG40C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG40C

@Op40_0363$qnv:                          ; = iso 0x0363 (the step-2b record-program public)
Z0363:
        DB 056h, 057h, 08Ch, 016h, 026h, 041h, 08Ch, 0D0h, 08Ch, 0DAh, 03Bh, 0C2h, 074h, 01Eh, 0A1h, 008h ; 0x0363  ; TWIN class A M16 0x3F78 HH16 0x4126 bound; TWIN class A M16 0x3F5A HH16 0x4108 bound
        DB 041h, 00Bh, 006h, 00Ah, 041h, 075h, 00Ch ; 0x0373  ; TWIN class A M16 0x3F5C HH16 0x410A bound
        CALL    FAR PTR @Op1_1827$qnv             ; 0x0018 9a +st3 -> (1,0x1827) X2942
        DB 089h, 016h, 00Ah, 041h, 0A3h, 008h, 041h, 016h ; 0x037f  ; TWIN class A M16 0x3F5C HH16 0x410A bound; TWIN class A M16 0x3F5A HH16 0x4108 bound
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0025 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 0EBh, 005h                    ; 0x038c
        call    FAR PTR @Op1_15d2$qnv   ; 0x038f 9a +st3 -> (1,0x15d2) EMITTED
        DB 089h, 016h, 02Ah, 041h, 0A3h, 028h, 041h, 016h ; 0x0394  ; TWIN class A M16 0x3F7C HH16 0x412A bound; TWIN class A M16 0x3F7A HH16 0x4128 bound
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x003a 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h ; 0x03a1
        DB 005h, 0A8h, 000h, 052h, 050h, 016h  ; 0x03b1
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0055 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 058h, 05Ah, 026h, 089h ; 0x03bc
        DB 057h, 022h, 026h, 089h, 047h, 020h, 08Ch, 0D8h, 0A3h, 0E2h, 03Fh, 0A3h, 0E0h, 03Fh, 05Fh, 05Eh ; 0x03cc  ; TWIN class A M16 0x3E34 HH16 0x3FE2 bound; TWIN class A M16 0x3E32 HH16 0x3FE0 bound
        DB 0CBh, 000h                    ; 0x03dc
@Op40_03de$qnv:
        DB 045h, 055h, 08Bh, 0ECh, 056h, 057h, 08Bh, 046h, 006h, 00Bh, 046h, 008h, 075h, 012h                    ; 0x03de
        DB 06Ah, 006h                          ; 0x03ec
        CALL    FAR PTR @Op1_415e$qnv             ; 0x008c 9a +st3 -> (1,0x415e) X2942
        DB 059h, 089h, 056h, 008h, 089h, 046h, 006h, 00Bh, 0C2h, 074h, 01Eh, 0FFh, 076h, 00Ch, 0FFh, 076h ; 0x03f3
        DB 00Ah, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 090h, 00Eh, 0E8h, 0FBh, 001h, 083h, 0C4h, 008h, 0C4h ; 0x0403  ; e8 -> 0x060a cross-cell
        DB 05Eh, 006h, 08Bh, 046h, 00Eh, 026h, 089h, 047h, 004h, 090h, 00Eh, 0E8h, 095h, 038h, 08Bh, 0D8h ; 0x0413  ; e8 -> 0x3cb6 cross-cell
        DB 08Eh, 0C2h, 026h, 083h, 007h, 001h, 026h, 083h, 057h, 002h, 000h, 08Bh, 056h, 008h, 08Bh, 046h ; 0x0423
        DB 006h, 05fh, 05eh, 05dh, 04dh, 0cbh     ; 0x0433
@Op40_0439$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x0439)
        DD      FAR PTR @Op40_051c$qnv            ; 0x00d6 dd +st3 -> (40,0x051c) X2942
        DB 000h, 000h, 000h, 000h                 ; 0x043d
@Op40_0441$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x0441)
        DD      FAR PTR @Op40_051c$qnv            ; 0x00de dd +st3 -> (40,0x051c) X2942
        DB 004h, 000h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x0445
@Op40_044f$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x044f)
        DD      FAR PTR @Op40_0439$qnv            ; 0x00ec dd +st3 -> (40,0x0439) X2942
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h  ; 0x0453
        DW      SEG     @Op40_0441$qnv            ; 0x00f8 +st5 -> (40,0x0441) X2942
FN045D:
@Op40_045d$qnv:                         ; = FN045D (the ord-56 wiring public)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 028h, 056h, 057h, 0b8h  ; 0x045d
        DB      0ffh, 0ffh              ; 0x0104 +st2 -> (40,0x03de) X2942 (BandDrift43-117: was DW OFFSET @Op40_03de$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh                                   ; 0x0469
        DW      SEG     @Op40_044f$qnv            ; 0x0107 +st5 -> (40,0x044f) X2942
        DB 090h                                   ; 0x046c
        DB 00eh, 0e8h, 06ch, 038h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h  ; 0x046d
        DB      0ffh, 0ffh              ; 0x0119 +st2 -> (40,0x03de) X2942 (BandDrift43-117: was DW OFFSET @Op40_03de$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 068h                                   ; 0x047e
        DB      0ffh, 0ffh                     ; 0x011c +st5 -> (40,0x04d7) X2942 (XSegRevert-113: was DW SEG @Op40_04d7$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 06ah, 000h, 06ah, 000h, 0c7h, 046h, 0e8h, 006h, 000h, 08bh, 056h, 008h  ; 0x0481
        DB 08Bh, 046h, 006h                    ; 0x048d
FN0490:
        DB 089h, 056h, 0DAh, 089h, 046h, 0D8h, 052h, 050h, 016h, 08Dh, 046h, 0FAh, 050h, 090h, 00Eh, 0E8h ; 0x0490  ; e8 -> 0x06d1 cross-cell
        DB 02Fh, 002h, 083h, 0C4h, 008h, 0C4h, 05Eh, 0D8h, 026h, 08Bh, 047h, 004h, 089h, 046h, 0FEh, 090h ; 0x04a0
        DB 00Eh, 0E8h, 002h, 038h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 083h, 007h, 001h, 026h, 083h, 057h, 002h ; 0x04b0  ; e8 -> 0x3cb6 cross-cell
        DB 000h, 08Dh, 046h, 0FAh, 016h, 050h, 00Eh, 068h, 01Ch, 005h, 090h, 00Eh, 0E8h, 0FAh, 013h, 083h ; 0x04c0  ; e8 -> 0x18c9 cross-cell
        DB 0c4h, 01ah, 05fh, 05eh, 0c9h, 04dh, 0cbh  ; 0x04d0
@Op40_04d7$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x04d7)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0ffh, 076h, 00ch  ; 0x04d7
        DB 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 090h, 00Eh, 0E8h, 0E3h, 001h, 083h, 0C4h ; 0x04e0  ; e8 -> 0x06d1 cross-cell
        DB 008h, 0C4h, 05Eh, 00Ah, 026h, 08Bh, 047h, 004h, 0C4h, 05Eh, 006h, 026h, 089h, 047h, 004h, 090h ; 0x04f0
        DB 00Eh, 0E8h, 0B2h, 037h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 083h, 007h, 001h, 026h, 083h, 057h, 002h ; 0x0500  ; e8 -> 0x3cb6 cross-cell
        DB 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 05fh, 05eh, 05dh, 04dh, 0cbh  ; 0x0510
@Op40_051c$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x051c)
        DB 006h, 000h, 003h, 000h                 ; 0x051c
        DB 026h, 000h, 0FFh, 0FFh, 007h, 000h, 02Eh, 000h, 03Ah, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0520
        DB 6 dup(000h)                         ; 0x0530
        DB 002h, 000h, 002h, 000h                 ; 0x0536
        DD      FAR PTR @Op40_055e$qnv            ; 0x01d7 dd +st3 -> (40,0x055e) X2942
        DB 005h, 000h, 03eh, 000h, 078h, 061h, 06ch, 06ch  ; 0x053e
        DB 06fh, 063h, 000h, 000h                 ; 0x0546
        DD      FAR PTR @Op40_05ad$qnv            ; 0x01e7 dd +st3 -> (40,0x05ad) X2942
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h  ; 0x054e
        DB 8 dup(000h)                         ; 0x0556
@Op40_055e$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x055e)
        DB 045h, 055h, 08Bh, 0ECh, 056h, 057h, 08Bh, 046h, 006h, 00Bh, 046h, 008h, 074h, 03Ah, 090h, 00Eh ; 0x055e
        DB 0E8h, 045h, 037h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 083h, 02Fh, 001h, 026h, 083h, 05Fh, 002h, 000h ; 0x056e  ; e8 -> 0x3cb6 cross-cell
        DB 06Ah, 000h, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 090h, 00Eh, 0E8h, 0EDh, 001h, 083h, 0C4h, 006h ; 0x057e  ; e8 -> 0x0778 cross-cell
        DB 0F6h, 046h, 00Ah, 001h, 074h, 010h, 0FFh, 076h, 008h, 0FFh, 076h, 006h ; 0x058e
        CALL    FAR PTR @Op1_40be$qnv             ; 0x0238 9a +st3 -> (1,0x40be) X2942
        DB 083h, 0C4h, 004h, 0EBh, 004h, 0EBh, 002h, 033h, 0C0h, 05Fh, 05Eh, 05Dh, 04Dh, 0CBh ; 0x059f

SEG40C  ENDS
        END
