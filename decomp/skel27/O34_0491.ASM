; O34_0491.ASM - MAIN16.DLL ord-34 cell [0x0491,0x0667) (470 B of 7659; seg 34 gid 0x1108, fn [0x0491,0x04d3) + fn [0x04d3,0x0509) + fn [0x0509,0x057d) + fn [0x057d,0x05b9) + fn [0x05b9,0x05fe) + fn [0x05fe,0x0643) + tail run [0x0643,0x0667) - BYTE at the odd seam).
; Segment md5 c0cfcdfd1814d7f22e10398efc2b0c8f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 16: st2 x6, st3 x9, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG34C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG34C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0491 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op34_05b9$qnv@0x05b9, @Op34_05fe$qnv@0x05fe


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op2_0a43$qnv:FAR
        EXTRN   @Op2_0ab9$qnv:FAR
        EXTRN   @Op2_1c54$qnv:FAR

SEG34C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG34C

        PUBLIC  @Op34_05b9$qnv, @Op34_05fe$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h      ; 0x0491 | st2@ (57,0x2396) park @0x0492
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x049e st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h; 0x04a3
        DB 0ffh, 077h, 00ch, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 07ch, 001h, 083h, 0c4h; 0x04b1
        DB 00ah, 089h, 056h, 0fch, 089h, 046h, 0fah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh; 0x04bf
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x04cd | st2@ (57,0x2396) park @0x04d4
        DB 08eh, 0d8h, 033h, 0c0h                                                            ; 0x04db
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x04df st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh; 0x04e4
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh; 0x04f2
        DB 080h, 001h, 083h, 0c4h, 00eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h; 0x0500 | st2@ (57,0x2396) park @0x050a
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h                                    ; 0x050e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0516 st3@ (1,0x4106) EMITTED
        DB 016h, 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h, 0fah, 050h, 0c4h, 05eh, 006h, 026h; 0x051b
        DB 0ffh, 077h, 00ch, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 084h, 001h, 083h, 0c4h; 0x0529
        DB 00ah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 0f6h, 066h, 0ffh, 076h; 0x0537
        DB 0fah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh; 0x0545
        DB 09fh, 080h, 001h, 083h, 0c4h, 00eh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch, 0c4h; 0x0553
        DB 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh; 0x0561
        DB 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh; 0x056f
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h, 000h      ; 0x057d | st2@ (57,0x2396) park @0x057e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x058a st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 016h, 00dh, 010h, 000h, 089h, 046h, 0f4h, 068h; 0x058f
        DB 000h, 002h, 016h, 08dh, 046h, 0dch, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h; 0x059d
        DB 00eh, 0e8h, 0b5h, 003h, 083h, 0c4h, 00ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh; 0x05ab
@Op34_05b9$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x05b9 | st2@ (57,0x2396) park @0x05ba
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x05c5 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 01dh, 000h, 075h, 026h, 0c4h, 05eh, 006h, 066h; 0x05ca
        DB 026h, 083h, 07fh, 019h, 000h, 074h, 013h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01bh; 0x05d8
        DB 026h, 0ffh, 077h, 019h                                                            ; 0x05e6
        CALL   FAR PTR @Op2_0ab9$qnv                                                         ; 0x05ea st3@ (2,0xab9) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 01dh, 001h, 01fh, 05dh, 04dh; 0x05ef
        DB 0cbh                                                                             ; 0x05fd
@Op34_05fe$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x05fe | st2@ (57,0x2396) park @0x05ff
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x060a st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 01dh, 000h, 074h, 026h, 0c4h, 05eh, 006h, 066h; 0x060f
        DB 026h, 083h, 07fh, 019h, 000h, 074h, 013h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01bh; 0x061d
        DB 026h, 0ffh, 077h, 019h                                                            ; 0x062b
        CALL   FAR PTR @Op2_0a43$qnv                                                         ; 0x062f st3@ (2,0xa43) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 01dh, 000h, 01fh, 05dh, 04dh; 0x0634
        DB 0cbh                                                                              ; 0x0642
        DD     FAR PTR @Op2_1c54$qnv                                                         ; 0x0643 st3@ (2,0x1c54) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0647
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0655
        DB 000h, 000h, 0ffh, 0ffh                                                            ; 0x0663 | st5@ (34,0x0643) park @0x0665

SEG34C  ENDS
        END
