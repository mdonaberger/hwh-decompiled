; T02E2396.ASM - MAIN16.DLL ord-28 cell [0x02e2,0x0396) (180 B of 5,060; seg 28 gid 0x10d8, the sprite/wave-list segment). Segment census: 40 fns (armed-entry b8 ffff 1E class) 3,630 B + 15 runs 1,430 B = 5,060 checksum-true;
; 309 fixups by-tgt 1:56 2:18 4:31 5:15 8:9 10:2 21:5 24:1 27:3 28:70(self) 29:1 34:26 44:1 45:2 51:14 54:2 55:14 57:40; by-stype st3 205 / st2 68 / st5 36. Sibling kit zone [0x07ba,0x0b9b) = the FD07BA render (993 B slice; standing 39.98% - its re-author is the g2-queue S1 disposition, NOT this cell).
; THIS CELL: fns 8-9; p1-roll4 draft FB02E2.
; zone md5 2e20c1e9db2c55684bcabfc45d8a72ed fixups 10 span 180 B
; 36-LAW NOTE: target DGROUP data words carry 36 ss: overrides INSIDE these ds-loaded fns (the TUEB26 law; DB-verbatim reproduces them as data).
; DEBT CLASSES: st2 armed heads -> (57,0x1fb4-class) the per-TU DGROUP EH cells (G2 rebind); st3 -> (1,*) CRT scaffold names (@Op1_*; EXT27A holds the real publics), (4,*) the seg-4 TD pool (TDPSTUB debt at G2), (5,*)(8,*) (10,*)(21,*)(24,*)(27,*)(29,*)(34,*)(44,*)(45,*)(51,*) (54,*)(55,*) the neighbor-band providers (EXTRN debt names mint at their cells' wiring), (28,*) SELF far entries (PUBLIC @Op28_<off>$qnv at wiring - offset-pinned by the gate's pinning law); st5 imm-lits -> vtable/self slots (values target-true; re-bind at G2 cutover).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; slots in the SEG28C group in target-offset order, between the ord-28 head cells and the FD07BA re-author; WORD SEGDEF (even start; no pad).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op28_02e2$qnv@0x02e2
; MINTS 092-mintall16 (fn=0, data=2; the 114-name carrier-vacate mint, iso-true):
;   @ListCtor$qnv@0x0 (iso-true 001c:02e2)
;   @ListOpen28$qnv@0x0 (iso-true 001c:02e2)


        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op5_06cc$qnv:FAR
        EXTRN   @Op5_075a$qnv:FAR

SEG28C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG28C

        PUBLIC  @Op28_02e2$qnv
        PUBLIC  @ListCtor$qnv
        PUBLIC  @ListOpen28$qnv

FN02e2:
@Op28_02e2$qnv:
@ListOpen28$qnv:
@ListCtor$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                        ; 0x02e2
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x02ee 9a +st3 -> (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h ; 0x02f3
        CALL    FAR PTR @Op1_402a$qnv                  ; 0x02fc 9a +st3 -> (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 01ch, 0ffh, 076h ; 0x0301
        DB 008h, 0ffh, 076h, 006h                      ; 0x0310
        CALL    FAR PTR @Op5_06cc$qnv                  ; 0x0314 9a +st3 -> (5,0x06cc) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h    ; 0x0319
        DB 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 027h, 01eh, 066h, 036h, 0ffh, 006h, 010h, 000h ; 0x0320; st2@0x0323 (27,0x1e1f) RAW/DEBT
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x0330
FN033a:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh          ; 0x033a; st2@0x033b (57,0x1fb4) RAW/DEBT
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0340
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0346 9a +st3 -> (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h                ; 0x034b
        DB 075h, 014h, 06ah, 010h                      ; 0x0350
        CALL    FAR PTR @Op1_402a$qnv                  ; 0x0354 9a +st3 -> (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h    ; 0x0359
        DB 046h, 006h, 00bh, 0c2h, 074h, 020h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0360
        CALL    FAR PTR @Op5_075a$qnv                  ; 0x0370 9a +st3 -> (5,0x075a) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h ; 0x0375; st2@0x037f (27,0x1e1f) RAW/DEBT
        DB 000h, 026h, 0c7h, 007h, 027h, 01eh, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh ; 0x0380
        DB 046h, 006h, 01fh, 05dh, 04dh, 0cbh          ; 0x0390
; EXTRN demanded: @Op1_402a$qnv, @Op1_4106$qnv, @Op5_06cc$qnv, @Op5_075a$qnv
; DEBT rows:
;   0x02e3 st2 -> (57,0x1fb4)
;   0x0323 st2 -> (27,0x1e1f)
;   0x033b st2 -> (57,0x1fb4)
;   0x037f st2 -> (27,0x1e1f)

SEG28C  ENDS
        END
