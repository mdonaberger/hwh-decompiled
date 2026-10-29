; U9AE1CD9.ASM - UNLOCK.EXE ord-37 cell [0x19ae,0x1cd9) (811 B of 8140; seg 37 gid 0x1120, census band).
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
; zone md5 c14fa7eba841b16db034326ecc886278 fixups 17 span 811 B
; DEBT CLASSES: st3 -> (1,*) CRT x102, (20,*) x1, (21,*) x1, (22,*) x2, (25,*) x2, (33,*) x1, (IMP,*) x31 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op37_* set); IMP:x53 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ZERO self 9a far-calls (no fold sites); st5 x22 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w4): TASM /ml /t; SEG37C group in both EXE RSPs target-offset order (this chain slots after the SEG36C chain; the PB3 pad shrinks to SEG29C..SEG35C); WORD SEGDEF at the 0x19ae start; mints 0 (the EXT43 @Op37_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w4, org run 20261024-0705, lane ExeW4. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   GETDC:FAR
        EXTRN   GETSYSTEMPALETTEENTRIES:FAR
        EXTRN   RELEASEDC:FAR
        EXTRN   __AHSHIFT:FAR

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op20_04e1$qnv:FAR
        EXTRN   @Op22_054e$qnv:FAR
        EXTRN   @OpIMP_0001$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op37_19ae$qnv
        PUBLIC  @Op37_1a7a$qnv
        PUBLIC  @Op37_1c90$qnv

SEG37C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG37C

FN19ae:
@Op37_19ae$qnv:
        DB 08ch, 0d0h                                  ; 0x19ae
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x19b0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 07eh, 010h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah ; 0x19c0
        CALL    FAR PTR @Op20_04e1$qnv                 ; 0x19cd 9a +st3 -> (20,0x04e1) EMITTED
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 033h, 0f6h, 0ebh, 039h, 066h, 08bh, 046h, 0fah ; 0x19d2
        DB 066h, 089h, 046h, 00ah, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 057h, 016h, 08dh, 046h, 00ah, 050h ; 0x19e0
        DB 016h, 08dh, 046h, 006h, 050h, 00eh, 0e8h, 0aeh, 0fdh, 083h, 0c4h, 00eh, 066h, 00fh, 0bfh, 0c7h ; 0x19f0; e8 -> 0x17a7 cross-cell
        DB 066h, 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh, 001h, 046h, 0fah, 013h, 0dah, 0b9h  ; 0x1a00
        DB      0ffh, 0ffh                     ; 0x005f +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h                                   ; 0x1a0f
        DB 0e3h, 001h, 05eh, 0fch, 046h, 03bh, 076h, 00eh, 07ch, 0c2h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x1a10
        DB 05dh, 04dh, 0cbh, 000h                      ; 0x1a20
FN1a24:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x1a24
        DB 000h                                        ; 0x1a30
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0084 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 006h, 066h, 00fh, 0bfh, 0c6h, 066h, 0c1h ; 0x1a36
        DB 0e0h, 002h, 066h, 083h, 0c0h, 008h, 066h, 050h ; 0x1a40
        CALL    FAR PTR @Op22_054e$qnv                 ; 0x1a48 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x1a4d
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 00fh, 0c4h, 05eh, 0fah ; 0x1a50
        DB 026h, 0c7h, 007h, 000h, 003h, 0c4h, 05eh, 0fah, 026h, 089h, 077h, 002h, 08bh, 056h, 0fch, 08bh ; 0x1a60
        DB 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1a70
FN1a7a:
@Op37_1a7a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x1a7a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1a80
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00d9 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 008h, 0ffh, 076h                ; 0x1a8b
        DB 006h, 090h, 00eh, 0e8h, 09dh, 0edh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x1a90; e8 -> 0x0833 cross-cell
FN1a9d:
        DB 08ch, 0d0h, 090h                            ; 0x1a9d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1aa0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00fc 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh                                  ; 0x1aae
        DB 006h, 026h, 08bh, 007h, 0c1h, 0e8h, 008h, 0c4h, 05eh, 00ch, 026h, 088h, 007h, 0c4h, 05eh, 006h ; 0x1ab0; e8 -> 0x-2140 cross-cell
        DB 026h, 08bh, 047h, 002h, 0c1h, 0e8h, 008h, 0c4h, 05eh, 00ch, 026h, 088h, 047h, 001h, 0c4h, 05eh ; 0x1ac0; e8 -> 0x-2130 cross-cell
        DB 006h, 026h, 08bh, 047h, 004h, 0c1h, 0e8h, 008h, 0c4h, 05eh, 00ch, 026h, 088h, 047h, 002h, 0c4h ; 0x1ad0; e8 -> 0x-211f cross-cell
        DB 05eh, 00ch, 08ah, 046h, 00ah, 026h, 088h, 047h, 003h, 01fh, 05dh, 04dh, 0cbh ; 0x1ae0
FN1aed:
        DB 08ch, 0d0h, 090h                            ; 0x1aed
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h ; 0x1af0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x014d 9a +st3 -> (1,0x41cb) X2942
        DB 056h                                        ; 0x1aff
        DB 057h, 0c4h, 05eh, 006h, 026h, 08bh, 07fh, 002h, 033h, 0f6h, 0ebh, 049h, 08dh, 046h, 0f4h, 016h ; 0x1b00
        DB 050h, 0c4h, 05eh, 00ah, 026h, 08bh, 007h, 08bh, 0d6h, 0c1h, 0e2h, 003h, 003h, 0c2h, 005h, 00ah ; 0x1b10
        DB 000h, 026h, 0ffh, 077h, 002h, 050h, 0b9h, 006h, 000h ; 0x1b20
        CALL    FAR PTR @Op1_480f$qnv             ; 0x017c 9a +st3 -> (1,0x480f) X2942
        DB 016h, 08dh                                  ; 0x1b2e
        DB 046h, 0fah, 050h, 06ah, 000h, 016h, 08dh, 046h, 0f4h, 050h, 00eh, 0e8h, 05fh, 0ffh, 083h, 0c4h ; 0x1b30; e8 -> 0x1a9d intra-cell
        DB 00ah, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 066h, 08bh, 046h, 0fah, 066h ; 0x1b40
        DB 026h, 089h, 047h, 004h, 046h, 03bh, 0f7h, 07ch, 0b3h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x1b50
        DB 04dh, 0cbh                                  ; 0x1b60
FN1b62:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1b62
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01c2 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 026h, 08bh, 04fh, 002h, 0c6h, 046h, 0fah, 000h, 0c6h ; 0x1b74
        DB 046h, 0fbh, 000h, 0c6h, 046h, 0fch, 000h, 0c6h, 046h, 0fdh, 004h, 033h, 0d2h, 0ebh, 014h, 08bh ; 0x1b80
        DB 0c2h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h ; 0x1b90
        DB 047h, 004h, 042h, 03bh, 0d1h, 07ch, 0e8h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1ba0; e8 -> 0x8236 cross-cell
FN1bae:
        DB 08ch, 0d0h                                  ; 0x1bae
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x1bb0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x020e 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 06ah, 000h                            ; 0x1bc0
        CALL    FAR PTR GETDC                     ; 0x0216 9a +st3 -> USER.66 GETDC
        DB 08bh, 0f0h, 0c7h, 046h, 0fch, 002h, 000h, 056h ; 0x1bc8
        DB 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh ; 0x1bd0
        DB 076h, 008h, 050h                            ; 0x1be0
        CALL    FAR PTR GETSYSTEMPALETTEENTRIES   ; 0x0236 9a +st3 -> GDI.375 GETSYSTEMPALETTEENTRIES
        DB 06ah, 000h, 056h                            ; 0x1be8
        CALL    FAR PTR RELEASEDC                 ; 0x023e 9a +st3 -> USER.68 RELEASEDC
        DB 08bh, 046h, 0fch, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1bf0
FN1bfb:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x1bfb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1c00
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x025b 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h                            ; 0x1c0d
        DB 026h, 0c4h, 01fh, 026h, 08bh, 047h, 006h, 040h, 050h, 00eh, 0e8h, 007h, 0feh, 083h, 0c4h, 002h ; 0x1c10; e8 -> 0x1a24 intra-cell
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 013h, 0ffh, 076h, 008h ; 0x1c20
        DB 0ffh, 076h, 006h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0b0h, 0feh, 083h, 0c4h, 008h ; 0x1c30; e8 -> 0x1aed intra-cell
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1c40
FN1c4d:
        DB 08ch, 0d0h, 090h                            ; 0x1c4d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1c50
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02ad 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh                                        ; 0x1c5f
        DB 076h, 006h, 00eh, 0e8h, 0beh, 0fdh, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x1c60; e8 -> 0x1a24 intra-cell
        DB 083h, 07eh, 0fah, 000h, 074h, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0e2h, 0feh ; 0x1c70; e8 -> 0x1b62 intra-cell
        DB 083h, 0c4h, 004h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1c80
FN1c90:
@Op37_1c90$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1c90
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02f0 9a +st3 -> (1,0x41cb) X2942
        DB 068h, 000h, 001h, 00eh, 0e8h, 07bh, 0fdh, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h ; 0x1ca2; e8 -> 0x1a24 intra-cell
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 013h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh ; 0x1cb0
        DB 0e8h, 0ebh, 0feh, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 007h, 08bh, 056h, 0fch, 08bh ; 0x1cc0; e8 -> 0x1bae intra-cell
        DB 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1cd0

; DEBT rows:
;   0x1a0d st5 -> IMPORT#2:113

SEG37C  ENDS
        END
