; O34_10E3.ASM - MAIN16.DLL ord-34 cell [0x10e3,0x12cc) (489 B of 7659; seg 34 gid 0x1108, fn [0x11fd,0x1242) + fn [0x1277,0x12cc) + head run [0x10e3,0x11fd) + run [0x1242,0x1277) - BYTE at the odd seam).
; Segment md5 c0cfcdfd1814d7f22e10398efc2b0c8f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 17: st2 x3, st3 x12, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG34C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG34C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x10e3 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op34_11fd$qnv@0x11fd
; MINTS 092-mintall16 (fn=0, data=1; the 114-name carrier-vacate mint, iso-true):
;   @EntryAddCh$qnvt1us@0x11a (iso-true 0022:11fd)


        .286

        EXTRN   @Op1_0ef4$qnv:FAR
        EXTRN   @Op1_0f26$qnv:FAR
        EXTRN   @Op1_0f52$qnv:FAR
        EXTRN   @Op1_3fa4$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG34C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG34C

        PUBLIC  @Op34_11fd$qnv, _O34_11fd
        PUBLIC  @EntryAddCh$qnvt1us

        DB 0c4h, 05eh, 00ah, 026h, 080h, 03fh, 000h, 075h, 024h, 0c4h, 05eh, 006h, 066h, 026h; 0x10e3
        DB 0c7h, 047h, 004h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h; 0x10f1
        DB 026h, 0c6h, 007h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh; 0x10ff
        DB 05dh, 04dh, 0cbh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh; 0x110d
        DB 077h, 00ah, 026h, 0ffh, 077h, 008h                                                ; 0x111b
        CALL   FAR PTR @Op1_0ef4$qnv                                                         ; 0x1121 st3@ (1,0xef4) EMITTED
        DB 083h, 0c4h, 008h, 00bh, 0c0h, 075h, 003h, 0e9h, 0a4h, 000h, 0ffh, 076h, 00ch, 0ffh; 0x1126
        DB 076h, 00ah                                                                        ; 0x1134
        CALL   FAR PTR @Op1_0f52$qnv                                                         ; 0x1136 st3@ (1,0xf52) EMITTED
        DB 083h, 0c4h, 004h, 040h, 066h, 00fh, 0b7h, 0c0h, 066h, 089h, 046h, 0fah, 0c4h, 05eh; 0x113b
        DB 006h, 066h, 026h, 08bh, 047h, 00ch, 066h, 03bh, 046h, 0fah, 07dh, 047h, 0c4h, 05eh; 0x1149
        DB 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h                              ; 0x1157
        CALL   FAR PTR @Op1_3fa4$qnv                                                         ; 0x1160 st3@ (1,0x3fa4) EMITTED
        DB 083h, 0c4h, 004h, 066h, 08bh, 046h, 0fah, 066h, 048h, 0c4h, 05eh, 006h, 066h, 026h; 0x1165
        DB 089h, 047h, 004h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 047h; 0x1173
        DB 00ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch                                    ; 0x1181
        CALL   FAR PTR @Op1_4080$qnv                                                         ; 0x1189 st3@ (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h; 0x118e
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h; 0x119c
        DB 0ffh, 077h, 008h                                                                  ; 0x11aa
        CALL   FAR PTR @Op1_0f26$qnv                                                         ; 0x11ad st3@ (1,0xf26) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h; 0x11b2
        CALL   FAR PTR @Op1_0f52$qnv                                                         ; 0x11c0 st3@ (1,0xf52) EMITTED
        DB 083h, 0c4h, 004h, 066h, 00fh, 0b7h, 0c0h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h; 0x11c5
        DB 004h, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh; 0x11d3
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h; 0x11e1 | st3@ (4,0x2908) park @0x11e1
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x11ef | st5@ (34,0x11e1) park @0x11fb
@Op34_11fd$qnv:
_O34_11fd:
@EntryAddCh$qnvt1us:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 034h, 000h     ; 0x11fd | st2@ (57,0x2398) park @0x11fe
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x120a st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x120f | st5@ (34,0x11ef) park @0x1213; st2@ (34,0x0be6) park @0x1210
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1215 st3@ (55,0x0) EMITTED
        DB 08ah, 046h, 00ah, 088h, 046h, 0ceh, 0c6h, 046h, 0cfh, 000h, 0c7h, 046h, 0dch, 006h; 0x121a
        DB 000h, 016h, 08dh, 046h, 0ceh, 050h, 016h, 08dh, 046h, 0eeh, 050h, 00eh, 0e8h, 00bh; 0x1228
        DB 0fch, 083h, 0c4h, 008h, 089h, 056h, 0cch, 089h, 046h, 0cah, 0ffh, 076h, 0cch, 0ffh; 0x1236
        DB 076h, 0cah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x1244 | st3@ (34,0x1486) park @0x124d
        DB 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 00eh, 0e8h, 0ddh, 0fch, 083h; 0x1252
        DB 0c4h, 006h, 08bh, 056h, 008h, 08bh, 046h, 006h, 08bh, 05eh, 0d0h, 036h, 089h, 01eh; 0x1260
        DB 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h; 0x126e | st2@ (57,0x2398) park @0x1278
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 000h, 001h                                    ; 0x127c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1284 st3@ (1,0x4106) EMITTED
        DB 016h, 08dh, 086h, 0feh, 0feh, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 01eh; 0x1289
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 060h, 005h, 083h, 0c4h, 008h, 016h, 08dh, 086h, 0feh; 0x1297
        DB 0feh, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h      ; 0x12a5
        CALL   FAR PTR @Op1_0ef4$qnv                                                         ; 0x12b2 st3@ (1,0xef4) EMITTED
        DB 083h, 0c4h, 008h, 00bh, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h; 0x12b7
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                          ; 0x12c5

SEG34C  ENDS
        END
