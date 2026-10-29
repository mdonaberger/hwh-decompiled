; UED511C8.ASM - UNLOCK.EXE ord-36 cell [0x0ed5,0x11c8) (755 B of 4552; seg 36 gid 0x1118, census band).
; NEAR TWIN (re-measured this round, the exe_twin.py law): equal len 4,552; fixup tables IDENTICAL (81/81); data differs at 180 B in 64 clusters of the per-binary DGROUP-immediate class (
;         [0x005f,0x0061) [0x0232,0x0234) [0x0532,0x0534) [0x0570,0x0572)
;         [0x057b,0x057d) [0x0586,0x0588) [0x0591,0x0593) [0x059c,0x059e)
;         [0x05a7,0x05a9) [0x05b2,0x05b4) [0x05bd,0x05bf) [0x05c8,0x05ca)
;         [0x05d3,0x05d5) [0x05de,0x05e0) [0x05e9,0x05eb) [0x05f4,0x05f6)
;         [0x05ff,0x0601) [0x060a,0x060c) [0x0615,0x0617) [0x0620,0x0622)
;         [0x062b,0x062d) [0x0636,0x0638) [0x0641,0x0643) [0x064c,0x064e)
;         [0x0657,0x0659) [0x0662,0x0664) [0x066d,0x066f) [0x0678,0x067a)
;         [0x0682,0x0684) [0x068c,0x068e) [0x0696,0x0698) [0x06a0,0x06a2)
;         [0x06aa,0x06ac) [0x06b4,0x06b6) [0x06be,0x06c0) [0x06c8,0x06ca)
;         [0x06d2,0x06d4) [0x06dc,0x06de) [0x06e6,0x06e8) [0x06f0,0x06f2)
;         [0x0700,0x0702) [0x0828,0x082a) [0x087a,0x087c) [0x0887,0x0889)
;         [0x0893,0x08a5) [0x08c1,0x08e9) [0x0911,0x0917) [0x095f,0x0961)
;         [0x0975,0x0977) [0x09aa,0x09ac) [0x0a12,0x0a14) [0x0a3e,0x0a40)
;         [0x0a87,0x0a8d) [0x0a9a,0x0a9c) [0x0aa7,0x0aa9) [0x0ab3,0x0ac5)
;         [0x0ae1,0x0af6) [0x0b00,0x0b11) [0x0b26,0x0b28) [0x0b65,0x0b67)
;         [0x0b9c,0x0ba2) [0x0bb4,0x0bb6) [0x0bcc,0x0bce) [0x0bf6,0x0bfc)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 34 fns (1E-class) 3,732 B + 7 runs 820 B = 4,552 checksum-true (both binaries, identical span tables); 81 fixups by-tgt 1:49 11:1 21:4 22:1 25:8 IMP:18; by-stype st3 81; 81 far-call sites.; 18 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 7c3231cc6d1df11382b3f8838a48c18c fixups 8 span 755 B
; DEBT CLASSES: st3 -> (1,*) CRT x49, (11,*) x1, (21,*) x4, (22,*) x1, (25,*) x8, (IMP,*) x18 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op36_* set); IMP:x18 -> @OpIMP umbrellas (IMPORT#0/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w4): TASM /ml /t; SEG36C group in both EXE RSPs target-offset order (this chain slots after the shrunk PB3 pad (SEG29C..SEG35C), before SEG37C); BYTE SEGDEF at the 0x0ed5 start; mints 2 (the EXT43 @Op36_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w4, org run 20261024-0705, lane ExeW4. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR

        PUBLIC  @Op36_0ed5$qnv
        PUBLIC  @Op36_0f10$qnv
        PUBLIC  @Op36_0f5b$qnv
        PUBLIC  @Op36_0ff7$qnv
        PUBLIC  @Op36_10f5$qnv

SEG36C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG36C

FN0ed5:
@Op36_0ed5$qnv:                          ; = FN0ED5 (the SEG36C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0ed5
        DB 0c0h                                        ; 0x0ee0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000d 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 006h ; 0x0ee6
        DB 026h, 03bh, 047h, 002h, 07eh, 00fh, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h ; 0x0ef0
        DB 026h, 03bh, 007h, 07fh, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x0f00
FN0f10:
@Op36_0f10$qnv:                          ; = FN0F10 (the SEG36C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0f10
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0048 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 002h, 03bh, 046h, 008h, 07fh, 028h, 0c4h, 05eh, 00ah ; 0x0f21
        DB 026h, 08bh, 047h, 006h, 03bh, 046h, 008h, 07ch, 01ch, 0c4h, 05eh, 00ah, 026h, 08bh, 007h, 03bh ; 0x0f30
        DB 046h, 006h, 07fh, 011h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 004h, 03bh, 046h, 006h, 07ch, 005h ; 0x0f40
        DB 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x0f50
FN0f5b:
@Op36_0f5b$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x0f5b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0f60
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0093 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 026h                      ; 0x0f6c
        DB 08bh, 047h, 002h, 03bh, 046h, 00ch, 07eh, 00ah, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 002h, 089h ; 0x0f70
        DB 046h, 00ch, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 006h, 03bh, 046h, 00ch, 07fh, 00bh, 0c4h, 05eh ; 0x0f80
        DB 006h, 026h, 08bh, 047h, 006h, 048h, 089h, 046h, 00ch, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 03bh ; 0x0f90
        DB 046h, 00ah, 07eh, 009h, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 089h, 046h, 00ah, 0c4h, 05eh, 006h ; 0x0fa0
        DB 026h, 08bh, 047h, 004h, 03bh, 046h, 00ah, 07fh, 00bh, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h ; 0x0fb0
        DB 048h, 089h, 046h, 00ah, 08bh, 046h, 00ch, 099h, 00bh, 056h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x0fc0
FN0fcf:
        DB 08ch                                        ; 0x0fcf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0fd0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0107 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 00ah, 08bh, 046h, 008h, 026h, 001h, 047h, 002h, 0c4h, 05eh, 00ah, 08bh, 046h, 006h ; 0x0fe0
        DB 026h, 001h, 007h, 01fh, 05dh, 04dh, 0cbh    ; 0x0ff0
FN0ff7:
@Op36_0ff7$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0ff7
        DB 0d8h, 033h, 0c0h                            ; 0x1000
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x012f 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 00ah, 08bh, 046h, 008h, 026h, 029h ; 0x1008
        DB 047h, 002h, 0c4h, 05eh, 00ah, 08bh, 046h, 006h, 026h, 029h, 007h, 01fh, 05dh, 04dh, 0cbh ; 0x1010
FN101f:
        DB 08ch                                        ; 0x101f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1020
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0158 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 04eh, 008h, 08bh, 076h, 00ch, 066h, 00fh, 0bfh, 046h, 006h, 066h, 089h, 046h ; 0x1031
        DB 0fah, 066h, 00fh, 0bfh, 0c1h, 066h, 029h, 046h, 0fah, 08bh, 0c6h, 02bh, 046h, 00eh, 066h, 098h ; 0x1040
        DB 066h, 00fh, 0afh, 046h, 0fah, 066h, 089h, 046h, 0fah, 08bh, 0c1h, 02bh, 046h, 00ah, 066h, 00fh ; 0x1050
        DB 0bfh, 0d8h, 066h, 08bh, 046h, 0fah, 066h, 099h, 066h, 0f7h, 0fbh, 066h, 089h, 046h, 0fah, 066h ; 0x1060
        DB 00fh, 0bfh, 0c6h, 066h, 001h, 046h, 0fah, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x1070
        DB 04dh, 0cbh                                  ; 0x1080
FN1082:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1082
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01ba 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 006h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h ; 0x1093
        DB 002h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 006h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 002h, 0c4h ; 0x10a0
        DB 05eh, 006h, 026h, 0ffh, 077h, 002h, 00eh, 0e8h, 065h, 0ffh, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h ; 0x10b0; e8 -> 0x101f intra-cell
        DB 026h, 089h, 047h, 002h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 004h, 0c4h, 05eh, 00eh, 026h, 0ffh ; 0x10c0
        DB 037h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 004h, 0c4h, 05eh, 00ah, 026h, 0ffh, 037h, 0c4h, 05eh ; 0x10d0
        DB 006h, 026h, 0ffh, 037h, 00eh, 0e8h, 037h, 0ffh, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 089h ; 0x10e0; e8 -> 0x101f intra-cell
        DB 007h, 01fh, 05dh, 04dh, 0cbh                ; 0x10f0
FN10f5:
@Op36_10f5$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x10f5
        DB 0c0h                                        ; 0x1100
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x022d 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 006h, 0c4h, 05eh, 00eh ; 0x1106
        DB 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 006h, 0c4h, 05eh, 00ah, 026h, 0ffh ; 0x1110
        DB 077h, 002h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h, 00eh, 0e8h, 0f2h, 0feh, 083h, 0c4h, 00ah ; 0x1120; e8 -> 0x101f intra-cell
        DB 0c4h, 05eh, 006h, 026h, 089h, 047h, 002h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 006h, 0c4h, 05eh ; 0x1130
        DB 00eh, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 006h, 0c4h, 05eh, 00ah, 026h ; 0x1140
        DB 0ffh, 077h, 002h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h, 00eh, 0e8h, 0c1h, 0feh, 083h, 0c4h ; 0x1150; e8 -> 0x101f intra-cell
        DB 00ah, 0c4h, 05eh, 006h, 026h, 089h, 047h, 006h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 004h, 0c4h ; 0x1160
        DB 05eh, 00eh, 026h, 0ffh, 037h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 004h, 0c4h, 05eh, 00ah, 026h ; 0x1170
        DB 0ffh, 037h, 0c4h, 05eh, 006h, 026h, 0ffh, 037h, 00eh, 0e8h, 093h, 0feh, 083h, 0c4h, 00ah, 0c4h ; 0x1180; e8 -> 0x101f intra-cell
        DB 05eh, 006h, 026h, 089h, 007h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 004h, 0c4h, 05eh, 00eh, 026h ; 0x1190
        DB 0ffh, 037h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 004h, 0c4h, 05eh, 00ah, 026h, 0ffh, 037h, 0c4h ; 0x11a0
        DB 05eh, 006h, 026h, 0ffh, 077h, 004h, 00eh, 0e8h, 065h, 0feh, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h ; 0x11b0; e8 -> 0x101f intra-cell
        DB 026h, 089h, 047h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x11c0

SEG36C  ENDS
        END
