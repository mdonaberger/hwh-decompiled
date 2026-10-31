; T000025C.ASM - MAIN16.DLL ord-24 cell [0x0000,0x025c) (604 B of 3947; seg 24 gid 0x10b8, sprite/actor_manager.cpp band (atlas 1 file)).
; SINGLE-BINARY (MAIN16.DLL only).
; Segment census: 28 fns (armed-entry) 3,234 B + 10 runs 713 B = 3,947 checksum-true; 196 fixups by-tgt 1:48 13:6 23:3 24:66(self) 25:2 29:7 34:8 4:11 5:2 51:4 55:6 57:28 7:5; 110 far-call sites (masked 440); head block family ==ord-28/31.
; zone md5 c1f31cd2d23879e329258bf643fed229 fixups 39 span 604 B
; DEBT CLASSES: st3 -> (1,*)x48 CRT scaffold; (57,*)x28 DGROUP EH/base (G2 rebind); (4,*)x11 TD pool (TDPSTUB); (34,*)(29,*)(13,*)(55,*)(7,*)(51,*)(23,*)(25,*)(5,*) neighbor providers; (24,*)x66 SELF = PUBLIC @Op24_<off>$qnv at wiring.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG24C group in S27 RSPs target-offset order; WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG24C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG24C
; MINTS T7 (boot-32 tranche, lane Tq7): @Op24_0000$qnv
; (zero image bytes; header-list PUBLIC - the 028 sec-1 law).
        PUBLIC  @Op24_0000$qnv

@Op24_0000$qnv  LABEL   BYTE
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0000; st3@0x0000 (4,0x2908) RAW/DEBT; st3@0x000e (4,0x294a) RAW/DEBT
        DB 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0010; st3@0x001c (4,0x294a) RAW/DEBT
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh ; 0x0020
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh ; 0x0030; st5@0x0036 (24,0x0000) RAW/DEBT; st5@0x003e (24,0x000e) RAW/DEBT
        DB 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh ; 0x0040; st5@0x0046 (24,0x001c) RAW/DEBT
FN0048:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x0048; st2@0x0049 (57,0x1c9e) RAW/DEBT
        DB 08eh, 0d8h, 0b8h, 02eh, 000h                ; 0x0050
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0055 9a +st3 -> (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh          ; 0x005a; st2@0x005b (24,0x0000) RAW/DEBT; st5@0x005e (24,0x002a) RAW/DEBT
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
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh ; 0x0110; st5@0x0110 (24,0x00de) RAW/DEBT; st5@0x0118 (24,0x00f6) RAW/DEBT
FN011a:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh          ; 0x011a; st2@0x011b (57,0x1c9e) RAW/DEBT
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h    ; 0x0120
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0127 9a +st3 -> (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh                      ; 0x012c; st2@0x012d (24,0x0000) RAW/DEBT
        DB 0ffh, 0ffh                                  ; 0x0130; st5@0x0130 (24,0x0104) RAW/DEBT
        CALL    FAR PTR @Op55_0000$qnv                 ; 0x0132 9a +st3 -> (55,0x0000) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh ; 0x0137
        DB 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h ; 0x0140
        CALL    FAR PTR @Op34_0e42$qnv                 ; 0x014d 9a +st3 -> (34,0x0e42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h ; 0x0152; e8 -> 0x0048 intra-cell
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h ; 0x0160
        DB 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h ; 0x0170
        CALL    FAR PTR @Op34_0f3c$qnv                 ; 0x0178 9a +st3 -> (34,0x0f3c) EMITTED
        DB 083h, 0c4h, 006h                            ; 0x017d
        DB 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h ; 0x0180
        DB 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h ; 0x0190; st3@0x019d (4,0x2908) RAW/DEBT
        DB 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h ; 0x01a0; st3@0x01a7 (4,0x294a) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h ; 0x01b0; st3@0x01b5 (4,0x294a) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x01c0; st5@0x01cf (24,0x019d) RAW/DEBT
        DB 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh ; 0x01d0; st5@0x01d7 (24,0x01b5) RAW/DEBT
FN01d9:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech    ; 0x01d9; st2@0x01da (57,0x1c9e) RAW/DEBT
        DB 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h          ; 0x01e0
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x01e6 9a +st3 -> (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh                ; 0x01eb; st2@0x01ec (24,0x0000) RAW/DEBT; st5@0x01ef (24,0x01c3) RAW/DEBT
        DB 0ffh                                        ; 0x01f0
        CALL    FAR PTR @Op55_0000$qnv                 ; 0x01f1 9a +st3 -> (55,0x0000) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h ; 0x01f6
        DB 00eh, 016h, 08dh, 046h, 0eeh, 050h          ; 0x0200
        CALL    FAR PTR @Op34_0e42$qnv                 ; 0x0206 9a +st3 -> (34,0x0e42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h                ; 0x020b
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh ; 0x0210; e8 -> 0x0048 intra-cell
        DB 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h ; 0x0220
        DB 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h    ; 0x0230
        CALL    FAR PTR @Op34_0f3c$qnv                 ; 0x0237 9a +st3 -> (34,0x0f3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h                      ; 0x023c
        DB 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h ; 0x0240
        DB 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0250
; EXTRN demanded: @Op1_4106$qnv, @Op34_0e42$qnv, @Op34_0f3c$qnv, @Op34_0fa8$qnv, @Op34_1486$qnv, @Op55_0000$qnv
; DEBT rows:
;   0x0000 st3 -> (4,0x2908)
;   0x000e st3 -> (4,0x294a)
;   0x001c st3 -> (4,0x294a)
;   0x0036 st5 -> (24,0x0000)
;   0x003e st5 -> (24,0x000e)
;   0x0046 st5 -> (24,0x001c)
;   0x0049 st2 -> (57,0x1c9e)
;   0x005b st2 -> (24,0x0000)
;   0x005e st5 -> (24,0x002a)
;   0x00de st3 -> (4,0x2908)
;   0x00e8 st3 -> (4,0x294a)
;   0x00f6 st3 -> (4,0x294a)
;   0x0110 st5 -> (24,0x00de)
;   0x0118 st5 -> (24,0x00f6)
;   0x011b st2 -> (57,0x1c9e)
;   0x012d st2 -> (24,0x0000)
;   0x0130 st5 -> (24,0x0104)
;   0x019d st3 -> (4,0x2908)
;   0x01a7 st3 -> (4,0x294a)
;   0x01b5 st3 -> (4,0x294a)
;   0x01cf st5 -> (24,0x019d)
;   0x01d7 st5 -> (24,0x01b5)
;   0x01da st2 -> (57,0x1c9e)
;   0x01ec st2 -> (24,0x0000)
;   0x01ef st5 -> (24,0x01c3)

@Op24_025c$qnv LABEL BYTE                              ; fixpar/wire43 hub: cell end = 0x25c
SEG24C  ENDS
        PUBLIC  @Op24_025c$qnv
        END
