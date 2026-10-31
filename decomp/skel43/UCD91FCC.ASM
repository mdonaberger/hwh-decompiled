; UCD91FCC.ASM - UNLOCK.EXE ord-37 cell [0x1cd9,0x1fcc) (755 B of 8140; seg 37 gid 0x1120, census band).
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
; zone md5 285b236b1dff9add2275c9446cce25bc fixups 9 span 755 B
; DEBT CLASSES: st3 -> (1,*) CRT x102, (20,*) x1, (21,*) x1, (22,*) x2, (25,*) x2, (33,*) x1, (IMP,*) x31 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op37_* set); IMP:x53 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ZERO self 9a far-calls (no fold sites); st5 x22 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w4): TASM /ml /t; SEG37C group in both EXE RSPs target-offset order (this chain slots after the SEG36C chain; the PB3 pad shrinks to SEG29C..SEG35C); BYTE SEGDEF at the 0x1cd9 start; mints 0 (the EXT43 @Op37_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w4, org run 20261024-0705, lane ExeW4. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   CREATEPALETTE:FAR

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @OpIMP_0001$qnv:FAR

        PUBLIC  @Op37_1f11$qnv
        PUBLIC  @Op37_1f68$qnv

SEG37C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG37C

FN1cd9:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1cd9
        DB 01eh, 08eh, 0d8h, 0b8h, 012h, 000h          ; 0x1ce0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 0c4h, 05eh, 006h                ; 0x1ceb
        DB 026h, 0c4h, 01fh, 026h, 08bh, 047h, 006h, 040h, 08bh, 0f0h, 068h, 000h, 001h, 00eh, 0e8h, 023h ; 0x1cf0; e8 -> 0x1a24 cross-cell
        DB 0fdh, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 00fh ; 0x1d00
        DB 084h, 095h, 001h, 080h, 07eh, 00ah, 000h, 00fh, 084h, 093h, 000h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x1d10
        DB 0fah, 00eh, 0e8h, 089h, 0feh, 083h, 0c4h, 004h, 089h, 046h, 0ech, 08bh, 046h, 0ech, 099h, 02bh ; 0x1d20; e8 -> 0x1bae cross-cell
        DB 0c2h, 0d1h, 0f8h, 08bh, 0f8h, 081h, 0feh, 000h, 001h, 07eh, 003h, 0beh, 000h, 001h, 0c7h, 046h ; 0x1d30
        DB 0f8h, 000h, 000h, 0ebh, 061h, 08dh, 046h, 0eeh, 016h, 050h, 0c4h, 05eh, 006h, 026h, 08bh, 007h ; 0x1d40
        DB 08bh, 056h, 0f8h, 0c1h, 0e2h, 003h, 003h, 0c2h, 005h, 00ah, 000h, 026h, 0ffh, 077h, 002h, 050h ; 0x1d50
        DB 0b9h, 006h, 000h                            ; 0x1d60
        CALL    FAR PTR @Op1_480f$qnv             ; 0x008b 9a +st3 -> (1,0x480f) X2942
        DB 016h, 08dh, 046h, 0f4h, 050h, 039h, 07eh, 0f8h ; 0x1d68
        DB 07ch, 00ah, 0b8h, 000h, 001h, 02bh, 0c7h, 03bh, 046h, 0f8h, 07fh, 004h, 0b0h, 000h, 0ebh, 002h ; 0x1d70
        DB 0b0h, 004h, 050h, 016h, 08dh, 046h, 0eeh, 050h, 00eh, 0e8h, 011h, 0fdh, 083h, 0c4h, 00ah, 08bh ; 0x1d80; e8 -> 0x1a9d cross-cell
        DB 046h, 0f8h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 0fah, 003h, 0d8h, 066h, 08bh, 046h, 0f4h, 066h, 026h ; 0x1d90
        DB 089h, 047h, 004h, 0ffh, 046h, 0f8h, 039h, 076h, 0f8h, 07ch, 09ah, 0e9h, 0d8h, 000h, 0ffh, 076h ; 0x1da0
        DB 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0f6h, 0fdh, 083h, 0c4h, 004h, 089h, 046h, 0ech, 08bh, 046h ; 0x1db0; e8 -> 0x1bae cross-cell
        DB 0ech, 099h, 02bh, 0c2h, 0d1h, 0f8h, 08bh, 0f8h, 0c7h, 046h, 0f8h, 000h, 000h, 0ebh, 013h, 08bh ; 0x1dc0
        DB 046h, 0f8h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 0fah, 003h, 0d8h, 026h, 0c6h, 047h, 007h, 000h, 0ffh ; 0x1dd0
        DB 046h, 0f8h, 039h, 07eh, 0f8h, 07ch, 0e8h, 0b8h, 000h, 001h, 02bh, 0c7h, 03bh, 0c6h, 07dh, 007h ; 0x1de0; e8 -> 0x1ea1 intra-cell
        DB 0b8h, 000h, 001h, 02bh, 0c7h, 08bh, 0f0h, 0ebh, 04dh, 08dh, 046h, 0eeh, 016h, 050h, 0c4h, 05eh ; 0x1df0
        DB 006h, 026h, 08bh, 007h, 08bh, 056h, 0f8h, 0c1h, 0e2h, 003h, 003h, 0c2h, 005h, 00ah, 000h, 026h ; 0x1e00
        DB 0ffh, 077h, 002h, 050h, 0b9h, 006h, 000h    ; 0x1e10
        CALL    FAR PTR @Op1_480f$qnv             ; 0x013f 9a +st3 -> (1,0x480f) X2942
        DB 016h, 08dh, 046h, 0f4h                      ; 0x1e1c
        DB 050h, 06ah, 004h, 016h, 08dh, 046h, 0eeh, 050h, 00eh, 0e8h, 071h, 0fch, 083h, 0c4h, 00ah, 08bh ; 0x1e20; e8 -> 0x1a9d cross-cell
        DB 046h, 0f8h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 0fah, 003h, 0d8h, 066h, 08bh, 046h, 0f4h, 066h, 026h ; 0x1e30
        DB 089h, 047h, 004h, 0ffh, 046h, 0f8h, 039h, 076h, 0f8h, 07ch, 0aeh, 0ebh, 013h, 08bh, 046h, 0f8h ; 0x1e40
        DB 0c1h, 0e0h, 002h, 0c4h, 05eh, 0fah, 003h, 0d8h, 026h, 0c6h, 047h, 007h, 004h, 0ffh, 046h, 0f8h ; 0x1e50
        DB 0b8h, 000h, 001h, 02bh, 0c7h, 03bh, 046h, 0f8h, 07fh, 0e3h, 0ebh, 013h, 08bh, 046h, 0f8h, 0c1h ; 0x1e60
        DB 0e0h, 002h, 0c4h, 05eh, 0fah, 003h, 0d8h, 026h, 0c6h, 047h, 007h, 000h, 0ffh, 046h, 0f8h, 081h ; 0x1e70
        DB 07eh, 0f8h, 000h, 001h, 07ch, 0e6h, 066h, 083h, 07eh, 00ch, 000h, 074h, 01bh, 0c7h, 046h, 0f8h ; 0x1e80
        DB 000h, 000h, 0ebh, 00fh, 0c4h, 05eh, 00ch, 003h, 05eh, 0f8h, 08ah, 046h, 0f8h, 026h, 088h, 007h ; 0x1e90
        DB 0ffh, 046h, 0f8h, 039h, 076h, 0f8h, 07ch, 0ech, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05fh, 05eh ; 0x1ea0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x1eb0
FN1eb7:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1eb7
        DB 0d8h, 0b8h, 006h, 000h                      ; 0x1ec0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01ec 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh    ; 0x1ec9
        DB 0e8h, 028h, 0fdh, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah ; 0x1ed0; e8 -> 0x1bfb cross-cell
        DB 000h, 074h, 025h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x1ee0
        CALL    FAR PTR CREATEPALETTE             ; 0x0211 9a +st3 -> GDI.360 CREATEPALETTE
        DB 089h, 046h                                  ; 0x1eee
        DB 0f8h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 07fh, 0fbh, 083h, 0c4h, 004h, 08bh, 046h ; 0x1ef0; e8 -> 0x1a7a cross-cell
        DB 0f8h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1f00
        DB 0cbh                                        ; 0x1f10
FN1f11:
@Op37_1f11$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x1f11
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0246 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 023h, 0fdh, 083h, 0c4h, 002h, 089h, 056h, 0fch ; 0x1f23; e8 -> 0x1c4d cross-cell
        DB 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 025h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x1f30
        CALL    FAR PTR CREATEPALETTE             ; 0x0268 9a +st3 -> GDI.360 CREATEPALETTE
        DB 089h, 046h, 0f8h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h ; 0x1f45; e8 -> 0x1a7a cross-cell
        DB 028h, 0fbh, 083h, 0c4h, 004h, 08bh, 046h, 0f8h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h ; 0x1f50
        DB 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1f60
FN1f68:
@Op37_1f68$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1f68
        DB 08eh, 0d8h, 0b8h, 006h, 000h                ; 0x1f70
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x029d 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch          ; 0x1f7a
        DB 08ah, 046h, 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 04bh, 0fdh, 083h, 0c4h ; 0x1f80; e8 -> 0x1cd9 intra-cell
        DB 00ah, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 025h, 0ffh, 076h ; 0x1f90
        DB 0fch, 0ffh, 076h, 0fah                      ; 0x1fa0
        CALL    FAR PTR CREATEPALETTE             ; 0x02cc 9a +st3 -> GDI.360 CREATEPALETTE
        DB 089h, 046h, 0f8h, 0ffh, 076h, 0fch, 0ffh    ; 0x1fa9
        DB 076h, 0fah, 00eh, 0e8h, 0c4h, 0fah, 083h, 0c4h, 004h, 08bh, 046h, 0f8h, 08dh, 066h, 0feh, 01fh ; 0x1fb0; e8 -> 0x1a7a cross-cell
        DB 05dh, 04dh, 0cbh, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1fc0

SEG37C  ENDS
        END
