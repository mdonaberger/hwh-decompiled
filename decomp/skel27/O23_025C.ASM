; O23_025C.ASM - MAIN16.DLL ord-23 cell [0x025c,0x0442) (486 B of 6552; seg 23 gid 0x10b0, fns [0x025c,0x0301)/[0x0301,0x034b)/[0x034b,0x038b)/[0x038b,0x0400) + run [0x0400,0x0442)).
; Segment md5 d7e65a301d5ccd202b8fe651ca18ad00. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 17: st2 x5, st3 x9, st5 x3.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds).
; The segment carries ZERO alg3 WIN87EM sites (manifest census 0) and 4
; import record(s), ALL PARKED (USER names resolved from IMPORT.LIB IMPDEF):
;   0x03a9 USER.160 (mr2) FM -> DRAWMENUBAR (TQ3, readout 028: the kit
;     IMPORT.LIB binds TRACKPOPUPMENU@USER.416; iso's USER.160 = the same
;     slot the kit names DRAWMENUBAR, so the FM route = the binding-name
;     swap - labels-only, image-neutral, the fd56 sub is untouched)
;   0x039e USER.60 (mr2) park
;   0x14fa USER.171 (mr2) park
;   0x14eb USER.60 (mr2) park
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG23C block in
; S27CUT-A.RSP directly after the wave-W2A block (after O41_140F.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG23C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2b, org run 20261023-2328, lane WaveW2b.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op29_1a6d$qnv:FAR
        EXTRN   GETACTIVEWINDOW:FAR
        EXTRN   DRAWMENUBAR:FAR
        EXTRN   @Op23_1825$qnv:FAR
        EXTRN   @Op23_1839$qnv:FAR

SEG23C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG23C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x025c | st2@ (57,0x1bae) park @0x025d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0268 st3@ (1,0x4106) EMITTED
        DB 056h, 06ah, 000h, 068h, 086h, 003h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 004h; 0x026d
        DB 001h, 083h, 0c4h, 004h, 06ah, 000h, 068h, 087h, 003h, 0c4h, 01eh, 00ch, 04fh, 026h; 0x027b
        DB 0ffh, 09fh, 004h, 001h, 083h, 0c4h, 004h, 0beh, 09ch, 003h, 0ebh, 010h, 06ah, 000h; 0x0289
        DB 056h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 004h, 001h, 083h, 0c4h, 004h, 046h; 0x0297
        DB 081h, 0feh, 0a2h, 003h, 07ch, 0eah, 0beh, 0b6h, 003h, 0ebh, 010h, 06ah, 000h, 056h; 0x02a5
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 004h, 001h, 083h, 0c4h, 004h, 046h, 081h; 0x02b3
        DB 0feh, 0b9h, 003h, 07ch, 0eah, 0beh, 0bah, 003h, 0ebh, 010h, 06ah, 000h, 056h, 0c4h; 0x02c1
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 004h, 001h, 083h, 0c4h, 004h, 046h, 081h, 0feh; 0x02cf
        DB 0c3h, 003h, 07ch, 0eah, 0beh, 0dfh, 003h, 0ebh, 010h, 06ah, 000h, 056h, 0c4h, 01eh; 0x02dd
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 004h, 001h, 083h, 0c4h, 004h, 046h, 081h, 0feh, 0e8h; 0x02eb
        DB 003h, 07ch, 0eah, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x02f9 | st2@ (57,0x1bae) park @0x0302
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x0307
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x030d st3@ (1,0x4106) EMITTED
        DB 08bh, 046h, 006h, 03dh, 002h, 000h, 074h, 00ch, 03dh, 003h, 000h, 074h, 00eh, 03dh; 0x0312
        DB 004h, 000h, 074h, 010h, 0ebh, 015h, 090h, 00eh, 0e8h, 060h, 000h, 0ebh, 01ah, 090h; 0x0320
        DB 00eh, 0e8h, 010h, 001h, 0ebh, 013h, 090h, 00eh, 0e8h, 0feh, 002h, 0ebh, 00ch, 01eh; 0x032e
        DB 068h, 0c0h, 01bh                                                                  ; 0x033c
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x033f st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0344 | st2@ (57,0x1bae) park @0x034c
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0352
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0357 st3@ (1,0x4106) EMITTED
        DB 06ah, 003h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 034h, 001h, 083h, 0c4h, 002h; 0x035c
        DB 06ah, 000h, 06ah, 000h, 06ah, 001h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 004h; 0x036a
        DB 083h, 0c4h, 006h, 089h, 016h, 066h, 050h, 0a3h, 064h, 050h, 033h, 0d2h, 0b8h, 001h; 0x0378
        DB 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x0386 | st2@ (57,0x1bae) park @0x038c
        DB 0d8h, 0b8h, 002h, 000h                                                            ; 0x0394
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0398 st3@ (1,0x4106) EMITTED
        CALL   FAR PTR GETACTIVEWINDOW                                                       ; 0x039d st3@ import mr2 ord60 EMITTED (USER!60=GETACTIVEWINDOW via IMPORT.LIB)
        DB 089h, 046h, 0fch, 0ffh, 076h, 0fch                                                ; 0x03a2
        CALL   FAR PTR DRAWMENUBAR                                                           ; 0x03a8 st3@ import mr2 ord160 EMITTED (USER!160=DRAWMENUBAR via IMPORT.LIB; TQ3 FM binding swap)
        DB 066h, 06ah, 000h, 01eh, 068h, 0d7h, 01bh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh; 0x03ad
        DB 054h, 003h, 083h, 0c4h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 094h, 002h; 0x03bb
        DB 06ah, 009h, 0ffh, 036h, 066h, 050h, 0ffh, 036h, 064h, 050h, 0c4h, 01eh, 00ch, 04fh; 0x03c9
        DB 026h, 0ffh, 05fh, 00ch, 083h, 0c4h, 006h, 06ah, 003h, 068h, 0ffh, 0ffh, 068h, 0ffh; 0x03d7 | st2@ (23,0x0000) park @0x03e1; st5@ (23,0x0301) park @0x03e4
        DB 0ffh, 0ffh, 036h, 066h, 050h, 0ffh, 036h, 064h, 050h, 0c4h, 01eh, 00ch, 04fh, 026h; 0x03e5
        DB 0ffh, 05fh, 02ch, 083h, 0c4h, 00ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh     ; 0x03f3
        DD     FAR PTR @Op23_1825$qnv                                                       ; 0x0400 st3@ (23,0x1825) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                       ; 0x0404
        DD     FAR PTR @Op23_1839$qnv                                                       ; 0x040e st3@ (23,0x1839) EMITTED
        DB 087h, 020h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0412
        DB 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0420
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h; 0x042e | st5@ (23,0x0400) park @0x0430
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh                                               ; 0x043c | st5@ (23,0x040e) park @0x0440

SEG23C  ENDS
        END
