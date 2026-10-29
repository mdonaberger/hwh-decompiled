; U0000F8.ASM - UNLOCK.EXE ord-6 cell [0x0000,0x00f8) (248 B of 248; seg 6 gid 0x1028, census 1028 band).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 248; fixup TABLES DIFFER (11/11 records, identical soffset sets; 3 far-call targets shifted per binary: H -> 0x0c15, 0x0c3b, 0x0d1a, U -> 0x0c0c, 0x0c32, 0x0d11); data differs at 16 B in 6 clusters of the per-binary DGROUP-immediate class (
;         [0x0013,0x0024) [0x002c,0x002e) [0x0056,0x0058) [0x008f,0x0091)
;         [0x00cc,0x00ce) [0x00da,0x00dc)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED (23,*) call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 4 fns (1E-class) 232 B + 2 runs 16 B = 248 checksum-true (both binaries, identical span tables); 11 fixups by-tgt 1:5 23:3 IMP:3; by-stype st3 11; 11 far-call sites.; 3 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 1c12caae14a837ded1300a1064b8c454 fixups 11 span 248 B
; DEBT CLASSES: st3 -> (1,*) CRT x5, (23,*) x3, (IMP,*) x3 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no own publics this round); IMP:x3 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 003-exe-w6): TASM /ml /t; SEG06C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PA2B pad (now SEG04C..SEG05C) and before the SEG07C cells; DEF ordinal 6 by first appearance); WORD SEGDEF at the 0x0000 start; mints 1 (the @Op6_0000 offset-0 FP base, RE-HOMED from the EXT43 park, 052 ÃÂ§3.3/ÃÂ§3.4 / readout 054).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w6, org run 20261024-0900, lane ExeW6. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_156c$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op23_0c0c$qnv:FAR
        EXTRN   @Op23_0c32$qnv:FAR
        EXTRN   @Op23_0d11$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op6_0000$qnv
        PUBLIC  @Op6_00b9$qnv

SEG06C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG06C

FN0000:
@Op6_0000$qnv:                          ; = FN0000 (the SEG06C (6,0x0000) public, RE-HOMED from the EXT43 park, 052 ÃÂ§3.3/ÃÂ§3.4 / readout 054)
; FIWRQQ re-homed to the frame-0 ABSOLUTE public 0a23dh (readout 091):
; the segment-relative (6,0) form overflowed TLINK's fixup x438 (boot 8);
; fp_sidecar.py synthesizes the S1FPINI2-shape absolute PUBDEF at window.
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000c 9a +st3 -> (1,0x41cb) EMITTED
        DB 083h, 03eh, 0c6h, 00ah, 000h, 075h, 00ch, 01eh, 068h, 0c8h, 00ah ; 0x0011
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x001c 9a +st3 -> IMPORT#3:118 EMITTED
        DB 0a3h, 0c6h, 00ah                            ; 0x0021
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0024 9a +st3 -> IMPORT#2:36 EMITTED
        DB 050h, 0ffh, 036h, 0c6h, 00ah, 0ffh, 076h    ; 0x0029
        DB 006h, 066h, 06ah, 000h                      ; 0x0030
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0034 9a +st3 -> IMPORT#3:116 EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0039
FN003d:
        DB 08ch, 0d0h, 090h                            ; 0x003d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0040
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0049 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h                                  ; 0x004e
        DB 008h, 0ffh, 076h, 006h, 01eh, 068h, 0f6h, 04dh ; 0x0050
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x0058 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x005d
        DB 06ah, 000h, 00eh, 0e8h, 09ah, 0ffh, 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh ; 0x0060; e8 -> 0x0000 intra-cell
FN006d:
        DB 08ch, 0d0h, 090h                            ; 0x006d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0070
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0079 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 05eh                                  ; 0x007e
        DB 006h, 083h, 0fbh, 004h, 077h, 025h, 003h, 0dbh, 02eh, 0ffh, 0a7h, 0afh, 000h, 01eh, 068h, 0f6h ; 0x0080
        DB 04dh                                        ; 0x0090
        CALL    FAR PTR @Op23_0c0c$qnv                 ; 0x0091 9a +st3 -> (23,0x0c0c) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 010h                ; 0x0096
        CALL    FAR PTR @Op23_0c32$qnv                 ; 0x009b 9a +st3 -> (23,0x0c32) EMITTED
        DB 0ebh, 009h, 0ebh, 007h                      ; 0x00a0
        CALL    FAR PTR @Op23_0d11$qnv                 ; 0x00a4 9a +st3 -> (23,0x0d11) EMITTED
        DB 0ebh, 000h, 01fh, 05dh, 04dh, 0cbh, 08dh    ; 0x00a9
        DB 000h, 0abh, 000h, 09bh, 000h, 0a2h, 000h, 0a4h, 000h ; 0x00b0
FN00b9:
@Op6_00b9$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x00b9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x00c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00c5 9a +st3 -> (1,0x41cb) EMITTED
        DB 083h, 03eh, 0c6h, 00ah, 000h, 074h          ; 0x00ca
        DB 021h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 002h, 03bh, 006h, 0c6h, 00ah, 075h, 014h, 0c4h, 05eh ; 0x00d0
        DB 006h, 026h, 0ffh, 077h, 004h, 00eh, 0e8h, 084h, 0ffh, 083h, 0c4h, 002h, 0b0h, 001h, 01fh, 05dh ; 0x00e0; e8 -> 0x006d intra-cell
        DB 04dh, 0cbh, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x00f0

SEG06C  ENDS
        END
