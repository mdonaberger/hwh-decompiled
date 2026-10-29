; O34_1725.ASM - MAIN16.DLL ord-34 cell [0x1725,0x1907) (482 B of 7659; seg 34 gid 0x1108, fn [0x1725,0x1790) + fn [0x1790,0x1907) - BYTE at the odd seam).
; Segment md5 c0cfcdfd1814d7f22e10398efc2b0c8f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 7: st2 x2, st3 x5; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG34C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG34C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1725 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op34_1790$qnv@0x1790


        .286

        EXTRN   @Op1_0f26$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op1_0fb0$qnv:FAR

SEG34C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG34C

        PUBLIC  @Op34_1790$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h      ; 0x1725 | st2@ (57,0x2398) park @0x1726
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1732 st3@ (1,0x4106) EMITTED
        DB 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 034h, 0c4h, 05eh, 006h, 026h; 0x1737
        DB 0c4h, 05fh, 008h, 003h, 05eh, 0fah, 026h, 08ah, 017h, 08ah, 0c2h, 098h, 03dh, 041h; 0x1745
        DB 000h, 07ch, 01bh, 08ah, 0c2h, 098h, 03dh, 05ah, 000h, 07fh, 013h, 08ah, 0c2h, 004h; 0x1753
        DB 020h, 08ah, 0d0h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 003h, 05eh, 0fah, 026h; 0x1761
        DB 088h, 017h, 066h, 0ffh, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h; 0x176f
        DB 066h, 03bh, 046h, 0fah, 077h, 0beh, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h; 0x177d
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                                                     ; 0x178b
        PUBLIC  _O34_1790                   ; T32MINT T2 re-home mint (readout 102): iso-true 34:0x1790 = base 0x1725 + idx 0x6b (iso demand record 53:0x1be4)
_O34_1790:
@Op34_1790$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh                             ; 0x1790 | st2@ (57,0x2398) park @0x1791
        DB 0d8h, 0b8h, 008h, 000h                                                            ; 0x1799
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x179d st3@ (1,0x4106) EMITTED
        DB 056h, 0c4h, 05eh, 00ch, 066h, 026h, 08bh, 047h, 004h, 066h, 089h, 046h, 0fah, 033h; 0x17a2
        DB 0f6h, 066h, 083h, 07eh, 0fah, 000h, 075h, 065h, 066h, 0c7h, 046h, 0f6h, 000h, 000h; 0x17b0
        DB 000h, 000h, 0ebh, 030h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 008h, 003h, 046h, 0f6h; 0x17be
        DB 040h, 026h, 0ffh, 077h, 00ah, 050h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 008h, 003h; 0x17cc
        DB 046h, 0f6h, 026h, 0ffh, 077h, 00ah, 050h                                          ; 0x17da
        CALL   FAR PTR @Op1_0f26$qnv                                                         ; 0x17e1 st3@ (1,0xf26) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 04fh, 004h, 046h, 066h, 0ffh; 0x17e6
        DB 076h, 0f6h, 08ah, 046h, 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h; 0x17f4
        DB 0deh, 0fdh, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 00ah; 0x1802
        DB 066h, 089h, 046h, 0f6h, 066h, 083h, 0f8h, 0ffh, 075h, 0a8h, 0e9h, 0e0h, 000h, 066h; 0x1810
        DB 083h, 07eh, 0fah, 001h, 075h, 021h, 0c4h, 05eh, 00ch, 026h, 0c4h, 05fh, 008h, 026h; 0x181e
        DB 08ah, 007h, 050h, 08ah, 046h, 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh; 0x182c
        DB 0e8h, 03bh, 0fbh, 083h, 0c4h, 008h, 08bh, 0f0h, 0e9h, 0b8h, 000h, 066h, 0c7h, 046h; 0x183a
        DB 0f6h, 000h, 000h, 000h, 000h, 0e9h, 083h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh; 0x1848
        DB 047h, 004h, 066h, 003h, 046h, 0fah, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x1856
        DB 00eh, 0e8h, 07dh, 0fbh, 083h, 0c4h, 008h, 08bh, 046h, 0fah, 048h, 050h, 0c4h, 05eh; 0x1864
        DB 006h, 026h, 08bh, 047h, 008h, 003h, 046h, 0f6h, 040h, 026h, 0ffh, 077h, 00ah, 050h; 0x1872
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 008h, 08bh, 056h, 0f6h, 003h, 056h, 0fah, 003h; 0x1880
        DB 0c2h, 026h, 0ffh, 077h, 00ah, 050h                                               ; 0x188e
        CALL   FAR PTR @Op1_0fb0$qnv                                                        ; 0x1894 st3@ (1,0xfb0) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 00ch, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h; 0x1899
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 008h, 003h, 046h, 0f6h, 026h, 0ffh, 077h, 00ah; 0x18a7
        DB 050h                                                                             ; 0x18b5
        CALL   FAR PTR @Op1_0f26$qnv                                                         ; 0x18b6 st3@ (1,0xf26) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0fah, 066h, 026h, 001h, 047h; 0x18bb
        DB 004h, 046h, 066h, 08bh, 046h, 0fah, 066h, 001h, 046h, 0f6h, 066h, 0ffh, 076h, 0f6h; 0x18c9
        DB 08ah, 046h, 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0fdh, 0fch; 0x18d7
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 00ah, 066h, 089h; 0x18e5
        DB 046h, 0f6h, 066h, 083h, 0f8h, 0ffh, 00fh, 085h, 053h, 0ffh, 08bh, 0c6h, 05eh, 08dh; 0x18f3
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                                ; 0x1901

SEG34C  ENDS
        END
