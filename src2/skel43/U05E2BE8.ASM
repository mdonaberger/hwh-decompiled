; U05E2BE8.ASM - UNLOCK.EXE ord-37 cell [0x05e2,0x0be8) (1542 B of 8140; seg 37 gid 0x1120, census band).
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
; zone md5 01a024ed270a2a1e2a915c84c6f8b5cd fixups 28 span 1542 B
; DEBT CLASSES: st3 -> (1,*) CRT x102, (20,*) x1, (21,*) x1, (22,*) x2, (25,*) x2, (33,*) x1, (IMP,*) x31 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op37_* set); IMP:x53 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ZERO self 9a far-calls (no fold sites); st5 x22 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w4): TASM /ml /t; SEG37C group in both EXE RSPs target-offset order (this chain slots after the SEG36C chain; the PB3 pad shrinks to SEG29C..SEG35C); WORD SEGDEF at the 0x05e2 start; mints 1 (the EXT43 @Op37_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w4, org run 20261024-0705, lane ExeW4. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   GLOBALALLOC:FAR
        EXTRN   GLOBALFREE:FAR
        EXTRN   GLOBALHANDLE:FAR
        EXTRN   GLOBALLOCK:FAR
        EXTRN   GLOBALREALLOC:FAR
        EXTRN   GLOBALUNLOCK:FAR

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_4598$qnv:FAR
        EXTRN   @Op1_45b4$qnv:FAR
        EXTRN   @Op1_45f7$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR

        PUBLIC  @Op37_05e2$qnv
        PUBLIC  @Op37_0606$qnv
        PUBLIC  @Op37_062a$qnv
        PUBLIC  @Op37_064e$qnv
        PUBLIC  @Op37_0672$qnv
        PUBLIC  @Op37_0833$qnv

SEG37C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG37C

FN05e2:
@Op37_05e2$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x05e2
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000d 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h, 06ah, 000h, 066h, 0ffh, 076h, 006h, 00eh, 0e8h, 087h, 0feh, 083h ; 0x05f3; e8 -> 0x0486 cross-cell
        DB 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh          ; 0x0600
FN0606:
@Op37_0606$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0606
        DB 033h, 0c0h                                  ; 0x0610
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0031 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h, 06ah, 001h, 066h, 0ffh, 076h, 006h, 00eh ; 0x0617
        DB 0e8h, 063h, 0feh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x0620; e8 -> 0x0486 cross-cell
FN062a:
@Op37_062a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x062a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0630
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0055 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h, 06ah, 000h, 066h                ; 0x063b
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 03fh, 0feh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x0640; e8 -> 0x0486 cross-cell
FN064e:
@Op37_064e$qnv:
        DB 08ch, 0d0h                                  ; 0x064e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0650
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0079 9a +st3 -> (1,0x41cb) X2942
        DB 06ah                                        ; 0x065f
        DB 000h, 06ah, 001h, 066h, 0ffh, 076h, 006h, 00eh, 0e8h, 01bh, 0feh, 083h, 0c4h, 008h, 01fh, 05dh ; 0x0660; e8 -> 0x0486 cross-cell
        DB 04dh, 0cbh                                  ; 0x0670
FN0672:
@Op37_0672$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0672
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x009d 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 001h, 06ah, 000h, 066h, 0ffh, 076h, 006h, 00eh, 0e8h, 0f7h, 0fdh, 083h ; 0x0683; e8 -> 0x0486 cross-cell
        DB 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh          ; 0x0690
FN0696:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0696
        DB 033h, 0c0h                                  ; 0x06a0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00c1 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 001h, 06ah, 001h, 066h, 0ffh, 076h, 006h, 00eh ; 0x06a7
        DB 0e8h, 0d3h, 0fdh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x06b0; e8 -> 0x0486 cross-cell
FN06ba:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x06ba
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x06c0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00e5 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h                ; 0x06cb
        DB 074h, 00ch, 00eh, 0e8h, 0deh, 0fbh, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 0ebh, 00bh, 06ah, 091h ; 0x06d0; e8 -> 0x02b4 cross-cell
        DB 00eh, 0e8h, 085h, 0fbh, 083h, 0c4h, 002h, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x06e0; e8 -> 0x0269 cross-cell
FN06ed:
        DB 08ch, 0d0h, 090h                            ; 0x06ed
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x06f0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0118 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h                                  ; 0x06fe
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0b2h, 0ffh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x0700; e8 -> 0x06ba intra-cell
FN070f:
        DB 08ch                                        ; 0x070f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0710
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x013a 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 090h, 0ffh, 083h, 0c4h, 004h, 00ah, 0c0h, 074h ; 0x0720; e8 -> 0x06ba intra-cell
        DB 01bh, 066h, 08bh, 046h, 006h, 066h, 0c1h, 0e8h, 010h, 066h, 08bh, 016h, 002h, 034h, 066h, 0c1h ; 0x0730; e8 -> 0x6d4a cross-cell
        DB 0eah, 010h, 03bh, 0c2h, 075h, 006h, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 01fh, 05dh ; 0x0740
        DB 04dh, 0cbh                                  ; 0x0750
FN0752:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0752
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x017d 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0a2h, 0ffh, 083h, 0c4h, 004h ; 0x0763; e8 -> 0x070f intra-cell
        DB 00ah, 0c0h, 074h, 030h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 03fh, 0ffh, 075h, 00bh, 06ah, 091h ; 0x0770
        DB 00eh, 0e8h, 0e5h, 0fah, 083h, 0c4h, 002h, 0ebh, 01bh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 03fh ; 0x0780; e8 -> 0x0269 cross-cell
        DB 000h, 075h, 00bh, 06ah, 093h, 00eh, 0e8h, 0d0h, 0fah, 083h, 0c4h, 002h, 0ebh, 006h, 0b0h, 001h ; 0x0790; e8 -> 0x0269 cross-cell
        DB 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x07a0
FN07aa:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x07aa
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x07b0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01d5 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 0ffh, 076h, 008h, 0ffh                ; 0x07bb
        DB 076h, 006h, 00eh, 0e8h, 027h, 0ffh, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 05fh, 083h, 06eh, 006h ; 0x07c0; e8 -> 0x06ed intra-cell
        DB 010h, 0c4h, 05eh, 006h, 066h, 026h, 081h, 03fh, 011h, 011h, 011h, 011h, 074h, 02ah, 0c4h, 05eh ; 0x07d0
        DB 006h, 066h, 026h, 081h, 03fh, 022h, 022h, 022h, 022h, 074h, 01dh, 0c4h, 05eh, 006h, 066h, 026h ; 0x07e0
        DB 081h, 03fh, 033h, 033h, 033h, 033h, 074h, 010h, 06ah, 091h, 00eh, 0e8h, 06bh, 0fah, 083h, 0c4h ; 0x07f0; e8 -> 0x0269 cross-cell
        DB 002h, 033h, 0c0h, 05eh, 01fh, 05dh, 04dh, 0cbh, 066h, 08bh, 046h, 006h, 066h, 0c1h, 0e8h, 010h ; 0x0800; e8 -> 0x5821 cross-cell
        DB 050h                                        ; 0x0810
        CALL    FAR PTR GLOBALHANDLE              ; 0x0230 9a +st3 -> KERNEL.21 GLOBALHANDLE
        DB 08bh, 0f0h, 00bh, 0f6h, 074h, 007h, 08bh, 0c6h, 05eh, 01fh ; 0x0816
        DB 05dh, 04dh, 0cbh, 06ah, 091h, 00eh, 0e8h, 040h, 0fah, 083h, 0c4h, 002h, 033h, 0c0h, 05eh, 01fh ; 0x0820; e8 -> 0x0269 cross-cell
        DB 05dh, 04dh, 0cbh                            ; 0x0830
FN0833:
@Op37_0833$qnv:                          ; = FN0833 (the SEG37C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x0833
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x025f 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 09dh, 0feh ; 0x0845; e8 -> 0x06ed intra-cell
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 084h, 0a1h, 000h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h ; 0x0850
        DB 0c2h, 0f0h, 089h, 046h, 0fch, 089h, 056h, 0fah, 0c4h, 05eh, 0fah, 066h, 026h, 081h, 03fh, 011h ; 0x0860
        DB 011h, 011h, 011h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0f9h, 080h ; 0x0870
        DB 07eh, 0f9h, 000h, 075h, 01bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 01bh, 0ffh, 083h ; 0x0880; e8 -> 0x07aa intra-cell
        DB 0c4h, 004h, 08bh, 0f0h, 00bh, 0f6h, 075h, 008h, 066h, 0c7h, 046h, 006h, 000h, 000h, 000h, 000h ; 0x0890
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 053h, 066h, 0ffh, 00eh, 0e8h, 033h, 0c4h, 05eh, 0fah, 066h ; 0x08a0; e8 -> 0x-3320 cross-cell
        DB 0a1h, 0ech, 033h, 066h, 026h, 02bh, 047h, 004h, 066h, 0a3h, 0ech, 033h, 0c4h, 05eh, 0fah, 066h ; 0x08b0
        DB 026h, 0c7h, 007h, 099h, 099h, 099h, 099h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 015h ; 0x08c0; e8 -> 0x00e6 cross-cell
        DB 0f8h, 083h, 0c4h, 004h, 080h, 07eh, 0f9h, 000h, 074h, 014h, 08bh, 046h, 006h, 005h, 0f0h, 0ffh ; 0x08d0
        DB 0ffh, 076h, 008h, 050h                      ; 0x08e0
        CALL    FAR PTR @Op1_45f7$qnv             ; 0x0303 9a +st3 -> (1,0x45f7) X2942
        DB 083h, 0c4h, 004h, 0ebh, 00ch, 056h          ; 0x08e9
        CALL    FAR PTR GLOBALUNLOCK              ; 0x030e 9a +st3 -> KERNEL.19 GLOBALUNLOCK
        DB 056h                                        ; 0x08f4
        CALL    FAR PTR GLOBALFREE                ; 0x0314 9a +st3 -> KERNEL.17 GLOBALFREE
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh          ; 0x08fa
        DB 04dh, 0cbh                                  ; 0x0900
FN0902:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0902
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x032e 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0cfh, 0fdh, 083h, 0c4h ; 0x0914; e8 -> 0x06ed intra-cell
        DB 004h, 00ah, 0c0h, 074h, 021h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 0f0h, 089h, 046h ; 0x0920
        DB 0fch, 089h, 056h, 0fah, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 006h, 026h, 08bh, 047h, 004h, 08dh ; 0x0930
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0940
        DB 0cbh                                        ; 0x0950
FN0951:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; 0x0951
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x037d 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 07eh, 0fdh, 083h ; 0x0963; e8 -> 0x06ed intra-cell
        DB 0c4h, 004h, 00ah, 0c0h, 00fh, 084h, 063h, 002h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h ; 0x0970
        DB 0f0h, 089h, 046h, 0f0h, 089h, 056h, 0eeh, 0c4h, 05eh, 0eeh, 066h, 026h, 081h, 03fh, 011h, 011h ; 0x0980
        DB 011h, 011h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0fdh, 0c4h, 05eh ; 0x0990
        DB 0eeh, 066h, 026h, 081h, 03fh, 033h, 033h, 033h, 033h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x09a0
        DB 033h, 0c0h, 088h, 046h, 0fch, 080h, 07eh, 0fdh, 000h, 075h, 01bh, 0ffh, 076h, 008h, 0ffh, 076h ; 0x09b0
        DB 006h, 00eh, 0e8h, 0e5h, 0fdh, 083h, 0c4h, 004h, 08bh, 0f0h, 00bh, 0f6h, 075h, 008h, 066h, 0c7h ; 0x09c0; e8 -> 0x07aa intra-cell
        DB 046h, 006h, 000h, 000h, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 00fh, 084h, 0fch, 001h, 066h ; 0x09d0
        DB 083h, 046h, 00ah, 010h, 0c4h, 05eh, 0eeh, 066h, 0a1h, 0ech, 033h, 066h, 026h, 02bh, 047h, 004h ; 0x09e0
        DB 066h, 0a3h, 0ech, 033h, 0c4h, 05eh, 0eeh, 066h, 026h, 0c7h, 007h, 099h, 099h, 099h, 099h, 0ffh ; 0x09f0
        DB 076h, 0f0h, 0ffh, 076h, 0eeh, 00eh, 0e8h, 0ddh, 0f6h, 083h, 0c4h, 004h, 080h, 07eh, 0fdh, 000h ; 0x0a00; e8 -> 0x00e6 cross-cell
        DB 075h, 006h, 056h                            ; 0x0a10
        CALL    FAR PTR GLOBALUNLOCK              ; 0x0432 9a +st3 -> KERNEL.19 GLOBALUNLOCK
        DB 08bh, 0feh, 08bh, 046h, 008h, 08bh, 056h, 006h ; 0x0a18
        DB 083h, 0c2h, 0f0h, 089h, 046h, 0f8h, 089h, 056h, 0f6h, 080h, 07eh, 0fch, 000h, 075h, 00fh, 066h ; 0x0a20
        DB 081h, 07eh, 00ah, 0ffh, 0ffh, 000h, 000h, 077h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h ; 0x0a30
        DB 088h, 046h, 0fbh, 0c4h, 05eh, 0eeh, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 00ah, 076h ; 0x0a40
        DB 006h, 066h, 08bh, 046h, 00ah, 0ebh, 008h, 0c4h, 05eh, 0eeh, 066h, 026h, 08bh, 047h, 004h, 066h ; 0x0a50
        DB 089h, 046h, 0f2h, 080h, 07eh, 0fbh, 000h, 074h, 05dh, 080h, 07eh, 0fdh, 000h, 074h, 019h, 0ffh ; 0x0a60
        DB 076h, 00ah, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x0a70
        CALL    FAR PTR @Op1_45b4$qnv             ; 0x0497 9a +st3 -> (1,0x45b4) X2942
        DB 083h, 0c4h, 006h                            ; 0x0a7d
        DB 089h, 056h, 008h, 089h, 046h, 006h, 0ebh, 03ch, 0ffh, 076h, 00ah ; 0x0a80
        CALL    FAR PTR @Op1_4598$qnv             ; 0x04aa 9a +st3 -> (1,0x4598) X2942
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 066h, 083h, 07eh, 006h, 000h, 074h, 024h ; 0x0a90
        DB 066h, 0ffh, 076h, 0f2h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x0aa0
        DB 090h, 00eh, 0e8h, 087h, 005h, 083h, 0c4h, 00ch, 057h ; 0x0ab0; e8 -> 0x103c cross-cell
        CALL    FAR PTR GLOBALUNLOCK              ; 0x04d8 9a +st3 -> KERNEL.19 GLOBALUNLOCK
        DB 057h                                        ; 0x0abe
        CALL    FAR PTR GLOBALFREE                ; 0x04de 9a +st3 -> KERNEL.17 GLOBALFREE
        DB 0ebh, 07ch, 080h, 07eh, 0fdh, 000h, 074h, 052h, 06ah, 002h, 066h, 0ffh ; 0x0ac4
        DB 076h, 00ah                                  ; 0x0ad0
        CALL    FAR PTR GLOBALALLOC               ; 0x04f1 9a +st3 -> KERNEL.15 GLOBALALLOC
        DB 08bh, 0f0h, 00bh, 0f6h, 074h, 008h, 056h    ; 0x0ad7
        CALL    FAR PTR GLOBALLOCK                ; 0x04fd 9a +st3 -> KERNEL.18 GLOBALLOCK
        DB 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h, 008h, 089h, 046h, 006h, 066h ; 0x0ae3
        DB 083h, 07eh, 006h, 000h, 074h, 026h, 066h, 0ffh, 076h, 0f2h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0af0
        DB 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 090h, 00eh, 0e8h, 031h, 005h, 083h, 0c4h, 00ch, 0ffh, 076h ; 0x0b00; e8 -> 0x103c cross-cell
        DB 0f8h, 0ffh, 076h, 0f6h                      ; 0x0b10
        CALL    FAR PTR @Op1_45f7$qnv             ; 0x0533 9a +st3 -> (1,0x45f7) X2942
        DB 083h, 0c4h, 004h, 0ebh, 024h, 057h, 066h    ; 0x0b19
        DB 0ffh, 076h, 00ah, 06ah, 000h                ; 0x0b20
        CALL    FAR PTR GLOBALREALLOC             ; 0x0544 9a +st3 -> KERNEL.16 GLOBALREALLOC
        DB 08bh, 0f0h, 00bh, 0f6h, 074h, 008h          ; 0x0b2a
        DB 056h                                        ; 0x0b30
        CALL    FAR PTR GLOBALLOCK                ; 0x0550 9a +st3 -> KERNEL.18 GLOBALLOCK
        DB 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h, 008h, 089h ; 0x0b36
        DB 046h, 006h, 066h, 083h, 07eh, 006h, 000h, 075h, 011h, 066h, 0ffh, 076h, 00ah, 00eh, 0e8h, 001h ; 0x0b40; e8 -> 0x0452 cross-cell
        DB 0f9h, 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 085h, 009h, 0ffh, 066h, 083h, 07eh, 006h, 000h, 075h ; 0x0b50
        DB 006h, 00eh, 0e8h, 06ah, 0f7h, 0ebh, 065h, 080h, 07eh, 0fch, 000h, 074h, 008h, 066h, 0b8h, 033h ; 0x0b60; e8 -> 0x02cf cross-cell
        DB 033h, 033h, 033h, 0ebh, 014h, 080h, 07eh, 0fbh, 000h, 074h, 008h, 066h, 0b8h, 011h, 011h, 011h ; 0x0b70
        DB 011h, 0ebh, 006h, 066h, 0b8h, 022h, 022h, 022h, 022h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 007h ; 0x0b80
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0feh, 0f4h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h ; 0x0b90; e8 -> 0x0098 cross-cell
        DB 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 004h, 066h, 0a1h, 0ech, 033h, 066h, 003h, 046h ; 0x0ba0
        DB 00ah, 066h, 0a3h, 0ech, 033h, 066h, 0a1h, 0ech, 033h, 066h, 03bh, 006h, 0f4h, 033h, 07eh, 008h ; 0x0bb0
        DB 066h, 0a1h, 0ech, 033h, 066h, 0a3h, 0f4h, 033h, 083h, 046h, 006h, 010h, 08bh, 056h, 008h, 08bh ; 0x0bc0
        DB 046h, 006h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 05fh ; 0x0bd0
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0be0

SEG37C  ENDS
        END
