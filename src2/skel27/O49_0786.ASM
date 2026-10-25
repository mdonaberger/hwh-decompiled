; O49_0786.ASM - MAIN16.DLL ord-49 cell [0x0786,0x0957) (465 B of 6810; seg 49 gid 0x1180, the 465-B fn [0x0786,0x0957)).
; Segment md5 47b33d019e64e39dc07f58979fa3143f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 9: st2 x1, st2+add x1, st3 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG49C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27B.ASM's SEG49C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0786 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op49_0786$qnv@0x0786


        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op7_0ca8$qnv:FAR

SEG49C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG49C

        PUBLIC  @Op49_0786$qnv

@Op49_0786$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0786 | st2@ (57,0x2e48) park @0x0787
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0792 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 017h, 068h, 0b2h, 000h                        ; 0x0797
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x07a1 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 092h; 0x07a6
        DB 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                                         ; 0x07b4
        CALL   FAR PTR @Op7_0ca8$qnv                                                        ; 0x07bb st3@ (7,0xca8) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x07c0 | st2@ (49,0x1034) park @0x07ca
        DB 007h, 03ch, 010h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 022h, 000h, 0ffh, 076h; 0x07ce
        DB 008h, 050h                                                                       ; 0x07dc
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x07de st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 046h, 000h, 0ffh, 076h; 0x07e3
        DB 008h, 050h                                                                        ; 0x07f1
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x07f3 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 06ah, 000h, 0ffh, 076h; 0x07f8
        DB 008h, 050h                                                                        ; 0x0806
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0808 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 08eh, 000h, 0ffh, 076h; 0x080d
        DB 008h, 050h                                                                        ; 0x081b
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x081d st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 032h, 000h, 000h, 0c4h, 05eh; 0x0822
        DB 006h, 026h, 0c7h, 047h, 034h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 036h; 0x0830
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 038h, 000h, 000h, 0c4h, 05eh, 006h; 0x083e
        DB 026h, 0c7h, 047h, 03ah, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 03ch, 000h; 0x084c
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 03eh, 000h, 000h, 0c4h, 05eh, 006h, 026h; 0x085a
        DB 0c7h, 047h, 040h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 042h, 000h, 000h; 0x0868
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 044h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h; 0x0876
        DB 0c7h, 047h, 056h, 0ffh, 0ffh, 0ffh, 0ffh, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h; 0x0884
        DB 05ah, 0ffh, 0ffh, 0ffh, 0ffh, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 05eh, 000h; 0x0892
        DB 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 062h, 000h, 000h, 000h; 0x08a0
        DB 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 066h, 000h, 000h, 000h, 000h, 0c4h; 0x08ae
        DB 05eh, 006h, 066h, 026h, 0c7h, 047h, 07ah, 0ffh, 0ffh, 0ffh, 0ffh, 0c4h, 05eh, 006h; 0x08bc
        DB 066h, 026h, 0c7h, 047h, 07eh, 0ffh, 0ffh, 0ffh, 0ffh, 0c4h, 05eh, 006h, 066h, 026h; 0x08ca
        DB 0c7h, 087h, 082h, 000h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h; 0x08d8
        DB 087h, 086h, 000h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h; 0x08e6
        DB 08ah, 000h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 09eh; 0x08f4
        DB 000h, 0ffh, 0ffh, 0ffh, 0ffh, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 0a2h, 000h; 0x0902
        DB 0ffh, 0ffh, 0ffh, 0ffh, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 0a6h, 000h, 000h; 0x0910
        DB 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 0aah, 000h, 000h, 000h; 0x091e
        DB 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 0aeh, 000h, 000h, 000h, 000h; 0x092c
        DB 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 01eh, 000h, 000h, 000h, 000h, 066h; 0x093a
        DB 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh; 0x0948
        DB 0cbh                                                                              ; 0x0956

SEG49C  ENDS
        END
