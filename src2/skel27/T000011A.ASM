; T000011A.ASM - MAIN16.DLL ord-31 cell [0x0000,0x011a) (282 B of 3763; seg 31 gid 0x10f0, actor_manager/scene band (atlas 4 files)).
; SINGLE-BINARY (MAIN16.DLL only; HH16/UNLOCK ord 31 are DIFFERENT segments 27,282/27,522 B - no twin pass).
; Segment census: 8 fns (armed-entry b8 ffff 1E class) 3,057 B + 7 runs 706 B = 3,763 checksum-true; 109 fixups by-tgt 1:16 13:1 14:7 31:45(self) 34:8 4:9 5:1 51:2 55:12 57:8; 46 far-call sites (masked 184); runs incl. the blk72 13caeb31 + blk60x2 341d1577 family (==ord-28/24 head blocks).
; zone md5 d76d0cb1c111ae216114820d7de665d5 fixups 20 span 282 B
; DEBT CLASSES: st3 -> (1,*) CRT (@Op1_4106 F_CHKSTK anchor + @Op1_402a - both already in batch-1's EXT27A list); (34,*)x8 (13,*)(14,*)(5,*)(51,*) neighbor providers; (55,*)x12 (ord-55 GATED - publics at its wiring); (4,*)x9 the seg-4 TD pool (TDPSTUB debt at G2); (57,*)x8 DGROUP EH/base (G2 rebind); (31,*)x45 SELF = PUBLIC @Op31_<off>$qnv at wiring.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG31C group in S27 RSPs target-offset order; WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG31C  SEGMENT WORD PUBLIC 'CODE'
; MINTS T9 (boot-33 tranche, lane Tq9): @Op31_0000$qnv
; (zero image bytes; header-list PUBLIC - the 028 sec-1 law).
        PUBLIC  @Op31_0000$qnv
        ASSUME  cs:SEG31C

@Op31_0000$qnv  LABEL   BYTE
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0000; st3@0x0000 (4,0x2908) RAW/DEBT; st3@0x000e (4,0x294a) RAW/DEBT
        DB 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0010; st3@0x001c (4,0x294a) RAW/DEBT
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh ; 0x0020
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh ; 0x0030; st5@0x0036 (31,0x0000) RAW/DEBT; st5@0x003e (31,0x000e) RAW/DEBT
        DB 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh ; 0x0040; st5@0x0046 (31,0x001c) RAW/DEBT
FN0048:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x0048; st2@0x0049 (57,0x2106) RAW/DEBT
        DB 08eh, 0d8h, 0b8h, 02eh, 000h                ; 0x0050
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0055 9a +st3 -> (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh          ; 0x005a; st2@0x005b (31,0x0000) RAW/DEBT; st5@0x005e (31,0x002a) RAW/DEBT
        CALL    FAR PTR @Op55_0000$qnv                 ; 0x0060 9a +st3 -> (55,0x0000) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0065
        DB 016h, 08dh, 046h, 0eeh, 050h                ; 0x0070
        CALL    FAR PTR @Op34_0fa8$qnv                 ; 0x0075 9a +st3 -> (34,0x0fa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch          ; 0x007a
        DB 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eeh, 050h ; 0x0080
        CALL    FAR PTR @Op34_1486$qnv                 ; 0x008d 9a +st3 -> (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0092
        CALL    FAR PTR @Op34_0fa8$qnv                 ; 0x009d 9a +st3 -> (34,0x0fa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h ; 0x00a2
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h ; 0x00b0
        CALL    FAR PTR @Op34_0f3c$qnv                 ; 0x00b9 9a +st3 -> (34,0x0f3c) EMITTED
        DB 083h, 0c4h                                  ; 0x00be
        DB 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h ; 0x00c0
        DB 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh ; 0x00d0; st3@0x00de (4,0x2908) RAW/DEBT
        DB 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h ; 0x00e0; st3@0x00e8 (4,0x294a) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h ; 0x00f0; st3@0x00f6 (4,0x294a) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x0100
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh ; 0x0110; st5@0x0110 (31,0x00de) RAW/DEBT; st5@0x0118 (31,0x00f6) RAW/DEBT
; EXTRN demanded: @Op1_4106$qnv, @Op34_0f3c$qnv, @Op34_0fa8$qnv, @Op34_1486$qnv, @Op55_0000$qnv
; DEBT rows:
;   0x0000 st3 -> (4,0x2908)
;   0x000e st3 -> (4,0x294a)
;   0x001c st3 -> (4,0x294a)
;   0x0036 st5 -> (31,0x0000)
;   0x003e st5 -> (31,0x000e)
;   0x0046 st5 -> (31,0x001c)
;   0x0049 st2 -> (57,0x2106)
;   0x005b st2 -> (31,0x0000)
;   0x005e st5 -> (31,0x002a)
;   0x00de st3 -> (4,0x2908)
;   0x00e8 st3 -> (4,0x294a)
;   0x00f6 st3 -> (4,0x294a)
;   0x0110 st5 -> (31,0x00de)
;   0x0118 st5 -> (31,0x00f6)

SEG31C  ENDS
        END
