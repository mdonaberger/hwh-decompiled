; H095DE4C.ASM - HH16.EXE ord-33 cell [0x095d,0x0e4c) (1263 B of 3660; seg 33 gid 0x1100, relay band; the H-side chain, correspondence by chain index).
; ; RELAY-SIZE TWIN (re-measured this round, the exe_twin.py law + the
;         relay_scope.py exact alignment): len HH16 3,660 / UNLOCK 3,637
;         (delta +23); fn counts 37/37 EQUAL, span tables PER BINARY
;         (correspondence by chain index); fixup tables 104/103 records;
;         the size difference is a per-ord shift staircase of 1 localized
;         step events +23@0x0e2a; masked non-fixup twin delta 28 B in
;         [[3189, 3191], [3603, 3618], [3626, 3637]] clusters.
; H bodies from HH16 bytes, U bodies from UNLOCK bytes (per-side cells, DB-verbatim from each binary's own iso window; EMITTED cross-segment rows carry that side's targets - the EXT43 union covers H u U).
; Segment census: fns 37/37 EQUAL count, span tables per binary (H fn 3,650 B + runs 10; U fn 3,627 B + runs 10; checksum-true both); fixups 104 H / 103 U; by-stype H st3 104; U st3 103. THE RELAY LAW (readout 003-relay-scope): same function set re-laid-out per binary; per-side cells + the per-binary length-equality gate.
; zone md5 0c5e6fb1645e572c98e088562c83a33e fixups 34 span 1263 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x39, (18,*) x1, (19,*) x2, (20,*) x2, (22,*) x8, (25,*) x7, (26,*) x1, (35,*) x3, (36,*) x20, (37,*) x14, (38,*) x4, (4,*) x3 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op33_* set (x7)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG33C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB3C pad was - between the SEG32C cells and the SEG34C cells; ticket 001-exe-w10a, the S43PB3C retirement - SEG33C was its only coverage; DEF ordinal 33 by first appearance); BYTE SEGDEF at the 0x095d start; mints 11 (the relay mint law: every walked fn start of this side; the EXT43 @Op33_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op18_1511$qnv:FAR
        EXTRN   @Op19_0000$qnv:FAR
        EXTRN   @Op19_003a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_04fb$qnv:FAR
        EXTRN   @Op25_09c3$qnv:FAR
        EXTRN   @Op25_0a3a$qnv:FAR
        EXTRN   @Op25_0d2e$qnv:FAR
        EXTRN   @Op25_0e81$qnv:FAR
        EXTRN   @Op25_1450$qnv:FAR
        EXTRN   @Op26_0206$qnv:FAR
        EXTRN   @Op35_1744$qnv:FAR
        EXTRN   @Op36_0de0$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op37_0fe6$qnv:FAR
        EXTRN   @Op38_1390$qnv:FAR
        EXTRN   @Op38_1402$qnv:FAR
        EXTRN   @Op38_1470$qnv:FAR
        EXTRN   @Op4_14d8$qnv:FAR

        PUBLIC  @Op33_095d$qnv
        PUBLIC  @Op33_0a30$qnv
        PUBLIC  @Op33_0acb$qnv
        PUBLIC  @Op33_0b11$qnv
        PUBLIC  @Op33_0b54$qnv
        PUBLIC  @Op33_0bcc$qnv
        PUBLIC  @Op33_0c27$qnv
        PUBLIC  @Op33_0c50$qnv
        PUBLIC  @Op33_0d1c$qnv
        PUBLIC  @Op33_0da1$qnv
        PUBLIC  @Op33_0e31$qnv

SEG33C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG33C

FN095d:
@Op33_095d$qnv:                          ; = FN095D (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x095d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x0960
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x096a 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x096f
        DB 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h    ; 0x0970
        CALL    FAR PTR @Op4_14d8$qnv                  ; 0x0977 9a +st3 -> (4,0x14d8) EMITTED
        DB 083h, 0c4h, 006h, 089h                      ; 0x097c
        DB 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 00fh, 084h, 093h, 000h, 0ffh, 076h ; 0x0980
        DB 0fch, 0ffh, 076h, 0fah                      ; 0x0990
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x0994 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach    ; 0x0999
        DB 0d0h, 010h, 083h, 0c4h, 004h, 066h, 089h, 046h, 0f2h, 066h, 08bh, 046h, 010h, 066h, 048h, 066h ; 0x09a0
        DB 03bh, 046h, 0f2h, 07dh, 00ah, 066h, 08bh, 046h, 010h, 066h, 048h, 066h, 089h, 046h, 0f2h, 0ffh ; 0x09b0
        DB 076h, 0fch, 0ffh, 076h, 0fah                ; 0x09c0
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x09c5 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0fah          ; 0x09ca
        DB 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0f6h, 033h, 0f6h, 0ebh, 011h, 0c4h, 05eh, 0f6h, 003h ; 0x09d0
        DB 0deh, 026h, 08ah, 007h, 0c4h, 05eh, 00ch, 003h, 0deh, 026h, 088h, 007h, 046h, 066h, 00fh, 0bfh ; 0x09e0
        DB 0c6h, 066h, 03bh, 046h, 0f2h, 07ch, 0e5h, 0c4h, 05eh, 00ch, 003h, 05eh, 0f2h, 026h, 0c6h, 007h ; 0x09f0
        DB 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah    ; 0x0a00
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x0a07 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 0ffh                      ; 0x0a0c
        DB 076h, 0fch, 0ffh, 076h, 0fah                ; 0x0a10
        CALL    FAR PTR @Op25_1450$qnv                 ; 0x0a15 9a +st3 -> (25,0x1450) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 009h, 0ebh          ; 0x0a1a
        DB 007h, 0c4h, 05eh, 00ch, 026h, 0c6h, 007h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0a20
FN0a30:
@Op33_0a30$qnv:                          ; = FN0A30 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h ; 0x0a30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a3d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00eh, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0c4h, 05eh ; 0x0a42
        DB 0fah, 026h, 0c4h, 01fh, 026h, 08bh, 007h, 089h, 046h, 0f8h, 0c4h, 05eh, 0fah, 026h, 08bh, 047h ; 0x0a50
        DB 002h, 026h, 08bh, 017h, 083h, 0c2h, 002h, 089h, 046h, 0f6h, 089h, 056h, 0f4h, 083h, 0feh, 001h ; 0x0a60
        DB 07ch, 04ah, 03bh, 076h, 0f8h, 07fh, 045h, 0ebh, 00ch, 0c4h, 05eh, 0f4h, 026h, 08ah, 007h, 0b4h ; 0x0a70
        DB 000h, 040h, 001h, 046h, 0f4h, 08bh, 0c6h, 04eh, 03dh, 001h, 000h, 07fh, 0ech, 0ffh, 076h, 0f6h ; 0x0a80
        DB 0ffh, 076h, 0f4h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0a90
        CALL    FAR PTR @Op25_0d2e$qnv                 ; 0x0a99 9a +st3 -> (25,0x0d2e) EMITTED
        DB 083h, 0c4h                                  ; 0x0a9e
        DB 008h, 0c4h, 05eh, 006h, 026h, 08ah, 007h, 0b4h, 000h, 050h, 08bh, 046h, 006h, 040h, 0ffh, 076h ; 0x0aa0
        DB 008h, 050h                                  ; 0x0ab0
        CALL    FAR PTR @Op26_0206$qnv                 ; 0x0ab2 9a +st3 -> (26,0x0206) EMITTED
        DB 083h, 0c4h, 006h, 0ebh, 007h, 0c4h, 05eh, 006h, 026h ; 0x0ab7
        DB 0c6h, 007h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0ac0
FN0acb:
@Op33_0acb$qnv:                          ; = FN0ACB (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x0acb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0ad0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ad8 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ah                            ; 0x0add
        DB 066h, 068h, 053h, 054h, 052h, 023h          ; 0x0ae0
        CALL    FAR PTR @Op4_14d8$qnv                  ; 0x0ae6 9a +st3 -> (4,0x14d8) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h                ; 0x0aeb
        DB 0fch, 089h, 046h, 0fah, 0ffh, 076h, 00ch, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h ; 0x0af0
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 029h, 0ffh, 083h, 0c4h, 00ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0b00; e8 -> 0x0a30 intra-cell
        DB 0cbh                                        ; 0x0b10
FN0b11:
@Op33_0b11$qnv:                          ; = FN0B11 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 000h, 001h ; 0x0b11
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b1e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 086h, 0feh, 0feh, 050h, 00eh ; 0x0b23
        DB 0e8h, 098h, 0ffh, 083h, 0c4h, 008h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h ; 0x0b30; e8 -> 0x0acb intra-cell
        DB 08dh, 086h, 0feh, 0feh, 050h                ; 0x0b40
        CALL    FAR PTR @Op25_0e81$qnv                 ; 0x0b45 9a +st3 -> (25,0x0e81) EMITTED
        DB 083h, 0c4h, 00ah, 08dh, 066h, 0feh          ; 0x0b4a
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0b50
FN0b54:
@Op33_0b54$qnv:                          ; = FN0B54 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x0b54
        DB 000h                                        ; 0x0b60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b61 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 006h ; 0x0b66
        DB 026h, 003h, 047h, 002h, 0c4h, 05eh, 00ah, 026h, 08bh, 057h, 006h, 0c4h, 05eh, 00ah, 026h, 02bh ; 0x0b70
        DB 057h, 002h, 02bh, 0c2h, 089h, 046h, 0fch, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h, 0c4h, 05eh ; 0x0b80
        DB 006h, 026h, 003h, 007h, 0c4h, 05eh, 00ah, 026h, 08bh, 057h, 004h, 0c4h, 05eh, 00ah, 026h, 02bh ; 0x0b90
        DB 017h, 02bh, 0c2h, 089h, 046h, 0fah, 08bh, 046h, 0fch, 099h, 02bh, 0c2h, 0d1h, 0f8h, 089h, 046h ; 0x0ba0
        DB 0fch, 08bh, 046h, 0fah, 099h, 02bh, 0c2h, 0d1h, 0f8h, 089h, 046h, 0fah, 066h, 08bh, 046h, 0fah ; 0x0bb0
        DB 066h, 00fh, 0a4h, 0c2h, 010h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0bc0
FN0bcc:
@Op33_0bcc$qnv:                          ; = FN0BCC (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x0bcc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 018h, 000h ; 0x0bd0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0bd9 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h                                  ; 0x0bde
        DB 006h, 089h, 046h, 0fah, 08bh, 046h, 008h, 089h, 046h, 0f8h, 08bh, 046h, 0fah, 005h, 0edh, 0ffh ; 0x0be0
        DB 089h, 046h, 0f6h, 08bh, 046h, 0f8h, 003h, 046h, 00ah, 089h, 046h, 0fch, 016h, 08dh, 046h, 0eeh ; 0x0bf0
        DB 050h                                        ; 0x0c00
        CALL    FAR PTR @Op20_04fb$qnv                 ; 0x0c01 9a +st3 -> (20,0x04fb) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0e6h, 050h, 016h, 08dh ; 0x0c06
        DB 046h, 0eeh, 050h, 016h, 08dh, 046h, 0f6h, 050h ; 0x0c10
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x0c18 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x0c1d
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0c20
FN0c27:
@Op33_0c27$qnv:                          ; = FN0C27 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0c27
        DB 0d8h, 033h, 0c0h                            ; 0x0c30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c33 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x0c38
        DB 008h, 0ffh, 076h, 006h                      ; 0x0c40
        CALL    FAR PTR @Op38_1470$qnv                 ; 0x0c44 9a +st3 -> (38,0x1470) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x0c49
FN0c50:
@Op33_0c50$qnv:                          ; = FN0C50 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 016h, 000h ; 0x0c50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c5d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 016h, 08dh, 046h, 0f2h, 050h, 066h, 06ah, 008h, 016h, 08dh, 046h, 0f6h, 050h ; 0x0c62
        DB 0ffh, 076h, 00ah, 01eh, 068h, 0fch, 032h    ; 0x0c70
        CALL    FAR PTR @Op25_09c3$qnv                 ; 0x0c77 9a +st3 -> (25,0x09c3) EMITTED
        DB 083h, 0c4h, 012h, 089h                      ; 0x0c7c
        DB 046h, 0f0h, 080h, 07eh, 00ch, 000h, 074h, 00fh, 066h, 083h, 07eh, 0f2h, 008h, 075h, 008h, 08bh ; 0x0c80
        DB 046h, 0fch, 02bh, 046h, 0f8h, 0ebh, 018h, 016h, 08dh, 046h, 0e8h, 050h, 0ffh, 076h, 008h, 0ffh ; 0x0c90; e8 -> 0x0bed intra-cell
        DB 076h, 006h, 00eh, 0e8h, 081h, 0ffh, 083h, 0c4h, 008h, 08bh, 046h, 0eeh, 02bh, 046h, 0eah, 08bh ; 0x0ca0; e8 -> 0x0c27 intra-cell
        DB 0f0h, 083h, 07eh, 0f0h, 000h, 075h, 05bh, 056h, 066h, 0ffh, 076h, 0f6h, 00eh, 0e8h, 00ch, 0ffh ; 0x0cb0; e8 -> 0x0bcc intra-cell
        DB 083h, 0c4h, 006h, 00ah, 0c0h, 074h, 04bh, 06ah, 000h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f8h, 0ffh ; 0x0cc0
        DB 076h, 008h, 0ffh, 076h, 006h                ; 0x0cd0
        CALL    FAR PTR @Op38_1390$qnv                 ; 0x0cd5 9a +st3 -> (38,0x1390) EMITTED
        DB 083h, 0c4h, 00ah, 080h, 07eh, 00ch          ; 0x0cda
        DB 000h, 074h, 025h, 066h, 083h, 07eh, 0f2h, 008h, 075h, 01eh, 06ah, 000h, 08bh, 046h, 0fah, 02bh ; 0x0ce0
        DB 046h, 0f6h, 050h, 08bh, 046h, 0fch, 02bh, 046h, 0f8h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0cf0
        CALL    FAR PTR @Op38_1402$qnv                 ; 0x0d00 9a +st3 -> (38,0x1402) EMITTED
        DB 083h, 0c4h, 00ah, 0b0h, 001h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0d05
        DB 04dh, 0cbh, 0b0h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0d10
FN0d1c:
@Op33_0d1c$qnv:                          ; = FN0D1C (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x0d1c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 014h, 000h ; 0x0d20
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d29 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh                                  ; 0x0d2e
        DB 076h, 00ah, 083h, 0feh, 0ffh, 074h, 016h, 08ah, 046h, 00ch, 050h, 056h, 0ffh, 076h, 008h, 0ffh ; 0x0d30
        DB 076h, 006h, 00eh, 0e8h, 00ah, 0ffh, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 04ch, 016h, 08dh, 046h ; 0x0d40; e8 -> 0x0c50 intra-cell
        DB 0f6h, 050h                                  ; 0x0d50
        CALL    FAR PTR @Op20_04fb$qnv                 ; 0x0d52 9a +st3 -> (20,0x04fb) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh ; 0x0d57
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0beh, 0feh, 083h, 0c4h, 008h, 016h, 08dh, 046h, 0eeh ; 0x0d60; e8 -> 0x0c27 intra-cell
        DB 050h, 016h, 08dh, 046h, 0f6h, 050h, 00eh, 0e8h, 0dah, 0fdh, 083h, 0c4h, 008h, 089h, 056h, 0ech ; 0x0d70; e8 -> 0x0b54 intra-cell
        DB 089h, 046h, 0eah, 06ah, 000h, 0ffh, 076h, 0eah, 0ffh, 076h, 0ech, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0d80
        DB 006h                                        ; 0x0d90
        CALL    FAR PTR @Op38_1390$qnv                 ; 0x0d91 9a +st3 -> (38,0x1390) EMITTED
        DB 083h, 0c4h, 00ah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0d96
        DB 0cbh                                        ; 0x0da0
FN0da1:
@Op33_0da1$qnv:                          ; = FN0DA1 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 012h, 000h ; 0x0da1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0dae 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x0db3
        CALL    FAR PTR @Op18_1511$qnv                 ; 0x0db9 9a +st3 -> (18,0x1511) EMITTED
        DB 083h, 0c4h                                  ; 0x0dbe
        DB 004h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 008h, 0ffh ; 0x0dc0
        DB 076h, 006h, 00eh, 0e8h, 051h, 0feh, 083h, 0c4h, 008h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 016h ; 0x0dd0; e8 -> 0x0c27 intra-cell
        DB 08dh, 046h, 0ech, 050h                      ; 0x0de0
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x0de4 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0f6h    ; 0x0de9
        DB 050h                                        ; 0x0df0
        CALL    FAR PTR @Op35_1744$qnv                 ; 0x0df1 9a +st3 -> (35,0x1744) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0fah, 050h ; 0x0df6
        CALL    FAR PTR @Op35_1744$qnv                 ; 0x0dfe 9a +st3 -> (35,0x1744) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0ech, 050h ; 0x0e03
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x0e0b 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h, 066h, 06ah, 008h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 00ah, 01eh, 068h ; 0x0e10
        DB 001h, 033h                                  ; 0x0e20
        CALL    FAR PTR @Op25_0a3a$qnv                 ; 0x0e22 9a +st3 -> (25,0x0a3a) EMITTED
        DB 083h, 0c4h, 00eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0e27
        DB 0cbh                                        ; 0x0e30
FN0e31:
@Op33_0e31$qnv:                          ; = FN0E31 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0e31
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e3d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b2h, 000h, 0b2h, 001h, 08ah, 0c2h, 01fh, 05dh, 04dh, 0cbh ; 0x0e42

SEG33C  ENDS
        END
