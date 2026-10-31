; U0457836.ASM - UNLOCK.EXE ord-36 cell [0x0457,0x0836) (991 B of 4552; seg 36 gid 0x1118, census band).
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
; zone md5 68dc36908f40026261448548236b2b7d fixups 8 span 991 B
; DEBT CLASSES: st3 -> (1,*) CRT x49, (11,*) x1, (21,*) x4, (22,*) x1, (25,*) x8, (IMP,*) x18 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op36_* set); IMP:x18 -> @OpIMP umbrellas (IMPORT#0/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w4): TASM /ml /t; SEG36C group in both EXE RSPs target-offset order (this chain slots after the shrunk PB3 pad (SEG29C..SEG35C), before SEG37C); BYTE SEGDEF at the 0x0457 start; mints 1 (the EXT43 @Op36_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w4, org run 20261024-0705, lane ExeW4. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   COMMDLGEXTENDEDERROR:FAR
        EXTRN   _HWRITE:FAR

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op1_32f7$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @OpIMP_0000$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR

        PUBLIC  @Op36_0457$qnv
        PUBLIC  @Op36_0809$qnv

SEG36C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG36C

FN0457:
@Op36_0457$qnv:                          ; = FN0457 (the SEG36C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0457
        DB 0d8h, 0b8h, 006h, 000h                      ; 0x0460
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 0ffh, 076h, 00eh, 0ffh    ; 0x0469
        DB 076h, 00ch, 0c4h, 05eh, 008h, 066h, 026h, 0ffh, 037h ; 0x0470
        CALL    FAR PTR _HWRITE                   ; 0x0023 9a +st3 -> KERNEL.350 _HWRITE
        DB 089h, 056h                                  ; 0x047e
        DB 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 008h, 066h, 026h, 08bh, 007h, 066h, 03bh, 046h, 0fah, 074h ; 0x0480
        DB 005h, 0b8h, 0dch, 0ffh, 0ebh, 002h, 033h, 0c0h, 089h, 046h, 0f8h, 0c4h, 05eh, 008h, 066h, 08bh ; 0x0490
        DB 046h, 0fah, 066h, 026h, 089h, 007h, 08bh, 046h, 0f8h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x04a0
FN04b0:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x04b0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0067 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 0ffh, 046h, 006h, 026h, 08ah, 017h, 066h, 08bh, 046h, 00ah, 066h ; 0x04c2
        DB 089h, 046h, 0fah, 0ebh, 023h, 0c4h, 05eh, 006h, 026h, 038h, 017h, 075h, 009h, 0c4h, 05eh, 0fah ; 0x04d0
        DB 026h, 0c6h, 007h, 000h, 0ebh, 00ch, 0c4h, 05eh, 006h, 026h, 08ah, 007h, 0c4h, 05eh, 0fah, 026h ; 0x04e0
        DB 088h, 007h, 0ffh, 046h, 0fah, 0ffh, 046h, 006h, 0c4h, 05eh, 006h, 026h, 080h, 03fh, 000h, 075h ; 0x04f0
        DB 0d4h, 0c4h, 05eh, 0fah, 026h, 0c6h, 007h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0500
FN050f:
        DB 08ch                                        ; 0x050f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 070h, 000h ; 0x0510
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00c6 9a +st3 -> (1,0x41cb) X2942
        CALL    FAR PTR COMMDLGEXTENDEDERROR      ; 0x00cb 9a +st3 -> COMMDLG.26 COMMDLGEXTENDEDERROR
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 08ch, 05eh, 0f8h, 0c7h ; 0x0526
        DB 046h, 0f6h, 0eah, 02fh, 066h, 083h, 07eh, 0fah, 000h, 075h, 007h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0530
        DB 04dh, 0cbh, 066h, 08bh, 046h, 0fah, 066h, 089h, 046h, 0f2h, 0b9h, 025h, 000h, 0bbh, 02bh, 007h ; 0x0540
        DB 066h, 02eh, 08bh, 007h, 066h, 03bh, 046h, 0f2h, 074h, 008h, 083h, 0c3h, 004h, 0e2h, 0f1h, 0e9h ; 0x0550
        DB 092h, 001h, 003h, 0c9h, 003h, 0d9h, 02eh, 0ffh, 067h, 04ah, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h ; 0x0560
        DB 0ech, 02fh, 0e9h, 07fh, 001h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 000h, 030h, 0e9h, 074h, 001h ; 0x0570
        DB 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 013h, 030h, 0e9h, 069h, 001h, 08ch, 05eh, 0f8h, 0c7h, 046h ; 0x0580
        DB 0f6h, 024h, 030h, 0e9h, 05eh, 001h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 039h, 030h, 0e9h, 053h ; 0x0590
        DB 001h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 04ah, 030h, 0e9h, 048h, 001h, 08ch, 05eh, 0f8h, 0c7h ; 0x05a0
        DB 046h, 0f6h, 05ch, 030h, 0e9h, 03dh, 001h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 071h, 030h, 0e9h ; 0x05b0
        DB 032h, 001h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 086h, 030h, 0e9h, 027h, 001h, 08ch, 05eh, 0f8h ; 0x05c0
        DB 0c7h, 046h, 0f6h, 09bh, 030h, 0e9h, 01ch, 001h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 0b0h, 030h ; 0x05d0
        DB 0e9h, 011h, 001h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 0c6h, 030h, 0e9h, 006h, 001h, 08ch, 05eh ; 0x05e0
        DB 0f8h, 0c7h, 046h, 0f6h, 0dbh, 030h, 0e9h, 0fbh, 000h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 0e8h ; 0x05f0; e8 -> 0x-10ce cross-cell
        DB 030h, 0e9h, 0f0h, 000h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 0feh, 030h, 0e9h, 0e5h, 000h, 08ch ; 0x0600
        DB 05eh, 0f8h, 0c7h, 046h, 0f6h, 011h, 031h, 0e9h, 0dah, 000h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h ; 0x0610
        DB 024h, 031h, 0e9h, 0cfh, 000h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 037h, 031h, 0e9h, 0c4h, 000h ; 0x0620
        DB 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 04bh, 031h, 0e9h, 0b9h, 000h, 08ch, 05eh, 0f8h, 0c7h, 046h ; 0x0630
        DB 0f6h, 060h, 031h, 0e9h, 0aeh, 000h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 075h, 031h, 0e9h, 0a3h ; 0x0640
        DB 000h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 087h, 031h, 0e9h, 098h, 000h, 08ch, 05eh, 0f8h, 0c7h ; 0x0650
        DB 046h, 0f6h, 097h, 031h, 0e9h, 08dh, 000h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 0aah, 031h, 0e9h ; 0x0660
        DB 082h, 000h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 0bdh, 031h, 0ebh, 078h, 08ch, 05eh, 0f8h, 0c7h ; 0x0670
        DB 046h, 0f6h, 0d3h, 031h, 0ebh, 06eh, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 0e9h, 031h, 0ebh, 064h ; 0x0680
        DB 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 000h, 032h, 0ebh, 05ah, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h ; 0x0690
        DB 016h, 032h, 0ebh, 050h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 024h, 032h, 0ebh, 046h, 08ch, 05eh ; 0x06a0
        DB 0f8h, 0c7h, 046h, 0f6h, 039h, 032h, 0ebh, 03ch, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 04dh, 032h ; 0x06b0
        DB 0ebh, 032h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 063h, 032h, 0ebh, 028h, 08ch, 05eh, 0f8h, 0c7h ; 0x06c0
        DB 046h, 0f6h, 079h, 032h, 0ebh, 01eh, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 08eh, 032h, 0ebh, 014h ; 0x06d0
        DB 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 0a5h, 032h, 0ebh, 00ah, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h ; 0x06e0
        DB 0bch, 032h, 0ebh, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 066h, 0ffh, 076h, 0fah, 01eh, 068h ; 0x06f0
        DB 0d3h, 032h, 016h, 08dh, 046h, 08eh, 050h    ; 0x0700
        CALL    FAR PTR @Op1_32f7$qnv             ; 0x02b1 9a +st3 -> (1,0x32f7) X2942
        DB 083h, 0c4h, 010h, 06ah                      ; 0x070c
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 046h, 08eh, 050h ; 0x0710
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x071c 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 000h, 000h, 000h, 000h, 001h ; 0x0721
        DB 000h, 000h, 000h, 002h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 004h, 000h, 000h, 000h, 005h ; 0x0730
        DB 000h, 000h, 000h, 006h, 000h, 000h, 000h, 007h, 000h, 000h, 000h, 008h, 000h, 000h, 000h, 009h ; 0x0740
        DB 000h, 000h, 000h, 00ah, 000h, 000h, 000h, 00bh, 000h, 000h, 000h, 00ch, 000h, 000h, 000h, 000h ; 0x0750
        DB 010h, 000h, 000h, 001h, 010h, 000h, 000h, 002h, 010h, 000h, 000h, 003h, 010h, 000h, 000h, 004h ; 0x0760
        DB 010h, 000h, 000h, 005h, 010h, 000h, 000h, 006h, 010h, 000h, 000h, 007h, 010h, 000h, 000h, 008h ; 0x0770
        DB 010h, 000h, 000h, 009h, 010h, 000h, 000h, 00ah, 010h, 000h, 000h, 00bh, 010h, 000h, 000h, 00ch ; 0x0780
        DB 010h, 000h, 000h, 000h, 020h, 000h, 000h, 001h, 020h, 000h, 000h, 002h, 020h, 000h, 000h, 000h ; 0x0790
        DB 030h, 000h, 000h, 001h, 030h, 000h, 000h, 002h, 030h, 000h, 000h, 003h, 030h, 000h, 000h, 000h ; 0x07a0
        DB 040h, 000h, 000h, 001h, 040h, 000h, 000h, 000h, 050h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 075h ; 0x07b0
        DB 005h, 080h, 005h, 08bh, 005h, 096h, 005h, 0a1h, 005h, 0ach, 005h, 0b7h, 005h, 0c2h, 005h, 0cdh ; 0x07c0
        DB 005h, 0d8h, 005h, 0e3h, 005h, 0eeh, 005h, 0f9h, 005h, 004h, 006h, 00fh, 006h, 01ah, 006h, 025h ; 0x07d0
        DB 006h, 030h, 006h, 03bh, 006h, 046h, 006h, 051h, 006h, 05ch, 006h, 067h, 006h, 072h, 006h, 07ch ; 0x07e0
        DB 006h, 086h, 006h, 090h, 006h, 09ah, 006h, 0a4h, 006h, 0aeh, 006h, 0b8h, 006h, 0c2h, 006h, 0cch ; 0x07f0
        DB 006h, 0d6h, 006h, 0e0h, 006h, 0eah, 006h, 06ah, 005h ; 0x0800
@Op36_0809$qnv:                         ; = the XL1628-requested provider mint (seg 36 offset 0x0809)
FN0809:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0809
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0810
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03bf 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah          ; 0x081a
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 01eh, 068h, 0f3h, 032h, 090h, 00eh, 0e8h, 007h, 000h, 083h ; 0x0820; e8 -> 0x0836 cross-cell
        DB 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh          ; 0x0830

SEG36C  ENDS
        END
