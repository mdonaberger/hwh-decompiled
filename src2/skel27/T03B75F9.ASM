; T03B75F9.ASM - MAIN16.DLL ord-31 cell [0x03b7,0x05f9) (578 B of 3763; seg 31 gid 0x10f0, actor_manager/scene band (atlas 4 files)).
; SINGLE-BINARY (MAIN16.DLL only; HH16/UNLOCK ord 31 are DIFFERENT segments 27,282/27,522 B - no twin pass).
; Segment census: 8 fns (armed-entry b8 ffff 1E class) 3,057 B + 7 runs 706 B = 3,763 checksum-true; 109 fixups by-tgt 1:16 13:1 14:7 31:45(self) 34:8 4:9 5:1 51:2 55:12 57:8; 46 far-call sites (masked 184); runs incl. the blk72 13caeb31 + blk60x2 341d1577 family (==ord-28/24 head blocks).
; zone md5 f8fad5baa02177ccfed0dfbdc70bb8b9 fixups 18 span 578 B
; DEBT CLASSES: st3 -> (1,*) CRT (@Op1_4106 F_CHKSTK anchor + @Op1_402a - both already in batch-1's EXT27A list); (34,*)x8 (13,*)(14,*)(5,*)(51,*) neighbor providers; (55,*)x12 (ord-55 GATED - publics at its wiring); (4,*)x9 the seg-4 TD pool (TDPSTUB debt at G2); (57,*)x8 DGROUP EH/base (G2 rebind); (31,*)x45 SELF = PUBLIC @Op31_<off>$qnv at wiring.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG31C group in S27 RSPs target-offset order; BYTE SEGDEF (0x3b7 odd-start law, fixpar 20261023).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_4106$qnv:FAR

SEG31C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN03b7:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x03b7; st2@0x03b8 (57,0x2106) RAW/DEBT
        DB 0d8h, 033h, 0c0h                            ; 0x03c0
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x03c3 9a +st3 -> (1,0x4106) EMITTED
        DB 056h, 057h, 08bh, 076h, 006h, 08bh, 07eh, 008h ; 0x03c8
        DB 056h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 057h, 066h, 068h, 041h, 043h, 054h ; 0x03d0
        DB 052h, 00eh, 0e8h, 077h, 0feh, 083h, 0c4h, 00eh, 08bh, 0c6h, 06bh, 0c0h, 064h, 050h, 0ffh, 076h ; 0x03e0; e8 -> 0x025c cross-cell
        DB 00eh, 0ffh, 076h, 00ch, 08bh, 046h, 00ah, 06bh, 0c0h, 064h, 005h, 063h, 000h, 050h, 08bh, 0c7h ; 0x03f0
        DB 06bh, 0c0h, 064h, 050h, 066h, 068h, 041h, 043h, 054h, 04eh, 00eh, 0e8h, 04eh, 0feh, 083h, 0c4h ; 0x0400; e8 -> 0x025c cross-cell
        DB 00eh, 08bh, 0c6h, 06bh, 0c0h, 064h, 050h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 08bh, 046h, 00ah ; 0x0410
        DB 06bh, 0c0h, 064h, 005h, 063h, 000h, 050h, 08bh, 0c7h, 06bh, 0c0h, 064h, 050h, 066h, 068h, 045h ; 0x0420
        DB 058h, 050h, 052h, 00eh, 0e8h, 025h, 0feh, 083h, 0c4h, 00eh, 08bh, 0c6h, 06bh, 0c0h, 064h, 050h ; 0x0430; e8 -> 0x025c cross-cell
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 08bh, 046h, 00ah, 06bh, 0c0h, 064h, 005h, 063h, 000h, 050h ; 0x0440
        DB 08bh, 0c7h, 06bh, 0c0h, 064h, 050h, 066h, 068h, 050h, 04fh, 053h, 045h, 00eh, 0e8h, 0fch, 0fdh ; 0x0450; e8 -> 0x025c cross-cell
        DB 083h, 0c4h, 00eh, 08bh, 0c6h, 069h, 0c0h, 0e8h, 003h, 050h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x0460; e8 -> 0x546d cross-cell
        DB 08bh, 046h, 00ah, 069h, 0c0h, 0e8h, 003h, 005h, 0e7h, 003h, 050h, 08bh, 0c7h, 069h, 0c0h, 0e8h ; 0x0470; e8 -> 0x097b cross-cell; e8 -> 0x5485 cross-cell
        DB 003h, 050h, 066h, 068h, 049h, 06dh, 030h, 038h, 00eh, 0e8h, 0d0h, 0fdh, 083h, 0c4h, 00eh, 08bh ; 0x0480; e8 -> 0x025c cross-cell
        DB 0c6h, 06bh, 0c0h, 00ah, 005h, 088h, 013h, 050h, 066h, 06ah, 000h, 08bh, 046h, 00ah, 06bh, 0c0h ; 0x0490
        DB 00ah, 005h, 091h, 013h, 050h, 08bh, 0c7h, 06bh, 0c0h, 00ah, 005h, 088h, 013h, 050h, 066h, 068h ; 0x04a0
        DB 053h, 054h, 052h, 023h, 00eh, 0e8h, 0a4h, 0fdh, 083h, 0c4h, 00eh, 05fh, 05eh, 01fh, 05dh, 04dh ; 0x04b0; e8 -> 0x025c cross-cell
        DB 0cbh                                        ; 0x04c0
FN04c1:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x04c1; st2@0x04c2 (57,0x2106) RAW/DEBT
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x04cd 9a +st3 -> (1,0x4106) EMITTED
        DB 056h, 057h, 08bh, 076h, 006h, 08bh, 07eh, 008h, 056h, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x04d2
        DB 00ch, 0ffh, 076h, 00ah, 057h, 066h, 068h, 053h, 043h, 04eh, 045h, 00eh, 0e8h, 06dh, 0fdh, 083h ; 0x04e0; e8 -> 0x025c cross-cell
        DB 0c4h, 00eh, 08bh, 0c6h, 06bh, 0c0h, 00ah, 050h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 08bh, 046h ; 0x04f0
        DB 00ah, 06bh, 0c0h, 00ah, 005h, 009h, 000h, 050h, 08bh, 0c7h, 06bh, 0c0h, 00ah, 050h, 066h, 068h ; 0x0500
        DB 049h, 06dh, 030h, 038h, 00eh, 0e8h, 044h, 0fdh, 083h, 0c4h, 00eh, 05fh, 05eh, 01fh, 05dh, 04dh ; 0x0510; e8 -> 0x025c cross-cell
        DB 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh ; 0x0520; st3@0x0521 (31,0x0e8b) RAW/DEBT; st3@0x052f (31,0x0e8b) RAW/DEBT
        DB 0ffh, 000h, 000h, 08fh, 040h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x0530; st3@0x053d (31,0x0e8b) RAW/DEBT
        DB 000h, 08fh, 040h, 0f2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 08fh ; 0x0540; st3@0x054b (31,0x0e8b) RAW/DEBT
        DB 040h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0eah ; 0x0550; st3@0x0559 (31,0x0e8b) RAW/DEBT
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0e6h, 0ffh, 000h ; 0x0560; st3@0x0567 (31,0x0e8b) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0e2h, 0ffh, 000h, 000h, 000h ; 0x0570; st3@0x0575 (31,0x0e8b) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0c4h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x0580
        DB 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x0590; st5@0x0597 (31,0x0521) RAW/DEBT
        DB 0ffh, 016h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x05a0; st5@0x05a7 (31,0x052f) RAW/DEBT
        DB 0ffh, 026h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x05b0; st5@0x05b7 (31,0x053d) RAW/DEBT
        DB 0ffh, 036h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x05c0; st5@0x05c7 (31,0x054b) RAW/DEBT
        DB 0ffh, 046h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x05d0; st5@0x05d7 (31,0x0559) RAW/DEBT
        DB 0ffh, 056h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x05e0; st5@0x05e7 (31,0x0567) RAW/DEBT
        DB 0ffh, 066h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x05f0; st5@0x05f7 (31,0x0575) RAW/DEBT
; EXTRN demanded: @Op1_4106$qnv
; DEBT rows:
;   0x03b8 st2 -> (57,0x2106)
;   0x04c2 st2 -> (57,0x2106)
;   0x0521 st3 -> (31,0x0e8b)
;   0x052f st3 -> (31,0x0e8b)
;   0x053d st3 -> (31,0x0e8b)
;   0x054b st3 -> (31,0x0e8b)
;   0x0559 st3 -> (31,0x0e8b)
;   0x0567 st3 -> (31,0x0e8b)
;   0x0575 st3 -> (31,0x0e8b)
;   0x0597 st5 -> (31,0x0521)
;   0x05a7 st5 -> (31,0x052f)
;   0x05b7 st5 -> (31,0x053d)
;   0x05c7 st5 -> (31,0x054b)
;   0x05d7 st5 -> (31,0x0559)
;   0x05e7 st5 -> (31,0x0567)
;   0x05f7 st5 -> (31,0x0575)

SEG31C  ENDS
        END
