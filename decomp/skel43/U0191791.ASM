; U0191791.ASM - UNLOCK.EXE ord-26 cell [0x0191,0x0791) (1536 B of 7084; seg 26 gid 0x10c8, census band).
; NEAR TWIN (measured this session): fixup tables identical (17/17); data differs at TWO per-binary immediate sites ([0x013c,0x013e) H=08 1f U=f4 17; [0x0160,0x0162) same pair) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 10 fns (1E-class) 5,562 B + 2 runs 1,522 B = 7,084 checksum-true (both binaries, identical span tables); 17 fixups by-tgt 1:10 37:2 IMP:5; by-stype st3 12 / st5 5; 12 far-call sites; IMP:5 = st5 DDEML imm-lits (parked RAW/DEBT, drags NO IMPORT.LIB rows).
; zone md5 77a50e227d460cd945615e9608c885d3 fixups 5 span 1536 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold; (37,0x0e33) neighbor provider (already minted); st5 IMPORT#2:113 x5 DDEML imm-lits (target-true, parked per the import-debt convention; re-bind at the EXE import wiring window).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG26C group in both EXE RSPs target-offset order (splits S43PB2H around the band); BYTE SEGDEF at the 0x0191 start; mints 3.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 004-exe-opens, org run 20261024-0109, lane ExeOpens. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR

        PUBLIC  @Op26_01b8$qnv
        PUBLIC  @Op26_0206$qnv
        PUBLIC  @Op26_022d$qnv

SEG26C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG26C

FN0191:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0191
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x019d 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 01dh ; 0x01a2; e8 -> 0x00ce cross-cell
        DB 0ffh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x01b0
FN01b8:
@Op26_01b8$qnv:                          ; = FN01B8 (the SEG26C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x01b8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x01c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x01c4 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 0ffh, 076h, 00ah, 0ffh, 076h    ; 0x01c9
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0f6h, 0feh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x01d0; e8 -> 0x00ce cross-cell
FN01df:
        DB 08ch                                        ; 0x01df
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x01e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x01eb 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0cfh, 0feh, 083h ; 0x01f0; e8 -> 0x00ce cross-cell
        DB 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh          ; 0x0200
FN0206:
@Op26_0206$qnv:                          ; = FN0206 (the SEG26C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0206
        DB 033h, 0c0h                                  ; 0x0210
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0212 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x0217
        DB 076h, 006h, 00eh, 0e8h, 0a8h, 0feh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x0220; e8 -> 0x00ce cross-cell
FN022d:
@Op26_022d$qnv:                          ; = FN022D (the SEG26C wiring public)
        DB 08ch, 0d0h, 090h                            ; 0x022d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01ch, 000h ; 0x0230
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x023a 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x023f
        DB 057h, 08bh, 07eh, 00ah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0f8h, 0c4h ; 0x0240
        DB 05eh, 006h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0f4h, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x0250
        DB 007h, 066h, 089h, 046h, 0f0h, 0c4h, 05eh, 0f4h, 026h, 08bh, 007h, 025h, 0ffh, 000h, 0c1h, 0e0h ; 0x0260
        DB 008h, 0c4h, 05eh, 0f4h, 026h, 08bh, 017h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h ; 0x0270
        DB 089h, 046h, 0fch, 083h, 0ffh, 001h, 075h, 005h, 08bh, 076h, 0fch, 0ebh, 006h, 0c4h, 05eh, 0f4h ; 0x0280
        DB 026h, 08bh, 037h, 083h, 0feh, 001h, 074h, 007h, 083h, 0feh, 002h, 00fh, 085h, 072h, 00dh, 0c4h ; 0x0290
        DB 05eh, 0f4h, 08bh, 046h, 0fch, 026h, 089h, 007h, 083h, 0feh, 002h, 00fh, 085h, 0c7h, 002h, 0c4h ; 0x02a0
        DB 05eh, 0f4h, 026h, 08bh, 047h, 004h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f4h, 026h ; 0x02b0
        DB 08bh, 057h, 004h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 0f4h, 026h ; 0x02c0
        DB 089h, 047h, 004h, 0c4h, 05eh, 0f4h, 026h, 08bh, 047h, 006h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h ; 0x02d0
        DB 0c4h, 05eh, 0f4h, 026h, 08bh, 057h, 006h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h ; 0x02e0
        DB 0c4h, 05eh, 0f4h, 026h, 089h, 047h, 006h, 0c4h, 05eh, 0f4h, 026h, 08bh, 047h, 008h, 025h, 0ffh ; 0x02f0
        DB 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f4h, 026h, 08bh, 057h, 008h, 0c1h, 0fah, 008h, 081h, 0e2h ; 0x0300
        DB 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 0f4h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 0f4h, 066h, 026h ; 0x0310
        DB 08bh, 047h, 00ah, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh, 0f4h ; 0x0320
        DB 066h, 026h, 08bh, 057h, 00ah, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h ; 0x0330
        DB 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f4h, 066h, 026h, 08bh, 057h, 00ah, 066h ; 0x0340
        DB 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh ; 0x0350
        DB 0c2h, 0c4h, 05eh, 0f4h, 066h, 026h, 08bh, 057h, 00ah, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h ; 0x0360
        DB 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f4h, 066h, 026h, 089h, 047h, 00ah, 0c4h ; 0x0370
        DB 05eh, 0f4h, 066h, 026h, 08bh, 047h, 00eh, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h ; 0x0380
        DB 018h, 0c4h, 05eh, 0f4h, 066h, 026h, 08bh, 057h, 00eh, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h ; 0x0390
        DB 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f4h, 066h, 026h ; 0x03a0
        DB 08bh, 057h, 00eh, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h ; 0x03b0
        DB 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f4h, 066h, 026h, 08bh, 057h, 00eh, 066h, 0c1h, 0fah ; 0x03c0
        DB 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f4h, 066h, 026h ; 0x03d0
        DB 089h, 047h, 00eh, 0c4h, 05eh, 0f4h, 066h, 026h, 08bh, 047h, 012h, 066h, 025h, 0ffh, 000h, 000h ; 0x03e0
        DB 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh, 0f4h, 066h, 026h, 08bh, 057h, 012h, 066h, 0c1h, 0fah ; 0x03f0
        DB 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h ; 0x0400
        DB 05eh, 0f4h, 066h, 026h, 08bh, 057h, 012h, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h ; 0x0410
        DB 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f4h, 066h, 026h, 08bh, 057h ; 0x0420
        DB 012h, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 0c4h ; 0x0430
        DB 05eh, 0f4h, 066h, 026h, 089h, 047h, 012h, 0c4h, 05eh, 0f4h, 066h, 026h, 08bh, 047h, 016h, 066h ; 0x0440
        DB 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh, 0f4h, 066h, 026h, 08bh, 057h ; 0x0450
        DB 016h, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h ; 0x0460
        DB 066h, 00bh, 0c2h, 0c4h, 05eh, 0f4h, 066h, 026h, 08bh, 057h, 016h, 066h, 0c1h, 0fah, 010h, 066h ; 0x0470
        DB 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f4h ; 0x0480
        DB 066h, 026h, 08bh, 057h, 016h, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h ; 0x0490
        DB 066h, 00bh, 0c2h, 0c4h, 05eh, 0f4h, 066h, 026h, 089h, 047h, 016h, 0c4h, 05eh, 0f4h, 066h, 026h ; 0x04a0
        DB 08bh, 047h, 01ah, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh, 0f4h ; 0x04b0
        DB 066h, 026h, 08bh, 057h, 01ah, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h ; 0x04c0
        DB 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f4h, 066h, 026h, 08bh, 057h, 01ah, 066h ; 0x04d0
        DB 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh ; 0x04e0
        DB 0c2h, 0c4h, 05eh, 0f4h, 066h, 026h, 08bh, 057h, 01ah, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h ; 0x04f0
        DB 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f4h, 066h, 026h, 089h, 047h, 01ah, 0c4h ; 0x0500
        DB 05eh, 0f4h, 066h, 026h, 08bh, 047h, 01eh, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h ; 0x0510
        DB 018h, 0c4h, 05eh, 0f4h, 066h, 026h, 08bh, 057h, 01eh, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h ; 0x0520
        DB 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f4h, 066h, 026h ; 0x0530
        DB 08bh, 057h, 01eh, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h ; 0x0540
        DB 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f4h, 066h, 026h, 08bh, 057h, 01eh, 066h, 0c1h, 0fah ; 0x0550
        DB 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f4h, 066h, 026h ; 0x0560
        DB 089h, 047h, 01eh, 0e9h, 09bh, 00ah, 0c4h, 05eh, 0f8h, 026h, 08ah, 047h, 028h, 098h, 03dh, 0ffh ; 0x0570
        DB 0ffh, 00fh, 085h, 01ch, 007h, 083h, 0ffh, 001h, 074h, 016h, 0c4h, 05eh, 0f0h, 026h, 08bh, 047h ; 0x0580
        DB 044h, 089h, 046h, 0eeh, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 02ah, 066h, 089h, 046h, 0eah ; 0x0590
        DB 0c4h, 05eh, 0f0h, 026h, 08bh, 047h, 002h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f0h ; 0x05a0
        DB 026h, 08bh, 057h, 002h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 0f0h ; 0x05b0
        DB 026h, 089h, 047h, 002h, 0c4h, 05eh, 0f0h, 026h, 08bh, 047h, 004h, 025h, 0ffh, 000h, 0c1h, 0e0h ; 0x05c0
        DB 008h, 0c4h, 05eh, 0f0h, 026h, 08bh, 057h, 004h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh ; 0x05d0
        DB 0c2h, 0c4h, 05eh, 0f0h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 006h ; 0x05e0
        DB 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh ; 0x05f0
        DB 057h, 006h, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h ; 0x0600
        DB 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 006h, 066h, 0c1h, 0fah, 010h ; 0x0610
        DB 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh ; 0x0620
        DB 0f0h, 066h, 026h, 08bh, 057h, 006h, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h ; 0x0630
        DB 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 089h, 047h, 006h, 0c4h, 05eh, 0f0h, 026h ; 0x0640
        DB 08bh, 047h, 00ah, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f0h, 026h, 08bh, 057h, 00ah ; 0x0650
        DB 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 026h, 089h, 047h, 00ah ; 0x0660
        DB 0c4h, 05eh, 0f0h, 026h, 08bh, 047h, 00ch, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f0h ; 0x0670
        DB 026h, 08bh, 057h, 00ch, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 0f0h ; 0x0680
        DB 026h, 089h, 047h, 00ch, 0c4h, 05eh, 0f0h, 026h, 08bh, 047h, 00eh, 025h, 0ffh, 000h, 0c1h, 0e0h ; 0x0690
        DB 008h, 0c4h, 05eh, 0f0h, 026h, 08bh, 057h, 00eh, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh ; 0x06a0
        DB 0c2h, 0c4h, 05eh, 0f0h, 026h, 089h, 047h, 00eh, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 010h ; 0x06b0
        DB 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh ; 0x06c0
        DB 057h, 010h, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h ; 0x06d0
        DB 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 010h, 066h, 0c1h, 0fah, 010h ; 0x06e0
        DB 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh ; 0x06f0
        DB 0f0h, 066h, 026h, 08bh, 057h, 010h, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h ; 0x0700
        DB 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 0f0h, 066h ; 0x0710
        DB 026h, 08bh, 047h, 014h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh ; 0x0720
        DB 0f0h, 066h, 026h, 08bh, 057h, 014h, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h ; 0x0730
        DB 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 014h ; 0x0740
        DB 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h ; 0x0750
        DB 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 014h, 066h, 0c1h, 0fah, 018h, 066h, 081h ; 0x0760
        DB 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 089h, 047h, 014h ; 0x0770
        DB 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 018h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h ; 0x0780
        DB 0e0h                                        ; 0x0790

SEG26C  ENDS
        END
