; UBE8103C.ASM - UNLOCK.EXE ord-37 cell [0x0be8,0x103c) (1108 B of 8140; seg 37 gid 0x1120, census band).
; NEAR TWIN (re-measured this round, the exe_twin.py law): equal len 8,140; fixup tables IDENTICAL (162/162); data differs at 188 B in 43 clusters of the per-binary DGROUP-immediate class (
;         [0x0027,0x0051) [0x006b,0x0087) [0x00ac,0x00ae) [0x00c9,0x00cb)
;         [0x00dd,0x00df) [0x0144,0x014d) [0x0182,0x018a) [0x019c,0x019e)
;         [0x01b1,0x01c3) [0x01d0,0x01da) [0x0208,0x0211) [0x0248,0x024a)
;         [0x027e,0x0280) [0x0296,0x0298) [0x02ae,0x02b0) [0x02c7,0x02c9)
;         [0x0301,0x0303) [0x030b,0x030d) [0x0318,0x0332) [0x033b,0x0340)
;         [0x0349,0x0350) [0x0379,0x037b) [0x03a4,0x03a6) [0x0430,0x0432)
;         [0x0449,0x044e) [0x0466,0x0468) [0x0471,0x0473) [0x059b,0x05d0)
;         [0x073c,0x073e) [0x08aa,0x08bc) [0x09e9,0x09f4) [0x0bab,0x0bc8)
;         [0x0dcb,0x0dcd) [0x0e84,0x0e86) [0x0eb4,0x0eb6) [0x0ed3,0x0ed5)
;         [0x0ef7,0x0ef9) [0x0f66,0x0f68) [0x14bd,0x14bf) [0x1516,0x1518)
;         [0x15ce,0x15d0) [0x15ec,0x15fb) [0x16a6,0x16a8)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 87 fns (1E-class) 7,208 B + 22 runs 932 B = 8,140 checksum-true (both binaries, identical span tables); 162 fixups by-tgt 1:102 20:1 21:1 22:2 25:2 33:1 IMP:53; by-stype st3 140 / st5 22; 140 far-call sites.; 53 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 f9729f185b9cc1fa8b35ff75e31adc09 fixups 21 span 1108 B
; DEBT CLASSES: st3 -> (1,*) CRT x102, (20,*) x1, (21,*) x1, (22,*) x2, (25,*) x2, (33,*) x1, (IMP,*) x31 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op37_* set); IMP:x53 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ZERO self 9a far-calls (no fold sites); st5 x22 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w4): TASM /ml /t; SEG37C group in both EXE RSPs target-offset order (this chain slots after the SEG36C chain; the PB3 pad shrinks to SEG29C..SEG35C); WORD SEGDEF at the 0x0be8 start; mints 11 (the EXT43 @Op37_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w4, org run 20261024-0705, lane ExeW4. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR

        PUBLIC  @Op37_0cea$qnv
        PUBLIC  @Op37_0d03$qnv
        PUBLIC  @Op37_0d25$qnv
        PUBLIC  @Op37_0d60$qnv
        PUBLIC  @Op37_0d82$qnv
        PUBLIC  @Op37_0da4$qnv
        PUBLIC  @Op37_0ddd$qnv
        PUBLIC  @Op37_0e33$qnv
        PUBLIC  @Op37_0e6c$qnv
        PUBLIC  @Op37_0ee0$qnv
        PUBLIC  @Op37_0fbc$qnv
        PUBLIC  @Op37_0fd1$qnv
        PUBLIC  @Op37_0fe6$qnv
        PUBLIC  @Op37_0ffb$qnv
        PUBLIC  @Op37_1010$qnv
        PUBLIC  @Op37_1027$qnv

SEG37C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG37C

FN0be8:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0be8
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x0bf0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h          ; 0x0bfa
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 049h, 0fdh, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h ; 0x0c00; e8 -> 0x0951 cross-cell
        DB 0fah, 066h, 08bh, 046h, 0fah, 066h, 03bh, 046h, 006h, 074h, 011h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x0c10
        DB 0fah, 00eh, 0e8h, 00eh, 0fch, 083h, 0c4h, 004h, 00eh, 0e8h, 0a3h, 0f6h, 08dh, 066h, 0feh, 01fh ; 0x0c20; e8 -> 0x0833 cross-cell; e8 -> 0x02cf cross-cell
        DB 05dh, 04dh, 0cbh                            ; 0x0c30
FN0c33:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0c33
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0059 9a +st3 -> (1,0x41cb) X2942
        DB 00eh, 0e8h, 0a4h, 0f6h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x0c45; e8 -> 0x02ed cross-cell
        DB 083h, 07eh, 0fah, 000h, 074h, 017h, 0c4h, 05eh, 0fah, 066h, 026h, 0c7h, 007h, 000h, 000h, 000h ; 0x0c50
        DB 000h, 0c4h, 05eh, 0fah, 066h, 026h, 0c7h, 047h, 004h, 000h, 000h, 000h, 000h, 08bh, 056h, 0fch ; 0x0c60
        DB 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0c70
FN0c7a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x0c7a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h    ; 0x0c80
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00a0 9a +st3 -> (1,0x41cb) X2942
        DB 00eh, 0e8h, 05dh, 0f6h                      ; 0x0c8c; e8 -> 0x02ed cross-cell
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 040h, 06ah, 000h, 08ah ; 0x0c90
        DB 046h, 00ah, 050h, 066h, 0ffh, 076h, 006h, 00eh, 0e8h, 0dbh, 0f7h, 083h, 0c4h, 008h, 089h, 056h ; 0x0ca0; e8 -> 0x0486 cross-cell
        DB 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 075h, 00bh, 033h, 0d2h, 033h, 0c0h, 08dh ; 0x0cb0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 0fah, 066h, 08bh, 046h, 0f6h, 066h, 026h, 089h ; 0x0cc0
        DB 007h, 0c4h, 05eh, 0fah, 066h, 08bh, 046h, 006h, 066h, 026h, 089h, 047h, 004h, 08bh, 056h, 0fch ; 0x0cd0
        DB 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0ce0
FN0cea:
@Op37_0cea$qnv:                          ; = FN0CEA (the SEG37C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x0cea
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0cf0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x010f 9a +st3 -> (1,0x41cb) X2942
        DB 00eh, 0e8h, 034h, 0ffh, 01fh                ; 0x0cfb; e8 -> 0x0c33 intra-cell
        DB 05dh, 04dh, 0cbh                            ; 0x0d00
FN0d03:
@Op37_0d03$qnv:                          ; = FN0D03 (the SEG37C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0d03
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0128 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h, 066h, 0ffh, 076h, 006h, 00eh, 0e8h, 05ch, 0ffh, 083h, 0c4h ; 0x0d14; e8 -> 0x0c7a intra-cell
        DB 006h, 01fh, 05dh, 04dh, 0cbh                ; 0x0d20
FN0d25:
@Op37_0d25$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0d25
        DB 0c0h                                        ; 0x0d30
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x014a 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 001h, 066h, 0ffh, 076h, 006h, 00eh, 0e8h, 03ah, 0ffh ; 0x0d36; e8 -> 0x0c7a intra-cell
        DB 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh    ; 0x0d40
FN0d47:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0d47
        DB 0d8h, 033h, 0c0h                            ; 0x0d50
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x016c 9a +st3 -> (1,0x41cb) X2942
        DB 00eh, 0e8h, 0d7h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0d58; e8 -> 0x0c33 intra-cell
FN0d60:
@Op37_0d60$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0d60
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0185 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h, 066h, 0ffh, 076h, 006h, 00eh, 0e8h, 0ffh, 0feh, 083h, 0c4h, 006h, 01fh, 05dh ; 0x0d71; e8 -> 0x0c7a intra-cell
        DB 04dh, 0cbh                                  ; 0x0d80
FN0d82:
@Op37_0d82$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0d82
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01a7 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 001h, 066h, 0ffh, 076h, 006h, 00eh, 0e8h, 0ddh, 0feh, 083h, 0c4h, 006h ; 0x0d93; e8 -> 0x0c7a intra-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0da0
FN0da4:
@Op37_0da4$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x0da4
        DB 000h                                        ; 0x0db0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01ca 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 0ffh, 076h, 006h, 00eh, 0e8h, 045h, 0ffh, 083h, 0c4h ; 0x0db6; e8 -> 0x0d03 intra-cell
        DB 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 00ah, 0a1h, 0f8h, 033h, 026h, 089h, 007h ; 0x0dc0
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0dd0
FN0ddd:
@Op37_0ddd$qnv:                          ; = FN0DDD (the SEG37C wiring public)
        DB 08ch, 0d0h, 090h                            ; 0x0ddd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0de0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0202 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h                                  ; 0x0dee
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 017h, 0f9h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 030h, 0c4h ; 0x0df0; e8 -> 0x070f cross-cell
        DB 05eh, 006h, 066h, 026h, 083h, 03fh, 0ffh, 074h, 01bh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 03fh ; 0x0e00
        DB 000h, 074h, 011h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 00eh, 0e8h, 012h ; 0x0e10; e8 -> 0x0833 cross-cell
        DB 0fah, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 007h, 0ffh, 0ffh, 0ffh, 0ffh, 01fh ; 0x0e20
        DB 05dh, 04dh, 0cbh                            ; 0x0e30
FN0e33:
@Op37_0e33$qnv:                          ; = FN0E33 (the SEG37C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0e33
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0258 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 004h, 0f9h, 083h, 0c4h ; 0x0e44; e8 -> 0x0752 cross-cell
        DB 004h, 00ah, 0c0h, 074h, 00fh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 006h, 026h, 08bh, 047h, 004h ; 0x0e50
        DB 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x0e60
FN0e6c:
@Op37_0e6c$qnv:                          ; = FN0E6C (the SEG37C wiring public)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x0e6c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0e70
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0292 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 08bh                                  ; 0x0e7e
        DB 046h, 006h, 066h, 0a3h, 0feh, 033h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c2h, 0f8h ; 0x0e80; e8 -> 0x0752 cross-cell
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 039h, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x0e90
        DB 077h, 002h, 026h, 0ffh, 037h, 00eh, 0e8h, 0a8h, 0fah, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h ; 0x0ea0; e8 -> 0x0951 cross-cell
        DB 046h, 0fah, 083h, 03eh, 0f8h, 033h, 000h, 075h, 017h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0fah ; 0x0eb0
        DB 066h, 026h, 089h, 007h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 004h ; 0x0ec0
        DB 066h, 0c7h, 006h, 0feh, 033h, 000h, 000h, 000h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0ed0
FN0ee0:
@Op37_0ee0$qnv:                          ; = FN0EE0 (the SEG37C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0ee0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0305 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 08bh, 046h, 006h, 066h, 0a3h, 0feh, 033h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x0ef1
        DB 0e8h, 00ch, 0f8h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 059h, 0c4h, 05eh, 006h, 066h, 026h, 083h ; 0x0f00; e8 -> 0x070f cross-cell
        DB 03fh, 0ffh, 074h, 01bh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 03fh, 000h, 074h, 011h, 0c4h, 05eh ; 0x0f10
        DB 006h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 00eh, 0e8h, 007h, 0f9h, 083h, 0c4h, 004h, 06ah ; 0x0f20; e8 -> 0x0833 cross-cell
        DB 000h, 06ah, 000h, 066h, 0ffh, 076h, 00ah, 00eh, 0e8h, 04bh, 0f5h, 083h, 0c4h, 008h, 0c4h, 05eh ; 0x0f30; e8 -> 0x0486 cross-cell
        DB 006h, 026h, 089h, 057h, 002h, 026h, 089h, 007h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 03fh, 000h ; 0x0f40
        DB 074h, 006h, 066h, 08bh, 046h, 00ah, 0ebh, 003h, 066h, 033h, 0c0h, 0c4h, 05eh, 006h, 066h, 026h ; 0x0f50
        DB 089h, 047h, 004h, 066h, 0c7h, 006h, 0feh, 033h, 000h, 000h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x0f60
FN0f70:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0f70
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0396 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 00fh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x0f82
        DB 0e8h, 0d2h, 0f3h, 083h, 0c4h, 004h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h, 0fch, 089h ; 0x0f90; e8 -> 0x0365 cross-cell
        DB 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 063h, 0f7h, 083h, 0c4h, 004h, 08bh ; 0x0fa0; e8 -> 0x070f cross-cell
        DB 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0fb0
FN0fbc:
@Op37_0fbc$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x0fbc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0fc0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03e1 9a +st3 -> (1,0x41cb) X2942
        DB 01fh, 05dh, 04dh                            ; 0x0fcd
        DB 0cbh                                        ; 0x0fd0
FN0fd1:
@Op37_0fd1$qnv:                          ; = FN0FD1 (the SEG37C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0fd1
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03f6 9a +st3 -> (1,0x41cb) X2942
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0fe2
FN0fe6:
@Op37_0fe6$qnv:                          ; = FN0FE6 (the SEG37C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0fe6
        DB 033h, 0c0h                                  ; 0x0ff0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x040b 9a +st3 -> (1,0x41cb) X2942
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0ff7
FN0ffb:
@Op37_0ffb$qnv:                          ; = FN0FFB (the SEG37C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x0ffb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1000
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0420 9a +st3 -> (1,0x41cb) X2942
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x100c
FN1010:
@Op37_1010$qnv:                          ; = FN1010 (the SEG37C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1010
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0435 9a +st3 -> (1,0x41cb) X2942
        DB 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh          ; 0x1021
FN1027:
@Op37_1027$qnv:                          ; = FN1027 (the SEG37C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1027
        DB 0d8h, 033h, 0c0h                            ; 0x1030
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x044c 9a +st3 -> (1,0x41cb) X2942
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1038

SEG37C  ENDS
        END
