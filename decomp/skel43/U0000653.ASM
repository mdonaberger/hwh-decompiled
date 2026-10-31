; U0000653.ASM - UNLOCK.EXE ord-11 cell [0x0000,0x0653) (1619 B of 7680; seg 11 gid 0x1050, census (prefs band)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 7,680; fixup TABLES DIFFER (221/221 records, identical soffset sets; 27 far-call targets shifted per binary: H -> 0x2a0f, 0x2a0f, 0x2a0f, 0x2a0f, 0x20ba, 0x20ba, 0x20ba, 0x20ba, 0x1784, 0x17cb, 0x1784, 0x17cb, 0x3e52, 0x1784, 0x3e52, 0x17cb, 0x1784, 0x3e52, 0x17cb, 0x1784, 0x3e52, 0x17cb, 0x1784, 0x3e52, 0x17cb, 0x32e6, 0x3404, U -> 0x2994, 0x2994, 0x2994, 0x2994, 0x21e2, 0x21e2, 0x21e2, 0x21e2, 0x173c, 0x1783, 0x173c, 0x1783, 0x3d62, 0x173c, 0x3d62, 0x1783, 0x173c, 0x3d62, 0x1783, 0x173c, 0x3d62, 0x1783, 0x173c, 0x3d62, 0x1783, 0x3253, 0x3371); data differs at 66 B in 21 clusters of the per-binary DGROUP-immediate class (
;         [0x138d,0x138f) [0x1399,0x139b) [0x13b3,0x13b5) [0x13fe,0x1400)
;         [0x140b,0x140d) [0x1440,0x1442) [0x144e,0x1450) [0x1479,0x147f)
;         [0x148d,0x148f) [0x1618,0x161a) [0x1631,0x1633) [0x16da,0x16dc)
;         [0x19f0,0x1a05) [0x1a25,0x1a32) [0x1a3d,0x1a3f) [0x1b03,0x1b05)
;         [0x1c6a,0x1c70) [0x1ca8,0x1cae) [0x1ce6,0x1cec) [0x1d1b,0x1d21)
;         [0x1d82,0x1d88)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 55 fns (1E-class) 5,710 B + 10 runs 1,970 B = 7,680 checksum-true (both binaries, identical span tables); 221 fixups by-tgt 1:66 11:50 12:3 22:6 28:35 31:11 35:12 36:2 37:5 5:29 IMP:2; by-stype st2 4 / st3 217; 149 far-call sites.; 2 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 4b19b1ca360a9c1afd89e621c6572152 fixups 25 span 1619 B
; DEBT CLASSES: st3 -> (1,*) CRT x66, (12,*) x3, (22,*) x6, (28,*) x2, (31,*) x11, (35,*) x12, (36,*) x2, (37,*) x5, (5,*) x29, (IMP,*) x2 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op11_* set); IMP:x2 -> @OpIMP umbrellas (IMPORT#2 band, 1 modref, landed, no IMPORT.LIB rows); ; 11 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG11C group in both EXE RSPs target-offset order (this chain slots after the SEG10C cells and before the shrunk S43PA4A pad (now SEG12C only; ticket 001-exe-w7, the PA4A head+tail shrinks); DEF ordinal 11 by first appearance); WORD SEGDEF at the 0x0000 start; mints 1 (the EXT43 @Op11_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op28_0000$qnv:FAR
        EXTRN   @Op28_0090$qnv:FAR
        EXTRN   @Op31_2994$qnv:FAR
        EXTRN   @Op5_062a$qnv:FAR
        EXTRN   @Op5_21e2$qnv:FAR
        EXTRN   @Op11_1194$qnv:FAR

        PUBLIC  @Op11_0000$qnv
        PUBLIC  @Op11_008b$qnv
        PUBLIC  @Op11_00f7$qnv
        PUBLIC  @Op11_0148$qnv
        PUBLIC  @Op11_0549$qnv
        PUBLIC  @Op11_060e$qnv

SEG11C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG11C

FN0000:
@Op11_0000$qnv:                          ; = FN0000 (the SEG11C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000c 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 056h ; 0x0011
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x001a 9a +st3 -> (1,0x415e) EMITTED
        DB 083h                                        ; 0x001f
        DB 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 04fh, 0ffh, 076h, 014h, 0ffh ; 0x0020
        DB 076h, 012h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0030
        CALL    FAR PTR @Op28_0000$qnv                 ; 0x003b 9a +st3 -> (28,0x0000) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h ; 0x0040
        MOV     WORD PTR ES:[BX+2], SEG @Op11_1194$qnv   ; 0x004a +st2a1 -> (11,0x1194) EMITTED
        DB 026h, 0c7h, 007h, 09ch ; 0x004c
        DB 011h, 0c4h, 05eh, 006h, 08bh, 046h, 010h, 026h, 089h, 047h, 023h, 08bh, 046h, 006h, 005h, 032h ; 0x0050
        DB 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0b9h, 008h, 000h ; 0x0060
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x006e 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 031h, 000h, 066h, 036h, 0ffh, 006h, 010h ; 0x0073
        DB 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x0080
FN008b:
@Op11_008b$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x008b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0090
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0097 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah                      ; 0x009c
        DB 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h, 045h, 0c4h, 05eh, 006h ; 0x00a0
        MOV     WORD PTR ES:[BX+2], SEG @Op11_1194$qnv   ; 0x00b4 +st2a1 -> (11,0x1194) EMITTED
        DB 026h, 0c7h, 007h, 09ch, 011h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x00b6
        DB 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 06ch, 083h, 0c4h, 004h, 06ah, 000h ; 0x00c0
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x00d0
        CALL    FAR PTR @Op28_0090$qnv                 ; 0x00d6 9a +st3 -> (28,0x0090) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h                ; 0x00db
        DB 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x00e0
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x00ea 9a +st3 -> (1,0x40be) EMITTED
        DB 083h                                        ; 0x00ef
        DB 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh    ; 0x00f0
FN00f7:
@Op11_00f7$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x00f7
        DB 0d8h, 033h, 0c0h                            ; 0x0100
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0103 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h ; 0x0108
        DB 047h, 025h, 0c4h, 05eh, 006h, 08bh, 046h, 00ch, 026h, 089h, 047h, 027h, 0c4h, 05eh, 006h, 08bh ; 0x0110
        DB 046h, 00eh, 026h, 089h, 047h, 029h, 0c4h, 05eh, 006h, 08bh, 046h, 010h, 026h, 089h, 047h, 02bh ; 0x0120
        DB 0c4h, 05eh, 006h, 08bh, 046h, 012h, 026h, 089h, 047h, 02dh, 0c4h, 05eh, 006h, 08bh, 046h, 014h ; 0x0130
        DB 026h, 089h, 047h, 02fh, 01fh, 05dh, 04dh, 0cbh ; 0x0140
FN0148:
@Op11_0148$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0148
        DB 08eh, 0d8h, 0b8h, 024h, 000h                ; 0x0150
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0155 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c4h, 05eh, 006h, 026h          ; 0x015a
        DB 08bh, 047h, 036h, 0c4h, 05eh, 006h, 026h, 02bh, 047h, 032h, 089h, 046h, 0fch, 0c4h, 05eh, 006h ; 0x0160
        DB 026h, 08bh, 047h, 038h, 0c4h, 05eh, 006h, 026h, 02bh, 047h, 034h, 089h, 046h, 0fah, 0c4h, 05eh ; 0x0170
        DB 006h, 026h, 0ffh, 077h, 025h                ; 0x0180
        CALL    FAR PTR @Op31_2994$qnv                 ; 0x0185 9a +st3 -> (31,0x2994) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f8h          ; 0x018a
        DB 089h, 046h, 0f6h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 027h ; 0x0190
        CALL    FAR PTR @Op31_2994$qnv                 ; 0x019a 9a +st3 -> (31,0x2994) EMITTED
        DB 083h                                        ; 0x019f
        DB 0c4h, 002h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 029h ; 0x01a0
        CALL    FAR PTR @Op31_2994$qnv                 ; 0x01af 9a +st3 -> (31,0x2994) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 0c4h, 05eh, 006h ; 0x01b4
        DB 026h, 0ffh, 077h, 02dh                      ; 0x01c0
        CALL    FAR PTR @Op31_2994$qnv                 ; 0x01c4 9a +st3 -> (31,0x2994) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0ech, 089h    ; 0x01c9
        DB 046h, 0eah, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 023h, 001h, 00fh, 085h, 06bh, 001h, 0c4h, 05eh ; 0x01d0
        DB 0eeh, 08bh, 046h, 0fch, 026h, 02bh, 047h, 00ch, 0c4h, 05eh, 0eah, 026h, 02bh, 047h, 00ch, 08bh ; 0x01e0
        DB 0f8h, 0c4h, 05eh, 0f6h, 026h, 08bh, 077h, 00ch, 03bh, 0f7h, 07eh, 002h, 08bh, 0f7h, 066h, 00fh ; 0x01f0
        DB 0bfh, 046h, 0fah, 0c4h, 05eh, 0f6h, 066h, 026h, 02bh, 047h, 010h, 066h, 0bbh, 002h, 000h, 000h ; 0x0200
        DB 000h, 066h, 099h, 066h, 0f7h, 0fbh, 0c4h, 05eh, 006h, 026h, 003h, 047h, 034h, 089h, 046h, 0e8h ; 0x0210; e8 -> 0x1188 cross-cell
        DB 066h, 00fh, 0bfh, 0c7h, 0c4h, 05eh, 0f6h, 066h, 026h, 02bh, 047h, 00ch, 066h, 0bbh, 002h, 000h ; 0x0220
        DB 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 032h, 0c4h, 05eh ; 0x0230
        DB 0eeh, 026h, 003h, 057h, 00ch, 003h, 0c2h, 089h, 046h, 0e6h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh ; 0x0240
        DB 0f6h, 066h, 026h, 02bh, 047h, 00ch, 066h, 0bbh, 002h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h ; 0x0250
        DB 0fbh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 032h, 0c4h, 05eh, 0eeh, 026h, 003h, 057h, 00ch, 003h ; 0x0260
        DB 0c2h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 04ah, 066h, 00fh, 0bfh, 046h, 0fah, 0c4h, 05eh, 0f2h ; 0x0270
        DB 066h, 026h, 02bh, 047h, 010h, 066h, 0bbh, 002h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh ; 0x0280
        DB 0c4h, 05eh, 006h, 026h, 003h, 047h, 034h, 089h, 046h, 0e4h, 08bh, 046h, 0e6h, 089h, 046h, 0e2h ; 0x0290
        DB 066h, 00fh, 0bfh, 046h, 0fah, 0c4h, 05eh, 0eeh, 066h, 026h, 02bh, 047h, 010h, 066h, 0bbh, 002h ; 0x02a0
        DB 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 0c4h, 05eh, 006h, 026h, 003h, 047h, 034h, 089h ; 0x02b0
        DB 046h, 0e0h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 032h, 089h, 046h, 0deh, 066h, 00fh, 0bfh, 046h ; 0x02c0
        DB 0fah, 0c4h, 05eh, 0eah, 066h, 026h, 02bh, 047h, 010h, 066h, 0bbh, 002h, 000h, 000h, 000h, 066h ; 0x02d0
        DB 099h, 066h, 0f7h, 0fbh, 0c4h, 05eh, 006h, 026h, 003h, 047h, 034h, 089h, 046h, 0dch, 0c4h, 05eh ; 0x02e0
        DB 006h, 026h, 08bh, 047h, 036h, 0c4h, 05eh, 0eah, 026h, 02bh, 047h, 00ch, 089h, 046h, 0dah, 0c4h ; 0x02f0
        DB 05eh, 006h, 08bh, 046h, 0e8h, 026h, 089h, 047h, 050h, 0c4h, 05eh, 0f2h, 026h, 08bh, 047h, 010h ; 0x0300; e8 -> 0x-73d3 cross-cell
        DB 003h, 046h, 0e8h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 054h, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; 0x0310; e8 -> 0x61d9 cross-cell
        DB 04ah, 0c4h, 05eh, 006h, 026h, 089h, 047h, 04eh, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 04ah, 003h ; 0x0320
        DB 0c6h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 052h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 052h, 0c4h ; 0x0330
        DB 05eh, 0f2h, 026h, 02bh, 047h, 00ch, 0e9h, 068h, 001h, 0c4h, 05eh, 0eeh, 08bh, 046h, 0fah, 026h ; 0x0340
        DB 02bh, 047h, 010h, 0c4h, 05eh, 0eah, 026h, 02bh, 047h, 010h, 08bh, 0f8h, 0c4h, 05eh, 0f6h, 026h ; 0x0350
        DB 08bh, 077h, 010h, 03bh, 0f7h, 07eh, 002h, 08bh, 0f7h, 066h, 00fh, 0bfh, 0c7h, 0c4h, 05eh, 0f6h ; 0x0360
        DB 066h, 026h, 02bh, 047h, 010h, 066h, 0bbh, 002h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh ; 0x0370
        DB 0c4h, 05eh, 006h, 026h, 08bh, 057h, 034h, 0c4h, 05eh, 0eeh, 026h, 003h, 057h, 010h, 003h, 0c2h ; 0x0380
        DB 089h, 046h, 0e8h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 0f6h, 066h, 026h, 02bh, 047h, 010h, 066h ; 0x0390; e8 -> 0x12fb cross-cell
        DB 0bbh, 002h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 0c4h, 05eh, 006h, 026h, 08bh, 057h ; 0x03a0
        DB 034h, 0c4h, 05eh, 0eeh, 026h, 003h, 057h, 010h, 003h, 0c2h, 0c4h, 05eh, 006h, 026h, 089h, 047h ; 0x03b0
        DB 04ah, 066h, 00fh, 0bfh, 046h, 0fch, 0c4h, 05eh, 0f6h, 066h, 026h, 02bh, 047h, 00ch, 066h, 0bbh ; 0x03c0
        DB 002h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 0c4h, 05eh, 006h, 026h, 003h, 047h, 032h ; 0x03d0
        DB 089h, 046h, 0e6h, 08bh, 046h, 0e8h, 089h, 046h, 0e4h, 066h, 00fh, 0bfh, 046h, 0fch, 0c4h, 05eh ; 0x03e0; e8 -> 0x4a71 cross-cell
        DB 0f2h, 066h, 026h, 02bh, 047h, 00ch, 066h, 0bbh, 002h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h ; 0x03f0
        DB 0fbh, 0c4h, 05eh, 006h, 026h, 003h, 047h, 032h, 089h, 046h, 0e2h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x0400
        DB 047h, 034h, 089h, 046h, 0e0h, 066h, 00fh, 0bfh, 046h, 0fch, 0c4h, 05eh, 0eeh, 066h, 026h, 02bh ; 0x0410
        DB 047h, 00ch, 066h, 0bbh, 002h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 0c4h, 05eh, 006h ; 0x0420
        DB 026h, 003h, 047h, 032h, 089h, 046h, 0deh, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 038h, 0c4h, 05eh ; 0x0430
        DB 0eah, 026h, 02bh, 047h, 00ch, 089h, 046h, 0dch, 066h, 00fh, 0bfh, 046h, 0fch, 0c4h, 05eh, 0eah ; 0x0440
        DB 066h, 026h, 02bh, 047h, 00ch, 066h, 0bbh, 002h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh ; 0x0450
        DB 0c4h, 05eh, 006h, 026h, 003h, 047h, 032h, 089h, 046h, 0dah, 0c4h, 05eh, 006h, 08bh, 046h, 0e6h ; 0x0460
        DB 026h, 089h, 047h, 04eh, 0c4h, 05eh, 0f2h, 026h, 08bh, 047h, 010h, 003h, 046h, 0e6h, 0c4h, 05eh ; 0x0470
        DB 006h, 026h, 089h, 047h, 052h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 04ah, 0c4h, 05eh, 006h, 026h ; 0x0480
        DB 089h, 047h, 050h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 04ah, 003h, 0c6h, 0c4h, 05eh, 006h, 026h ; 0x0490
        DB 089h, 047h, 054h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 054h, 0c4h, 05eh, 0f2h, 026h, 02bh, 047h ; 0x04a0
        DB 010h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 04ch, 0ffh, 076h, 0e6h, 0ffh, 076h, 0e8h, 0c4h, 05eh ; 0x04b0; e8 -> 0x6384 cross-cell
        DB 006h, 026h, 0ffh, 077h, 025h                ; 0x04c0
        CALL    FAR PTR @Op5_062a$qnv                  ; 0x04c5 9a +st3 -> (5,0x062a) EMITTED
        DB 083h, 0c4h, 006h, 0c4h, 05eh, 006h          ; 0x04ca
        DB 026h, 089h, 057h, 03ch, 026h, 089h, 047h, 03ah, 0ffh, 076h, 0e2h, 0ffh, 076h, 0e4h, 0c4h, 05eh ; 0x04d0
        DB 006h, 026h, 0ffh, 077h, 027h                ; 0x04e0
        CALL    FAR PTR @Op5_062a$qnv                  ; 0x04e5 9a +st3 -> (5,0x062a) EMITTED
        DB 083h, 0c4h, 006h, 0c4h, 05eh, 006h          ; 0x04ea
        DB 026h, 089h, 057h, 040h, 026h, 089h, 047h, 03eh, 0ffh, 076h, 0deh, 0ffh, 076h, 0e0h, 0c4h, 05eh ; 0x04f0
        DB 006h, 026h, 0ffh, 077h, 029h                ; 0x0500
        CALL    FAR PTR @Op5_062a$qnv                  ; 0x0505 9a +st3 -> (5,0x062a) EMITTED
        DB 083h, 0c4h, 006h, 0c4h, 05eh, 006h          ; 0x050a
        DB 026h, 089h, 057h, 044h, 026h, 089h, 047h, 042h, 0ffh, 076h, 0dah, 0ffh, 076h, 0dch, 0c4h, 05eh ; 0x0510
        DB 006h, 026h, 0ffh, 077h, 02dh                ; 0x0520
        CALL    FAR PTR @Op5_062a$qnv                  ; 0x0525 9a +st3 -> (5,0x062a) EMITTED
        DB 083h, 0c4h, 006h, 0c4h, 05eh, 006h          ; 0x052a
        DB 026h, 089h, 057h, 048h, 026h, 089h, 047h, 046h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 031h, 001h ; 0x0530
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0540
FN0549:
@Op11_0549$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0549
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0550
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0555 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h          ; 0x055a
        DB 07fh, 03ah, 000h, 074h, 01fh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 03ch, 026h, 0ffh, 077h, 03ah ; 0x0560
        CALL    FAR PTR @Op5_21e2$qnv                  ; 0x0570 9a +st3 -> (5,0x21e2) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 03ah ; 0x0575
        DB 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 03eh, 000h, 074h, 01fh, 0c4h ; 0x0580
        DB 05eh, 006h, 026h, 0ffh, 077h, 040h, 026h, 0ffh, 077h, 03eh ; 0x0590
        CALL    FAR PTR @Op5_21e2$qnv                  ; 0x059a 9a +st3 -> (5,0x21e2) EMITTED
        DB 083h                                        ; 0x059f
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 03eh, 000h, 000h, 000h, 000h, 0c4h, 05eh ; 0x05a0
        DB 006h, 066h, 026h, 083h, 07fh, 042h, 000h, 074h, 01fh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 044h ; 0x05b0
        DB 026h, 0ffh, 077h, 042h                      ; 0x05c0
        CALL    FAR PTR @Op5_21e2$qnv                  ; 0x05c4 9a +st3 -> (5,0x21e2) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h    ; 0x05c9
        DB 026h, 0c7h, 047h, 042h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 046h ; 0x05d0
        DB 000h, 074h, 01fh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 048h, 026h, 0ffh, 077h, 046h ; 0x05e0
        CALL    FAR PTR @Op5_21e2$qnv                  ; 0x05ee 9a +st3 -> (5,0x21e2) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 046h, 000h, 000h ; 0x05f3
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 031h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x0600
FN060e:
@Op11_060e$qnv:
        DB 08ch, 0d0h                                  ; 0x060e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0610
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x061a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h                                        ; 0x061f
        DB 05eh, 006h, 026h, 080h, 07fh, 031h, 000h, 074h, 026h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h ; 0x0620
        DB 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 06ch, 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh ; 0x0630
        DB 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 068h, 083h, 0c4h, 004h, 01fh ; 0x0640
        DB 05dh, 04dh, 0cbh                            ; 0x0650

; DEBT rows:
;   0x004a st2 -> (11,0x1194)
;   0x00b4 st2 -> (11,0x1194)

SEG11C  ENDS
        END
