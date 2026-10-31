; T05F9995.ASM - MAIN16.DLL ord-31 cell [0x05f9,0x0995) (924 B of 3763; seg 31 gid 0x10f0, actor_manager/scene band (atlas 4 files)).
; SINGLE-BINARY (MAIN16.DLL only; HH16/UNLOCK ord 31 are DIFFERENT segments 27,282/27,522 B - no twin pass).
; Segment census: 8 fns (armed-entry b8 ffff 1E class) 3,057 B + 7 runs 706 B = 3,763 checksum-true; 109 fixups by-tgt 1:16 13:1 14:7 31:45(self) 34:8 4:9 5:1 51:2 55:12 57:8; 46 far-call sites (masked 184); runs incl. the blk72 13caeb31 + blk60x2 341d1577 family (==ord-28/24 head blocks).
; zone md5 9925f0baa90370d00e2ba4770758a814 fixups 26 span 924 B
; DEBT CLASSES: st3 -> (1,*) CRT (@Op1_4106 F_CHKSTK anchor + @Op1_402a - both already in batch-1's EXT27A list); (34,*)x8 (13,*)(14,*)(5,*)(51,*) neighbor providers; (55,*)x12 (ord-55 GATED - publics at its wiring); (4,*)x9 the seg-4 TD pool (TDPSTUB debt at G2); (57,*)x8 DGROUP EH/base (G2 rebind); (31,*)x45 SELF = PUBLIC @Op31_<off>$qnv at wiring.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG31C group in S27 RSPs target-offset order; BYTE SEGDEF (0x5f9 odd-start law, fixpar 20261023).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op31_05f9$qnv@0x05f9


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR

SEG31C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG31C

        PUBLIC  @Op31_05f9$qnv

FN05f9:
@Op31_05f9$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                                      ; 0x05f9
        DB 01eh, 08eh, 0d8h, 0b8h, 03ah, 000h          ; 0x0600
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0606 9a +st3 -> (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh                ; 0x060b; st2@0x060c (31,0x0000) RAW/DEBT; st5@0x060f (31,0x0583) RAW/DEBT
        DB 0ffh                                        ; 0x0610
        CALL    FAR PTR @Op55_0000$qnv                 ; 0x0611 9a +st3 -> (55,0x0000) EMITTED
        DB 0ffh, 036h, 06ah, 050h, 0ffh, 036h, 068h, 050h, 0c4h, 01eh ; 0x0616
        DB 068h, 050h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 066h, 0a1h, 068h, 050h ; 0x0620
        DB 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch ; 0x0630
        DB 0ffh, 076h, 0fah                            ; 0x0640
        CALL    FAR PTR @Op55_030b$qnv                 ; 0x0643 9a +st3 -> (55,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h ; 0x0648
        DB 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0d0h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh ; 0x0650
        DB 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h ; 0x0660
        DB 0d0h, 006h, 000h, 0ebh, 000h, 0ffh, 036h, 06eh, 050h, 0ffh, 036h, 06ch, 050h, 0c4h, 01eh, 06ch ; 0x0670
        DB 050h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 066h, 0a1h, 06ch, 050h, 066h ; 0x0680
        DB 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f8h, 0ffh ; 0x0690
        DB 076h, 0f6h                                  ; 0x06a0
        CALL    FAR PTR @Op55_030b$qnv                 ; 0x06a2 9a +st3 -> (55,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h ; 0x06a7
        DB 001h, 006h, 010h, 000h, 0c7h, 046h, 0d0h, 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0f8h, 0ffh, 076h ; 0x06b0
        DB 0f6h, 0c4h, 05eh, 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d0h ; 0x06c0
        DB 016h, 000h, 0ebh, 000h, 0ffh, 036h, 072h, 050h, 0ffh, 036h, 070h, 050h, 0c4h, 01eh, 070h, 050h ; 0x06d0
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 066h, 0a1h, 070h, 050h, 066h, 089h ; 0x06e0
        DB 046h, 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f4h, 0ffh, 076h ; 0x06f0
        DB 0f2h                                        ; 0x0700
        CALL    FAR PTR @Op55_030b$qnv                 ; 0x0701 9a +st3 -> (55,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h ; 0x0706
        DB 006h, 010h, 000h, 0c7h, 046h, 0d0h, 02eh, 000h, 06ah, 003h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x0710
        DB 0c4h, 05eh, 0f2h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d0h, 026h ; 0x0720
        DB 000h, 0ebh, 000h, 0ffh, 036h, 076h, 050h, 0ffh, 036h, 074h, 050h, 0c4h, 01eh, 074h, 050h, 026h ; 0x0730
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 066h, 0a1h, 074h, 050h, 066h, 089h, 046h ; 0x0740
        DB 0eeh, 066h, 083h, 07eh, 0eeh, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh ; 0x0750
        CALL    FAR PTR @Op55_030b$qnv                 ; 0x0760 9a +st3 -> (55,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h ; 0x0765
        DB 010h, 000h, 0c7h, 046h, 0d0h, 03eh, 000h, 06ah, 003h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 0c4h ; 0x0770
        DB 05eh, 0eeh, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d0h, 036h, 000h ; 0x0780
        DB 0ebh, 000h, 0ffh, 036h, 07ah, 050h, 0ffh, 036h, 078h, 050h, 0c4h, 01eh, 078h, 050h, 026h, 0c4h ; 0x0790
        DB 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 066h, 0a1h, 078h, 050h, 066h, 089h, 046h, 0eah ; 0x07a0
        DB 066h, 083h, 07eh, 0eah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah ; 0x07b0
        CALL    FAR PTR @Op55_030b$qnv                 ; 0x07bf 9a +st3 -> (55,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h ; 0x07c4
        DB 000h, 0c7h, 046h, 0d0h, 04eh, 000h, 06ah, 003h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 0c4h, 05eh ; 0x07d0
        DB 0eah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d0h, 046h, 000h, 0ebh ; 0x07e0
        DB 000h, 0ffh, 036h, 07eh, 050h, 0ffh, 036h, 07ch, 050h, 0c4h, 01eh, 07ch, 050h, 026h, 0c4h, 01fh ; 0x07f0
        DB 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 066h, 0a1h, 07ch, 050h, 066h, 089h, 046h, 0e6h, 066h ; 0x0800
        DB 083h, 07eh, 0e6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h ; 0x0810; e8 -> 0x7f1c cross-cell
        CALL    FAR PTR @Op55_030b$qnv                 ; 0x081e 9a +st3 -> (55,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h ; 0x0823
        DB 0c7h, 046h, 0d0h, 05eh, 000h, 06ah, 003h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h, 0c4h, 05eh, 0e6h ; 0x0830; e8 -> 0x7f3b cross-cell
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d0h, 056h, 000h, 0ebh, 000h ; 0x0840
        DB 0ffh, 036h, 082h, 050h, 0ffh, 036h, 080h, 050h, 0c4h, 01eh, 080h, 050h, 026h, 0c4h, 01fh, 026h ; 0x0850
        DB 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 066h, 0a1h, 080h, 050h, 066h, 089h, 046h, 0e2h, 066h, 083h ; 0x0860
        DB 07eh, 0e2h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0e4h, 0ffh, 076h, 0e2h ; 0x0870
        CALL    FAR PTR @Op55_030b$qnv                 ; 0x087d 9a +st3 -> (55,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h ; 0x0882
        DB 046h, 0d0h, 06eh, 000h, 06ah, 003h, 0ffh, 076h, 0e4h, 0ffh, 076h, 0e2h, 0c4h, 05eh, 0e2h, 026h ; 0x0890
        DB 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d0h, 066h, 000h, 0ebh, 000h, 08bh ; 0x08a0
        DB 046h, 0c4h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h ; 0x08b0; st3@0x08bd (31,0x0e8b) RAW/DEBT
        DB 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 087h ; 0x08c0; st3@0x08cb (31,0x0e8b) RAW/DEBT
        DB 020h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0f2h ; 0x08d0; st3@0x08d9 (31,0x0e8b) RAW/DEBT
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0eeh, 0ffh, 000h ; 0x08e0; st3@0x08e7 (31,0x0e8b) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0eah, 0ffh, 000h, 000h, 000h ; 0x08f0; st3@0x08f5 (31,0x0e8b) RAW/DEBT
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0e6h, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x0900; st3@0x0903 (31,0x0e8b) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0e2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0910; st3@0x0911 (31,0x0e8b) RAW/DEBT
        DB 000h, 000h, 000h, 0c4h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h ; 0x0920
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h, 005h ; 0x0930; st5@0x0933 (31,0x08bd) RAW/DEBT
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 026h, 000h, 005h ; 0x0940; st5@0x0943 (31,0x08cb) RAW/DEBT
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 036h, 000h, 005h ; 0x0950; st5@0x0953 (31,0x08d9) RAW/DEBT
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 046h, 000h, 005h ; 0x0960; st5@0x0963 (31,0x08e7) RAW/DEBT
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 056h, 000h, 005h ; 0x0970; st5@0x0973 (31,0x08f5) RAW/DEBT
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 066h, 000h, 005h ; 0x0980; st5@0x0983 (31,0x0903) RAW/DEBT
        DB 000h, 000h, 000h, 0ffh, 0ffh                ; 0x0990; st5@0x0993 (31,0x0911) RAW/DEBT
; EXTRN demanded: @Op1_4106$qnv, @Op55_0000$qnv, @Op55_030b$qnv
; DEBT rows:
;   0x05fa st2 -> (57,0x2106)
;   0x060c st2 -> (31,0x0000)
;   0x060f st5 -> (31,0x0583)
;   0x08bd st3 -> (31,0x0e8b)
;   0x08cb st3 -> (31,0x0e8b)
;   0x08d9 st3 -> (31,0x0e8b)
;   0x08e7 st3 -> (31,0x0e8b)
;   0x08f5 st3 -> (31,0x0e8b)
;   0x0903 st3 -> (31,0x0e8b)
;   0x0911 st3 -> (31,0x0e8b)
;   0x0933 st5 -> (31,0x08bd)
;   0x0943 st5 -> (31,0x08cb)
;   0x0953 st5 -> (31,0x08d9)
;   0x0963 st5 -> (31,0x08e7)
;   0x0973 st5 -> (31,0x08f5)
;   0x0983 st5 -> (31,0x0903)
;   0x0993 st5 -> (31,0x0911)

SEG31C  ENDS
        END
