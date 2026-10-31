; U3916690.ASM - UNLOCK.EXE ord-14 cell [0x6391,0x6690) (767 B of 26256; seg 14 gid 0x1068, census band).
; NEAR TWIN (measured this session): fixup tables identical (272/272); data differs at SEVEN per-binary immediate sites (14 B in 7 clusters of 2 B: [0x19c7,0x19c9) H=44 61 U=2c 58; [0x65e0,0x65e2) H=48 61 U=30 58; [0x65e4,0x65e6) same pair; [0x65ee,0x65f0) H=50 61 U=38 58; [0x65f2,0x65f4) H=4c 61 U=34 58; [0x65f7,0x65f9) H=54 61 U=3c 58; [0x6600,0x6602) H=58 61 U=40 58) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 57 fns (1E-class) 11,715 B + 36 runs 14,541 B = 26,256 checksum-true (both binaries, identical span tables); 272 fixups by-tgt 1:90 13:15 16:6 25:7 28:24 7:36 d:18 e:72 f:4; by-stype st2 19 / st3 216 / st5 37; 182 far-call sites.
; zone md5 ab020ef512920fcd97c655bedea7ed83 fixups 23 span 767 B
; DEBT CLASSES: st3 -> (13,{690f,6944,69cb,6a59}) + (22,03b1) neighbor providers (NEW EXT43 scaffold mints); (7,*)(15,*)(19,*)(22,03dd)(37,0ddd)(37,103c)(40,*)(1,*) real providers (landed); st2 (14,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C group in both EXE RSPs target-offset order (the S43PA4 split: SEG11C..SEG13C cushions S43PA4A slot between the SEG10C/SEG14C bands); BYTE SEGDEF at the 0x6391 start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w2, org run 20261024-0252, lane ExeW2. PARKED UNWIRED.

        .286

        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op7_0126$qnv:FAR
        EXTRN   @Op13_6944$qnv:FAR
        EXTRN   @Op13_69cb$qnv:FAR
        EXTRN   @Op13_6a59$qnv:FAR
        EXTRN   @Op14_0000$qnv:FAR
        EXTRN   @Op14_0120$qnv:FAR
        EXTRN   @Op14_5f4d$qnv:FAR
        EXTRN   @Op14_5fd0$qnv:FAR
        EXTRN   @Op14_613d$qnv:FAR
        EXTRN   @Op14_6310$qnv:FAR
        EXTRN   @Op14_632c$qnv:FAR
        EXTRN   @Op14_634c$qnv:FAR

        PUBLIC  @Op14_6391$qnv
        PUBLIC  @Op14_64db$qnv
        PUBLIC  @Op14_64e9$qnv
        PUBLIC  @Op14_64ff$qnv
        PUBLIC  @Op14_65c7$qnv
        PUBLIC  @Op14_660a$qnv
        PUBLIC  @Op14_6628$qnv
        PUBLIC  @Op14_665c$qnv
        PUBLIC  @Op14_6684$qnv
SEG14C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG14C

FN6391:
@Op14_6391$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; 0x6391
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x639e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01fh, 066h, 089h, 046h, 0fah, 0c4h ; 0x63a3
        DB 05eh, 0fah, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0fah, 026h, 08bh, 057h ; 0x63b0
        DB 012h, 026h, 08bh, 047h, 010h, 0ebh, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0c1h ; 0x63c0; e8 -> 0x0c92 cross-cell
        DB 0a8h, 083h, 0c4h, 004h, 00bh, 0c2h, 074h, 060h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01fh ; 0x63d0
        DB 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h ; 0x63e0
        DB 05eh, 0f6h, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00dh, 0ffh, 076h, 0f8h, 0ffh ; 0x63f0
        DB 076h, 0f6h, 00eh, 0e8h, 08ch, 0a8h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 021h ; 0x6400; e8 -> 0x0c92 cross-cell
        DB 026h, 089h, 047h, 01fh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x6410
        DB 021h, 026h, 0ffh, 077h, 01fh                ; 0x6420
        CALL    FAR PTR @Op7_0126$qnv                  ; 0x6425 9a +st3 -> (7,0x0126) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h          ; 0x642a
        DB 026h, 0c6h, 047h, 006h, 000h, 0e9h, 09ch, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01fh ; 0x6430
        DB 066h, 089h, 046h, 0f2h, 0c4h, 05eh, 0f2h, 066h, 026h, 083h, 07fh, 00ch, 000h, 074h, 00dh, 0c4h ; 0x6440
        DB 05eh, 0f2h, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch, 0ebh, 00dh, 0ffh, 076h, 0f4h, 0ffh ; 0x6450
        DB 076h, 0f2h, 00eh, 0e8h, 0cah, 0a8h, 083h, 0c4h, 004h, 00bh, 0c2h, 074h, 05fh, 0c4h, 05eh, 006h ; 0x6460; e8 -> 0x0d30 cross-cell
        DB 066h, 026h, 08bh, 047h, 01fh, 066h, 089h, 046h, 0eeh, 0c4h, 05eh, 0eeh, 066h, 026h, 083h, 07fh ; 0x6470
        DB 00ch, 000h, 074h, 00dh, 0c4h, 05eh, 0eeh, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch, 0ebh ; 0x6480
        DB 00dh, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 00eh, 0e8h, 095h, 0a8h, 083h, 0c4h, 004h, 0c4h, 05eh ; 0x6490; e8 -> 0x0d30 cross-cell
        DB 006h, 026h, 089h, 057h, 021h, 026h, 089h, 047h, 01fh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h ; 0x64a0
        DB 05eh, 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh ; 0x64b0
        CALL    FAR PTR @Op7_0126$qnv                  ; 0x64ba 9a +st3 -> (7,0x0126) EMITTED
        DB 083h                                        ; 0x64bf
        DB 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 006h, 001h, 0ebh, 008h, 0c4h, 05eh, 006h, 026h ; 0x64c0
        DB 0c6h, 047h, 004h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x64d0
@Op14_64db$qnv LABEL BYTE                        ; = 0x64db (XL0715 mint)
        DD      FAR PTR @Op13_6944$qnv                  ; 0x64db +st3 -> (13,0x6944) EMITTED
        DB 087h ; 0x64df
        DB 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x64e0
@Op14_64e9$qnv LABEL BYTE                        ; = 0x64e9 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h ; 0x64e9
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x64f0; st5@0x64fd (14,0x64db) RAW/DEBT
FN64ff:
@Op14_64ff$qnv:
        DB 08ch                                        ; 0x64ff
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 024h, 000h ; 0x6500
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x650c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x6511
        DB      0ffh, 0ffh              ; 0x6512 +st2 -> (14,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op14_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x6514
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x6517 9a +st3 -> (40,0x0000) EMITTED
        DB 0c4h, 05eh, 006h, 026h                      ; 0x651c
        DB 083h, 07fh, 023h, 004h, 074h, 015h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 004h, 000h, 074h, 00bh ; 0x6520
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 01fh, 000h, 075h, 013h, 033h, 0d2h, 033h, 0c0h, 08bh ; 0x6530
        DB 05eh, 0dch, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh ; 0x6540
        DB 006h, 026h, 083h, 07fh, 023h, 002h, 075h, 005h, 0b8h, 003h, 000h, 0ebh, 003h, 0b8h, 004h, 000h ; 0x6550
        DB 089h, 046h, 0dah, 06ah, 025h                ; 0x6560
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x6565 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch          ; 0x656a
        DB 089h, 046h, 0fah, 00bh, 0c2h, 074h, 03bh, 0c7h, 046h, 0e8h, 00eh, 000h, 066h, 0ffh, 076h, 00eh ; 0x6570; e8 -> 0x658a intra-cell
        DB 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh, 0ffh ; 0x6580
        DB 076h, 0dah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 050h, 0f8h, 083h, 0c4h, 012h, 036h ; 0x6590; e8 -> 0x5dec cross-cell
        DB 083h, 02eh, 010h, 000h, 003h, 036h, 083h, 01eh, 012h, 000h, 000h, 0c7h, 046h, 0e8h, 006h, 000h ; 0x65a0; e8 -> 0x65b6 intra-cell
        DB 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08bh, 05eh, 0dch, 036h, 089h, 01eh, 014h, 000h ; 0x65b0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x65c0
FN65c7:
@Op14_65c7$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x65c7
        DB 0d8h, 033h, 0c0h                            ; 0x65d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x65d3 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 0a3h ; 0x65d8
        DB 030h, 058h, 066h, 0a3h, 02ch, 058h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 0a3h, 038h, 058h ; 0x65e0
        DB 066h, 0a3h, 034h, 058h, 066h, 0c7h, 006h, 03ch, 058h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 0c7h, 006h ; 0x65f0
        DB 040h, 058h, 0f0h, 0d8h, 0ffh, 0ffh, 01fh, 05dh, 04dh, 0cbh ; 0x6600
@Op14_660a$qnv LABEL BYTE                        ; = 0x660a (XL0715 mint)
        DB 004h, 000h, 010h, 020h, 00ah, 000h ; 0x660a
        DD      FAR PTR @Op14_6628$qnv                  ; 0x6610 +st3 -> (14,0x6628) EMITTED
        DB 053h, 065h, 067h, 06dh, 065h, 06eh, 074h, 041h, 074h, 074h, 072h, 069h ; 0x6614
        DB 062h, 075h, 074h, 065h, 073h, 020h, 02ah, 000h ; 0x6620
@Op14_6628$qnv LABEL BYTE                        ; = 0x6628 (XL0715 mint)
        DB 018h, 000h, 003h, 000h, 01ah, 000h, 0ffh, 0ffh ; 0x6628
        DB 001h, 000h, 02ch, 000h, 030h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x6630
        DB 000h, 000h, 053h, 065h, 067h, 06dh, 065h, 06eh, 074h, 041h, 074h, 074h, 072h, 069h, 062h, 075h ; 0x6640
        DB 074h, 065h, 073h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x6650
@Op14_665c$qnv LABEL BYTE                        ; = 0x665c (XL0715 mint)
        DD      FAR PTR @Op13_69cb$qnv                  ; 0x665c +st3 -> (13,0x69cb) EMITTED
        DB 000h, 000h, 000h, 000h ; 0x6660
        DD      FAR PTR @Op14_5f4d$qnv                  ; 0x6664 +st3 -> (14,0x5f4d) EMITTED
        DD      FAR PTR @Op14_5fd0$qnv                  ; 0x6668 +st3 -> (14,0x5fd0) EMITTED
        DD      FAR PTR @Op14_613d$qnv                  ; 0x666c +st3 -> (14,0x613d) EMITTED
        DD      FAR PTR @Op14_6310$qnv                  ; 0x6670 +st3 -> (14,0x6310) EMITTED
        DD      FAR PTR @Op14_632c$qnv                  ; 0x6674 +st3 -> (14,0x632c) EMITTED
        DD      FAR PTR @Op14_634c$qnv                  ; 0x6678 +st3 -> (14,0x634c) EMITTED
        DD      FAR PTR @Op14_64ff$qnv                  ; 0x667c +st3 -> (14,0x64ff) EMITTED
        DD      FAR PTR @Op14_6391$qnv                  ; 0x6680 +st3 -> (14,0x6391) EMITTED
@Op14_6684$qnv LABEL BYTE                        ; = 0x6684 (XL0715 mint)
        DD      FAR PTR @Op13_6a59$qnv                  ; 0x6684 +st3 -> (13,0x6a59) EMITTED
        DB 000h, 000h, 000h, 000h ; 0x6688
        DD      FAR PTR @Op14_0120$qnv                  ; 0x668c +st3 -> (14,0x0120) EMITTED

; DEBT rows:
;   0x64db st3 -> (13,0x6944)
;   0x64fd st5 -> (14,0x64db)
;   0x6512 st2 -> (14,0x0000)
;   0x6515 st5 -> (14,0x64e9)
;   0x6610 st3 -> (14,0x6628)
;   0x665c st3 -> (13,0x69cb)
;   0x6664 st3 -> (14,0x5f4d)
;   0x6668 st3 -> (14,0x5fd0)
;   0x666c st3 -> (14,0x613d)
;   0x6670 st3 -> (14,0x6310)
;   0x6674 st3 -> (14,0x632c)
;   0x6678 st3 -> (14,0x634c)
;   0x667c st3 -> (14,0x64ff)
;   0x6680 st3 -> (14,0x6391)
;   0x6684 st3 -> (13,0x6a59)
;   0x668c st3 -> (14,0x0120)

SEG14C  ENDS
        END
