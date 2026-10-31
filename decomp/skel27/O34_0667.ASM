; O34_0667.ASM - MAIN16.DLL ord-34 cell [0x0667,0x08a3) (572 B of 7659; seg 34 gid 0x1108, fn [0x0667,0x07a9) + fn [0x07a9,0x08a3) - BYTE at the odd seam).
; Segment md5 c0cfcdfd1814d7f22e10398efc2b0c8f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 14: st2 x3, st3 x10, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG34C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG34C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0667 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.
; MINTS 004-recw3b (fn=1, data=0, record-demand asserted):
;   @Op34_07a9$qnv@0x07a9


        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op1_47eb$qnv:FAR
        EXTRN   @Op2_03c3$qnv:FAR
        EXTRN   @Op2_0548$qnv:FAR
        EXTRN   @Op2_0a43$qnv:FAR
        EXTRN   @Op2_0ab9$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG34C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG34C

        PUBLIC  @Op34_07a9$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h, 000h      ; 0x0667 | st2@ (57,0x2396) park @0x0668
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0674 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0679 | st5@ (34,0x0651) park @0x067d; st2@ (34,0x0000) park @0x067a
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x067f st3@ (55,0x0) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 010h; 0x0684
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00eh, 066h, 06ah, 000h, 01eh, 068h, 096h, 023h; 0x0692
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 048h, 001h, 083h, 0c4h, 00eh, 0c4h, 05eh; 0x06a0
        DB 006h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 0c4h, 05eh; 0x06ae
        DB 006h, 026h, 0ffh, 077h, 012h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch, 0c4h, 01eh; 0x06bc
        DB 00ch, 04fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 089h; 0x06ca
        DB 057h, 00ah, 026h, 089h, 047h, 008h, 06ah, 014h                                    ; 0x06d8
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x06e0 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 02bh, 0c7h; 0x06e5
        DB 046h, 0e8h, 00eh, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h; 0x06f3
        DB 008h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah                                          ; 0x0701
        CALL   FAR PTR @Op2_03c3$qnv                                                         ; 0x0708 st3@ (2,0x3c3) EMITTED
        DB 083h, 0c4h, 008h, 066h, 036h, 0ffh, 00eh, 010h, 000h, 0c7h, 046h, 0e8h, 006h, 000h; 0x070d
        DB 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 089h, 057h; 0x071b
        DB 01bh, 026h, 089h, 047h, 019h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 018h, 001h, 0c4h; 0x0729
        DB 05eh, 006h, 026h, 0c4h, 05fh, 019h, 026h, 08bh, 047h, 006h, 026h, 08bh, 057h, 004h; 0x0737
        DB 0c4h, 05eh, 006h, 026h, 089h, 047h, 00ah, 026h, 089h, 057h, 008h, 0ffh, 076h, 008h; 0x0745
        DB 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h; 0x0753
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 060h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h; 0x0761
        DB 026h, 0c4h, 05fh, 019h, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 047h; 0x076f
        DB 00ch, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 01dh, 000h, 074h, 013h, 0c4h, 05eh, 006h; 0x077d
        DB 026h, 0ffh, 077h, 01bh, 026h, 0ffh, 077h, 019h                                    ; 0x078b
        CALL   FAR PTR @Op2_0ab9$qnv                                                         ; 0x0793 st3@ (2,0xab9) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh; 0x0798
        DB 05dh, 04dh, 0cbh                                                                 ; 0x07a6
@Op34_07a9$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h                 ; 0x07a9 | st2@ (57,0x2396) park @0x07aa
        DB 008h, 000h                                                                        ; 0x07b4
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x07b6 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 014h, 089h, 046h, 0f6h, 0c4h, 05eh, 006h, 026h; 0x07bb
        DB 08bh, 047h, 014h, 0c4h, 05eh, 006h, 026h, 003h, 047h, 010h, 089h, 046h, 0fah, 0c4h; 0x07c9
        DB 05eh, 006h, 026h, 08bh, 047h, 012h, 089h, 046h, 0f8h, 0c4h, 05eh, 006h, 026h, 08bh; 0x07d7
        DB 047h, 012h, 0c4h, 05eh, 006h, 026h, 003h, 047h, 00eh, 089h, 046h, 0fch, 0c4h, 05eh; 0x07e5
        DB 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 019h, 08dh, 046h, 0f6h, 08ch; 0x07f3
        DB 0d2h, 0b9h, 008h, 000h                                                            ; 0x0801
        CALL   FAR PTR @Op1_47eb$qnv                                                         ; 0x0805 st3@ (1,0x47eb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01bh, 026h, 0ffh, 077h, 019h                  ; 0x080a
        CALL   FAR PTR @Op2_0548$qnv                                                         ; 0x0815 st3@ (2,0x548) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 018h, 000h, 0c4h, 05eh, 006h; 0x081a
        DB 026h, 0c4h, 05fh, 019h, 026h, 08bh, 047h, 006h, 026h, 08bh, 057h, 004h, 0c4h, 05eh; 0x0828
        DB 006h, 026h, 089h, 047h, 00ah, 026h, 089h, 057h, 008h, 0ffh, 076h, 008h, 0ffh, 076h; 0x0836
        DB 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh; 0x0844
        DB 00ch, 04fh, 026h, 0ffh, 05fh, 060h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c4h; 0x0852
        DB 05fh, 019h, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 00ch, 0c4h; 0x0860
        DB 05eh, 006h, 026h, 080h, 07fh, 01dh, 000h, 074h, 012h, 0c4h, 05eh, 006h, 026h, 0ffh; 0x086e
        DB 077h, 01bh, 026h, 0ffh, 077h, 019h                                                ; 0x087c
        CALL   FAR PTR @Op2_0ab9$qnv                                                         ; 0x0882 st3@ (2,0xab9) EMITTED
        DB 0ebh, 010h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01bh, 026h, 0ffh, 077h, 019h      ; 0x0887
        CALL   FAR PTR @Op2_0a43$qnv                                                         ; 0x0894 st3@ (2,0xa43) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                        ; 0x0899

SEG34C  ENDS
        END
